"""Copy edits to every place that shows the same 8x8 tile (`make sync`).

  - Characters, sprite and playfield pictures (gfx/characters/, gfx/sprites/,
    gfx/playfield/): a square
    changed in one place is copied to every other square showing that tile,
    mirrored where the game mirrors it. Stripes drawn over are put back.
  - In-game panels (gfx/screens/panel_10_*.png): a cell edited in one panel is
    copied to every panel cell showing the same tile.

A change is compared with the last build (gfx/rle/), or with the original ROM
before the first build. A tile changed in different ways in different places is
reported and left alone.
"""
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import screens, sprites

changed, conflicts = (a + b for a, b in zip(sprites.sync(), screens.sync()))
if not changed and not conflicts:
    print('nothing to copy')
sys.exit(1 if conflicts else 0)
