"""Sprites and the characters, edited as whole pictures.

    python3 tools/sprites.py extract [--force]
    python3 tools/sprites.py build gfx_BB_AAAA     (a tile set no screen uses)

sync() (run by `make sync`, tools/sync.py) copies a square changed in one place to
all its other places and puts back stripes drawn over.

Three kinds of pictures share one build:

gfx/characters/character_NN.png shows every pose of character NN, 7 per row:
- sprite rows (40x40 cells): the character as a VS. Com opponent, one row per
  [$C0A6] value that uses the tile set (Bowser's set 11 has two: VS. Com
  opponent 11 and Bowser in Stage Clear round 7). White is transparent;
- the last row (32x32 cells): the character above the panel on the right in
  Endless, Time Trial, Puzzle and Stage Clear, drawn into the window, for the
  stage ([$C0A5]) with the same number.

gfx/sprites/gfx_BB_AAAA.png shows the other sprite frames the game draws, each
once per set of tiles it was seen with, grouped by the tile set most of their
tiles come from (gfx/sprites/frames.json, written by tools/find_sprites.py from
an emulator run). Frames whose sprites overlap are split into layers
without overlaps, shown side by side at the same size (layers()); the game draws
them on top of each other.

gfx/playfield/blocks.png shows the playfield blocks of gfx_02_4000: one row per
block type (diamond, heart, circle, star, triangle, "!"), one column per state
(normal, popping face, dark = the row rising from the bottom, squashed after
landing). gfx/playfield/garbage_NN.png shows character NN's garbage (a
two-row bar, then a one-row bar), garbage_dark.png the dark one-row bar
(gfx_02_4000 tiles $118-$11F). The playfield is background map cells in $8800 mode, and a cell's map
byte is type * 16 + state * 4 + quadrant (0 1 / 2 3), so type k, state s is
tiles $100 + 16k + 4s ... + 3 (checked by recording the map during play; types
0 and 1 hold other tiles). State 3 of "!" is also the filler row the game keeps
just below the visible field.

In all of them, only the pixels the game draws can change; everything else is hatched
and must stay so (a picture can't get more tiles). The game reuses tiles in
several places: every square that shows the same tile must look the same, or
the build stops and says where. In the tile set PNGs, the tiles the pictures use
are hatched; the remaining tiles are still edited there. A tile a picture uses
is fixed to the picture's image: if a screen also shows that tile and is edited
differently there, the screen build moves those screen cells to another tile.

How the game draws the characters: [$C0A6] (0 Yoshi, 1-11 the VS. Com
opponents, 12 Bowser in Stage Clear) loads 64-tile set gfx_11_* number [$C0A6]
(12 uses 11) to $8400, tile $40 (table at $14B9). The 7 pose tables in bank 1
($664B ...), each indexed by [$C0A6], jump to a stub `ld de, frame` / `jp $04A4`;
a frame is a list of (y, x, tile, flags) entries, and the last one has flags &
$0F != 0. The stage ([$C0A5]) loads set number [$C0A5] to $8800 as well (tile
$80, table at $1495), and 7 pose tables in bank 1 ($62F5 ...) indexed by [$C0A5]
jump to `ld hl, block` / `jp $6605`, which copies the 16-byte block (4x4 window
tiles, $FF = the panel's blank tile) to $C160 for the window.

`extract` reads the character frames from the original ROM into
gfx/characters/characters.json and the tiles from the built tile sets in
gfx/rle/ (run make first), so re-extracting keeps edits. Without --force it
only writes missing PNGs. It also writes gfx/sprites/sprites.mk and refreshes
gfx/screens/screens.mk (whose rules depend on the sprite pictures).
"""
import json, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx, rle
import screens
from screens import HATCH, BLANK, split, built_tiles, tile_counts

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DIR = os.path.join(ROOT, 'gfx', 'characters')
MANIFEST = os.path.join(DIR, 'characters.json')
SPRITE_DIR = os.path.join(ROOT, 'gfx', 'sprites')
BLOCKS = 'gfx/playfield/blocks.png'
BLOCK_SET = 'gfx_02_4000'
BLOCK_TYPES = range(2, 8)   # diamond, heart, circle, star, triangle, "!"
BLOCK_STATES = 4            # normal, face, dark, squashed
# Garbage bars (01:4EBA turns the playfield state into map cells; templates at
# 01:4F78 ...): always full width, made of the character's 12-tile set at $8C00
# (gfx_10_*, map bytes $C0-$CB): top row, middle rows, bottom row. 01:4FC0 is a
# one-row bar made of gfx_02_4000 tiles $118-$11F instead.
_ROW = lambda l, a, b, r: [l] + [a, b] * 5 + [r]
BAR_1 = [_ROW(0, 4, 5, 1), _ROW(2, 6, 7, 3)]                          # one-row bar
BAR_TALL = [_ROW(0, 4, 5, 1), _ROW(8, 9, 10, 11), _ROW(8, 9, 10, 11), _ROW(2, 6, 7, 3)]
GARBAGE_SETS = [f'gfx_10_{0x5CE5 + n * 0xC0:04X}' for n in range(12)]
GARBAGE = 'gfx/playfield/garbage_{:02d}.png'
DARK_BAR = 'gfx/playfield/garbage_dark.png'
FRAMES = os.path.join(SPRITE_DIR, 'frames.json')
SHEET_W = 256             # generic sprite PNGs: frames placed in rows up to this width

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


# ---------------------------------------------------------------- generic sprite frames

def signed(v):
    return (v ^ 0x80) - 0x80


def unwrap(values, size):
    """Offsets wrap around the screen (mod 256): place them so the picture is as
    small as possible (cut at the largest gap), with the smallest at 0."""
    vs = sorted(set(values))
    gaps = [((vs[(i + 1) % len(vs)] - vs[i]) % 256 or 256, vs[(i + 1) % len(vs)]) for i in range(len(vs))]
    start = max(gaps)[1] if len(vs) > 1 else vs[0]
    return [(v - start) % 256 for v in values]


def coords(d):
    """(x, y) of each entry, unwrapped, the top-left of the frame at (0, 0)."""
    if 'xy' in d:
        return d['xy']
    h = 16 if d['tall'] else 8
    xs = unwrap([e[1] for e in d['entries']], 8)
    ys = unwrap([e[0] for e in d['entries']], h)
    return list(zip(xs, ys))


def overlapping(entries, tall):
    h = 16 if tall else 8
    pos = [(y, x) for x, y in coords({'entries': entries, 'tall': tall})]
    return any(abs(a[0] - b[0]) < h and abs(a[1] - b[1]) < 8
               for i, a in enumerate(pos) for b in pos[i + 1:])


def layers(d):
    """A frame whose sprites overlap, split into layers without overlaps (each
    sprite goes into the first layer it doesn't overlap), all with the whole
    frame's coordinates and size so they line up: [frame dict per layer]."""
    h = 16 if d['tall'] else 8
    xy = coords(d)
    out = []   # [[entry index]]
    for i, (x, y) in enumerate(xy):
        for lay in out:
            if all(abs(x - xy[j][0]) >= 8 or abs(y - xy[j][1]) >= h for j in lay):
                lay.append(i)
                break
        else:
            out.append([i])
    xs, ys = [x for x, _ in xy], [y for _, y in xy]
    box = (min(xs), min(ys), max(xs) + 8, max(ys) + h)
    return [dict(d, entries=[d['entries'][i] for i in lay], xy=[xy[i] for i in lay], box=box, layer=k)
            for k, lay in enumerate(out)]


def instances():
    """Generic picture -> [(frame, {vram tile: (tile set, tile)})], in a stable order."""
    if not os.path.exists(FRAMES):
        return {}
    out = {}
    for d in json.load(open(FRAMES)):
        frames = layers(d) if overlapping(d['entries'], d['tall']) else [d]
        for b in d['bindings']:
            src = {v: (ts, t) for v, ts, t in b['tiles']}
            sets = [ts for ts, _ in src.values()]
            if set(sets) <= set(SETS):
                continue          # the characters, in gfx/characters/
            main = max(sorted(set(sets)), key=sets.count)
            out.setdefault(main, []).extend((f, src) for f in frames)
    return out


def layout(items):
    """Place frames in rows: [(x, y) of each frame's top-left], (width, height); all multiples of 8."""
    pos, x, y, row_h, width = [], 0, 0, 0, 8
    for d, _ in items:
        h = 16 if d['tall'] else 8
        xs = [x for x, _ in coords(d)]
        ys = [y for _, y in coords(d)]
        x0, y0, x1, y1 = d.get('box') or (min(xs), min(ys), max(xs) + 8, max(ys) + h)
        xs, ys = [x0], [y0]
        w8 = -(-(x1 - x0) // 8) * 8
        h8 = -(-(y1 - y0) // 8) * 8
        if x and x + w8 > SHEET_W and not d.get('layer'):   # keep a frame's layers together
            x, y, row_h = 0, y + row_h + GAP, 0
        pos.append((x - min(xs), y - min(ys)))
        x += w8 + GAP
        row_h = max(row_h, h8)
        width = max(width, x - GAP)
    return pos, (width, y + row_h)


def parts():
    """Every 8x8 block the pictures show: (png, x, y, tile set, tile, x flip, y flip),
    and each picture's size in pixels."""
    out, sizes = [], {}
    step = 16 + GAP
    for row, kind in enumerate(BLOCK_TYPES):
        for state in range(BLOCK_STATES):
            for q in range(4):
                out.append((BLOCKS, state * step + (q & 1) * 8, row * step + (q >> 1) * 8, BLOCK_SET,
                            0x100 + 16 * kind + 4 * state + q, False, False))
    sizes[BLOCKS] = (BLOCK_STATES * step - GAP, len(BLOCK_TYPES) * step - GAP)
    for png, ts, base, rows in [(DARK_BAR, BLOCK_SET, 0x118, BAR_1)] + \
            [(GARBAGE.format(n), ts, 0, BAR_TALL + [None] + BAR_1) for n, ts in enumerate(GARBAGE_SETS)]:
        for gy, row in enumerate(rows):
            for gx, tile in enumerate(row or ()):
                out.append((png, gx * 8, gy * 8, ts, base + tile, False, False))
        sizes[png] = (12 * 8, len(rows) * 8)
    if os.path.exists(MANIFEST):
        data = load_manifest()
        for i, ts in enumerate(SETS):
            png = os.path.relpath(png_path(i), ROOT)
            w, h = size(i)
            sizes[png] = (w * 8, h * 8)
            out += [(png, gx * 8, gy * 8, ts, t, False, False) for gx, gy, t in cells(i, data)]
    for main, items in instances().items():
        png = f'gfx/sprites/{main}.png'
        pos, sizes[png] = layout(items)
        for (d, src), (ox, oy) in zip(items, pos):
            for (x, y), (_, _, t, flags) in zip(coords(d), d['entries']):
                xf, yf = bool(flags & 0x20), bool(flags & 0x40)
                tiles = ((t & 0xFE, t | 1) if d['tall'] else (t,))
                if yf:
                    tiles = tiles[::-1]
                for k, v in enumerate(tiles):
                    ts, idx = src[v]
                    out.append((png, ox + x, oy + y + 8 * k, ts, idx, xf, yf))
    return out, sizes


def used_keys():
    return {(ts, t) for _, _, _, ts, t, _, _ in parts()[0]}


def pngs_for(ts):
    return sorted({png for png, _, _, s, _, _, _ in parts()[0] if s == ts})


def hatch_px(x, y):
    return 1 if (x + y) % 4 < 2 else 0


def read_indices(path):
    from PIL import Image
    im = Image.open(path).convert('RGBA')
    px = im.load()
    out = []
    for y in range(im.height):
        row = []
        for x in range(im.width):
            r, g, b, a = px[x, y]
            lum = 255 if a < 128 else round(0.299 * r + 0.587 * g + 0.114 * b)
            idx = min(range(4), key=lambda i: abs(gfx.SHADES[i] - lum))
            if abs(gfx.SHADES[idx] - lum) > gfx.TOLERANCE:
                sys.exit(f'{os.path.relpath(path, ROOT)}: the pixel at x={x}, y={y} is not one of the 4 shades of grey')
            row.append(idx)
        out.append(row)
    return out


def put_block(grid, x, y, tile, xf=False, yf=False):
    """Draw a 2bpp tile into a picture (the inverse of block())."""
    for ty in range(8):
        for tx in range(8):
            c = ((tile[ty * 2] >> (7 - tx)) & 1) | (((tile[ty * 2 + 1] >> (7 - tx)) & 1) << 1)
            grid[y + (7 - ty if yf else ty)][x + (7 - tx if xf else tx)] = c


def save_indices(path, grid):
    """Save a picture of shade indices (0 = white ... 3 = black) as a PNG."""
    from PIL import Image
    im = Image.new('P', (len(grid[0]), len(grid)))
    im.putpalette([v for s in gfx.SHADES for v in (s, s, s)])
    im.putdata([c for row in grid for c in row])
    im.save(path, optimize=True)


def block(grid, x, y, xf, yf):
    """The 2bpp tile a block of the picture shows (undoing the flips)."""
    tile = bytearray(16)
    for ty in range(8):
        for tx in range(8):
            c = grid[y + (7 - ty if yf else ty)][x + (7 - tx if xf else tx)]
            tile[ty * 2] |= (c & 1) << (7 - tx)
            tile[ty * 2 + 1] |= (c >> 1) << (7 - tx)
    return bytes(tile)


def overrides(tile_sets):
    """{(tile set, tile): image} the pictures fix, for the given tile sets; stops on conflicts."""
    ps, sizes = parts()
    ps = [q for q in ps if q[3] in tile_sets]
    images = {}
    for png in sorted({q[0] for q in ps}):
        mine = [q for q in ps if q[0] == png]
        grid = read_indices(p(png))
        w, h = sizes[png]
        if len(grid) != h or len(grid[0]) != w:
            sys.exit(f'{png}: must stay {w}x{h} pixels')
        covered = set()
        for _, x, y, _, _, _, _ in [q for q in parts()[0] if q[0] == png]:
            covered |= {(x + i, y + j) for i in range(8) for j in range(8)}
        for y in range(h):
            for x in range(w):
                if (x, y) not in covered and grid[y][x] != hatch_px(x, y):
                    sys.exit(f'{png}: drawn outside the sprites at x={x}, y={y}; only the parts the game '
                             f'draws can change. Run  make sync  to put the stripes back.')
        for _, x, y, ts, t, xf, yf in mine:
            images.setdefault((ts, t), {}).setdefault(block(grid, x, y, xf, yf), []).append((png, x, y))
    out = {}
    for key, by_img in images.items():
        if len(by_img) > 1:
            ts, t = key
            lines = '\n'.join(f'  version {k + 1}: ' + ', '.join(f'{png} at x={x}, y={y}' for png, x, y in pos[:4])
                              + (f' and {len(pos) - 4} more' if len(pos) > 4 else '')
                              for k, pos in enumerate(sorted(by_img.values(), key=len, reverse=True)))
            sys.exit(f'These squares show the same 8x8 tile ({ts} tile {t}) and must look the same, '
                     f'but they differ:\n{lines}\n'
                     f'If you changed only one of them, run  make sync  to copy your '
                     f'change to the others.')
        out[key] = next(iter(by_img))
    return out


# ---------------------------------------------------------------- sync

def reference_tiles(ts):
    """The tile set as last built (gfx/rle/), else as in the original ROM."""
    count = tile_counts()[ts]
    if os.path.exists(screens.ts_out(ts)):
        return built_tiles(ts, count)
    return screens.original_tiles(ts, count)


def sync():
    """Copy a square that was changed in one place to every place that shows the same tile,
    and put back the stripes where something was drawn outside the sprites."""
    ps, sizes = parts()
    grids = {png: read_indices(p(png)) for png in sizes}
    changed = set()
    covered = {}
    for png, x, y, *_ in ps:
        covered.setdefault(png, set()).update((x + i, y + j) for i in range(8) for j in range(8))
    for png, (w, h) in sizes.items():
        n = 0
        for y in range(h):
            for x in range(w):
                if (x, y) not in covered.get(png, ()) and grids[png][y][x] != hatch_px(x, y):
                    grids[png][y][x] = hatch_px(x, y)
                    n += 1
        if n:
            print(f'{png}: put the stripes back on {n} pixels drawn outside the sprites')
            changed.add(png)
    images = {}
    for png, x, y, ts, t, xf, yf in ps:
        images.setdefault((ts, t), []).append((png, x, y, xf, yf, block(grids[png], x, y, xf, yf)))
    refs, conflicts = {}, []
    for (ts, t), occ in sorted(images.items()):
        variants = {img for *_, img in occ}
        if len(variants) == 1:
            continue
        if ts not in refs:
            refs[ts] = reference_tiles(ts)
        edits = variants - {refs[ts][t]}
        if len(edits) != 1:
            conflicts.append((ts, t, occ))
            continue
        img = edits.pop()
        for png, x, y, xf, yf, old in occ:
            if old != img:
                put_block(grids[png], x, y, img, xf, yf)
                changed.add(png)
    for png in sorted(changed):
        save_indices(p(png), grids[png])
        print(f'updated {png}')
    for ts, t, occ in conflicts:
        print(f'{ts} tile {t} was changed in different ways; make them the same by hand: ' +
              ', '.join(f'{png} at x={x}, y={y}' for png, x, y, *_ in occ[:6]), file=sys.stderr)
    return len(changed), len(conflicts)


# ---------------------------------------------------------------- extract

def write_png(path, size_px, blocks):
    """blocks: [(x, y, tile, x flip, y flip)] on a hatched background."""
    from PIL import Image
    w, h = size_px
    im = Image.new('P', (w, h), 0)
    im.putpalette([v for s in gfx.SHADES for v in (s, s, s)])
    px = im.load()
    for y in range(h):
        for x in range(w):
            px[x, y] = hatch_px(x, y)
    for x0, y0, tile, xf, yf in blocks:
        for y in range(8):
            lo, hi = tile[y * 2], tile[y * 2 + 1]
            for x in range(8):
                px[x0 + (7 - x if xf else x), y0 + (7 - y if yf else y)] = \
                    ((lo >> (7 - x)) & 1) | (((hi >> (7 - x)) & 1) << 1)
    im.save(path, optimize=True)


def screen_sets():
    return {ts for s in screens.load_manifest().values() for ts, _ in s['layers']}


def extract(force):
    os.makedirs(DIR, exist_ok=True)
    os.makedirs(SPRITE_DIR, exist_ok=True)
    os.makedirs(os.path.dirname(p(BLOCKS)), exist_ok=True)
    frames, panels = read_frames(), read_panels()
    json.dump({'frames': {str(c): [[list(e) for e in f] for f in poses] for c, poses in frames.items()},
               'panels': {str(s): poses for s, poses in panels.items()}},
              open(MANIFEST, 'w'), indent=None, separators=(',', ':'))
    counts = tile_counts()
    ps, sizes = parts()
    tiles = {ts: built_tiles(ts, counts[ts]) for ts in {q[3] for q in ps}}
    written = 0
    for png in sorted(sizes):
        if force or not os.path.exists(p(png)):
            write_png(p(png), sizes[png], [(x, y, tiles[ts][t], xf, yf)
                                           for g, x, y, ts, t, xf, yf in ps if g == png])
            written += 1
    # Hatch the tiles the pictures use in the tile set PNGs.
    used = {(q[3], q[4]) for q in ps}
    for ts in tiles:
        sheet = p('gfx', 'tiles', ts + '.png')
        cur = [bytes(t) for t in gfx.read_png_tiles(sheet)[0]]
        new = [HATCH if (ts, t) in used else cur[t] for t in range(len(cur))]
        if new != cur:
            gfx.tiles_to_png(b''.join(new), sheet)
    write_makefile(sorted(tiles))
    screens.write_makefile(screens.load_manifest())
    print(f'{written} sprite PNGs written; {len(sizes)} pictures using {len(tiles)} tile sets')


DEPS = 'gfx/characters/characters.json gfx/sprites/frames.json gfx/assets.mk tools/sprites.py tools/screens.py tools/gfx.py tools/rle.py'


def write_makefile(tile_sets):
    in_screens = screen_sets()
    lines = ['# Generated by tools/sprites.py extract.',
             '# Tile sets that sprite pictures use and no screen uses (the others are in screens.mk).', '']
    for ts in tile_sets:
        if ts in in_screens:
            continue
        out = os.path.relpath(screens.ts_out(ts), ROOT)
        lines += [f'{out}: gfx/tiles/{ts}.png {" ".join(pngs_for(ts))} {DEPS}',
                  '\t@mkdir -p gfx/rle', f'\tpython3 tools/sprites.py build {ts}', '']
    open(os.path.join(SPRITE_DIR, 'sprites.mk'), 'w').write('\n'.join(lines))


# ---------------------------------------------------------------- build

def build(ts):
    counts = tile_counts()
    if ts in screen_sets():
        sys.exit(f'{ts} is used by screens; it is built by tools/screens.py')
    sheet = split(gfx.png_to_tiles(p('gfx', 'tiles', ts + '.png'), counts[ts]))
    final = list(sheet)
    for (_, t), img in overrides({ts}).items():
        if sheet[t] != HATCH:
            sys.exit(f'gfx/tiles/{ts}.png: tile {t} is used by sprite pictures ({", ".join(pngs_for(ts))}); '
                     f'edit it there instead and leave it hatched here')
        final[t] = img
    data = b''.join(BLANK if t == HATCH else t for t in final)
    open(screens.ts_out(ts), 'wb').write(data if ts in screens.RAW else rle.compress_planar(data))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
