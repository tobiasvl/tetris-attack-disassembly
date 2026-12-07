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

A screen has one or more layers: tile sets loaded into VRAM, each starting at a
tile index (0 = $8000, $80 = $8800, $100 = $9000). Later layers cover earlier
ones. Screens that share a tile set form a group and are built together.

How the build turns screens back into tiles (unmodified screens give the original data):
  - Every tile used by a screen gets the image its cells show in the screen PNGs.
  - If the cells that shared a tile now show different images, the largest group
    keeps the tile; each other group reuses a visible tile with the same image or
    gets a free tile (one no screen uses that is a single colour in the tile set
    PNG and is visible in those screens).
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


def _s(layers, maps):
    return {'layers': layers, 'maps': maps}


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
    'screen_1F_6C5F': _s([('gfx_1E_4000', 0)], [('tilemap_1F_6C5F', 0)]),
    'pattern_1F_6D35': _s([('gfx_1E_4000', 0)], [('tilemap_1F_6D35', 0)]),
    'congratulations': _s([('gfx_1F_70E1', 0)], [('tilemap_1F_6FC8', 0)]),
    # Result and best scores (bank $12, tiles at $9200-$95FF). Names and scores
    # are drawn by code with the letters and digits of the same tile set.
    'best_score': _s([('gfx_12_5D7B', 0x120)], [('tilemap_12_5D45', 0)]),
    # "RESULT" window (bank $10, tiles at $9000-$952F, map at $9C00).
    'result_window': _s([('gfx_10_6637', 0x100)], [('tilemap_10_65E5', 0)]),
}

# Tilemaps that the game copies uncompressed (FarCopy); all others are RLE.
UNCOMPRESSED = {'tilemap_0A_58CC'}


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


def tile_counts():
    counts = {}
    for line in open(p('gfx', 'assets.mk')):
        m = re.match(r'gfx/rle/(gfx_\w+)\.rle: TILES = (\d+)', line)
        if m:
            counts[m[1]] = int(m[2])
    return counts


def split(data):
    return [bytes(data[i:i + 16]) for i in range(0, len(data), 16)]


def screen_rows(maps):
    end = max(off + os.path.getsize(map_path(m)) for m, off in maps)
    return -(-end // COLS)


def visible_tiles(layers, counts):
    """tile index -> (tile set, tile number) for the tiles the layers provide"""
    vis = {}
    for ts, base in layers:
        for t in range(counts[ts]):
            if base + t in VISIBLE:
                vis[base + t] = (ts, t)
    return vis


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
    return {n: {'layers': [tuple(l) for l in s['layers']], 'maps': [tuple(x) for x in s['maps']]}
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
    path = p('gfx', 'rle', ts + '.rle')
    if not os.path.exists(path):
        sys.exit(f'{path} is missing; run make first')
    raw, _ = rle.decompress(open(path, 'rb').read(), 0)
    return split(rle.merge_planes(raw, count * 16))


def built_map(m):
    data = open(out_map_path(m), 'rb').read()
    return data if m in UNCOMPRESSED else rle.decompress(data, 0)[0]


def used_tiles(screens, counts):
    """(tile set, tile) pairs that the original tilemaps of the screens show"""
    used = set()
    for s in screens.values():
        vis = visible_tiles(s['layers'], counts)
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
        vis = visible_tiles(s['layers'], counts)
        rows = screen_rows(s['maps'])
        cells = [BLANK] * (rows * COLS)
        for m, off in s['maps']:
            for i, b in enumerate(built_map(m)):
                key = vis.get(vram_index(b))
                cells[off + i] = tiles[key[0]][key[1]] if key else BLANK
        write_png(png, cells, rows)
        written += 1
    # Hatch the tiles that screens use; keep each sheet's size (and padding).
    used = used_tiles(SCREENS, counts)
    for ts in tiles:
        sheet = p('gfx', 'tiles', ts + '.png')
        cur, _ = gfx.read_png_tiles(sheet)
        cur = [bytes(t) for t in cur]
        new = [HATCH if (ts, t) in used else cur[t] for t in range(len(cur))]
        if new != cur:
            gfx.tiles_to_png(b''.join(new), sheet)
    manifest = {n: {'layers': [list(l) for l in s['layers']], 'maps': [list(x) for x in s['maps']]}
                for n, s in SCREENS.items()}
    json.dump(manifest, open(MANIFEST, 'w'), indent=1)
    write_makefile(SCREENS)
    print(f'{written} screen PNGs written; {len(SCREENS)} screens in {len(groups(SCREENS))} groups')


def write_makefile(screens):
    lines = ['# Generated by tools/screens.py extract.',
             '# Tile sets used by screens are built from the screen PNGs together with their tilemaps.', '']
    targets = []
    for tss, names in groups(screens):
        maps = sorted({m for n in names for m, _ in screens[n]['maps']})
        outs = [f'gfx/rle/{ts}.rle' for ts in tss] + [os.path.relpath(out_map_path(m), ROOT) for m in maps]
        deps = [f'gfx/tiles/{ts}.png' for ts in tss] + [f'gfx/screens/{n}.png' for n in names] + \
               [f'gfx/tilemaps/{m}.tilemap' for m in maps]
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
    vis = {n: visible_tiles(screens[n]['layers'], counts) for n in names}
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

    final = {ts: list(sheets[ts]) for ts in tss}
    pending = []
    for key in sorted(users):
        by_img = {}
        for name, m, i, img in users[key]:
            by_img.setdefault(img, []).append((name, m, i))
        if key[0]:
            order = sorted(by_img, key=lambda img: -len(by_img[img]))  # stable: ties keep first-seen order
            final[key[0]][key[1]] = order[0]
            pending += [(img, by_img[img]) for img in order[1:]]
        else:
            # A tile no layer provides is shown blank: unedited cells keep it.
            pending += [(img, c) for img, c in by_img.items() if img != BLANK]
    owned = {k for k in users if k[0]}
    free = [(ts, t) for ts in tss for t in range(counts[ts]) if (ts, t) not in owned and solid(sheets[ts][t])]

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
        open(p('gfx', 'rle', ts + '.rle'), 'wb').write(rle.compress_planar(b''.join(tiles)))
    for m, data in maps.items():
        open(out_map_path(m), 'wb').write(bytes(data) if m in UNCOMPRESSED else rle.compress(bytes(data)))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
