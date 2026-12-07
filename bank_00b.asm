; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00b", ROMX[$4000], BANK[$b]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_0B_4000, "gfx/rle/gfx_0B_4000.rle", $1031, $0B, $1A


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_0B_5031, "gfx/rle/gfx_0B_5031.rle", $0FF1, $0B, $1A


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_0B_6022, "gfx/rle/gfx_0B_6022.rle", $0EA9, $0B, $1A


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_0B_6ECB, "gfx/rle/gfx_0B_6ECB.rle", $0939, $0B, $1A


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_0B_7804, "gfx/rle/gfx_0B_7804.rle", $0191, $1A


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_0B_7995, "gfx/rle/gfx_0B_7995.rle", $01B1, $1A


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_0B_7B46, "gfx/rle/gfx_0B_7B46.rle", $01B1, $1A


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_0B_7CF7, "gfx/rle/gfx_0B_7CF7.rle", $0181, $1A

; $188 bytes of free space start at $7E78.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

