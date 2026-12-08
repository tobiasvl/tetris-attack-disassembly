"""The Japanese staff names in the credits, edited as PNGs.

    python3 tools/credit_names.py extract [--force]     write gfx/credits/*.png from the original ROM
    python3 tools/credit_names.py build NAME OUT.bin    encode gfx/credits/NAME.png

Every credits_block_picture block in text/credits.asm loads the next entry of a
name list into tile slot $A0 or $C0 (alternating); the block's credits_picture
rows show it. There are three lists, each with one entry per picture block:

    names_hiragana.png   1D:5ECF   mode 11 (1F:52D2): after clearing Stage Clear round 7
    names_kanji.png      1D:423F   mode 12 (1F:52E1): after clearing the last Puzzle level;
                                   mode 10 (1F:5054): after the VS. Com ending on HARD
    names_katakana.png   1C:4244   mode 13 with [$C0E0] >= 3 (1F:537E): under the result
                                   window after an Endless score of 30000 or more
                                   ($C0E0-$C0E4 = the score digits)

Each is followed by a "TRY THIS" page (mode 14, page [$D2D0]).

The credits code (bank $1D for the first two, $1C for the last, 1D/1C:$40C3 ...)
reads the list from its own bank, so each list must stay in that bank.

Stored format: per entry, two rows (top and bottom half) of up to 16 raw 2bpp
tiles each. A row with fewer than 16 tiles ends with a 16-byte marker tile
($FF, $FF, 14 x $00); the loader then fills the rest of the row with blank
tiles. A tile whose top pixel row is all black starts with $FF $FF and would be
read as the marker, so the build refuses it.

The PNGs show each entry as a 128x16 strip, with an 8-pixel striped gap
between entries. A row is stored up to its last non-white tile.
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DIR = os.path.join(ROOT, 'gfx', 'credits')
LISTS = {'names_hiragana': (0x1D, 0x5ECF), 'names_kanji': (0x1D, 0x423F), 'names_katakana': (0x1C, 0x4244)}
MARKER = bytes([0xFF, 0xFF]) + bytes(14)
BLANK = bytes(16)
W, H, GAP = 128, 16, 8


def hatch_px(x, y):
    return 1 if (x + y) % 4 < 2 else 0


def picture_blocks():
    """Number of credits_block_picture blocks in text/credits.asm."""
    text = open(os.path.join(ROOT, 'text', 'credits.asm')).read()
    return len(re.findall(r'^\s*credits_block_picture\b', text, re.M))


def decode(rom, bank, addr, count):
    """[(top row tiles, bottom row tiles)], and the size in bytes."""
    o = start = bank * 0x4000 + addr - 0x4000
    entries = []
    for _ in range(count):
        rows = []
        for _ in range(2):
            tiles = []
            while len(tiles) < 16:
                if rom[o] == 0xFF and rom[o + 1] == 0xFF:
                    o += 16
                    break
                tiles.append(bytes(rom[o:o + 16]))
                o += 16
            rows.append(tiles)
        entries.append(rows)
    return entries, o - start


def encode(entries):
    out = bytearray()
    for rows in entries:
        for tiles in rows:
            out += b''.join(tiles)
            if len(tiles) < 16:
                out += MARKER
    return bytes(out)


def extract(force):
    from PIL import Image
    os.makedirs(DIR, exist_ok=True)
    rom = open(gfx.ROM, 'rb').read()
    n = picture_blocks()
    for name, (bank, addr) in LISTS.items():
        path = os.path.join(DIR, name + '.png')
        if os.path.exists(path) and not force:
            continue
        entries, size = decode(rom, bank, addr, n)
        assert encode(entries) == rom[bank * 0x4000 + addr - 0x4000:][:size]
        im = Image.new('P', (W, n * (H + GAP) - GAP))
        im.putpalette([v for s in gfx.SHADES for v in (s, s, s)])
        px = im.load()
        for y in range(im.height):
            for x in range(W):
                px[x, y] = hatch_px(x, y)
        for k, rows in enumerate(entries):
            for r, tiles in enumerate(rows):
                for t in range(16):
                    tile = tiles[t] if t < len(tiles) else BLANK
                    for y in range(8):
                        for x in range(8):
                            px[t * 8 + x, k * (H + GAP) + r * 8 + y] = \
                                ((tile[y * 2] >> (7 - x)) & 1) | (((tile[y * 2 + 1] >> (7 - x)) & 1) << 1)
        im.save(path, optimize=True)
        print(f'wrote gfx/credits/{name}.png ({n} names, {size} bytes)')


def build(name, out):
    import sprites
    rel = f'gfx/credits/{name}.png'
    grid = sprites.read_indices(os.path.join(ROOT, rel))
    h, w = len(grid), len(grid[0])
    if w != W or (h + GAP) % (H + GAP):
        sys.exit(f'{rel}: must be {W} pixels wide and 16 pixels per name with 8 pixels '
                 f'between names (height 16, 40, 64, ...), but it is {w}x{h}')
    n = (h + GAP) // (H + GAP)
    blocks = picture_blocks()
    if n != blocks:
        sys.exit(f'{rel} has {n} names, but text/credits.asm has {blocks} credits_block_picture '
                 f'blocks; each picture block shows the next name, so they must match (name N is the strip '
                 f'at y = 24 * (N - 1))')
    entries = []
    for k in range(n):
        y0 = k * (H + GAP)
        if k < n - 1:
            for y in range(y0 + H, y0 + H + GAP):
                for x in range(W):
                    if grid[y][x] != hatch_px(x, y):
                        sys.exit(f'{rel}: drawn on the stripes between names at x={x}, y={y}')
        rows = []
        for r in range(2):
            tiles = [sprites.block(grid, t * 8, y0 + r * 8, False, False) for t in range(16)]
            while tiles and tiles[-1] == BLANK:
                tiles.pop()
            for t, tile in enumerate(tiles):
                if tile[0] == 0xFF and tile[1] == 0xFF:
                    sys.exit(f'{rel}: the 8x8 square at x={t * 8}, y={y0 + r * 8} has an all-black top '
                             f'row, which the game reads as the end of the name; change a pixel there')
            rows.append(tiles)
        entries.append(rows)
    open(out, 'wb').write(encode(entries))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 4 and sys.argv[1] == 'build':
        build(sys.argv[2], sys.argv[3])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
