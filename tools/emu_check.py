"""Play the same route through two ROMs and compare the screens.

    python tools/emu_check.py [ROM_A] [ROM_B] [--out DIR] [--strict]

Defaults: the original ROM in input/ and game_hack.gb. Needs PyBoy (see
tools/emu.py). The route visits the title screen, the menus, every Endless stage,
Endless on HARD until GAME OVER (and both TRY AGAIN? answers), Time Trial on EASY
and NORMAL (and its result screen), Puzzle levels 1-6 and the Extra set's 1-6,
every Stage Clear round
(intro and play), story mode (dialogue, each of the 11 opponents' select screen and
match, two matches on HARD, and losing, which shows the game over screen), the congratulations, result
window, the four "TRY THIS" pages and the three versions of the staff credits, and takes screenshots on
the way. Locked levels, rounds and
opponents are reached by setting the game's variables while starting them, and
screens that need a finished game by setting the mode variables directly. Screens that differ are saved side by side in --out (default:
emu_check/) and listed; the exit status is 1 if any differ.

For an unmodified hack build every screen must match. The game's random numbers
come from the CPU's divider register, so a build whose code takes a few more
cycles (like the hack build) gets other random blocks: a screen also counts as
matching if all VRAM tile data and the window map are identical and the screen
differs only left of the window (the playfield), or only in the password on the
game over screen, or only in where the same sprites are. The credits pick their
first picture from the divider register too; the route resets it there. With edited graphics, look at
the saved screenshots instead (--all saves every checkpoint). --strict turns
those allowances off: for builds with the same timing (tools/shift_test.py).
"""
import io, os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import emu

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
ORIGINAL = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.0) [M][!].gb')


def snapshot(pb):
    f = io.BytesIO()
    pb.save_state(f)
    return f.getvalue()


def restore(rom, state):
    pb = emu.boot(rom)
    pb.load_state(io.BytesIO(state))
    return pb


def press_poking(pb, button, pokes, frames=90):
    """Press a button while holding RAM variables at the given values."""
    pb.button_press(button)
    for f in range(frames):
        for addr, value in pokes.items():
            pb.memory[addr] = value
        pb.tick()
        if f == 4:
            pb.button_release(button)


def credits_div(rom):
    """Address of the credits' `ldh a, [rDIV]` / `and 7` / `cp 1` in bank $1F
    (originally 1F:51F6), found by its bytes so a moved bank $1F still works."""
    data = open(rom, 'rb').read()[0x1F * 0x4000:0x20 * 0x4000]
    at = data.find(bytes.fromhex('F004E607FE01'))
    assert at >= 0 and data.count(bytes.fromhex('F004E607FE01')) == 1, 'credits rDIV read not found'
    return 0x4000 + at


def route(rom):
    """Yield (checkpoint name, (PIL image, VRAM))."""
    pb = emu.boot(rom)
    cur = {}
    shot = lambda: (cur['pb'].screen.image.convert('RGB').copy(), emu.vram(cur['pb']))
    cur['pb'] = pb
    pb.tick(300)
    yield 'title', shot()
    emu.press(pb, 'start', wait=60)
    yield 'main_menu', shot()
    emu.press(pb, 'a', wait=60)
    pb.tick(60)
    yield 'mode_menu', shot()
    menu = snapshot(pb)

    # Endless: speed/level screen, stage select, then each of the 6 stages.
    emu.press(pb, 'a', wait=60)
    emu.press(pb, 'a', wait=60)
    yield 'endless_level', shot()
    emu.press(pb, 'a', wait=60)
    pb.tick(60)
    yield 'endless_stage_select', shot()
    select = snapshot(pb)
    for k in range(6):
        pb = restore(rom, select)
        cur['pb'] = pb
        for _ in range(k % 3):
            emu.press(pb, 'right', wait=15)
        if k >= 3:
            emu.press(pb, 'down', wait=15)
        emu.press(pb, 'a', wait=90)
        pb.tick(60)
        yield f'endless_stage{k}_ready', shot()
        pb.tick(240)
        yield f'endless_stage{k}_play', shot()

    # Time Trial, Puzzle (levels 1 and 2), VS. Com story: down k times in the mode menu.
    for k, name, presses in ((1, 'time_trial', 6), (3, 'puzzle1', 6), (3, 'puzzle2', 6), (4, 'story', 6)):
        pb = restore(rom, menu)
        cur['pb'] = pb
        for _ in range(k):
            emu.press(pb, 'down', wait=15)
        for i in range(presses):
            if name == 'puzzle2':
                pb.memory[0xCF41] = 2      # level 2 is locked in a new game
            emu.press(pb, 'a', wait=90)
            if i == 1:
                yield f'{name}_menu', shot()
        pb.tick(120)
        yield f'{name}_1', shot()
        pb.tick(240)
        yield f'{name}_2', shot()
        if name == 'time_trial':
            # Skip to the end of the run (state 5): the result and best scores.
            pb.memory[0xC0A1] = 5
            pb.memory[0xC0C4] = 0
            pb.tick(400)
            yield 'time_trial_result', shot()
        if name == 'story':
            for i in range(4):
                emu.press(pb, 'a', wait=120)
                yield f'story_text{i}', shot()

    # Endless on HARD at speed 5, played (idle) until GAME OVER / TRY AGAIN?,
    # then both answers; Time Trial on NORMAL.
    for k, name, diff in ((0, 'endless_hard', 2), (1, 'time_trial_normal', 1)):
        pb = restore(rom, menu)
        cur['pb'] = pb
        for _ in range(k):
            emu.press(pb, 'down', wait=15)
        emu.press(pb, 'a', wait=120)
        for _ in range(4):
            emu.press(pb, 'right', wait=20)      # speed level 5
        emu.press(pb, 'down', wait=30)
        for _ in range(diff):
            emu.press(pb, 'right', wait=20)      # game level
        yield f'{name}_level', shot()
        emu.press(pb, 'a', wait=60)
        pb.tick(60)
        emu.press(pb, 'a', wait=90)
        pb.tick(300)
        yield f'{name}_play', shot()
        if name == 'endless_hard':
            for _ in range(60):                  # about 2400 frames
                if pb.memory[0xC0A1] not in (1, 2):
                    break
                pb.tick(60)
            pb.tick(200)
            yield 'endless_game_over', shot()
            over = snapshot(pb)
            emu.press(pb, 'a', wait=200)
            yield 'endless_try_again_yes', shot()
            pb = restore(rom, over)
            cur['pb'] = pb
            emu.press(pb, 'right', wait=30)
            emu.press(pb, 'a', wait=200)
            yield 'endless_try_again_no', shot()

    # Puzzle levels 3-6 ([$CF41]) and the Extra set ([$CF40] = 1, from a password).
    for extra in (0, 1):
        for level in range(1 if extra else 3, 7):
            pb = restore(rom, menu)
            cur['pb'] = pb
            for _ in range(3):
                emu.press(pb, 'down', wait=15)
            for i in range(6):
                pb.memory[0xCF41] = level
                pb.memory[0xCF40] = extra
                emu.press(pb, 'a', wait=90)
            pb.tick(360)
            yield f'puzzle{"_extra" if extra else ""}{level}', shot()

    # Stage Clear: the intro of each round ([$CF60] = 1-7), then its panel during play.
    for r in range(1, 8):
        pb = restore(rom, menu)
        cur['pb'] = pb
        for _ in range(2):
            emu.press(pb, 'down', wait=15)
        for i in range(4):
            press_poking(pb, 'a', {0xCF60: r})
        yield f'stage_clear{r}_intro', shot()
        press_poking(pb, 'start', {0xCF60: r}, 60)
        pb.tick(200)
        yield f'stage_clear{r}_play', shot()

    # VS. Com: a match against each opponent ([$CF51] = 0-10), skipping the dialogue.
    for o in range(11):
        pb = restore(rom, menu)
        cur['pb'] = pb
        for _ in range(4):
            emu.press(pb, 'down', wait=15)
        for i in range(3):
            press_poking(pb, 'a', {0xCF51: o})
        yield f'vs_com{o + 1}_select', shot()
        for i in range(6):
            press_poking(pb, 'start', {0xCF51: o}, 60)
        pb.tick(200)
        yield f'vs_com{o + 1}_play', shot()
        if o in (0, 9):
            # The same match on HARD ([$CF50] = 2; 10 opponents instead of 8).
            hard = restore(rom, menu)
            for _ in range(4):
                emu.press(hard, 'down', wait=15)
            for i in range(3):
                press_poking(hard, 'a', {0xCF51: o, 0xCF50: 2})
            for i in range(6):
                press_poking(hard, 'start', {0xCF51: o, 0xCF50: 2}, 60)
            hard.tick(200)
            cur['pb'] = hard
            yield f'vs_com_hard{o + 1}_play', shot()
            cur['pb'] = pb
        if o == 0:
            pb.tick(3000)              # the computer wins
            yield 'vs_com_lose', shot()
            emu.press(pb, 'a', wait=240)
            yield 'game_over', shot()

    # Screens started by setting the mode [$C0A0] from the mode menu: 10 the
    # congratulations, 13 the result window, 14 a "TRY THIS" page ([$D2D0] = 1-4),
    # 11 the staff credits (hiragana names), 12 the same with kanji names, 13 with
    # [$C0E0] >= 3 the credits with katakana names under the result window.
    for name, mode, pokes, frames in (('congratulations', 10, {}, [240]),
                                      ('result_window', 13, {}, [360]),
                                      ('try_this_a', 14, {0xD2D0: 1}, [240]),
                                      ('try_this_b', 14, {0xD2D0: 2}, [240]),
                                      ('try_this_c', 14, {0xD2D0: 3}, [240]),
                                      ('try_this_d', 14, {0xD2D0: 4}, [240]),
                                      ('credits', 11, {}, [240, 900, 900, 900, 900, 900]),
                                      ('credits_kanji', 12, {}, [1140, 900, 12300]),   # 3: the copyright block at the end
                                      ('credits_katakana', 13, {0xC0E0: 3}, [1140, 900])):
        pb = restore(rom, menu)
        cur['pb'] = pb
        # The credits pick their first picture from rDIV (1F:51F6): reset it there.
        pb.hook_register(0x1F, credits_div(rom), lambda p: p.memory.__setitem__(0xFF04, 0), pb)
        pb.memory[0xC0A0] = mode
        pb.memory[0xC0A1] = 0
        for addr, value in pokes.items():
            pb.memory[addr] = value
        for i, f in enumerate(frames):
            pb.tick(f)
            yield name + (str(i + 1) if len(frames) > 1 else ''), shot()


# Areas that depend on the random game (x0, y0, x1, y1), ignored when all VRAM
# tile data is identical: the password on the game over screen.
RANDOM_AREAS = {'game_over': (0, 88, 160, 104)}


def random_area_only(name, ia, va, ib, vb):
    if name not in RANDOM_AREAS or va['tiles'] != vb['tiles']:
        return False
    a, b = ia.copy(), ib.copy()
    a.paste('black', RANDOM_AREAS[name])
    b.paste('black', RANDOM_AREAS[name])
    return a.tobytes() == b.tobytes()


def sprite_positions_only(va, vb):
    """Same graphics and maps, and the same sprites, only at other positions
    (animations that depend on timing)?"""
    keys = ('tiles', 'map98', 'map9c', 'lcdc', 'scx', 'scy', 'wx', 'wy')
    if any(va[k] != vb[k] for k in keys):
        return False
    sprites = lambda oam: sorted(oam[i + 2:i + 4] for i in range(0, 0xA0, 4))
    return sprites(va['oam']) == sprites(vb['oam'])


def playfield_only(ia, va, ib, vb):
    """Same graphics, only the playfield (background left of the window) differs?"""
    if va['tiles'] != vb['tiles'] or va['map9c'] != vb['map9c'] or va['lcdc'] != vb['lcdc']:
        return False
    if not (va['lcdc'] & 0x20) or va['wx'] != vb['wx'] or va['wy'] != vb['wy']:
        return False
    left = max(0, va['wx'] - 7)
    box = (left, va['wy'], ia.width, ia.height)
    return ia.crop(box).tobytes() == ib.crop(box).tobytes()


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    out = os.path.join(ROOT, 'emu_check')
    if '--out' in sys.argv:
        out = sys.argv[sys.argv.index('--out') + 1]
        args.remove(out)
    a = args[0] if len(args) > 0 else ORIGINAL
    b = args[1] if len(args) > 1 else os.path.join(ROOT, 'game_hack.gb')
    save_all = '--all' in sys.argv
    from PIL import Image
    os.makedirs(out, exist_ok=True)
    differ = []
    n = 0
    random_only = []
    for (name, (ia, va)), (_, (ib, vb)) in zip(route(a), route(b)):
        n += 1
        same = ia.tobytes() == ib.tobytes()
        if not same and '--strict' not in sys.argv and (playfield_only(ia, va, ib, vb) or random_area_only(name, ia, va, ib, vb)
                         or sprite_positions_only(va, vb)):
            random_only.append(name)
            same = True
        if not same:
            differ.append(name)
        if not same or save_all:
            pair = Image.new('RGB', (ia.width * 2 + 8, ia.height), 'red')
            pair.paste(ia, (0, 0))
            pair.paste(ib, (ia.width + 8, 0))
            pair.resize((pair.width * 2, pair.height * 2)).save(os.path.join(out, name + '.png'))
    if random_only:
        print(f'{len(random_only)} differ only in the (random) playfield, password or sprite positions: '
              f'{", ".join(random_only)}')
    print(f'{n} checkpoints, {len(differ)} differ' + (': ' + ', '.join(differ) if differ else ''))
    if differ:
        print(f'side by side (left: {os.path.basename(a)}, right: {os.path.basename(b)}) in {out}/')
    sys.exit(1 if differ else 0)


if __name__ == '__main__':
    main()
