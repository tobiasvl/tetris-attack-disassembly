"""The music data in bank 8: songs, order lists, patterns and the tables they point to.

    python3 tools/music.py check [BANK]     parse the songs in the original ROM, print a summary
    python3 tools/music.py relabel BANK     rewrite the song data in bank_00B.asm with labels (one-off)

There are two copies of the same driver: bank 8 plays songs 1-28 (08:4214),
bank 7 songs 29-35 (07:68D7); 00:1500 picks one by the song number in [$D368].
Each has a table of all 35 slots; the slots the other bank plays point at a
dummy ($7C70 in bank 8, garbage bytes) or at song 35's header (bank 7).

Format:
  SongTable_BB         35 dw song headers
  song header          db transpose ([$D300]); dw length table ([$D301]);
                       dw order list for each of the 4 channels ($0000 = channel unused)
  order list           dw pattern ...; a word with high byte $00 ends the song,
                       high byte $FF is followed by dw where the list continues (loop)
  pattern              bytes until $00:
                         $9D a b c   instrument; on channel 3 (wave) dw a b = wave table (16 bytes)
                         $9E dw      new length table
                         $9F t       transpose
                         $9B n / $9C loop n times / loop end
                         $Ax note    length = entry x of the length table, then the note
                         other       a note with the current length
Every word the driver follows is written as a label, so the data can move.
"""
import os, re, sys

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
ROM = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')
SONGS = 35
# table: SongTable; unused: a slot target that isn't a song header; start/end: the
# regenerated stretch of song data (after the driver's tables); keep: labels there
# the driver uses.
CONFIG = {8: dict(table=0x4153, unused=0x7C70, start=0x48EF, end=0x7CF0, keep={0x4955: 'Data_008_4955'}),
          7: dict(table=0x6816, unused=None, start=0x6FC4, end=0x7F71, keep={0x702A: 'Data_007_702A'})}
BANK = 8
PREFIX = {'song': 'Song', 'order': 'SongOrder', 'pattern': 'SongPattern',
          'lengths': 'SongLengths', 'wave': 'SongWave'}


def parse(rom):
    b = lambda a: rom[BANK * 0x4000 + a - 0x4000]
    w = lambda a: b(a) | b(a + 1) << 8
    ptrs, kinds = {}, {}

    def point(at, target, kind):
        ptrs[at] = target
        kinds.setdefault(target, kind)
    orders, patterns = set(), set()
    for i in range(SONGS):
        s = w(CONFIG[BANK]['table'] + 2 * i)
        if s == CONFIG[BANK]['unused']:
            point(CONFIG[BANK]['table'] + 2 * i, s, 'wave')      # the slot points into the wave tables
            continue
        point(CONFIG[BANK]['table'] + 2 * i, s, 'song')
        point(s + 1, w(s + 1), 'lengths')
        for c in range(4):
            o = w(s + 3 + 2 * c)
            if o:
                point(s + 3 + 2 * c, o, 'order')
                orders.add((o, c))
    for o, c in sorted(orders):
        a = o
        while True:
            v = w(a)
            if v >> 8 == 0:
                break
            if v >> 8 == 0xFF:
                point(a + 2, w(a + 2), 'order')
                break
            point(a, v, 'pattern')
            patterns.add((v, c))
            a += 2
    for p, c in sorted(patterns):
        a = p
        while b(a):
            op = b(a)
            if op == 0x9D:
                if c == 2:
                    point(a + 1, w(a + 1), 'wave')
                a += 4
            elif op == 0x9E:
                point(a + 1, w(a + 1), 'lengths')
                a += 3
            elif op in (0x9F, 0x9B) or op & 0xF0 == 0xA0:
                a += 2
            else:
                a += 1
    return ptrs, kinds


def label(t, kinds):
    return CONFIG[BANK]['keep'].get(t) or f'{PREFIX[kinds[t]]}_{BANK:02X}_{t:04X}'


def emit(rom, start, end, ptrs, kinds):
    b = lambda a: rom[BANK * 0x4000 + a - 0x4000]
    out, row = [], []
    targets = set(kinds) | set(CONFIG[BANK]['keep'])

    def flush():
        if row:
            out.append('    db   ' + ', '.join(f'${x:02X}' for x in row))
            row.clear()
    a = start
    while a < end:
        if a in targets and a != start or a == start and a in targets:
            flush()
            out.append(f'{label(a, kinds)}:')
        if a in ptrs:
            flush()
            out.append(f'    dw   {label(ptrs[a], kinds)}')
            a += 2
            continue
        row.append(b(a))
        if len(row) == 16:
            flush()
        a += 1
    flush()
    return out


def relabel():
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import linemap
    rom = open(ROM, 'rb').read()
    ptrs, kinds = parse(rom)
    f = f'bank_{BANK:03x}.asm'
    cfg = CONFIG[BANK]
    lm = linemap.linemap([f])[f]
    at = {a: i for i, (bk, a) in lm.items() if bk == BANK}
    starts = sorted(at)
    src = open(os.path.join(ROOT, f)).read().split('\n')
    end_line = next(i for i, l in enumerate(src, 1) if 'bytes of free space start at' in l)
    table = cfg['table']
    for lo, hi in ((cfg['start'], cfg['end']), (table, table + 2 * SONGS)):
        # widen to whole lines; bytes past the table become db
        lo = max(a for a in starts if a <= lo)
        hi = min((a for a in starts if a >= hi), default=cfg['end'])
        first = at[lo]
        last = at[hi] if hi in at and hi != cfg['end'] else end_line
        while last > first and not src[last - 2].strip():
            last -= 1
        body = emit(rom, lo, hi, ptrs, kinds)
        if lo == table:
            body = [f'SongTable_{BANK:02X}::'] + [l for l in body if not l.endswith(':')]
        # drop the old label line just above (e.g. Data_008_4153)
        while first > 1 and re.match(r'^\w+:', src[first - 2]):
            first -= 1
        src[first - 1:last - 1] = body + ['']
    open(os.path.join(ROOT, f), 'w').write('\n'.join(src))
    print(f'now replace the driver\'s ld hl, ${table:04X} with SongTable_{BANK:02X}')


def check():
    global BANK
    BANK = int(sys.argv[2], 16) if len(sys.argv) > 2 else BANK
    import collections
    ptrs, kinds = parse(open(ROM, 'rb').read())
    print(collections.Counter(kinds.values()), len(ptrs), 'pointers')
    bad = {hex(a): hex(t) for a, t in ptrs.items() if not 0x4000 <= t < 0x8000}
    print('outside the bank:', bad or 'none')


if __name__ == '__main__':
    if len(sys.argv) > 2:
        BANK = int(sys.argv[2], 16)
    {'check': check, 'relabel': relabel}[sys.argv[1] if len(sys.argv) > 1 else 'check']()
