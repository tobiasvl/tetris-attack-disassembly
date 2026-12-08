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
                    (0, 0x043B): 'hl', (0, 0x045E): 'hl', (0, 0x0458): 'hl'}   # decompressors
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


def used_as_pointer(tr, src, reg):
    """Does the code after `ld reg, X` at src read through the pair (or a pair it
    was copied to, e.g. ld d, h / ld e, l), or pass it to a pointer-taking
    routine, before all copies are overwritten? Straight-line scan of up to 16
    instructions: falls through conditional jumps, follows jr, stops at jp/ret."""
    bank, a = src
    a += 3
    regs = {reg}
    for _ in range(16):
        op = tr.byte(bank, a)
        if any(op in READS[r] for r in regs):
            return True
        if op in (0xCD, 0xC3) or op in codemap.CALL_CC:
            t = tr.resolve(bank, None, tr.word(bank, a + 1))
            if t in POINTER_ROUTINES and POINTER_ROUTINES[t] in regs:
                return True
            if op == 0xC3:
                return False
        if op == 0x18:                # jr: follow
            r = tr.byte(bank, a + 1)
            a = a + 2 + (r - 256 if r > 127 else r)
            continue
        if op in COPIES and COPIES[op][0] in regs:
            regs.add(COPIES[op][1])
        else:
            regs -= {r for r in regs if op in WRITES[r]}
        if not regs or op in (0xC9, 0xD9, 0xE9, 0xEF) or op in codemap.JP_CC:
            return False
        a += codemap.oplen(op) if op not in (0xCB, 0x10) else 2
    return False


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
             '#   main-bank = a bank-0 jump whose bank was taken to be the main bank 1',
             '# A passing tools/shift_test.py for the target bank supports a guess, but only',
             '# for code the emulator check route runs (it skips e.g. Puzzle levels 3-6,',
             '# two-player link mode and most difficulty levels).',
             '']
    for src, t, raw in sorted(refs):
        lines.append(f'{src[0]:02X}:{src[1]:04X} ld -> {t[0]:02X}:{t[1]:04X}  {EVIDENCE[src]}')
    for s, k, t, raw in sorted(r for r in tr.refs if r[2] and r[0][0] == 0 and r[3] in tr.by_log and r[1] != 'ld'):
        lines.append(f'{s[0]:02X}:{s[1]:04X} {k} -> {t[0]:02X}:{t[1]:04X}  main-bank')
    open(os.path.join(ROOT, 'tools', 'pointers.txt'), 'w').write('\n'.join(lines) + '\n')
    print(f'{len(lines) - 7} entries in tools/pointers.txt')


def labels(pointers=()):
    """Give every jp/call/jr target and jump-table entry of reached code a label,
    and the targets of the given pointer loads (pointer_refs())."""
    tr, code, words = code_layout()
    ptr_src = {s for s, _, _ in pointers}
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
