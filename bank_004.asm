; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $004", ROMX[$4000], BANK[$4]

Call_004_4000:
    ld   a, $40                                   ; $4000: $3E $40
    ld   [$D2AD], a                               ; $4002: $EA $AD $D2
    ld   a, [$CF66]                               ; $4005: $FA $66 $CF
    ld   [$C0E4], a                               ; $4008: $EA $E4 $C0
    ld   a, [$CF65]                               ; $400B: $FA $65 $CF
    ld   [$C0E3], a                               ; $400E: $EA $E3 $C0
    ld   a, [$CF64]                               ; $4011: $FA $64 $CF
    ld   [$C0E2], a                               ; $4014: $EA $E2 $C0
    ld   a, [$CF63]                               ; $4017: $FA $63 $CF
    ld   [$C0E1], a                               ; $401A: $EA $E1 $C0
    ld   a, [$CF62]                               ; $401D: $FA $62 $CF
    ld   [$C0E0], a                               ; $4020: $EA $E0 $C0
    ld   a, [$CF6C]                               ; $4023: $FA $6C $CF
    ld   [$D2AE], a                               ; $4026: $EA $AE $D2
    ld   a, [$CF6D]                               ; $4029: $FA $6D $CF
    ld   [$D2AF], a                               ; $402C: $EA $AF $D2
    call Call_000_0C41                            ; $402F: $CD $41 $0C
    ld   de, $D2A0                                ; $4032: $11 $A0 $D2
    ld   a, $80                                   ; $4035: $3E $80
    ld   [$D764], a                               ; $4037: $EA $64 $D7

jr_004_403A:
    ld   a, [de]                                  ; $403A: $1A
    sub  $60                                      ; $403B: $D6 $60
    add  a                                        ; $403D: $87
    add  a                                        ; $403E: $87
    add  a                                        ; $403F: $87
    ld   c, a                                     ; $4040: $4F
    ld   b, $00                                   ; $4041: $06 $00
    ld   hl, FontDigits_04 - 3                    ; $4043: $21 $19 $60
    add  hl, bc                                   ; $4046: $09
    ld   b, $89                                   ; $4047: $06 $89
    ld   a, [$D764]                               ; $4049: $FA $64 $D7
    ld   c, a                                     ; $404C: $4F
    ld   a, [hl]                                  ; $404D: $7E
    ld   [bc], a                                  ; $404E: $02
    inc  bc                                       ; $404F: $03
    ld   a, [hl+]                                 ; $4050: $2A
    ld   [bc], a                                  ; $4051: $02
    inc  bc                                       ; $4052: $03
    ld   a, [hl]                                  ; $4053: $7E
    ld   [bc], a                                  ; $4054: $02
    inc  bc                                       ; $4055: $03
    ld   a, [hl+]                                 ; $4056: $2A
    ld   [bc], a                                  ; $4057: $02
    inc  bc                                       ; $4058: $03
    ld   a, [hl]                                  ; $4059: $7E
    ld   [bc], a                                  ; $405A: $02
    inc  bc                                       ; $405B: $03
    ld   a, [hl+]                                 ; $405C: $2A
    ld   [bc], a                                  ; $405D: $02
    inc  bc                                       ; $405E: $03
    ld   a, [hl]                                  ; $405F: $7E
    ld   [bc], a                                  ; $4060: $02
    inc  bc                                       ; $4061: $03
    ld   a, [hl+]                                 ; $4062: $2A
    ld   [bc], a                                  ; $4063: $02
    inc  bc                                       ; $4064: $03
    ld   a, [hl]                                  ; $4065: $7E
    ld   [bc], a                                  ; $4066: $02
    inc  bc                                       ; $4067: $03
    ld   a, [hl+]                                 ; $4068: $2A
    ld   [bc], a                                  ; $4069: $02
    inc  bc                                       ; $406A: $03
    ld   a, [hl]                                  ; $406B: $7E
    ld   [bc], a                                  ; $406C: $02
    inc  bc                                       ; $406D: $03
    ld   a, [hl+]                                 ; $406E: $2A
    ld   [bc], a                                  ; $406F: $02
    inc  bc                                       ; $4070: $03
    ld   a, [hl]                                  ; $4071: $7E
    ld   [bc], a                                  ; $4072: $02
    inc  bc                                       ; $4073: $03
    ld   a, [hl+]                                 ; $4074: $2A
    ld   [bc], a                                  ; $4075: $02
    inc  bc                                       ; $4076: $03
    ld   a, [hl]                                  ; $4077: $7E
    ld   [bc], a                                  ; $4078: $02
    inc  bc                                       ; $4079: $03
    ld   a, [hl]                                  ; $407A: $7E
    ld   [bc], a                                  ; $407B: $02
    ld   a, c                                     ; $407C: $79
    cp   $FF                                      ; $407D: $FE $FF
    jr   z, jr_004_4089                           ; $407F: $28 $08

    inc  c                                        ; $4081: $0C
    ld   a, c                                     ; $4082: $79
    ld   [$D764], a                               ; $4083: $EA $64 $D7
    inc  de                                       ; $4086: $13
    jr   jr_004_403A                              ; $4087: $18 $B1

jr_004_4089:
    xor  a                                        ; $4089: $AF
    ld   [$D764], a                               ; $408A: $EA $64 $D7
    ret                                           ; $408D: $C9

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_04_408E, "gfx/rle/gfx_04_408E.rle", $0C79, $04, $1B


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_04_4D07, "gfx/rle/gfx_04_4D07.rle", $1061, $04, $1B


; RLE, bitplanes separated, unpacks to $0300 bytes -> $9400-9700
    asset Gfx_04_5D68, "gfx/rle/gfx_04_5D68.rle", $02B4, $04, $1B

; 1bpp 8x8 digits (and more) for the password/number display, 8 bytes each,
; read as FontDigits_04 - 3 + 8 * (char - $60) by 04:4043. The first glyph's
; three blank top rows are the last three bytes of Gfx_04_5D68's slot: the
; graphics must leave them $00 (or grow past the slot).
    IF ASSET_SIZE_Gfx_04_5D68 > $02B4 && ASSET_INPLACE_Gfx_04_5D68
        ds 3, 0
    ENDC
    ASSERT ASSET_SIZE_Gfx_04_5D68 <= $02B4 - 3 || ASSET_SIZE_Gfx_04_5D68 > $02B4, \
        "gfx_04_5D68 must be 3 bytes smaller than its slot: the digit font's first glyph starts there"
FontDigits_04:
    DB   $7C, $CE, $D6, $E6, $7C, $00, $00, $00
    DB   $30, $70, $30, $30, $30, $00, $00, $00
    DB   $FC, $06, $7C, $C0, $FE, $00, $00, $00
    DB   $FC, $06, $3C, $06, $FC

    nop                                           ; $6039: $00
    nop                                           ; $603A: $00
    nop                                           ; $603B: $00
    inc  a                                        ; $603C: $3C
    ld   l, h                                     ; $603D: $6C
    DB   $CC, $FE, $0C                            ; $603E: data, not code

    INCBIN "gfx/image_004_6041.2bpp"

    nop                                           ; $6051: $00
    nop                                           ; $6052: $00
    nop                                           ; $6053: $00
    cp   $C6                                      ; $6054: $FE $C6
    inc  c                                        ; $6056: $0C
    jr   jr_004_6089                              ; $6057: $18 $30

    nop                                           ; $6059: $00
    nop                                           ; $605A: $00
    nop                                           ; $605B: $00
    ld   a, h                                     ; $605C: $7C
    add  $7C                                      ; $605D: $C6 $7C
    add  $7C                                      ; $605F: $C6 $7C
    nop                                           ; $6061: $00
    nop                                           ; $6062: $00
    nop                                           ; $6063: $00
    ld   a, h                                     ; $6064: $7C
    add  $7E                                      ; $6065: $C6 $7E

jr_004_6067:
    ld   b, $3C                                   ; $6067: $06 $3C

    INCBIN "gfx/image_004_6069.2bpp"

    nop                                           ; $6079: $00
    nop                                           ; $607A: $00
    nop                                           ; $607B: $00
    ld   hl, sp-$34                               ; $607C: $F8 $CC
    add  $CC                                      ; $607E: $C6 $CC
    ld   hl, sp+$00                               ; $6080: $F8 $00
    nop                                           ; $6082: $00
    nop                                           ; $6083: $00
    ld   a, [hl]                                  ; $6084: $7E
    ret  nz                                       ; $6085: $C0

    DB   $FC                                      ; $6086: $FC
    ret  nz                                       ; $6087: $C0

    ret  nz                                       ; $6088: $C0

jr_004_6089:
    nop                                           ; $6089: $00
    nop                                           ; $608A: $00
    nop                                           ; $608B: $00
    ld   a, [hl]                                  ; $608C: $7E
    ret  nz                                       ; $608D: $C0

    sbc  $C2                                      ; $608E: $DE $C2
    ld   a, [hl]                                  ; $6090: $7E
    nop                                           ; $6091: $00
    nop                                           ; $6092: $00
    nop                                           ; $6093: $00
    add  $C6                                      ; $6094: $C6 $C6
    cp   $C6                                      ; $6096: $FE $C6
    DB   $C6                                      ; $6098: $C6

    INCBIN "gfx/image_004_6099.2bpp"

    nop                                           ; $60E9: $00
    nop                                           ; $60EA: $00
    nop                                           ; $60EB: $00
    add  $D6                                      ; $60EC: $C6 $D6
    ld   a, h                                     ; $60EE: $7C
    ld   l, h                                     ; $60EF: $6C
    ld   b, h                                     ; $60F0: $44
    nop                                           ; $60F1: $00
    nop                                           ; $60F2: $00
    nop                                           ; $60F3: $00
    add  $6C                                      ; $60F4: $C6 $6C
    jr   c, jr_004_6164                           ; $60F6: $38 $6C

    add  $00                                      ; $60F8: $C6 $00
    nop                                           ; $60FA: $00
    nop                                           ; $60FB: $00
    call z, $78CC                                 ; $60FC: $CC $CC $78
    jr   nc, jr_004_6131                          ; $60FF: $30 $30

    nop                                           ; $6101: $00
    nop                                           ; $6102: $00
    nop                                           ; $6103: $00
    cp   $0C                                      ; $6104: $FE $0C
    jr   c, jr_004_6168                           ; $6106: $38 $60

    cp   $00                                      ; $6108: $FE $00
    nop                                           ; $610A: $00
    nop                                           ; $610B: $00
    ld   a, h                                     ; $610C: $7C
    add  $1C                                      ; $610D: $C6 $1C
    nop                                           ; $610F: $00
    jr   jr_004_6112                              ; $6110: $18 $00

jr_004_6112:
    nop                                           ; $6112: $00
    nop                                           ; $6113: $00
    jr   @+$1A                                    ; $6114: $18 $18

    stop                                          ; $6116: $10 $00
    jr   nc, jr_004_611A                          ; $6118: $30 $00

jr_004_611A:
    nop                                           ; $611A: $00
    nop                                           ; $611B: $00
    jr   c, jr_004_618A                           ; $611C: $38 $6C

    add  $FE                                      ; $611E: $C6 $FE
    add  $00                                      ; $6120: $C6 $00
    nop                                           ; $6122: $00
    nop                                           ; $6123: $00
    ld   a, [hl]                                  ; $6124: $7E
    ret  nz                                       ; $6125: $C0

    DB   $FC                                      ; $6126: $FC
    ret  nz                                       ; $6127: $C0

    ld   a, [hl]                                  ; $6128: $7E
    nop                                           ; $6129: $00
    nop                                           ; $612A: $00
    nop                                           ; $612B: $00
    DB   $FC                                      ; $612C: $FC

jr_004_612D:
    jr   nc, jr_004_615F                          ; $612D: $30 $30

    jr   nc, jr_004_612D                          ; $612F: $30 $FC

jr_004_6131:
    nop                                           ; $6131: $00
    nop                                           ; $6132: $00
    nop                                           ; $6133: $00
    ld   a, h                                     ; $6134: $7C
    add  $C6                                      ; $6135: $C6 $C6
    add  $7C                                      ; $6137: $C6 $7C
    nop                                           ; $6139: $00
    nop                                           ; $613A: $00
    nop                                           ; $613B: $00
    ld   a, [hl]                                  ; $613C: $7E
    ldh  [$FF7C], a                               ; $613D: $E0 $7C
    ld   c, $FC                                   ; $613F: $0E $FC
    nop                                           ; $6141: $00
    nop                                           ; $6142: $00
    nop                                           ; $6143: $00
    add  $C6                                      ; $6144: $C6 $C6
    add  $C6                                      ; $6146: $C6 $C6
    ld   a, h                                     ; $6148: $7C
    nop                                           ; $6149: $00
    nop                                           ; $614A: $00
    nop                                           ; $614B: $00
    jr   nz, jr_004_61CA                          ; $614C: $20 $7C

    DB   $FC                                      ; $614E: $FC
    ld   a, h                                     ; $614F: $7C
    jr   nz, jr_004_6152                          ; $6150: $20 $00

jr_004_6152:
    nop                                           ; $6152: $00
    nop                                           ; $6153: $00
    inc  b                                        ; $6154: $04
    ld   a, $3F                                   ; $6155: $3E $3F
    ld   a, $04                                   ; $6157: $3E $04
    nop                                           ; $6159: $00
    nop                                           ; $615A: $00
    nop                                           ; $615B: $00
    ld   h, l                                     ; $615C: $65
    ld   [hl], l                                  ; $615D: $75
    ld   a, l                                     ; $615E: $7D

jr_004_615F:
    ld   l, l                                     ; $615F: $6D
    ld   h, l                                     ; $6160: $65
    nop                                           ; $6161: $00
    nop                                           ; $6162: $00
    nop                                           ; $6163: $00

jr_004_6164:
    rlca                                          ; $6164: $07
    inc  c                                        ; $6165: $0C
    rrca                                          ; $6166: $0F
    inc  c                                        ; $6167: $0C

jr_004_6168:
    rlca                                          ; $6168: $07
    nop                                           ; $6169: $00
    nop                                           ; $616A: $00
    nop                                           ; $616B: $00
    ret  nz                                       ; $616C: $C0

    and  b                                        ; $616D: $A0
    and  b                                        ; $616E: $A0
    and  b                                        ; $616F: $A0
    ret  nz                                       ; $6170: $C0

    nop                                           ; $6171: $00
    nop                                           ; $6172: $00
    nop                                           ; $6173: $00
    nop                                           ; $6174: $00
    nop                                           ; $6175: $00
    ld   a, [hl]                                  ; $6176: $7E
    nop                                           ; $6177: $00
    nop                                           ; $6178: $00
    nop                                           ; $6179: $00
    nop                                           ; $617A: $00
    nop                                           ; $617B: $00
    nop                                           ; $617C: $00
    nop                                           ; $617D: $00
    nop                                           ; $617E: $00
    nop                                           ; $617F: $00
    nop                                           ; $6180: $00
    nop                                           ; $6181: $00
    nop                                           ; $6182: $00
    nop                                           ; $6183: $00
    nop                                           ; $6184: $00
    nop                                           ; $6185: $00
    nop                                           ; $6186: $00
    nop                                           ; $6187: $00
    nop                                           ; $6188: $00
    nop                                           ; $6189: $00

jr_004_618A:
    nop                                           ; $618A: $00
    nop                                           ; $618B: $00
    nop                                           ; $618C: $00
    nop                                           ; $618D: $00
    nop                                           ; $618E: $00
    nop                                           ; $618F: $00
    nop                                           ; $6190: $00
    nop                                           ; $6191: $00
    nop                                           ; $6192: $00
    nop                                           ; $6193: $00
    nop                                           ; $6194: $00
    nop                                           ; $6195: $00
    nop                                           ; $6196: $00
    nop                                           ; $6197: $00
    nop                                           ; $6198: $00
    inc  c                                        ; $6199: $0C
    nop                                           ; $619A: $00
    add  h                                        ; $619B: $84
    ld   bc, $0502                                ; $619C: $01 $02 $05
    ld   b, $04                                   ; $619F: $06 $04
    nop                                           ; $61A1: $00
    adc  [hl]                                     ; $61A2: $8E
    ret  nz                                       ; $61A3: $C0

    ldh  a, [c]                                   ; $61A4: $F2
    ei                                            ; $61A5: $FB
    scf                                           ; $61A6: $37
    nop                                           ; $61A7: $00
    inc  bc                                       ; $61A8: $03
    add  hl, de                                   ; $61A9: $19
    daa                                           ; $61AA: $27
    ld   d, a                                     ; $61AB: $57
    ld   a, a                                     ; $61AC: $7F
    ld   a, a                                     ; $61AD: $7F
    rst  $38                                      ; $61AE: $FF
    inc  c                                        ; $61AF: $0C
    ld   sp, hl                                   ; $61B0: $F9
    ld   b, $FF                                   ; $61B1: $06 $FF
    add  a                                        ; $61B3: $87
    ld   l, a                                     ; $61B4: $6F
    inc  hl                                       ; $61B5: $23
    ld   b, b                                     ; $61B6: $40
    jp   nz, $CCC2                                ; $61B7: $C2 $C2 $CC

    DB   $FC                                      ; $61BA: $FC
    dec  b                                        ; $61BB: $05
    rst  $38                                      ; $61BC: $FF
    add  h                                        ; $61BD: $84
    cp   a                                        ; $61BE: $BF
    ld   e, a                                     ; $61BF: $5F
    ld   c, a                                     ; $61C0: $4F
    inc  hl                                       ; $61C1: $23
    rlca                                          ; $61C2: $07
    rst  $38                                      ; $61C3: $FF
    add  c                                        ; $61C4: $81
    DB   $FC                                      ; $61C5: $FC
    inc  b                                        ; $61C6: $04
    rst  $38                                      ; $61C7: $FF
    add  h                                        ; $61C8: $84
    rst  $18                                      ; $61C9: $DF

jr_004_61CA:
    cp   a                                        ; $61CA: $BF
    inc  hl                                       ; $61CB: $23
    ld   b, c                                     ; $61CC: $41
    inc  b                                        ; $61CD: $04
    nop                                           ; $61CE: $00
    add  h                                        ; $61CF: $84
    ld   bc, $0502                                ; $61D0: $01 $02 $05
    rlca                                          ; $61D3: $07
    inc  b                                        ; $61D4: $04
    nop                                           ; $61D5: $00
    add  [hl]                                     ; $61D6: $86
    ret  nz                                       ; $61D7: $C0

    ldh  a, [c]                                   ; $61D8: $F2
    ei                                            ; $61D9: $FB
    rst  $30                                      ; $61DA: $F7
    add  hl, bc                                   ; $61DB: $09
    ld   sp, hl                                   ; $61DC: $F9
    ld   b, $FF                                   ; $61DD: $06 $FF
    adc  c                                        ; $61DF: $89
    rst  $28                                      ; $61E0: $EF
    ccf                                           ; $61E1: $3F
    ld   e, e                                     ; $61E2: $5B
    pop  bc                                       ; $61E3: $C1
    jp   $FCCC                                    ; $61E4: $C3 $CC $FC


    rst  $38                                      ; $61E7: $FF
    rrca                                          ; $61E8: $0F
    rlca                                          ; $61E9: $07
    rst  $38                                      ; $61EA: $FF
    add  e                                        ; $61EB: $83
    rst  $28                                      ; $61EC: $EF
    cp   a                                        ; $61ED: $BF
    ld   a, a                                     ; $61EE: $7F
    inc  bc                                       ; $61EF: $03
    rst  $38                                      ; $61F0: $FF
    add  d                                        ; $61F1: $82
    ei                                            ; $61F2: $FB
    rst  $38                                      ; $61F3: $FF
    dec  d                                        ; $61F4: $15
    nop                                           ; $61F5: $00
    add  e                                        ; $61F6: $83
    inc  bc                                       ; $61F7: $03
    rlca                                          ; $61F8: $07
    inc  c                                        ; $61F9: $0C
    inc  b                                        ; $61FA: $04
    nop                                           ; $61FB: $00
    sbc  h                                        ; $61FC: $9C
    ldh  [rNR22], a                               ; $61FD: $E0 $17
    call c, $0038                                 ; $61FF: $DC $38 $00
    rlca                                          ; $6202: $07
    jr   jr_004_6225                              ; $6203: $18 $20

    ld   c, b                                     ; $6205: $48
    ld   c, c                                     ; $6206: $49
    add  d                                        ; $6207: $82
    add  b                                        ; $6208: $80
    ld   [$07F9], sp                              ; $6209: $08 $F9 $07
    ld   bc, $8000                                ; $620C: $01 $00 $80
    nop                                           ; $620F: $00
    nop                                           ; $6210: $00
    cp   [hl]                                     ; $6211: $BE
    ld   h, c                                     ; $6212: $61
    ret  nz                                       ; $6213: $C0

    call nz, $4ECA                                ; $6214: $C4 $CA $4E
    dec  a                                        ; $6217: $3D
    daa                                           ; $6218: $27
    inc  b                                        ; $6219: $04
    add  b                                        ; $621A: $80
    add  h                                        ; $621B: $84
    ret  nz                                       ; $621C: $C0

    ld   h, b                                     ; $621D: $60
    ld   [hl], b                                  ; $621E: $70
    inc  a                                        ; $621F: $3C
    rlca                                          ; $6220: $07
    nop                                           ; $6221: $00
    add  c                                        ; $6222: $81
    inc  bc                                       ; $6223: $03
    inc  b                                        ; $6224: $04

jr_004_6225:
    nop                                           ; $6225: $00
    add  h                                        ; $6226: $84
    jr   nz, jr_004_6289                          ; $6227: $20 $60

    ldh  [$FFC0], a                               ; $6229: $E0 $C0
    dec  b                                        ; $622B: $05
    nop                                           ; $622C: $00
    add  e                                        ; $622D: $83
    inc  bc                                       ; $622E: $03
    ld   b, $0C                                   ; $622F: $06 $0C
    inc  b                                        ; $6231: $04
    nop                                           ; $6232: $00
    sbc  [hl]                                     ; $6233: $9E
    ldh  [rNR22], a                               ; $6234: $E0 $17
    inc  e                                        ; $6236: $1C
    jr   jr_004_6248                              ; $6237: $18 $0F

    ld   sp, hl                                   ; $6239: $F9

jr_004_623A:
    rlca                                          ; $623A: $07
    ld   bc, $8000                                ; $623B: $01 $00 $80
    nop                                           ; $623E: $00
    nop                                           ; $623F: $00
    or   b                                        ; $6240: $B0
    ld   h, b                                     ; $6241: $60
    call c, $CBC6                                 ; $6242: $DC $C6 $CB
    ld   c, [hl]                                  ; $6245: $4E
    dec  a                                        ; $6246: $3D
    daa                                           ; $6247: $27

jr_004_6248:
    ld   [$07F8], sp                              ; $6248: $08 $F8 $07
    ld   bc, $8000                                ; $624B: $01 $00 $80
    nop                                           ; $624E: $00
    nop                                           ; $624F: $00
    jr   nc, jr_004_62B2                          ; $6250: $30 $60

    inc  bc                                       ; $6252: $03
    ret  nz                                       ; $6253: $C0

    add  e                                        ; $6254: $83
    ld   b, b                                     ; $6255: $40
    inc  a                                        ; $6256: $3C
    daa                                           ; $6257: $27
    ld   a, [bc]                                  ; $6258: $0A
    nop                                           ; $6259: $00
    nop                                           ; $625A: $00
    nop                                           ; $625B: $00
    nop                                           ; $625C: $00
    nop                                           ; $625D: $00
    nop                                           ; $625E: $00
    nop                                           ; $625F: $00
    nop                                           ; $6260: $00
    nop                                           ; $6261: $00
    sbc  e                                        ; $6262: $9B
    nop                                           ; $6263: $00
    ld   b, $09                                   ; $6264: $06 $09
    nop                                           ; $6266: $00
    nop                                           ; $6267: $00
    jp   $003C                                    ; $6268: $C3 $3C $00


    inc  b                                        ; $626B: $04
    inc  b                                        ; $626C: $04
    ld   [$80F0], sp                              ; $626D: $08 $F0 $80
    rlca                                          ; $6270: $07
    ld   e, $28                                   ; $6271: $1E $28
    nop                                           ; $6273: $00
    DB   $10                                      ; $6274: $10
    ld   h, $48                                   ; $6275: $26 $48
    ld   d, a                                     ; $6277: $57
    ld   hl, sp+$0C                               ; $6278: $F8 $0C
    ld   b, $01                                   ; $627A: $06 $01
    inc  bc                                       ; $627C: $03
    ld   b, $03                                   ; $627D: $06 $03
    inc  c                                        ; $627F: $0C
    adc  a                                        ; $6280: $8F
    dec  c                                        ; $6281: $0D
    dec  b                                        ; $6282: $05
    ldh  a, [$FFF3]                               ; $6283: $F0 $F3
    ld   e, $0E                                   ; $6285: $1E $0E
    jr   jr_004_62A1                              ; $6287: $18 $18

jr_004_6289:
    add  hl, de                                   ; $6289: $19
    dec  e                                        ; $628A: $1D
    inc  bc                                       ; $628B: $03
    di                                            ; $628C: $F3
    add  hl, de                                   ; $628D: $19
    dec  c                                        ; $628E: $0D
    rlca                                          ; $628F: $07
    inc  bc                                       ; $6290: $03
    rrca                                          ; $6291: $0F
    sbc  e                                        ; $6292: $9B
    inc  bc                                       ; $6293: $03
    add  hl, bc                                   ; $6294: $09
    ld   [$1018], sp                              ; $6295: $08 $18 $10
    DB   $10                                      ; $6298: $10
    ld   [$FE0C], sp                              ; $6299: $08 $0C $FE
    rst  $00                                      ; $629C: $C7
    ld   b, c                                     ; $629D: $41
    ld   sp, $4000                                ; $629E: $31 $00 $40

jr_004_62A1:
    nop                                           ; $62A1: $00
    inc  b                                        ; $62A2: $04
    rla                                           ; $62A3: $17
    DB   $DB                                      ; $62A4: $DB
    rst  $28                                      ; $62A5: $EF
    daa                                           ; $62A6: $27
    inc  bc                                       ; $62A7: $03
    inc  bc                                       ; $62A8: $03
    rlca                                          ; $62A9: $07
    rra                                           ; $62AA: $1F
    ld   bc, $0603                                ; $62AB: $01 $03 $06
    inc  b                                        ; $62AE: $04
    inc  c                                        ; $62AF: $0C
    add  l                                        ; $62B0: $85
    dec  b                                        ; $62B1: $05

jr_004_62B2:
    ldh  a, [$FFF3]                               ; $62B2: $F0 $F3
    ld   e, $0E                                   ; $62B4: $1E $0E
    inc  bc                                       ; $62B6: $03
    jr   jr_004_623A                              ; $62B7: $18 $81

    inc  e                                        ; $62B9: $1C
    dec  [hl]                                     ; $62BA: $35
    nop                                           ; $62BB: $00
    and  c                                        ; $62BC: $A1
    rlca                                          ; $62BD: $07
    jr   jr_004_62F0                              ; $62BE: $18 $30

    nop                                           ; $62C0: $00
    DB   $10                                      ; $62C1: $10
    ld   h, $48                                   ; $62C2: $26 $48
    ld   d, a                                     ; $62C4: $57
    ld   hl, sp+$04                               ; $62C5: $F8 $04
    ld   [bc], a                                  ; $62C7: $02
    ld   bc, $0603                                ; $62C8: $01 $03 $06
    inc  c                                        ; $62CB: $0C
    inc  c                                        ; $62CC: $0C
    dec  c                                        ; $62CD: $0D
    dec  c                                        ; $62CE: $0D
    ld   b, $E0                                   ; $62CF: $06 $E0
    di                                            ; $62D1: $F3
    ccf                                           ; $62D2: $3F
    inc  e                                        ; $62D3: $1C
    inc  e                                        ; $62D4: $1C
    jr   jr_004_62F0                              ; $62D5: $18 $19

    add  hl, sp                                   ; $62D7: $39
    ld   bc, $F8F0                                ; $62D8: $01 $F0 $F8
    inc  e                                        ; $62DB: $1C
    inc  c                                        ; $62DC: $0C
    ld   b, $03                                   ; $62DD: $06 $03
    rlca                                          ; $62DF: $07
    add  d                                        ; $62E0: $82
    dec  c                                        ; $62E1: $0D
    jr   @+$05                                    ; $62E2: $18 $03

    DB   $10                                      ; $62E4: $10
    adc  [hl]                                     ; $62E5: $8E
    jr   jr_004_62F4                              ; $62E6: $18 $0C

    DB   $FC                                      ; $62E8: $FC
    adc  $47                                      ; $62E9: $CE $47
    jr   nc, jr_004_62ED                          ; $62EB: $30 $00

jr_004_62ED:
    ld   b, b                                     ; $62ED: $40
    jr   c, jr_004_62F4                           ; $62EE: $38 $04

jr_004_62F0:
    rrca                                          ; $62F0: $0F
    inc  a                                        ; $62F1: $3C
    ldh  a, [$FFC0]                               ; $62F2: $F0 $C0

jr_004_62F4:
    inc  b                                        ; $62F4: $04
    nop                                           ; $62F5: $00
    add  e                                        ; $62F6: $83
    ld   bc, $0603                                ; $62F7: $01 $03 $06
    inc  b                                        ; $62FA: $04
    inc  c                                        ; $62FB: $0C
    adc  c                                        ; $62FC: $89
    ld   b, $E0                                   ; $62FD: $06 $E0
    di                                            ; $62FF: $F3
    ccf                                           ; $6300: $3F
    inc  e                                        ; $6301: $1C
    inc  e                                        ; $6302: $1C
    jr   @+$1A                                    ; $6303: $18 $18

    jr   c, jr_004_6331                           ; $6305: $38 $2A

    nop                                           ; $6307: $00
    nop                                           ; $6308: $00
    nop                                           ; $6309: $00
    nop                                           ; $630A: $00
    inc  b                                        ; $630B: $04
    nop                                           ; $630C: $00
    sub  c                                        ; $630D: $91
    rlca                                          ; $630E: $07
    rrca                                          ; $630F: $0F
    dec  e                                        ; $6310: $1D
    rra                                           ; $6311: $1F
    nop                                           ; $6312: $00
    nop                                           ; $6313: $00
    ld   bc, $100E                                ; $6314: $01 $0E $10
    DB   $E4                                      ; $6317: $E4
    call nz, Call_000_00C0                        ; $6318: $C4 $C0 $00
    nop                                           ; $631B: $00
    ldh  a, [$FF3E]                               ; $631C: $F0 $3E
    ld   a, a                                     ; $631E: $7F
    inc  bc                                       ; $631F: $03
    rst  $38                                      ; $6320: $FF
    and  c                                        ; $6321: $A1
    rra                                           ; $6322: $1F
    rla                                           ; $6323: $17
    dec  bc                                       ; $6324: $0B
    dec  b                                        ; $6325: $05
    jp   $CCC0                                    ; $6326: $C3 $C0 $CC


    inc  c                                        ; $6329: $0C
    ldh  [$FFD8], a                               ; $632A: $E0 $D8
    or   $FD                                      ; $632C: $F6 $FD
    rst  $38                                      ; $632E: $FF
    ld   a, a                                     ; $632F: $7F
    rra                                           ; $6330: $1F

jr_004_6331:
    ld   h, a                                     ; $6331: $67
    rst  $38                                      ; $6332: $FF
    rst  $38                                      ; $6333: $FF
    ld   a, a                                     ; $6334: $7F
    rst  $28                                      ; $6335: $EF
    DB   $EB                                      ; $6336: $EB
    ld   sp, hl                                   ; $6337: $F9
    cp   $FE                                      ; $6338: $FE $FE
    nop                                           ; $633A: $00
    ld   de, $0202                                ; $633B: $11 $02 $02
    dec  b                                        ; $633E: $05
    ld   h, $05                                   ; $633F: $26 $05
    ld   [bc], a                                  ; $6341: $02
    add  c                                        ; $6342: $81
    inc  bc                                       ; $6343: $03
    nop                                           ; $6344: $00
    sbc  h                                        ; $6345: $9C
    ld   bc, $0582                                ; $6346: $01 $82 $05
    rrca                                          ; $6349: $0F
    xor  $7A                                      ; $634A: $EE $7A
    ld   e, a                                     ; $634C: $5F
    or   [hl]                                     ; $634D: $B6
    ld   a, d                                     ; $634E: $7A
    DB   $ED                                      ; $634F: $ED
    rst  $38                                      ; $6350: $FF
    DB   $F4                                      ; $6351: $F4
    nop                                           ; $6352: $00
    nop                                           ; $6353: $00
    ld   bc, $100E                                ; $6354: $01 $0E $10
    ldh  [$FFC0], a                               ; $6357: $E0 $C0
    ret  nz                                       ; $6359: $C0

    rst  $38                                      ; $635A: $FF
    rst  $38                                      ; $635B: $FF
    ld   a, a                                     ; $635C: $7F
    rst  $28                                      ; $635D: $EF
    DB   $EB                                      ; $635E: $EB
    ld   sp, hl                                   ; $635F: $F9
    cp   $FE                                      ; $6360: $FE $FE
    inc  l                                        ; $6362: $2C
    nop                                           ; $6363: $00
    sub  c                                        ; $6364: $91
    rlca                                          ; $6365: $07
    ld   [$1010], sp                              ; $6366: $08 $10 $10
    nop                                           ; $6369: $00
    nop                                           ; $636A: $00
    inc  bc                                       ; $636B: $03
    ld   e, $30                                   ; $636C: $1E $30
    and  h                                        ; $636E: $A4
    call nz, VBlankInterrupt                      ; $636F: $C4 $40 $00
    nop                                           ; $6372: $00
    ld   hl, sp+$0F                               ; $6373: $F8 $0F
    ld   bc, $0003                                ; $6375: $01 $03 $00
    add  l                                        ; $6378: $85
    DB   $10                                      ; $6379: $10
    jr   jr_004_6388                              ; $637A: $18 $0C

    ld   b, $03                                   ; $637C: $06 $03
    inc  bc                                       ; $637E: $03
    nop                                           ; $637F: $00
    sbc  b                                        ; $6380: $98
    jr   nz, jr_004_63BB                          ; $6381: $20 $38

    ld   c, $03                                   ; $6383: $0E $03
    add  b                                        ; $6385: $80
    ldh  [$FF3F], a                               ; $6386: $E0 $3F

jr_004_6388:
    ld   a, a                                     ; $6388: $7F
    ld   [$0008], sp                              ; $6389: $08 $08 $00
    ldh  a, [rNR32]                               ; $638C: $F0 $1C
    ld   b, $82                                   ; $638E: $06 $82
    ldh  a, [c]                                   ; $6390: $F2
    nop                                           ; $6391: $00
    ld   bc, $0303                                ; $6392: $01 $03 $03
    ld   b, $04                                   ; $6395: $06 $04
    ld   b, $03                                   ; $6397: $06 $03
    dec  b                                        ; $6399: $05
    rst  $38                                      ; $639A: $FF
    sub  e                                        ; $639B: $93
    ld   a, a                                     ; $639C: $7F
    cp   $F8                                      ; $639D: $FE $F8
    ldh  a, [c]                                   ; $639F: $F2
    and  $E7                                      ; $63A0: $E6 $E7
    adc  $8E                                      ; $63A2: $CE $8E
    dec  de                                       ; $63A4: $1B
    rra                                           ; $63A5: $1F
    inc  [hl]                                     ; $63A6: $34
    nop                                           ; $63A7: $00
    nop                                           ; $63A8: $00
    inc  bc                                       ; $63A9: $03
    ld   e, $30                                   ; $63AA: $1E $30
    and  b                                        ; $63AC: $A0
    ret  nz                                       ; $63AD: $C0

    ld   b, b                                     ; $63AE: $40
    inc  bc                                       ; $63AF: $03
    nop                                           ; $63B0: $00
    add  l                                        ; $63B1: $85
    ldh  a, [rNR32]                               ; $63B2: $F0 $1C
    ld   b, $82                                   ; $63B4: $06 $82
    ldh  a, [c]                                   ; $63B6: $F2
    ld   a, [hl+]                                 ; $63B7: $2A
    nop                                           ; $63B8: $00
    nop                                           ; $63B9: $00
    nop                                           ; $63BA: $00

jr_004_63BB:
    nop                                           ; $63BB: $00
    inc  b                                        ; $63BC: $04
    nop                                           ; $63BD: $00
    adc  h                                        ; $63BE: $8C
    ld   e, $2D                                   ; $63BF: $1E $2D
    ld   b, d                                     ; $63C1: $42
    call nz, $0C00                                ; $63C2: $C4 $00 $0C
    rra                                           ; $63C5: $1F
    ld   e, $1F                                   ; $63C6: $1E $1F
    rra                                           ; $63C8: $1F
    cp   a                                        ; $63C9: $BF
    ld   a, a                                     ; $63CA: $7F
    inc  bc                                       ; $63CB: $03
    nop                                           ; $63CC: $00
    or   b                                        ; $63CD: $B0
    add  b                                        ; $63CE: $80
    add  b                                        ; $63CF: $80
    ld   b, b                                     ; $63D0: $40
    ret  nz                                       ; $63D1: $C0

    ret  nz                                       ; $63D2: $C0

    DB   $F4                                      ; $63D3: $F4
    inc  c                                        ; $63D4: $0C
    call nz, $0F35                                ; $63D5: $C4 $35 $0F
    dec  bc                                       ; $63D8: $0B
    cpl                                           ; $63D9: $2F
    rra                                           ; $63DA: $1F
    ld   e, a                                     ; $63DB: $5F
    ld   a, a                                     ; $63DC: $7F
    rst  $38                                      ; $63DD: $FF
    cp   [hl]                                     ; $63DE: $BE
    ld   a, l                                     ; $63DF: $7D
    ld   a, [$F0F8]                               ; $63E0: $FA $F8 $F0
    ret  nz                                       ; $63E3: $C0

    ld   b, b                                     ; $63E4: $40
    add  b                                        ; $63E5: $80
    nop                                           ; $63E6: $00
    inc  a                                        ; $63E7: $3C
    ld   h, $3B                                   ; $63E8: $26 $3B
    ld   [hl], e                                  ; $63EA: $73
    rst  $38                                      ; $63EB: $FF
    rra                                           ; $63EC: $1F
    dec  e                                        ; $63ED: $1D
    ld   a, [hl-]                                 ; $63EE: $3A
    inc  [hl]                                     ; $63EF: $34
    dec  d                                        ; $63F0: $15
    ld   c, $07                                   ; $63F1: $0E $07
    di                                            ; $63F3: $F3
    and  [hl]                                     ; $63F4: $A6
    add  h                                        ; $63F5: $84
    ret                                           ; $63F6: $C9


    ld   a, [hl-]                                 ; $63F7: $3A
    ld   h, d                                     ; $63F8: $62
    sbc  h                                        ; $63F9: $9C
    nop                                           ; $63FA: $00
    jp   nz, $C01C                                ; $63FB: $C2 $1C $C0

    add  hl, bc                                   ; $63FE: $09
    nop                                           ; $63FF: $00
    adc  h                                        ; $6400: $8C
    ld   e, $2D                                   ; $6401: $1E $2D
    ld   b, b                                     ; $6403: $40
    pop  bc                                       ; $6404: $C1
    pop  af                                       ; $6405: $F1
    ld   a, [bc]                                  ; $6406: $0A
    ld   b, $05                                   ; $6407: $06 $05
    ccf                                           ; $6409: $3F
    dec  bc                                       ; $640A: $0B
    cpl                                           ; $640B: $2F
    rra                                           ; $640C: $1F
    inc  l                                        ; $640D: $2C
    nop                                           ; $640E: $00
    adc  h                                        ; $640F: $8C
    rra                                           ; $6410: $1F
    inc  sp                                       ; $6411: $33
    ld   h, d                                     ; $6412: $62
    call nz, $0C00                                ; $6413: $C4 $00 $0C
    inc  de                                       ; $6416: $13
    ld   de, $9414                                ; $6417: $11 $14 $94
    ldh  [c], a                                   ; $641A: $E2
    ld   h, b                                     ; $641B: $60

jr_004_641C:
    inc  bc                                       ; $641C: $03
    nop                                           ; $641D: $00
    or   b                                        ; $641E: $B0
    add  b                                        ; $641F: $80
    add  b                                        ; $6420: $80
    ret  nz                                       ; $6421: $C0

    ld   b, b                                     ; $6422: $40
    ld   b, b                                     ; $6423: $40
    DB   $F4                                      ; $6424: $F4
    inc  e                                        ; $6425: $1C
    call z, $0F3C                                 ; $6426: $CC $3C $0F
    inc  c                                        ; $6429: $0C
    jr   jr_004_641C                              ; $642A: $18 $F0

    ld   l, h                                     ; $642C: $6C
    ld   b, b                                     ; $642D: $40
    ld   b, b                                     ; $642E: $40
    pop  bc                                       ; $642F: $C1
    add  e                                        ; $6430: $83
    ld   b, $0C                                   ; $6431: $06 $0C
    jr   @+$42                                    ; $6433: $18 $40

    ret  nz                                       ; $6435: $C0

    add  b                                        ; $6436: $80
    add  b                                        ; $6437: $80
    ld   e, $2B                                   ; $6438: $1E $2B
    ld   h, l                                     ; $643A: $65
    ld   c, l                                     ; $643B: $4D
    ldh  [$FFE0], a                               ; $643C: $E0 $E0
    DB   $E3                                      ; $643E: $E3
    add  $CD                                      ; $643F: $C6 $CD
    rst  $28                                      ; $6441: $EF
    rst  $30                                      ; $6442: $F7
    ei                                            ; $6443: $FB
    ld   h, c                                     ; $6444: $61
    jp   $C707                                    ; $6445: $C3 $07 $C7


    rst  $38                                      ; $6448: $FF
    cp   $9C                                      ; $6449: $FE $9C
    nop                                           ; $644B: $00
    cp   $FC                                      ; $644C: $FE $FC

jr_004_644E:
    ldh  [$FF09], a                               ; $644E: $E0 $09
    nop                                           ; $6450: $00
    adc  h                                        ; $6451: $8C
    rra                                           ; $6452: $1F
    inc  sp                                       ; $6453: $33
    ld   h, b                                     ; $6454: $60
    pop  bc                                       ; $6455: $C1
    pop  af                                       ; $6456: $F1
    ld   a, [de]                                  ; $6457: $1A
    ld   c, $0C                                   ; $6458: $0E $0C
    rst  $38                                      ; $645A: $FF
    inc  c                                        ; $645B: $0C
    jr   jr_004_644E                              ; $645C: $18 $F0

    ld   a, [hl+]                                 ; $645E: $2A
    nop                                           ; $645F: $00
    nop                                           ; $6460: $00
    nop                                           ; $6461: $00
    nop                                           ; $6462: $00
    nop                                           ; $6463: $00
    nop                                           ; $6464: $00
    sbc  d                                        ; $6465: $9A
    add  c                                        ; $6466: $81
    ld   b, c                                     ; $6467: $41
    ld   h, c                                     ; $6468: $61
    or   c                                        ; $6469: $B1
    ld   e, c                                     ; $646A: $59
    rst  $28                                      ; $646B: $EF
    ccf                                           ; $646C: $3F
    ld   a, a                                     ; $646D: $7F
    ld   d, b                                     ; $646E: $50
    ld   d, b                                     ; $646F: $50
    ld   h, b                                     ; $6470: $60
    pop  bc                                       ; $6471: $C1
    pop  bc                                       ; $6472: $C1
    add  c                                        ; $6473: $81
    ldh  a, [$FF9C]                               ; $6474: $F0 $9C
    nop                                           ; $6476: $00
    ldh  [$FFF0], a                               ; $6477: $E0 $F0
    ldh  [$FFC0], a                               ; $6479: $E0 $C0
    inc  b                                        ; $647B: $04
    ld   c, $1C                                   ; $647C: $0E $1C
    sbc  a                                        ; $647E: $9F
    ld   a, e                                     ; $647F: $7B
    ld   b, $FF                                   ; $6480: $06 $FF
    add  e                                        ; $6482: $83
    ld   h, l                                     ; $6483: $65
    ld   sp, hl                                   ; $6484: $F9
    DB   $FC                                      ; $6485: $FC
    dec  b                                        ; $6486: $05
    rst  $38                                      ; $6487: $FF
    adc  b                                        ; $6488: $88
    nop                                           ; $6489: $00
    add  b                                        ; $648A: $80
    ret  nz                                       ; $648B: $C0

    ld   h, b                                     ; $648C: $60
    or   b                                        ; $648D: $B0
    ret  nc                                       ; $648E: $D0

    ret  c                                        ; $648F: $D8

    and  $06                                      ; $6490: $E6 $06
    rst  $38                                      ; $6492: $FF
    add  d                                        ; $6493: $82
    ld   hl, sp+$13                               ; $6494: $F8 $13
    dec  b                                        ; $6496: $05
    rst  $38                                      ; $6497: $FF
    sbc  [hl]                                     ; $6498: $9E
    ld   sp, hl                                   ; $6499: $F9
    adc  a                                        ; $649A: $8F
    rst  $38                                      ; $649B: $FF
    ei                                            ; $649C: $FB
    DB   $FD                                      ; $649D: $FD
    rst  $38                                      ; $649E: $FF
    cp   $FC                                      ; $649F: $FE $FC
    inc  e                                        ; $64A1: $1C
    DB   $FC                                      ; $64A2: $FC
    ld   hl, sp+$00                               ; $64A3: $F8 $00
    nop                                           ; $64A5: $00
    add  c                                        ; $64A6: $81
    ld   b, c                                     ; $64A7: $41
    ld   h, c                                     ; $64A8: $61
    or   c                                        ; $64A9: $B1
    ld   e, l                                     ; $64AA: $5D
    rst  $28                                      ; $64AB: $EF
    nop                                           ; $64AC: $00
    nop                                           ; $64AD: $00
    ld   d, b                                     ; $64AE: $50
    ld   d, c                                     ; $64AF: $51
    ld   h, c                                     ; $64B0: $61
    pop  bc                                       ; $64B1: $C1
    ldh  a, [$FF9C]                               ; $64B2: $F0 $9C
    cp   a                                        ; $64B4: $BF
    ld   a, a                                     ; $64B5: $7F
    ei                                            ; $64B6: $FB
    dec  b                                        ; $64B7: $05
    rst  $38                                      ; $64B8: $FF
    add  e                                        ; $64B9: $83
    push hl                                       ; $64BA: $E5
    ld   sp, hl                                   ; $64BB: $F9
    ld   a, h                                     ; $64BC: $7C
    dec  b                                        ; $64BD: $05
    rst  $38                                      ; $64BE: $FF
    jr   jr_004_64C1                              ; $64BF: $18 $00

jr_004_64C1:
    sbc  l                                        ; $64C1: $9D
    add  c                                        ; $64C2: $81
    ld   b, c                                     ; $64C3: $41
    ld   h, c                                     ; $64C4: $61
    or   c                                        ; $64C5: $B1
    ld   a, c                                     ; $64C6: $79
    rst  $38                                      ; $64C7: $FF
    ccf                                           ; $64C8: $3F
    ld   a, a                                     ; $64C9: $7F
    ld   d, b                                     ; $64CA: $50
    ldh  a, [$FFE0]                               ; $64CB: $F0 $E0
    pop  bc                                       ; $64CD: $C1
    pop  bc                                       ; $64CE: $C1
    add  c                                        ; $64CF: $81
    ldh  a, [$FF9C]                               ; $64D0: $F0 $9C
    nop                                           ; $64D2: $00
    ld   [hl], b                                  ; $64D3: $70
    or   b                                        ; $64D4: $B0
    ld   h, b                                     ; $64D5: $60
    ret  nz                                       ; $64D6: $C0

    ld   b, $0A                                   ; $64D7: $06 $0A
    inc  e                                        ; $64D9: $1C
    adc  a                                        ; $64DA: $8F
    dec  bc                                       ; $64DB: $0B
    rrca                                          ; $64DC: $0F
    rlca                                          ; $64DD: $07
    inc  bc                                       ; $64DE: $03
    inc  bc                                       ; $64DF: $03
    nop                                           ; $64E0: $00
    add  h                                        ; $64E1: $84
    ld   b, [hl]                                  ; $64E2: $46
    jp   $60E0                                    ; $64E3: $C3 $E0 $60


    dec  b                                        ; $64E6: $05
    nop                                           ; $64E7: $00
    add  a                                        ; $64E8: $87
    add  b                                        ; $64E9: $80
    ret  nz                                       ; $64EA: $C0

    ld   h, b                                     ; $64EB: $60
    jr   nc, jr_004_64FE                          ; $64EC: $30 $10

    inc  e                                        ; $64EE: $1C
    ld   b, $05                                   ; $64EF: $06 $05
    nop                                           ; $64F1: $00
    add  e                                        ; $64F2: $83
    rlca                                          ; $64F3: $07
    ld   hl, sp-$0D                               ; $64F4: $F8 $F3
    inc  b                                        ; $64F6: $04
    nop                                           ; $64F7: $00
    add  h                                        ; $64F8: $84
    rlca                                          ; $64F9: $07
    rst  $38                                      ; $64FA: $FF
    ldh  a, [rP1]                                 ; $64FB: $F0 $00
    inc  bc                                       ; $64FD: $03

jr_004_64FE:
    ld   bc, $0398                                ; $64FE: $01 $98 $03
    cp   $1C                                      ; $6501: $FE $1C
    DB   $EC                                      ; $6503: $EC
    jr   jr_004_6506                              ; $6504: $18 $00

jr_004_6506:
    nop                                           ; $6506: $00
    add  c                                        ; $6507: $81
    ld   b, c                                     ; $6508: $41
    ld   h, c                                     ; $6509: $61
    or   c                                        ; $650A: $B1
    ld   a, a                                     ; $650B: $7F
    rst  $38                                      ; $650C: $FF
    nop                                           ; $650D: $00
    nop                                           ; $650E: $00
    ld   d, b                                     ; $650F: $50
    pop  af                                       ; $6510: $F1
    pop  hl                                       ; $6511: $E1
    pop  bc                                       ; $6512: $C1
    ldh  a, [$FF9C]                               ; $6513: $F0 $9C
    cp   a                                        ; $6515: $BF
    rra                                           ; $6516: $1F
    rlca                                          ; $6517: $07
    dec  b                                        ; $6518: $05
    nop                                           ; $6519: $00
    add  e                                        ; $651A: $83
    add  $C3                                      ; $651B: $C6 $C3
    add  b                                        ; $651D: $80
    rra                                           ; $651E: $1F
    nop                                           ; $651F: $00
    nop                                           ; $6520: $00
    nop                                           ; $6521: $00
    nop                                           ; $6522: $00
    nop                                           ; $6523: $00
    nop                                           ; $6524: $00
    nop                                           ; $6525: $00
    sbc  b                                        ; $6526: $98
    nop                                           ; $6527: $00
    nop                                           ; $6528: $00
    ld   [hl], b                                  ; $6529: $70
    sub  a                                        ; $652A: $97
    ld   a, b                                     ; $652B: $78
    and  b                                        ; $652C: $A0
    add  b                                        ; $652D: $80
    nop                                           ; $652E: $00
    nop                                           ; $652F: $00
    ld   [bc], a                                  ; $6530: $02
    nop                                           ; $6531: $00
    ret  nz                                       ; $6532: $C0

    jr   c, jr_004_653B                           ; $6533: $38 $06

    ld   bc, $0000                                ; $6535: $01 $00 $00
    ld   [$183C], sp                              ; $6538: $08 $3C $18

jr_004_653B:
    jr   z, jr_004_653D                           ; $653B: $28 $00

jr_004_653D:
    nop                                           ; $653D: $00
    DB   $FC                                      ; $653E: $FC
    inc  bc                                       ; $653F: $03
    nop                                           ; $6540: $00
    add  d                                        ; $6541: $82
    ld   bc, $0301                                ; $6542: $01 $01 $03
    nop                                           ; $6545: $00
    sbc  b                                        ; $6546: $98
    rlca                                          ; $6547: $07
    ccf                                           ; $6548: $3F
    rst  $38                                      ; $6549: $FF
    rst  $38                                      ; $654A: $FF
    ld   a, a                                     ; $654B: $7F
    rst  $38                                      ; $654C: $FF
    nop                                           ; $654D: $00
    nop                                           ; $654E: $00
    ld   b, $F9                                   ; $654F: $06 $F9
    DB   $FD                                      ; $6551: $FD
    cp   $78                                      ; $6552: $FE $78
    add  h                                        ; $6554: $84
    inc  b                                        ; $6555: $04
    inc  b                                        ; $6556: $04
    nop                                           ; $6557: $00
    add  b                                        ; $6558: $80
    ld   b, b                                     ; $6559: $40
    ld   b, b                                     ; $655A: $40
    or   b                                        ; $655B: $B0
    ret  c                                        ; $655C: $D8

    DB   $E4                                      ; $655D: $E4
    rst  $30                                      ; $655E: $F7
    ld   [$0300], sp                              ; $655F: $08 $00 $03
    ld   [bc], a                                  ; $6562: $02
    dec  b                                        ; $6563: $05
    ld   bc, $0087                                ; $6564: $01 $87 $00
    ld   [bc], a                                  ; $6567: $02
    nop                                           ; $6568: $00
    ret  nz                                       ; $6569: $C0

    jr   c, @+$08                                 ; $656A: $38 $06

    ld   bc, $0004                                ; $656C: $01 $04 $00
    add  d                                        ; $656F: $82
    ld   bc, $2D01                                ; $6570: $01 $01 $2D
    nop                                           ; $6573: $00
    add  d                                        ; $6574: $82
    ld   [hl], b                                  ; $6575: $70
    rst  $30                                      ; $6576: $F7
    inc  b                                        ; $6577: $04
    rst  $38                                      ; $6578: $FF
    inc  bc                                       ; $6579: $03
    nop                                           ; $657A: $00
    add  l                                        ; $657B: $85
    ret  nz                                       ; $657C: $C0

    ld   hl, sp-$02                               ; $657D: $F8 $FE
    rst  $20                                      ; $657F: $E7
    rst  $20                                      ; $6580: $E7
    rlca                                          ; $6581: $07
    nop                                           ; $6582: $00
    add  e                                        ; $6583: $83
    DB   $FC                                      ; $6584: $FC
    ld   sp, hl                                   ; $6585: $F9
    ld   sp, hl                                   ; $6586: $F9
    rlca                                          ; $6587: $07
    rst  $38                                      ; $6588: $FF
    add  h                                        ; $6589: $84
    ld   hl, sp-$40                               ; $658A: $F8 $C0
    nop                                           ; $658C: $00
    add  b                                        ; $658D: $80
    inc  bc                                       ; $658E: $03
    rst  $38                                      ; $658F: $FF
    adc  b                                        ; $6590: $88
    ld   [bc], a                                  ; $6591: $02
    ld   bc, $0603                                ; $6592: $01 $03 $06
    ld   hl, sp-$04                               ; $6595: $F8 $FC
    DB   $FC                                      ; $6597: $FC
    cp   $10                                      ; $6598: $FE $10
    rst  $38                                      ; $659A: $FF
    add  d                                        ; $659B: $82
    cp   $FE                                      ; $659C: $FE $FE
    ld   b, $FF                                   ; $659E: $06 $FF
    inc  bc                                       ; $65A0: $03
    nop                                           ; $65A1: $00
    add  e                                        ; $65A2: $83
    ret  nz                                       ; $65A3: $C0

    ld   hl, sp-$02                               ; $65A4: $F8 $FE
    ld   a, [bc]                                  ; $65A6: $0A
    rst  $38                                      ; $65A7: $FF
    ld   a, [hl+]                                 ; $65A8: $2A
    nop                                           ; $65A9: $00
    nop                                           ; $65AA: $00
    nop                                           ; $65AB: $00
    nop                                           ; $65AC: $00
    nop                                           ; $65AD: $00
    nop                                           ; $65AE: $00
    rlca                                          ; $65AF: $07
    nop                                           ; $65B0: $00
    adc  b                                        ; $65B1: $88
    ld   hl, sp+$00                               ; $65B2: $F8 $00
    ld   [hl], b                                  ; $65B4: $70
    jr   z, jr_004_65D7                           ; $65B5: $28 $20

    DB   $10                                      ; $65B7: $10
    jr   nc, jr_004_65DA                          ; $65B8: $30 $20

    inc  bc                                       ; $65BA: $03
    nop                                           ; $65BB: $00
    or   b                                        ; $65BC: $B0
    dec  sp                                       ; $65BD: $3B
    ld   h, h                                     ; $65BE: $64
    call z, $9F96                                 ; $65BF: $CC $96 $9F
    ld   a, h                                     ; $65C2: $7C
    or   $FD                                      ; $65C3: $F6 $FD
    cp   $FE                                      ; $65C5: $FE $FE
    DB   $FC                                      ; $65C7: $FC
    DB   $FC                                      ; $65C8: $FC
    ldh  a, [$FFE3]                               ; $65C9: $F0 $E3
    nop                                           ; $65CB: $00
    add  b                                        ; $65CC: $80
    bit  7, b                                     ; $65CD: $CB $78
    ld   b, b                                     ; $65CF: $40
    adc  b                                        ; $65D0: $88
    add  hl, de                                   ; $65D1: $19
    inc  bc                                       ; $65D2: $03
    ld   c, h                                     ; $65D3: $4C
    ld   b, l                                     ; $65D4: $45
    rst  $38                                      ; $65D5: $FF
    ld   e, [hl]                                  ; $65D6: $5E

jr_004_65D7:
    ld   c, $03                                   ; $65D7: $0E $03
    inc  bc                                       ; $65D9: $03

jr_004_65DA:
    ld   bc, $1F0F                                ; $65DA: $01 $0F $1F
    add  hl, hl                                   ; $65DD: $29
    ccf                                           ; $65DE: $3F
    ccf                                           ; $65DF: $3F
    rra                                           ; $65E0: $1F
    ld   c, $07                                   ; $65E1: $0E $07
    ldh  a, [$FFEE]                               ; $65E3: $F0 $EE
    rst  $38                                      ; $65E5: $FF
    rst  $38                                      ; $65E6: $FF
    cp   $F9                                      ; $65E7: $FE $F9
    rlca                                          ; $65E9: $07
    DB   $FC                                      ; $65EA: $FC
    ld   bc, $0318                                ; $65EB: $01 $18 $03
    cp   h                                        ; $65EE: $BC
    adc  c                                        ; $65EF: $89
    sbc  b                                        ; $65F0: $98
    inc  b                                        ; $65F1: $04
    inc  b                                        ; $65F2: $04
    nop                                           ; $65F3: $00
    add  b                                        ; $65F4: $80
    bit  7, b                                     ; $65F5: $CB $78
    ld   b, b                                     ; $65F7: $40
    add  b                                        ; $65F8: $80
    add  hl, sp                                   ; $65F9: $39
    nop                                           ; $65FA: $00
    add  c                                        ; $65FB: $81
    ld   hl, sp+$0A                               ; $65FC: $F8 $0A
    nop                                           ; $65FE: $00
    adc  b                                        ; $65FF: $88
    dec  sp                                       ; $6600: $3B
    ld   b, h                                     ; $6601: $44
    adc  h                                        ; $6602: $8C
    sub  d                                        ; $6603: $92
    sub  e                                        ; $6604: $93
    ld   a, h                                     ; $6605: $7C
    ld   c, $03                                   ; $6606: $0E $03
    inc  b                                        ; $6608: $04
    nop                                           ; $6609: $00
    and  d                                        ; $660A: $A2
    ld   bc, $0001                                ; $660B: $01 $01 $00
    add  b                                        ; $660E: $80
    ld   b, a                                     ; $660F: $47
    inc  a                                        ; $6610: $3C
    ld   h, b                                     ; $6611: $60
    adc  b                                        ; $6612: $88
    sub  c                                        ; $6613: $91
    ld   [bc], a                                  ; $6614: $02
    ld   b, h                                     ; $6615: $44
    ld   b, h                                     ; $6616: $44
    rst  $20                                      ; $6617: $E7
    ld   a, [hl-]                                 ; $6618: $3A
    ld   b, $06                                   ; $6619: $06 $06
    ld   bc, $0701                                ; $661B: $01 $01 $07
    jr   jr_004_6650                              ; $661E: $18 $30

    jr   nz, jr_004_6642                          ; $6620: $20 $20

    DB   $10                                      ; $6622: $10
    dec  c                                        ; $6623: $0D
    inc  bc                                       ; $6624: $03
    ldh  a, [rNR32]                               ; $6625: $F0 $1C
    inc  bc                                       ; $6627: $03
    nop                                           ; $6628: $00
    ld   bc, $FE07                                ; $6629: $01 $07 $FE
    ld   hl, sp+$03                               ; $662C: $F8 $03
    nop                                           ; $662E: $00
    adc  h                                        ; $662F: $8C
    add  b                                        ; $6630: $80
    add  b                                        ; $6631: $80
    inc  c                                        ; $6632: $0C
    inc  b                                        ; $6633: $04
    ld   [$8000], sp                              ; $6634: $08 $00 $80
    ld   b, a                                     ; $6637: $47
    inc  a                                        ; $6638: $3C
    ld   h, b                                     ; $6639: $60
    add  b                                        ; $663A: $80
    add  b                                        ; $663B: $80
    inc  sp                                       ; $663C: $33
    nop                                           ; $663D: $00
    nop                                           ; $663E: $00
    nop                                           ; $663F: $00
    ld   b, $00                                   ; $6640: $06 $00

jr_004_6642:
    or   d                                        ; $6642: $B2
    inc  e                                        ; $6643: $1C
    ccf                                           ; $6644: $3F
    nop                                           ; $6645: $00
    nop                                           ; $6646: $00
    inc  bc                                       ; $6647: $03
    dec  e                                        ; $6648: $1D
    dec  sp                                       ; $6649: $3B
    ld   a, a                                     ; $664A: $7F
    xor  $A8                                      ; $664B: $EE $A8
    nop                                           ; $664D: $00
    nop                                           ; $664E: $00
    rst  $08                                      ; $664F: $CF

jr_004_6650:
    rst  $30                                      ; $6650: $F7
    rst  $28                                      ; $6651: $EF
    rst  $38                                      ; $6652: $FF
    ld   e, b                                     ; $6653: $58
    ld   b, b                                     ; $6654: $40
    dec  b                                        ; $6655: $05
    ld   [bc], a                                  ; $6656: $02
    ld   [bc], a                                  ; $6657: $02
    rrca                                          ; $6658: $0F
    jr   nc, jr_004_669B                          ; $6659: $30 $40

    add  b                                        ; $665B: $80
    add  b                                        ; $665C: $80
    and  a                                        ; $665D: $A7
    cp   [hl]                                     ; $665E: $BE
    adc  e                                        ; $665F: $8B
    ld   e, a                                     ; $6660: $5F
    rst  $38                                      ; $6661: $FF
    rrca                                          ; $6662: $0F
    nop                                           ; $6663: $00
    nop                                           ; $6664: $00
    ldh  a, [rIE]                                 ; $6665: $F0 $FF
    rst  $38                                      ; $6667: $FF
    sbc  a                                        ; $6668: $9F
    sbc  [hl]                                     ; $6669: $9E
    DB   $FC                                      ; $666A: $FC
    DB   $FC                                      ; $666B: $FC
    rra                                           ; $666C: $1F
    add  b                                        ; $666D: $80
    ld   b, b                                     ; $666E: $40
    jr   c, jr_004_66E0                           ; $666F: $38 $6F

    adc  b                                        ; $6671: $88
    add  a                                        ; $6672: $87
    ld   b, b                                     ; $6673: $40
    jr   c, @+$05                                 ; $6674: $38 $03

    nop                                           ; $6676: $00
    adc  h                                        ; $6677: $8C
    ld   hl, sp-$79                               ; $6678: $F8 $87
    inc  b                                        ; $667A: $04
    inc  bc                                       ; $667B: $03
    nop                                           ; $667C: $00
    rlca                                          ; $667D: $07
    ld   bc, $0000                                ; $667E: $01 $00 $00
    DB   $FC                                      ; $6681: $FC
    ld   b, d                                     ; $6682: $42
    add  b                                        ; $6683: $80
    inc  bc                                       ; $6684: $03
    nop                                           ; $6685: $00
    adc  [hl]                                     ; $6686: $8E
    inc  bc                                       ; $6687: $03
    dec  e                                        ; $6688: $1D
    dec  sp                                       ; $6689: $3B
    ld   a, e                                     ; $668A: $7B
    DB   $EB                                      ; $668B: $EB
    xor  a                                        ; $668C: $AF
    nop                                           ; $668D: $00
    nop                                           ; $668E: $00
    rst  $08                                      ; $668F: $CF
    rst  $30                                      ; $6690: $F7
    rst  $28                                      ; $6691: $EF
    rst  $18                                      ; $6692: $DF
    rst  $18                                      ; $6693: $DF
    rst  $38                                      ; $6694: $FF
    ld   l, $00                                   ; $6695: $2E $00
    sbc  a                                        ; $6697: $9F
    inc  e                                        ; $6698: $1C
    dec  sp                                       ; $6699: $3B
    nop                                           ; $669A: $00

jr_004_669B:
    nop                                           ; $669B: $00
    inc  bc                                       ; $669C: $03
    inc  e                                        ; $669D: $1C
    DB   $38, $5F                                 ; $669E: $38 $5F

    xor  [hl]                                     ; $66A0: $AE
    add  sp, $00                                  ; $66A1: $E8 $00
    nop                                           ; $66A3: $00
    rst  $08                                      ; $66A4: $CF
    jr   nc, @+$22                                ; $66A5: $30 $20

    rst  $38                                      ; $66A7: $FF
    ld   e, b                                     ; $66A8: $58
    ld   b, b                                     ; $66A9: $40
    rlca                                          ; $66AA: $07
    inc  bc                                       ; $66AB: $03
    inc  bc                                       ; $66AC: $03
    rrca                                          ; $66AD: $0F
    ccf                                           ; $66AE: $3F
    ld   [hl], e                                  ; $66AF: $73
    rst  $38                                      ; $66B0: $FF
    rst  $18                                      ; $66B1: $DF
    rst  $20                                      ; $66B2: $E7
    ld   hl, sp-$0C                               ; $66B3: $F8 $F4
    ldh  [$FFF0], a                               ; $66B5: $E0 $F0
    inc  bc                                       ; $66B7: $03
    rst  $38                                      ; $66B8: $FF
    sub  b                                        ; $66B9: $90
    ldh  a, [rIF]                                 ; $66BA: $F0 $0F
    nop                                           ; $66BC: $00
    ld   h, b                                     ; $66BD: $60
    ld   h, c                                     ; $66BE: $61
    inc  bc                                       ; $66BF: $03
    DB   $E3                                      ; $66C0: $E3
    ld   hl, sp-$01                               ; $66C1: $F8 $FF
    ld   a, a                                     ; $66C3: $7F
    ccf                                           ; $66C4: $3F
    ld   a, a                                     ; $66C5: $7F
    ld   hl, sp-$01                               ; $66C6: $F8 $FF
    ld   a, a                                     ; $66C8: $7F
    ccf                                           ; $66C9: $3F
    dec  b                                        ; $66CA: $05
    rst  $38                                      ; $66CB: $FF
    add  h                                        ; $66CC: $84
    DB   $FC                                      ; $66CD: $FC
    rst  $38                                      ; $66CE: $FF
    rst  $38                                      ; $66CF: $FF
    cp   $04                                      ; $66D0: $FE $04
    rst  $38                                      ; $66D2: $FF
    sub  b                                        ; $66D3: $90
    ld   a, a                                     ; $66D4: $7F
    rst  $38                                      ; $66D5: $FF
    rst  $38                                      ; $66D6: $FF
    nop                                           ; $66D7: $00
    nop                                           ; $66D8: $00
    inc  bc                                       ; $66D9: $03
    inc  e                                        ; $66DA: $1C
    jr   c, @+$5A                                 ; $66DB: $38 $58

    xor  b                                        ; $66DD: $A8
    add  sp, $00                                  ; $66DE: $E8 $00

jr_004_66E0:
    nop                                           ; $66E0: $00
    rst  $08                                      ; $66E1: $CF
    DB   $30, $20                                 ; $66E2: $30 $20

    inc  bc                                       ; $66E4: $03
    ld   b, b                                     ; $66E5: $40
    ld   a, [hl+]                                 ; $66E6: $2A
    nop                                           ; $66E7: $00
    nop                                           ; $66E8: $00

; RLE, bitplanes separated, unpacks to $0100 bytes -> $9300-9400
    asset Gfx_04_66E9, "gfx/rle/gfx_04_66E9.rle", $00E9, $04, $1B


; RLE, bitplanes separated, unpacks to $0100 bytes -> $9400-9500
    asset Gfx_04_67D2, "gfx/rle/gfx_04_67D2.rle", $00B1, $04, $1B


; RLE, bitplanes separated, unpacks to $0100 bytes -> $9300-9400
    asset Gfx_04_6883, "gfx/rle/gfx_04_6883.rle", $00E9, $04, $1B


; RLE, bitplanes separated, unpacks to $0100 bytes -> $9400-9500
    asset Gfx_04_696C, "gfx/rle/gfx_04_696C.rle", $00F9, $04, $1B


; RLE, bitplanes separated, unpacks to $0100 bytes
    asset Gfx_04_6A65, "gfx/rle/gfx_04_6A65.rle", $00D1, $1B


; RLE, unpacks to $0240 bytes -> $9800
    asset Tilemap_04_6B36, "gfx/rle/tilemap_04_6B36.rle", $00FE, $04, $1B


    inc  h                                        ; $6C34: $24
    ld   a, a                                     ; $6C35: $7F
    adc  e                                        ; $6C36: $8B
    or   e                                        ; $6C37: $B3
    or   h                                        ; $6C38: $B4
    or   l                                        ; $6C39: $B5
    or   [hl]                                     ; $6C3A: $B6
    or   a                                        ; $6C3B: $B7
    cp   b                                        ; $6C3C: $B8
    cp   c                                        ; $6C3D: $B9
    cp   d                                        ; $6C3E: $BA
    cp   e                                        ; $6C3F: $BB
    cp   h                                        ; $6C40: $BC
    cp   l                                        ; $6C41: $BD
    ld   [de], a                                  ; $6C42: $12
    ld   a, a                                     ; $6C43: $7F
    sub  b                                        ; $6C44: $90
    ret  nz                                       ; $6C45: $C0

    pop  bc                                       ; $6C46: $C1
    jp   nz, $C4C3                                ; $6C47: $C2 $C3 $C4

    push bc                                       ; $6C4A: $C5
    add  $C7                                      ; $6C4B: $C6 $C7
    ret  z                                        ; $6C4D: $C8

    ret                                           ; $6C4E: $C9


    jp   z, $CCCB                                 ; $6C4F: $CA $CB $CC

    call $CFCE                                    ; $6C52: $CD $CE $CF
    DB   $10                                      ; $6C55: $10
    ld   a, a                                     ; $6C56: $7F
    sub  c                                        ; $6C57: $91
    ldh  [$FFE1], a                               ; $6C58: $E0 $E1
    ldh  [c], a                                   ; $6C5A: $E2
    DB   $E3                                      ; $6C5B: $E3
    DB   $E4                                      ; $6C5C: $E4
    push hl                                       ; $6C5D: $E5
    and  $E7                                      ; $6C5E: $E6 $E7
    add  sp, -$17                                 ; $6C60: $E8 $E9
    ld   [$ECEB], a                               ; $6C62: $EA $EB $EC
    DB   $ED                                      ; $6C65: $ED
    xor  $EF                                      ; $6C66: $EE $EF
    or   b                                        ; $6C68: $B0
    rrca                                          ; $6C69: $0F
    ld   a, a                                     ; $6C6A: $7F
    sub  c                                        ; $6C6B: $91
    ldh  a, [$FFF1]                               ; $6C6C: $F0 $F1
    ldh  a, [c]                                   ; $6C6E: $F2
    di                                            ; $6C6F: $F3
    DB   $F4                                      ; $6C70: $F4
    push af                                       ; $6C71: $F5
    or   $F7                                      ; $6C72: $F6 $F7
    ld   hl, sp-$07                               ; $6C74: $F8 $F9
    ld   a, [$FCFB]                               ; $6C76: $FA $FB $FC
    DB   $FD                                      ; $6C79: $FD
    cp   $FF                                      ; $6C7A: $FE $FF
    or   c                                        ; $6C7C: $B1
    rrca                                          ; $6C7D: $0F
    ld   a, a                                     ; $6C7E: $7F
    sub  d                                        ; $6C7F: $92
    nop                                           ; $6C80: $00
    ld   bc, $0302                                ; $6C81: $01 $02 $03
    inc  b                                        ; $6C84: $04
    dec  b                                        ; $6C85: $05
    ld   b, $07                                   ; $6C86: $06 $07
    ld   [$0A09], sp                              ; $6C88: $08 $09 $0A
    dec  bc                                       ; $6C8B: $0B
    inc  c                                        ; $6C8C: $0C
    dec  c                                        ; $6C8D: $0D
    ld   c, $0F                                   ; $6C8E: $0E $0F
    or   d                                        ; $6C90: $B2
    cp   [hl]                                     ; $6C91: $BE
    ld   c, $7F                                   ; $6C92: $0E $7F
    sub  d                                        ; $6C94: $92
    DB   $10                                      ; $6C95: $10
    ld   de, $1312                                ; $6C96: $11 $12 $13
    inc  d                                        ; $6C99: $14
    dec  d                                        ; $6C9A: $15
    ld   d, $17                                   ; $6C9B: $16 $17
    jr   jr_004_6CB8                              ; $6C9D: $18 $19

    ld   a, [de]                                  ; $6C9F: $1A
    dec  de                                       ; $6CA0: $1B
    inc  e                                        ; $6CA1: $1C
    dec  e                                        ; $6CA2: $1D
    ld   e, $1F                                   ; $6CA3: $1E $1F
    cp   a                                        ; $6CA5: $BF
    jr   nc, jr_004_6CB6                          ; $6CA6: $30 $0E

    ld   a, a                                     ; $6CA8: $7F
    sub  d                                        ; $6CA9: $92
    jr   nz, @+$23                                ; $6CAA: $20 $21

    ld   [hl+], a                                 ; $6CAC: $22
    inc  hl                                       ; $6CAD: $23
    inc  h                                        ; $6CAE: $24
    dec  h                                        ; $6CAF: $25
    ld   h, $27                                   ; $6CB0: $26 $27
    jr   z, jr_004_6CDD                           ; $6CB2: $28 $29

    ld   a, [hl+]                                 ; $6CB4: $2A
    dec  hl                                       ; $6CB5: $2B

jr_004_6CB6:
    inc  l                                        ; $6CB6: $2C
    dec  l                                        ; $6CB7: $2D

jr_004_6CB8:
    ld   l, $2F                                   ; $6CB8: $2E $2F
    ld   b, b                                     ; $6CBA: $40
    ld   b, c                                     ; $6CBB: $41
    rrca                                          ; $6CBC: $0F
    ld   a, a                                     ; $6CBD: $7F
    sub  c                                        ; $6CBE: $91
    ld   sp, $3332                                ; $6CBF: $31 $32 $33
    inc  [hl]                                     ; $6CC2: $34
    dec  [hl]                                     ; $6CC3: $35
    ld   [hl], $37                                ; $6CC4: $36 $37
    jr   c, @+$3B                                 ; $6CC6: $38 $39

    ld   a, [hl-]                                 ; $6CC8: $3A
    dec  sp                                       ; $6CC9: $3B
    inc  a                                        ; $6CCA: $3C
    dec  a                                        ; $6CCB: $3D
    ld   a, $3F                                   ; $6CCC: $3E $3F
    ld   b, d                                     ; $6CCE: $42
    ld   d, b                                     ; $6CCF: $50
    ld   de, $8F7F                                ; $6CD0: $11 $7F $8F
    ld   b, e                                     ; $6CD3: $43
    ld   b, h                                     ; $6CD4: $44
    ld   b, l                                     ; $6CD5: $45
    ld   b, [hl]                                  ; $6CD6: $46
    ld   b, a                                     ; $6CD7: $47
    ld   c, b                                     ; $6CD8: $48
    ld   c, c                                     ; $6CD9: $49
    ld   c, d                                     ; $6CDA: $4A
    ld   c, e                                     ; $6CDB: $4B
    ld   c, h                                     ; $6CDC: $4C

jr_004_6CDD:
    ld   c, l                                     ; $6CDD: $4D
    ld   c, [hl]                                  ; $6CDE: $4E
    ld   c, a                                     ; $6CDF: $4F
    ld   d, c                                     ; $6CE0: $51
    ld   d, d                                     ; $6CE1: $52
    ld   [de], a                                  ; $6CE2: $12
    ld   a, a                                     ; $6CE3: $7F
    adc  e                                        ; $6CE4: $8B
    ld   d, h                                     ; $6CE5: $54
    ld   d, l                                     ; $6CE6: $55
    ld   d, [hl]                                  ; $6CE7: $56
    ld   d, a                                     ; $6CE8: $57
    ld   e, b                                     ; $6CE9: $58
    ld   e, c                                     ; $6CEA: $59
    ld   e, d                                     ; $6CEB: $5A
    ld   e, e                                     ; $6CEC: $5B
    ld   e, h                                     ; $6CED: $5C
    ld   e, l                                     ; $6CEE: $5D
    ld   e, [hl]                                  ; $6CEF: $5E
    ld   a, a                                     ; $6CF0: $7F
    ld   a, a                                     ; $6CF1: $7F
    ld   [hl], c                                  ; $6CF2: $71
    ld   a, a                                     ; $6CF3: $7F
    nop                                           ; $6CF4: $00

; RLE, unpacks to $00C0 bytes -> $9800
    asset Tilemap_04_6CF5, "gfx/rle/tilemap_04_6CF5.rle", $001C, $04, $1B

Frame_004_6D11:
    DB   $02, $01, $02, $10
    DB   $02, $19, $02, $30, $07, $01, $02, $50, $07, $19, $02, $7F

Frame_004_6D21:
    DB   $03, $02, $02, $10
    DB   $03, $18, $02, $30, $06, $02, $02, $50, $06, $18, $02, $7F

Frame_004_6D31:
    ld   [bc], a                                  ; $6D31: $02
    ld   bc, $1002                                ; $6D32: $01 $02 $10
    ld   [bc], a                                  ; $6D35: $02
    ld   [hl+], a                                 ; $6D36: $22
    ld   [bc], a                                  ; $6D37: $02
    DB   $30, $07                                 ; $6D38: data, not code

    ld   bc, $5002                                ; $6D3A: $01 $02 $50
    rlca                                          ; $6D3D: $07
    ld   [hl+], a                                 ; $6D3E: $22
    ld   [bc], a                                  ; $6D3F: $02
    ld   a, a                                     ; $6D40: $7F

jr_004_6D41:
    inc  bc                                       ; $6D41: $03
    ld   [bc], a                                  ; $6D42: $02
    ld   [bc], a                                  ; $6D43: $02
    DB   $10                                      ; $6D44: $10
    inc  bc                                       ; $6D45: $03
    ld   hl, $3002                                ; $6D46: $21 $02 $30
    ld   b, $02                                   ; $6D49: $06 $02
    ld   [bc], a                                  ; $6D4B: $02
    ld   d, b                                     ; $6D4C: $50
    ld   b, $21                                   ; $6D4D: $06 $21
    ld   [bc], a                                  ; $6D4F: $02
    ld   a, a                                     ; $6D50: $7F

Frame_004_6D51:
    DB   $00, $00, $0F, $10, $00, $08, $0E, $10, $00, $10, $0E, $10, $00, $18, $0E, $10
    DB   $00, $20, $0F, $30, $08, $00, $0D, $10, $08, $20, $0D, $30, $10, $00, $0D, $10
    DB   $10, $20, $0D, $30, $18, $00, $0D, $10, $18, $20, $0D, $30, $20, $00, $0F, $50
    DB   $20, $08, $0E, $50, $20, $10, $0E, $50, $20, $18, $0E, $50, $20, $20, $0F, $7F

Frame_004_6D91:
    DB   $00, $00, $1F, $10, $00, $08, $1E, $10, $00, $10, $1E, $10, $00, $18, $1E, $10
    DB   $00, $20, $1F, $30, $08, $00, $1D, $10, $08, $20, $1D, $30, $10, $00, $1D, $10
    DB   $10, $20, $1D, $30, $18, $00, $1D, $10, $18, $20, $1D, $30, $20, $00, $1F, $50
    DB   $20, $08, $1E, $50, $20, $10, $1E, $50, $20, $18, $1E, $50, $20, $20, $1F, $7F

ObjFrames_004_6DD1:
    dw   Frame_004_6D11
    dw   Frame_004_6D21

    dw   Frame_004_6D31
    dw   jr_004_6D41

    dw   Frame_004_6D51
    dw   Frame_004_6D91

    jr   @+$0A                                    ; $6DDD: $18 $08

    jr   nz, jr_004_6DF0                          ; $6DDF: $20 $0F

    jr   jr_004_6DEB                              ; $6DE1: $18 $08

    ld   hl, $180F                                ; $6DE3: $21 $0F $18
    ld   [$0F22], sp                              ; $6DE6: $08 $22 $0F
    DB   $DD                                      ; $6DE9: $DD
    ld   l, l                                     ; $6DEA: $6D

jr_004_6DEB:
    pop  hl                                       ; $6DEB: $E1
    ld   l, l                                     ; $6DEC: $6D
    push hl                                       ; $6DED: $E5
    ld   l, l                                     ; $6DEE: $6D
    DB   $10                                      ; $6DEF: $10

jr_004_6DF0:
    ld   [$0001], sp                              ; $6DF0: $08 $01 $00
    DB   $10                                      ; $6DF3: $10
    DB   $10                                      ; $6DF4: $10
    ld   [bc], a                                  ; $6DF5: $02
    nop                                           ; $6DF6: $00
    jr   jr_004_6DF9                              ; $6DF7: $18 $00

jr_004_6DF9:
    stop                                          ; $6DF9: $10 $00
    jr   jr_004_6E05                              ; $6DFB: $18 $08

    ld   de, $1800                                ; $6DFD: $11 $00 $18
    DB   $10                                      ; $6E00: $10
    ld   [de], a                                  ; $6E01: $12
    nop                                           ; $6E02: $00
    jr   nz, jr_004_6E05                          ; $6E03: $20 $00

jr_004_6E05:
    inc  bc                                       ; $6E05: $03
    nop                                           ; $6E06: $00
    jr   nz, @+$0A                                ; $6E07: $20 $08

    inc  b                                        ; $6E09: $04
    rrca                                          ; $6E0A: $0F
    ld   [$1A03], sp                              ; $6E0B: $08 $03 $1A
    nop                                           ; $6E0E: $00
    ld   [$1B0B], sp                              ; $6E0F: $08 $0B $1B
    nop                                           ; $6E12: $00
    DB   $10                                      ; $6E13: $10
    ei                                            ; $6E14: $FB
    jr   nc, jr_004_6E17                          ; $6E15: $30 $00

jr_004_6E17:
    DB   $10                                      ; $6E17: $10
    inc  bc                                       ; $6E18: $03
    ld   sp, $1000                                ; $6E19: $31 $00 $10

jr_004_6E1C:
    dec  bc                                       ; $6E1C: $0B
    ld   [hl-], a                                 ; $6E1D: $32
    nop                                           ; $6E1E: $00
    jr   jr_004_6E1C                              ; $6E1F: $18 $FB

    inc  sp                                       ; $6E21: $33
    nop                                           ; $6E22: $00
    jr   @+$05                                    ; $6E23: $18 $03

    inc  [hl]                                     ; $6E25: $34
    nop                                           ; $6E26: $00
    jr   @+$0D                                    ; $6E27: $18 $0B

    dec  [hl]                                     ; $6E29: $35
    nop                                           ; $6E2A: $00
    jr   nz, @-$03                                ; $6E2B: $20 $FB

    ld   [hl], $00                                ; $6E2D: $36 $00
    jr   nz, @+$05                                ; $6E2F: $20 $03

    scf                                           ; $6E31: $37
    nop                                           ; $6E32: $00
    jr   nz, jr_004_6E40                          ; $6E33: $20 $0B

    jr   c, jr_004_6E46                           ; $6E35: $38 $0F

    ld   de, $010A                                ; $6E37: $11 $0A $01
    nop                                           ; $6E3A: $00
    ld   de, $0212                                ; $6E3B: $11 $12 $02
    nop                                           ; $6E3E: $00
    add  hl, de                                   ; $6E3F: $19

jr_004_6E40:
    ld   a, [$0026]                               ; $6E40: $FA $26 $00
    add  hl, de                                   ; $6E43: $19
    ld   [bc], a                                  ; $6E44: $02
    daa                                           ; $6E45: $27

jr_004_6E46:
    nop                                           ; $6E46: $00
    add  hl, de                                   ; $6E47: $19
    ld   a, [bc]                                  ; $6E48: $0A
    jr   z, jr_004_6E4B                           ; $6E49: $28 $00

jr_004_6E4B:
    add  hl, de                                   ; $6E4B: $19
    ld   [de], a                                  ; $6E4C: $12
    ld   [de], a                                  ; $6E4D: $12
    nop                                           ; $6E4E: $00
    ld   hl, $29FA                                ; $6E4F: $21 $FA $29
    nop                                           ; $6E52: $00
    ld   hl, $2A02                                ; $6E53: $21 $02 $2A
    nop                                           ; $6E56: $00
    ld   hl, $2B0A                                ; $6E57: $21 $0A $2B
    rrca                                          ; $6E5A: $0F
    rst  $28                                      ; $6E5B: $EF
    ld   l, l                                     ; $6E5C: $6D
    dec  bc                                       ; $6E5D: $0B
    ld   l, [hl]                                  ; $6E5E: $6E
    scf                                           ; $6E5F: $37
    ld   l, [hl]                                  ; $6E60: $6E

Frame_004_6E61:
    DB   $00, $00, $2C, $00, $00, $08, $2D, $00, $08, $00, $3C, $00, $08, $08, $3D, $0F

Frame_004_6E71:
    DB   $00, $00, $2E, $00, $00, $08, $2F, $00, $08, $00, $3E, $00, $08, $08, $3F, $0F

ObjFrames_004_6E81:
    dw   Frame_004_6E61
    dw   Frame_004_6E71

    DB   $10                                      ; $6E85: $10
    ld   [$0001], sp                              ; $6E86: $08 $01 $00
    DB   $10                                      ; $6E89: $10
    DB   $10                                      ; $6E8A: $10
    ld   [bc], a                                  ; $6E8B: $02
    nop                                           ; $6E8C: $00
    jr   jr_004_6E8F                              ; $6E8D: $18 $00

jr_004_6E8F:
    stop                                          ; $6E8F: $10 $00
    jr   jr_004_6E9B                              ; $6E91: $18 $08

    ld   de, $1800                                ; $6E93: $11 $00 $18
    DB   $10                                      ; $6E96: $10
    ld   [de], a                                  ; $6E97: $12
    nop                                           ; $6E98: $00
    jr   nz, jr_004_6E9B                          ; $6E99: $20 $00

jr_004_6E9B:
    inc  bc                                       ; $6E9B: $03
    nop                                           ; $6E9C: $00
    jr   nz, jr_004_6EA7                          ; $6E9D: $20 $08

    inc  b                                        ; $6E9F: $04
    rrca                                          ; $6EA0: $0F
    DB   $10                                      ; $6EA1: $10
    ld   [$0006], sp                              ; $6EA2: $08 $06 $00
    DB   $10                                      ; $6EA5: $10
    DB   $10                                      ; $6EA6: $10

jr_004_6EA7:
    rlca                                          ; $6EA7: $07
    nop                                           ; $6EA8: $00
    jr   jr_004_6EAB                              ; $6EA9: $18 $00

jr_004_6EAB:
    dec  d                                        ; $6EAB: $15
    nop                                           ; $6EAC: $00
    jr   jr_004_6EB7                              ; $6EAD: $18 $08

    ld   d, $00                                   ; $6EAF: $16 $00
    jr   jr_004_6EC3                              ; $6EB1: $18 $10

    rla                                           ; $6EB3: $17
    nop                                           ; $6EB4: $00
    jr   jr_004_6ECF                              ; $6EB5: $18 $18

jr_004_6EB7:
    jr   jr_004_6EB9                              ; $6EB7: $18 $00

jr_004_6EB9:
    jr   nz, jr_004_6EBB                          ; $6EB9: $20 $00

jr_004_6EBB:
    ld   [$2000], sp                              ; $6EBB: $08 $00 $20
    ld   [$0009], sp                              ; $6EBE: $08 $09 $00
    jr   nz, jr_004_6ED3                          ; $6EC1: $20 $10

jr_004_6EC3:
    ld   a, [bc]                                  ; $6EC3: $0A
    nop                                           ; $6EC4: $00
    jr   nz, jr_004_6EDF                          ; $6EC5: $20 $18

    add  hl, de                                   ; $6EC7: $19
    rrca                                          ; $6EC8: $0F
    DB   $10                                      ; $6EC9: $10
    ld   [$0006], sp                              ; $6ECA: $08 $06 $00
    DB   $10                                      ; $6ECD: $10
    DB   $10                                      ; $6ECE: $10

jr_004_6ECF:
    rlca                                          ; $6ECF: $07
    nop                                           ; $6ED0: $00
    jr   jr_004_6ED3                              ; $6ED1: $18 $00

jr_004_6ED3:
    dec  d                                        ; $6ED3: $15
    nop                                           ; $6ED4: $00
    jr   jr_004_6EDF                              ; $6ED5: $18 $08

    ld   d, $00                                   ; $6ED7: $16 $00
    jr   @+$12                                    ; $6ED9: $18 $10

    rla                                           ; $6EDB: $17
    nop                                           ; $6EDC: $00
    jr   jr_004_6EF7                              ; $6EDD: $18 $18

jr_004_6EDF:
    jr   jr_004_6EE1                              ; $6EDF: $18 $00

jr_004_6EE1:
    jr   jr_004_6F03                              ; $6EE1: $18 $20

    dec  b                                        ; $6EE3: $05
    nop                                           ; $6EE4: $00
    jr   nz, jr_004_6EE7                          ; $6EE5: $20 $00

jr_004_6EE7:
    ld   [$2000], sp                              ; $6EE7: $08 $00 $20
    ld   [$0009], sp                              ; $6EEA: $08 $09 $00
    jr   nz, jr_004_6EFF                          ; $6EED: $20 $10

    ld   a, [bc]                                  ; $6EEF: $0A
    nop                                           ; $6EF0: $00
    jr   nz, jr_004_6F0B                          ; $6EF1: $20 $18

    dec  bc                                       ; $6EF3: $0B
    nop                                           ; $6EF4: $00
    jr   nz, jr_004_6F17                          ; $6EF5: $20 $20

jr_004_6EF7:
    add  hl, de                                   ; $6EF7: $19
    rrca                                          ; $6EF8: $0F
    add  l                                        ; $6EF9: $85
    ld   l, [hl]                                  ; $6EFA: $6E
    and  c                                        ; $6EFB: $A1
    ld   l, [hl]                                  ; $6EFC: $6E
    ret                                           ; $6EFD: $C9


    ld   l, [hl]                                  ; $6EFE: $6E

jr_004_6EFF:
    jr   jr_004_6F09                              ; $6EFF: $18 $08

    ld   b, c                                     ; $6F01: $41
    nop                                           ; $6F02: $00

jr_004_6F03:
    jr   jr_004_6F15                              ; $6F03: $18 $10

    ld   b, d                                     ; $6F05: $42
    nop                                           ; $6F06: $00
    jr   nz, jr_004_6F11                          ; $6F07: $20 $08

jr_004_6F09:
    ld   b, e                                     ; $6F09: $43
    nop                                           ; $6F0A: $00

jr_004_6F0B:
    jr   nz, jr_004_6F1D                          ; $6F0B: $20 $10

    ld   b, h                                     ; $6F0D: $44
    rrca                                          ; $6F0E: $0F
    jr   jr_004_6F19                              ; $6F0F: $18 $08

jr_004_6F11:
    ld   b, l                                     ; $6F11: $45
    nop                                           ; $6F12: $00
    jr   jr_004_6F25                              ; $6F13: $18 $10

jr_004_6F15:
    ld   b, [hl]                                  ; $6F15: $46
    nop                                           ; $6F16: $00

jr_004_6F17:
    jr   nz, jr_004_6F21                          ; $6F17: $20 $08

jr_004_6F19:
    ld   b, e                                     ; $6F19: $43
    nop                                           ; $6F1A: $00
    jr   nz, jr_004_6F2D                          ; $6F1B: $20 $10

jr_004_6F1D:
    ld   b, h                                     ; $6F1D: $44
    rrca                                          ; $6F1E: $0F
    rst  $38                                      ; $6F1F: $FF
    ld   l, [hl]                                  ; $6F20: $6E

jr_004_6F21:
    rrca                                          ; $6F21: $0F
    ld   l, a                                     ; $6F22: $6F
    jr   jr_004_6F2D                              ; $6F23: $18 $08

jr_004_6F25:
    ld   b, c                                     ; $6F25: $41
    nop                                           ; $6F26: $00
    jr   jr_004_6F39                              ; $6F27: $18 $10

    ld   b, d                                     ; $6F29: $42
    nop                                           ; $6F2A: $00
    jr   nz, jr_004_6F35                          ; $6F2B: $20 $08

jr_004_6F2D:
    ld   b, e                                     ; $6F2D: $43
    nop                                           ; $6F2E: $00
    jr   nz, jr_004_6F41                          ; $6F2F: $20 $10

    ld   b, h                                     ; $6F31: $44
    rrca                                          ; $6F32: $0F
    jr   jr_004_6F3E                              ; $6F33: $18 $09

jr_004_6F35:
    ld   b, c                                     ; $6F35: $41
    nop                                           ; $6F36: $00
    jr   jr_004_6F4A                              ; $6F37: $18 $11

jr_004_6F39:
    ld   b, d                                     ; $6F39: $42
    nop                                           ; $6F3A: $00
    jr   nz, jr_004_6F45                          ; $6F3B: $20 $08

    ld   b, e                                     ; $6F3D: $43

jr_004_6F3E:
    nop                                           ; $6F3E: $00
    jr   nz, jr_004_6F51                          ; $6F3F: $20 $10

jr_004_6F41:
    ld   b, h                                     ; $6F41: $44
    rrca                                          ; $6F42: $0F
    jr   jr_004_6F4E                              ; $6F43: $18 $09

jr_004_6F45:
    ld   b, c                                     ; $6F45: $41
    nop                                           ; $6F46: $00
    jr   jr_004_6F5A                              ; $6F47: $18 $11

    ld   b, d                                     ; $6F49: $42

jr_004_6F4A:
    nop                                           ; $6F4A: $00
    jr   nz, jr_004_6F4D                          ; $6F4B: $20 $00

jr_004_6F4D:
    ld   b, a                                     ; $6F4D: $47

jr_004_6F4E:
    nop                                           ; $6F4E: $00
    jr   nz, jr_004_6F59                          ; $6F4F: $20 $08

jr_004_6F51:
    ld   c, b                                     ; $6F51: $48
    nop                                           ; $6F52: $00
    jr   nz, @+$12                                ; $6F53: $20 $10

    ld   b, h                                     ; $6F55: $44
    rrca                                          ; $6F56: $0F
    inc  hl                                       ; $6F57: $23
    ld   l, a                                     ; $6F58: $6F

jr_004_6F59:
    inc  sp                                       ; $6F59: $33

jr_004_6F5A:
    ld   l, a                                     ; $6F5A: $6F
    ld   b, e                                     ; $6F5B: $43
    ld   l, a                                     ; $6F5C: $6F

Frame_004_6F5D:
    DB   $10, $08, $80, $0F

Frame_004_6F61:
    DB   $10, $08, $81, $0F

Frame_004_6F65:
    DB   $10, $08, $82, $0F

Frame_004_6F69:
    DB   $10, $08, $83, $0F

Frame_004_6F6D:
    DB   $10, $08, $84, $0F

Frame_004_6F71:
    DB   $10, $08, $82, $0F

Frame_004_6F75:
    DB   $10                                      ; $6F75: $10
    ld   [$0F97], sp                              ; $6F76: $08 $97 $0F

Frame_004_6F79:
    DB   $10, $08, $85, $0F

Frame_004_6F7D:
    DB   $10, $08, $9B, $0F

Frame_004_6F81:
    DB   $10                                      ; $6F81: $10
    ld   [$0F83], sp                              ; $6F82: $08 $83 $0F

ObjFrames_004_6F85:
    dw   Frame_004_6F5D
    dw   Frame_004_6F61
    dw   Frame_004_6F65
    dw   Frame_004_6F69
    dw   Frame_004_6F6D
    dw   Frame_004_6F71

    dw   Frame_004_6F75

    dw   Frame_004_6F79
    dw   Frame_004_6F7D

    dw   Frame_004_6F81

Frame_004_6F99:
    DB   $10, $08, $86, $0F

Frame_004_6F9D:
    DB   $10, $08, $8B, $0F

Frame_004_6FA1:
    DB   $10, $08, $96, $0F

Frame_004_6FA5:
    DB   $10, $08, $91, $0F

Frame_004_6FA9:
    DB   $10, $08, $82, $0F

Frame_004_6FAD:
    DB   $10, $08, $99, $0F

Frame_004_6FB1:
    DB   $10                                      ; $6FB1: $10
    ld   [$0F8E], sp                              ; $6FB2: $08 $8E $0F

Frame_004_6FB5:
    DB   $10, $08, $94, $0F

Frame_004_6FB9:
    DB   $10, $08, $89, $0F

Frame_004_6FBD:
    DB   $10                                      ; $6FBD: $10
    ld   [$0F8E], sp                              ; $6FBE: $08 $8E $0F

ObjFrames_004_6FC1:
    dw   Frame_004_6F99
    dw   Frame_004_6F9D
    dw   Frame_004_6FA1
    dw   Frame_004_6FA5
    dw   Frame_004_6FA9
    dw   Frame_004_6FAD

    dw   Frame_004_6FB1

    dw   Frame_004_6FB5
    dw   Frame_004_6FB9

    dw   Frame_004_6FBD

Frame_004_6FD5:
    DB   $10, $08, $87, $0F

Frame_004_6FD9:
    DB   $10, $08, $8C, $0F

Frame_004_6FDD:
    DB   $10, $08, $8E, $0F

Frame_004_6FE1:
    DB   $10, $08, $92, $0F

Frame_004_6FE5:
    DB   $10, $08, $93, $0F

Frame_004_6FE9:
    DB   $10, $08, $89, $0F

Frame_004_6FED:
    DB   $10                                      ; $6FED: $10
    ld   [$0F8C], sp                              ; $6FEE: $08 $8C $0F

Frame_004_6FF1:
    DB   $10, $08, $86, $0F

Frame_004_6FF5:
    DB   $10, $08, $9C, $0F

Frame_004_6FF9:
    DB   $10                                      ; $6FF9: $10
    ld   [$0F8A], sp                              ; $6FFA: $08 $8A $0F

ObjFrames_004_6FFD:
    dw   Frame_004_6FD5
    dw   Frame_004_6FD9
    dw   Frame_004_6FDD
    dw   Frame_004_6FE1
    dw   Frame_004_6FE5
    dw   Frame_004_6FE9

    dw   Frame_004_6FED

    dw   Frame_004_6FF1
    dw   Frame_004_6FF5

    dw   Frame_004_6FF9

Frame_004_7011:
    DB   $10, $08, $88, $0F

Frame_004_7015:
    DB   $10, $08, $89, $0F

Frame_004_7019:
    DB   $10, $08, $90, $0F

Frame_004_701D:
    DB   $10, $08, $92, $0F

Frame_004_7021:
    DB   $10, $08, $85, $0F

Frame_004_7025:
    DB   $10, $08, $89, $0F

Frame_004_7029:
    DB   $10                                      ; $7029: $10
    ld   [$0F89], sp                              ; $702A: $08 $89 $0F

Frame_004_702D:
    DB   $10, $08, $96, $0F

Frame_004_7031:
    DB   $10, $08, $97, $0F

Frame_004_7035:
    DB   $10                                      ; $7035: $10
    ld   [$0F8A], sp                              ; $7036: $08 $8A $0F

ObjFrames_004_7039:
    dw   Frame_004_7011
    dw   Frame_004_7015
    dw   Frame_004_7019
    dw   Frame_004_701D
    dw   Frame_004_7021
    dw   Frame_004_7025

    dw   Frame_004_7029

    dw   Frame_004_702D
    dw   Frame_004_7031

    dw   Frame_004_7035

Frame_004_704D:
    DB   $10, $08, $89, $0F

Frame_004_7051:
    DB   $10, $08, $81, $0F

Frame_004_7055:
    DB   $10, $08, $89, $0F

Frame_004_7059:
    DB   $10, $08, $88, $0F

Frame_004_705D:
    DB   $10, $08, $94, $0F

Frame_004_7061:
    DB   $10, $08, $87, $0F

Frame_004_7065:
    DB   $10                                      ; $7065: $10
    ld   [$0F95], sp                              ; $7066: $08 $95 $0F

Frame_004_7069:
    DB   $10, $08, $8B, $0F

Frame_004_706D:
    DB   $10, $08, $8E, $0F

Frame_004_7071:
    DB   $10                                      ; $7071: $10
    ld   [$0F9C], sp                              ; $7072: $08 $9C $0F

ObjFrames_004_7075:
    dw   Frame_004_704D
    dw   Frame_004_7051
    dw   Frame_004_7055
    dw   Frame_004_7059
    dw   Frame_004_705D
    dw   Frame_004_7061

    dw   Frame_004_7065

    dw   Frame_004_7069
    dw   Frame_004_706D

    dw   Frame_004_7071

Frame_004_7089:
    DB   $10, $08, $8A, $0F

Frame_004_708D:
    DB   $10, $08, $8D, $0F

Frame_004_7091:
    DB   $10, $08, $85, $0F

Frame_004_7095:
    DB   $10, $08, $89, $0F

Frame_004_7099:
    DB   $10, $08, $8C, $0F

Frame_004_709D:
    DB   $10, $08, $95, $0F

Frame_004_70A1:
    DB   $10                                      ; $70A1: $10
    ld   [$0F89], sp                              ; $70A2: $08 $89 $0F

Frame_004_70A5:
    DB   $10, $08, $86, $0F

Frame_004_70A9:
    DB   $10, $08, $8C, $0F

Frame_004_70AD:
    DB   $10                                      ; $70AD: $10
    ld   [$0F94], sp                              ; $70AE: $08 $94 $0F

ObjFrames_004_70B1:
    dw   Frame_004_7089
    dw   Frame_004_708D
    dw   Frame_004_7091
    dw   Frame_004_7095
    dw   Frame_004_7099
    dw   Frame_004_709D

    dw   Frame_004_70A1

    dw   Frame_004_70A5
    dw   Frame_004_70A9

    dw   Frame_004_70AD

Frame_004_70C5:
    DB   $10, $08, $8A, $0F

Frame_004_70C9:
    DB   $10, $08, $8B, $0F

Frame_004_70CD:
    DB   $10, $08, $88, $0F

Frame_004_70D1:
    DB   $10, $08, $7F, $0F

Frame_004_70D5:
    DB   $10, $08, $7F, $0F

Frame_004_70D9:
    DB   $10, $08, $89, $0F

Frame_004_70DD:
    DB   $10                                      ; $70DD: $10
    ld   [$0F98], sp                              ; $70DE: $08 $98 $0F

Frame_004_70E1:
    DB   $10, $08, $91, $0F

Frame_004_70E5:
    DB   $10, $08, $89, $0F

Frame_004_70E9:
    DB   $10                                      ; $70E9: $10
    ld   [$0F8D], sp                              ; $70EA: $08 $8D $0F

ObjFrames_004_70ED:
    dw   Frame_004_70C5
    dw   Frame_004_70C9
    dw   Frame_004_70CD
    dw   Frame_004_70D1
    dw   Frame_004_70D5
    dw   Frame_004_70D9

    dw   Frame_004_70DD

    dw   Frame_004_70E1
    dw   Frame_004_70E5

    dw   Frame_004_70E9



Frame_004_7101:
    DB   $10, $08, $7F, $0F

Frame_004_7105:
    DB   $10, $08, $8E, $0F

Frame_004_7109:
    DB   $10, $08, $89, $0F

Frame_004_710D:
    DB   $10, $08, $7F, $0F

Frame_004_7111:
    DB   $10, $08, $7F, $0F

Frame_004_7115:
    DB   $10, $08, $98, $0F

Frame_004_7119:
    DB   $10                                      ; $7119: $10
    ld   [$0F89], sp                              ; $711A: $08 $89 $0F

Frame_004_711D:
    DB   $10, $08, $89, $0F

Frame_004_7121:
    DB   $10, $08, $7F, $0F

Frame_004_7125:
    DB   $10                                      ; $7125: $10
    ld   [$0F87], sp                              ; $7126: $08 $87 $0F

ObjFrames_004_7129:
    dw   Frame_004_7101
    dw   Frame_004_7105
    dw   Frame_004_7109
    dw   Frame_004_710D
    dw   Frame_004_7111
    dw   Frame_004_7115

    dw   Frame_004_7119

    dw   Frame_004_711D
    dw   Frame_004_7121

    dw   Frame_004_7125

Frame_004_713D:
    DB   $10, $08, $7F, $0F

Frame_004_7141:
    DB   $10, $08, $88, $0F

Frame_004_7145:
    DB   $10, $08, $8E, $0F

Frame_004_7149:
    DB   $10, $08, $7F, $0F

Frame_004_714D:
    DB   $10, $08, $7F, $0F

Frame_004_7151:
    DB   $10, $08, $89, $0F

Frame_004_7155:
    DB   $10                                      ; $7155: $10
    ld   [$0F88], sp                              ; $7156: $08 $88 $0F

Frame_004_7159:
    DB   $10, $08, $7F, $0F

Frame_004_715D:
    DB   $10, $08, $7F, $0F

Frame_004_7161:
    DB   $10                                      ; $7161: $10
    ld   [$0F7F], sp                              ; $7162: $08 $7F $0F

ObjFrames_004_7165:
    dw   Frame_004_713D
    dw   Frame_004_7141
    dw   Frame_004_7145
    dw   Frame_004_7149
    dw   Frame_004_714D
    dw   Frame_004_7151

    dw   Frame_004_7155

    dw   Frame_004_7159
    dw   Frame_004_715D

    dw   Frame_004_7161

Frame_004_7179:
    DB   $10, $08, $7F, $0F

Frame_004_717D:
    DB   $10, $08, $7F, $0F

Frame_004_7181:
    DB   $10, $08, $8D, $0F

Frame_004_7185:
    DB   $10, $08, $7F, $0F

Frame_004_7189:
    DB   $10, $08, $7F, $0F

Frame_004_718D:
    DB   $10, $08, $88, $0F

Frame_004_7191:
    DB   $10                                      ; $7191: $10
    ld   [$0F7F], sp                              ; $7192: $08 $7F $0F

Frame_004_7195:
    DB   $10, $08, $7F, $0F

Frame_004_7199:
    DB   $10, $08, $7F, $0F

Frame_004_719D:
    DB   $10                                      ; $719D: $10
    ld   [$0F7F], sp                              ; $719E: $08 $7F $0F

ObjFrames_004_71A1:
    dw   Frame_004_7179
    dw   Frame_004_717D
    dw   Frame_004_7181
    dw   Frame_004_7185
    dw   Frame_004_7189
    dw   Frame_004_718D

    dw   Frame_004_7191

    dw   Frame_004_7195
    dw   Frame_004_7199

    dw   Frame_004_719D
    nop                                           ; $71B5: $00
    nop                                           ; $71B6: $00
    rra                                           ; $71B7: $1F
    nop                                           ; $71B8: $00
    nop                                           ; $71B9: $00
    ld   [$000D], sp                              ; $71BA: $08 $0D $00
    nop                                           ; $71BD: $00
    DB   $10                                      ; $71BE: $10
    ld   c, $10                                   ; $71BF: $0E $10
    nop                                           ; $71C1: $00
    jr   jr_004_71D3                              ; $71C2: $18 $0F

    stop                                          ; $71C4: $10 $00
    jr   nz, jr_004_71E7                          ; $71C6: $20 $1F

    jr   nz, jr_004_71D2                          ; $71C8: $20 $08

    nop                                           ; $71CA: $00
    dec  e                                        ; $71CB: $1D
    DB   $10                                      ; $71CC: $10
    ld   [$1D20], sp                              ; $71CD: $08 $20 $1D
    jr   nc, @+$12                                ; $71D0: $30 $10

jr_004_71D2:
    nop                                           ; $71D2: $00

jr_004_71D3:
    dec  e                                        ; $71D3: $1D
    nop                                           ; $71D4: $00
    DB   $10                                      ; $71D5: $10
    jr   nz, jr_004_71F5                          ; $71D6: $20 $1D

    jr   nz, jr_004_71F2                          ; $71D8: $20 $18

    nop                                           ; $71DA: $00
    rra                                           ; $71DB: $1F
    ld   d, b                                     ; $71DC: $50
    jr   jr_004_71E7                              ; $71DD: $18 $08

    ld   e, $40                                   ; $71DF: $1E $40
    jr   @+$12                                    ; $71E1: $18 $10

    ld   e, $50                                   ; $71E3: $1E $50
    jr   @+$1A                                    ; $71E5: $18 $18

jr_004_71E7:
    ld   e, $40                                   ; $71E7: $1E $40
    jr   jr_004_720B                              ; $71E9: $18 $20

    rra                                           ; $71EB: $1F
    ld   a, a                                     ; $71EC: $7F
    nop                                           ; $71ED: $00
    nop                                           ; $71EE: $00
    rra                                           ; $71EF: $1F
    stop                                          ; $71F0: $10 $00

jr_004_71F2:
    ld   [$100D], sp                              ; $71F2: $08 $0D $10

jr_004_71F5:
    nop                                           ; $71F5: $00
    DB   $10                                      ; $71F6: $10
    ld   c, $00                                   ; $71F7: $0E $00
    nop                                           ; $71F9: $00
    jr   jr_004_720B                              ; $71FA: $18 $0F

    stop                                          ; $71FC: $10 $00
    jr   nz, jr_004_721F                          ; $71FE: $20 $1F

    jr   nc, jr_004_720A                          ; $7200: $30 $08

    nop                                           ; $7202: $00
    dec  e                                        ; $7203: $1D
    nop                                           ; $7204: $00
    ld   [$1D20], sp                              ; $7205: $08 $20 $1D
    jr   nz, @+$12                                ; $7208: $20 $10

jr_004_720A:
    nop                                           ; $720A: $00

jr_004_720B:
    dec  e                                        ; $720B: $1D
    DB   $10                                      ; $720C: $10
    DB   $10                                      ; $720D: $10
    jr   nz, jr_004_722D                          ; $720E: $20 $1D

    jr   nc, jr_004_722A                          ; $7210: $30 $18

    nop                                           ; $7212: $00
    rra                                           ; $7213: $1F
    ld   b, b                                     ; $7214: $40
    jr   jr_004_721F                              ; $7215: $18 $08

    ld   e, $50                                   ; $7217: $1E $50
    jr   @+$12                                    ; $7219: $18 $10

    ld   e, $40                                   ; $721B: $1E $40
    jr   @+$1A                                    ; $721D: $18 $18

jr_004_721F:
    ld   e, $50                                   ; $721F: $1E $50
    jr   jr_004_7243                              ; $7221: $18 $20

    rra                                           ; $7223: $1F
    ld   l, a                                     ; $7224: $6F
    nop                                           ; $7225: $00
    nop                                           ; $7226: $00
    rra                                           ; $7227: $1F
    stop                                          ; $7228: $10 $00

jr_004_722A:
    ld   [$100D], sp                              ; $722A: $08 $0D $10

jr_004_722D:
    nop                                           ; $722D: $00
    DB   $10                                      ; $722E: $10
    ld   c, $10                                   ; $722F: $0E $10
    nop                                           ; $7231: $00
    jr   jr_004_7243                              ; $7232: $18 $0F

    nop                                           ; $7234: $00
    nop                                           ; $7235: $00
    jr   nz, jr_004_7257                          ; $7236: $20 $1F

    jr   nc, jr_004_7242                          ; $7238: $30 $08

    nop                                           ; $723A: $00
    dec  e                                        ; $723B: $1D
    DB   $10                                      ; $723C: $10
    ld   [$1D20], sp                              ; $723D: $08 $20 $1D
    jr   nc, @+$12                                ; $7240: $30 $10

jr_004_7242:
    nop                                           ; $7242: $00

jr_004_7243:
    dec  e                                        ; $7243: $1D
    DB   $10                                      ; $7244: $10
    DB   $10                                      ; $7245: $10
    jr   nz, jr_004_7265                          ; $7246: $20 $1D

    jr   nc, jr_004_7262                          ; $7248: $30 $18

    nop                                           ; $724A: $00
    rra                                           ; $724B: $1F
    ld   d, b                                     ; $724C: $50
    jr   jr_004_7257                              ; $724D: $18 $08

    ld   e, $50                                   ; $724F: $1E $50
    jr   jr_004_7263                              ; $7251: $18 $10

    ld   e, $50                                   ; $7253: $1E $50
    jr   jr_004_726F                              ; $7255: $18 $18

jr_004_7257:
    ld   e, $50                                   ; $7257: $1E $50
    jr   @+$22                                    ; $7259: $18 $20

    rra                                           ; $725B: $1F
    ld   a, a                                     ; $725C: $7F
    or   l                                        ; $725D: $B5
    ld   [hl], c                                  ; $725E: $71
    DB   $ED                                      ; $725F: $ED
    ld   [hl], c                                  ; $7260: $71
    dec  h                                        ; $7261: $25

jr_004_7262:
    ld   [hl], d                                  ; $7262: $72

jr_004_7263:
    dec  c                                        ; $7263: $0D
    inc  bc                                       ; $7264: $03

jr_004_7265:
    ld   [bc], a                                  ; $7265: $02
    DB   $10                                      ; $7266: $10
    dec  c                                        ; $7267: $0D
    inc  c                                        ; $7268: $0C
    ld   [bc], a                                  ; $7269: $02
    DB   $30, $15                                 ; $726A: data, not code

    inc  bc                                       ; $726C: $03
    ld   [bc], a                                  ; $726D: $02
    ld   d, b                                     ; $726E: $50

jr_004_726F:
    dec  d                                        ; $726F: $15
    inc  c                                        ; $7270: $0C
    ld   [bc], a                                  ; $7271: $02
    ld   a, a                                     ; $7272: $7F

Frame_004_7273:
    ld   c, $04                                   ; $7273: $0E $04
    ld   [bc], a                                  ; $7275: $02
    DB   $10                                      ; $7276: $10
    ld   c, $0B                                   ; $7277: $0E $0B
    ld   [bc], a                                  ; $7279: $02
    DB   $30, $14                                 ; $727A: data, not code

    inc  b                                        ; $727C: $04
    ld   [bc], a                                  ; $727D: $02
    ld   d, b                                     ; $727E: $50
    inc  d                                        ; $727F: $14
    dec  bc                                       ; $7280: $0B

jr_004_7281:
    ld   [bc], a                                  ; $7281: $02
    ld   a, a                                     ; $7282: $7F

ObjFrames_004_7283:
    dw   jr_004_7263
    dw   Frame_004_7273

Frame_004_7287:
    nop                                           ; $7287: $00
    nop                                           ; $7288: $00
    nop                                           ; $7289: $00
    stop                                          ; $728A: $10 $00
    ld   [$1003], sp                              ; $728C: $08 $03 $10
    nop                                           ; $728F: $00

jr_004_7290:
    DB   $10                                      ; $7290: $10
    inc  b                                        ; $7291: $04
    stop                                          ; $7292: $10 $00
    DB   $18, $04                                 ; $7294: data, not code

    stop                                          ; $7296: $10 $00
    jr   nz, @+$07                                ; $7298: $20 $05

jr_004_729A:
    stop                                          ; $729A: $10 $00
    DB   $28, $04                                 ; $729C: data, not code

    stop                                          ; $729E: $10 $00
    DB   $30, $06                                 ; $72A0: data, not code

jr_004_72A2:
    stop                                          ; $72A2: $10 $00
    DB   $38, $00                                 ; $72A4: data, not code

jr_004_72A6:
    rra                                           ; $72A6: $1F

ObjFrames_004_72A7:
    dw   Frame_004_7287

Frame_004_72A9:
    DB   $10                                      ; $72A9: $10
    ld   [$1F00], sp                              ; $72AA: $08 $00 $1F

ObjFrames_004_72AD:
    dw   Frame_004_72A9

Frame_004_72AF:
    DB   $10, $08, $10, $0F

Frame_004_72B3:
    DB   $10                                      ; $72B3: $10
    ld   [$0F11], sp                              ; $72B4: $08 $11 $0F

ObjFrames_004_72B7:
    dw   Frame_004_72AF

    dw   Frame_004_72B3

Frame_004_72BB:
    DB   $08, $10, $00, $10, $10, $08, $01, $10, $10, $10, $02, $1F

Frame_004_72C7:
    DB   $08, $10, $00, $10
    DB   $10, $08, $03, $10, $10, $10, $04, $1F

ObjFrames_004_72D3:
    dw   Frame_004_72BB
    dw   Frame_004_72C7

Frame_004_72D7:
    DB   $00, $08, $05, $10
    DB   $00, $10, $06, $10, $00, $18, $07, $10, $08, $06, $08, $10, $08, $0E, $09, $10
    DB   $08, $16, $0A, $10, $08, $1E, $0B, $10, $10, $06, $0C, $10, $10, $0E, $0D, $10
    DB   $10, $16, $0E, $10, $10, $1E, $0F, $10, $18, $08, $10, $10, $18, $10, $11, $10
    DB   $18, $18, $12, $10, $18, $20, $13, $1F

Frame_004_7313:
    DB   $00, $0D, $14, $10, $00, $15, $15, $10
    DB   $08, $08, $16, $10, $08, $10, $17, $10, $08, $18, $18, $10, $10, $08, $19, $10
    DB   $10, $10, $1A, $10, $10, $18, $1B, $10, $10, $20, $1C, $10, $18, $08, $1D, $10
    DB   $18, $10, $1E, $10, $18, $18, $1F, $10, $18, $20, $20, $1F

ObjFrames_004_7347:
    dw   Frame_004_72D7
    dw   Frame_004_7313

Frame_004_734B:
    DB   $00, $08, $21, $10, $08, $00, $22, $10, $08, $08, $23, $10, $08, $10, $24, $10
    DB   $00, $20, $21, $30, $08, $18, $24, $30, $08, $20, $23, $30, $08, $28, $22, $3F

Frame_004_736B:
    DB   $00, $00, $25, $10, $00, $08, $26, $10, $08, $08, $27, $10, $08, $10, $28, $10
    DB   $00, $20, $26, $30, $00, $28, $25, $30, $08, $18, $28, $30, $08, $20, $27, $3F

Frame_004_738B:
    DB   $03, $00, $29, $10, $00, $08, $2A, $10, $08, $08, $2B, $10, $08, $10, $2C, $10
    DB   $00, $20, $2A, $30, $03, $28, $29, $30, $08, $18, $2C, $30, $08, $20, $2B, $3F

ObjFrames_004_73AB:
    dw   Frame_004_734B
    dw   Frame_004_736B
    dw   Frame_004_738B

Frame_004_73B1:
    DB   $08, $08, $2D, $10, $08, $10, $2E, $10, $08, $18
    DB   $2F, $10, $10, $08, $30, $10, $10, $10, $31, $10, $10, $18, $32, $1F

Frame_004_73C9:
    DB   $08, $08
    DB   $33, $10, $08, $10, $34, $10, $08, $18, $35, $10, $10, $08, $36, $10, $10, $10
    DB   $37, $10, $10, $18, $38, $1F

ObjFrames_004_73E1:
    dw   Frame_004_73B1
    dw   Frame_004_73C9

    inc  bc                                       ; $73E5: $03
    nop                                           ; $73E6: $00
    add  hl, sp                                   ; $73E7: $39
    stop                                          ; $73E8: $10 $00
    ld   [$103A], sp                              ; $73EA: $08 $3A $10
    inc  bc                                       ; $73ED: $03
    DB   $10                                      ; $73EE: $10
    dec  sp                                       ; $73EF: $3B
    DB   $10                                      ; $73F0: $10
    inc  bc                                       ; $73F1: $03
    jr   @+$3E                                    ; $73F2: $18 $3C

    DB   $10                                      ; $73F4: $10
    dec  bc                                       ; $73F5: $0B
    nop                                           ; $73F6: $00
    dec  a                                        ; $73F7: $3D
    DB   $10                                      ; $73F8: $10
    ld   [$3E08], sp                              ; $73F9: $08 $08 $3E
    DB   $10                                      ; $73FC: $10
    dec  bc                                       ; $73FD: $0B
    DB   $10                                      ; $73FE: $10
    ccf                                           ; $73FF: $3F
    DB   $10                                      ; $7400: $10
    dec  bc                                       ; $7401: $0B
    jr   @+$42                                    ; $7402: $18 $40

    DB   $10                                      ; $7404: $10
    DB   $10                                      ; $7405: $10
    ld   [$1F41], sp                              ; $7406: $08 $41 $1F
    nop                                           ; $7409: $00
    ld   bc, $1042                                ; $740A: $01 $42 $10
    nop                                           ; $740D: $00
    add  hl, bc                                   ; $740E: $09
    ld   b, e                                     ; $740F: $43
    stop                                          ; $7410: $10 $00
    ld   de, $1044                                ; $7412: $11 $44 $10
    ld   [$4501], sp                              ; $7415: $08 $01 $45
    DB   $10                                      ; $7418: $10
    ld   [$4609], sp                              ; $7419: $08 $09 $46
    DB   $10                                      ; $741C: $10
    ld   [$4711], sp                              ; $741D: $08 $11 $47
    DB   $10                                      ; $7420: $10
    DB   $10                                      ; $7421: $10
    ld   b, $48                                   ; $7422: $06 $48
    DB   $10                                      ; $7424: $10
    DB   $10                                      ; $7425: $10
    ld   c, $49                                   ; $7426: $0E $49
    rra                                           ; $7428: $1F
    push hl                                       ; $7429: $E5
    ld   [hl], e                                  ; $742A: $73
    add  hl, bc                                   ; $742B: $09
    ld   [hl], h                                  ; $742C: $74

Frame_004_742D:
    DB   $08, $08, $02, $10, $08, $10, $03, $10, $08, $18, $00, $10, $10, $08, $04, $10
    DB   $10, $10, $05, $10, $10, $18, $01, $1F

Frame_004_7445:
    DB   $07, $08, $06, $10, $07, $10, $07, $10
    DB   $07, $18, $00, $10, $0F, $08, $08, $10, $0F, $10, $09, $10, $0F, $18, $01, $1F

Frame_004_745D:
    DB   $07, $10, $0A, $10, $07, $18, $00, $10, $0E, $08, $0B, $10, $0F, $10, $0C, $10
    DB   $0F, $18, $01, $1F

Frame_004_7471:
    DB   $07, $08, $06, $10, $07, $10, $07, $10, $07, $18, $00, $10
    DB   $0F, $08, $08, $10, $0F, $10, $09, $10, $0F, $18, $01, $1F

ObjFrames_004_7489:
    dw   Frame_004_742D
    dw   Frame_004_7445
    dw   Frame_004_745D
    dw   Frame_004_7471

Frame_004_7491:
    DB   $FF, $08, $0D, $10, $FF, $10, $0E, $10, $FF, $18, $0F, $10
    DB   $07, $02, $10, $10, $07, $0A, $11, $10, $07, $12, $12, $10, $07, $1A, $13, $10
    DB   $0F, $02, $14, $10, $0F, $0A, $15, $10, $0F, $12, $16, $10, $0F, $1A, $17, $10
    DB   $17, $00, $18, $10, $17, $08, $19, $10, $17, $10, $1A, $10, $17, $18, $1B, $10
    DB   $17, $20, $1C, $10, $1F, $00, $1D, $10, $1F, $08, $1E, $10, $1F, $10, $1F, $10
    DB   $1F, $18, $20, $10, $1F, $20, $21, $10, $27, $02, $22, $10, $27, $0A, $23, $10
    DB   $27, $12, $24, $10, $27, $1A, $25, $10, $0B, $FF, $4A, $1F

Frame_004_74F9:
    DB   $FF, $0F, $26, $10
    DB   $FF, $17, $27, $10, $07, $02, $28, $10, $07, $0A, $29, $10, $07, $12, $2A, $10
    DB   $07, $1A, $2B, $10, $0F, $02, $2C, $10, $0F, $0A, $2D, $10, $0F, $12, $2E, $10
    DB   $0F, $1A, $2F, $10, $17, $00, $18, $10, $17, $08, $30, $10, $17, $10, $31, $10
    DB   $17, $18, $32, $10, $17, $20, $33, $10, $1F, $00, $1D, $10, $1F, $08, $1E, $10
    DB   $1F, $10, $1F, $10, $1F, $18, $20, $10, $1F, $20, $21, $10, $27, $02, $22, $10
    DB   $27, $0A, $23, $10, $27, $12, $24, $10, $27, $1A, $25, $10, $0C, $FD, $4B, $1F

Frame_004_755D:
    DB   $08, $08, $34, $10, $08, $10, $35, $10, $08, $18, $36, $10, $10, $03, $37, $10
    DB   $10, $0B, $38, $10, $10, $13, $39, $10, $10, $1B, $3A, $10, $18, $00, $3B, $10
    DB   $18, $08, $3C, $10, $18, $10, $3D, $10, $18, $18, $3E, $10, $18, $20, $3F, $10
    DB   $20, $00, $40, $10, $20, $08, $41, $10, $20, $10, $42, $10, $20, $18, $43, $10
    DB   $20, $20, $44, $10, $28, $00, $45, $10, $28, $08, $46, $10, $28, $10, $47, $10
    DB   $28, $18, $48, $10, $28, $20, $49, $10, $0F, $F7, $4C, $10, $0F, $FF, $4D, $1F

ObjFrames_004_75BD:
    dw   Frame_004_7491
    dw   Frame_004_74F9
    dw   Frame_004_755D

Frame_004_75C3:
    DB   $00, $FC, $00, $10, $00, $08, $01, $10

Frame_004_75CB:
    DB   $00, $FC
    DB   $02, $10, $00, $08, $03, $1F

ObjFrames_004_75D3:
    dw   Frame_004_75C3
    dw   Frame_004_75CB

Frame_004_75D7:
    DB   $00, $00, $04, $00, $00, $08
    DB   $05, $00, $02, $10, $06, $00, $08, $00, $07, $00, $08, $08, $08, $00, $0A, $10
    DB   $09, $00, $10, $00, $0A, $00, $10, $08, $0B, $00

Frame_004_75F7:
    DB   $08, $00, $0E, $10, $08, $08
    DB   $0F, $10, $08, $10, $10, $10, $10, $00, $11, $10, $10, $08, $12, $1F

ObjFrames_004_760B:
    dw   Frame_004_75D7

    dw   Frame_004_75F7

Frame_004_760F:
    DB   $00, $00, $0C, $00, $00, $08, $0D, $0F

Frame_004_7617:
    nop                                           ; $7617: $00
    nop                                           ; $7618: $00
    inc  de                                       ; $7619: $13
    rra                                           ; $761A: $1F

ObjFrames_004_761B:
    dw   Frame_004_760F

    dw   Frame_004_7617

Frame_004_761F:
    DB   $10, $10, $00, $1F

Frame_004_7623:
    DB   $10, $10, $01, $1F

ObjFrames_004_7627:
    dw   Frame_004_761F
    dw   Frame_004_7623

Frame_004_762B:
    DB   $0B, $07, $02, $10
    DB   $10, $0D, $04, $1F

Frame_004_7633:
    DB   $0A, $10, $02, $10, $10, $10, $03, $1F

Frame_004_763B:
    DB   $0B, $19, $02, $30
    DB   $10, $13, $04, $3F

ObjFrames_004_7643:
    dw   Frame_004_762B
    dw   Frame_004_7633
    dw   Frame_004_763B

Frame_004_7649:
    DB   $10, $10, $00, $1F

Frame_004_764D:
    DB   $10, $10
    DB   $01, $1F

Frame_004_7651:
    DB   $10, $10, $02, $1F

Frame_004_7655:
    DB   $10, $10, $03, $1F

Frame_004_7659:
    DB   $10, $10, $04, $1F

Frame_004_765D:
    DB   $10, $10
    DB   $05, $1F

Frame_004_7661:
    DB   $10, $10, $06, $1F

Frame_004_7665:
    DB   $10, $10, $07, $1F

Frame_004_7669:
    DB   $10, $10, $08, $1F

Frame_004_766D:
    DB   $10, $10
    DB   $09, $1F

Frame_004_7671:
    DB   $10, $10, $0A, $1F

Frame_004_7675:
    DB   $10, $10, $0B, $1F

Frame_004_7679:
    DB   $10, $10, $0C, $1F

Frame_004_767D:
    DB   $10, $10
    DB   $0D, $1F

Frame_004_7681:
    DB   $10, $10, $0E, $1F

Frame_004_7685:
    DB   $10, $10, $0F, $1F

ObjFrames_004_7689:
    dw   Frame_004_7649
    dw   Frame_004_764D
    dw   Frame_004_7651
    dw   Frame_004_7655
    dw   Frame_004_7659
    dw   Frame_004_765D
    dw   Frame_004_7661
    dw   Frame_004_7665
    dw   Frame_004_7669
    dw   Frame_004_766D
    dw   Frame_004_7671
    dw   Frame_004_7675
    dw   Frame_004_7679
    dw   Frame_004_767D
    dw   Frame_004_7681
    dw   Frame_004_7685

Frame_004_76A9:
    DB   $01, $08, $10, $10, $00, $10
    DB   $11, $10, $00, $18, $12, $00, $01, $20, $13, $00, $09, $08, $14, $00, $08, $10
    DB   $15, $10, $08, $18, $16, $00, $09, $20, $17, $00, $11, $00, $18, $10, $11, $08
    DB   $19, $00, $10, $10, $1A, $00, $10, $18, $1B, $00, $19, $00, $1C, $10, $19, $08
    DB   $1D, $00, $18, $10, $1E, $00, $18, $18, $1F, $00, $18, $20, $20, $00, $21, $00
    DB   $21, $10, $21, $08, $22, $10, $20, $10, $23, $00, $20, $18, $24, $00, $20, $20
    DB   $25, $00, $09, $08, $28, $10, $08, $18, $29, $10, $10, $10, $2A, $10, $19, $08
    DB   $2B, $10, $20, $10, $2C, $10, $28, $10, $26, $00, $28, $18, $27, $0F

Frame_004_771D:
    DB   $01, $08
    DB   $10, $10, $00, $10, $11, $10, $00, $18, $12, $00, $01, $20, $13, $00, $09, $00
    DB   $2D, $00, $09, $08, $2E, $00, $08, $10, $15, $10, $08, $18, $16, $00, $09, $20
    DB   $17, $00, $11, $00, $18, $10, $11, $08, $2F, $00, $10, $10, $1A, $00, $10, $18
    DB   $30, $00, $10, $20, $31, $00, $19, $00, $1C, $10, $19, $08, $1D, $00, $18, $10
    DB   $1E, $00, $18, $18, $32, $00, $18, $20, $20, $00, $21, $00, $21, $10, $21, $08
    DB   $22, $10, $20, $10, $23, $00, $20, $18, $24, $00, $20, $20, $25, $00, $09, $08
    DB   $33, $10, $08, $18, $29, $10, $10, $10, $2A, $10, $19, $08, $2B, $10, $20, $10
    DB   $2C, $10, $28, $10, $26, $00, $28, $18, $27, $0F

Frame_004_7799:
    DB   $01, $08, $34, $00, $00, $10
    DB   $11, $10, $00, $18, $12, $00, $01, $20, $13, $00, $09, $00, $35, $00, $09, $08
    DB   $36, $00, $08, $10, $15, $10, $08, $18, $38, $00, $09, $20, $17, $00, $11, $00
    DB   $18, $10, $11, $08, $37, $00, $10, $10, $1A, $00, $10, $18, $39, $00, $10, $20
    DB   $3A, $00, $19, $00, $1C, $10, $19, $08, $1D, $00, $18, $10, $1E, $00, $18, $18
    DB   $3B, $00, $18, $20, $20, $00, $21, $00, $21, $10, $21, $08, $22, $10, $20, $10
    DB   $23, $00, $20, $18, $24, $00, $20, $20, $25, $00, $09, $08, $3C, $10, $08, $18
    DB   $3D, $10, $10, $10, $2A, $10, $19, $08, $2B, $10, $20, $10, $2C, $10, $28, $10
    DB   $26, $00, $28, $18, $27, $0F

ObjFrames_004_7815:
    dw   Frame_004_76A9
    dw   Frame_004_771D
    dw   Frame_004_7799

Frame_004_781B:
    DB   $00, $00, $3E, $10
    DB   $00, $08, $3F, $1F

Frame_004_7823:
    DB   $00, $00, $40, $10, $00, $08, $41, $1F

ObjFrames_004_782B:
    dw   Frame_004_781B
    dw   Frame_004_7823

Frame_004_782F:
    DB   $FF, $08, $04, $00, $FF, $14, $05, $00, $07, $00, $06, $00, $07, $08, $07, $00
    DB   $07, $10, $08, $00, $07, $18, $09, $00, $0F, $00, $0A, $00, $0F, $08, $0B, $00
    DB   $0F, $10, $0C, $00, $0F, $18, $0D, $00, $11, $08, $00, $00, $11, $10, $01, $00
    DB   $19, $08, $0E, $00, $19, $10, $0F, $0F

Frame_004_7867:
    DB   $00, $08, $04, $00, $00, $14, $05, $00
    DB   $08, $00, $06, $00, $08, $08, $07, $00, $08, $10, $08, $00, $08, $18, $09, $00
    DB   $10, $00, $0A, $00, $10, $08, $0B, $00, $10, $10, $0C, $00, $10, $18, $0D, $00
    DB   $11, $08, $02, $00, $11, $10, $03, $00, $19, $08, $10, $00, $19, $10, $11, $0F

Frame_004_789F:
    DB   $02, $08, $04, $00, $02, $14, $05, $00, $0A, $00, $06, $00, $0A, $08, $07, $00
    DB   $0A, $10, $08, $00, $0A, $18, $09, $00, $12, $00, $0A, $00, $12, $08, $0B, $00
    DB   $12, $10, $0C, $00, $12, $18, $0D, $00, $1A, $08, $12, $00, $1A, $10, $13, $0F

ObjFrames_004_78CF:
    dw   Frame_004_782F
    dw   Frame_004_7867
    dw   Frame_004_789F

Frame_004_78D5:
    DB   $03, $00, $18, $10, $00, $08, $19, $10, $00, $10
    DB   $1A, $10, $00, $18, $1B, $10, $00, $20, $1C, $10, $0B, $00, $1D, $10, $08, $08
    DB   $1E, $10, $08, $10, $1F, $10, $08, $18, $20, $10, $08, $20, $21, $10, $13, $00
    DB   $22, $10, $10, $08, $23, $10, $10, $10, $24, $10, $10, $18, $25, $10, $18, $08
    DB   $26, $10, $18, $10, $27, $10, $18, $18, $28, $10, $20, $0C, $29, $10, $F0, $16
    DB   $14, $10, $F8, $08, $15, $10, $F8, $10, $16, $10, $F8, $18, $17, $1F

Frame_004_792D:
    DB   $03, $00
    DB   $2E, $10, $00, $08, $2F, $10, $00, $10, $30, $10, $00, $18, $31, $10, $00, $20
    DB   $32, $10, $0B, $00, $33, $10, $08, $08, $1E, $10, $08, $10, $34, $10, $08, $18
    DB   $35, $10, $08, $20, $36, $10, $13, $00, $22, $10, $10, $08, $23, $10, $10, $10
    DB   $37, $10, $10, $18, $38, $10, $10, $20, $39, $10, $18, $08, $3A, $10, $18, $10
    DB   $3B, $10, $18, $18, $3C, $10, $20, $0C, $29, $10, $F0, $11, $2A, $10, $F0, $19
    DB   $2B, $10, $F8, $11, $2C, $10, $F8, $19, $2D, $1F

ObjFrames_004_7989:
    dw   Frame_004_78D5
    dw   Frame_004_792D

Frame_004_798D:
    DB   $08, $0B
    DB   $04, $10, $08, $13, $05, $10, $10, $0B, $00, $10, $10, $13, $01, $1F

Frame_004_799D:
    DB   $08, $0B
    DB   $04, $10, $08, $13, $05, $10, $10, $0B, $02, $10, $10, $13, $03, $1F

ObjFrames_004_79AD:
    dw   Frame_004_798D
    dw   Frame_004_799D

Frame_004_79B1:
    DB   $10, $10, $06, $10, $10, $18, $07, $1F

Frame_004_79B9:
    DB   $10, $10, $08, $10, $10, $18
    DB   $09, $1F

ObjFrames_004_79C1:
    dw   Frame_004_79B1
    dw   Frame_004_79B9

; $63B bytes of free space start at $79C5.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

