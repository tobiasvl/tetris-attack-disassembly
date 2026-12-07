#!/usr/bin/env python3
"""Extract the staff credits (bank $1E) from the original ROM to text/credits.asm.

The credits are a list of blocks that scroll up the screen:
  block   = control byte, then rows of 16 tile numbers, then $00
  control = $01 (rows only), $02 (also load the next picture), $03 (end)
Letters, spaces and the header borders become strings (see the charmap in
text/credits.asm). Picture rows become credits_picture, and anything else
is written as raw tile numbers.

Usage: tools/extract_credits.py [--force]
"""
import os
import sys

ROM = 'input/Tetris Attack (U) (V1.0) [M][!].gb'
OUT = 'text/credits.asm'
BANK, START = 0x1E, 0x7231

CHARS = {0xFF: ' ', 0xFA: '~', 0xFB: '='}
for i, c in enumerate('ABCDEFGHIJKLMNOPQRSTUVWXYZ'):
    if c not in 'QX':  # those tiles hold pieces of a logo instead
        CHARS[0x80 + i] = c
        CHARS[0xE0 + i] = c.lower()

HEADER = '''\
; Staff credits, shown after the ending. They scroll up the screen one row
; at a time, so each block below is a stack of rows in the order they appear.
;
; Edit freely: rows, blocks and names can be added, removed or changed, and
; the build works out the size. Each row is 16 tiles wide; shorter rows are
; padded with spaces, and a longer row stops the build.
;
; Characters (the charmap below):
;   A-Z    the big title font
;   a-z    the font used for names. It also shows capital letters; lowercase
;          here only picks the font.
;   space
;   ~      the wavy border above a heading
;   =      the wavy border below a heading
; There is no Q or X in either font: those tiles hold pieces of a logo.
; Using a character that isn't in the charmap stops the build.
;
; Macros (macros.asm):
;   credits_block            start a block of rows
;   credits_block_picture    start a block that also loads the next picture
;                            (pictures alternate between two tile slots)
;   credits_row "text"       one row; raw tile numbers can be mixed in.
;                            credits_row on its own is an empty row.
;   credits_picture [left, width]
;                            the two rows that show this block's picture,
;                            starting at column left (default 2), width
;                            tiles wide (default 14, at most 16)
;   credits_end              end of the credits
;
; The pictures are stored elsewhere, in a fixed order (not found yet), and
; each credits_block_picture loads the next one. Adding or removing a
; picture block shifts all the pictures after it, so keep the 24 picture
; blocks and change their text instead.
;
; The credits must stay in one bank, but it can be any bank: if they grow
; too big for bank $1E, change BANK[$1E] in bank_01e.asm to e.g. BANK[$18].
'''


def main():
    if os.path.exists(OUT) and '--force' not in sys.argv:
        sys.exit(f'{OUT} exists; use --force to overwrite it')
    rom = open(ROM, 'rb').read()
    base = BANK * 0x4000 - 0x4000
    p = START
    byte = lambda a: rom[base + a]

    out = [HEADER, 'PUSHC', 'NEWCHARMAP credits']
    out += [f'    CHARMAP "{c}", ${b:02X}' for b, c in sorted(CHARS.items(), key=lambda x: (x[1] != ' ', x[0]))]
    out += ['', 'Credits::']
    pictures = 0
    while True:
        ctrl = byte(p); p += 1
        if ctrl == 3:
            out.append('    credits_end')
            break
        assert ctrl in (1, 2), hex(p)
        if ctrl == 2:
            pictures += 1
        out.append('')
        out.append('    credits_block_picture' if ctrl == 2 else '    credits_block')
        slot = 0xA0 if pictures % 2 else 0xC0
        rows, raw_noted = [], False
        while True:
            rows.append(bytes(rom[base + p:base + p + 16])); p += 16
            if byte(p) == 0:
                p += 1
                break
        i = 0
        while i < len(rows):
            pic = picture(rows, i, slot) if ctrl == 2 else None
            if pic:
                left, width = pic
                out.append('    credits_picture' + ('' if (left, width) == (2, 14) else f' {left}, {width}'))
                i += 2
                continue
            args = row_args(rows[i])
            if '$' in args and not raw_noted:
                out.append('    ; Raw numbers are tiles: $80-$FF of gfx/tiles/gfx_1E_6C10.png'
                           + (', or this block\'s picture' if ctrl == 2 else ''))
                raw_noted = True
            out.append(('    credits_row ' + args).rstrip())
            i += 1
    out.append('POPC')
    text = '\n'.join(out) + '\n'
    end = p

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    open(OUT, 'w').write(text)
    print(f'{OUT}: {end - START} bytes, ${START:04X}-${end - 1:04X}')


def picture(rows, i, slot):
    """(left, width) if rows i and i+1 are the picture rows for this slot."""
    if i + 1 >= len(rows):
        return None
    a, b = rows[i], rows[i + 1]
    for left in range(16):
        if a[left] != 0xFF:
            break
    width = 0
    while left + width < 16 and a[left + width] == slot + width:
        width += 1
    if width == 0:
        return None
    want_a = bytes([0xFF] * left + [slot + k for k in range(width)] + [0xFF] * (16 - left - width))
    want_b = bytes([0xFF] * left + [slot + 0x10 + k for k in range(width)] + [0xFF] * (16 - left - width))
    return (left, width) if a == want_a and b == want_b else None


def row_args(row):
    row = row.rstrip(b'\xFF')  # the macro pads with spaces
    if not row:
        return ''
    args, text = [], ''
    for b in row:
        if b in CHARS:
            text += CHARS[b]
        else:
            if text:
                args.append(f'"{text}"'); text = ''
            args.append(f'${b:02X}')
    if text:
        args.append(f'"{text}"')
    return ', '.join(args)


if __name__ == '__main__':
    main()
