; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $005", ROMX[$4000], BANK[$5]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_05_4000::
    INCBIN "gfx/rle/gfx_05_4000.rle"
    end_asset_slot Gfx_05_4000, $0BB9


; RLE, unpacks to $0240 bytes -> $9800
Tilemap_05_4BB9::
    INCBIN "gfx/rle/tilemap_05_4BB9.rle"
    end_asset_slot Tilemap_05_4BB9, $00C4


; RLE, unpacks to $0240 bytes -> $9800
Tilemap_05_4C7D::
    INCBIN "gfx/rle/tilemap_05_4C7D.rle"
    end_asset_slot Tilemap_05_4C7D, $0129


; uncompressed -> $9C00
Tilemap_05_4DA6::
    INCBIN "gfx/tilemaps/tilemap_05_4DA6.tilemap"
    end_asset_slot Tilemap_05_4DA6, $0100

    DB   $0C, $0C, $0C, $0C, $0C, $0C, $0C, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $A2, $09, $B3, $B4, $B5, $09, $7F, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $A5, $09, $B6, $B7, $B8, $09, $7F, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $0A, $0A, $0A, $0A, $0A, $0A, $0A, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $E1, $E2, $09, $F0, $F1, $F2, $09, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $E4, $E5, $09, $F3, $F4, $F5, $09, $09, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0E, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $0F, $72, $73, $74, $75, $76, $72, $73, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F
    DB   $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F, $7F

    ld   a, a                                     ; $4FA5: $7F

; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_4FA6::
    INCBIN "gfx/text/text_05_4FA6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5706::
    INCBIN "gfx/text/text_05_5706.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_579E::
    INCBIN "gfx/text/text_05_579E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5806::
    INCBIN "gfx/text/text_05_5806.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_58A6::
    INCBIN "gfx/text/text_05_58A6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5946::
    INCBIN "gfx/text/text_05_5946.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_59EE::
    INCBIN "gfx/text/text_05_59EE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5A9E::
    INCBIN "gfx/text/text_05_5A9E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5B3E::
    INCBIN "gfx/text/text_05_5B3E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5BDE::
    INCBIN "gfx/text/text_05_5BDE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5C96::
    INCBIN "gfx/text/text_05_5C96.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5D5E::
    INCBIN "gfx/text/text_05_5D5E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5DFE::
    INCBIN "gfx/text/text_05_5DFE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5EA6::
    INCBIN "gfx/text/text_05_5EA6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_5F5E::
    INCBIN "gfx/text/text_05_5F5E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_6036::
    INCBIN "gfx/text/text_05_6036.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_6306::
    INCBIN "gfx/text/text_05_6306.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_657E::
    INCBIN "gfx/text/text_05_657E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_661E::
    INCBIN "gfx/text/text_05_661E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_68A6::
    INCBIN "gfx/text/text_05_68A6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_69C6::
    INCBIN "gfx/text/text_05_69C6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_6B7E::
    INCBIN "gfx/text/text_05_6B7E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_6C86::
    INCBIN "gfx/text/text_05_6C86.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_7086::
    INCBIN "gfx/text/text_05_7086.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_711E::
    INCBIN "gfx/text/text_05_711E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_729E::
    INCBIN "gfx/text/text_05_729E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_76BE::
    INCBIN "gfx/text/text_05_76BE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_779E::
    INCBIN "gfx/text/text_05_779E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_05_7916::
    INCBIN "gfx/text/text_05_7916.bin"


    ld   a, [$D76D]                               ; $7A16: $FA $6D $D7
    and  a                                        ; $7A19: $A7
    jr   z, jr_005_7A2E                           ; $7A1A: $28 $12

    cp   $01                                      ; $7A1C: $FE $01
    jr   nz, jr_005_7A24                          ; $7A1E: $20 $04

    call Call_005_7B90                            ; $7A20: $CD $90 $7B
    ret                                           ; $7A23: $C9


jr_005_7A24:
    call Call_005_7BAC                            ; $7A24: $CD $AC $7B
    ld   de, $9CD1                                ; $7A27: $11 $D1 $9C
    ld   a, $79                                   ; $7A2A: $3E $79
    ld   [de], a                                  ; $7A2C: $12
    ret                                           ; $7A2D: $C9


jr_005_7A2E:
    ld   a, [$D777]                               ; $7A2E: $FA $77 $D7
    and  a                                        ; $7A31: $A7
    jr   z, jr_005_7A68                           ; $7A32: $28 $34

    ld   a, [$D772]                               ; $7A34: $FA $72 $D7
    ld   h, a                                     ; $7A37: $67
    ld   a, [$D773]                               ; $7A38: $FA $73 $D7
    ld   l, a                                     ; $7A3B: $6F
    xor  a                                        ; $7A3C: $AF
    ld   [hl+], a                                 ; $7A3D: $22
    ld   [hl+], a                                 ; $7A3E: $22
    ld   [hl+], a                                 ; $7A3F: $22
    ld   [hl+], a                                 ; $7A40: $22
    ld   [hl+], a                                 ; $7A41: $22
    ld   [hl+], a                                 ; $7A42: $22
    ld   [hl+], a                                 ; $7A43: $22
    ld   [hl+], a                                 ; $7A44: $22
    ld   [hl+], a                                 ; $7A45: $22
    ld   [hl+], a                                 ; $7A46: $22
    ld   [hl+], a                                 ; $7A47: $22
    ld   [hl+], a                                 ; $7A48: $22
    ld   [hl+], a                                 ; $7A49: $22
    ld   [hl+], a                                 ; $7A4A: $22
    ld   [hl+], a                                 ; $7A4B: $22
    ld   [hl+], a                                 ; $7A4C: $22
    ld   a, h                                     ; $7A4D: $7C
    cp   $97                                      ; $7A4E: $FE $97
    jr   nz, jr_005_7A5F                          ; $7A50: $20 $0D

    ld   a, $95                                   ; $7A52: $3E $95
    ld   [$D772], a                               ; $7A54: $EA $72 $D7
    xor  a                                        ; $7A57: $AF
    ld   [$D773], a                               ; $7A58: $EA $73 $D7
    ld   [$D777], a                               ; $7A5B: $EA $77 $D7
    ret                                           ; $7A5E: $C9


jr_005_7A5F:
    ld   a, h                                     ; $7A5F: $7C
    ld   [$D772], a                               ; $7A60: $EA $72 $D7
    ld   a, l                                     ; $7A63: $7D
    ld   [$D773], a                               ; $7A64: $EA $73 $D7
    ret                                           ; $7A67: $C9


jr_005_7A68:
    ld   a, [$D776]                               ; $7A68: $FA $76 $D7
    and  a                                        ; $7A6B: $A7
    jr   z, jr_005_7A89                           ; $7A6C: $28 $1B

    cp   $01                                      ; $7A6E: $FE $01
    jr   nz, jr_005_7A7C                          ; $7A70: $20 $0A

    ld   a, [$D70E]                               ; $7A72: $FA $0E $D7
    and  $0F                                      ; $7A75: $E6 $0F
    ret  nz                                       ; $7A77: $C0

    call Call_005_7B90                            ; $7A78: $CD $90 $7B
    ret                                           ; $7A7B: $C9


jr_005_7A7C:
    xor  a                                        ; $7A7C: $AF
    ld   [$D776], a                               ; $7A7D: $EA $76 $D7
    ld   a, $01                                   ; $7A80: $3E $01
    ld   [$D777], a                               ; $7A82: $EA $77 $D7
    call Call_005_7BA5                            ; $7A85: $CD $A5 $7B
    ret                                           ; $7A88: $C9


jr_005_7A89:
    ld   a, [$D775]                               ; $7A89: $FA $75 $D7
    bit  4, a                                     ; $7A8C: $CB $67
    jr   nz, jr_005_7A98                          ; $7A8E: $20 $08

    cp   $04                                      ; $7A90: $FE $04
    jr   nz, jr_005_7A9A                          ; $7A92: $20 $06

    xor  a                                        ; $7A94: $AF
    ld   [$D775], a                               ; $7A95: $EA $75 $D7

jr_005_7A98:
    jr   jr_005_7A9F                              ; $7A98: $18 $05

jr_005_7A9A:
    inc  a                                        ; $7A9A: $3C
    ld   [$D775], a                               ; $7A9B: $EA $75 $D7
    ret                                           ; $7A9E: $C9


jr_005_7A9F:
    ld   a, [$D772]                               ; $7A9F: $FA $72 $D7
    ld   d, a                                     ; $7AA2: $57
    ld   a, [$D773]                               ; $7AA3: $FA $73 $D7
    ld   e, a                                     ; $7AA6: $5F
    ld   a, [$D770]                               ; $7AA7: $FA $70 $D7
    ld   h, a                                     ; $7AAA: $67
    ld   a, [$D771]                               ; $7AAB: $FA $71 $D7
    ld   l, a                                     ; $7AAE: $6F
    ld   a, [hl+]                                 ; $7AAF: $2A
    cp   $FF                                      ; $7AB0: $FE $FF
    jr   z, jr_005_7ADE                           ; $7AB2: $28 $2A

    ld   [de], a                                  ; $7AB4: $12
    inc  de                                       ; $7AB5: $13
    ld   [de], a                                  ; $7AB6: $12
    inc  de                                       ; $7AB7: $13
    ld   a, [hl+]                                 ; $7AB8: $2A
    ld   [de], a                                  ; $7AB9: $12
    inc  de                                       ; $7ABA: $13
    ld   [de], a                                  ; $7ABB: $12
    inc  de                                       ; $7ABC: $13
    ld   a, [hl+]                                 ; $7ABD: $2A
    ld   [de], a                                  ; $7ABE: $12
    inc  de                                       ; $7ABF: $13
    ld   [de], a                                  ; $7AC0: $12
    inc  de                                       ; $7AC1: $13
    ld   a, [hl+]                                 ; $7AC2: $2A
    ld   [de], a                                  ; $7AC3: $12
    inc  de                                       ; $7AC4: $13
    ld   [de], a                                  ; $7AC5: $12
    inc  de                                       ; $7AC6: $13
    ld   a, [hl+]                                 ; $7AC7: $2A
    ld   [de], a                                  ; $7AC8: $12
    inc  de                                       ; $7AC9: $13
    ld   [de], a                                  ; $7ACA: $12
    inc  de                                       ; $7ACB: $13
    ld   a, [hl+]                                 ; $7ACC: $2A
    ld   [de], a                                  ; $7ACD: $12
    inc  de                                       ; $7ACE: $13
    ld   [de], a                                  ; $7ACF: $12
    inc  de                                       ; $7AD0: $13
    ld   a, [hl+]                                 ; $7AD1: $2A
    ld   [de], a                                  ; $7AD2: $12
    inc  de                                       ; $7AD3: $13
    ld   [de], a                                  ; $7AD4: $12
    inc  de                                       ; $7AD5: $13
    ld   a, [hl+]                                 ; $7AD6: $2A
    ld   [de], a                                  ; $7AD7: $12
    inc  de                                       ; $7AD8: $13
    ld   [de], a                                  ; $7AD9: $12
    inc  de                                       ; $7ADA: $13
    jp   Jump_005_7B7A                            ; $7ADB: $C3 $7A $7B


jr_005_7ADE:
    ld   a, [hl+]                                 ; $7ADE: $2A
    cp   $FF                                      ; $7ADF: $FE $FF
    jr   z, jr_005_7B13                           ; $7AE1: $28 $30

    ld   bc, $0006                                ; $7AE3: $01 $06 $00
    add  hl, bc                                   ; $7AE6: $09
    ld   a, h                                     ; $7AE7: $7C
    ld   [$D770], a                               ; $7AE8: $EA $70 $D7
    ld   a, l                                     ; $7AEB: $7D
    ld   [$D771], a                               ; $7AEC: $EA $71 $D7
    ld   a, [$D76C]                               ; $7AEF: $FA $6C $D7
    and  a                                        ; $7AF2: $A7
    jr   nz, jr_005_7B04                          ; $7AF3: $20 $0F

    inc  a                                        ; $7AF5: $3C
    ld   [$D76C], a                               ; $7AF6: $EA $6C $D7
    ld   a, $95                                   ; $7AF9: $3E $95
    ld   [$D772], a                               ; $7AFB: $EA $72 $D7
    ld   a, $B0                                   ; $7AFE: $3E $B0
    ld   [$D773], a                               ; $7B00: $EA $73 $D7
    ret                                           ; $7B03: $C9


jr_005_7B04:
    xor  a                                        ; $7B04: $AF
    ld   [$D76C], a                               ; $7B05: $EA $6C $D7
    ld   a, $96                                   ; $7B08: $3E $96
    ld   [$D772], a                               ; $7B0A: $EA $72 $D7
    ld   a, $50                                   ; $7B0D: $3E $50
    ld   [$D773], a                               ; $7B0F: $EA $73 $D7
    ret                                           ; $7B12: $C9


jr_005_7B13:
    ld   a, [hl+]                                 ; $7B13: $2A
    cp   $FF                                      ; $7B14: $FE $FF
    jr   z, jr_005_7B39                           ; $7B16: $28 $21

    ld   bc, $0005                                ; $7B18: $01 $05 $00
    add  hl, bc                                   ; $7B1B: $09
    ld   a, h                                     ; $7B1C: $7C
    ld   [$D770], a                               ; $7B1D: $EA $70 $D7
    ld   a, l                                     ; $7B20: $7D
    ld   [$D771], a                               ; $7B21: $EA $71 $D7
    ld   a, $95                                   ; $7B24: $3E $95
    ld   [$D772], a                               ; $7B26: $EA $72 $D7
    xor  a                                        ; $7B29: $AF
    ld   [$D773], a                               ; $7B2A: $EA $73 $D7
    ld   [$D775], a                               ; $7B2D: $EA $75 $D7
    ld   [$D76C], a                               ; $7B30: $EA $6C $D7
    ld   a, $01                                   ; $7B33: $3E $01
    ld   [$D776], a                               ; $7B35: $EA $76 $D7
    ret                                           ; $7B38: $C9


jr_005_7B39:
    ld   a, $01                                   ; $7B39: $3E $01
    ld   [$D76D], a                               ; $7B3B: $EA $6D $D7
    ld   a, $95                                   ; $7B3E: $3E $95
    ld   [$D772], a                               ; $7B40: $EA $72 $D7
    xor  a                                        ; $7B43: $AF
    ld   [$D773], a                               ; $7B44: $EA $73 $D7
    ret                                           ; $7B47: $C9


    ld   a, [$D767]                               ; $7B48: $FA $67 $D7
    inc  a                                        ; $7B4B: $3C
    ld   [$D767], a                               ; $7B4C: $EA $67 $D7
    xor  a                                        ; $7B4F: $AF
    ld   [$D774], a                               ; $7B50: $EA $74 $D7
    ld   [$D770], a                               ; $7B53: $EA $70 $D7
    ld   [$D771], a                               ; $7B56: $EA $71 $D7
    ld   [$D772], a                               ; $7B59: $EA $72 $D7
    ld   [$D773], a                               ; $7B5C: $EA $73 $D7
    ld   a, [$D540]                               ; $7B5F: $FA $40 $D5
    dec  a                                        ; $7B62: $3D
    jr   nz, jr_005_7B69                          ; $7B63: $20 $04

    ld   [$D540], a                               ; $7B65: $EA $40 $D5
    ret                                           ; $7B68: $C9


jr_005_7B69:
    ld   [$D540], a                               ; $7B69: $EA $40 $D5
    ld   b, a                                     ; $7B6C: $47
    ld   hl, $D541                                ; $7B6D: $21 $41 $D5
    ld   de, $D542                                ; $7B70: $11 $42 $D5

jr_005_7B73:
    ld   a, [de]                                  ; $7B73: $1A
    ld   [hl+], a                                 ; $7B74: $22
    dec  b                                        ; $7B75: $05
    ret  z                                        ; $7B76: $C8

    inc  de                                       ; $7B77: $13
    jr   jr_005_7B73                              ; $7B78: $18 $F9

Jump_005_7B7A:
    ld   a, h                                     ; $7B7A: $7C
    ld   [$D770], a                               ; $7B7B: $EA $70 $D7
    ld   a, l                                     ; $7B7E: $7D
    ld   [$D771], a                               ; $7B7F: $EA $71 $D7
    ld   a, d                                     ; $7B82: $7A
    ld   [$D772], a                               ; $7B83: $EA $72 $D7
    ld   a, e                                     ; $7B86: $7B
    ld   [$D773], a                               ; $7B87: $EA $73 $D7
    ld   a, $3D                                   ; $7B8A: $3E $3D
    ld   [$D360], a                               ; $7B8C: $EA $60 $D3
    ret                                           ; $7B8F: $C9


Call_005_7B90:
    ld   a, [$D70E]                               ; $7B90: $FA $0E $D7
    bit  4, a                                     ; $7B93: $CB $67
    jr   z, jr_005_7B9E                           ; $7B95: $28 $07

    ld   de, $9CD1                                ; $7B97: $11 $D1 $9C
    ld   a, $79                                   ; $7B9A: $3E $79
    ld   [de], a                                  ; $7B9C: $12
    ret                                           ; $7B9D: $C9


jr_005_7B9E:
    ld   de, $9CD1                                ; $7B9E: $11 $D1 $9C
    ld   a, $05                                   ; $7BA1: $3E $05
    ld   [de], a                                  ; $7BA3: $12
    ret                                           ; $7BA4: $C9


Call_005_7BA5:
    ld   de, $9CD1                                ; $7BA5: $11 $D1 $9C
    ld   a, $79                                   ; $7BA8: $3E $79
    ld   [de], a                                  ; $7BAA: $12
    ret                                           ; $7BAB: $C9


Call_005_7BAC:
    ld   a, [$D772]                               ; $7BAC: $FA $72 $D7
    ld   h, a                                     ; $7BAF: $67
    ld   a, [$D773]                               ; $7BB0: $FA $73 $D7
    ld   l, a                                     ; $7BB3: $6F
    xor  a                                        ; $7BB4: $AF
    ld   [hl+], a                                 ; $7BB5: $22
    ld   [hl+], a                                 ; $7BB6: $22
    ld   [hl+], a                                 ; $7BB7: $22
    ld   [hl+], a                                 ; $7BB8: $22
    ld   [hl+], a                                 ; $7BB9: $22
    ld   [hl+], a                                 ; $7BBA: $22
    ld   [hl+], a                                 ; $7BBB: $22
    ld   [hl+], a                                 ; $7BBC: $22
    ld   [hl+], a                                 ; $7BBD: $22
    ld   [hl+], a                                 ; $7BBE: $22
    ld   [hl+], a                                 ; $7BBF: $22
    ld   [hl+], a                                 ; $7BC0: $22
    ld   [hl+], a                                 ; $7BC1: $22
    ld   [hl+], a                                 ; $7BC2: $22
    ld   [hl+], a                                 ; $7BC3: $22
    ld   [hl+], a                                 ; $7BC4: $22
    ld   a, h                                     ; $7BC5: $7C
    cp   $97                                      ; $7BC6: $FE $97
    jr   nz, jr_005_7C0B                          ; $7BC8: $20 $41

    ld   a, $95                                   ; $7BCA: $3E $95
    ld   [$D772], a                               ; $7BCC: $EA $72 $D7
    xor  a                                        ; $7BCF: $AF
    ld   [$D773], a                               ; $7BD0: $EA $73 $D7
    ld   [$D777], a                               ; $7BD3: $EA $77 $D7
    ld   a, [$D767]                               ; $7BD6: $FA $67 $D7
    inc  a                                        ; $7BD9: $3C
    ld   [$D767], a                               ; $7BDA: $EA $67 $D7
    xor  a                                        ; $7BDD: $AF
    ld   [$D774], a                               ; $7BDE: $EA $74 $D7
    ld   [$D770], a                               ; $7BE1: $EA $70 $D7
    ld   [$D771], a                               ; $7BE4: $EA $71 $D7
    ld   [$D772], a                               ; $7BE7: $EA $72 $D7
    ld   [$D773], a                               ; $7BEA: $EA $73 $D7
    ld   [$D76D], a                               ; $7BED: $EA $6D $D7
    ld   a, [$D540]                               ; $7BF0: $FA $40 $D5
    dec  a                                        ; $7BF3: $3D
    jr   nz, jr_005_7BFA                          ; $7BF4: $20 $04

    ld   [$D540], a                               ; $7BF6: $EA $40 $D5
    ret                                           ; $7BF9: $C9


jr_005_7BFA:
    ld   [$D540], a                               ; $7BFA: $EA $40 $D5
    ld   b, a                                     ; $7BFD: $47
    ld   hl, $D541                                ; $7BFE: $21 $41 $D5
    ld   de, $D542                                ; $7C01: $11 $42 $D5

jr_005_7C04:
    ld   a, [de]                                  ; $7C04: $1A
    ld   [hl+], a                                 ; $7C05: $22
    dec  b                                        ; $7C06: $05
    ret  z                                        ; $7C07: $C8

    inc  de                                       ; $7C08: $13
    jr   jr_005_7C04                              ; $7C09: $18 $F9

jr_005_7C0B:
    ld   a, h                                     ; $7C0B: $7C
    ld   [$D772], a                               ; $7C0C: $EA $72 $D7
    ld   a, l                                     ; $7C0F: $7D
    ld   [$D773], a                               ; $7C10: $EA $73 $D7
    ret                                           ; $7C13: $C9

; $3EC bytes of free space start at $7C14.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

