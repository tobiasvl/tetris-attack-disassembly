"""Shift test: move everything in a bank and see whether the game still works.

    python3 tools/shift_test.py BANK [N] [--line L] [--v11]

--v11 does the same for version 1.1: builds with -DV11 and compares with the
v1.1 ROM in input/.

Builds the normal ROM with `ds N, $00` (default 1) inserted at the start of
bank BANK's first section (or before line L of its file), so every byte after
that point moves. Then runs tools/emu_check.py, original vs shifted. It passes
only if nothing refers to the moved code and data by a raw address, at least
on the emulator check's route (screens, tools/emu_check.py --strict) and in
every song (tools/sound_check.py). A pass says nothing about code the route never
runs (two-player link mode, passwords, Super Game Boy, Stage Clear and Puzzle
on other game levels, ...):
a raw address used only there still breaks when the bank moves. Needs `make` first (assets) and the PyBoy venv.
"""
import os, re, subprocess, sys, tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import linemap

ROOT = linemap.ROOT
PY = os.path.expanduser('~/venvs/pyboy/bin/python')


def build(bank, n, line=None, out=None, v11=False):
    f = f'bank_{bank:03x}.asm'
    tmp = tempfile.mkdtemp()
    for g in linemap.bank_files():
        src = open(os.path.join(ROOT, g)).read().split('\n')
        if g == f:
            if line is None:
                line = next(i for i, l in enumerate(src, 1) if l.startswith('SECTION')) + 1
            src.insert(line - 1, f'    ds   {n}, $00   ; shift test')
            # Keep the section size: take the bytes from the $FF margin at the end
            # (some banks are full).
            for k in range(len(src) - 1, 0, -1):
                m = re.match(r'\s+ds\s+(\d+), \$FF\s*$', src[k])
                if m:
                    src[k] = f'    ds   {int(m[1]) - n}, $FF' if int(m[1]) > n else ''
                    break
                if src[k].strip() and not src[k].lstrip().startswith(';'):
                    # no margin: drop n trailing filler bytes (rst $38 = $FF, nop = $00)
                    tail = [j for j in range(len(src)) if re.match(r'\s+(rst\s+\$38|nop)\b', src[j])][-n:]
                    if len(tail) == n and all(j > len(src) - 3 * n - 5 for j in tail):
                        for j in reversed(tail):
                            del src[j]
                    break
        open(os.path.join(tmp, g), 'w').write('\n'.join(src))
    game = open(os.path.join(ROOT, 'game.asm')).read()
    game = re.sub(r'INCLUDE "(bank_[^"]+)"', lambda m: f'INCLUDE "{tmp}/{m[1]}"', game)
    open(os.path.join(tmp, 'game.asm'), 'w').write(game)
    out = out or os.path.join(tmp, 'shifted.gb')
    subprocess.run(['rgbasm', '-p', '255'] + (['-DV11'] if v11 else []) + ['-o', f'{tmp}/g.o', f'{tmp}/game.asm'],
                   cwd=ROOT, check=True)
    subprocess.run(['rgblink', '-p', '255', '-o', out, f'{tmp}/g.o'], cwd=ROOT, check=True)
    subprocess.run(['rgbfix', '-t', 'TETRIS ATTACK', '-j', '-n', '1' if v11 else '0', '-r', '0', '-s', '-l', '0x33', '-k', '01',
                    '-m', 'MBC1', '-v', '-p', '0xFF', out], cwd=ROOT, check=True)
    return out


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    if not args:
        raise SystemExit(__doc__)
    bank = int(args[0], 16)
    n = int(args[1]) if len(args) > 1 else 1
    line = int(sys.argv[sys.argv.index('--line') + 1]) if '--line' in sys.argv else None
    if line:
        args = args[:2]
    v11 = '--v11' in sys.argv
    rom = build(bank, n, line, v11=v11)
    orig = os.path.join(ROOT, 'input', 'Tetris Attack (U) (V1.1) [S].gb' if v11 else 'Tetris Attack (U) (V1.0) [M][!].gb')
    # Same timing as the original, so every screen must match exactly.
    r1 = subprocess.run([PY, os.path.join(ROOT, 'tools', 'emu_check.py'), orig, rom, '--strict'], cwd=ROOT)
    # Screenshots can't hear: also compare every song's sound output.
    r2 = subprocess.run([PY, os.path.join(ROOT, 'tools', 'sound_check.py'), orig, rom], cwd=ROOT)
    sys.exit(1 if r1.returncode or r2.returncode else 0)
