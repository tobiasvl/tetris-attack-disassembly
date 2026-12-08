"""Make the bank files follow the code map (tools/codemap.py): step by step
towards a disassembly in which code and data can move.

    python3 tools/relabel.py align     # reached code and jump tables get lines of their own
    python3 tools/relabel.py labels    # jump/call/table targets become labels
    python3 tools/relabel.py pointers [BANK...]   # data pointers (ld rr, X) become labels
    python3 tools/relabel.py report    # what is still raw
    python3 tools/relabel.py evidence  # write tools/pointers.txt (why each Data_ label was made)

`align` re-emits only stretches of plain lines (instructions, DB, dw, labels,
comments, blank lines) where a reached instruction or a jump-table entry
doesn't start a line of its own, or a line straddles one. Inside such a stretch:
reached code is decoded (sm83_table, the mgbdis style), table entries become
`dw`, lines that touch neither are kept verbatim, the rest becomes DB. Lines of
any other kind (asset, INCBIN, macros, SECTION, IF blocks) are never touched.

Every step must keep `make` byte-identical; run it and `cmp` after each.
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import codemap, linemap, sm83_table

ROOT = codemap.ROOT
ROM = open(codemap.ROM, 'rb').read()

LABEL = re.compile(r'^([A-Za-z_][\w]*)(::?)\s*(;.*)?$')
DB = re.compile(r'^\s+DB\s+(\$[0-9A-Fa-f]{2}(?:\s*,\s*\$[0-9A-Fa-f]{2})*)\s*(;.*)?$', re.I)
DW = re.compile(r'^\s+dw\s+([^;]+?)\s*(;.*)?$', re.I)
INSTR = re.compile(r'^\s+(ld|ldh|jp|jr|call|ret|reti|rst|nop|inc|dec|add|adc|sub|sbc|and|or|xor|cp|push|pop|'
                   r'rlca|rla|rrca|rra|rlc|rl|rrc|rr|sla|sra|srl|swap|bit|set|res|ei|di|halt|stop|cpl|ccf|scf|daa)\b')
ADDR = re.compile(r';\s*\$([0-9A-F]{4}):')


def rom_byte(bank, addr):
    return ROM[bank * 0x4000 + addr - 0x4000 if addr >= 0x4000 else addr]


def oplen(bank, addr):
    return codemap.oplen(rom_byte(bank, addr))


def decode(bank, addr):
    """(text, length) of the instruction at bank:addr, mgbdis style, raw operands."""
    op = rom_byte(bank, addr)
    if op == 0xCB:
        name, n = sm83_table.cb_instructions[rom_byte(bank, addr + 1)], 2
    else:
        name, n = sm83_table.instructions[op], codemap.oplen(op)
    b = [rom_byte(bank, addr + i) for i in range(n)]
    parts = name.split(' ', 1)
    ops = parts[1].split(',') if len(parts) > 1 else []
    out = []
    for o in ops:
        if o in ('a16', 'd16'):
            o = f'${b[1] | b[2] << 8:04X}'
        elif o == '[a16]':
            o = f'[${b[1] | b[2] << 8:04X}]'
        elif o == 'd8':
            o = f'${b[1]:02X}'
        elif o in ('[a8]', '[$ff00+a8]'):
            o = f'[$FF{b[1]:02X}]'
        elif o == 'pc+r8':
            r = b[1] - 256 if b[1] > 127 else b[1]
            o = f'${addr + 2 + r:04X}'
        elif o in ('r8', 'sp+r8'):
            r = b[1] - 256 if b[1] > 127 else b[1]
            v = f'-${-r:02X}' if r < 0 else f'${r:02X}'
            o = ('sp+' + v if r >= 0 else 'sp' + v) if o == 'sp+r8' else v
        elif o == '[c]':
            o = '[c]'
        out.append(o)
    if op == 0x10:                      # stop: rgbasm emits $10 $00
        n = 2
    text = f'    {parts[0]:<4} {", ".join(out)}'.rstrip()
    return f'{text:<50}; ${addr:04X}: ' + ' '.join(f'${x:02X}' for x in (rom_byte(bank, addr + i) for i in range(n))), n


def line_len(text, bank, addr):
    """Bytes a plain line assembles to, or None if it isn't a plain line."""
    if DB.match(text):
        return len(DB.match(text)[1].split(','))
    m = DW.match(text)
    if m:
        return 2 * len(m[1].split(','))
    if INSTR.match(text):
        op = rom_byte(bank, addr)
        return 2 if op in (0xCB, 0x10) else codemap.oplen(op)
    return None


def plain(text):
    s = text.strip()
    return not s or s.startswith(';') or LABEL.match(text) or DB.match(text) or DW.match(text) or INSTR.match(text)


def code_layout():
    tr, _ = codemap.trace()
    code = dict(tr.code)
    words = {}                         # table entry address -> target
    for (b, s), e in tr.tables.items():
        for i, t in enumerate(e):
            words[(b, s + 2 * i)] = t
    return tr, code, words


def align(files=None, cuts=frozenset()):
    """cuts: (bank, address) where a line must start (for a data label)."""
    tr, code, words = code_layout()
    special = {}                       # byte -> start of the code instruction / table word holding it
    for (b, a), n in code.items():
        for i in range(n):
            special[(b, a + i)] = (b, a)
    for (b, a) in words:
        special[(b, a)] = special[(b, a + 1)] = (b, a)
    lm = linemap.linemap(files)
    changed = 0
    dropped = {}                       # label -> address
    for f, addrs in lm.items():
        src = open(os.path.join(ROOT, f)).read().split('\n')
        # stretches of plain lines: [first line, last line] (1-based, inclusive)
        stretches, cur = [], None
        for i, text in enumerate(src, 1):
            if plain(text) and (i in addrs or not (DB.match(text) or DW.match(text) or INSTR.match(text))):
                cur = [i, i] if cur is None else [cur[0], i]
            else:
                if cur:
                    stretches.append(cur)
                cur = None
        if cur:
            stretches.append(cur)
        out = {}                       # first line -> replacement lines (for lines first..last)
        for first, last in stretches:
            lines = [(i, src[i - 1]) for i in range(first, last + 1)]
            byte_lines = [(i, t, addrs[i]) for i, t in lines if i in addrs]
            if not byte_lines:
                continue
            bank = byte_lines[0][2][0]
            key = lambda a: (bank if a >= 0x4000 else 0, a)
            spans = []
            ok = True
            for i, t, (b, a) in byte_lines:
                n = line_len(t, b, a)
                if n is None:
                    ok = False
                    break
                spans.append((i, t, a, n))
            if not ok:
                continue
            start, end = spans[0][2], spans[-1][2] + spans[-1][3]
            # contiguous?
            if any(spans[k][2] + spans[k][3] != spans[k + 1][2] for k in range(len(spans) - 1)):
                continue
            def good(i, t, a, n):
                k = key(a)
                if k in code:
                    return bool(INSTR.match(t)) and n == code[k]
                if k in words:
                    return bool(DW.match(t)) and n == 2
                return not any(key(a + j) in special for j in range(n)) and \
                    not any(key(a + j) in cuts for j in range(1, n))
            def starts_ok():
                st = {a for _, _, a, _ in spans}
                return all(a in st for a in range(start, end)
                           if (key(a) in code or key(a) in words) and special.get(key(a)) == key(a)
                           or key(a) in cuts)
            if all(good(*s) for s in spans) and starts_ok():
                continue
            # re-emit
            keep = {a: (i, t, n) for i, t, a, n in spans}
            label_at = {}              # address -> [label/comment/blank lines before it]
            pending = []
            byte_index = {i: a for i, t, a, n in spans}
            for i, t in lines:
                if i in byte_index:
                    label_at.setdefault(byte_index[i], []).extend(pending)
                    pending = []
                else:
                    pending.append(t)
            tail = pending
            new, a, db = [], start, []
            def flush():
                for k in range(0, len(db), 16):
                    new.append('    DB   ' + ', '.join(f'${x:02X}' for x in db[k:k + 16]))
                db.clear()
            while a < end:
                if a in label_at:
                    flush()
                    new.extend(label_at.pop(a))
                k = key(a)
                n_before = len(new)
                n_before, u = len(new), a
                if k in code and special[k] == k:
                    flush()
                    if a in keep and INSTR.match(keep[a][1]) and keep[a][2] == code[k]:
                        new.append(keep[a][1])
                    else:
                        new.append(decode(bank, a)[0])
                    a += code[k]
                elif k in words:
                    flush()
                    if a in keep and DW.match(keep[a][1]) and keep[a][2] == 2:
                        new.append(keep[a][1])
                    else:
                        new.append(f'    dw   ${rom_byte(bank, a) | rom_byte(bank, a + 1) << 8:04X}'.ljust(50) + f'; ${a:04X}')
                    a += 2
                elif a in keep and not any(key(a + j) in special for j in range(keep[a][2])) \
                        and not any(key(a + j) in cuts for j in range(1, keep[a][2])) \
                        and all(b2 not in label_at for b2 in range(a + 1, a + keep[a][2])):
                    flush()
                    new.append(keep[a][1])
                    a += keep[a][2]
                else:
                    db.append(rom_byte(bank, a))
                    a += 1
                    if a in label_at or a in keep or key(a) in special or key(a) in cuts:
                        flush()
                    continue
                # Lines that fell inside the unit just emitted: comments go before
                # it; labels are dropped (they came from data read as code) and
                # their uses get the raw address.
                for inner in range(u + 1, a):
                    for item in label_at.pop(inner, []):
                        m = LABEL.match(item)
                        if m:
                            dropped[m[1]] = inner
                        else:
                            new.insert(n_before, item)
                            n_before += 1
            flush()
            if label_at:
                raise SystemExit(f'{f}:{first}: a label falls inside an instruction: {sorted(label_at)}')
            new.extend(tail)
            out[first] = (last, new)
            changed += 1
        if out:
            res, i = [], 1
            while i <= len(src):
                if i in out:
                    last, new = out[i]
                    res.extend(new)
                    i = last + 1
                else:
                    res.append(src[i - 1])
                    i += 1
            open(os.path.join(ROOT, f), 'w').write('\n'.join(res))
    if dropped:
        word = re.compile(r'\b(' + '|'.join(map(re.escape, dropped)) + r')\b')
        for f in linemap.bank_files():
            p = os.path.join(ROOT, f)
            s = open(p).read()
            s2 = word.sub(lambda m: f'${dropped[m[1]]:04X}', s)
            if s2 != s:
                open(p, 'w').write(s2)
    print(f'{changed} stretches re-emitted, {len(dropped)} labels inside instructions dropped')


PREFIX = {'call': 'Call', 'jp': 'Jump', 'table': 'Jump', 'jr': 'jr', 'ld': 'Data'}

# Routines that take a pointer to data in the current bank: address -> register.
POINTER_ROUTINES = {(0, 0x04A4): 'de',             # sprite frame drawer
                    (1, 0x6605): 'hl',             # character window block copy
                    (0, 0x043B): 'hl', (0, 0x045E): 'hl', (0, 0x0458): 'hl',  # decompressors
                    # sound effect handlers: store a channel's effect stream pointer
                    (7, 0x408B): 'hl', (7, 0x4094): 'bc', (7, 0x409D): 'de', (7, 0x40A6): 'de',
                    # menu/intro objects: de = a 16-byte object record in bank 3
                    (3, 0x664F): 'de', (3, 0x7021): 'de',
                    # Super Game Boy (not emulated by PyBoy, so no shift test sees these):
                    # 3308 sends the packet at hl; 33BF copies tiles from hl and sends the packet at de
                    (0, 0x3308): 'hl', (0, 0x33BF): ('hl', 'de')}
# Routines that queue a pointer for code in another bank, which reads it with
# that bank mapped: address -> (register, bank the pointer points into).
XBANK_ROUTINES = {(3, 0x676A): ('de', 0x0A),   # command 8: (addr, value) list, run by 0A:40DE
                  (3, 0x693E): ('hl', 0x0A),   # command 3: copy to VRAM, source read by 0A:4106
                  (3, 0x691D): ('hl', 0x0A),   # the same command, other entry
                  (9, 0x4640): ('hl', 0x0A), (9, 0x4683): ('hl', 0x0A),   # bank 9's copies
                  (0x0C, 0x4809): ('de', 0x0A),  # bank C's command 8
                  (0, 0x23E6): ('de', 0x03)}     # far call to 03:664F (object record)
# RAM words that hold a pointer: `ld a, h` / `ld [nn], a` (and the same with d, b)
# stores the pair's high byte there. Sound effect stream pointers (bank 7).
POINTER_RAM = {0xD3B9, 0xD3BB, 0xD3BD, 0xD3BF, 0xD3C1, 0xD3DF}
HIGH = {0x7C: 'hl', 0x7A: 'de', 0x78: 'bc'}     # ld a, h / d / b
REG = {0x01: 'bc', 0x11: 'de', 0x21: 'hl'}
# Instructions that read through a register pair.
READS = {'hl': {0x7E, 0x46, 0x4E, 0x56, 0x5E, 0x66, 0x6E, 0x2A, 0x3A, 0x86, 0x8E, 0x96, 0x9E, 0xA6, 0xAE, 0xB6, 0xBE},
         'de': {0x1A}, 'bc': {0x0A}}
# Instructions that overwrite the pair (or the half that matters) without reading through it.
WRITES = {'hl': {0x21, 0x26, 0x2E, 0xE1, 0x66, 0x6E, 0x60, 0x61, 0x62, 0x63, 0x65, 0x67, 0x68, 0x69, 0x6A, 0x6B, 0x6C, 0x6F, 0xF8},
          'de': {0x11, 0x16, 0x1E, 0xD1, 0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x57, 0x58, 0x59, 0x5A, 0x5B, 0x5C, 0x5D, 0x5F},
          'bc': {0x01, 0x06, 0x0E, 0xC1, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x47, 0x48, 0x49, 0x4A, 0x4B, 0x4C, 0x4D, 0x4F}}


COPIES = {0x54: ('hl', 'de'), 0x5D: ('hl', 'de'), 0x62: ('de', 'hl'), 0x6B: ('de', 'hl'),
          0x44: ('hl', 'bc'), 0x4D: ('hl', 'bc'), 0x60: ('bc', 'hl'), 0x69: ('bc', 'hl'),
          0x42: ('de', 'bc'), 0x4B: ('de', 'bc'), 0x50: ('bc', 'de'), 0x59: ('bc', 'de')}


_CALLS = {}


def callers(tr):
    """call target -> [call sites], and the sorted call targets per bank."""
    if not _CALLS:
        by = {}
        for s, kind, t, raw in tr.refs:
            if kind == 'call' and t is not None:
                by.setdefault(t, []).append(s)
        _CALLS['by'] = by
        _CALLS['starts'] = sorted(by)
    return _CALLS['by'], _CALLS['starts']


def returns_pointer(tr, bank, a, regs):
    """The routine holding the `ret` at (bank, a) returns a pointer in regs:
    some caller uses it as one right after the call."""
    import bisect
    by, starts = callers(tr)
    k = bisect.bisect_right(starts, (bank, a)) - 1
    if k < 0 or starts[k][0] != bank:
        return False
    for site in by[starts[k]]:
        for r in regs:
            if used_as_pointer(tr, site, r, start=site[1] + 3, depth=1):
                return True
    return False


def used_as_pointer(tr, src, reg, routines=None, start=None, depth=0, regs=None, steps=16):
    """Does the code after `ld reg, X` at src read through the pair (or a pair it
    was copied to, e.g. ld d, h / ld e, l), or pass it to a pointer-taking
    routine, before all copies are overwritten? Scan of up to 16
    instructions: tries both sides of a conditional jr, follows jr, stops at jp; at a
    ret, asks whether a caller of the routine uses the register as a pointer
    (returns_pointer).
    With `routines` ({address: (register, bank)}), only calls to those count and
    the result is the bank of the routine called (or None)."""
    bank, a = src
    a = start if start is not None else a + 3
    regs = set(regs) if regs is not None else {reg}
    for n in range(steps):
        op = tr.byte(bank, a)
        if op in (0x20, 0x28, 0x30, 0x38) and steps - n > 1:   # jr cc: also try the branch
            r = tr.byte(bank, a + 1)
            got = used_as_pointer(tr, src, reg, routines, a + 2 + (r - 256 if r > 127 else r),
                                  depth, regs, steps - n - 1)
            if got:
                return got
        if routines is None and any(op in READS[r] for r in regs):
            return True
        if routines is None and HIGH.get(op) in regs and tr.byte(bank, a + 1) == 0xEA and tr.word(bank, a + 2) in POINTER_RAM:
            return True
        if op in (0xCD, 0xC3) or op in codemap.CALL_CC:
            t = tr.resolve(bank, None, tr.word(bank, a + 1))
            if routines is not None:
                if t in routines and routines[t][0] in regs:
                    return routines[t][1]
            elif t in POINTER_ROUTINES and set(POINTER_ROUTINES[t] if isinstance(POINTER_ROUTINES[t], tuple)
                                               else (POINTER_ROUTINES[t],)) & regs:
                return True
            if op == 0xC3:
                return None if routines is not None else False
        if op == 0x18:                # jr: follow
            r = tr.byte(bank, a + 1)
            a = a + 2 + (r - 256 if r > 127 else r)
            continue
        if op in COPIES and COPIES[op][0] in regs:
            regs.add(COPIES[op][1])
        else:
            regs -= {r for r in regs if op in WRITES[r]}
        if routines is None and not depth and op == 0xC9 and regs:
            return returns_pointer(tr, bank, a, regs)
        if not regs or op in (0xC9, 0xD9, 0xE9, 0xEF) or op in codemap.JP_CC:
            return None if routines is not None else False
        a += codemap.oplen(op) if op not in (0xCB, 0x10) else 2
    return None if routines is not None else False


def log_data():
    out = set()
    for name in os.listdir(os.path.join(ROOT, 'input')):
        if name.endswith('.sym') and 'bkup' not in name:
            for line in open(os.path.join(ROOT, 'input', name)):
                m = re.match(r'([0-9A-Fa-f]{2}):([0-9A-Fa-f]{4}) \.data:([0-9A-Fa-f]+)', line)
                if m:
                    b, a, n = int(m[1], 16), int(m[2], 16), int(m[3], 16)
                    out |= {(b if a >= 0x4000 else 0, a + i) for i in range(n)}
    return out


def pointer_refs(banks=None):
    """ld rr, X in reached code that are pointers into data: [(src, target)].
    X must land on data (not code) in the bank mapped there, and either the
    emulator log saw the game read it, or the code uses the pair as a pointer."""
    tr, code, words = code_layout()
    cbytes = {(b, a + i) for (b, a), n in code.items() for i in range(n)} | \
        {(b, a + i) for (b, a) in words for i in (0, 1)}
    data = log_data()
    out = []
    for src, kind, t, raw in tr.refs:
        if kind != 'ld' or raw < 0x4000 or raw >= 0x8000:
            pass
        elif REG.get(tr.byte(*src)):
            xb = used_as_pointer(tr, src, REG[tr.byte(*src)], XBANK_ROUTINES)
            if xb is not None:
                t = (xb, raw)
                if t in cbytes or banks is not None and xb not in banks:
                    continue
                out.append((src, t, raw))
                EVIDENCE[src] = f'queued for bank {xb:02X}' + ('+read' if t in data else '')
                continue
        if kind != 'ld' or t is None or t in cbytes or raw < 0x0100:
            continue
        if banks is not None and t[0] not in banks:
            continue
        reg = REG.get(tr.byte(*src))
        if reg is None:
            continue
        why = [w for w, ok in (('read', t in data), ('used', used_as_pointer(tr, src, reg))) if ok]
        if why:
            out.append((src, t, raw))
            EVIDENCE[src] = '+'.join(why)
    return tr, out


EVIDENCE = {}


def evidence():
    """Write tools/pointers.txt: every inferred data label (Data_...) and why,
    plus the jumps whose bank was assumed (the main bank 1)."""
    tr, refs = pointer_refs()
    lines = ['# Inferred references (written by tools/relabel.py evidence). Jumps and calls',
             '# inside a bank are traced and not listed here. These are guesses with evidence:',
             '#   read = the emulator log saw the game read data at the target (in that bank)',
             '#   used = the code reads through the register or passes it to a pointer routine',
             '#   queued for bank BB = handed to a routine whose consumer reads it with bank BB',
             '#     mapped (XBANK_ROUTINES: the VRAM/register command queue, the far object call)',
             '#   main-bank = a bank-0 jump whose bank was taken to be the main bank 1',
             '#   record/list = an object record\'s frame list, or a frame list entry (dw in data)',
             '# A passing tools/shift_test.py for the target bank supports a guess, but only',
             '# for code the emulator check and sound check run (they skip e.g. two-player',
             '# link mode, passwords, Stage Clear and Puzzle on other game levels and',
             '# everything Super Game Boy: PyBoy runs as a plain Game Boy).',
             '']
    for src, t, raw in sorted(refs):
        lines.append(f'{src[0]:02X}:{src[1]:04X} ld -> {t[0]:02X}:{t[1]:04X}  {EVIDENCE[src]}')
    for s, k, t, raw in sorted(r for r in tr.refs if r[2] and r[0][0] == 0 and r[3] in tr.by_log and r[1] != 'ld'):
        lines.append(f'{s[0]:02X}:{s[1]:04X} {k} -> {t[0]:02X}:{t[1]:04X}  main-bank')
    for loc, t, prefix in sorted(object_words()):
        lines.append(f'{loc[0]:02X}:{loc[1]:04X} dw -> {t[0]:02X}:{t[1]:04X}  '
                     + ('record' if prefix == 'ObjFrames' else 'list'))
    n = sum(1 for l in lines if l and not l.startswith('#'))
    open(os.path.join(ROOT, 'tools', 'pointers.txt'), 'w').write('\n'.join(lines) + '\n')
    print(f'{n} entries in tools/pointers.txt')


def labels(pointers=()):
    """Give every jp/call/jr target and jump-table entry of reached code a label,
    and the targets of the given pointer loads (pointer_refs())."""
    tr, code, words = code_layout()
    ptr_src = {s for s, _, _ in pointers}
    ptr_target = {s: t for s, t, _ in pointers}     # may be in another bank (XBANK_ROUTINES)
    lm = linemap.linemap()
    srcs = {f: open(os.path.join(ROOT, f)).read().split('\n') for f in lm}
    at = {}                            # (bank, addr) -> (file, first line starting there)
    for f, addrs in lm.items():
        for i, (b, a) in sorted(addrs.items()):
            at.setdefault((b if a >= 0x4000 else 0, a), (f, i))
    line_of = {}                       # (bank, addr) of a reached line -> (file, line)
    for f, addrs in lm.items():
        for i, (b, a) in addrs.items():
            k = (b if a >= 0x4000 else 0, a)
            if (k in code and INSTR.match(srcs[f][i - 1])) or (k in words and DW.match(srcs[f][i - 1])):
                line_of[k] = (f, i)
    new_labels = {}                    # (file, line) -> label to insert before it
    def label_for(t, kind):
        if t not in at:
            return None
        f, i = at[t]
        m = re.match(r'\s+asset\s+(\w+)', srcs[f][i - 1])
        if m:
            return m[1]
        j = i - 1
        while j >= 1 and (not srcs[f][j - 1].strip() or srcs[f][j - 1].strip().startswith(';')
                          or LABEL.match(srcs[f][j - 1])):
            m = LABEL.match(srcs[f][j - 1])
            if m:
                return m[1]
            j -= 1
        if (f, i) not in new_labels:
            new_labels[(f, i)] = f'{PREFIX[kind]}_{t[0]:03X}_{t[1]:04X}'
        return new_labels[(f, i)]
    edits, missing, n = {}, [], 0
    for src, kind, t, raw in tr.refs:
        if kind not in PREFIX or t is None or src not in line_of:
            continue
        if kind == 'ld' and src not in ptr_src:
            continue
        if kind == 'ld':
            t = ptr_target[src]
        f, i = line_of[src]
        text = edits.get((f, i), srcs[f][i - 1])
        code_part, sep, comment = text.partition(';')
        if kind == 'table':
            pat = re.compile(r'(\bdw\s+)\$%04X\b' % raw, re.I)
        elif kind == 'ld':
            pat = re.compile(r'(\bld\s+(?:hl|de|bc)\s*,\s*)\$%04X\b' % raw, re.I)
        else:
            pat = re.compile(r'(\b(?:jp|jr|call)\s+(?:(?:nz|z|nc|c)\s*,\s*)?)\$%04X\b' % raw, re.I)
        if not pat.search(code_part):
            continue                   # already a label (or an expression)
        name = label_for(t, kind)
        if name is None:
            missing.append((src, kind, t))
            continue
        new = pat.sub(lambda m: m[1] + name, code_part, count=1)
        if sep:
            new = new.rstrip().ljust(50) + sep + comment
        edits[(f, i)] = new.rstrip()
        n += 1
    for f in srcs:
        res = []
        for i, line in enumerate(srcs[f], 1):
            if (f, i) in new_labels:
                if res and res[-1].strip():
                    res.append('')
                res.append(new_labels[(f, i)] + ':')
            res.append(edits.get((f, i), line))
        if res != srcs[f]:
            open(os.path.join(ROOT, f), 'w').write('\n'.join(res))
    print(f'{n} operands now use labels, {len(new_labels)} labels added, {len(missing)} targets without a line')
    for src, kind, t in missing[:20]:
        print(f'  {src[0]:02X}:{src[1]:04X} {kind} -> {t[0]:02X}:{t[1]:04X}')


# Object records (16 bytes, spawned by 03:664F / 03:7021 / the far call 00:23E6):
# byte 1 = bank of the frame list, bytes 6-7 = frame list. The frame list
# (00:2089 maps the bank, 00:20AD reads entry [$D558]) holds dw sprite frames
# in the same bank, drawn by 00:04A4.
RECORD_ROUTINES = {(3, 0x664F), (3, 0x7021), (0, 0x23E6)}


def frame_ok(bank, a):
    """A plausible sprite frame: 4-byte entries, the last with flags & $0F."""
    for k in range(48):
        if a + 4 * k + 3 >= 0x8000:
            return False
        if rom_byte(bank, a + 4 * k + 3) & 0x0F:
            return True
    return False


def object_words():
    """[(word location, target, label prefix)] for the records' frame lists and
    the lists' entries. A list ends at the next list or a word that isn't a
    plausible frame (checked: covers every bank-4 frame the emulator drew)."""
    tr, code, words = code_layout()
    rw = lambda b, a: rom_byte(b, a) | rom_byte(b, a + 1) << 8
    recs = set()
    for src, kind, t, raw in tr.refs:
        if kind == 'ld' and REG.get(tr.byte(*src)) == 'de' and \
                used_as_pointer(tr, src, 'de', {k: ('de', 3) for k in RECORD_ROUTINES}) is not None:
            recs.add(raw)
    out, lists = [], {}
    for r in sorted(recs):
        b, fl = rom_byte(3, r + 1), rw(3, r + 6)
        if not (4 <= b < 0x20 and 0x4000 <= fl < 0x8000):
            continue
        out.append(((3, r + 6), (b, fl), 'ObjFrames'))
        lists[(b, fl)] = None
    starts = set(lists)
    taken = set()
    for (b, fl) in sorted(lists):
        for i in range(64):
            p = fl + 2 * i
            if i and ((b, p) in starts or (b, p) in taken):
                break
            w = rw(b, p)
            if not (0x4000 <= w < 0x8000 and frame_ok(b, w)):
                break
            out.append(((b, p), (b, w), 'Frame'))
            taken.add((b, w))
    return out


def data_words(items):
    """Write each data word (loc, target, prefix) as `dw Label`, with a label at the target."""
    cuts = {l for l, _, _ in items} | {(b, a + 2) for (b, a), _, _ in items} | {t for _, t, _ in items}
    align(cuts=cuts)
    lm = linemap.linemap()
    srcs = {f: open(os.path.join(ROOT, f)).read().split('\n') for f in lm}
    at = {}
    for f, addrs in lm.items():
        for i, (b, a) in sorted(addrs.items()):
            at.setdefault((b if a >= 0x4000 else 0, a), (f, i))
    new_labels, edits, missing, dropped = {}, {}, [], {}

    def label_for(t, prefix):
        f, i = at[t]
        j = i - 1
        while j >= 1 and (not srcs[f][j - 1].strip() or srcs[f][j - 1].strip().startswith(';')
                          or LABEL.match(srcs[f][j - 1])):
            m = LABEL.match(srcs[f][j - 1])
            if m:
                return m[1]
            j -= 1
        return new_labels.setdefault((f, i), f'{prefix}_{t[0]:03X}_{t[1]:04X}')
    for loc, t, prefix in items:
        if loc not in at or t not in at or (loc[0], loc[1] + 2) not in at:
            missing.append((loc, t))
            continue
        f, i = at[loc]
        f2, j = at[(loc[0], loc[1] + 2)]
        if (f, i) in edits:
            continue
        if DW.match(srcs[f][i - 1]):
            continue                   # already a word
        assert f2 == f and j > i, (f, i)
        assert rom_byte(*loc) | rom_byte(loc[0], loc[1] + 1) << 8 == t[1]
        edits[(f, i)] = f'    dw   {label_for(t, prefix)}'
        for k in range(i + 1, j):
            m = LABEL.match(srcs[f][k - 1])
            if m:                      # a label inside the word (from junk "code"): uses become raw
                dropped[m[1]] = loc[1] + 1
                edits[(f, k)] = None
            elif k in lm[f]:
                edits[(f, k)] = None   # the word's second byte
    for f in srcs:
        res = []
        for i, line in enumerate(srcs[f], 1):
            if (f, i) in new_labels:
                if res and res[-1].strip():
                    res.append('')
                res.append(new_labels[(f, i)] + ':')
            new = edits.get((f, i), line)
            if new is not None:
                res.append(new)
        text = '\n'.join(res)
        for name, addr in dropped.items():
            text = re.sub(r'\b%s\b' % name, f'${addr:04X}', text)
        if text != '\n'.join(srcs[f]):
            open(os.path.join(ROOT, f), 'w').write(text)
    print(f'{len(dropped)} labels inside words dropped')
    print(f'{sum(e is not None for e in edits.values())} data words now use labels, {len(new_labels)} labels added, {len(missing)} not placed')
    for loc, t in missing[:20]:
        print(f'  {loc[0]:02X}:{loc[1]:04X} -> {t[0]:02X}:{t[1]:04X}')


LABEL_OPERAND = re.compile(r'\b(?:Call|Jump|jr|Data|Song\w*|Frame|ObjFrames|Gfx|Tilemap|Text|FontDigits)_\w+')


def known_data():
    """(bank, address) bytes known to be data: the emulator log's reads, the
    sound effect streams (tools/effect_data.json), the object records and
    frame lists, and the sprite frames the emulator drew (gfx/sprites/frames.json)."""
    import json
    out = set(log_data())
    eff = os.path.join(ROOT, 'tools', 'effect_data.json')
    if os.path.exists(eff):
        for b, a, n in json.load(open(eff)):
            out |= {(b, a + i) for i in range(n)}
    for loc, t, prefix in object_words():
        out |= {loc, (loc[0], loc[1] + 1)}
        if prefix == 'Frame':
            b, a = t
            k = 0
            while a + 4 * k + 3 < 0x8000:
                out |= {(b, a + 4 * k + j) for j in range(4)}
                if rom_byte(b, a + 4 * k + 3) & 0x0F:
                    break
                k += 1
    for f in json.load(open(os.path.join(ROOT, 'gfx', 'sprites', 'frames.json'))):
        b, a = f['bank'] if f['addr'] >= 0x4000 else 0, f['addr']
        out |= {(b, a + i) for i in range(4 * len(f['entries']))}
    return out


def junk_data():
    """Unreached "instructions" that are really data (they overlap known_data())
    and have a label operand: write them as DB, so the bytes don't change when
    the label's target moves."""
    tr, code, words = code_layout()
    data = known_data()
    lm = linemap.linemap()
    n = 0
    for f, addrs in lm.items():
        src = open(os.path.join(ROOT, f)).read().split('\n')
        changed = False
        for i, (b, a) in addrs.items():
            k = (b if a >= 0x4000 else 0, a)
            text = src[i - 1]
            code_part = text.split(';')[0]
            if k in code or not INSTR.match(text) or not LABEL_OPERAND.search(code_part):
                continue
            size = line_len(text, b, a)
            if not size or not any((k[0], a + j) in data for j in range(size)):
                continue
            bs = ', '.join(f'${rom_byte(k[0], a + j):02X}' for j in range(size))
            src[i - 1] = f'    DB   {bs}'.ljust(50) + f'; ${a:04X}: data, not code'
            changed = True
            n += 1
        if changed:
            open(os.path.join(ROOT, f), 'w').write('\n'.join(src))
    print(f'{n} unreached lines that are data written as DB')


def cross_junk():
    """Shift each bank by one byte (tools/shift_test.py) and find bytes in the
    other banks that change although no reached code holds them: unreached
    "instructions" whose label operand points into the moved bank. Write
    those lines as DB (they are data, or dead code)."""
    import shift_test, tempfile
    tr, code, words = code_layout()
    cb = {(b, a + i) for (b, a), n in code.items() for i in range(n)} | \
         {(b, a + i) for (b, a) in words for i in (0, 1)}
    orig = ROM
    hit = set()
    banks = [0] + [b for b in range(1, 0x20) if os.path.exists(os.path.join(ROOT, f'bank_{b:03x}.asm'))]
    for bank in banks:
        out = os.path.join(tempfile.mkdtemp(), 's.gb')
        shift_test.build(bank, 1, 182 if bank == 0 else None, out)
        new = open(out, 'rb').read()
        for o in range(0x150, len(orig)):
            k = (o // 0x4000 if o >= 0x4000 else 0, o % 0x4000 + (0x4000 if o >= 0x4000 else 0))
            if k[0] != bank and orig[o] != new[o] and k not in cb:
                hit.add(k)
        print(f'bank {bank:02X}: {len(hit)} bytes so far', flush=True)
    lm = linemap.linemap()
    n = 0
    for f, addrs in lm.items():
        src = open(os.path.join(ROOT, f)).read().split('\n')
        changed = False
        for i, (b, a) in addrs.items():
            k = (b if a >= 0x4000 else 0, a)
            text = src[i - 1]
            if k in code or not INSTR.match(text):
                continue
            size = line_len(text, b, a)
            if not size or not any((k[0], a + j) in hit for j in range(size)):
                continue
            bs = ', '.join(f'${rom_byte(k[0], a + j):02X}' for j in range(size))
            src[i - 1] = f'    DB   {bs}'.ljust(50) + f'; ${a:04X}: data, not code'
            changed = True
            n += 1
        if changed:
            open(os.path.join(ROOT, f), 'w').write('\n'.join(src))
    left = [k for k in hit]
    print(f'{n} unreached lines with labels into other banks written as DB')


def report():
    """Raw ROM addresses still in reached code, by kind and bank."""
    import collections
    tr, code, words = code_layout()
    lm = linemap.linemap()
    count = collections.Counter()
    samples = {}
    for f, addrs in lm.items():
        src = open(os.path.join(ROOT, f)).read().split('\n')
        for i, (b, a) in addrs.items():
            k = (b if a >= 0x4000 else 0, a)
            text = src[i - 1].split(';')[0]
            if k in words and re.search(r'\$[0-9A-F]{4}', text):
                kind = 'dw (table)'
            elif k in code:
                m = re.match(r'\s+(\w+)\s+(.*)', text)
                if not m:
                    continue
                op, args = m[1], m[2]
                v = re.search(r'\$([0-9A-Fa-f]{4})\b', args)
                if not v or '[' in args and op != 'ld' or re.search(r'\[\$[0-9A-Fa-f]{4}\]', args):
                    continue
                v = int(v[1], 16)
                if v >= 0x8000:
                    continue
                if op in ('jp', 'jr', 'call'):
                    kind = op
                elif op == 'ld':
                    reg = args.split(',')[0].strip()
                    kind = f'ld {reg}, ' + ('$4000-$7FFF' if v >= 0x4000 else '$0000-$3FFF')
                else:
                    continue
            else:
                continue
            count[(kind, f)] += 1
            samples.setdefault(kind, f'{f}:{i}: {src[i - 1].strip()[:60]}')
    kinds = collections.Counter()
    for (kind, f), n in count.items():
        kinds[kind] += n
    for kind, n in kinds.most_common():
        print(f'{n:6d}  {kind:24s} e.g. {samples[kind]}')


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'report'
    if cmd == 'align':
        align(sys.argv[2:] or None)
    elif cmd == 'labels':
        labels()
    elif cmd == 'crossjunk':
        cross_junk()
    elif cmd == 'junkdata':
        junk_data()
    elif cmd == 'objects':
        data_words(object_words())
    elif cmd == 'pointers':
        banks = {int(b, 16) for b in sys.argv[2:]} or None
        tr, refs = pointer_refs(banks)
        align(cuts={t for _, t, _ in refs})
        labels(refs)
    elif cmd == 'report':
        report()
    elif cmd == 'evidence':
        evidence()
    else:
        raise SystemExit(__doc__)
