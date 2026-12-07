"""Whole-screen editing: screens are edited as PNGs, the build turns them back into
a tile set and tilemaps.

  python3 tools/screens.py extract [--force]
      From the tile sets and tilemaps in gfx/tiles and gfx/tilemaps, write
        gfx/screens/*.png          one PNG per screen (the full 32-tile-wide BG map)
        gfx/screens/screens.json   which tile set and tilemaps make up each screen
        gfx/screens/screens.mk     Makefile rules
      and replace the tiles that screens use in the tile set PNGs with a hatch
      pattern: those tiles are edited in the screen PNGs instead.

  python3 tools/screens.py build TILESET
      Build gfx/rle/TILESET.rle and the compressed tilemaps of all its screens.

How the build turns screens back into tiles (unmodified screens give the original data):
  - Every tile used by a screen gets the image its cells show in the screen PNGs.
  - If the cells that shared a tile now show different images, the largest group
    keeps the tile; each other group reuses an identical tile or gets a free tile
    (one the screens don't use that is a single colour in the tile set PNG).
  - The screens use the $8800 tile addressing mode: tilemap byte n < $80 means
    tile $100 + n of the tile set, n >= $80 means tile n.
"""
import json, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gfx, rle

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
DIR = os.path.join(ROOT, 'gfx', 'screens')
MANIFEST = os.path.join(DIR, 'screens.json')
NTILES = 384
COLS = 32

# A 2bpp tile with diagonal stripes, marking tiles in a tile set PNG that are edited in screen PNGs.
HATCH = bytes(b for y in range(8) for b in (
    sum(1 << (7 - x) for x in range(8) if (x + y) % 4 < 2), 0))

# Initial screen list, found by reading the loaders and checking the renders.
# Each map is (tilemap name, byte offset in the 32x32 BG map).
INITIAL = {
    'gfx_04_4D07': {'title': [('tilemap_04_6B36', 0)]},
    'gfx_04_408E': {'main_menu': [('tilemap_04_6CF5', 0), ('tilemap_0A_58CC', 0xC0)]},
    'gfx_05_4000': {'set_level': [('tilemap_05_4BB9', 0)], 'select_stage': [('tilemap_05_4C7D', 0)]},
    'gfx_06_4DBD': {'round1': [('tilemap_06_40B4', 0)], 'round1_background': [('tilemap_06_4000', 0)]},
    'gfx_06_5A8E': {'round2': [('tilemap_06_4298', 0)], 'round2_background': [('tilemap_06_41EF', 0)]},
    'gfx_06_6A07': {'round3': [('tilemap_06_44A9', 0)], 'round3_background': [('tilemap_06_43D9', 0)]},
    'gfx_0B_4000': {'round4': [('tilemap_06_46C7', 0)], 'round4_background': [('tilemap_06_45FE', 0)]},
    'gfx_0B_5031': {'round5': [('tilemap_06_4932', 0)]},
    'gfx_0B_6022': {'round6': [('tilemap_06_4B5B', 0)], 'round6_background': [('tilemap_06_4A96', 0)]},
    'gfx_0B_6ECB': {'last_stage': [('tilemap_06_4CB7', 0)]},
    'gfx_12_6104': {'game_over': [('tilemap_12_6C15', 0)]},
    'gfx_17_6000': {'try_this_1': [('tilemap_17_6EC9', 0)], 'try_this_2': [('tilemap_17_6F23', 0)],
                    'try_this_3': [('tilemap_17_6FBA', 0)]},
    'gfx_1E_4000': {'screen_1F_6C5F': [('tilemap_1F_6C5F', 0)], 'pattern_1F_6D35': [('tilemap_1F_6D35', 0)]},
    'gfx_1F_70E1': {'congratulations': [('tilemap_1F_6FC8', 0)]},
}

# Tilemaps that the game copies uncompressed (FarCopy); all others are RLE.
UNCOMPRESSED = {'tilemap_0A_58CC'}


def p(*parts):
    return os.path.join(ROOT, *parts)


def vram_index(b):
    return 0x100 + b if b < 0x80 else b


def map_byte(t):
    assert 0x80 <= t < 0x180, t
    return t - 0x100 if t >= 0x100 else t


def map_path(name):
    return p('gfx', 'tilemaps', name + '.tilemap')


def out_map_path(name):
    return p('gfx', 'rle', name + ('.tilemap' if name in UNCOMPRESSED else '.rle'))


def screen_rows(maps):
    end = max(off + os.path.getsize(map_path(m)) for m, off in maps)
    return -(-end // COLS)


def write_screen_png(path, tiles, maps):
    rows = screen_rows(maps)
    cells = [bytes(16)] * (rows * COLS)
    for m, off in maps:
        for i, b in enumerate(open(map_path(m), 'rb').read()):
            cells[off + i] = tiles[vram_index(b)]
    # reuse the tile sheet writer by laying the cells out 32 wide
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


def screened_tiles(maps_by_screen):
    used = set()
    for maps in maps_by_screen.values():
        for m, off in maps:
            used.update(vram_index(b) for b in open(map_path(m), 'rb').read())
    return used


def extract(force):
    os.makedirs(DIR, exist_ok=True)
    if os.path.exists(MANIFEST) and not force:
        sys.exit(f'{MANIFEST} exists; use --force to overwrite the screens and tile set PNGs')
    manifest = {}
    for tileset, screens in INITIAL.items():
        sheet = p('gfx', 'tiles', tileset + '.png')
        tiles = gfx.png_to_tiles(sheet, NTILES)
        tiles = [tiles[i * 16:(i + 1) * 16] for i in range(NTILES)]
        for name, maps in screens.items():
            write_screen_png(os.path.join(DIR, name + '.png'), tiles, maps)
        used = screened_tiles(screens)
        hatched = [HATCH if i in used else t for i, t in enumerate(tiles)]
        gfx.tiles_to_png(b''.join(hatched), sheet)
        manifest[tileset] = {n: [[m, off] for m, off in maps] for n, maps in screens.items()}
    json.dump(manifest, open(MANIFEST, 'w'), indent=1)
    write_makefile(manifest)
    print(f'{sum(len(s) for s in manifest.values())} screens for {len(manifest)} tile sets')


def write_makefile(manifest):
    lines = ['# Generated by tools/screens.py extract.',
             '# Tile sets used by screens are built from the screen PNGs together with their tilemaps.', '']
    targets = []
    for tileset, screens in manifest.items():
        outs = [f'gfx/rle/{tileset}.rle'] + sorted({os.path.relpath(out_map_path(m), ROOT)
                                                    for maps in screens.values() for m, _ in maps})
        deps = [f'gfx/tiles/{tileset}.png'] + [f'gfx/screens/{n}.png' for n in screens] + \
               sorted({f'gfx/tilemaps/{m}.tilemap' for maps in screens.values() for m, _ in maps})
        lines.append(f'{" ".join(outs)} &: {" ".join(deps)} gfx/screens/screens.json tools/screens.py tools/gfx.py tools/rle.py')
        lines.append(f'\t@mkdir -p gfx/rle')
        lines.append(f'\tpython3 tools/screens.py build {tileset}')
        lines.append('')
        targets += outs
    lines += ['SCREEN_OUTPUTS = \\'] + [f'\t{t} \\' for t in targets] + ['']
    open(os.path.join(DIR, 'screens.mk'), 'w').write('\n'.join(lines))


def build(tileset):
    manifest = json.load(open(MANIFEST))
    screens = {n: [tuple(m) for m in maps] for n, maps in manifest[tileset].items()}
    sheet_path = p('gfx', 'tiles', tileset + '.png')
    sheet = gfx.png_to_tiles(sheet_path, NTILES)
    sheet = [sheet[i * 16:(i + 1) * 16] for i in range(NTILES)]

    # Collect, for every tile the screens use, the image each using cell wants.
    maps = {}          # tilemap name -> bytearray (output)
    users = {}         # tile index -> list of (tilemap name, byte index, wanted image)
    for name, smaps in screens.items():
        png = os.path.join(DIR, name + '.png')
        cells, w = gfx.read_png_tiles(png)
        rows = screen_rows(smaps)
        if w != COLS or len(cells) != rows * COLS:
            sys.exit(f'{png}: must stay {COLS * 8}x{rows * 8} pixels')
        for m, off in smaps:
            data = bytearray(open(map_path(m), 'rb').read())
            maps[m] = data
            for i, b in enumerate(data):
                users.setdefault(vram_index(b), []).append((m, i, cells[off + i]))

    for t in users:
        if sheet[t] != HATCH:
            sys.exit(f'{sheet_path}: tile {t} is used by the screens of this tile set; '
                     f'edit it in gfx/screens/*.png instead and leave it hatched here')

    final = list(sheet)
    pending = []
    for t in sorted(users):
        groups = {}
        for m, i, img in users[t]:
            groups.setdefault(img, []).append((m, i))
        order = sorted(groups, key=lambda img: -len(groups[img]))  # stable: ties keep first-seen order
        final[t] = order[0]
        pending += [(img, groups[img]) for img in order[1:]]

    free = [t for t in range(0x80, NTILES) if t not in users and len(set(sheet[t])) <= 2
            and sheet[t] in (bytes(16), bytes([0xFF, 0]) * 8, bytes([0, 0xFF]) * 8, bytes([0xFF]) * 16)]
    for k, (img, cells) in enumerate(pending):
        # Prefer a screen tile with the same image, then any other tile with it.
        reuse = next((t for t in sorted(users) if final[t] == img), None)
        if reuse is None:
            reuse = next((t for t in range(0x80, NTILES) if final[t] == img), None)
            if reuse in free:
                free.remove(reuse)
        if reuse is None:
            if not free:
                short = len({i for i, _ in pending[k:]} - set(final))
                sys.exit(f'{tileset}: the edited screens need about {short} more different 8x8 tiles '
                         f'than this tile set has room for. Simplify the edits, or reuse identical '
                         f'8x8 tiles more, in: {", ".join(n + ".png" for n in screens)}')
            reuse = free.pop()
            final[reuse] = img
        for m, i in cells:
            maps[m][i] = map_byte(reuse)

    for t in range(NTILES):
        if final[t] == HATCH:
            final[t] = bytes(16)  # hatched tile no screen uses any more
    open(p('gfx', 'rle', tileset + '.rle'), 'wb').write(rle.compress_planar(b''.join(final)))
    for m, data in maps.items():
        out = out_map_path(m)
        open(out, 'wb').write(bytes(data) if m in UNCOMPRESSED else rle.compress(bytes(data)))


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == 'extract':
        extract('--force' in sys.argv)
    elif len(sys.argv) == 3 and sys.argv[1] == 'build':
        build(sys.argv[2])
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main()
