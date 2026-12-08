; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $01c", ROMX[$4000], BANK[$1c]

    ld   a, [$D2CE]                               ; $4000: $FA $CE $D2
    and  a                                        ; $4003: $A7
    ret  nz                                       ; $4004: $C0

    ld   a, [$D29D]                               ; $4005: $FA $9D $D2
    dec  a                                        ; $4008: $3D
    ld   [$D29D], a                               ; $4009: $EA $9D $D2
    jr   nz, jr_01C_402B                          ; $400C: $20 $1D

    ld   a, $05                                   ; $400E: $3E $05
    ld   [$D29D], a                               ; $4010: $EA $9D $D2
    ld   hl, $FFA1                                ; $4013: $21 $A1 $FF
    inc  [hl]                                     ; $4016: $34
    ld   a, [$D2C4]                               ; $4017: $FA $C4 $D2
    and  a                                        ; $401A: $A7
    jr   z, jr_01C_401E                           ; $401B: $28 $01

    dec  a                                        ; $401D: $3D

jr_01C_401E:
    ld   [$D2C4], a                               ; $401E: $EA $C4 $D2
    jr   nz, jr_01C_402B                          ; $4021: $20 $08

    ld   a, $48                                   ; $4023: $3E $48
    ld   [$D2C4], a                               ; $4025: $EA $C4 $D2
    ld   [$D2C3], a                               ; $4028: $EA $C3 $D2

jr_01C_402B:
    ret                                           ; $402B: $C9


    ld   a, [$D2CE]                               ; $402C: $FA $CE $D2
    and  a                                        ; $402F: $A7
    jr   z, jr_01C_404D                           ; $4030: $28 $1B

    ldh  a, [$FF81]                               ; $4032: $F0 $81
    and  a                                        ; $4034: $A7
    ret  z                                        ; $4035: $C8

    ld   a, $FF                                   ; $4036: $3E $FF
    ld   [$CFD1], a                               ; $4038: $EA $D1 $CF
    ld   a, $09                                   ; $403B: $3E $09
    ld   [$C0A0], a                               ; $403D: $EA $A0 $C0
    ld   a, $02                                   ; $4040: $3E $02
    ld   [$D2B8], a                               ; $4042: $EA $B8 $D2
    xor  a                                        ; $4045: $AF
    ld   [$D2CE], a                               ; $4046: $EA $CE $D2
    ld   [$D2D0], a                               ; $4049: $EA $D0 $D2
    ret                                           ; $404C: $C9


jr_01C_404D:
    ld   a, [$D29C]                               ; $404D: $FA $9C $D2
    rst  $28                                      ; $4050: $EF
    ld   e, e                                     ; $4051: $5B
    ld   b, b                                     ; $4052: $40
    sub  h                                        ; $4053: $94
    ld   b, b                                     ; $4054: $40
    jp   $D840                                    ; $4055: $C3 $40 $D8


    ld   b, c                                     ; $4058: $41
    inc  sp                                       ; $4059: $33
    ld   b, d                                     ; $405A: $42
    ld   a, $9B                                   ; $405B: $3E $9B
    ld   [$D29F], a                               ; $405D: $EA $9F $D2
    ld   a, $02                                   ; $4060: $3E $02
    ld   [$D2C0], a                               ; $4062: $EA $C0 $D2
    ld   hl, Credits                              ; $4065: $21 $31 $72
    ld   a, h                                     ; $4068: $7C
    ld   [$D2C1], a                               ; $4069: $EA $C1 $D2
    ld   a, l                                     ; $406C: $7D
    ld   [$D2C2], a                               ; $406D: $EA $C2 $D2
    ld   a, $02                                   ; $4070: $3E $02
    ld   [$D29C], a                               ; $4072: $EA $9C $D2
    ld   hl, $8A00                                ; $4075: $21 $00 $8A
    ld   a, h                                     ; $4078: $7C
    ld   [$D2C7], a                               ; $4079: $EA $C7 $D2
    ld   a, l                                     ; $407C: $7D
    ld   [$D2C8], a                               ; $407D: $EA $C8 $D2
    ld   a, [$D2D1]                               ; $4080: $FA $D1 $D2
    ld   [$D2C9], a                               ; $4083: $EA $C9 $D2
    ld   a, [$D2D2]                               ; $4086: $FA $D2 $D2
    ld   [$D2CA], a                               ; $4089: $EA $CA $D2
    xor  a                                        ; $408C: $AF
    ld   [$D2C6], a                               ; $408D: $EA $C6 $D2
    ld   [$D2CB], a                               ; $4090: $EA $CB $D2
    ret                                           ; $4093: $C9


    ld   a, [$D29F]                               ; $4094: $FA $9F $D2
    ld   h, a                                     ; $4097: $67
    ld   a, [$D2C0]                               ; $4098: $FA $C0 $D2
    ld   l, a                                     ; $409B: $6F
    ld   b, $03                                   ; $409C: $06 $03

jr_01C_409E:
    ld   a, $FF                                   ; $409E: $3E $FF
    ld   c, $10                                   ; $40A0: $0E $10

jr_01C_40A2:
    ld   [hl+], a                                 ; $40A2: $22
    dec  c                                        ; $40A3: $0D
    jr   nz, jr_01C_40A2                          ; $40A4: $20 $FC

    ld   d, $00                                   ; $40A6: $16 $00
    ld   e, $10                                   ; $40A8: $1E $10
    add  hl, de                                   ; $40AA: $19
    ld   a, h                                     ; $40AB: $7C
    cp   $9C                                      ; $40AC: $FE $9C
    jr   c, jr_01C_40B2                           ; $40AE: $38 $02

    ld   h, $98                                   ; $40B0: $26 $98

jr_01C_40B2:
    dec  b                                        ; $40B2: $05
    jr   nz, jr_01C_409E                          ; $40B3: $20 $E9

    ld   a, h                                     ; $40B5: $7C
    ld   [$D29F], a                               ; $40B6: $EA $9F $D2
    ld   a, l                                     ; $40B9: $7D
    ld   [$D2C0], a                               ; $40BA: $EA $C0 $D2
    ld   a, $04                                   ; $40BD: $3E $04
    ld   [$D29C], a                               ; $40BF: $EA $9C $D2
    ret                                           ; $40C2: $C9


    ld   a, [$D2CD]                               ; $40C3: $FA $CD $D2
    and  a                                        ; $40C6: $A7
    jr   nz, jr_01C_40FA                          ; $40C7: $20 $31

    ld   a, [$D2C1]                               ; $40C9: $FA $C1 $D2
    ld   d, a                                     ; $40CC: $57
    ld   a, [$D2C2]                               ; $40CD: $FA $C2 $D2
    ld   e, a                                     ; $40D0: $5F
    call ReadCreditsByte                          ; $40D1: $CD $E9 $1F
    ld   a, c                                     ; $40D4: $79
    cp   $02                                      ; $40D5: $FE $02
    jr   z, jr_01C_40EC                           ; $40D7: $28 $13

    cp   $03                                      ; $40D9: $FE $03
    jp   z, Jump_01C_41CD                         ; $40DB: $CA $CD $41

    inc  de                                       ; $40DE: $13
    ld   a, d                                     ; $40DF: $7A
    ld   [$D2C1], a                               ; $40E0: $EA $C1 $D2
    ld   a, e                                     ; $40E3: $7B
    ld   [$D2C2], a                               ; $40E4: $EA $C2 $D2
    ld   hl, $D29C                                ; $40E7: $21 $9C $D2
    inc  [hl]                                     ; $40EA: $34
    ret                                           ; $40EB: $C9


jr_01C_40EC:
    inc  de                                       ; $40EC: $13
    ld   a, d                                     ; $40ED: $7A
    ld   [$D2C1], a                               ; $40EE: $EA $C1 $D2
    ld   a, e                                     ; $40F1: $7B
    ld   [$D2C2], a                               ; $40F2: $EA $C2 $D2
    ld   a, $01                                   ; $40F5: $3E $01
    ld   [$D2CD], a                               ; $40F7: $EA $CD $D2

jr_01C_40FA:
    ld   a, [$D2C9]                               ; $40FA: $FA $C9 $D2
    ld   h, a                                     ; $40FD: $67
    ld   a, [$D2CA]                               ; $40FE: $FA $CA $D2
    ld   l, a                                     ; $4101: $6F
    ld   a, [$D2C7]                               ; $4102: $FA $C7 $D2
    ld   d, a                                     ; $4105: $57
    ld   a, [$D2C8]                               ; $4106: $FA $C8 $D2
    ld   e, a                                     ; $4109: $5F
    ld   a, [$D2C6]                               ; $410A: $FA $C6 $D2
    and  a                                        ; $410D: $A7
    jr   nz, jr_01C_416C                          ; $410E: $20 $5C

IF DEF(HACK)
    ; The name list can be in any bank (tools/credit_names.py): copy one tile
    ; through a bank-0 helper; carry = the end-of-row marker. Same size.
    call HackCreditNameTile_1C
    jr   c, jr_01C_4167
    jr   @ + 2 + 12
    ds   12, 0
ELSE
    ld   a, [hl]                                  ; $4110: $7E
    cp   $FF                                      ; $4111: $FE $FF
    jr   nz, jr_01C_411B                          ; $4113: $20 $06

    inc  hl                                       ; $4115: $23
    ld   a, [hl-]                                 ; $4116: $3A
    cp   $FF                                      ; $4117: $FE $FF
    jr   z, jr_01C_4167                           ; $4119: $28 $4C

jr_01C_411B:
    ld   c, $10                                   ; $411B: $0E $10

jr_01C_411D:
    ld   a, [hl+]                                 ; $411D: $2A
    ld   [de], a                                  ; $411E: $12
    inc  de                                       ; $411F: $13

Jump_01C_4120:
    dec  c                                        ; $4120: $0D
    jr   nz, jr_01C_411D                          ; $4121: $20 $FA
ENDC

    ld   a, h                                     ; $4123: $7C
    ld   [$D2C9], a                               ; $4124: $EA $C9 $D2
    ld   a, l                                     ; $4127: $7D
    ld   [$D2CA], a                               ; $4128: $EA $CA $D2
    ld   a, d                                     ; $412B: $7A
    ld   [$D2C7], a                               ; $412C: $EA $C7 $D2
    ld   a, e                                     ; $412F: $7B
    ld   [$D2C8], a                               ; $4130: $EA $C8 $D2
    ld   a, [$D2CC]                               ; $4133: $FA $CC $D2
    inc  a                                        ; $4136: $3C
    ld   [$D2CC], a                               ; $4137: $EA $CC $D2
    cp   $10                                      ; $413A: $FE $10
    jr   nz, jr_01C_4166                          ; $413C: $20 $28

    ld   a, [$D2CB]                               ; $413E: $FA $CB $D2
    and  a                                        ; $4141: $A7
    jr   z, jr_01C_4151                           ; $4142: $28 $0D

    ld   hl, $D29C                                ; $4144: $21 $9C $D2
    inc  [hl]                                     ; $4147: $34
    xor  a                                        ; $4148: $AF
    ld   [$D2CD], a                               ; $4149: $EA $CD $D2
    ld   [$D2CB], a                               ; $414C: $EA $CB $D2
    jr   jr_01C_4156                              ; $414F: $18 $05

jr_01C_4151:
    ld   a, $01                                   ; $4151: $3E $01
    ld   [$D2CB], a                               ; $4153: $EA $CB $D2

jr_01C_4156:
    xor  a                                        ; $4156: $AF
    ld   [$D2CC], a                               ; $4157: $EA $CC $D2
    ld   a, [$D2C7]                               ; $415A: $FA $C7 $D2
    cp   $8E                                      ; $415D: $FE $8E
    jr   nz, jr_01C_4166                          ; $415F: $20 $05

    ld   a, $8A                                   ; $4161: $3E $8A
    ld   [$D2C7], a                               ; $4163: $EA $C7 $D2

jr_01C_4166:
    ret                                           ; $4166: $C9


jr_01C_4167:
    ld   a, $01                                   ; $4167: $3E $01
    ld   [$D2C6], a                               ; $4169: $EA $C6 $D2

jr_01C_416C:
    ld   c, $10                                   ; $416C: $0E $10

jr_01C_416E:
    ld   a, $00                                   ; $416E: $3E $00
    ld   [de], a                                  ; $4170: $12
    inc  de                                       ; $4171: $13
    dec  c                                        ; $4172: $0D
    jr   nz, jr_01C_416E                          ; $4173: $20 $F9

    ld   a, d                                     ; $4175: $7A
    ld   [$D2C7], a                               ; $4176: $EA $C7 $D2
    ld   a, e                                     ; $4179: $7B
    ld   [$D2C8], a                               ; $417A: $EA $C8 $D2
    ld   a, [$D2CC]                               ; $417D: $FA $CC $D2
    inc  a                                        ; $4180: $3C
    ld   [$D2CC], a                               ; $4181: $EA $CC $D2
    cp   $10                                      ; $4184: $FE $10
    jr   nz, jr_01C_41CC                          ; $4186: $20 $44

    ld   a, [$D2CB]                               ; $4188: $FA $CB $D2
    and  a                                        ; $418B: $A7
    jr   z, jr_01C_419B                           ; $418C: $28 $0D

    ld   hl, $D29C                                ; $418E: $21 $9C $D2
    inc  [hl]                                     ; $4191: $34
    xor  a                                        ; $4192: $AF
    ld   [$D2CD], a                               ; $4193: $EA $CD $D2
    ld   [$D2CB], a                               ; $4196: $EA $CB $D2
    jr   jr_01C_41A0                              ; $4199: $18 $05

jr_01C_419B:
    ld   a, $01                                   ; $419B: $3E $01
    ld   [$D2CB], a                               ; $419D: $EA $CB $D2

jr_01C_41A0:
    ld   a, [$D2C7]                               ; $41A0: $FA $C7 $D2
    cp   $8E                                      ; $41A3: $FE $8E
    jr   nz, jr_01C_41AC                          ; $41A5: $20 $05

    ld   a, $8A                                   ; $41A7: $3E $8A
    ld   [$D2C7], a                               ; $41A9: $EA $C7 $D2

jr_01C_41AC:
    xor  a                                        ; $41AC: $AF
    ld   [$D2CC], a                               ; $41AD: $EA $CC $D2
    ld   [$D2C6], a                               ; $41B0: $EA $C6 $D2
    ld   a, [$D2C9]                               ; $41B3: $FA $C9 $D2
    ld   h, a                                     ; $41B6: $67
    ld   a, [$D2CA]                               ; $41B7: $FA $CA $D2
    ld   l, a                                     ; $41BA: $6F
    ld   de, $0010                                ; $41BB: $11 $10 $00
    jr   jr_01C_41C3                              ; $41BE: $18 $03

    ld   de, $0020                                ; $41C0: $11 $20 $00

jr_01C_41C3:
    add  hl, de                                   ; $41C3: $19
    ld   a, h                                     ; $41C4: $7C
    ld   [$D2C9], a                               ; $41C5: $EA $C9 $D2
    ld   a, l                                     ; $41C8: $7D
    ld   [$D2CA], a                               ; $41C9: $EA $CA $D2

jr_01C_41CC:
    ret                                           ; $41CC: $C9


Jump_01C_41CD:
    ld   a, $01                                   ; $41CD: $3E $01
    ld   [$D2CE], a                               ; $41CF: $EA $CE $D2
    ld   a, $04                                   ; $41D2: $3E $04
    ld   [$D29C], a                               ; $41D4: $EA $9C $D2
    ret                                           ; $41D7: $C9


    ld   a, [$D29F]                               ; $41D8: $FA $9F $D2
    ld   h, a                                     ; $41DB: $67
    ld   a, [$D2C0]                               ; $41DC: $FA $C0 $D2
    ld   l, a                                     ; $41DF: $6F
    ld   b, $01                                   ; $41E0: $06 $01

jr_01C_41E2:
    ld   a, [$D2C1]                               ; $41E2: $FA $C1 $D2
    ld   d, a                                     ; $41E5: $57
    ld   a, [$D2C2]                               ; $41E6: $FA $C2 $D2
    ld   e, a                                     ; $41E9: $5F
    call CopyCreditsRow                           ; $41EA: $CD $D0 $1F
    ld   a, d                                     ; $41ED: $7A
    ld   [$D2C1], a                               ; $41EE: $EA $C1 $D2
    ld   a, e                                     ; $41F1: $7B
    ld   [$D2C2], a                               ; $41F2: $EA $C2 $D2
    ld   d, $00                                   ; $41F5: $16 $00
    ld   e, $10                                   ; $41F7: $1E $10
    add  hl, de                                   ; $41F9: $19
    ld   a, h                                     ; $41FA: $7C
    cp   $9C                                      ; $41FB: $FE $9C
    jr   c, jr_01C_4201                           ; $41FD: $38 $02

    ld   h, $98                                   ; $41FF: $26 $98

jr_01C_4201:
    ld   a, [$D2C1]                               ; $4201: $FA $C1 $D2
    ld   d, a                                     ; $4204: $57
    ld   a, [$D2C2]                               ; $4205: $FA $C2 $D2
    ld   e, a                                     ; $4208: $5F
    call ReadCreditsByte                          ; $4209: $CD $E9 $1F
    ld   a, c                                     ; $420C: $79
    and  a                                        ; $420D: $A7
    jr   z, jr_01C_4215                           ; $420E: $28 $05

    dec  b                                        ; $4210: $05
    jr   nz, jr_01C_41E2                          ; $4211: $20 $CF

    jr   jr_01C_422A                              ; $4213: $18 $15

jr_01C_4215:
    inc  de                                       ; $4215: $13
    ld   a, d                                     ; $4216: $7A
    ld   [$D2C1], a                               ; $4217: $EA $C1 $D2
    ld   a, e                                     ; $421A: $7B
    ld   [$D2C2], a                               ; $421B: $EA $C2 $D2
    ld   a, h                                     ; $421E: $7C
    cp   $9C                                      ; $421F: $FE $9C
    jr   c, jr_01C_4225                           ; $4221: $38 $02

    ld   h, $98                                   ; $4223: $26 $98

jr_01C_4225:
    ld   a, $01                                   ; $4225: $3E $01
    ld   [$D29C], a                               ; $4227: $EA $9C $D2

jr_01C_422A:
    ld   a, h                                     ; $422A: $7C
    ld   [$D29F], a                               ; $422B: $EA $9F $D2
    ld   a, l                                     ; $422E: $7D
    ld   [$D2C0], a                               ; $422F: $EA $C0 $D2
    ret                                           ; $4232: $C9


    ld   a, [$D2C3]                               ; $4233: $FA $C3 $D2
    and  a                                        ; $4236: $A7
    jr   nz, jr_01C_423A                          ; $4237: $20 $01

    ret                                           ; $4239: $C9


jr_01C_423A:
    xor  a                                        ; $423A: $AF
    ld   [$D2C3], a                               ; $423B: $EA $C3 $D2
    ld   a, $02                                   ; $423E: $3E $02

jr_01C_4240:
    ld   [$D29C], a                               ; $4240: $EA $9C $D2
    ret                                           ; $4243: $C9



; $4244: the Japanese staff names in katakana (credits under the result window, mode 13), see tools/credit_names.py.
    asset CreditNamesKatakana, "gfx/rle/names_katakana.bin", $2680, $1C, $0F


; RLE, bitplanes separated, unpacks to $0100 bytes
    asset Gfx_1C_68C4, "gfx/rle/gfx_1C_68C4.rle", $00E9, $19


; RLE, bitplanes separated, unpacks to $0100 bytes
    asset Gfx_1C_69AD, "gfx/rle/gfx_1C_69AD.rle", $00B1, $19


; RLE, bitplanes separated, unpacks to $0600 bytes
    asset Gfx_1C_6A5E, "gfx/rle/gfx_1C_6A5E.rle", $0591, $19


; RLE, unpacks to $023A bytes
    asset Tilemap_1C_6FEF, "gfx/rle/tilemap_1C_6FEF.rle", $0093, $19

; $F7E bytes of free space start at $7082.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

