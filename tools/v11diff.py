"""Compare the source (version 1.0) with the version 1.1 ROM, line by line.

    python3 tools/v11diff.py [BANK...]

Walks each bank file's lines (addresses from tools/linemap.py) alongside the
v1.1 ROM. A line matches if v1.1 has the same bytes there, except operands that
are labels (they follow the code wherever it moved: those bytes may differ, as
may jr offsets). At a mismatch it looks for the nearest place where SYNC lines
in a row match again and reports the lines in between as one edit, with the
v1.1 bytes disassembled. Lines already inside IF DEF(V11) blocks are read as
the build sees them, so after an edit is written into the source the bank is
compared as v1.1 would be built (assemble with -DV11 for the addresses).
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import linemap

ROOT = linemap.ROOT
V10 = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')
V11 = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.1) [S].gb')
SYNC = 8
INSTR = re.compile(r'\s+(ld|ldh|jp|jr|call|add|adc|sub|sbc|and|or|xor|cp|inc|dec|push|pop|ret|reti|rst|'
                   r'nop|halt|stop|di|ei|rla|rra|rlca|rrca|cpl|ccf|scf|daa|bit|res|set|rl|rr|rlc|rrc|'
                   r'sla|sra|srl|swap)\b')
LABEL = re.compile(r'(?<![$\w])([A-Za-z_][\w.]*)')
HW_REG = re.compile(r'^r[A-Z][A-Z0-9_]*$')      # hardware.inc register names, not labels
NOT_LABELS = {'a', 'b', 'c', 'd', 'e', 'h', 'l', 'af', 'bc', 'de', 'hl', 'sp', 'z', 'nz', 'nc',
              'hli', 'hld', 'BANK', 'HIGH', 'LOW', 'DB', 'db', 'dw', 'DW', 'ds'}


def lines_of(bank_file, rom_path, defines):
    """[(line number, text, address, length)] for the lines that hold bytes, in address order."""
    lm = linemap.linemap([bank_file], defines=defines)[bank_file]
    src = open(os.path.join(ROOT, bank_file)).read().split('\n')
    rows = sorted((a, i) for i, (b, a) in lm.items())
    bank = int(bank_file[5:8], 16)
    out = []
    for k, (a, i) in enumerate(rows):
        nxt = rows[k + 1][0] if k + 1 < len(rows) else None
        if nxt is None or nxt <= a:
            continue
        out.append((i, src[i - 1], a, nxt - a))
    return bank, out


def wild(text, n):
    """Byte positions (of n) that may differ: label operands and jr offsets."""
    code = text.split(';')[0]
    if re.match(r'\s+(ld_hl_asset|decompress_ref)\b', code) and n == 3:
        return {1, 2}
    m = INSTR.match(code)
    if m:
        ops = code[m.end():]
        labels = [x for x in LABEL.findall(ops) if x not in NOT_LABELS and not HW_REG.match(x)]
        if m[1] == 'jr':
            return {1}
        if labels and n == 3:
            return {1, 2}
        if labels and n == 2:
            return {1}
        return set()
    if re.match(r'\s+dw\b', code, re.I):
        items = code.split(None, 1)[1].split(',')
        return {2 * k + j for k, it in enumerate(items) if LABEL.search(it.strip()) and not it.strip().startswith('$')
                for j in (0, 1)}
    return set()


def match(r10, r11, off10, off11, n, w):
    if off11 + n > len(r11):
        return False
    if not all(j in w or r10[off10 + j] == r11[off11 + j] for j in range(n)):
        return False
    # a label operand (a word) can only stand for a ROMX address in 1.1 too
    for j in range(n - 1):
        if j in w and j + 1 in w and (j == 1 or n == 3 or j % 2 == 0):
            v = r11[off11 + j] | r11[off11 + j + 1] << 8
            if not 0x4000 <= v < 0x8000:
                return False
            if n == 3 or j == 1:
                break
    return True


def disasm(rom, bank, addr, end):
    import sm83_table as T
    off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000
    out = []
    while addr < end:
        op = rom[off(addr)]
        if op == 0xCB:
            s, ln = T.cb_instructions[rom[off(addr + 1)]], 2
        else:
            s, ln = T.instructions.get(op, f'db ${op:02X}'), 1
            if 'd16' in s or 'a16' in s:
                v = rom[off(addr + 1)] | rom[off(addr + 2)] << 8
                s, ln = s.replace('d16', f'${v:04X}').replace('a16', f'${v:04X}'), 3
            elif 'r8' in s:
                v = rom[off(addr + 1)]
                v = v - 256 if v > 127 else v
                s, ln = re.sub(r'(pc)?\+?r8', f'${addr + 2 + v:04X}', s), 2
            elif 'd8' in s or 'a8' in s:
                v = rom[off(addr + 1)]
                s, ln = s.replace('d8', f'${v:02X}').replace('a8', f'${v:02X}'), 2
        out.append(f'      {addr:04X}: {rom[off(addr):off(addr) + ln].hex():8} {s}')
        addr += ln
    return out


def diff_bank(bank_file, defines=('V11',)):
    r10 = open(os.path.join(ROOT, 'game_v11.gb' if 'V11' in defines and os.path.exists(os.path.join(ROOT, 'game_v11.gb')) else V10), 'rb').read()
    r11 = open(V11, 'rb').read()
    bank, rows = lines_of(bank_file, V10, defines)
    base = bank * 0x4000 - (0x4000 if bank else 0)
    def romx_only(w, a10, n, text):
        # bank 0 has the same layout in both versions: only $4000-$7FFF operands may differ
        if w == {1, 2} and n == 3 and not re.match(r'\s+dw\b', text, re.I):
            v = r10[base + a10 + 1] | r10[base + a10 + 2] << 8
            return w if 0x4000 <= v < 0x8000 else set()
        if w and re.match(r'\s+dw\b', text, re.I):
            out = set()
            for j in range(0, n - 1, 2):
                if j in w:
                    v = r10[base + a10 + j] | r10[base + a10 + j + 1] << 8
                    if 0x4000 <= v < 0x8000:
                        out |= {j, j + 1}
            return out
        return w
    ws = [romx_only(wild(t, n), a, n, t) for _, t, a, n in rows]
    def walk(bad):
        edits = []
        at = {}          # row index -> its v1.1 address (matched rows)
        k, pos = 0, rows[0][2] if rows else 0
        ok = lambda kk, pp: kk not in bad and match(r10, r11, base + rows[kk][2], base + pp, rows[kk][3], ws[kk])

        def synced(kk, pp):
            for s in range(SYNC):
                if kk + s >= len(rows):
                    return True
                if not ok(kk + s, pp):
                    return False
                pp += rows[kk + s][3]
            return True
        while k < len(rows):
            if rows[k][2] != pos and pos < rows[k][2] and False:
                pass
            if ok(k, pos):
                at[k] = pos
                pos += rows[k][3]
                k += 1
                continue
            # find the nearest resync point: skip dk lines of 1.0 and dp bytes of
            # 1.1, cheapest first (cost = bytes skipped on both sides)
            best = None
            pre = [0]
            for x in range(k, min(k + 400, len(rows))):
                pre.append(pre[-1] + rows[x][3])
            for cost in range(1, 3000):
                for dk in range(len(pre)):
                    if pre[dk] > cost:
                        break
                    kk, pp = k + dk, pos + cost - pre[dk]
                    if kk == len(rows) or synced(kk, pp):
                        best = (kk, pp)
                        break
                if best:
                    break
            if not best:
                edits.append((rows[k][0], rows[-1][0], pos, None))
                break
            kk, pp = best
            edits.append((rows[k][0], rows[kk - 1][0] if kk > k else None, pos, pp))
            k, pos = kk, pp
        return edits, at

    by10 = {r[2]: k for k, r in enumerate(rows)}
    off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000

    def targets(k, rom, addr):
        """Same-bank ROMX targets of row k's label operands, read at addr in rom."""
        text, n = rows[k][1], rows[k][3]
        w = ws[k]
        if not w or not bank:
            return []
        if w == {1}:
            v = rom[off(addr + 1)]
            return [addr + 2 + (v - 256 if v > 127 else v)]
        code = text.split(';')[0]
        m = INSTR.match(code)
        names = [x for x in LABEL.findall(code[m.end():] if m else code.split(None, 1)[1])
                 if x not in NOT_LABELS]
        out = []
        for j, name in zip([j for j in range(0, n - 1, 2) if j in w] if not m else [1], names):
            lb = re.search(r'_([0-9A-F]{2,3})_[0-9A-F]{4}$', name)
            if lb and int(lb[1], 16) == bank:
                out.append(rom[off(addr + j)] | rom[off(addr + j + 1)] << 8)
        return out

    bad = set()
    for _ in range(20):
        edits, at = walk(bad)
        new_bad = set(bad)
        for k, a11 in at.items():
            new_code = [(p0, p1) for _, _, p0, p1 in edits if p1]
            for t10, t11 in zip(targets(k, r10, rows[k][2]), targets(k, r11, a11)):
                k2 = by10.get(t10)
                if not (0x4000 <= t11 < 0x8000):
                    new_bad.add(k)
                elif k2 is not None and k2 in at and at[k2] != t11:
                    new_bad.add(k)
                elif k2 is not None and k2 not in at and not any(p0 <= t11 < p1 for p0, p1 in new_code):
                    # the 1.0 target was changed: the 1.1 target must be in new code
                    new_bad.add(k)
        if new_bad == bad:
            break
        if os.environ.get('V11DEBUG'):
            print(f'  consistency pass: {len(new_bad)} rows inconsistent', file=sys.stderr)
            for k in sorted(new_bad - bad)[:int(os.environ['V11DEBUG'])]:
                print(f'    {rows[k][2]:04X} -> v1.1 {at[k]:04X}: {rows[k][1].split(";")[0].strip()}  10:{[hex(x) for x in targets(k, r10, rows[k][2])]} 11:{[hex(x) for x in targets(k, r11, at[k])]}', file=sys.stderr)
        bad = new_bad
    else:
        print(f'  warning: alignment did not settle ({len(bad)} rows)', file=sys.stderr)
    return bank, rows, edits, r11, at


# --- writing the edits into the source -------------------------------------

def target_of(r11, bank, addr, text, n):
    """The v1.1 target of the label operand of a matched line at v1.1 addr."""
    off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000
    if n == 2:
        v = r11[off(addr + 1)]
        return addr + 2 + (v - 256 if v > 127 else v)
    return r11[off(addr + 1)] | r11[off(addr + 2)] << 8


class Labeler:
    """Names for v1.1 addresses: the label of the matched 1.0 line, or a new label."""
    def __init__(self, bank, rows, at, edits, src):
        self.bank, self.rows, self.src = bank, rows, src
        self.by11 = {a: k for k, a in at.items()}
        self.new_ranges = [(p0, p1) for _, _, p0, p1 in edits if p1]
        self.add = {}        # line number -> label to insert above it
        self.v11 = set()     # v1.1 addresses that need a V11_ label in new code

    def name(self, addr, kind):
        b = self.bank
        if addr < 0x4000 and b:
            return None       # bank 0: same layout in both versions
        if any(p0 <= addr < p1 for p0, p1 in self.new_ranges):
            self.v11.add(addr)
            return f'V11_{b:03X}_{addr:04X}'
        k = self.by11.get(addr)
        if k is None:
            return None
        line = self.rows[k][0]
        if any(p1 == addr for _, p1 in self.new_ranges):
            # right after new code: a label above the line could end up on the new code
            if line not in self.add:
                self.add[line] = f'V11_{b:03X}_{addr:04X}'
            return self.add[line]
        i = line - 2
        while i >= 0 and (not self.src[i].strip() or self.src[i].rstrip().endswith(':')):
            if self.src[i].rstrip().endswith(':') and not self.src[i].startswith(' '):
                return self.src[i].strip()[:-1]
            i -= 1
        a10 = self.rows[k][2]
        lab = {'call': 'Call', 'jp': 'Jump', 'jr': 'jr', 'data': 'Data'}[kind] + f'_{b:03X}_{a10:04X}'
        if line in self.add:
            return self.add[line]
        self.add[line] = lab
        return lab


def render(r11, bank, p0, p1, lab, as_data, breaks=frozenset()):
    """Source lines for v1.1 bytes p0-p1."""
    import sm83_table as T
    off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000
    out = []
    if as_data == 'db':
        for a in range(p0, p1, 8):
            bs = ', '.join(f'${x:02X}' for x in r11[off(a):off(min(a + 8, p1))])
            out.append((a, f'    db   {bs}'))
        return out
    if as_data == 'dw' and not any(p0 < x < p1 and (x - p0) % 2 for x in breaks):
        for a in range(p0, p1 - 1, 2):
            v = r11[off(a)] | r11[off(a + 1)] << 8
            name = lab.name(v, 'jp') if 0x4000 <= v < 0x8000 else None
            out.append((a, f'    dw   {name or f"${v:04X}"}'))
        if (p1 - p0) % 2:
            out.append((p1 - 1, f'    db   ${r11[off(p1 - 1)]:02X}'))
        return out
    a = p0
    while a < p1:
        op = r11[off(a)]
        if op == 0xCB:
            s, ln = T.cb_instructions[r11[off(a + 1)]], 2
        else:
            s = T.instructions.get(op)
            ln = 3 if op in (0x01, 0x11, 0x21, 0x31, 0x08, 0xC2, 0xC3, 0xCA, 0xD2, 0xDA, 0xC4, 0xCC, 0xCD,
                             0xD4, 0xDC, 0xEA, 0xFA) else 2 if ('8' in (s or '') or op == 0x10) else 1
        if s is None or a + ln > p1 or any(a < x < a + ln for x in breaks):
            out.append((a, f'    db   ${op:02X}'))
            a += 1
            continue
        if 'r8' in s and ('jr' in s):
            v = r11[off(a + 1)]
            tgt = a + 2 + (v - 256 if v > 127 else v)
            name = lab.name(tgt, 'jr')
            s = re.sub(r'pc\+r8', name or f'@ {tgt - a:+d}', s)
        elif 'r8' in s:
            v = r11[off(a + 1)]
            s = s.replace('r8', f'{v - 256 if v > 127 else v}')
        elif 'a16' in s or 'd16' in s:
            v = r11[off(a + 1)] | r11[off(a + 2)] << 8
            kind = 'call' if s.startswith('call') else 'jp' if s.startswith('jp') else 'data'
            name = lab.name(v, kind) if (0x4000 <= v < 0x8000 and kind != 'data') or \
                (kind == 'data' and 0x4000 <= v < 0x8000 and s.startswith('ld') and not s.startswith('ld [')
                 and False) else None
            s = s.replace('a16', name or f'${v:04X}').replace('d16', name or f'${v:04X}')
        elif 'a8' in s:
            s = s.replace('a8', f'$FF{r11[off(a + 1)]:02X}')
        elif 'd8' in s:
            s = s.replace('d8', f'${r11[off(a + 1)]:02X}')
        if op == 0x10:
            s = 'stop'
        mn, _, ops = s.partition(' ')
        ops = ', '.join(x.strip() for x in ops.split(',')) if ops else ''
        out.append((a, f'    {mn.ljust(4)} {ops}'.rstrip()))
        a += ln
    return out


def apply_bank(bank_file):
    bank, rows, edits, r11, at = diff_bank(bank_file)
    path = os.path.join(ROOT, bank_file)
    src = open(path).read().split('\n')
    lab = Labeler(bank, rows, at, edits, src)
    rowline = {r[0]: k for k, r in enumerate(rows)}
    ranges = [(p0, p1) for _, _, p0, p1 in edits if p1]
    defined = {l.strip()[:-1]: i + 1 for i, l in enumerate(src)
               if re.match(r'^[A-Za-z_]\w*::?\s*$', l)}
    need = {}        # label -> v1.1 address it must have
    first_row_after = {}
    for k, r in enumerate(rows):
        first_row_after.setdefault(r[0], k)
    def row_after(line):
        for k, r in enumerate(rows):
            if r[0] > line:
                return k
        return None
    for k, (line, text, a10, n) in enumerate(rows):
        if k not in at:
            continue
        code = text.split(';')[0]
        refs = []
        m = INSTR.match(code)
        if m and wild(text, n):
            names = [x for x in LABEL.findall(code[m.end():]) if x not in NOT_LABELS and x in defined]
            if len(names) == 1:
                refs.append((names[0], target_of(r11, bank, at[k], text, n)))
        elif re.match(r'\s+dw\b', code, re.I):
            off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000
            for j, it in enumerate(code.split(None, 1)[1].split(',')):
                it = it.strip()
                if it in defined:
                    a = at[k] + 2 * j
                    refs.append((it, r11[off(a)] | r11[off(a) + 1] << 8))
        for name, tgt in refs:
            if not (0x4000 <= tgt < 0x8000) and bank:
                continue
            kd = row_after(defined[name])
            if kd is not None and at.get(kd) == tgt:
                continue
            need.setdefault(name, tgt)
    breaks = set(need.values())
    for _ in range(10):
        blocks = render_all(edits, src, r11, bank, lab, breaks)
        if lab.v11 <= breaks:
            break
        breaks |= lab.v11
    return write_blocks(path, src, blocks, need, lab, rows, at, r11, bank, ranges, defined)


def render_all(edits, src, r11, bank, lab, breaks):
    blocks = []
    for first, last, p0, p1 in edits:
        if p1 is None:
            raise SystemExit(f'{bank_file}: no resync after line {first}')
        old = src[first - 1:last] if last else []
        kinds = [ln.split(';')[0].split()[0].lower() for ln in old if ln.strip() and ln.startswith(' ')]
        prev = next((src[i].split()[0].lower() for i in range(first - 2, 0, -1)
                     if src[i].startswith(' ') and src[i].split()), '')
        nxt = src[first - 1].split()[0].lower() if src[first - 1].startswith(' ') else ''
        if kinds and all(x == 'dw' for x in kinds) or not kinds and prev == 'dw' and nxt == 'dw':
            as_data = 'dw'
        elif kinds and all(x == 'db' for x in kinds) or not kinds and prev == 'db':
            as_data = 'db'
        else:
            as_data = None
        new = render(r11, bank, p0, p1, lab, as_data, breaks)
        blocks.append((first, last, p0, p1, new))
    return blocks


def write_blocks(path, src, blocks, need, lab, rows, at, r11, bank, ranges, defined):
    # insertion point for pure insertions: above the labels just above `first`
    # if code elsewhere in v1.1 refers to the new code through them
    ops, replaced = [], []
    for first, last, p0, p1, new in reversed(blocks):
        ins = first
        here = {l: a for l, a in need.items() if p0 <= a < p1}
        if last and here:
            # labels just above the replaced lines that move into the new code: take them into ELSE
            i = first - 1
            while i > 0 and (not src[i - 1].strip() or (src[i - 1].rstrip().endswith(':') and not src[i - 1].startswith(' '))):
                i -= 1
            if any(src[j - 1].strip()[:-1] in here for j in range(i + 1, first)):
                first = i + 1
        to_new, to_old = [], []      # labels just above an insertion, by what 1.1 code refers to
        if not last:
            i = first - 1
            while i > 0 and (not src[i - 1].strip() or (src[i - 1].rstrip().endswith(':') and not src[i - 1].startswith(' '))):
                if src[i - 1].rstrip().endswith(':') and not src[i - 1].startswith(' '):
                    name = src[i - 1].strip()[:-1]
                    (to_new if refers_to_new(rows, at, r11, bank, name, p0) else to_old).insert(0, (i, src[i - 1]))
                i -= 1
        lines = ['IF DEF(V11)']
        moved = dict(here)
        for a, l in new:
            if a in lab.v11:
                lines.append(f'V11_{bank:03X}_{a:04X}:')
            for name, na in sorted(moved.items()):
                if na == a:
                    lines.append(name + ':')
            lines.append(l.ljust(50) + f'; v1.1 ${a:04X}')
        if last:
            lines.append('ELSE')
            lines += src[first - 1:last]
        lines.append('ENDC')
        if last:
            ops.append((first, 0, first, last, lines))
        elif to_old:
            # new-code labels, the new code, then the labels that stay on the old instruction
            top = min(j for j, _ in to_new + to_old)
            keep = [l for j, l in enumerate(src[top - 1:first - 1], top)
                    if j not in {x for x, _ in to_new + to_old}]
            ops.append((top, 0, top, first - 1, keep + [l for _, l in to_new] + lines + [l for _, l in to_old]))
        else:
            ops.append((first, 0, first, None, lines))
        replaced.append((first, last))
    # labels for v1.1 targets in matched 1.0 code; at the same line the label goes
    # directly above the line, below an insertion
    for line, name in lab.add.items():
        ops.append((line, 1, None, None, [name + ':']))
    covered = [(b[0], b[1]) for b in replaced]
    by11 = {a: k for k, a in at.items()}
    for name, tgt in need.items():
        if not any(p0 <= tgt < p1 for p0, p1 in ranges):
            k2 = by11.get(tgt)
            if k2 is None:
                print(f'  warning: {name} -> v1.1 {tgt:04X} is not at a line start')
                continue
            ops.append((rows[k2][0], 1, None, None, ['IF DEF(V11)', name + ':', 'ENDC']))
        d = defined[name]
        if not any(f <= d <= l for f, l in covered if l):
            ops.append((d, 2, d, d, ['IF !DEF(V11)', src[d - 1], 'ENDC']))
    for at_line, kind, first, last, lines in sorted(ops, key=lambda o: (o[0], o[1]), reverse=True):
        if kind in (0, 2) and last:
            src[first - 1:last] = lines
        else:
            src[at_line - 1:at_line - 1] = lines
    open(path, 'w').write('\n'.join(src))
    return len(blocks)


BANK0_ROWS = []


def refers_to_new(rows, at, r11, bank, name, p0):
    """Does v1.1 code refer to the new code at p0 through this label? Looks at
    this bank's matched lines, then bank 0 (same layout in both versions)."""
    pat = re.compile(r'[\s,]' + re.escape(name) + r'\b')
    for k, (line, text, a10, n) in enumerate(rows):
        if k in at and pat.search(text.split(';')[0]):
            return target_of(r11, bank, at[k], text, n) == p0
    if not BANK0_ROWS:
        BANK0_ROWS.extend(lines_of('bank_000.asm', V10, ('V11',))[1])
    for line, text, a10, n in BANK0_ROWS:
        code = text.split(';')[0]
        if pat.search(code) and INSTR.match(code) and n == 3:
            return (r11[a10 + 1] | r11[a10 + 2] << 8) == p0
    return False


LEN3 = {0x01, 0x11, 0x21, 0x31, 0x08, 0xC2, 0xC3, 0xCA, 0xD2, 0xDA, 0xC4, 0xCC, 0xCD,
        0xD4, 0xDC, 0xEA, 0xFA}


def decode(rom, bank, p0, p1):
    """[(addr, bytes)] instructions of rom from p0 to p1 (opcode lengths only)."""
    off = lambda a: a if a < 0x4000 else bank * 0x4000 + a - 0x4000
    out, a = [], p0
    while a < p1:
        op = rom[off(a)]
        n = 3 if op in LEN3 else 2 if op in (0xCB, 0x10, 0x06, 0x0E, 0x16, 0x1E, 0x26, 0x2E, 0x36, 0x3E, 0x18,
                                              0x20, 0x28, 0x30, 0x38, 0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE,
                                              0xF6, 0xFE, 0xE0, 0xF0, 0xE8, 0xF8) else 1
        out.append((a, rom[off(a):off(a) + n]))
        a += n
    return out


def find_pointers(banks):
    """Raw ROMX operands in 1.0 lines that v1.1 changed by exactly the shift of
    their target: real pointers. -> [(file, line, raw text, target bank, 1.0 addr)]"""
    import difflib
    diffs = {b: diff_bank(f'bank_{b:03x}.asm') for b in banks}
    maps = {}
    for b, (bank, rows, edits, r11, at) in diffs.items():
        by10 = {r[2]: k for k, r in enumerate(rows)}
        maps[b] = {a10: at[k] for a10, k in by10.items() if k in at}
    found = []
    for b, (bank, rows, edits, r11, at) in diffs.items():
        f = f'bank_{b:03x}.asm'
        k_of = {r[0]: k for k, r in enumerate(rows)}
        for first, last, p0, p1 in edits:
            if not last or not p1:
                continue
            old = [rows[k_of[l]] for l in range(first, last + 1) if l in k_of]
            if not all(INSTR.match(r[1]) for r in old):
                continue
            r10 = open(V10, 'rb').read()
            o = lambda a: a if a < 0x4000 else b * 0x4000 + a - 0x4000
            oldi = [(r, r10[o(r[2]):o(r[2]) + r[3]]) for r in old]
            newi = decode(r11, b, p0, p1)
            key = lambda bs: bs[:1] if len(bs) == 3 else bs
            sm = difflib.SequenceMatcher(None, [key(x[1]) for x in oldi], [key(x[1]) for x in newi], autojunk=False)
            for tag, i1, i2, j1, j2 in sm.get_opcodes():
                if tag != 'equal':
                    continue
                for (r, ob), (a11, nb) in zip(oldi[i1:i2], newi[j1:j2]):
                    if len(ob) != 3 or ob == nb:
                        continue
                    m = re.search(r'\$([0-9A-F]{4})\b', r[1].split(';')[0])
                    v10, v11 = ob[1] | ob[2] << 8, nb[1] | nb[2] << 8
                    if not m or int(m[1], 16) != v10 or not (0x4000 <= v10 < 0x8000):
                        continue
                    hits = [tb for tb, mp in maps.items() if mp.get(v10) == v11]
                    if len(hits) == 1:
                        found.append((f, r[0], m[0], hits[0], v10))
                    else:
                        print(f'  {f}:{r[0]} ${v10:04X} -> ${v11:04X}: target bank unclear {hits}')
    return found


def label_pointers(found):
    """Give each found pointer target a label (or reuse one) and use it in the operand."""
    import linemap as LM
    by_file = {}
    for f, line, raw, tb, v10 in found:
        by_file.setdefault(f, []).append((line, raw, tb, v10))
    targets = {(tb, v10) for _, _, _, tb, v10 in found}
    names = {}
    lm = LM.linemap()
    for tb, v10 in sorted(targets):
        tf = f'bank_{tb:03x}.asm'
        src = open(os.path.join(ROOT, tf)).read().split('\n')
        line = next(i for i, (bb, a) in lm[tf].items() if a == v10)
        i = line - 2
        name = None
        while i >= 0 and (not src[i].strip() or (src[i].rstrip().endswith(':') and not src[i].startswith(' '))):
            if src[i].rstrip().endswith(':') and not src[i].startswith(' '):
                name = src[i].strip().rstrip(':')
                break
            i -= 1
        if not name:
            name = f'Data_{tb:03X}_{v10:04X}'
            src.insert(line - 1, name + ':')
            open(os.path.join(ROOT, tf), 'w').write('\n'.join(src))
            lm = LM.linemap()
        names[(tb, v10)] = name
    lm = LM.linemap()
    for f, line, raw, tb, v10 in found:
        pass
    for f in sorted(by_file):
        src = open(os.path.join(ROOT, f)).read().split('\n')
        for line, raw, tb, v10 in by_file[f]:
            # the line moved if labels were inserted above it: find it by its address comment
            i = next(k for k, l in enumerate(src) if re.search(rf'; \${line_addr(f, line):04X}:', l))
            code, _, comment = src[i].partition(';')
            new = code.replace(raw, names[(tb, v10)], 1)
            src[i] = new.rstrip().ljust(49) + ' ;' + comment if comment else new
        open(os.path.join(ROOT, f), 'w').write('\n'.join(src))
    return names


LINE_ADDR = {}


def line_addr(f, line):
    return LINE_ADDR[(f, line)]


def main():
    if '--pointers' in sys.argv:
        banks = [int(x, 16) for x in sys.argv[1:] if not x.startswith('--')]
        found = find_pointers(banks)
        import linemap as LM
        lm = LM.linemap()
        for f, line, raw, tb, v10 in found:
            LINE_ADDR[(f, line)] = lm[f][line][1]
        for x in found:
            print(f'  {x[0]}:{x[1]} {x[2]} -> bank {x[3]:02X}')
        names = label_pointers(found)
        print(f'{len(found)} pointers, {len(names)} targets labelled')
        return
    if '--apply' in sys.argv:
        for x in [a for a in sys.argv[1:] if not a.startswith('--')]:
            f = f'bank_{int(x, 16):03x}.asm'
            print(f, apply_bank(f), 'edits written')
        return
    banks = [int(x, 16) for x in sys.argv[1:]] or [b for b in range(0x20)
                                                     if os.path.exists(os.path.join(ROOT, f'bank_{b:03x}.asm'))]
    for b in banks:
        f = f'bank_{b:03x}.asm'
        bank, rows, edits, r11, _ = diff_bank(f)
        src = open(os.path.join(ROOT, f)).read().split('\n')
        print(f'== {f}: {len(edits)} edits')
        for first, last, p0, p1 in edits:
            print(f'  lines {first}-{last if last else "(none)"} -> v1.1 {p0:04X}-{(p1 or 0):04X}')
            if last:
                for i in range(first, last + 1):
                    print('      - ' + src[i - 1].split(';')[0].rstrip()[:70])
            if p1:
                print('\n'.join(disasm(r11, bank, p0, p1)[:40]))


if __name__ == '__main__':
    main()
