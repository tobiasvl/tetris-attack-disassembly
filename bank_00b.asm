; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00b", ROMX[$4000], BANK[$b]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_4000::
    INCBIN "gfx/rle/gfx_0B_4000.rle"
    ds   7, 0


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_5031::
    INCBIN "gfx/rle/gfx_0B_5031.rle"


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_6022::
    INCBIN "gfx/rle/gfx_0B_6022.rle"
    ds   3, 0


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_6ECB::
    INCBIN "gfx/rle/gfx_0B_6ECB.rle"
    ds   2, 0


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7804::
    INCBIN "gfx/rle/gfx_0B_7804.rle"
    ds   4, 0


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7995::
    INCBIN "gfx/rle/gfx_0B_7995.rle"
    ds   3, 0


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7B46::
    INCBIN "gfx/rle/gfx_0B_7B46.rle"


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7CF7::
    INCBIN "gfx/rle/gfx_0B_7CF7.rle"
    ds   7, 0

; $188 bytes of free space start at $7E78.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

