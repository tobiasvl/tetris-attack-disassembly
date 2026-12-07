"""The characters next to the playfield (Yoshi, the VS. Com opponents, Bowser),
edited as whole poses.

    python3 tools/sprites.py extract [--force]
    python3 tools/sprites.py build gfx_11_4000

gfx/characters/character_NN.png shows every pose of character NN, 7 per row:
- sprite rows (40x40 cells): the character as a VS. Com opponent, one row per
  [$C0A6] value that uses the tile set (Bowser's set 11 has two: VS. Com
  opponent 11 and Bowser in Stage Clear round 7). White is transparent;
- the last row (32x32 cells): the character above the panel on the right in
  Endless, Time Trial, Puzzle and Stage Clear, drawn into the window, for the
  stage ([$C0A5]) with the same number.
Only the 8x8 squares the game draws can change; everything else is hatched and
must stay so (a pose can't get more tiles).

The game reuses 8x8 tiles in several poses and in both kinds of rows (feet, a
head): those squares must look the same everywhere they appear, or the build
stops and says where.
In the tile set PNG (gfx/tiles/gfx_11_*.png) the tiles the poses use are
hatched; the remaining tiles are still edited there.

How the game draws them: [$C0A6] (0 Yoshi, 1-11 the VS. Com opponents, 12
Bowser in Stage Clear) loads 64-tile set gfx_11_* number [$C0A6] (12 uses 11)
to $8400, tile $40 (table at $14B9). The 7 pose tables in bank 1 ($664B ...),
each indexed by [$C0A6], jump to a stub `ld de, frame` / `jp $04A4`; the frame
is a list of (y, x, tile, flags) entries, and the last one has flags & $0F != 0.
These frames have no flips or overlapping sprites and sit on an 8-pixel grid.
The stage ([$C0A5]) loads set number [$C0A5] to $8800 as well (tile $80, table
at $1495), and 7 pose tables in bank 1 ($62F5 ...) indexed by [$C0A5] jump to
`ld hl, block` / `jp $6605`, which copies the 16-byte block (4x4 window tiles,
$FF = the panel's blank tile) to $C160 for the window. Both kinds of poses are
in the same bank-1 block per character, interleaved.

`extract` reads the frames from the original ROM into gfx/characters/
characters.json and the tiles from the built tile sets in gfx/rle/ (run make
first), so re-extracting keeps edits. Without --force it only writes missing
PNGs.
"""
import json, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx, rle
from screens import HATCH, BLANK, split, built_tiles, tile_counts

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DIR = os.path.join(ROOT, 'gfx', 'characters')
MANIFEST = os.path.join(DIR, 'characters.json')

SETS = ['gfx_11_4000', 'gfx_11_42F9', 'gfx_11_4642', 'gfx_11_49DB', 'gfx_11_4CCC', 'gfx_11_4FA5',
        'gfx_11_5356', 'gfx_11_5707', 'gfx_11_5A38', 'gfx_11_5E01', 'gfx_11_61DA', 'gfx_11_65B3']
ROWS = {i: [i] for i in range(11)} | {11: [11, 12]}     # tile set index -> [$C0A6] values
POSE_TABLES = [0x664B, 0x666D, 0x66A0, 0x66D1, 0x6705, 0x6735, 0x6757]   # bank 1, rst $28 + dw x13
PANEL_TABLES = [0x62F5, 0x6315, 0x6346, 0x6374, 0x63A6, 0x63D4, 0x63F4]  # bank 1, rst $28 + dw x12
FIRST_TILE = 0x40         # sprite tiles; window tiles start at $80
X0, W, H, GAP = -24, 40, 40, 8     # sprite pose cell: x offsets -24..15, y offsets 0..39
PANEL = 4                 # window pose: 4x4 tiles


def p(*parts):
    return os.path.join(ROOT, *parts)


def png_path(i):
    return os.path.join(DIR, f'character_{i:02d}.png')


def read_frames():
    """[$C0A6] -> 7 frames, each [(x, y, tile)], from the original ROM."""
    rom = open(gfx.ROM, 'rb').read()
    bank1 = lambda a: a
    out = {}
    for c in range(13):
        poses = []
        for t in POSE_TABLES:
            o = bank1(t) + 1 + 2 * c
            stub = rom[o] | rom[o + 1] << 8
            s = bank1(stub)
            if rom[s] != 0x11 or rom[s + 3] != 0xC3 or rom[s + 4] | rom[s + 5] << 8 != 0x04A4:
                sys.exit(f'01:{stub:04X} is not a sprite frame stub')
            a = bank1(rom[s + 1] | rom[s + 2] << 8)
            frame = []
            while True:
                y, x, tile, flags = rom[a:a + 4]
                a += 4
                y, x = (y ^ 0x80) - 0x80, (x ^ 0x80) - 0x80
                if flags & 0x60 or x % 8 or y % 8 or not (X0 <= x < X0 + W and 0 <= y < H):
                    sys.exit(f'frame at 01:{a - 4:04X}: flipped or off-grid sprite')
                frame.append((x, y, tile))
                if flags & 0x0F:
                    break
            poses.append(frame)
        out[c] = poses
    return out


def read_panels():
    """[$C0A5] -> 7 window poses, each 16 tile numbers (row by row), from the original ROM."""
    rom = open(gfx.ROM, 'rb').read()
    w = lambda a: rom[a] | rom[a + 1] << 8
    out = {}
    for stage in range(12):
        poses = []
        for t in PANEL_TABLES:
            stub = w(t + 1 + 2 * stage)
            if rom[stub] != 0x21 or rom[stub + 3] != 0xC3 or w(stub + 4) != 0x6605:
                sys.exit(f'01:{stub:04X} is not a window pose stub')
            block = list(rom[w(stub + 1):w(stub + 1) + 16])
            if any(b != 0xFF and not 0x80 <= b < 0xC0 for b in block):
                sys.exit(f'window pose at 01:{w(stub + 1):04X} uses tiles outside $80-$BF')
            poses.append(block)
        out[stage] = poses
    return out


def load_manifest():
    m = json.load(open(MANIFEST))
    return ({int(c): [[tuple(e) for e in f] for f in poses] for c, poses in m['frames'].items()},
            {int(s): poses for s, poses in m['panels'].items()})


def cells(i, data):
    """(grid x, grid y, tile number) for every drawn square of character i's PNG."""
    frames, panels = data
    out = []
    for row, c in enumerate(ROWS[i]):
        for col, frame in enumerate(frames[c]):
            for x, y, tile in frame:
                out.append((col * (W + GAP) // 8 + (x - X0) // 8, row * (H + GAP) // 8 + y // 8,
                            tile - FIRST_TILE))
    top = len(ROWS[i]) * (H + GAP) // 8
    for col, block in enumerate(panels[i]):
        for k, b in enumerate(block):
            if b != 0xFF:
                out.append((col * (W + GAP) // 8 + k % PANEL, top + k // PANEL, b - 0x80))
    return out


def size(i):
    return (7 * (W + GAP) - GAP) // 8, len(ROWS[i]) * (H + GAP) // 8 + PANEL


def used(i, data):
    return {t for _, _, t in cells(i, data)}


# ---------------------------------------------------------------- extract

def write_png(path, grid, w, h):
    from PIL import Image
    im = Image.new('P', (w * 8, h * 8), 0)
    im.putpalette([v for s in gfx.SHADES for v in (s, s, s)])
    px = im.load()
    for (gx, gy), tile in grid.items():
        for y in range(8):
            lo, hi = tile[y * 2], tile[y * 2 + 1]
            for x in range(8):
                px[gx * 8 + x, gy * 8 + y] = ((lo >> (7 - x)) & 1) | (((hi >> (7 - x)) & 1) << 1)
    im.save(path, optimize=True)


def extract(force):
    os.makedirs(DIR, exist_ok=True)
    frames, panels = read_frames(), read_panels()
    json.dump({'frames': {str(c): [[list(e) for e in f] for f in poses] for c, poses in frames.items()},
               'panels': {str(s): poses for s, poses in panels.items()}},
              open(MANIFEST, 'w'), indent=None, separators=(',', ':'))
    frames = (frames, panels)
    counts = tile_counts()
    written = 0
    for i, ts in enumerate(SETS):
        tiles = built_tiles(ts, counts[ts])
        if force or not os.path.exists(png_path(i)):
            w, h = size(i)
            grid = {(x, y): HATCH for x in range(w) for y in range(h)}
            for gx, gy, t in cells(i, frames):
                grid[gx, gy] = tiles[t]
            write_png(png_path(i), grid, w, h)
            written += 1
        # Hatch the tiles the poses use in the tile set PNG.
        sheet = p('gfx', 'tiles', ts + '.png')
        cur = [bytes(t) for t in gfx.read_png_tiles(sheet)[0]]
        u = used(i, frames)
        new = [HATCH if t in u else cur[t] for t in range(len(cur))]
        if new != cur:
            gfx.tiles_to_png(b''.join(new), sheet)
    write_makefile()
    print(f'{written} character PNGs written; {len(SETS)} characters')


def write_makefile():
    deps = 'gfx/characters/characters.json gfx/assets.mk tools/sprites.py tools/screens.py tools/gfx.py tools/rle.py'
    lines = ['# Generated by tools/sprites.py extract.',
             '# The character tile sets are built from the pose PNGs in gfx/characters/.', '']
    for i, ts in enumerate(SETS):
        lines += [f'gfx/rle/{ts}.rle: gfx/tiles/{ts}.png gfx/characters/character_{i:02d}.png {deps}',
                  '\t@mkdir -p gfx/rle', f'\tpython3 tools/sprites.py build {ts}', '']
    open(os.path.join(DIR, 'characters.mk'), 'w').write('\n'.join(lines))


# ---------------------------------------------------------------- build

def build(ts):
    if ts not in SETS:
        sys.exit(f'{ts} is not a character tile set')
    i = SETS.index(ts)
    frames = load_manifest()
    count = tile_counts()[ts]
    sheet = split(gfx.png_to_tiles(p('gfx', 'tiles', ts + '.png'), count))
    png = png_path(i)
    rel = os.path.relpath(png, ROOT)
    grid, gw = gfx.read_png_tiles(png)
    w, h = size(i)
    if gw != w or len(grid) != w * h:
        sys.exit(f'{rel}: must stay {w * 8}x{h * 8} pixels')
    sprite_cells = {(gx, gy): t for gx, gy, t in cells(i, frames)}
    for gy in range(h):
        for gx in range(w):
            if (gx, gy) not in sprite_cells and bytes(grid[gy * w + gx]) != HATCH:
                sys.exit(f'{rel}: drawn outside the sprites at x={gx * 8}, y={gy * 8}; '
                         f'only the 8x8 squares the game draws can change (leave the stripes)')
    images = {}
    for (gx, gy), t in sprite_cells.items():
        images.setdefault(t, {}).setdefault(bytes(grid[gy * w + gx]), []).append((gx, gy))
    final = list(sheet)
    for t, by_img in sorted(images.items()):
        if sheet[t] != HATCH:
            sys.exit(f'gfx/tiles/{ts}.png: tile {t} is used by the poses; edit it in {rel} '
                     f'instead and leave it hatched here')
        if len(by_img) > 1:
            where = '; '.join(', '.join(f'x={gx * 8}, y={gy * 8}' for gx, gy in pos[:3])
                              for pos in sorted(by_img.values(), key=len, reverse=True))
            sys.exit(f'{rel}: these 8x8 squares show the same tile in different poses and must look '
                     f'the same, but they differ: {where}')
        final[t] = next(iter(by_img))
    final = [BLANK if t == HATCH else t for t in final]
    open(p('gfx', 'rle', ts + '.rle'), 'wb').write(rle.compress_planar(b''.join(final)))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
