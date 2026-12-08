"""Play every song and sound effect in two ROMs and compare the sound output.

    ~/venvs/pyboy/bin/python tools/sound_check.py [ROM_A] [ROM_B] [--frames N]

Defaults: the original ROM in input/ and game_hack.gb. Screenshots can't tell
whether music plays right, so this starts each song (1-35: writes its number
to [$D368], the request the sound update at 00:1500 reads; songs 1-28 are played by
the driver in bank 8, the rest by the one in bank 7) on the title screen and
compares the emulated audio samples of every frame for N frames (default
1800 = 30 s). Then the same for each sound effect (1-80: [$D360], read by
07:4178; dispatch table 07:41B3) for 240 frames. Prints the first differing frame per song; the exit status is 1
if any differ. Run it with tools/shift_test.py's ROM to check a moved bank.
"""
import hashlib, io, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
ORIGINAL = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')
SONGS = range(1, 0x24)
EFFECTS = range(1, 81)       # the dispatch table at 07:41B3 has entries 0-80


def sound_update(rom):
    """Address of the sound update (originally 00:1500, `ld a, [$D3F0]` / `cp 1`),
    found by its bytes so a moved bank 0 still works."""
    data = open(rom, 'rb').read()[:0x4000]
    pat = bytes.fromhex('FAF0D3FE01')
    assert data.count(pat) == 1, 'sound update not found'
    return data.find(pat)


def play(rom, frames):
    from pyboy import PyBoy
    pb = PyBoy(rom, window='null', sound_emulated=True)
    pb.set_emulation_speed(0)
    pb.tick(400)
    state = io.BytesIO()
    pb.save_state(state)
    # Requests are written at the start of the sound update (00:1500): a frame
    # can end inside it, after the driver read [$D360] but before it is cleared.
    pending = {}

    def request(_):
        for addr, value in pending.items():
            pb.memory[addr] = value
        pending.clear()
    pb.hook_register(0, sound_update(rom), request, None)
    out = {}
    for name, addr, ids, n in (('song', 0xD368, SONGS, frames), ('effect', 0xD360, EFFECTS, 240)):
        for i in ids:
            state.seek(0)
            pb.load_state(state)
            pending[addr] = i
            out[name, i] = []
            for f in range(n):
                pb.tick(1, False)
                out[name, i].append(hashlib.sha1(pb.sound.ndarray.tobytes()).digest())
    pb.stop(save=False)
    return out


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    frames = 1800
    if '--frames' in sys.argv:
        frames = int(sys.argv[sys.argv.index('--frames') + 1])
        args.remove(str(frames))
    a = args[0] if args else ORIGINAL
    b = args[1] if len(args) > 1 else os.path.join(ROOT, 'game_hack.gb')
    sa, sb = play(a, frames), play(b, frames)
    differ = []
    for key in sa:
        first = next((f for f, (x, y) in enumerate(zip(sa[key], sb[key])) if x != y), None)
        if first is not None:
            differ.append(f'{key[0]} {key[1]} (frame {first})')
    print(f'{len(SONGS)} songs x {frames} frames and {len(EFFECTS)} sound effects, {len(differ)} differ'
          + (': ' + ', '.join(differ) if differ else ''))
    sys.exit(1 if differ else 0)


if __name__ == '__main__':
    main()
