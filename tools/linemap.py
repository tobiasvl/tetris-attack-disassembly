"""The ROM address of every line of the bank files, as the assembler sees it.

    python3 tools/linemap.py bank_004.asm      # prints line: bank:address

Assembles a copy of the sources in which every instruction/data line outside
`IF` blocks is preceded by a marker label, links it (normal build) and reads the
markers back from the .sym file. So macros, `asset`, INCBIN and `ds` are all
handled by the assembler itself. Needs the assets built (`make` first).

linemap() -> {file: {line number (1-based): (bank, address)}}
"""
import os, re, subprocess, sys, tempfile

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))

LINE = re.compile(r'^\s+[A-Za-z_]')            # an instruction, data or macro line
SKIP = re.compile(r'^\s*(SECTION|INCLUDE|IF|ELIF|ELSE|ENDC|ENDM|MACRO|DEF|ASSERT|PUSHS|POPS|charmap|LOAD|ENDL|REPT|ENDR|FOR)\b', re.I)


def bank_files():
    return [l.split('"')[1] for l in open(os.path.join(ROOT, 'game.asm'))
            if l.startswith('INCLUDE "bank_')]


def linemap(files=None):
    files = bank_files() if files is None else files
    with tempfile.TemporaryDirectory() as tmp:
        names = {}
        for f in bank_files():
            src = open(os.path.join(ROOT, f)).read().split('\n')
            out, depth = [], 0
            for i, line in enumerate(src, 1):
                s = line.strip().split(';')[0].strip()
                if re.match(r'IF\b', s, re.I):
                    depth += 1
                elif re.match(r'ENDC\b', s, re.I):
                    depth -= 1
                if f in files and depth == 0 and LINE.match(line) and not SKIP.match(line):
                    lab = f'__LM_{len(names)}'
                    names[lab] = (f, i)
                    out.append(lab + '::')
                out.append(line)
            open(os.path.join(tmp, f), 'w').write('\n'.join(out))
        game = open(os.path.join(ROOT, 'game.asm')).read()
        game = re.sub(r'INCLUDE "(bank_[^"]+)"', lambda m: f'INCLUDE "{tmp}/{m[1]}"', game)
        open(os.path.join(tmp, 'game.asm'), 'w').write(game)
        obj, rom, sym = (os.path.join(tmp, n) for n in ('g.o', 'g.gb', 'g.sym'))
        subprocess.run(['rgbasm', '-p', '255', '-o', obj, os.path.join(tmp, 'game.asm')], cwd=ROOT, check=True)
        subprocess.run(['rgblink', '-p', '255', '-n', sym, '-o', rom, obj], cwd=ROOT, check=True)
        out = {f: {} for f in files}
        for line in open(sym):
            m = re.match(r'([0-9A-Fa-f]+):([0-9A-Fa-f]{4}) (__LM_\d+)$', line.strip())
            if m:
                f, i = names[m[3]]
                out[f][i] = (int(m[1], 16), int(m[2], 16))
        return out


if __name__ == '__main__':
    for f, lines in linemap(sys.argv[1:] or None).items():
        for i, (b, a) in sorted(lines.items()):
            print(f'{f}:{i}: {b:02X}:{a:04X}')
