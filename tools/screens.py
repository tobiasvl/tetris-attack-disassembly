"""Whole-screen editing: screens are edited as PNGs, the build turns them back into
tile sets and tilemaps.

  python3 tools/screens.py extract [--force]
      Write, for the screens in SCREENS below:
        gfx/screens/*.png          one PNG per screen (the full 32-tile-wide map)
        gfx/screens/screens.json   which tile sets and tilemaps make up each screen
        gfx/screens/screens.mk     Makefile rules
      and replace the tiles that screens use in the tile set PNGs with a hatch
      pattern: those tiles are edited in the screen PNGs instead.
      Tiles are read from the built tile sets in gfx/rle/ (run make first), so
      re-extracting keeps screen edits. Without --force, only screens that don't
      have a PNG yet are written.

  python3 tools/screens.py build TILESET
      Build all tile sets and tilemaps of the screen group that TILESET is in.

sync() (run by `make sync`, tools/sync.py) copies a tile edited in one cell of an
in-game panel to every panel cell that shows the same tile.

A screen has one or more layers: tile sets loaded into VRAM, each starting at a
tile index (0 = $8000, $80 = $8800, $100 = $9000). Later layers cover earlier
ones. Screens that share a tile set form a group and are built together.
A screen can also list tile index ranges that the game draws into itself (e.g.
the dialogue text area); those are treated like tiles no layer provides.

How the build turns screens back into tiles (unmodified screens give the original data):
  - Every tile used by a screen gets the image its cells show in the screen PNGs.
  - If the cells that shared a tile now show different images, the largest group
    keeps the tile; each other group reuses a visible tile with the same image or
    gets a free tile (one no screen uses that is a single colour in the tile set
    PNG and is visible in those screens). The in-game panel tile sets have no
    free tiles (NO_FREE_TILES), so there, cells that share a tile must be
    edited the same way in all screens.
  - Cells showing a tile that no layer provides (left in VRAM by earlier code) are
    drawn as blank; they keep their tile while unedited.
  - The screens use the $8800 tile addressing mode: tilemap byte n < $80 means
    tile index $100 + n, n >= $80 means tile index n.
"""
import json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx, rle

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DIR = os.path.join(ROOT, 'gfx', 'screens')
MANIFEST = os.path.join(DIR, 'screens.json')
COLS = 32
VISIBLE = range(0x80, 0x180)   # tile indices reachable in $8800 mode

# A 2bpp tile with diagonal stripes, marking tiles in a tile set PNG that are edited in screen PNGs.
HATCH = bytes(b for y in range(8) for b in (
    sum(1 << (7 - x) for x in range(8) if (x + y) % 4 < 2), 0))
BLANK = bytes(16)


def _s(layers, maps, code=()):
    return {'layers': layers, 'maps': maps, 'code': list(code)}


# Per-stage panel tiles, loaded by the table at $1495 (indexed by [$C0A5]): a
# 25-tile set at $CF and, for some stages, a 45-tile set at $E8. Otherwise those
# tiles are the playfield set's own. Checked against VRAM in an emulator.
STAGE_CF = {1: 'gfx_11_69AC', 2: 'gfx_11_6AE5', 3: 'gfx_11_6C66', 4: 'gfx_11_6DDF', 5: 'gfx_11_6F10',
            6: 'gfx_11_7079', 7: 'gfx_11_71C2', 8: 'gfx_11_7343', 9: 'gfx_11_7444', 10: 'gfx_11_7575',
            11: 'gfx_11_765E'}
STAGE_E8 = {1, 3, 7, 9, 10}


# Opponent panel tiles in the VS. Com match, loaded by the table at $14DF
# (indexed by [$C0A6]): a 25-tile set at $CF (none for 0) and a 45-tile set at $E8.
VS_TILES = {1: ('gfx_11_69AC', 'gfx_11_77A7'), 2: ('gfx_11_6AE5', 'gfx_11_7A68'),
            3: ('gfx_11_6C66', 'gfx_11_77A7'), 4: ('gfx_11_6DDF', 'gfx_11_7A68'),
            5: ('gfx_11_6F10', 'gfx_11_7A68'), 6: ('gfx_11_7079', 'gfx_11_7A68'),
            7: ('gfx_11_71C2', 'gfx_11_77A7'), 8: ('gfx_11_7343', 'gfx_11_7A68'),
            9: ('gfx_11_7444', 'gfx_11_77A7'), 10: ('gfx_11_7575', 'gfx_11_77A7'),
            11: ('gfx_11_765E', 'gfx_11_7A68'), 12: ('gfx_11_765E', 'gfx_11_7A68')}


def stage_layers(stage):
    """VRAM during play at stage [$C0A5] = stage (Endless, Time Trial, Puzzle, Stage Clear)."""
    layers = [('gfx_02_4000', 0)]
    if stage in STAGE_CF:
        layers.append((STAGE_CF[stage], 0xCF))
    if stage in STAGE_E8:
        layers.append(('gfx_11_77A7', 0xE8))
    return layers


def vs_layers(opponent):
    """VRAM during a VS. Com match against [$C0A6] = opponent, with the HP/PW
    gauge pieces (2:742A) copied to tile $10E."""
    cf, e8 = VS_TILES[opponent]
    return [('gfx_02_4000', 0), (cf, 0xCF), (e8, 0xE8), ('gfx_02_742A', 0x10E)]


def _panel(addr, layers):
    """An in-game window panel in bank $10 (map at $9C00, shown 8 tiles wide)."""
    return _s(layers, [(f'tilemap_10_{addr:04X}', 0)])


# Screens, found by reading the loaders and checking the renders.
# layers: (tile set, first tile index); maps: (tilemap, byte offset in the 32-wide map).
SCREENS = {
    'title': _s([('gfx_04_4D07', 0)], [('tilemap_04_6B36', 0)]),
    'main_menu': _s([('gfx_04_408E', 0)], [('tilemap_04_6CF5', 0), ('tilemap_0A_58CC', 0xC0)]),
    'set_level': _s([('gfx_05_4000', 0)], [('tilemap_05_4BB9', 0)]),
    'select_stage': _s([('gfx_05_4000', 0)], [('tilemap_05_4C7D', 0)]),
    'round1': _s([('gfx_06_4DBD', 0)], [('tilemap_06_40B4', 0)]),
    'round1_background': _s([('gfx_06_4DBD', 0)], [('tilemap_06_4000', 0)]),
    'round2': _s([('gfx_06_5A8E', 0)], [('tilemap_06_4298', 0)]),
    'round2_background': _s([('gfx_06_5A8E', 0)], [('tilemap_06_41EF', 0)]),
    'round3': _s([('gfx_06_6A07', 0)], [('tilemap_06_44A9', 0)]),
    'round3_background': _s([('gfx_06_6A07', 0)], [('tilemap_06_43D9', 0)]),
    'round4': _s([('gfx_0B_4000', 0)], [('tilemap_06_46C7', 0)]),
    'round4_background': _s([('gfx_0B_4000', 0)], [('tilemap_06_45FE', 0)]),
    'round5': _s([('gfx_0B_5031', 0)], [('tilemap_06_4932', 0)]),
    'round6': _s([('gfx_0B_6022', 0)], [('tilemap_06_4B5B', 0)]),
    'round6_background': _s([('gfx_0B_6022', 0)], [('tilemap_06_4A96', 0)]),
    'last_stage': _s([('gfx_0B_6ECB', 0)], [('tilemap_06_4CB7', 0)]),
    'game_over': _s([('gfx_12_6104', 0)], [('tilemap_12_6C15', 0)]),
    'try_this_1': _s([('gfx_17_6000', 0)], [('tilemap_17_6EC9', 0)]),
    'try_this_2': _s([('gfx_17_6000', 0)], [('tilemap_17_6F23', 0)]),
    'try_this_3': _s([('gfx_17_6000', 0)], [('tilemap_17_6FBA', 0)]),
    # The 4th hint page (Super Game Boy border) loads its text over tiles $80-$DF.
    'try_this_4': _s([('gfx_17_6000', 0), ('gfx_1C_6A5E', 0x80)], [('tilemap_1C_6FEF', 0)]),
    # Story mode (VS. Com): the background, and the text box (window, $9C00).
    # The dialogue renderer draws into tiles $150-$16F.
    'story_background': _s([('gfx_1E_4000', 0)], [('tilemap_1F_6C5F', 0)]),
    'story_text_box': _s([('gfx_1E_4000', 0)], [('tilemap_05_4DA6', 0)], code=[(0x150, 0x16F)]),
    # The castle background of the later VS. Com opponents (8-11), behind the
    # film-strip "SELECT" box. gfx_1E_5F0A is loaded to $9100 by Call_000_1940.
    'story_castle': _s([('gfx_1E_4000', 0), ('gfx_1E_5F0A', 0x110)], [('tilemap_1F_6D35', 0)]),
    'congratulations': _s([('gfx_1F_70E1', 0)], [('tilemap_1F_6FC8', 0)]),
    # Result and best scores (bank $12, tiles at $9200-$95FF). Names and scores
    # are drawn by code with the letters and digits of the same tile set.
    'best_score': _s([('gfx_12_5D7B', 0x120)], [('tilemap_12_5D45', 0)]),
    # "RESULT" window (bank $10, tiles at $9000-$952F, map at $9C00).
    'result_window': _s([('gfx_10_6637', 0x100)], [('tilemap_10_65E5', 0)]),
}

# In-game window panels (bank $10). Five selector routines, each called through
# a bank-0 wrapper; all except 6BC3 were checked against VRAM in an emulator.
# Map 4000 is also used for stages 3, 6, 8-11 in Endless/Time Trial; it is shown
# with stage 0's tiles.
SC_STAGE = [0, 1, 2, 4, 5, 7, 0]   # Stage Clear: [$C0A5] by round (table at 2:6F95)
PANELS = {}
# 10:6AF8 (wrapper 0BDD): Endless and Time Trial, by [$C0A5]
for _k, _a in {0: 0x4000, 1: 0x4098, 2: 0x412F, 4: 0x41C4, 5: 0x4261, 7: 0x42FE}.items():
    PANELS[_a] = stage_layers(_k)
# 10:6B67 (0BF1): Puzzle, by [$C0A5] = level - 1 (+6 for the second set), with the
# 11-tile "COUNT" header at $115 (Call_002_5221)
for _k, _a in enumerate([0x4395, 0x4432, 0x44CB, 0x4564, 0x4601, 0x469E,
                         0x473B, 0x47D8, 0x4873, 0x48FC, 0x4999, 0x4A30]):
    PANELS[_a] = stage_layers(_k) + [('gfx_02_5240' if _k in (1, 10) else 'gfx_02_52F0', 0x115)]
# 10:6B31 (0C05): Stage Clear, by round [$CF60]. Round 7 (Bowser) is set up
# like a VS. Com match against opponent 12.
for _r, _a in enumerate([0x51ED, 0x5284, 0x531B, 0x53AF, 0x544C, 0x54E9], 1):
    PANELS[_a] = stage_layers(SC_STAGE[_r - 1])
PANELS[0x5581] = vs_layers(12)
# 10:6C27 (0C2D): VS. Com, by opponent [$C0A6] (1-11; map 5617 for 0 was never
# seen and isn't a screen)
for _k, _a in enumerate([0x56A8, 0x5739, 0x57CB, 0x585E, 0x58F1, 0x5984,
                         0x5A17, 0x5AAA, 0x5B32, 0x5BC5, 0x5C52], 1):
    PANELS[_a] = vs_layers(_k)
# 10:6BC3 (0C19, from 2:74D0): mode 6, the two-player VS over the link cable, by
# [$C0A5]. Not checked: an emulator without a link partner can't reach it. The
# tiles follow the same loader as the other modes (Call_002_7571).
for _k, _a in enumerate([0x4ACD, 0x4B66, 0x4BFE, 0x4C96, 0x4D2F, 0x4DC8,
                         0x4E61, 0x4EFA, 0x4F92, 0x5025, 0x50BE, 0x5154]):
    PANELS[_a] = stage_layers(_k)
for _a, _layers in PANELS.items():
    SCREENS[f'panel_10_{_a:04X}'] = _panel(_a, _layers)

# The in-game panel tile sets have no free tiles: the playfield set is drawn
# from in code, and the few VRAM indices $CC-$11F that no panel map uses hold
# tiles that code draws into the panels (e.g. NORMAL/HARD over EASY).
NO_FREE_TILES = {'gfx_02_4000', 'gfx_11_77A7', 'gfx_11_7A68', 'gfx_02_5240', 'gfx_02_52F0',
                 'gfx_02_742A'} | set(STAGE_CF.values())


# Tilemaps that the game copies uncompressed (FarCopy); all others are RLE.
UNCOMPRESSED = {'tilemap_0A_58CC', 'tilemap_05_4DA6'}


def p(*parts):
    return os.path.join(ROOT, *parts)


def vram_index(b):
    return 0x100 + b if b < 0x80 else b


def map_byte(t):
    assert t in VISIBLE, t
    return t - 0x100 if t >= 0x100 else t


def map_path(name):
    return p('gfx', 'tilemaps', name + '.tilemap')


def out_map_path(name):
    return p('gfx', 'rle', name + ('.tilemap' if name in UNCOMPRESSED else '.rle'))


RAW = set()   # uncompressed tile sets (gfx/rle/*.2bpp), filled by tile_counts()


def tile_counts():
    counts = {}
    for line in open(p('gfx', 'assets.mk')):
        m = re.match(r'gfx/rle/(gfx_\w+)\.(rle|2bpp): TILES = (\d+)', line)
        if m:
            counts[m[1]] = int(m[3])
            if m[2] == '2bpp':
                RAW.add(m[1])
    return counts


def ts_out(ts):
    return p('gfx', 'rle', ts + ('.2bpp' if ts in RAW else '.rle'))


def split(data):
    return [bytes(data[i:i + 16]) for i in range(0, len(data), 16)]


def screen_rows(maps):
    end = max(off + os.path.getsize(map_path(m)) for m, off in maps)
    return -(-end // COLS)


def visible_tiles(layers, counts, code=()):
    """tile index -> (tile set, tile number) for the tiles the layers provide,
    leaving out the ranges the game draws into itself"""
    vis = {}
    for ts, base in layers:
        for t in range(counts[ts]):
            if base + t in VISIBLE:
                vis[base + t] = (ts, t)
    for first, last in code:
        for i in range(first, last + 1):
            vis.pop(i, None)
    return vis


def code_drawn(s, counts):
    """(tile set, tile) pairs that sit in a screen's code-drawn ranges"""
    out = set()
    for first, last in s.get('code', ()):
        for ts, base in s['layers']:
            out |= {(ts, i - base) for i in range(first, last + 1) if 0 <= i - base < counts[ts]}
    return out


def groups(screens):
    """Groups of screens that share tile sets: list of (sorted tile sets, screen names)."""
    out = []
    for name, s in screens.items():
        tss = {ts for ts, _ in s['layers']}
        merged = (set(tss), [])
        for g in [g for g in out if g[0] & tss]:
            out.remove(g)
            merged[0].update(g[0])
            merged[1].extend(g[1])
        merged[1].append(name)
        out.append(merged)
    return [(sorted(tss), names) for tss, names in out]


def load_manifest():
    m = json.load(open(MANIFEST))
    return {n: {'layers': [tuple(l) for l in s['layers']], 'maps': [tuple(x) for x in s['maps']],
                'code': [tuple(c) for c in s.get('code', [])]}
            for n, s in m.items()}


# ---------------------------------------------------------------- extract

def write_png(path, cells, rows):
    from PIL import Image
    im = Image.new('P', (COLS * 8, rows * 8), 0)
    im.putpalette([v for s in gfx.SHADES for v in (s, s, s)])
    px = im.load()
    for c, tile in enumerate(cells):
        tx, ty = (c % COLS) * 8, (c // COLS) * 8
        for y in range(8):
            lo, hi = tile[y * 2], tile[y * 2 + 1]
            for x in range(8):
                px[tx + x, ty + y] = ((lo >> (7 - x)) & 1) | (((hi >> (7 - x)) & 1) << 1)
    im.save(path, optimize=True)


def built_tiles(ts, count):
    """The tile set as built in gfx/rle/, i.e. including screen edits."""
    path = ts_out(ts)
    if not os.path.exists(path):
        sys.exit(f'{path} is missing; run make first')
    if ts in RAW:
        return split(open(path, 'rb').read())
    raw, _ = rle.decompress(open(path, 'rb').read(), 0)
    return split(rle.merge_planes(raw, count * 16))


def original_tiles(ts, count):
    """The tile set as it is in the original ROM."""
    rom = open(gfx.ROM, 'rb').read()
    bank, addr = int(ts[4:6], 16), int(ts[7:11], 16)
    o = bank * 0x4000 + addr - 0x4000
    if ts in RAW:
        return split(rom[o:o + count * 16])
    raw, _ = rle.decompress(rom, o)
    return split(rle.merge_planes(raw, count * 16))


def built_map(m):
    if not os.path.exists(out_map_path(m)):   # not built by a screen rule yet
        return open(map_path(m), 'rb').read()
    data = open(out_map_path(m), 'rb').read()
    return data if m in UNCOMPRESSED else rle.decompress(data, 0)[0]


def used_tiles(screens, counts):
    """(tile set, tile) pairs that the original tilemaps of the screens show"""
    used = set()
    for s in screens.values():
        vis = visible_tiles(s['layers'], counts, s.get('code', ()))
        for m, _ in s['maps']:
            for b in open(map_path(m), 'rb').read():
                if vram_index(b) in vis:
                    used.add(vis[vram_index(b)])
    return used


def extract(force):
    os.makedirs(DIR, exist_ok=True)
    counts = tile_counts()
    tiles = {}
    for s in SCREENS.values():
        for ts, _ in s['layers']:
            if ts not in tiles:
                tiles[ts] = built_tiles(ts, counts[ts])
    written = 0
    for name, s in SCREENS.items():
        png = os.path.join(DIR, name + '.png')
        if os.path.exists(png) and not force:
            continue
        vis = visible_tiles(s['layers'], counts, s['code'])
        rows = screen_rows(s['maps'])
        cells = [BLANK] * (rows * COLS)
        for m, off in s['maps']:
            for i, b in enumerate(built_map(m)):
                key = vis.get(vram_index(b))
                cells[off + i] = tiles[key[0]][key[1]] if key else BLANK
        write_png(png, cells, rows)
        written += 1
    # Hatch the tiles that screens use; keep each sheet's size (and padding).
    # Tiles that sprite pictures use stay hatched too (tools/sprites.py).
    import sprites
    used = used_tiles(SCREENS, counts) | sprites.used_keys()
    for ts in tiles:
        sheet = p('gfx', 'tiles', ts + '.png')
        cur, _ = gfx.read_png_tiles(sheet)
        cur = [bytes(t) for t in cur]
        orig = None
        new = []
        for t in range(len(cur)):
            if (ts, t) in used:
                new.append(HATCH)
            elif cur[t] == HATCH and t < counts[ts]:
                # Hatched before, but no screen uses it any more: put the original back.
                orig = orig or original_tiles(ts, counts[ts])
                new.append(orig[t])
            else:
                new.append(cur[t])
        if new != cur:
            gfx.tiles_to_png(b''.join(new), sheet)
    manifest = {n: {'layers': [list(l) for l in s['layers']], 'maps': [list(x) for x in s['maps']],
                    **({'code': [list(c) for c in s['code']]} if s['code'] else {})}
                for n, s in SCREENS.items()}
    json.dump(manifest, open(MANIFEST, 'w'), indent=1)
    write_makefile(SCREENS)
    print(f'{written} screen PNGs written; {len(SCREENS)} screens in {len(groups(SCREENS))} groups')


def write_makefile(screens):
    import sprites
    lines = ['# Generated by tools/screens.py extract.',
             '# Tile sets used by screens are built from the screen PNGs together with their tilemaps.', '']
    targets = []
    for tss, names in groups(screens):
        maps = sorted({m for n in names for m, _ in screens[n]['maps']})
        outs = [os.path.relpath(ts_out(ts), ROOT) for ts in tss] + [os.path.relpath(out_map_path(m), ROOT) for m in maps]
        deps = [f'gfx/tiles/{ts}.png' for ts in tss] + [f'gfx/screens/{n}.png' for n in names] + \
               [f'gfx/tilemaps/{m}.tilemap' for m in maps]
        pics = sorted({png for ts in tss for png in sprites.pngs_for(ts)})
        if pics:
            deps += pics + ['gfx/characters/characters.json', 'gfx/sprites/frames.json', 'tools/sprites.py']
        lines.append(f'{" ".join(outs)} &: {" ".join(deps)} gfx/screens/screens.json gfx/assets.mk '
                     f'tools/screens.py tools/gfx.py tools/rle.py')
        lines.append('\t@mkdir -p gfx/rle')
        lines.append(f'\tpython3 tools/screens.py build {tss[0]}')
        lines.append('')
        targets += outs
    lines += ['SCREEN_OUTPUTS = \\'] + [f'\t{t} \\' for t in targets] + ['']
    open(os.path.join(DIR, 'screens.mk'), 'w').write('\n'.join(lines))


# ---------------------------------------------------------------- build

def solid(t):
    return t in (bytes(16), bytes([0xFF, 0]) * 8, bytes([0, 0xFF]) * 8, bytes([0xFF]) * 16)


def build(tileset):
    screens = load_manifest()
    counts = tile_counts()
    group = next(((tss, names) for tss, names in groups(screens) if tileset in tss), None)
    if group is None:
        sys.exit(f'{tileset} is not used by any screen')
    tss, names = group

    sheets = {ts: split(gfx.png_to_tiles(p('gfx', 'tiles', ts + '.png'), counts[ts])) for ts in tss}
    vis = {n: visible_tiles(screens[n]['layers'], counts, screens[n]['code']) for n in names}
    index_in = {n: {k: idx for idx, k in v.items()} for n, v in vis.items()}

    # Collect, for every tile the screens use, the image each using cell wants.
    maps = {}     # tilemap name -> bytearray (output)
    users = {}    # (tile set, tile), or ('', tile index) for tiles no layer provides
                  #   -> [(screen, tilemap, byte index, image)]
    for name in names:
        s = screens[name]
        png = os.path.join(DIR, name + '.png')
        cells, w = gfx.read_png_tiles(png)
        rows = screen_rows(s['maps'])
        if w != COLS or len(cells) != rows * COLS:
            sys.exit(f'{png}: must stay {COLS * 8}x{rows * 8} pixels')
        for m, off in s['maps']:
            data = bytearray(open(map_path(m), 'rb').read())
            maps[m] = data
            for i, b in enumerate(data):
                key = vis[name].get(vram_index(b), ('', vram_index(b)))
                users.setdefault(key, []).append((name, m, i, bytes(cells[off + i])))

    for key in users:
        if key[0] and sheets[key[0]][key[1]] != HATCH:
            sys.exit(f'gfx/tiles/{key[0]}.png: tile {key[1]} is used by screens; '
                     f'edit it in gfx/screens/*.png instead and leave it hatched here')

    # Tiles that sprite pictures use keep the pictures' image (the frames can't
    # point elsewhere); screen cells that want another image move like any other.
    import sprites
    pins = sprites.overrides(set(tss))
    for key in pins:
        if sheets[key[0]][key[1]] != HATCH:
            sys.exit(f'gfx/tiles/{key[0]}.png: tile {key[1]} is used by sprite pictures; '
                     f'edit it there instead and leave it hatched here')

    final = {ts: list(sheets[ts]) for ts in tss}
    for key, img in pins.items():
        final[key[0]][key[1]] = img
    pending = []
    for key in sorted(users):
        by_img = {}
        for name, m, i, img in users[key]:
            by_img.setdefault(img, []).append((name, m, i))
        if key in pins:
            pending += [(img, cells) for img, cells in by_img.items() if img != pins[key]]
        elif key[0]:
            order = sorted(by_img, key=lambda img: -len(by_img[img]))  # stable: ties keep first-seen order
            final[key[0]][key[1]] = order[0]
            pending += [(img, by_img[img]) for img in order[1:]]
        else:
            code = [(n, m, i) for img, cells in by_img.items() if img != BLANK for n, m, i in cells
                    if any(f <= key[1] <= l for f, l in screens[n]['code'])]
            if code:
                n, m, i = code[0]
                off = dict(screens[n]['maps'])[m]
                sys.exit(f'gfx/screens/{n}.png: the cell at x={(off + i) % COLS * 8}, y={(off + i) // COLS * 8} '
                         f'is drawn by the game (e.g. dialogue text); leave it blank')
            # A tile no layer provides is shown blank: unedited cells keep it.
            pending += [(img, c) for img, c in by_img.items() if img != BLANK]
    owned = {k for k in users if k[0]} | set(pins)
    reserved = set().union(*(code_drawn(screens[n], counts) for n in names))
    free = [(ts, t) for ts in tss if ts not in NO_FREE_TILES for t in range(counts[ts])
            if (ts, t) not in owned and (ts, t) not in reserved and solid(sheets[ts][t])]

    def common_index(key, cells):
        """tile index at which key is visible in all the cells' screens, or None"""
        idxs = {index_in[name].get(key) for name, _, _ in cells}
        return idxs.pop() if len(idxs) == 1 and None not in idxs else None

    while pending:
        img, cells = pending.pop(0)
        # Reuse a tile with this image (screen tiles first), then take a free tile.
        cands = sorted(k for k in owned if final[k[0]][k[1]] == img) + \
                [(ts, t) for ts in tss for t in range(counts[ts])
                 if (ts, t) not in owned and (ts, t) not in free and final[ts][t] == img] + free[::-1]
        choice = next(((k, idx) for k in cands for idx in [common_index(k, cells)] if idx is not None), None)
        if choice is None:
            in_screens = sorted({name for name, _, _ in cells})
            if len(in_screens) > 1:
                # No tile is visible at the same index in all these screens: place them per screen.
                pending[:0] = [(img, [c for c in cells if c[0] == sn]) for sn in in_screens]
                continue
            short = len({im for im, _ in pending} | {img})
            offs = {(n, m): off for n in names for m, off in screens[n]['maps']}
            where = ', '.join(f'gfx/screens/{n}.png at x={(offs[n, m] + i) % COLS * 8}, y={(offs[n, m] + i) // COLS * 8}'
                              for n, m, i in cells[:4]) + (' ...' if len(cells) > 4 else '')
            if set(tss) & NO_FREE_TILES:
                sys.exit(f'{where}: this cell shares its 8x8 tile with other cells of the in-game panels, '
                         f'and the panels have no room for extra tiles, so all of them must look the same. '
                         f'If you edited only one of them, run  make sync  to copy your change to the others.')
            print(f'An 8x8 tile edited differently from other cells that share it: {where}', file=sys.stderr)
            sys.exit(f'{tss[0]}: the edited screens need about {short} more different 8x8 tiles '
                     f'than these tile sets have room for. Simplify the edits, or reuse identical '
                     f'8x8 tiles more, in: {", ".join(n + ".png" for n in names)}')
        k, idx = choice
        if k in free:
            free.remove(k)
            final[k[0]][k[1]] = img
            owned.add(k)
        for name, m, i in cells:
            maps[m][i] = map_byte(idx)

    for ts in tss:
        tiles = [BLANK if t == HATCH else t for t in final[ts]]  # hatched tile no screen uses any more
        data = b''.join(tiles)
        open(ts_out(ts), 'wb').write(data if ts in RAW else rle.compress_planar(data))
    for m, data in maps.items():
        open(out_map_path(m), 'wb').write(bytes(data) if m in UNCOMPRESSED else rle.compress(bytes(data)))


# ---------------------------------------------------------------- sync

def sync():
    """In the in-game panels (which have no free tiles), copy a tile edited in one
    cell to every cell that shows the same tile, in all panel PNGs."""
    import sprites
    screens = load_manifest()
    counts = tile_counts()
    changed, conflicts, kept = set(), [], []
    for tss, names in groups(screens):
        if not set(tss) & NO_FREE_TILES:
            continue
        pins = sprites.overrides(set(tss))
        ref = {ts: built_tiles(ts, counts[ts]) if os.path.exists(ts_out(ts)) else original_tiles(ts, counts[ts])
               for ts in tss}
        existing = {img for ts in tss for img in ref[ts]}
        grids = {n: sprites.read_indices(os.path.join(DIR, n + '.png')) for n in names}
        users = {}   # (tile set, tile) -> [(screen, x, y, image)]
        for name in names:
            vis = visible_tiles(screens[name]['layers'], counts, screens[name]['code'])
            for m, off in screens[name]['maps']:
                for i, b in enumerate(open(map_path(m), 'rb').read()):
                    key = vis.get(vram_index(b))
                    if key and key not in pins:
                        x, y = (off + i) % COLS * 8, (off + i) // COLS * 8
                        users.setdefault(key, []).append(
                            (name, x, y, sprites.block(grids[name], x, y, False, False)))
        for key, occ in sorted(users.items()):
            variants = {img for *_, img in occ}
            if len(variants) == 1:
                continue
            edits = variants - {ref[key[0]][key[1]]}
            where = ', '.join(f'{n}.png at x={x}, y={y}' for n, x, y, img in occ
                              if img != ref[key[0]][key[1]])
            if len(edits) != 1:
                conflicts.append(f'{key[0]} tile {key[1]} was changed in different ways; make them '
                                 f'the same by hand: {where}')
                continue
            img = edits.pop()
            if img in existing:
                # Probably meant as a copy of another tile; the build reuses that tile there.
                kept.append(f'{where}: now shows a tile that already exists, so only '
                            f'{"this cell changes" if where.count(" at ") == 1 else "these cells change"}')
                continue
            for name, x, y, old in occ:
                if old != img:
                    sprites.put_block(grids[name], x, y, img)
                    changed.add(name)
        for name in sorted(changed & set(names)):
            sprites.save_indices(os.path.join(DIR, name + '.png'), grids[name])
            print(f'updated gfx/screens/{name}.png')
    for k in kept:
        print(k)
    for c in conflicts:
        print(c, file=sys.stderr)
    return len(changed), len(conflicts)


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
