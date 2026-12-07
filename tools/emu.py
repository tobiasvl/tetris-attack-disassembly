"""Headless emulator helpers (PyBoy) for checking the built ROM.

Not needed for the build. Setup, once, in a virtual environment outside the repo:
    python3 -m venv ~/venvs/pyboy && ~/venvs/pyboy/bin/pip install pyboy pillow
Then e.g.:
    ~/venvs/pyboy/bin/python tools/emu.py shot 300 title.png
        (boot game.gb, run 300 frames, save a screenshot)

As a library:
    from emu import boot, press, vram, shot
    pb = boot('game.gb'); pb.tick(300); press(pb, 'start'); v = vram(pb)

vram() returns the tile data ($8000-$97FF), both tile maps and the LCD
registers, which is how the screen layers in tools/screens.py were checked.
"""
import sys


def boot(rom='game.gb'):
    from pyboy import PyBoy
    pb = PyBoy(rom, window='null', sound_emulated=False)
    pb.set_emulation_speed(0)
    return pb


def press(pb, button, hold=4, wait=20):
    """Press and release a button ('a', 'b', 'start', 'select', 'up', ...), then wait."""
    pb.button_press(button)
    pb.tick(hold)
    pb.button_release(button)
    pb.tick(wait)


def vram(pb):
    m = pb.memory
    return dict(tiles=bytes(m[0x8000 + i] for i in range(0x1800)),
                map98=bytes(m[0x9800 + i] for i in range(0x400)),
                map9c=bytes(m[0x9C00 + i] for i in range(0x400)),
                lcdc=m[0xFF40], scx=m[0xFF43], scy=m[0xFF42], wx=m[0xFF4B], wy=m[0xFF4A],
                oam=bytes(m[0xFE00 + i] for i in range(0xA0)))


def shot(pb, path, scale=2):
    im = pb.screen.image.convert('RGB')
    im.resize((im.width * scale, im.height * scale)).save(path)


def save_state(pb, path):
    with open(path, 'wb') as f:
        pb.save_state(f)


def load_state(path, rom='game.gb'):
    pb = boot(rom)
    with open(path, 'rb') as f:
        pb.load_state(f)
    return pb


if __name__ == '__main__':
    if len(sys.argv) == 4 and sys.argv[1] == 'shot':
        pb = boot()
        pb.tick(int(sys.argv[2]))
        shot(pb, sys.argv[3])
    else:
        sys.exit(__doc__)
