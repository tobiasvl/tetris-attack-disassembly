; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00b", ROMX[$4000], BANK[$b]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_4000::
    INCBIN "gfx/rle/gfx_0B_4000.rle"
    end_asset_slot Gfx_0B_4000, $1031


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_5031::
    INCBIN "gfx/rle/gfx_0B_5031.rle"
    end_asset_slot Gfx_0B_5031, $0FF1


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_6022::
    INCBIN "gfx/rle/gfx_0B_6022.rle"
    end_asset_slot Gfx_0B_6022, $0EA9


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_0B_6ECB::
    INCBIN "gfx/rle/gfx_0B_6ECB.rle"
    end_asset_slot Gfx_0B_6ECB, $0939


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7804::
    INCBIN "gfx/rle/gfx_0B_7804.rle"
    end_asset_slot Gfx_0B_7804, $0191


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7995::
    INCBIN "gfx/rle/gfx_0B_7995.rle"
    end_asset_slot Gfx_0B_7995, $01B1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7B46::
    INCBIN "gfx/rle/gfx_0B_7B46.rle"
    end_asset_slot Gfx_0B_7B46, $01B1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0B_7CF7::
    INCBIN "gfx/rle/gfx_0B_7CF7.rle"
    end_asset_slot Gfx_0B_7CF7, $0181

; $188 bytes of free space start at $7E78.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

