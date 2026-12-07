; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $01e", ROMX[$4000], BANK[$1e]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_1E_4000, "gfx/rle/gfx_1E_4000.rle", $11B1, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_51B1, "gfx/rle/gfx_1E_51B1.rle", $0179, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_532A, "gfx/rle/gfx_1E_532A.rle", $01D1, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_54FB, "gfx/rle/gfx_1E_54FB.rle", $01C1, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_56BC, "gfx/rle/gfx_1E_56BC.rle", $0191, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_584D, "gfx/rle/gfx_1E_584D.rle", $0199, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_59E6, "gfx/rle/gfx_1E_59E6.rle", $01B9, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_5B9F, "gfx/rle/gfx_1E_5B9F.rle", $0171, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_5D10, "gfx/rle/gfx_1E_5D10.rle", $0139, $1E


; RLE, bitplanes separated, unpacks to $0100 bytes
    asset Gfx_1E_5E49, "gfx/rle/gfx_1E_5E49.rle", $00C1, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_5F0A, "gfx/rle/gfx_1E_5F0A.rle", $0129, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_6033, "gfx/rle/gfx_1E_6033.rle", $0199, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_61CC, "gfx/rle/gfx_1E_61CC.rle", $0189, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_6355, "gfx/rle/gfx_1E_6355.rle", $0169, $1E


; RLE, bitplanes separated, unpacks to $0200 bytes
    asset Gfx_1E_64BE, "gfx/rle/gfx_1E_64BE.rle", $01E9, $1E


; RLE, bitplanes separated, unpacks to $0800 bytes
    asset Gfx_1E_66A7, "gfx/rle/gfx_1E_66A7.rle", $0569, $1E


; RLE, bitplanes separated, unpacks to $0800 bytes
    asset Gfx_1E_6C10, "gfx/rle/gfx_1E_6C10.rle", $0621, $1E

; The staff credits ($0D57 bytes, originally at $7231) are in text/credits.asm.
; They are in their own section below, so they can grow or move to another bank.
; The bank ends here, so the free space from $7231 on is shared by the credits
; and any assets of this bank that outgrow their slots.

SECTION "Credits", ROMX, BANK[$1E]
INCLUDE "text/credits.asm"
