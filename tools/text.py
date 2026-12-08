#!/usr/bin/env python3
"""Dialogue text: render text/dialogue.txt with the fonts in gfx/fonts/ into
the game's pre-rendered 1bpp message format, and extract it from the ROM.

  tools/text.py build TEXTFILE OUTDIR     write OUTDIR/text_BB_AAAA.bin for every message
  tools/text.py extract [--force]         write text/dialogue.txt from the original ROM

Message format (what the game reads): a stream of 8-byte records. A normal
record is one 8x8 tile, one byte per pixel row, leftmost pixel in bit 7.
  $FF,$00...          newline
  $FF,$FF,$00...      new page (waits for a button)
  $FF,$FF,$FF,$00...  end
So a tile whose top row is all black ($FF) can't be drawn.

Text file format: see the comments at the top of text/dialogue.txt.
"""
import glob
import json
import os
import re
import sys

from PIL import Image

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
FONT_DIR = os.path.join(ROOT, 'gfx', 'fonts')
FONTS = ('regular', 'bold', 'title')
ROM = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')

# Tiles per line, by line number within a page. The bank-D renderer (hints)
# draws two lines of 12 tiles at $8800/$88C0; the others draw at
# $9500/$95B0/$9650, and the page is cleared up to $9700.
LINE_TILES = {'hint': (12, 12), 'dialogue': (11, 10, 11)}

PUNCTUATION = set('.,!?”’…:;)')


def layout_for(label):
    return 'hint' if label.startswith('Text_0D_') else 'dialogue'


# ---------------------------------------------------------------- fonts

class Font:
    def __init__(self, name):
        self.name = name
        self.glyphs = {}   # token -> list of columns (8-tuples of 0/1)
        self.kern = {}
        self.space = None
        self.cells = {}    # token -> (row, column) in the PNG
        rows = []
        for n, line in enumerate(open(os.path.join(FONT_DIR, name + '.txt'), encoding='utf-8'), 1):
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            word, *args = line.split()
            if word == 'space':
                self.space = int(args[0])
            elif word == 'row':
                rows.append(args)
            elif word == 'kern':
                self.kern[(args[0], args[1])] = int(args[2])
            else:
                sys.exit(f'gfx/fonts/{name}.txt:{n}: unknown line "{line}"')
        im = Image.open(os.path.join(FONT_DIR, name + '.png')).convert('RGBA')
        px = im.load()
        ink = lambda x, y: px[x, y][3] >= 128 and sum(px[x, y][:3]) < 3 * 128
        for r, row in enumerate(rows):
            for c, tok in enumerate(row):
                self.cells[tok] = (r, c)
                cols = [tuple(int(ink(c * 8 + x, r * 8 + y)) for y in range(8)) for x in range(8)]
                while cols and not any(cols[-1]):
                    cols.pop()
                if cols:
                    self.glyphs[tok] = cols

    def gap(self, a, b):
        return self.kern.get((a, b), 1)


_fonts = {}


def font(name):
    if name not in _fonts:
        _fonts[name] = Font(name)
    return _fonts[name]


# ---------------------------------------------------------------- text file

HEADER = re.compile(r'^\[(Text_[0-9A-F]{2}_[0-9A-F]{4})\]\s*$')


def parse_file(path):
    """{label: [page, ...]}, page = [(line number, text), ...]"""
    msgs, cur, page = {}, None, None
    for n, line in enumerate(open(path, encoding='utf-8'), 1):
        line = line.rstrip('\n').rstrip()
        if line.startswith('#'):
            continue
        m = HEADER.match(line)
        if m:
            cur = msgs.setdefault(m[1], [])
            page = None
            continue
        if cur is None:
            if line:
                sys.exit(f'{path}:{n}: text before the first [Text_...] header')
            continue
        if not line:
            page = None
            continue
        if page is None:
            page = []
            cur.append(page)
        page.append((n, line))
    return msgs


def tokenize(text, where):
    """-> (font name, [('g', token) | ('sp',) | ('adj', n)])"""
    fname, toks, i = 'regular', [], 0
    while i < len(text):
        c = text[i]
        if c == '{':
            j = text.find('}', i)
            if j < 0:
                sys.exit(f'{where}: missing }}')
            code = text[i + 1:j]
            i = j + 1
            if code in FONTS:
                fname = code
            elif re.fullmatch(r'[+-]\d+', code):
                toks.append(('adj', int(code)))
            else:
                toks.append(('g', code))
            continue
        i += 1
        if c == ' ':
            toks.append(('sp',))
        elif c == '"':
            prev = toks[-1] if toks else None
            toks.append(('g', '“' if prev is None or prev[0] == 'sp' else '”'))
        elif c == "'":
            toks.append(('g', '’'))
        else:
            toks.append(('g', c))
    return fname, toks


def render_line(f, toks, where):
    """-> list of 8 rows of pixels (lists), width in pixels"""
    x, last, placed = 0, None, []
    for t in toks:
        if t[0] == 'adj':
            x += t[1]
        elif t[0] == 'sp':
            if last is not None:
                x += 1
            x += f.space
            last = None
        else:
            g = f.glyphs.get(t[1])
            if g is None:
                name = t[1] if len(t[1]) == 1 else '{' + t[1] + '}'
                if t[1] in f.cells:
                    r, c = f.cells[t[1]]
                    hint = (f'draw it in gfx/fonts/{f.name}.png, row {r + 1}, column {c + 1} '
                            f'(the empty 8x8 cell at x={c * 8}, y={r * 8})')
                else:
                    hint = f'add it to a row in gfx/fonts/{f.name}.txt and draw it in the matching cell of {f.name}.png'
                sys.exit(f'{where}: font "{f.name}" has no glyph {name}; {hint}')
            if last is not None:
                x += f.gap(last, t[1])
            if x < 0:
                sys.exit(f'{where}: text starts left of the line')
            placed.append((x, g))
            x += len(g)
            last = t[1]
    width = max((px + len(g) for px, g in placed), default=0)
    rows = [[0] * width for _ in range(8)]
    for px, g in placed:
        for dx, col in enumerate(g):
            for y in range(8):
                rows[y][px + dx] |= col[y]
    return rows, width


def wrap(f, toks, limit_px, where):
    """Split a token list at spaces so that each part fits in limit_px (a
    function of the part's index). Returns a list of token lists."""
    parts = []
    while True:
        limit = limit_px(len(parts))
        if render_line(f, toks, where)[1] <= limit:
            parts.append(toks)
            return parts
        cut = None
        for i, t in enumerate(toks):
            if t[0] == 'sp' and render_line(f, toks[:i], where)[1] <= limit:
                cut = i
        if cut is None:
            sys.exit(f'{where}: a word is too wide for the line ({limit} pixels)')
        parts.append(toks[:cut])
        rest = toks[cut:]
        while rest and rest[0][0] == 'sp':
            rest = rest[1:]
        toks = rest


def build_message(label, pages):
    limits = LINE_TILES[layout_for(label)]
    out_pages = []   # list of pages, each a list of (rows, width, where)
    for page in pages:
        lines = []
        for n, text in page:
            where = f'text/dialogue.txt, line {n} ({label})'
            fname, toks = tokenize(text, where)
            f = font(fname)
            # A line that is too long continues on the next line; lines past
            # the last one of a page continue on a new page.
            for part in wrap(f, toks, lambda k: limits[(len(lines) + k) % len(limits)] * 8, where):
                if len(lines) == len(limits):
                    out_pages.append(lines)
                    lines = []
                rows, width = render_line(f, part, where)
                lines.append((rows, width, where))
        out_pages.append(lines)
    data = bytearray()
    for pi, lines in enumerate(out_pages):
        for li, (rows, width, where) in enumerate(lines):
            if width > limits[li] * 8:
                sys.exit(f'{where}: line is {width} pixels wide, but line {li + 1} of a page holds {limits[li] * 8}')
            for t in range((width + 7) // 8):
                tile = bytearray()
                for y in range(8):
                    b = 0
                    for x in range(8):
                        X = t * 8 + x
                        if X < width and rows[y][X]:
                            b |= 0x80 >> x
                    tile.append(b)
                if tile[0] == 0xFF:
                    sys.exit(f'{where}: tile {t + 1} of this line has an all-black top row, which the game '
                             f'reads as a control code; move the text by a pixel (e.g. {{+1}})')
                data += tile
            if li < len(lines) - 1:
                data += b'\xFF' + bytes(7)
        if pi < len(out_pages) - 1:
            data += b'\xFF\xFF' + bytes(6)
    data += b'\xFF\xFF\xFF' + bytes(5)
    return bytes(data)


def expected_labels():
    labels = set()
    for path in glob.glob(os.path.join(ROOT, 'bank_*.asm')):
        labels |= set(re.findall(r'^\s+asset (Text_[0-9A-F]{2}_[0-9A-F]{4}),', open(path).read(), re.M))
    return labels


def cmd_build(textfile, outdir):
    msgs = parse_file(textfile)
    want = expected_labels()
    missing = sorted(want - set(msgs))
    if missing:
        sys.exit(f'{textfile}: missing messages: {", ".join(missing)}')
    unknown = sorted(set(msgs) - want)
    if unknown:
        sys.exit(f'{textfile}: unknown messages (only the game\'s existing ones can be used): {", ".join(unknown)}')
    os.makedirs(outdir, exist_ok=True)
    for label, pages in msgs.items():
        if not pages:
            sys.exit(f'{textfile}: [{label}] is empty')
        data = build_message(label, pages)
        path = os.path.join(outdir, 'text_' + label[5:] + '.bin')
        open(path, 'wb').write(data)


# ---------------------------------------------------------------- extraction

def read_message(rom, bank, addr):
    """-> list of pages, page = list of lines, line = list of 8-byte tiles"""
    o = bank * 0x4000 + addr - 0x4000
    pages = [[[]]]
    while True:
        r = rom[o:o + 8]
        o += 8
        if r[0] == 0xFF:
            if r[1] != 0xFF:
                pages[-1].append([])
            elif r[2] != 0xFF:
                pages.append([[]])
            else:
                return pages
        else:
            pages[-1][-1].append(r)


def line_columns(tiles):
    return [tuple((t[y] >> (7 - x)) & 1 for y in range(8)) for t in tiles for x in range(8)]


def decode_segment(f, seg):
    """Glyph tokens that, placed side by side, make up seg exactly (or None)."""
    cands = sorted(f.glyphs.items(), key=lambda kv: (len(kv[0]) > 1, -len(kv[1])))

    def go(pos):
        if pos == len(seg):
            return []
        for tok, g in cands:
            if tuple(seg[pos:pos + len(g)]) == tuple(g):
                rest = go(pos + len(g))
                if rest is not None:
                    return [tok] + rest
        return None
    return go(0)


def decode_line(f, cols):
    """-> list of (token, x, width), or None if the font doesn't match"""
    out, x, W = [], 0, len(cols)
    while x < W:
        if not any(cols[x]):
            x += 1
            continue
        s = x
        while x < W and any(cols[x]):
            x += 1
        toks = decode_segment(f, cols[s:x])
        if toks is None:
            return None
        for t in toks:
            out.append((t, s, len(f.glyphs[t])))
            s += len(f.glyphs[t])
    return out


def tok_text(t):
    return t if len(t) == 1 else '{' + t + '}'


def describe_line(f, glyphs):
    """Text (with spacing adjustments) that renders to exactly these glyph positions."""
    s = ''
    first_x = glyphs[0][1]
    if first_x and first_x % f.space == 0 and first_x // f.space <= 2:
        s += ' ' * (first_x // f.space)
    elif first_x:
        s += '{+%d}' % first_x
    for i, (tok, x, w) in enumerate(glyphs):
        if i:
            ptok, px, pw = glyphs[i - 1]
            g = x - (px + pw)
            best = None
            for k in range(0, 4):
                adj = g - (f.gap(ptok, tok) if k == 0 else 1 + k * f.space)
                score = (abs(adj), (k == 0) != (tok in PUNCTUATION or g < f.space))
                if best is None or score < best[0]:
                    best = (score, k, adj)
            _, k, adj = best
            s += ' ' * k
            if adj:
                s += '{%+d}' % adj
        s += tok_text(tok)
    return s


TEXT_HEADER = '''\
# Dialogue, hints and stage title cards. The build draws them with the fonts
# in gfx/fonts/ and lays them out to fit the text box.
#
# Each message starts with its [Text_BB_AAAA] header (BB = bank, AAAA = its
# original address); keep the headers as they are. Lines starting with # are
# comments.
#
# - Each line of text is a line in the game. A line that is too long for the
#   text box is wrapped at a space, and lines that don't fit on the page
#   continue on a new page.
# - A blank line starts a new page (the game waits for a button).
# - Text boxes hold 3 lines of 88, 80 and 88 pixels; the hints in bank $0D
#   (Text_0D_...) hold 2 lines of 96 pixels.
# - Straight quotes are turned into curly ones: "Hi!" becomes “Hi!”, and
#   ' becomes ’.
# - Codes in braces:
#     {bold}  {title}  at the start of a line: use that font for the line
#     {+2}  {-1}       move the rest of the line right or left by pixels
#     {name}           a glyph with a longer name in the font, e.g. {r_low}
#   The original text was spaced partly by hand; the {+N}/{-N} codes in it
#   reproduce that exactly. New text doesn't need them.
'''


def cmd_extract(force):
    out = os.path.join(ROOT, 'text', 'dialogue.txt')
    if os.path.exists(out) and not force:
        sys.exit(f'{out} exists; use --force to overwrite it')
    rom = open(ROM, 'rb').read()
    msgs = json.load(open(os.path.join(ROOT, 'tools', 'messages.json')))
    text = [TEXT_HEADER]
    for m in msgs:
        label = 'Text_%02X_%04X' % (m['bank'], m['addr'])
        text.append(f'[{label}]')
        for pi, page in enumerate(read_message(rom, m['bank'], m['addr'])):
            if pi:
                text.append('')
            for tiles in page:
                cols = line_columns(tiles)
                for fname in FONTS:
                    f = font(fname)
                    glyphs = decode_line(f, cols)
                    if glyphs is not None:
                        break
                else:
                    sys.exit(f'{label}: a line matches no font')
                line = describe_line(f, glyphs) if glyphs else ''
                text.append(('{%s}' % fname if fname != 'regular' else '') + line)
        text.append('')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, 'w', encoding='utf-8').write('\n'.join(text))
    print(f'wrote {out}: {len(msgs)} messages')


def main():
    args = sys.argv[1:]
    if args[:1] == ['build'] and len(args) == 3:
        cmd_build(args[1], args[2])
    elif args[:1] == ['extract']:
        cmd_extract('--force' in args)
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
