"""Find the sprite frames the game draws and the tile sets behind them, by
playing in PyBoy (needs ~/venvs/pyboy, see tools/emu.py). Run on an unmodified
build (game.gb identical to the original):

    ~/venvs/pyboy/bin/python tools/find_sprites.py [OUT.json]

Writes gfx/sprites/frames.json (or OUT.json): every frame drawn by the sprite
drawer at $04A4 (bank, address, 8x16 mode, its (y, x, tile, flags) entries) and
the tile sets it was drawn with: for each sprite tile, (tile set, tile number).

How: hooks on DecompressPlanarRLE ($045E, $0458) track which tile set was last
unpacked to each VRAM tile; at each $04A4 call, every tile the frame uses must
still hold exactly that tile set's tile (else the frame is counted as
"unresolved", e.g. tiles copied by a loop or drawn by code). Save states keep
their tracking. The route is tools/emu_check.py's, plus winning against each
VS. Com opponent (holding [$C0B9] = 1 at the end of the match), which plays the
story scenes on the select screen and, after the last one, the ending.
"""
import io, json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import emu, emu_check, screens

ROOT = emu_check.ROOT
ROM = os.path.join(ROOT, 'game.gb')
OUT = os.path.join(ROOT, 'gfx', 'sprites', 'frames.json')


def load_assets():
    counts = screens.tile_counts()
    tiles = {ts: screens.built_tiles(ts, n) for ts, n in counts.items()}
    by_addr = {(int(ts[4:6], 16), int(ts[7:11], 16)): ts for ts in counts}
    return by_addr, tiles


class Recorder:
    def __init__(self):
        self.by_addr, self.tiles = load_assets()
        self.layers = {}      # id(pb) -> [None or (tile set, tile)] * 384
        self.states = {}      # saved state bytes -> layers
        self.frames = {}      # (bank, addr, tall) -> {'entries', 'bindings': {binding: n}, 'unresolved': n}
        self.rom = open(emu_check.ORIGINAL, 'rb').read()

    def attach(self, pb, layers=None):
        self.layers[id(pb)] = list(layers) if layers else [None] * 384
        pb.hook_register(0, 0x045E, self.on_unpack, pb)
        pb.hook_register(0, 0x0458, self.on_unpack_all, pb)
        pb.hook_register(0, 0x04A4, self.on_draw, pb)

    def on_unpack_all(self, pb):
        self.unpack(pb, 0x8000, 0x9800)

    def on_unpack(self, pb):
        r = pb.register_file
        self.unpack(pb, (r.B << 8) | r.C, (r.D << 8) | r.E)

    def unpack(self, pb, start, end):
        r = pb.register_file
        hl = r.HL
        bank = pb.memory[0xFFFD] if hl >= 0x4000 else 0
        ts = self.by_addr.get((bank, hl))
        lay = self.layers[id(pb)]
        first, last = (start - 0x8000) // 16, (end - 0x8000) // 16
        for v in range(max(first, 0), min(last, 384)):
            k = v - first
            lay[v] = (ts, k) if ts and k < len(self.tiles[ts]) else None

    def on_draw(self, pb):
        r = pb.register_file
        de = (r.D << 8) | r.E
        if de >= 0x8000:
            return
        bank = pb.memory[0xFFFD] if de >= 0x4000 else 0
        tall = bool(pb.memory[0xFF40] & 4)
        o = bank * 0x4000 + de - 0x4000 if de >= 0x4000 else de
        entries = []
        while len(entries) < 40:
            entries.append(list(self.rom[o:o + 4]))
            o += 4
            if entries[-1][3] & 0x0F:
                break
        key = (bank, de, tall)
        rec = self.frames.setdefault(key, {'entries': entries, 'bindings': {}, 'unresolved': 0})
        lay = self.layers[id(pb)]
        binding = []
        for _, _, t, _ in entries:
            for v in ((t & 0xFE, t | 1) if tall else (t,)):
                src = lay[v]
                vram = bytes(pb.memory[0x8000 + v * 16 + i] for i in range(16))
                if src is None or self.tiles[src[0]][src[1]] != vram:
                    rec['unresolved'] += 1
                    return
                binding.append((v, src[0], src[1]))
        b = tuple(sorted(set(binding)))
        rec['bindings'][b] = rec['bindings'].get(b, 0) + 1


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else OUT
    rec = Recorder()
    boot, snapshot, restore = emu.boot, emu_check.snapshot, emu_check.restore
    current = {}

    def my_boot(rom=ROM):
        pb = boot(rom)
        rec.attach(pb)
        current['pb'] = pb
        return pb

    def my_snapshot(pb):
        s = snapshot(pb)
        rec.states[s] = list(rec.layers[id(pb)])
        return s

    def my_restore(rom, state):
        pb = boot(rom)
        pb.load_state(io.BytesIO(state))
        rec.attach(pb, rec.states[state])
        current['pb'] = pb
        return pb

    emu.boot, emu_check.snapshot, emu_check.restore = my_boot, my_snapshot, my_restore
    n = sum(1 for _ in emu_check.route(ROM))
    print(f'route: {n} checkpoints, {len(rec.frames)} frames so far')

    # Win against each opponent: the story scenes, and after the last one the ending.
    pb = my_boot(ROM)
    pb.tick(300)
    emu.press(pb, 'start', wait=60)
    emu.press(pb, 'a', wait=60)
    pb.tick(60)
    menu = my_snapshot(pb)
    for o in range(11):
        pb = my_restore(ROM, menu)
        for _ in range(4):
            emu.press(pb, 'down', wait=15)
        for i in range(3):
            emu_check.press_poking(pb, 'a', {0xCF51: o})
        for i in range(6):
            emu_check.press_poking(pb, 'start', {0xCF51: o}, 60)
        for f in range(4000):
            if f > 200:
                pb.memory[0xC0B9] = 1
            pb.tick()
            if pb.memory[0xC0A0] == 7:
                break
        for i in range(60 if o < 10 else 300):
            pb.tick(100)
            if i % 3 == 2:
                emu.press(pb, 'a', wait=5)
        print(f'won against {o + 1}: {len(rec.frames)} frames so far')

    data = []
    for (bank, addr, tall), r in sorted(rec.frames.items()):
        data.append({'bank': bank, 'addr': addr, 'tall': tall, 'entries': r['entries'],
                     'unresolved': r['unresolved'],
                     'bindings': [{'tiles': [list(t) for t in b], 'count': n}
                                  for b, n in sorted(r['bindings'].items(), key=lambda kv: -kv[1])]})
    os.makedirs(os.path.dirname(out), exist_ok=True)
    json.dump(data, open(out, 'w'), indent=None, separators=(',', ':'))
    print(f'{len(data)} frames, {sum(1 for d in data if d["bindings"])} resolved, written to {out}')


if __name__ == '__main__':
    main()
