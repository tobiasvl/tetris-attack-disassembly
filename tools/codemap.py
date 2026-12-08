"""Find which bytes of the ROM are code, by following the program from its entry points.

    python3 tools/codemap.py [--report]

Static recursive-descent trace of the original ROM:
  - entry points: the reset and interrupt vectors, the code marks of the old
    emulator code/data log (input/*.sym, `.code:N` lines: the start of each, and
    of every stretch of them nothing else reaches), and EXTRA_ENTRIES;
  - jp/jr/call targets are followed; rst $28 is the jump-table dispatcher (the
    table of dw entries follows the rst instruction; calls to routines that work the same
    way, like 07:4073, too), rst $00/$08 go to Init;
  - a target in $4000-$7FFF from a switchable bank is in that bank; from bank 0
    it is in the bank last written to the ROM bank register on that path
    (ld a, $NN ... ld [$2000-$3FFF], a, or the bank saved by ldh a, [$FFFD] /
    push af and restored by pop af); else the main bank 1 if the emulator log
    ran code there (by_log); else unresolved.

Writes tools/codemap.json: per bank, the instruction start addresses and their
lengths, the rst $28 tables, and the references (from, kind, to).
The rest of the ROM is data, or code that nothing found leads to.
"""
import json, os, re, sys

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
ROM = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')
OUT = os.path.join(ROOT, 'tools', 'codemap.json')

LEN2 = {0x06, 0x0E, 0x16, 0x1E, 0x26, 0x2E, 0x36, 0x3E, 0x18, 0x20, 0x28, 0x30, 0x38,
        0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE, 0xF6, 0xFE, 0xE0, 0xF0, 0xE8, 0xF8, 0xCB, 0x10}
LEN3 = {0x01, 0x11, 0x21, 0x31, 0x08, 0xC2, 0xC3, 0xCA, 0xD2, 0xDA, 0xC4, 0xCC, 0xCD,
        0xD4, 0xDC, 0xEA, 0xFA}
INVALID = {0xD3, 0xDB, 0xDD, 0xE3, 0xE4, 0xEB, 0xEC, 0xED, 0xF4, 0xFC, 0xFD}
JP_CC, CALL_CC = {0xC2, 0xCA, 0xD2, 0xDA}, {0xC4, 0xCC, 0xD4, 0xDC}
JR_CC, RET_CC = {0x20, 0x28, 0x30, 0x38}, {0xC0, 0xC8, 0xD0, 0xD8}

MAIN_BANK = 1     # mapped by Init and restored by every bank-switching wrapper

# Entry points the trace can't find by itself: (bank, address, note).
EXTRA_ENTRIES = []


def oplen(op):
    return 3 if op in LEN3 else 2 if op in LEN2 else 1


class Trace:
    def __init__(self, rom, limits=None, known=()):
        self.rom = rom
        self.limits = limits or {}   # table -> max entries (from an earlier pass)
        self.known = set(known)      # code and targets found by an earlier pass
        self.code = {}        # (bank, addr) -> length
        self.refs = []        # ((bank, addr), kind, (bank, addr) or None, raw target)
        self.tables = {}      # (bank, addr of first entry) -> [entry (bank, addr)]
        self.bad = []         # (where, why)
        self.bank_known = {}
        self.table_known = {}
        self.by_log = set()   # bank-0 targets whose bank came from the emulator log  # bank-0 code: True once traced with a known current bank
        self.todo = []

    def byte(self, bank, addr):
        return self.rom[(bank * 0x4000 + addr - 0x4000) if addr >= 0x4000 else addr]

    def word(self, bank, addr):
        return self.byte(bank, addr) | self.byte(bank, addr + 1) << 8

    def resolve(self, bank, cur, target):
        if target < 0x4000:
            return (0, target)
        if target < 0x8000:
            if bank:
                return (bank, target)
            if cur:
                return (cur, target)
            # Bank unknown here (e.g. the VBlank handler and the Time Trial
            # handlers, which rely on the main bank being mapped): the main bank 1
            # (Init maps it at $0237) if the emulator log ran code there.
            if (MAIN_BANK, target) in self.known:
                self.by_log.add(target)
                return (MAIN_BANK, target)
        return None

    def add(self, loc, cur, src=None, kind=None):
        if loc is not None:
            self.todo.append((loc, cur))

    def run(self):
        while self.todo:
            (bank, addr), cur = self.todo.pop()
            self.block(bank, addr, cur)

    def block(self, bank, addr, cur):
        a_val = None
        saved = []        # a values pushed with push af (ldh a, [$FFFD] / push af ... pop af)
        while True:
            lo, hi = (0x4000, 0x8000) if bank else (0, 0x4000)
            if not lo <= addr < hi:
                self.bad.append(((bank, addr), 'runs out of the bank'))
                return
            if (bank, addr) in self.code:
                # Bank-0 code first reached without a known current bank is traced
                # again when reached with one (e.g. the main loop, bank 1).
                if bank or cur is None or self.bank_known.get(addr):
                    return
            if not bank:
                self.bank_known[addr] = cur is not None
            op = self.byte(bank, addr)
            n = oplen(op)
            if op in INVALID:
                self.bad.append(((bank, addr), f'invalid opcode ${op:02X}'))
                return
            if (bank, addr) not in self.code and any((bank, addr + i) in self.code for i in range(1, n)):
                self.bad.append(((bank, addr), 'overlaps another instruction'))
            self.code[(bank, addr)] = n
            nxt = addr + n
            here = (bank, addr)
            if n == 3:
                imm = self.word(bank, addr + 1)
            if op == 0x3E:
                a_val = self.byte(bank, addr + 1)
            elif op == 0xF0 and self.byte(bank, addr + 1) == 0xFD:
                a_val = cur               # ldh a, [$FFFD]: the current bank
            elif op == 0xF5:
                saved.append(a_val)
            elif op == 0xF1:
                a_val = saved.pop() if saved else None
            elif op == 0xEA and 0x2000 <= imm < 0x4000:
                cur = a_val if a_val else None
            elif op == 0xE0 and self.byte(bank, addr + 1) == 0xFD:
                pass                      # ldh [$FFFD], a: the game's copy of the bank number
            elif op not in (0xEA, 0xE0) and op in (0xFA, 0xF0, 0x7E, 0x1A, 0x0A) or \
                    (0x78 <= op <= 0x7F) or op in (0xAF, 0x3C, 0x3D):
                a_val = None              # a changed in a way not followed
            if op in {0xC3} | JP_CC:
                t = self.resolve(bank, cur, imm)
                self.refs.append((here, 'jp', t, imm))
                self.add(t, cur)
                if op == 0xC3:
                    return
            elif op in {0xCD} | CALL_CC:
                t = self.resolve(bank, cur, imm)
                self.refs.append((here, 'call', t, imm))
                self.add(t, cur)
                if op == 0xCD and t and self.is_dispatcher(t):
                    self.table(bank, nxt, cur)    # a jump table follows, like rst $28
                    return
            elif op in {0x18} | JR_CC:
                r = self.byte(bank, addr + 1)
                t = (bank, nxt + (r - 256 if r > 127 else r))
                self.refs.append((here, 'jr', t, t[1]))
                self.add(t, cur)
                if op == 0x18:
                    return
            elif op in (0xC9, 0xD9, 0xE9):
                if op == 0xE9:
                    self.refs.append((here, 'jp hl', None, None))
                return
            elif op == 0xEF:              # rst $28: jump table follows
                self.table(bank, nxt, cur)
                return
            elif op in (0xC7, 0xCF):      # rst $00 / $08: reset
                return
            elif op & 0xC7 == 0xC7:
                self.refs.append((here, 'rst', (0, op & 0x38), op & 0x38))
                if op == 0xFF:
                    self.bad.append((here, 'rst $38'))
                    return
            elif op == 0x10:
                pass
            if op in (0x01, 0x11, 0x21, 0x31) and 0x4000 <= imm < 0x8000 or \
                    op in (0x01, 0x11, 0x21) and imm < 0x4000 and imm >= 0x0100:
                t = self.resolve(bank, cur, imm)
                self.refs.append((here, 'ld', t, imm))
            addr = nxt

    def is_dispatcher(self, loc):
        """A routine like rst $28: pops the return address, adds the doubled index
        and jumps to the word there (pop hl ... add hl, de ... jp hl within 16 bytes)."""
        b = bytes(self.byte(loc[0], loc[1] + i) for i in range(16))
        return 0xE1 in b and 0x19 in b and 0xE9 in b and \
            b.index(0xE1) < b.index(0x19) < b.index(0xE9)

    def table(self, bank, start, cur):
        """dw entries after rst $28, up to the first that isn't a code address in
        reach, or that runs into known code."""
        key = (bank, start)
        if key in self.tables and (bank or cur is None or self.table_known.get(key)):
            return
        if not bank:
            self.table_known[key] = cur is not None
        entries = []
        a = start
        lowest = 1 << 30   # a table ends where its first target in this bank starts
        while len(entries) < self.limits.get(key, 1 << 30) and a < lowest:
            if (bank, a) in self.code or (bank, a + 1) in self.code:
                break
            if entries and ((bank, a) in self.known or (bank, a + 1) in self.known):
                break
            w = self.word(bank, a)
            t = self.resolve(bank, cur, w)
            # A table in a switchable bank only points into that bank ($2000, a ret,
            # marks unused entries); one in bank 0 also into the current bank.
            if t is None or (bank and not 0x4000 <= w < 0x8000 and w != 0x2000) or w >= 0x8000 \
                    or w < 0x0100 or self.byte(*t) in INVALID | {0xFF}:
                break
            entries.append(t)
            if t[0] == bank and t[1] > start:
                lowest = min(lowest, t[1])
            a += 2
        self.tables[key] = entries
        for i, t in enumerate(entries):
            self.refs.append(((bank, start + 2 * i), 'table', t, t[1]))
            self.add(t, cur)



def sym_code():
    """Every byte the emulator log marks as executed code."""
    out = set()
    for name in os.listdir(os.path.join(ROOT, 'input')):
        if name.endswith('.sym') and 'bkup' not in name:
            for line in open(os.path.join(ROOT, 'input', name)):
                m = re.match(r'([0-9A-Fa-f]{2}):([0-9A-Fa-f]{4}) \.code:([0-9A-Fa-f]+)', line)
                if m:
                    b, a, n = int(m[1], 16), int(m[2], 16), int(m[3], 16)
                    out |= {(b if a >= 0x4000 else 0, a + i) for i in range(n)}
    return out


def sym_entries():
    out = []
    for name in os.listdir(os.path.join(ROOT, 'input')):
        if name.endswith('.sym') and 'bkup' not in name:
            for line in open(os.path.join(ROOT, 'input', name)):
                m = re.match(r'([0-9A-Fa-f]{2}):([0-9A-Fa-f]{4}) \.code:', line)
                if m:
                    out.append((int(m[1], 16), int(m[2], 16)))
    return out


def trace(use_sym=True):
    """A table ends at the first entry that sits on code the emulator log saw
    executed, or on code already traced, or whose target can't be code."""
    known = sym_code() if use_sym else set()
    limits = {}
    for _ in range(20):
        tr, static = trace_once(use_sym, limits, known)
        # Cut tables that run into code or jump targets found later in the trace.
        hits = {t for _, k, t, _ in tr.refs if t and k != 'ld'}
        hits |= {(b, a + i) for (b, a), n in tr.code.items() for i in range(n)}
        new = dict(limits)
        for (b, s), e in tr.tables.items():
            for i in range(len(e)):
                if (b, s + 2 * i) in hits or (b, s + 2 * i + 1) in hits:
                    new[(b, s)] = min(i, new.get((b, s), i))
                    break
        if new == limits:
            # Code traced twice (bank-0 code, see block()) gave duplicate references;
            # drop them, and unresolved ones that the second pass resolved.
            resolved = {(s, k) for s, k, t, _ in tr.refs if t}
            tr.refs = [r for r in dict.fromkeys(tr.refs) if r[2] or (r[0], r[1]) not in resolved]
            return tr, static
        limits = new
    raise SystemExit('table lengths did not settle')


def trace_once(use_sym, limits, known):
    rom = open(ROM, 'rb').read()
    tr = Trace(rom, limits, known)
    for a in (0x0100, 0x0040, 0x0048, 0x0050, 0x0058):
        tr.add((0, a), None)
    tr.run()
    static = set(tr.code)
    if use_sym:
        for b, a in sym_entries():
            tr.add((b if a >= 0x4000 else 0, a), None)
    for b, a, _ in EXTRA_ENTRIES:
        tr.add((b, a), None)
    tr.run()
    if use_sym:
        # Executed code that nothing traced leads to (reached through jp hl, or a
        # bank-0 call whose bank isn't known): start at the first byte of each stretch.
        for _ in range(50):
            code = {(b, a + i) for (b, a), n in tr.code.items() for i in range(n)}
            miss = sorted(known - code)
            seeds = [x for x in miss if (x[0], x[1] - 1) not in known or (x[0], x[1] - 1) in code]
            if not seeds:
                break
            for s in seeds:
                tr.add(s, None)
            tr.run()
    # Tables may have overrun into code found later: cut them at known code and redo.
    return tr, static


def main():
    tr, static = trace()
    banks = {}
    for (b, a), n in tr.code.items():
        banks.setdefault(b, {})[a] = n
    data = {
        'code': {f'{b:02X}': {f'{a:04X}': n for a, n in sorted(v.items())} for b, v in sorted(banks.items())},
        'tables': {f'{b:02X}:{a:04X}': [f'{tb:02X}:{ta:04X}' for tb, ta in e] for (b, a), e in sorted(tr.tables.items())},
        'refs': [[f'{s[0]:02X}:{s[1]:04X}', k, f'{t[0]:02X}:{t[1]:04X}' if t else None, raw]
                 for s, k, t, raw in tr.refs],
        'bad': [[f'{b:02X}:{a:04X}', why] for (b, a), why in tr.bad],
    }
    json.dump(data, open(OUT, 'w'), indent=None, separators=(',', ':'))
    if '--report' in sys.argv:
        tot = sum(tr.code.values())
        print(f'code bytes: {tot} ({len(tr.code)} instructions; {len(static)} found from the vectors alone)')
        for b in sorted(banks):
            print(f'  bank {b:02X}: {sum(banks[b].values()):6d} bytes')
        print(f'rst $28 tables: {len(tr.tables)}, entries {sum(map(len, tr.tables.values()))}')
        unres = [r for r in tr.refs if r[2] is None]
        print(f'bank 1 assumed (checked against the emulator log): {len(tr.by_log)} targets')
        print(f'unresolved: {len(unres)} ({sum(1 for r in unres if r[1] == "jp hl")} jp hl)')
        code = {(b, a + i) for (b, a), n in tr.code.items() for i in range(n)}
        sym = sym_code()
        print(f'executed code (emulator log) not traced: {len(sym - code)} of {len(sym)} bytes')
        print(f'problems: {len(tr.bad)}')
        for (b, a), why in tr.bad[:30]:
            print(f'  {b:02X}:{a:04X} {why}')


if __name__ == '__main__':
    main()
