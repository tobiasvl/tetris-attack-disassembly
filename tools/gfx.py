"""Convert Tetris Attack graphics between ROM formats and editable files.

  python3 tools/gfx.py extract [--force]
      Write the editable sources from the original ROM, using tools/blocks.json:
        gfx/tiles/*.png        tile sets (4 shades of grey)
        gfx/tilemaps/*.tilemap tilemaps (raw, one byte per tile)
        gfx/assets.mk          per-asset settings for the Makefile
      Existing files are only overwritten with --force.

  python3 tools/gfx.py png2rle IN.png OUT.rle --tiles N
      PNG -> 2bpp -> planar RLE stream for DecompressPlanarRLE.

  python3 tools/gfx.py png2bin IN.png OUT.2bpp --tiles N
      PNG -> uncompressed 2bpp tiles (for tile sets the game copies as they are).

  python3 tools/gfx.py bin2rle IN OUT.rle
      Raw bytes (e.g. a tilemap) -> RLE stream for DecompressRLE.

  python3 tools/gfx.py sizes OUT.inc
      Write ASSET_SIZE_<label> for every `asset` in bank_*.asm (see macros.asm).
"""
import argparse, json, os, sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rle

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
ROM = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')

# Shade index -> grey level. Index 0 is the lightest, as with the default BGP ($E4).
SHADES = [255, 170, 85, 0]
TOLERANCE = 32  # how far a pixel's brightness may be from one of the 4 shades

# Uncompressed tile sets (bank, address, tiles), not found by find_gfx_blocks.py.
RAW_TILESETS = [
    # Puzzle-mode "COUNT" panel header, copied to $9150 by Call_002_5221: the
    # $5240 variant when [$C0A5] is 1 or $0A, else the $52F0 one.
    (0x02, 0x5240, 11),
    (0x02, 0x52F0, 11),
    # The HP/PW gauge pieces of the story-match panels, copied to $90E0 (tile
    # $10E) before 10:6C27, and before 10:6B31 in Stage Clear round 7.
    (0x02, 0x742A, 10),
    # The garbage blocks, one style per [$C0A6] (0 Yoshi, 1-11 the VS. Com
    # opponents), copied to $8C00 (tile $C0) by 10:6C8B.
] + [(0x10, 0x5CE5 + n * 0xC0, 12) for n in range(12)]


def png_width_tiles(ntiles):
    """Image width in tiles: 16 if possible, else a width that avoids padding tiles."""
    if ntiles % 16 == 0:
        return 16
    for w in range(16, 1, -1):
        if ntiles % w == 0 and ntiles // w <= w * 2:
            return w
    return 16


def tiles_to_png(tiles, path):
    ntiles = len(tiles) // 16
    w = png_width_tiles(ntiles)
    h = -(-ntiles // w)
    im = Image.new('P', (w * 8, h * 8), 0)
    im.putpalette([v for s in SHADES for v in (s, s, s)])
    px = im.load()
    for t in range(ntiles):
        tx, ty = (t % w) * 8, (t // w) * 8
        for y in range(8):
            lo, hi = tiles[t * 16 + y * 2], tiles[t * 16 + y * 2 + 1]
            for x in range(8):
                px[tx + x, ty + y] = ((lo >> (7 - x)) & 1) | (((hi >> (7 - x)) & 1) << 1)
    im.save(path, optimize=True)


def read_png_tiles(path):
    """Read a PNG as a list of 16-byte 2bpp tiles, left to right, top to bottom.
    Returns (tiles, width in tiles). Any PNG mode works (indexed, grey, RGB); each
    pixel must be close to one of the 4 shades of grey. Transparent pixels count as white."""
    im = Image.open(path)
    if im.width % 8 or im.height % 8:
        sys.exit(f'{path}: size {im.width}x{im.height} is not a multiple of 8 pixels')
    w, h = im.width // 8, im.height // 8
    px = im.convert('RGBA').load()
    bad = []
    tiles = []
    for t in range(w * h):
        tx, ty = (t % w) * 8, (t // w) * 8
        tile = bytearray(16)
        for y in range(8):
            for x in range(8):
                r, g, b, a = px[tx + x, ty + y]
                lum = 255 if a < 128 else round(0.299 * r + 0.587 * g + 0.114 * b)
                idx = min(range(4), key=lambda i: abs(SHADES[i] - lum))
                if abs(SHADES[idx] - lum) > TOLERANCE or (a >= 128 and max(r, g, b) - min(r, g, b) > TOLERANCE):
                    bad.append((tx + x, ty + y))
                tile[y * 2] |= (idx & 1) << (7 - x)
                tile[y * 2 + 1] |= (idx >> 1) << (7 - x)
        tiles.append(bytes(tile))
    if bad:
        sys.exit(f'{path}: {len(bad)} pixels are not one of the 4 shades '
                 f'(white, light grey, dark grey, black), e.g. at {bad[:5]}')
    return tiles, w


def png_to_tiles(path, ntiles):
    """Read a tile sheet PNG; returns the first ntiles tiles as 2bpp bytes."""
    tiles, w = read_png_tiles(path)
    if len(tiles) < ntiles:
        sys.exit(f'{path}: has {len(tiles)} tiles but the game loads {ntiles}; '
                 f'the image must be at least {w * 8}x{-(-ntiles // w) * 8} pixels')
    for t in range(ntiles, len(tiles)):
        if any(tiles[t]):
            sys.exit(f'{path}: tile {t} (at {(t % w) * 8},{(t // w) * 8}) is not blank, but the game only '
                     f'loads the first {ntiles} tiles; leave the extra tiles white')
    return b''.join(tiles[:ntiles])


def extract(force):
    rom = open(ROM, 'rb').read()
    blocks = json.load(open(os.path.join(ROOT, 'tools', 'blocks.json')))
    os.makedirs(os.path.join(ROOT, 'gfx', 'tiles'), exist_ok=True)
    os.makedirs(os.path.join(ROOT, 'gfx', 'tilemaps'), exist_ok=True)
    mk = ['# Generated by tools/gfx.py extract: settings for each graphics asset.', '']
    rles = []
    for x in blocks:
        b, a = x['bank'], x['addr']
        o = a if a < 0x4000 else b * 0x4000 + a - 0x4000
        if x['kind'] == 'COPY':
            continue
        raw, n = rle.decompress(rom, o)
        if x['kind'] == 'PLANAR':
            name = f'gfx_{b:02X}_{a:04X}'
            size = len(raw) - 2
            tiles = rle.merge_planes(raw, size)
            assert rle.compress_planar(tiles) == rom[o:o + n], name
            src = f'gfx/tiles/{name}.png'
            if force or not os.path.exists(os.path.join(ROOT, src)):
                tiles_to_png(tiles, os.path.join(ROOT, src))
            mk.append(f'gfx/rle/{name}.rle: TILES = {size // 16}')
        else:
            name = f'tilemap_{b:02X}_{a:04X}'
            assert rle.compress(raw) == rom[o:o + n], name
            src = f'gfx/tilemaps/{name}.tilemap'
            if force or not os.path.exists(os.path.join(ROOT, src)):
                open(os.path.join(ROOT, src), 'wb').write(raw)
        rles.append(f'gfx/rle/{name}.rle')
    raws = []
    for b, a, n in RAW_TILESETS:
        name = f'gfx_{b:02X}_{a:04X}'
        o = b * 0x4000 + a - 0x4000
        src = f'gfx/tiles/{name}.png'
        if force or not os.path.exists(os.path.join(ROOT, src)):
            tiles_to_png(rom[o:o + n * 16], os.path.join(ROOT, src))
        mk.append(f'gfx/rle/{name}.2bpp: TILES = {n}')
        raws.append(f'gfx/rle/{name}.2bpp')
    mk += ['', 'GFX_RLE = \\'] + [f'\t{r} \\' for r in rles] + ['']
    mk += ['GFX_RAW = \\'] + [f'\t{r} \\' for r in raws] + ['']
    open(os.path.join(ROOT, 'gfx', 'assets.mk'), 'w').write('\n'.join(mk))
    print(f'{len(rles) + len(raws)} assets')


FREE_COMMENT = r'^; \$([0-9A-F]+) bytes of free space start at'
FREE_MARGIN = 16        # the `ds 16, $FF` kept after each bank's data


def sizes(out):
    """Write the size of each asset file, and whether an asset that outgrew its
    slot grows in place (ASSET_INPLACE_x = 1): assets are taken in the order of
    their bank file, and each grown one stays where it is while the growth so far
    fits in the bank's free space (the closing "free space" comment, minus the
    16-byte margin). Everything after it in the bank then moves down, which works
    because nothing refers to the bank's contents by raw address (tools/shift_test.py).
    The others move to a floating section in another bank as before."""
    import glob, re
    lines = ['; Generated by tools/gfx.py sizes: the size of each asset file, and whether',
             '; an asset bigger than its slot grows in place (1) or moves (0).']
    for f in sorted(glob.glob(os.path.join(ROOT, 'bank_*.asm'))):
        text = open(f).read()
        m = re.search(FREE_COMMENT, text, re.M)
        room = int(m[1], 16) - FREE_MARGIN if m else 0
        for m in re.finditer(r'^\s+asset (\w+), "([^"]+)", \$([0-9A-F]+)', text, re.M):
            size = os.path.getsize(os.path.join(ROOT, m[2]))
            grow = size - int(m[3], 16)
            inplace = 0 < grow <= room
            if inplace:
                room -= grow
            lines.append(f'DEF ASSET_SIZE_{m[1]} EQU {size}')
            lines.append(f'DEF ASSET_INPLACE_{m[1]} EQU {int(inplace)}')
    open(out, 'w').write('\n'.join(lines) + '\n')


def main():
    p = argparse.ArgumentParser()
    sub = p.add_subparsers(dest='cmd', required=True)
    e = sub.add_parser('extract')
    e.add_argument('--force', action='store_true')
    c = sub.add_parser('png2rle')
    c.add_argument('src')
    c.add_argument('dst')
    c.add_argument('--tiles', type=int, required=True)
    c = sub.add_parser('png2bin')
    c.add_argument('src')
    c.add_argument('dst')
    c.add_argument('--tiles', type=int, required=True)
    c = sub.add_parser('bin2rle')
    c.add_argument('src')
    c.add_argument('dst')
    c = sub.add_parser('sizes')
    c.add_argument('dst')
    args = p.parse_args()
    if args.cmd == 'extract':
        extract(args.force)
    elif args.cmd == 'sizes':
        sizes(args.dst)
    elif args.cmd == 'png2rle':
        data = rle.compress_planar(png_to_tiles(args.src, args.tiles))
        open(args.dst, 'wb').write(data)
    elif args.cmd == 'png2bin':
        open(args.dst, 'wb').write(png_to_tiles(args.src, args.tiles))
    else:
        open(args.dst, 'wb').write(rle.compress(open(args.src, 'rb').read()))


if __name__ == '__main__':
    main()
