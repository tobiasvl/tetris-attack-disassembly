; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $01f", ROMX[$4000], BANK[$1f]

Call_01F_4000:
    ld   a, [$D270]                               ; $4000: $FA $70 $D2
    rst  $28                                      ; $4003: $EF

    dw   Jump_01F_4066                            ; $4004
    dw   Jump_01F_4134                            ; $4006
    dw   Jump_01F_4164                            ; $4008
    dw   Jump_01F_4187                            ; $400A
    dw   Jump_01F_41CB                            ; $400C
    dw   Jump_01F_421A                            ; $400E
    dw   Jump_01F_4287                            ; $4010
    dw   Jump_01F_42D5                            ; $4012
    dw   Jump_01F_4353                            ; $4014
    dw   Jump_01F_4385                            ; $4016
    dw   Jump_01F_43F7                            ; $4018
    dw   Jump_01F_445A                            ; $401A
    dw   Jump_01F_448A                            ; $401C
    dw   Jump_01F_450C                            ; $401E
    dw   Jump_01F_453C                            ; $4020
    dw   Jump_01F_45BF                            ; $4022
    dw   Jump_01F_45F5                            ; $4024
    dw   Jump_01F_46B6                            ; $4026
    dw   Jump_01F_46E9                            ; $4028
    dw   Jump_01F_475B                            ; $402A
    dw   Jump_01F_479A                            ; $402C
    dw   Jump_01F_47F7                            ; $402E
    dw   Jump_01F_4839                            ; $4030
    dw   Jump_01F_4880                            ; $4032
    dw   Jump_01F_48DB                            ; $4034
    dw   Jump_01F_4946                            ; $4036
    dw   Jump_01F_4981                            ; $4038

    dw   Jump_01F_49AE                            ; $403A
    dw   Jump_01F_4A03                            ; $403C
    dw   Jump_01F_4A33                            ; $403E
    dw   Jump_01F_4A5F                            ; $4040
    dw   Jump_01F_4A95                            ; $4042
    dw   Jump_01F_4AC8                            ; $4044
    dw   Jump_01F_4B37                            ; $4046
    dw   Jump_01F_4B6A                            ; $4048
    dw   Jump_01F_4B8D                            ; $404A
    dw   Jump_01F_4BBE                            ; $404C
    dw   Jump_01F_4C2F                            ; $404E
    dw   Jump_01F_4C3D                            ; $4050
    dw   Jump_01F_4C3E                            ; $4052
    dw   Jump_01F_4C51                            ; $4054
    dw   Jump_01F_4CA8                            ; $4056
    dw   Jump_01F_4D07                            ; $4058
    dw   Jump_01F_4D58                            ; $405A
    dw   Call_01F_4D89                            ; $405C
    dw   Jump_01F_4DDD                            ; $405E
    dw   Jump_01F_4DEB                            ; $4060
    dw   Jump_01F_4DFB                            ; $4062
    dw   Jump_01F_4E22                            ; $4064

Jump_01F_4066:
    call Call_000_03E7                            ; $4066: $CD $E7 $03
    call Call_000_04EA                            ; $4069: $CD $EA $04
    call Call_000_03DC                            ; $406C: $CD $DC $03
    ldh  a, [rIE]                                 ; $406F: $F0 $FF
    set  1, a                                     ; $4071: $CB $CF
    ldh  [rIE], a                                 ; $4073: $E0 $FF
    ld   a, $4F                                   ; $4075: $3E $4F
    ldh  [rLYC], a                                ; $4077: $E0 $45
    ld   a, $40                                   ; $4079: $3E $40
    ldh  [rSTAT], a                               ; $407B: $E0 $41
    xor  a                                        ; $407D: $AF
    ld   [$D271], a                               ; $407E: $EA $71 $D2
    ld   [$D3FE], a                               ; $4081: $EA $FE $D3
    ldh  [$FFA1], a                               ; $4084: $E0 $A1
    ldh  [$FFA0], a                               ; $4086: $E0 $A0
    ldh  [rSCY], a                                ; $4088: $E0 $42
    ldh  [rSCX], a                                ; $408A: $E0 $43
    ld   [$D272], a                               ; $408C: $EA $72 $D2
    ld   [$D273], a                               ; $408F: $EA $73 $D2
    ld   [$D274], a                               ; $4092: $EA $74 $D2
    ld   [$D275], a                               ; $4095: $EA $75 $D2
    ld   [$D276], a                               ; $4098: $EA $76 $D2
    ld   [$D277], a                               ; $409B: $EA $77 $D2
    ld   [$D278], a                               ; $409E: $EA $78 $D2
    ld   [$D279], a                               ; $40A1: $EA $79 $D2
    ld   [$D27A], a                               ; $40A4: $EA $7A $D2
    ld   [$D27D], a                               ; $40A7: $EA $7D $D2
    ld   [$D282], a                               ; $40AA: $EA $82 $D2
    ld   [$D28A], a                               ; $40AD: $EA $8A $D2
    ld   [$D27F], a                               ; $40B0: $EA $7F $D2
    ld   [$D299], a                               ; $40B3: $EA $99 $D2
    ld   [$D2B4], a                               ; $40B6: $EA $B4 $D2
    ldh  [$FFA3], a                               ; $40B9: $E0 $A3
    ldh  [$FFA4], a                               ; $40BB: $E0 $A4
    ld   [$D283], a                               ; $40BD: $EA $83 $D2
    ld   [$D284], a                               ; $40C0: $EA $84 $D2
    ld   [$D285], a                               ; $40C3: $EA $85 $D2
    ld   [$D286], a                               ; $40C6: $EA $86 $D2
    ldh  [$FFA5], a                               ; $40C9: $E0 $A5
    ld   a, $01                                   ; $40CB: $3E $01
    ld   [$D2B8], a                               ; $40CD: $EA $B8 $D2
    ld   [$D2D4], a                               ; $40D0: $EA $D4 $D2
    ld   a, $FF                                   ; $40D3: $3E $FF
    ld   [$D368], a                               ; $40D5: $EA $68 $D3
    ld   [$D3E3], a                               ; $40D8: $EA $E3 $D3
    call Call_000_1500                            ; $40DB: $CD $00 $15
    call Call_000_185A                            ; $40DE: $CD $5A $18
    ld_hl_asset Tilemap_1F_6C5F                   ; $40E1: $21 $5F $6C
    ld   bc, $9800                                ; $40E4: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $40E7: $CD $3B $04
    ld   a, [$D2B7]                               ; $40EA: $FA $B7 $D2
    and  a                                        ; $40ED: $A7
    jr   z, jr_01F_40F2                           ; $40EE: $28 $02

    jr   jr_01F_40F6                              ; $40F0: $18 $04

jr_01F_40F2:
    ld   a, [$CFD3]                               ; $40F2: $FA $D3 $CF
    and  a                                        ; $40F5: $A7

jr_01F_40F6:
    ld   a, [$CF51]                               ; $40F6: $FA $51 $CF
    jr   z, jr_01F_40FC                           ; $40F9: $28 $01

    inc  a                                        ; $40FB: $3C

jr_01F_40FC:
    ld   [$D2B5], a                               ; $40FC: $EA $B5 $D2
    call Call_01F_5424                            ; $40FF: $CD $24 $54
    ld   de, Data_01F_64F3                        ; $4102: $11 $F3 $64
    call Call_000_04A4                            ; $4105: $CD $A4 $04
    ld   de, Data_01F_64AF                        ; $4108: $11 $AF $64
    call Call_000_04A4                            ; $410B: $CD $A4 $04
    ld   de, Data_01F_63F3                        ; $410E: $11 $F3 $63
    call Call_000_04A4                            ; $4111: $CD $A4 $04
    ld   hl, $D270                                ; $4114: $21 $70 $D2
    inc  [hl]                                     ; $4117: $34
    ld   a, $1D                                   ; $4118: $3E $1D
    ld   [$D368], a                               ; $411A: $EA $68 $D3

Jump_01F_411D:
    call Call_000_04D0                            ; $411D: $CD $D0 $04
    ld   a, $E4                                   ; $4120: $3E $E4
    ldh  [rBGP], a                                ; $4122: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $4124
    ld   a, $90                                   ; v1.1 $4126
    ldh  [$FF48], a                               ; v1.1 $4128
    ldh  [$FFAB], a                               ; v1.1 $412A
    ld   a, $D0                                   ; v1.1 $412C
    ldh  [$FF49], a                               ; v1.1 $412E
    ldh  [$FFAC], a                               ; v1.1 $4130
ELSE
    ld   a, $90                                   ; $4124: $3E $90
    ldh  [rOBP0], a                               ; $4126: $E0 $48
    ld   a, $D0                                   ; $4128: $3E $D0
    ldh  [rOBP1], a                               ; $412A: $E0 $49
ENDC

Jump_01F_412C:
    call Call_000_19E1                            ; $412C: $CD $E1 $19
    ld   a, $C7                                   ; $412F: $3E $C7
    ldh  [rLCDC], a                               ; $4131: $E0 $40
    ret                                           ; $4133: $C9


Jump_01F_4134:
    xor  a                                        ; $4134: $AF
    ldh  [$FFA5], a                               ; $4135: $E0 $A5
    ld   a, [$D2B4]                               ; $4137: $FA $B4 $D2
    and  a                                        ; $413A: $A7
    jr   z, jr_01F_414F                           ; $413B: $28 $12

    xor  a                                        ; $413D: $AF
    ld   [$D2B4], a                               ; $413E: $EA $B4 $D2
    ld   hl, $D270                                ; $4141: $21 $70 $D2
    inc  [hl]                                     ; $4144: $34
    ld   a, $3C                                   ; $4145: $3E $3C
    ld   [$D27F], a                               ; $4147: $EA $7F $D2
    ld   a, $2D                                   ; $414A: $3E $2D
    ld   [$D360], a                               ; $414C: $EA $60 $D3

jr_01F_414F:
    xor  a                                        ; $414F: $AF
    ldh  [$FFA3], a                               ; $4150: $E0 $A3
    ldh  [$FFA4], a                               ; $4152: $E0 $A4
    ld   de, Data_01F_64AF                        ; $4154: $11 $AF $64
    call Call_000_04A4                            ; $4157: $CD $A4 $04
    ld   de, Data_01F_63F3                        ; $415A: $11 $F3 $63
    call Call_000_04A4                            ; $415D: $CD $A4 $04
    call Call_000_04D0                            ; $4160: $CD $D0 $04
    ret                                           ; $4163: $C9


Jump_01F_4164:
    xor  a                                        ; $4164: $AF
    ldh  [$FFA5], a                               ; $4165: $E0 $A5
    ldh  [$FFA3], a                               ; $4167: $E0 $A3
    ldh  [$FFA4], a                               ; $4169: $E0 $A4
    ld   de, Data_01F_64BF                        ; $416B: $11 $BF $64
    call Call_000_04A4                            ; $416E: $CD $A4 $04
    ld   de, Data_01F_63F3                        ; $4171: $11 $F3 $63
    call Call_000_04A4                            ; $4174: $CD $A4 $04
    call Call_000_04D0                            ; $4177: $CD $D0 $04
    ld   a, [$D27F]                               ; $417A: $FA $7F $D2
    dec  a                                        ; $417D: $3D
    ld   [$D27F], a                               ; $417E: $EA $7F $D2
    ret  nz                                       ; $4181: $C0

    ld   hl, $D270                                ; $4182: $21 $70 $D2
    inc  [hl]                                     ; $4185: $34
    ret                                           ; $4186: $C9


Jump_01F_4187:
    xor  a                                        ; $4187: $AF
    ldh  [$FFA5], a                               ; $4188: $E0 $A5
    ld   hl, $D272                                ; $418A: $21 $72 $D2
    call Call_01F_56F9                            ; $418D: $CD $F9 $56
    ld   de, Data_01F_64F3                        ; $4190: $11 $F3 $64
    call Call_000_04A4                            ; $4193: $CD $A4 $04
    ld   a, [$D273]                               ; $4196: $FA $73 $D2
    cp   $46                                      ; $4199: $FE $46
    jr   nz, jr_01F_41A6                          ; $419B: $20 $09

    ld   a, $28                                   ; $419D: $3E $28
    ld   [$D27F], a                               ; $419F: $EA $7F $D2
    ld   hl, $D270                                ; $41A2: $21 $70 $D2
    inc  [hl]                                     ; $41A5: $34

jr_01F_41A6:
    ld   bc, Data_01F_6120                        ; $41A6: $01 $20 $61
    call Call_01F_5753                            ; $41A9: $CD $53 $57
    xor  a                                        ; $41AC: $AF
    ldh  [$FFA3], a                               ; $41AD: $E0 $A3
    ldh  [$FFA4], a                               ; $41AF: $E0 $A4
    ld   a, [$D273]                               ; $41B1: $FA $73 $D2
    cp   $54                                      ; $41B4: $FE $54
    ld   de, Data_01F_64AF                        ; $41B6: $11 $AF $64
    jr   c, jr_01F_41BE                           ; $41B9: $38 $03

    ld   de, Data_01F_6473                        ; $41BB: $11 $73 $64

jr_01F_41BE:
    call Call_000_04A4                            ; $41BE: $CD $A4 $04
    ld   de, Data_01F_63F3                        ; $41C1: $11 $F3 $63
    call Call_000_04A4                            ; $41C4: $CD $A4 $04
    call Call_000_04D0                            ; $41C7: $CD $D0 $04
    ret                                           ; $41CA: $C9


Jump_01F_41CB:
    xor  a                                        ; $41CB: $AF
    ldh  [$FFA5], a                               ; $41CC: $E0 $A5
    ld   a, [$D27F]                               ; $41CE: $FA $7F $D2
    dec  a                                        ; $41D1: $3D
    ld   [$D27F], a                               ; $41D2: $EA $7F $D2
    ld   de, Data_01F_6473                        ; $41D5: $11 $73 $64
    jr   nz, jr_01F_41F8                          ; $41D8: $20 $1E

    ld   hl, $D270                                ; $41DA: $21 $70 $D2
    inc  [hl]                                     ; $41DD: $34
    ld   a, $49                                   ; $41DE: $3E $49
    ld   [$D360], a                               ; $41E0: $EA $60 $D3
    ld   a, $0E                                   ; $41E3: $3E $0E
    ld   [$D29E], a                               ; $41E5: $EA $9E $D2
    ld   a, $FD                                   ; $41E8: $3E $FD
    ld   [$D289], a                               ; $41EA: $EA $89 $D2
    ld   a, $08                                   ; $41ED: $3E $08
    ld   [$D28B], a                               ; $41EF: $EA $8B $D2
    xor  a                                        ; $41F2: $AF
    ldh  [$FFA3], a                               ; $41F3: $E0 $A3
    call Call_01F_57E6                            ; $41F5: $CD $E6 $57

jr_01F_41F8:
    call Call_000_04A4                            ; $41F8: $CD $A4 $04
    ld   a, [$D272]                               ; $41FB: $FA $72 $D2
    ldh  [$FFA4], a                               ; $41FE: $E0 $A4
    ld   a, [$D273]                               ; $4200: $FA $73 $D2
    ldh  [$FFA3], a                               ; $4203: $E0 $A3
    ld   de, Data_01F_64F3                        ; $4205: $11 $F3 $64
    call Call_000_04A4                            ; $4208: $CD $A4 $04
    xor  a                                        ; $420B: $AF
    ldh  [$FFA4], a                               ; $420C: $E0 $A4
    ldh  [$FFA3], a                               ; $420E: $E0 $A3
    ld   de, Data_01F_63F3                        ; $4210: $11 $F3 $63
    call Call_000_04A4                            ; $4213: $CD $A4 $04
    call Call_000_04D0                            ; $4216: $CD $D0 $04
    ret                                           ; $4219: $C9


Jump_01F_421A:
    xor  a                                        ; $421A: $AF
    ldh  [$FFA5], a                               ; $421B: $E0 $A5
    ld   a, [$D28A]                               ; $421D: $FA $8A $D2
    and  a                                        ; $4220: $A7
    jr   nz, jr_01F_4228                          ; $4221: $20 $05

    call Call_01F_57E6                            ; $4223: $CD $E6 $57
    jr   jr_01F_4243                              ; $4226: $18 $1B

jr_01F_4228:
    ld   a, [$D29E]                               ; $4228: $FA $9E $D2
    dec  a                                        ; $422B: $3D
    ld   [$D29E], a                               ; $422C: $EA $9E $D2
    jr   nz, jr_01F_423B                          ; $422F: $20 $0A

    ld   a, $0E                                   ; $4231: $3E $0E
    ld   [$D29E], a                               ; $4233: $EA $9E $D2
    ld   a, $48                                   ; $4236: $3E $48
    ld   [$D360], a                               ; $4238: $EA $60 $D3

jr_01F_423B:
    xor  a                                        ; $423B: $AF
    ldh  [$FFA4], a                               ; $423C: $E0 $A4
    ldh  [$FFA3], a                               ; $423E: $E0 $A3
    call Call_01F_57B1                            ; $4240: $CD $B1 $57

jr_01F_4243:
    call Call_000_04A4                            ; $4243: $CD $A4 $04
    ld   hl, $D274                                ; $4246: $21 $74 $D2
    call Call_01F_56F9                            ; $4249: $CD $F9 $56
    ld   a, [$D275]                               ; $424C: $FA $75 $D2
    cp   $70                                      ; $424F: $FE $70
    jr   nz, jr_01F_425C                          ; $4251: $20 $09

    ld   hl, $D270                                ; $4253: $21 $70 $D2
    inc  [hl]                                     ; $4256: $34
    ld   a, $0B                                   ; $4257: $3E $0B
    ld   [$D27F], a                               ; $4259: $EA $7F $D2

jr_01F_425C:
    ld   de, Data_01F_63F3                        ; $425C: $11 $F3 $63
    call Call_000_04A4                            ; $425F: $CD $A4 $04
    ld   hl, $D272                                ; $4262: $21 $72 $D2
    ld   a, [$D27E]                               ; $4265: $FA $7E $D2
    xor  $01                                      ; $4268: $EE $01
    ld   [$D27E], a                               ; $426A: $EA $7E $D2
    call Call_01F_56F9                            ; $426D: $CD $F9 $56
    ld   a, [$D272]                               ; $4270: $FA $72 $D2
    ldh  [$FFA4], a                               ; $4273: $E0 $A4
    ld   a, [$D273]                               ; $4275: $FA $73 $D2
    ldh  [$FFA3], a                               ; $4278: $E0 $A3
    ld   de, Data_01F_64F3                        ; $427A: $11 $F3 $64
    call Call_000_04A4                            ; $427D: $CD $A4 $04
    ld   bc, Data_01F_6120                        ; $4280: $01 $20 $61
    call Call_01F_5753                            ; $4283: $CD $53 $57
    ret                                           ; $4286: $C9


Jump_01F_4287:
    ld   a, [$D29E]                               ; $4287: $FA $9E $D2
    dec  a                                        ; $428A: $3D
    ld   [$D29E], a                               ; $428B: $EA $9E $D2
    jr   nz, jr_01F_429A                          ; $428E: $20 $0A

    ld   a, $0E                                   ; $4290: $3E $0E
    ld   [$D29E], a                               ; $4292: $EA $9E $D2
    ld   a, $48                                   ; $4295: $3E $48
    ld   [$D360], a                               ; $4297: $EA $60 $D3

jr_01F_429A:
    xor  a                                        ; $429A: $AF
    ldh  [$FFA5], a                               ; $429B: $E0 $A5
    ldh  [$FFA4], a                               ; $429D: $E0 $A4
    ldh  [$FFA3], a                               ; $429F: $E0 $A3
    call Call_01F_57B1                            ; $42A1: $CD $B1 $57
    call Call_000_04A4                            ; $42A4: $CD $A4 $04
    ld   a, $FD                                   ; $42A7: $3E $FD
    ld   [$D289], a                               ; $42A9: $EA $89 $D2
    ld   a, $08                                   ; $42AC: $3E $08
    ld   [$D28B], a                               ; $42AE: $EA $8B $D2
    xor  a                                        ; $42B1: $AF
    ld   [$D28A], a                               ; $42B2: $EA $8A $D2
    ld   [$D282], a                               ; $42B5: $EA $82 $D2
    ld   [$D272], a                               ; $42B8: $EA $72 $D2
    ld   [$D273], a                               ; $42BB: $EA $73 $D2
    ldh  [$FFA4], a                               ; $42BE: $E0 $A4
    ldh  [$FFA3], a                               ; $42C0: $E0 $A3
    ld   de, Data_01F_6433                        ; $42C2: $11 $33 $64
    call Call_000_04A4                            ; $42C5: $CD $A4 $04
    ld   a, [$D27F]                               ; $42C8: $FA $7F $D2
    dec  a                                        ; $42CB: $3D
    ld   [$D27F], a                               ; $42CC: $EA $7F $D2
    ret  nz                                       ; $42CF: $C0

    ld   hl, $D270                                ; $42D0: $21 $70 $D2
    inc  [hl]                                     ; $42D3: $34
    ret                                           ; $42D4: $C9


Jump_01F_42D5:
    xor  a                                        ; $42D5: $AF
    ldh  [$FFA5], a                               ; $42D6: $E0 $A5
    ldh  [$FFA4], a                               ; $42D8: $E0 $A4
    ldh  [$FFA3], a                               ; $42DA: $E0 $A3
    ld   a, [$D276]                               ; $42DC: $FA $76 $D2
    and  a                                        ; $42DF: $A7
    jr   z, jr_01F_42FF                           ; $42E0: $28 $1D

    cp   $EA                                      ; $42E2: $FE $EA
    jr   nc, jr_01F_42FF                          ; $42E4: $30 $19

    ld   a, [$D29B]                               ; $42E6: $FA $9B $D2
    and  a                                        ; $42E9: $A7
    jr   nz, jr_01F_42F4                          ; $42EA: $20 $08

    ld   a, $49                                   ; $42EC: $3E $49
    ld   [$D360], a                               ; $42EE: $EA $60 $D3
    ld   [$D29B], a                               ; $42F1: $EA $9B $D2

jr_01F_42F4:
    xor  a                                        ; $42F4: $AF
    ldh  [$FFA3], a                               ; $42F5: $E0 $A3
    call Call_01F_57E6                            ; $42F7: $CD $E6 $57
    call Call_000_04A4                            ; $42FA: $CD $A4 $04
    jr   jr_01F_4318                              ; $42FD: $18 $19

jr_01F_42FF:
    call Call_01F_57B1                            ; $42FF: $CD $B1 $57
    call Call_000_04A4                            ; $4302: $CD $A4 $04
    ld   a, [$D29E]                               ; $4305: $FA $9E $D2
    dec  a                                        ; $4308: $3D
    ld   [$D29E], a                               ; $4309: $EA $9E $D2
    jr   nz, jr_01F_4318                          ; $430C: $20 $0A

    ld   a, $0E                                   ; $430E: $3E $0E
    ld   [$D29E], a                               ; $4310: $EA $9E $D2
    ld   a, $48                                   ; $4313: $3E $48
    ld   [$D360], a                               ; $4315: $EA $60 $D3

jr_01F_4318:
    ld   hl, $D276                                ; $4318: $21 $76 $D2
    call Call_01F_56F9                            ; $431B: $CD $F9 $56
    ld   a, [$D277]                               ; $431E: $FA $77 $D2
    cp   $60                                      ; $4321: $FE $60
    jr   nz, jr_01F_4335                          ; $4323: $20 $10

    ld   hl, $D270                                ; $4325: $21 $70 $D2
    inc  [hl]                                     ; $4328: $34
    ld   a, $0A                                   ; $4329: $3E $0A
    ld   [$D27F], a                               ; $432B: $EA $7F $D2
    xor  a                                        ; $432E: $AF
    ld   [$D29B], a                               ; $432F: $EA $9B $D2
    ld   [$D29E], a                               ; $4332: $EA $9E $D2

jr_01F_4335:
    ld   de, Data_01F_6433                        ; $4335: $11 $33 $64
    call Call_000_04A4                            ; $4338: $CD $A4 $04
    ld   hl, $D272                                ; $433B: $21 $72 $D2
    ld   a, [$D27E]                               ; $433E: $FA $7E $D2
    xor  $01                                      ; $4341: $EE $01
    ld   [$D27E], a                               ; $4343: $EA $7E $D2
    call Call_01F_56F9                            ; $4346: $CD $F9 $56
    ld   bc, Data_01F_6174                        ; $4349: $01 $74 $61
    call Call_01F_5753                            ; $434C: $CD $53 $57
    call Call_000_04D0                            ; $434F: $CD $D0 $04
    ret                                           ; $4352: $C9


Jump_01F_4353:
    xor  a                                        ; $4353: $AF
    ldh  [$FFA5], a                               ; $4354: $E0 $A5
    ldh  [$FFA4], a                               ; $4356: $E0 $A4
    ldh  [$FFA3], a                               ; $4358: $E0 $A3
    ld   de, Data_01F_6473                        ; $435A: $11 $73 $64
    call Call_000_04A4                            ; $435D: $CD $A4 $04
    ld   a, [$D276]                               ; $4360: $FA $76 $D2
    ldh  [$FFA4], a                               ; $4363: $E0 $A4
    ld   a, [$D277]                               ; $4365: $FA $77 $D2
    ldh  [$FFA3], a                               ; $4368: $E0 $A3
    ld   de, Data_01F_6433                        ; $436A: $11 $33 $64
    call Call_000_04A4                            ; $436D: $CD $A4 $04
    call Call_000_04D0                            ; $4370: $CD $D0 $04
    ld   a, [$D27F]                               ; $4373: $FA $7F $D2
    dec  a                                        ; $4376: $3D
    ld   [$D27F], a                               ; $4377: $EA $7F $D2
    ret  nz                                       ; $437A: $C0

    ld   hl, $D270                                ; $437B: $21 $70 $D2
    inc  [hl]                                     ; $437E: $34
    ld   a, $46                                   ; $437F: $3E $46
    ld   [$D27F], a                               ; $4381: $EA $7F $D2
    ret                                           ; $4384: $C9


Jump_01F_4385:
    xor  a                                        ; $4385: $AF
    ldh  [$FFA5], a                               ; $4386: $E0 $A5
    ldh  [$FFA4], a                               ; $4388: $E0 $A4
    ldh  [$FFA3], a                               ; $438A: $E0 $A3
    ld   de, Data_01F_64BF                        ; $438C: $11 $BF $64
    ld   a, [$D27F]                               ; $438F: $FA $7F $D2
    and  a                                        ; $4392: $A7
    jr   z, jr_01F_439E                           ; $4393: $28 $09

    dec  a                                        ; $4395: $3D
    ld   [$D27F], a                               ; $4396: $EA $7F $D2
    jr   z, jr_01F_439E                           ; $4399: $28 $03

    ld   de, Data_01F_64AF                        ; $439B: $11 $AF $64

jr_01F_439E:
    call Call_000_04A4                            ; $439E: $CD $A4 $04
    ld   a, [$D276]                               ; $43A1: $FA $76 $D2
    ldh  [$FFA4], a                               ; $43A4: $E0 $A4
    ld   a, [$D277]                               ; $43A6: $FA $77 $D2
    ldh  [$FFA3], a                               ; $43A9: $E0 $A3
    ld   de, Data_01F_6433                        ; $43AB: $11 $33 $64
    call Call_000_04A4                            ; $43AE: $CD $A4 $04
    call Call_000_04D0                            ; $43B1: $CD $D0 $04
    ld   a, [$D27F]                               ; $43B4: $FA $7F $D2
    and  a                                        ; $43B7: $A7
    ret  nz                                       ; $43B8: $C0

    ld   a, [$D29B]                               ; $43B9: $FA $9B $D2
    and  a                                        ; $43BC: $A7
    jr   nz, jr_01F_43CC                          ; $43BD: $20 $0D

    ld   a, $2D                                   ; $43BF: $3E $2D
    ld   [$D360], a                               ; $43C1: $EA $60 $D3
    ld   [$D29B], a                               ; $43C4: $EA $9B $D2
    ld   a, $01                                   ; $43C7: $3E $01
    ld   [$D2B6], a                               ; $43C9: $EA $B6 $D2

jr_01F_43CC:
    ld   a, [$D29A]                               ; $43CC: $FA $9A $D2
    and  a                                        ; $43CF: $A7
    jr   z, jr_01F_43E2                           ; $43D0: $28 $10

    ldh  a, [$FF81]                               ; $43D2: $F0 $81
    and  a                                        ; $43D4: $A7
    ret  z                                        ; $43D5: $C8

    xor  a                                        ; $43D6: $AF
    ld   [$D270], a                               ; $43D7: $EA $70 $D2
    ld   [$D29B], a                               ; $43DA: $EA $9B $D2
    ld   hl, $D2B5                                ; $43DD: $21 $B5 $D2
    inc  [hl]                                     ; $43E0: $34
    ret                                           ; $43E1: $C9


jr_01F_43E2:
    ld   a, [$D2B4]                               ; $43E2: $FA $B4 $D2
    and  a                                        ; $43E5: $A7
    ret  z                                        ; $43E6: $C8

    xor  a                                        ; $43E7: $AF
    ld   [$D2B4], a                               ; $43E8: $EA $B4 $D2
    ld   [$D270], a                               ; $43EB: $EA $70 $D2
    ld   [$D29B], a                               ; $43EE: $EA $9B $D2
    ld   a, $05                                   ; $43F1: $3E $05
    ld   [$D299], a                               ; $43F3: $EA $99 $D2
    ret                                           ; $43F6: $C9


Jump_01F_43F7:
    xor  a                                        ; $43F7: $AF
    ldh  [$FFA5], a                               ; $43F8: $E0 $A5
    ld   de, Data_01F_6627                        ; $43FA: $11 $27 $66
    ld   a, [$D27F]                               ; $43FD: $FA $7F $D2
    and  a                                        ; $4400: $A7
    jr   nz, jr_01F_4420                          ; $4401: $20 $1D

    ld   a, [$D2B4]                               ; $4403: $FA $B4 $D2
    and  a                                        ; $4406: $A7
    jr   z, jr_01F_4443                           ; $4407: $28 $3A

    xor  a                                        ; $4409: $AF
    ld   [$D2B4], a                               ; $440A: $EA $B4 $D2
    ld   a, $60                                   ; $440D: $3E $60
    ld   [$D27F], a                               ; $440F: $EA $7F $D2
    ld   a, [$D29B]                               ; $4412: $FA $9B $D2
    and  a                                        ; $4415: $A7
    jr   nz, jr_01F_4420                          ; $4416: $20 $08

    ld   a, $2D                                   ; $4418: $3E $2D
    ld   [$D360], a                               ; $441A: $EA $60 $D3
    ld   [$D29B], a                               ; $441D: $EA $9B $D2

jr_01F_4420:
    ld   de, Data_01F_65E3                        ; $4420: $11 $E3 $65
    ld   a, [$D27F]                               ; $4423: $FA $7F $D2
    dec  a                                        ; $4426: $3D
    ld   [$D27F], a                               ; $4427: $EA $7F $D2
    jr   z, jr_01F_4436                           ; $442A: $28 $0A

    cp   $31                                      ; $442C: $FE $31
    jr   nc, jr_01F_4443                          ; $442E: $30 $13

    ld   hl, $D275                                ; $4430: $21 $75 $D2
    inc  [hl]                                     ; $4433: $34
    jr   jr_01F_4443                              ; $4434: $18 $0D

jr_01F_4436:
    ld   hl, $D270                                ; $4436: $21 $70 $D2
    inc  [hl]                                     ; $4439: $34
    ld   a, $20                                   ; $443A: $3E $20
    ld   [$D27F], a                               ; $443C: $EA $7F $D2
    xor  a                                        ; $443F: $AF
    ld   a, [$D29B]                               ; $4440: $FA $9B $D2

jr_01F_4443:
    ld   a, [$D274]                               ; $4443: $FA $74 $D2
    ldh  [$FFA4], a                               ; $4446: $E0 $A4
    ld   a, [$D275]                               ; $4448: $FA $75 $D2
    ldh  [$FFA3], a                               ; $444B: $E0 $A3
    call Call_000_04A4                            ; $444D: $CD $A4 $04
    ld   de, Data_01F_650F                        ; $4450: $11 $0F $65
    call Call_000_04A4                            ; $4453: $CD $A4 $04
    call Call_000_04D0                            ; $4456: $CD $D0 $04
    ret                                           ; $4459: $C9


Jump_01F_445A:
    xor  a                                        ; $445A: $AF
    ldh  [$FFA5], a                               ; $445B: $E0 $A5
    ld   a, [$D274]                               ; $445D: $FA $74 $D2
    ldh  [$FFA4], a                               ; $4460: $E0 $A4
    ld   a, [$D275]                               ; $4462: $FA $75 $D2
    ldh  [$FFA3], a                               ; $4465: $E0 $A3
    ld   de, Data_01F_6627                        ; $4467: $11 $27 $66
    call Call_000_04A4                            ; $446A: $CD $A4 $04
    ld   de, Data_01F_6553                        ; $446D: $11 $53 $65
    call Call_000_04A4                            ; $4470: $CD $A4 $04
    call Call_000_04D0                            ; $4473: $CD $D0 $04
    ld   a, [$D27F]                               ; $4476: $FA $7F $D2
    dec  a                                        ; $4479: $3D
    ld   [$D27F], a                               ; $447A: $EA $7F $D2
    ret  nz                                       ; $447D: $C0

    ld   hl, $D270                                ; $447E: $21 $70 $D2
    inc  [hl]                                     ; $4481: $34
    xor  a                                        ; $4482: $AF
    ld   [$D27F], a                               ; $4483: $EA $7F $D2
    ld   [$D281], a                               ; $4486: $EA $81 $D2
    ret                                           ; $4489: $C9


Jump_01F_448A:
    xor  a                                        ; $448A: $AF
    ldh  [$FFA5], a                               ; $448B: $E0 $A5
    ld   a, [$D274]                               ; $448D: $FA $74 $D2
    ldh  [$FFA4], a                               ; $4490: $E0 $A4
    ld   a, [$D275]                               ; $4492: $FA $75 $D2
    ldh  [$FFA3], a                               ; $4495: $E0 $A3
    ld   a, [$D281]                               ; $4497: $FA $81 $D2
    ld   b, a                                     ; $449A: $47
    ld   a, [$D27F]                               ; $449B: $FA $7F $D2
    cp   b                                        ; $449E: $B8
    jr   c, jr_01F_44A9                           ; $449F: $38 $08

    ld   de, Data_01F_6627                        ; $44A1: $11 $27 $66
    call Call_000_04A4                            ; $44A4: $CD $A4 $04
    jr   jr_01F_44CB                              ; $44A7: $18 $22

jr_01F_44A9:
    ld   a, [$D27F]                               ; $44A9: $FA $7F $D2
    cp   $04                                      ; $44AC: $FE $04
    jr   c, jr_01F_44BB                           ; $44AE: $38 $0B

    xor  a                                        ; $44B0: $AF
    ldh  [$FFA4], a                               ; $44B1: $E0 $A4
    ldh  [$FFA3], a                               ; $44B3: $E0 $A3
    ld   de, Data_01F_65D3                        ; $44B5: $11 $D3 $65
    call Call_000_04A4                            ; $44B8: $CD $A4 $04

jr_01F_44BB:
    ld   a, [$D274]                               ; $44BB: $FA $74 $D2
    ldh  [$FFA4], a                               ; $44BE: $E0 $A4
    ld   a, [$D275]                               ; $44C0: $FA $75 $D2
    ldh  [$FFA3], a                               ; $44C3: $E0 $A3
    ld   de, Data_01F_63F3                        ; $44C5: $11 $F3 $63
    call Call_000_04A4                            ; $44C8: $CD $A4 $04

jr_01F_44CB:
    ld   a, [$D27F]                               ; $44CB: $FA $7F $D2
    inc  a                                        ; $44CE: $3C
    ld   [$D27F], a                               ; $44CF: $EA $7F $D2
    cp   $08                                      ; $44D2: $FE $08
    jr   nz, jr_01F_44F8                          ; $44D4: $20 $22

    xor  a                                        ; $44D6: $AF
    ld   [$D27F], a                               ; $44D7: $EA $7F $D2
    ld   a, [$D281]                               ; $44DA: $FA $81 $D2
    inc  a                                        ; $44DD: $3C
    ld   [$D281], a                               ; $44DE: $EA $81 $D2
    cp   $10                                      ; $44E1: $FE $10
    jr   nz, jr_01F_44F8                          ; $44E3: $20 $13

    xor  a                                        ; $44E5: $AF
    ld   [$D281], a                               ; $44E6: $EA $81 $D2
    ld   [$D27B], a                               ; $44E9: $EA $7B $D2
    ld   [$D27C], a                               ; $44EC: $EA $7C $D2
    ld   a, $40                                   ; $44EF: $3E $40
    ld   [$D27F], a                               ; $44F1: $EA $7F $D2
    ld   hl, $D270                                ; $44F4: $21 $70 $D2
    inc  [hl]                                     ; $44F7: $34

jr_01F_44F8:
    ld   a, [$D274]                               ; $44F8: $FA $74 $D2
    ldh  [$FFA4], a                               ; $44FB: $E0 $A4
    ld   a, [$D275]                               ; $44FD: $FA $75 $D2
    ldh  [$FFA3], a                               ; $4500: $E0 $A3
    ld   de, Data_01F_6553                        ; $4502: $11 $53 $65
    call Call_000_04A4                            ; $4505: $CD $A4 $04
    call Call_000_04D0                            ; $4508: $CD $D0 $04
    ret                                           ; $450B: $C9


Jump_01F_450C:
    xor  a                                        ; $450C: $AF
    ldh  [$FFA5], a                               ; $450D: $E0 $A5
    ldh  [$FFA4], a                               ; $450F: $E0 $A4
    ldh  [$FFA3], a                               ; $4511: $E0 $A3
    ldh  a, [$FFA9]                               ; $4513: $F0 $A9
    bit  3, a                                     ; $4515: $CB $5F
    jr   z, jr_01F_451E                           ; $4517: $28 $05

    ldh  a, [$FFA4]                               ; $4519: $F0 $A4
    dec  a                                        ; $451B: $3D
    ldh  [$FFA4], a                               ; $451C: $E0 $A4

jr_01F_451E:
    ld   de, Data_01F_65D3                        ; $451E: $11 $D3 $65
    call Call_000_04A4                            ; $4521: $CD $A4 $04
    call Call_01F_58AA                            ; $4524: $CD $AA $58
    call Call_000_04D0                            ; $4527: $CD $D0 $04
    ld   a, [$D27F]                               ; $452A: $FA $7F $D2
    dec  a                                        ; $452D: $3D
    ld   [$D27F], a                               ; $452E: $EA $7F $D2
    ret  nz                                       ; $4531: $C0

    ld   hl, $D270                                ; $4532: $21 $70 $D2
    inc  [hl]                                     ; $4535: $34
    ld   a, $4B                                   ; $4536: $3E $4B
    ld   [$D360], a                               ; $4538: $EA $60 $D3
    ret                                           ; $453B: $C9


Jump_01F_453C:
    xor  a                                        ; $453C: $AF
    ldh  [$FFA5], a                               ; $453D: $E0 $A5
    ldh  [$FFA4], a                               ; $453F: $E0 $A4
    ldh  [$FFA3], a                               ; $4541: $E0 $A3
    ld   hl, Data_01F_61CC                        ; $4543: $21 $CC $61
    ld   a, [$D27A]                               ; $4546: $FA $7A $D2
    ld   e, a                                     ; $4549: $5F
    ld   d, $00                                   ; $454A: $16 $00
    add  hl, de                                   ; $454C: $19
    ld   a, [hl]                                  ; $454D: $7E
    sub  $28                                      ; $454E: $D6 $28
    ldh  [$FFA4], a                               ; $4550: $E0 $A4
    ld   hl, Data_01F_624C                        ; $4552: $21 $4C $62
    add  hl, de                                   ; $4555: $19
    ld   a, [hl]                                  ; $4556: $7E
    sub  $88                                      ; $4557: $D6 $88
    ldh  [$FFA3], a                               ; $4559: $E0 $A3
    ldh  a, [$FFA9]                               ; $455B: $F0 $A9
    bit  0, a                                     ; $455D: $CB $47
    jr   z, jr_01F_457C                           ; $455F: $28 $1B

    ld   a, [$D27A]                               ; $4561: $FA $7A $D2
    inc  a                                        ; $4564: $3C
    ld   [$D27A], a                               ; $4565: $EA $7A $D2
    cp   $7C                                      ; $4568: $FE $7C
    jr   nz, jr_01F_457C                          ; $456A: $20 $10

    ld   hl, $D270                                ; $456C: $21 $70 $D2
    inc  [hl]                                     ; $456F: $34
    xor  a                                        ; $4570: $AF
    ld   [$D27D], a                               ; $4571: $EA $7D $D2
    ld   [$D27A], a                               ; $4574: $EA $7A $D2
    ld   a, $14                                   ; $4577: $3E $14
    ld   [$D27F], a                               ; $4579: $EA $7F $D2

jr_01F_457C:
    ld   a, [$D27A]                               ; $457C: $FA $7A $D2
    cp   $30                                      ; $457F: $FE $30
    jr   nc, jr_01F_4588                          ; $4581: $30 $05

    ld   de, Data_01F_65D3                        ; $4583: $11 $D3 $65
    jr   jr_01F_458B                              ; $4586: $18 $03

jr_01F_4588:
    ld   de, Data_01F_65D7                        ; $4588: $11 $D7 $65

jr_01F_458B:
    call Call_000_04A4                            ; $458B: $CD $A4 $04
    ld   hl, Data_01F_61C8                        ; $458E: $21 $C8 $61
    ld   a, [$D27A]                               ; $4591: $FA $7A $D2
    ld   e, a                                     ; $4594: $5F
    ld   d, $00                                   ; $4595: $16 $00
    add  hl, de                                   ; $4597: $19
    ld   a, [hl]                                  ; $4598: $7E
    sub  $28                                      ; $4599: $D6 $28
    ldh  [$FFA4], a                               ; $459B: $E0 $A4
    ld   hl, Data_01F_6248                        ; $459D: $21 $48 $62
    add  hl, de                                   ; $45A0: $19
    ld   a, [hl]                                  ; $45A1: $7E
    sub  $88                                      ; $45A2: $D6 $88
    ldh  [$FFA3], a                               ; $45A4: $E0 $A3
    ld   a, [$D27A]                               ; $45A6: $FA $7A $D2
    cp   $30                                      ; $45A9: $FE $30
    jr   nc, jr_01F_45B2                          ; $45AB: $30 $05

    ld   de, Data_01F_65DB                        ; $45AD: $11 $DB $65
    jr   jr_01F_45B5                              ; $45B0: $18 $03

jr_01F_45B2:
    ld   de, Data_01F_65DF                        ; $45B2: $11 $DF $65

jr_01F_45B5:
    call Call_000_04A4                            ; $45B5: $CD $A4 $04
    call Call_01F_58AA                            ; $45B8: $CD $AA $58
    call Call_000_04D0                            ; $45BB: $CD $D0 $04
    ret                                           ; $45BE: $C9


Jump_01F_45BF:
    xor  a                                        ; $45BF: $AF
    ldh  [$FFA5], a                               ; $45C0: $E0 $A5
    ld   a, $F4                                   ; $45C2: $3E $F4
    ldh  [$FFA4], a                               ; $45C4: $E0 $A4
    ld   a, $A0                                   ; $45C6: $3E $A0
    ldh  [$FFA3], a                               ; $45C8: $E0 $A3
    ld   de, Data_01F_65D7                        ; $45CA: $11 $D7 $65
    call Call_000_04A4                            ; $45CD: $CD $A4 $04
    call Call_01F_58AA                            ; $45D0: $CD $AA $58
    call Call_000_04D0                            ; $45D3: $CD $D0 $04
    ld   a, [$D27F]                               ; $45D6: $FA $7F $D2
    dec  a                                        ; $45D9: $3D
    ld   [$D27F], a                               ; $45DA: $EA $7F $D2
    ret  nz                                       ; $45DD: $C0

    ld   hl, $D270                                ; $45DE: $21 $70 $D2
    inc  [hl]                                     ; $45E1: $34
    ld   a, $07                                   ; $45E2: $3E $07
    ld   [$CFD1], a                               ; $45E4: $EA $D1 $CF
    ld   a, $09                                   ; $45E7: $3E $09
    ld   [$C0A0], a                               ; $45E9: $EA $A0 $C0
    ld   [$D2D4], a                               ; $45EC: $EA $D4 $D2
    ld   a, $01                                   ; $45EF: $3E $01
    ld   [$D2B8], a                               ; $45F1: $EA $B8 $D2
    ret                                           ; $45F4: $C9


Jump_01F_45F5:
    call Call_000_03E7                            ; $45F5: $CD $E7 $03
    ld   bc, $8300                                ; $45F8: $01 $00 $83
    ld   de, $8400                                ; $45FB: $11 $00 $84
    call Call_000_1929                            ; $45FE: $CD $29 $19
    ld   bc, $8600                                ; $4601: $01 $00 $86
    ld   de, $8800                                ; $4604: $11 $00 $88
    call Call_000_1957                            ; $4607: $CD $57 $19
    ld   bc, $9100                                ; $460A: $01 $00 $91
    ld   de, $9300                                ; $460D: $11 $00 $93
    call Call_000_1940                            ; $4610: $CD $40 $19
    ld   bc, $9300                                ; $4613: $01 $00 $93
    ld   de, $9400                                ; $4616: $11 $00 $94
    call Call_000_1C0C                            ; $4619: $CD $0C $1C
    ld   bc, $9400                                ; $461C: $01 $00 $94
    ld   de, $9500                                ; $461F: $11 $00 $95
    call Call_000_1C23                            ; $4622: $CD $23 $1C
    ld_hl_asset Tilemap_1F_6D35                   ; $4625: $21 $35 $6D
    ld   bc, $9800                                ; $4628: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $462B: $CD $3B $04
    ld   a, $FF                                   ; $462E: $3E $FF
    ld   [$D368], a                               ; $4630: $EA $68 $D3
    ld   [$D3E3], a                               ; $4633: $EA $E3 $D3
    call Call_000_1500                            ; $4636: $CD $00 $15
    ld   a, $7F                                   ; $4639: $3E $7F
    ld   [$9C42], a                               ; $463B: $EA $42 $9C
    ld   [$9C43], a                               ; $463E: $EA $43 $9C
    ld   [$9C44], a                               ; $4641: $EA $44 $9C
    ld   [$9C62], a                               ; $4644: $EA $62 $9C
    ld   [$9C63], a                               ; $4647: $EA $63 $9C
    ld   [$9C64], a                               ; $464A: $EA $64 $9C
    ld   [$9C82], a                               ; $464D: $EA $82 $9C
    ld   [$9C83], a                               ; $4650: $EA $83 $9C
    ld   [$9C84], a                               ; $4653: $EA $84 $9C
    ld   a, $06                                   ; $4656: $3E $06
    ld   [$9C16], a                               ; $4658: $EA $16 $9C
    ld   a, $07                                   ; $465B: $3E $07
    ld   [$9C17], a                               ; $465D: $EA $17 $9C
    ld   a, $08                                   ; $4660: $3E $08
    ld   [$9C18], a                               ; $4662: $EA $18 $9C
    ld   a, $1E                                   ; $4665: $3E $1E
    ld   [$D368], a                               ; $4667: $EA $68 $D3
    xor  a                                        ; $466A: $AF
    ldh  [$FFA5], a                               ; $466B: $E0 $A5
    ldh  [rSCY], a                                ; $466D: $E0 $42
    ldh  [rSCX], a                                ; $466F: $E0 $43
    ld   [$D2D4], a                               ; $4671: $EA $D4 $D2
    ld   a, $D0                                   ; $4674: $3E $D0
    ldh  [$FFA4], a                               ; $4676: $E0 $A4
    ld   [$D278], a                               ; $4678: $EA $78 $D2
    ld   a, $60                                   ; $467B: $3E $60
    ldh  [$FFA3], a                               ; $467D: $E0 $A3
    ld   [$D279], a                               ; $467F: $EA $79 $D2
    ld   de, Data_01F_6473                        ; $4682: $11 $73 $64
    call Call_000_04A4                            ; $4685: $CD $A4 $04
    xor  a                                        ; $4688: $AF
    ldh  [$FFA4], a                               ; $4689: $E0 $A4
    ldh  [$FFA3], a                               ; $468B: $E0 $A3
    ld   de, Data_01F_6673                        ; $468D: $11 $73 $66
    call Call_000_04A4                            ; $4690: $CD $A4 $04
    call Call_000_04D0                            ; $4693: $CD $D0 $04
    ld   a, $E4                                   ; $4696: $3E $E4
    ldh  [rBGP], a                                ; $4698: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $46A0
    ldh  [$FF48], a                               ; v1.1 $46A2
    ldh  [$FFAB], a                               ; v1.1 $46A4
    ld   a, $D0                                   ; v1.1 $46A6
    ldh  [$FF49], a                               ; v1.1 $46A8
    ldh  [$FFAC], a                               ; v1.1 $46AA
ELSE
    ldh  [rOBP0], a                               ; $469A: $E0 $48
    ld   a, $D0                                   ; $469C: $3E $D0
    ldh  [rOBP1], a                               ; $469E: $E0 $49
ENDC
    ld   a, $C7                                   ; $46A0: $3E $C7
    ldh  [rLCDC], a                               ; $46A2: $E0 $40
    ld   hl, $D270                                ; $46A4: $21 $70 $D2
    inc  [hl]                                     ; $46A7: $34
    ld   a, $0E                                   ; $46A8: $3E $0E
    ld   [$D29E], a                               ; $46AA: $EA $9E $D2
    ld   a, $01                                   ; $46AD: $3E $01
    ld   [$D2B8], a                               ; $46AF: $EA $B8 $D2
    ld   [$D2D4], a                               ; $46B2: $EA $D4 $D2
    ret                                           ; $46B5: $C9


Jump_01F_46B6:
    ld   a, [$D29E]                               ; $46B6: $FA $9E $D2
    dec  a                                        ; $46B9: $3D
    ld   [$D29E], a                               ; $46BA: $EA $9E $D2
    jr   nz, jr_01F_46C9                          ; $46BD: $20 $0A

    ld   a, $0E                                   ; $46BF: $3E $0E
    ld   [$D29E], a                               ; $46C1: $EA $9E $D2
    ld   a, $48                                   ; $46C4: $3E $48
    ld   [$D360], a                               ; $46C6: $EA $60 $D3

jr_01F_46C9:
    xor  a                                        ; $46C9: $AF
    ldh  [$FFA5], a                               ; $46CA: $E0 $A5
    ld   hl, $D278                                ; $46CC: $21 $78 $D2
    call Call_01F_5715                            ; $46CF: $CD $15 $57
    call Call_01F_57B1                            ; $46D2: $CD $B1 $57
    call Call_000_04A4                            ; $46D5: $CD $A4 $04
    call Call_01F_58C1                            ; $46D8: $CD $C1 $58
    call Call_000_04D0                            ; $46DB: $CD $D0 $04
    ld   a, [$D279]                               ; $46DE: $FA $79 $D2
    and  a                                        ; $46E1: $A7
    jr   nz, jr_01F_46E8                          ; $46E2: $20 $04

    ld   hl, $D270                                ; $46E4: $21 $70 $D2
    inc  [hl]                                     ; $46E7: $34

jr_01F_46E8:
    ret                                           ; $46E8: $C9


Jump_01F_46E9:
    ld   a, [$D29E]                               ; $46E9: $FA $9E $D2
    dec  a                                        ; $46EC: $3D
    ld   [$D29E], a                               ; $46ED: $EA $9E $D2
    jr   nz, jr_01F_46FC                          ; $46F0: $20 $0A

    ld   a, $0E                                   ; $46F2: $3E $0E
    ld   [$D29E], a                               ; $46F4: $EA $9E $D2
    ld   a, $48                                   ; $46F7: $3E $48
    ld   [$D360], a                               ; $46F9: $EA $60 $D3

jr_01F_46FC:
    xor  a                                        ; $46FC: $AF
    ldh  [$FFA5], a                               ; $46FD: $E0 $A5
    ldh  [$FFA4], a                               ; $46FF: $E0 $A4
    ldh  [$FFA3], a                               ; $4701: $E0 $A3
    call Call_01F_57B1                            ; $4703: $CD $B1 $57
    call Call_000_04A4                            ; $4706: $CD $A4 $04
    call Call_01F_58C1                            ; $4709: $CD $C1 $58
    call Call_000_04D0                            ; $470C: $CD $D0 $04
    ld   hl, $D278                                ; $470F: $21 $78 $D2
    call Call_01F_56F9                            ; $4712: $CD $F9 $56
    ld   a, [$D27E]                               ; $4715: $FA $7E $D2
    and  a                                        ; $4718: $A7
    jr   nz, jr_01F_4726                          ; $4719: $20 $0B

    ldh  a, [$FFA1]                               ; $471B: $F0 $A1
    inc  a                                        ; $471D: $3C
    ldh  [$FFA1], a                               ; $471E: $E0 $A1
    ldh  a, [$FFA0]                               ; $4720: $F0 $A0
    dec  a                                        ; $4722: $3D
    dec  a                                        ; $4723: $3D
    ldh  [$FFA0], a                               ; $4724: $E0 $A0

jr_01F_4726:
    ldh  a, [$FFA0]                               ; $4726: $F0 $A0
    cp   $40                                      ; $4728: $FE $40
    jr   nz, jr_01F_475A                          ; $472A: $20 $2E

    ld   a, [$D2B5]                               ; $472C: $FA $B5 $D2
    cp   $0A                                      ; $472F: $FE $0A
    jr   c, jr_01F_473F                           ; $4731: $38 $0C

    ld   a, $1B                                   ; $4733: $3E $1B
    ld   [$D270], a                               ; $4735: $EA $70 $D2
    ld   a, $20                                   ; $4738: $3E $20
    ld   [$D368], a                               ; $473A: $EA $68 $D3
    jr   jr_01F_474D                              ; $473D: $18 $0E

jr_01F_473F:
    ld   hl, $D270                                ; $473F: $21 $70 $D2
    inc  [hl]                                     ; $4742: $34
    ld   a, $4D                                   ; $4743: $3E $4D
    ld   [$D360], a                               ; $4745: $EA $60 $D3
    ld   a, $50                                   ; $4748: $3E $50
    ld   [$D27F], a                               ; $474A: $EA $7F $D2

jr_01F_474D:
    xor  a                                        ; $474D: $AF
    ld   [$D278], a                               ; $474E: $EA $78 $D2
    ld   [$D279], a                               ; $4751: $EA $79 $D2
    ld   [$D27E], a                               ; $4754: $EA $7E $D2
    ld   [$D29E], a                               ; $4757: $EA $9E $D2

jr_01F_475A:
    ret                                           ; $475A: $C9


Jump_01F_475B:
    xor  a                                        ; $475B: $AF
    ldh  [$FFA5], a                               ; $475C: $E0 $A5
    xor  a                                        ; $475E: $AF
    ldh  [$FFA4], a                               ; $475F: $E0 $A4
    ldh  [$FFA3], a                               ; $4761: $E0 $A3
    ld   de, Data_01F_67C3                        ; $4763: $11 $C3 $67
    call Call_000_04A4                            ; $4766: $CD $A4 $04
    ld   de, Data_01F_64CF                        ; $4769: $11 $CF $64
    call Call_000_04A4                            ; $476C: $CD $A4 $04
    ld   a, [$D2B5]                               ; $476F: $FA $B5 $D2
    cp   $09                                      ; $4772: $FE $09
    jr   c, jr_01F_477B                           ; $4774: $38 $05

    call Call_01F_586C                            ; $4776: $CD $6C $58
    jr   jr_01F_477E                              ; $4779: $18 $03

jr_01F_477B:
    call Call_01F_582E                            ; $477B: $CD $2E $58

jr_01F_477E:
    call Call_000_04A4                            ; $477E: $CD $A4 $04
    call Call_01F_58C1                            ; $4781: $CD $C1 $58
    call Call_000_04D0                            ; $4784: $CD $D0 $04
    ld   a, [$D27F]                               ; $4787: $FA $7F $D2
    dec  a                                        ; $478A: $3D
    ld   [$D27F], a                               ; $478B: $EA $7F $D2
    and  a                                        ; $478E: $A7
    ret  nz                                       ; $478F: $C0

    ld   hl, $D270                                ; $4790: $21 $70 $D2
    inc  [hl]                                     ; $4793: $34
    ld   a, $1B                                   ; $4794: $3E $1B
    ld   [$D368], a                               ; $4796: $EA $68 $D3
    ret                                           ; $4799: $C9


Jump_01F_479A:
    xor  a                                        ; $479A: $AF
    ldh  [$FFA5], a                               ; $479B: $E0 $A5
    ld   hl, $D27B                                ; $479D: $21 $7B $D2
    call Call_01F_56F9                            ; $47A0: $CD $F9 $56
    ld   a, [$D2B5]                               ; $47A3: $FA $B5 $D2
    cp   $09                                      ; $47A6: $FE $09
    jr   c, jr_01F_47AF                           ; $47A8: $38 $05

    call Call_01F_586C                            ; $47AA: $CD $6C $58
    jr   jr_01F_47B2                              ; $47AD: $18 $03

jr_01F_47AF:
    call Call_01F_582E                            ; $47AF: $CD $2E $58

jr_01F_47B2:
    call Call_000_04A4                            ; $47B2: $CD $A4 $04
    ld   a, [$D27E]                               ; $47B5: $FA $7E $D2
    and  a                                        ; $47B8: $A7
    jr   nz, jr_01F_47D5                          ; $47B9: $20 $1A

    ldh  a, [$FFA1]                               ; $47BB: $F0 $A1
    inc  a                                        ; $47BD: $3C
    ldh  [$FFA1], a                               ; $47BE: $E0 $A1
    ldh  a, [$FFA0]                               ; $47C0: $F0 $A0
    dec  a                                        ; $47C2: $3D
    dec  a                                        ; $47C3: $3D
    ldh  [$FFA0], a                               ; $47C4: $E0 $A0
    ld   a, [$D278]                               ; $47C6: $FA $78 $D2
    dec  a                                        ; $47C9: $3D
    ld   [$D278], a                               ; $47CA: $EA $78 $D2
    ld   a, [$D279]                               ; $47CD: $FA $79 $D2
    inc  a                                        ; $47D0: $3C
    inc  a                                        ; $47D1: $3C
    ld   [$D279], a                               ; $47D2: $EA $79 $D2

jr_01F_47D5:
    ld   a, [$D278]                               ; $47D5: $FA $78 $D2
    ldh  [$FFA4], a                               ; $47D8: $E0 $A4
    ld   a, [$D279]                               ; $47DA: $FA $79 $D2
    ldh  [$FFA3], a                               ; $47DD: $E0 $A3
    ld   de, Data_01F_6473                        ; $47DF: $11 $73 $64
    call Call_000_04A4                            ; $47E2: $CD $A4 $04
    call Call_01F_58C1                            ; $47E5: $CD $C1 $58
    call Call_000_04D0                            ; $47E8: $CD $D0 $04
    ld   a, [$D279]                               ; $47EB: $FA $79 $D2
    cp   $10                                      ; $47EE: $FE $10
    jr   nz, jr_01F_47F6                          ; $47F0: $20 $04

    ld   hl, $D270                                ; $47F2: $21 $70 $D2
    inc  [hl]                                     ; $47F5: $34

jr_01F_47F6:
    ret                                           ; $47F6: $C9


Jump_01F_47F7:
    xor  a                                        ; $47F7: $AF
    ldh  [$FFA5], a                               ; $47F8: $E0 $A5
    ld   a, [$D278]                               ; $47FA: $FA $78 $D2
    ldh  [$FFA4], a                               ; $47FD: $E0 $A4
    ld   a, [$D279]                               ; $47FF: $FA $79 $D2
    ldh  [$FFA3], a                               ; $4802: $E0 $A3
    ld   de, Data_01F_6473                        ; $4804: $11 $73 $64
    call Call_000_04A4                            ; $4807: $CD $A4 $04
    ld   hl, $D27B                                ; $480A: $21 $7B $D2
    call Call_01F_56F9                            ; $480D: $CD $F9 $56
    ld   a, [$D2B5]                               ; $4810: $FA $B5 $D2
    cp   $09                                      ; $4813: $FE $09
    jr   c, jr_01F_481C                           ; $4815: $38 $05

    call Call_01F_586C                            ; $4817: $CD $6C $58
    jr   jr_01F_481F                              ; $481A: $18 $03

jr_01F_481C:
    call Call_01F_582E                            ; $481C: $CD $2E $58

jr_01F_481F:
    call Call_000_04A4                            ; $481F: $CD $A4 $04
    call Call_01F_58C1                            ; $4822: $CD $C1 $58
    call Call_000_04D0                            ; $4825: $CD $D0 $04
    ld   a, [$D27C]                               ; $4828: $FA $7C $D2
    cp   $50                                      ; $482B: $FE $50
    jr   nz, jr_01F_4838                          ; $482D: $20 $09

    ld   hl, $D270                                ; $482F: $21 $70 $D2
    inc  [hl]                                     ; $4832: $34
    ld   a, $01                                   ; $4833: $3E $01
    ld   [$D2B6], a                               ; $4835: $EA $B6 $D2

jr_01F_4838:
    ret                                           ; $4838: $C9


Jump_01F_4839:
    xor  a                                        ; $4839: $AF
    ldh  [$FFA5], a                               ; $483A: $E0 $A5
    ld   a, [$D278]                               ; $483C: $FA $78 $D2
    ldh  [$FFA4], a                               ; $483F: $E0 $A4
    ld   a, [$D279]                               ; $4841: $FA $79 $D2
    ldh  [$FFA3], a                               ; $4844: $E0 $A3
    ld   de, Data_01F_6473                        ; $4846: $11 $73 $64
    call Call_000_04A4                            ; $4849: $CD $A4 $04
    ld   a, [$D27B]                               ; $484C: $FA $7B $D2
    ldh  [$FFA4], a                               ; $484F: $E0 $A4
    ld   a, [$D27C]                               ; $4851: $FA $7C $D2
    ldh  [$FFA3], a                               ; $4854: $E0 $A3
    ld   a, [$D2B5]                               ; $4856: $FA $B5 $D2
    cp   $09                                      ; $4859: $FE $09
    jr   c, jr_01F_4862                           ; $485B: $38 $05

    call Call_01F_586C                            ; $485D: $CD $6C $58
    jr   jr_01F_4865                              ; $4860: $18 $03

jr_01F_4862:
    call Call_01F_582E                            ; $4862: $CD $2E $58

jr_01F_4865:
    call Call_000_04A4                            ; $4865: $CD $A4 $04
    call Call_01F_58C1                            ; $4868: $CD $C1 $58
    call Call_000_04D0                            ; $486B: $CD $D0 $04
    ld   a, [$D2B4]                               ; $486E: $FA $B4 $D2
    and  a                                        ; $4871: $A7
    ret  z                                        ; $4872: $C8

    xor  a                                        ; $4873: $AF
    ld   [$D2B4], a                               ; $4874: $EA $B4 $D2
    ld   [$D270], a                               ; $4877: $EA $70 $D2
    ld   a, $05                                   ; $487A: $3E $05
    ld   [$D299], a                               ; $487C: $EA $99 $D2
    ret                                           ; $487F: $C9


Jump_01F_4880:
    xor  a                                        ; $4880: $AF
    ldh  [$FFA5], a                               ; $4881: $E0 $A5
    ld   a, [$D278]                               ; $4883: $FA $78 $D2
    ldh  [$FFA4], a                               ; $4886: $E0 $A4
    ld   a, [$D279]                               ; $4888: $FA $79 $D2
    ldh  [$FFA3], a                               ; $488B: $E0 $A3
    ld   de, Data_01F_6473                        ; $488D: $11 $73 $64
    call Call_000_04A4                            ; $4890: $CD $A4 $04
    ld   a, [$D27B]                               ; $4893: $FA $7B $D2
    ldh  [$FFA4], a                               ; $4896: $E0 $A4
    ld   a, [$D27C]                               ; $4898: $FA $7C $D2
    ldh  [$FFA3], a                               ; $489B: $E0 $A3
    ld   a, [$D2B5]                               ; $489D: $FA $B5 $D2
    cp   $0A                                      ; $48A0: $FE $0A
    jr   c, jr_01F_48A9                           ; $48A2: $38 $05

    call Call_01F_588B                            ; $48A4: $CD $8B $58
    jr   jr_01F_48AC                              ; $48A7: $18 $03

jr_01F_48A9:
    call Call_01F_584D                            ; $48A9: $CD $4D $58

jr_01F_48AC:
    call Call_000_04A4                            ; $48AC: $CD $A4 $04
    call Call_01F_58C1                            ; $48AF: $CD $C1 $58
    call Call_000_04D0                            ; $48B2: $CD $D0 $04
    ld   a, [$D2B4]                               ; $48B5: $FA $B4 $D2
    and  a                                        ; $48B8: $A7
    ret  z                                        ; $48B9: $C8

    xor  a                                        ; $48BA: $AF
    ld   [$D2B4], a                               ; $48BB: $EA $B4 $D2
    ld   a, [$D2B7]                               ; $48BE: $FA $B7 $D2
    and  a                                        ; $48C1: $A7
    jr   z, jr_01F_48D1                           ; $48C2: $28 $0D

    xor  a                                        ; $48C4: $AF
    ld   [$D2B4], a                               ; $48C5: $EA $B4 $D2
    ld   [$D270], a                               ; $48C8: $EA $70 $D2
    ld   a, $05                                   ; $48CB: $3E $05
    ld   [$D299], a                               ; $48CD: $EA $99 $D2
    ret                                           ; $48D0: $C9


jr_01F_48D1:
    ld   hl, $D270                                ; $48D1: $21 $70 $D2
    inc  [hl]                                     ; $48D4: $34
    ld   a, $4A                                   ; $48D5: $3E $4A
    ld   [$D360], a                               ; $48D7: $EA $60 $D3
    ret                                           ; $48DA: $C9


Jump_01F_48DB:
    xor  a                                        ; $48DB: $AF
    ldh  [$FFA5], a                               ; $48DC: $E0 $A5
    ld   a, [$D278]                               ; $48DE: $FA $78 $D2
    ldh  [$FFA4], a                               ; $48E1: $E0 $A4
    ld   a, [$D279]                               ; $48E3: $FA $79 $D2
    ldh  [$FFA3], a                               ; $48E6: $E0 $A3
    ld   de, Data_01F_6473                        ; $48E8: $11 $73 $64
    call Call_000_04A4                            ; $48EB: $CD $A4 $04
    ld   a, [$D27B]                               ; $48EE: $FA $7B $D2
    ldh  [$FFA4], a                               ; $48F1: $E0 $A4
    ld   a, [$D27C]                               ; $48F3: $FA $7C $D2
    ldh  [$FFA3], a                               ; $48F6: $E0 $A3
    ld   a, [$D281]                               ; $48F8: $FA $81 $D2
    ld   b, a                                     ; $48FB: $47
    ld   a, [$D27F]                               ; $48FC: $FA $7F $D2
    cp   b                                        ; $48FF: $B8
    jr   c, jr_01F_4914                           ; $4900: $38 $12

    ld   a, [$D2B5]                               ; $4902: $FA $B5 $D2
    cp   $0A                                      ; $4905: $FE $0A
    jr   c, jr_01F_490E                           ; $4907: $38 $05

    call Call_01F_588B                            ; $4909: $CD $8B $58
    jr   jr_01F_4911                              ; $490C: $18 $03

jr_01F_490E:
    call Call_01F_584D                            ; $490E: $CD $4D $58

jr_01F_4911:
    call Call_000_04A4                            ; $4911: $CD $A4 $04

jr_01F_4914:
    ld   a, [$D27F]                               ; $4914: $FA $7F $D2
    inc  a                                        ; $4917: $3C
    ld   [$D27F], a                               ; $4918: $EA $7F $D2
    cp   $08                                      ; $491B: $FE $08
    jr   nz, jr_01F_493F                          ; $491D: $20 $20

    xor  a                                        ; $491F: $AF
    ld   [$D27F], a                               ; $4920: $EA $7F $D2
    ld   a, [$D281]                               ; $4923: $FA $81 $D2
    inc  a                                        ; $4926: $3C
    ld   [$D281], a                               ; $4927: $EA $81 $D2
    cp   $10                                      ; $492A: $FE $10
    jr   nz, jr_01F_493F                          ; $492C: $20 $11

    ld   hl, $D270                                ; $492E: $21 $70 $D2
    inc  [hl]                                     ; $4931: $34
    xor  a                                        ; $4932: $AF
    ld   [$D27F], a                               ; $4933: $EA $7F $D2
    ld   [$D281], a                               ; $4936: $EA $81 $D2
    ld   [$D27B], a                               ; $4939: $EA $7B $D2
    ld   [$D27C], a                               ; $493C: $EA $7C $D2

jr_01F_493F:
    call Call_01F_58C1                            ; $493F: $CD $C1 $58
    call Call_000_04D0                            ; $4942: $CD $D0 $04
    ret                                           ; $4945: $C9


Jump_01F_4946:
    xor  a                                        ; $4946: $AF
    ldh  [$FFA5], a                               ; $4947: $E0 $A5
    ld   hl, $D278                                ; $4949: $21 $78 $D2
    call Call_01F_5715                            ; $494C: $CD $15 $57
    ld   de, Data_01F_6473                        ; $494F: $11 $73 $64
    call Call_000_04A4                            ; $4952: $CD $A4 $04
    call Call_01F_58C1                            ; $4955: $CD $C1 $58
    call Call_000_04D0                            ; $4958: $CD $D0 $04
    ld   a, [$D27E]                               ; $495B: $FA $7E $D2
    and  a                                        ; $495E: $A7
    jr   nz, jr_01F_496C                          ; $495F: $20 $0B

    ldh  a, [$FFA1]                               ; $4961: $F0 $A1
    dec  a                                        ; $4963: $3D
    ldh  [$FFA1], a                               ; $4964: $E0 $A1
    ldh  a, [$FFA0]                               ; $4966: $F0 $A0
    inc  a                                        ; $4968: $3C
    inc  a                                        ; $4969: $3C
    ldh  [$FFA0], a                               ; $496A: $E0 $A0

jr_01F_496C:
    ld   a, [$D279]                               ; $496C: $FA $79 $D2
    and  a                                        ; $496F: $A7
    jr   nz, jr_01F_4980                          ; $4970: $20 $0E

    ld   hl, $D270                                ; $4972: $21 $70 $D2
    inc  [hl]                                     ; $4975: $34
    ld   a, $60                                   ; $4976: $3E $60
    ld   [$D27F], a                               ; $4978: $EA $7F $D2
    ld   a, $2D                                   ; $497B: $3E $2D
    ld   [$D360], a                               ; $497D: $EA $60 $D3

jr_01F_4980:
    ret                                           ; $4980: $C9


Jump_01F_4981:
    xor  a                                        ; $4981: $AF
    ldh  [$FFA5], a                               ; $4982: $E0 $A5
    ldh  [$FFA4], a                               ; $4984: $E0 $A4
    ldh  [$FFA3], a                               ; $4986: $E0 $A3
    ld   de, Data_01F_64BF                        ; $4988: $11 $BF $64
    call Call_000_04A4                            ; $498B: $CD $A4 $04
    call Call_01F_58C1                            ; $498E: $CD $C1 $58
    call Call_000_04D0                            ; $4991: $CD $D0 $04
    ld   a, [$D27F]                               ; $4994: $FA $7F $D2
    dec  a                                        ; $4997: $3D
    ld   [$D27F], a                               ; $4998: $EA $7F $D2
    ret  nz                                       ; $499B: $C0

    ld   a, [$CFD3]                               ; $499C: $FA $D3 $CF
    and  a                                        ; $499F: $A7
    jp   nz, Jump_01F_4E43                        ; $49A0: $C2 $43 $4E

    ld   a, $12                                   ; $49A3: $3E $12
    ld   [$D270], a                               ; $49A5: $EA $70 $D2
    ld   a, $0E                                   ; $49A8: $3E $0E
    ld   [$D29E], a                               ; $49AA: $EA $9E $D2
    ret                                           ; $49AD: $C9


Jump_01F_49AE:
    xor  a                                        ; $49AE: $AF
    ldh  [$FFA5], a                               ; $49AF: $E0 $A5
    ldh  [$FFA3], a                               ; $49B1: $E0 $A3
    ld   a, [$D27F]                               ; $49B3: $FA $7F $D2
    cp   $A4                                      ; $49B6: $FE $A4
    jr   c, jr_01F_49CC                           ; $49B8: $38 $12

    ldh  a, [$FFA9]                               ; $49BA: $F0 $A9
    and  $03                                      ; $49BC: $E6 $03
    jr   nz, jr_01F_49CC                          ; $49BE: $20 $0C

    ldh  a, [$FFA1]                               ; $49C0: $F0 $A1
    dec  a                                        ; $49C2: $3D
    ldh  [$FFA1], a                               ; $49C3: $E0 $A1
    ld   a, [$D278]                               ; $49C5: $FA $78 $D2
    inc  a                                        ; $49C8: $3C
    ld   [$D278], a                               ; $49C9: $EA $78 $D2

jr_01F_49CC:
    ld   a, [$D278]                               ; $49CC: $FA $78 $D2
    ldh  [$FFA4], a                               ; $49CF: $E0 $A4
    ld   a, [$D27F]                               ; $49D1: $FA $7F $D2
    inc  a                                        ; $49D4: $3C
    ld   [$D27F], a                               ; $49D5: $EA $7F $D2
    cp   $28                                      ; $49D8: $FE $28
    jr   c, jr_01F_49F4                           ; $49DA: $38 $18

    cp   $48                                      ; $49DC: $FE $48
    jr   c, jr_01F_49F9                           ; $49DE: $38 $19

    cp   $70                                      ; $49E0: $FE $70
    jr   c, jr_01F_49F4                           ; $49E2: $38 $10

    cp   $90                                      ; $49E4: $FE $90
    jr   c, jr_01F_49F9                           ; $49E6: $38 $11

    cp   $B8                                      ; $49E8: $FE $B8
    jr   c, jr_01F_49F4                           ; $49EA: $38 $08

    ld   hl, $D270                                ; $49EC: $21 $70 $D2
    inc  [hl]                                     ; $49EF: $34
    xor  a                                        ; $49F0: $AF
    ld   [$D27F], a                               ; $49F1: $EA $7F $D2

jr_01F_49F4:
    ld   de, Data_01F_6473                        ; $49F4: $11 $73 $64
    jr   jr_01F_49FC                              ; $49F7: $18 $03

jr_01F_49F9:
    ld   de, Data_01F_64AF                        ; $49F9: $11 $AF $64

jr_01F_49FC:
    call Call_000_04A4                            ; $49FC: $CD $A4 $04
    call Call_000_04D0                            ; $49FF: $CD $D0 $04
    ret                                           ; $4A02: $C9


Jump_01F_4A03:
    xor  a                                        ; $4A03: $AF
    ldh  [$FFA5], a                               ; $4A04: $E0 $A5
    ldh  [$FFA3], a                               ; $4A06: $E0 $A3
    ldh  a, [$FFA9]                               ; $4A08: $F0 $A9
    and  $03                                      ; $4A0A: $E6 $03
    jr   nz, jr_01F_4A1A                          ; $4A0C: $20 $0C

    ldh  a, [$FFA1]                               ; $4A0E: $F0 $A1
    dec  a                                        ; $4A10: $3D
    ldh  [$FFA1], a                               ; $4A11: $E0 $A1
    ld   a, [$D278]                               ; $4A13: $FA $78 $D2
    inc  a                                        ; $4A16: $3C
    ld   [$D278], a                               ; $4A17: $EA $78 $D2

jr_01F_4A1A:
    ld   a, [$D278]                               ; $4A1A: $FA $78 $D2
    ldh  [$FFA4], a                               ; $4A1D: $E0 $A4
    ld   de, Data_01F_64E3                        ; $4A1F: $11 $E3 $64
    call Call_000_04A4                            ; $4A22: $CD $A4 $04
    call Call_000_04D0                            ; $4A25: $CD $D0 $04
    ldh  a, [$FFA1]                               ; $4A28: $F0 $A1
    cp   $38                                      ; $4A2A: $FE $38
    jr   nz, jr_01F_4A32                          ; $4A2C: $20 $04

    ld   hl, $D270                                ; $4A2E: $21 $70 $D2
    inc  [hl]                                     ; $4A31: $34

jr_01F_4A32:
    ret                                           ; $4A32: $C9


Jump_01F_4A33:
    xor  a                                        ; $4A33: $AF
    ldh  [$FFA5], a                               ; $4A34: $E0 $A5
    ldh  [$FFA3], a                               ; $4A36: $E0 $A3
    ldh  a, [$FFA9]                               ; $4A38: $F0 $A9
    and  $03                                      ; $4A3A: $E6 $03
    jr   nz, jr_01F_4A45                          ; $4A3C: $20 $07

    ld   a, [$D278]                               ; $4A3E: $FA $78 $D2
    dec  a                                        ; $4A41: $3D
    ld   [$D278], a                               ; $4A42: $EA $78 $D2

jr_01F_4A45:
    ld   a, [$D278]                               ; $4A45: $FA $78 $D2
    ldh  [$FFA4], a                               ; $4A48: $E0 $A4
    ld   de, Data_01F_64E3                        ; $4A4A: $11 $E3 $64
    call Call_000_04A4                            ; $4A4D: $CD $A4 $04
    call Call_000_04D0                            ; $4A50: $CD $D0 $04
    ld   a, [$D278]                               ; $4A53: $FA $78 $D2
    cp   $1A                                      ; $4A56: $FE $1A
    jr   nz, jr_01F_4A5E                          ; $4A58: $20 $04

    ld   hl, $D270                                ; $4A5A: $21 $70 $D2
    inc  [hl]                                     ; $4A5D: $34

jr_01F_4A5E:
    ret                                           ; $4A5E: $C9


Jump_01F_4A5F:
    xor  a                                        ; $4A5F: $AF
    ldh  [$FFA5], a                               ; $4A60: $E0 $A5
    ldh  [$FFA3], a                               ; $4A62: $E0 $A3
    ldh  [$FFA4], a                               ; $4A64: $E0 $A4
    call Call_01F_58E5                            ; $4A66: $CD $E5 $58
    ld   a, [$D28E]                               ; $4A69: $FA $8E $D2
    ldh  [$FFA4], a                               ; $4A6C: $E0 $A4
    ldh  a, [$FFA9]                               ; $4A6E: $F0 $A9
    and  $03                                      ; $4A70: $E6 $03
    jr   nz, jr_01F_4A8B                          ; $4A72: $20 $17

    xor  a                                        ; $4A74: $AF
    ldh  [$FFA4], a                               ; $4A75: $E0 $A4
    ld   a, [$D28E]                               ; $4A77: $FA $8E $D2
    dec  a                                        ; $4A7A: $3D
    ld   [$D28E], a                               ; $4A7B: $EA $8E $D2
    cp   $B0                                      ; $4A7E: $FE $B0
    jr   nz, jr_01F_4A8B                          ; $4A80: $20 $09

    ld   a, $01                                   ; $4A82: $3E $01
    ld   [$D2B6], a                               ; $4A84: $EA $B6 $D2
    ld   hl, $D270                                ; $4A87: $21 $70 $D2
    inc  [hl]                                     ; $4A8A: $34

jr_01F_4A8B:
    ld   de, Data_01F_67CB                        ; $4A8B: $11 $CB $67
    call Call_000_04A4                            ; $4A8E: $CD $A4 $04
    call Call_000_04D0                            ; $4A91: $CD $D0 $04
    ret                                           ; $4A94: $C9


Jump_01F_4A95:
    xor  a                                        ; $4A95: $AF
    ldh  [$FFA5], a                               ; $4A96: $E0 $A5
    ldh  [$FFA3], a                               ; $4A98: $E0 $A3
    call Call_01F_58E5                            ; $4A9A: $CD $E5 $58
    ld   a, [$D28E]                               ; $4A9D: $FA $8E $D2
    ldh  [$FFA4], a                               ; $4AA0: $E0 $A4
    ldh  a, [$FFA9]                               ; $4AA2: $F0 $A9
    bit  5, a                                     ; $4AA4: $CB $6F
    jr   z, jr_01F_4AAD                           ; $4AA6: $28 $05

    ldh  a, [$FFA4]                               ; $4AA8: $F0 $A4
    dec  a                                        ; $4AAA: $3D
    ldh  [$FFA4], a                               ; $4AAB: $E0 $A4

jr_01F_4AAD:
    ld   de, Data_01F_67CB                        ; $4AAD: $11 $CB $67
    call Call_000_04A4                            ; $4AB0: $CD $A4 $04
    call Call_000_04D0                            ; $4AB3: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4AB6: $FA $B4 $D2
    and  a                                        ; $4AB9: $A7
    ret  z                                        ; $4ABA: $C8

    xor  a                                        ; $4ABB: $AF
    ld   [$D2B4], a                               ; $4ABC: $EA $B4 $D2
    ld   [$D270], a                               ; $4ABF: $EA $70 $D2
    ld   a, $05                                   ; $4AC2: $3E $05
    ld   [$D299], a                               ; $4AC4: $EA $99 $D2
    ret                                           ; $4AC7: $C9


Jump_01F_4AC8:
    xor  a                                        ; $4AC8: $AF
    ldh  [$FFA5], a                               ; $4AC9: $E0 $A5
    ldh  [$FFA3], a                               ; $4ACB: $E0 $A3
    call Call_01F_58E5                            ; $4ACD: $CD $E5 $58
    ld   a, [$D28E]                               ; $4AD0: $FA $8E $D2
    ldh  [$FFA4], a                               ; $4AD3: $E0 $A4
    ld   a, [$D2B7]                               ; $4AD5: $FA $B7 $D2
    and  a                                        ; $4AD8: $A7
    jr   z, jr_01F_4AE3                           ; $4AD9: $28 $08

    ldh  a, [$FFA9]                               ; $4ADB: $F0 $A9
    bit  5, a                                     ; $4ADD: $CB $6F
    jr   z, jr_01F_4B02                           ; $4ADF: $28 $21

    jr   jr_01F_4AFC                              ; $4AE1: $18 $19

jr_01F_4AE3:
    ld   a, [$D29E]                               ; $4AE3: $FA $9E $D2
    dec  a                                        ; $4AE6: $3D
    ld   [$D29E], a                               ; $4AE7: $EA $9E $D2
    jr   nz, jr_01F_4AF6                          ; $4AEA: $20 $0A

    ld   a, $FE                                   ; $4AEC: $3E $FE
    ld   [$D29E], a                               ; $4AEE: $EA $9E $D2
    ld   a, $01                                   ; $4AF1: $3E $01
    ld   [$D370], a                               ; $4AF3: $EA $70 $D3

jr_01F_4AF6:
    ldh  a, [$FFA9]                               ; $4AF6: $F0 $A9
    bit  2, a                                     ; $4AF8: $CB $57
    jr   z, jr_01F_4B02                           ; $4AFA: $28 $06

jr_01F_4AFC:
    ldh  a, [$FFA4]                               ; $4AFC: $F0 $A4
    dec  a                                        ; $4AFE: $3D
    dec  a                                        ; $4AFF: $3D
    ldh  [$FFA4], a                               ; $4B00: $E0 $A4

jr_01F_4B02:
    ld   de, Data_01F_67CB                        ; $4B02: $11 $CB $67
    call Call_000_04A4                            ; $4B05: $CD $A4 $04
    call Call_000_04D0                            ; $4B08: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4B0B: $FA $B4 $D2
    and  a                                        ; $4B0E: $A7
    ret  z                                        ; $4B0F: $C8

    ld   a, [$D2B7]                               ; $4B10: $FA $B7 $D2
    and  a                                        ; $4B13: $A7
    jr   z, jr_01F_4B26                           ; $4B14: $28 $10

    xor  a                                        ; $4B16: $AF
    ld   [$D2B4], a                               ; $4B17: $EA $B4 $D2
    ld   [$D270], a                               ; $4B1A: $EA $70 $D2
    ld   [$D29E], a                               ; $4B1D: $EA $9E $D2
    ld   a, $05                                   ; $4B20: $3E $05
    ld   [$D299], a                               ; $4B22: $EA $99 $D2
    ret                                           ; $4B25: $C9


jr_01F_4B26:
    xor  a                                        ; $4B26: $AF
    ld   [$D2B4], a                               ; $4B27: $EA $B4 $D2
    ld   [$D29E], a                               ; $4B2A: $EA $9E $D2
    ld   hl, $D270                                ; $4B2D: $21 $70 $D2
    inc  [hl]                                     ; $4B30: $34
    ld   a, $47                                   ; $4B31: $3E $47
    ld   [$D360], a                               ; $4B33: $EA $60 $D3
    ret                                           ; $4B36: $C9


Jump_01F_4B37:
    xor  a                                        ; $4B37: $AF
    ldh  [$FFA5], a                               ; $4B38: $E0 $A5
    ldh  [$FFA3], a                               ; $4B3A: $E0 $A3
    call Call_01F_58E5                            ; $4B3C: $CD $E5 $58
    ld   a, [$D28E]                               ; $4B3F: $FA $8E $D2
    ldh  [$FFA4], a                               ; $4B42: $E0 $A4
    ldh  a, [$FFA9]                               ; $4B44: $F0 $A9
    and  $03                                      ; $4B46: $E6 $03
    jr   nz, jr_01F_4B60                          ; $4B48: $20 $16

    xor  a                                        ; $4B4A: $AF
    ldh  [$FFA4], a                               ; $4B4B: $E0 $A4
    ld   a, [$D28E]                               ; $4B4D: $FA $8E $D2
    inc  a                                        ; $4B50: $3C
    ld   [$D28E], a                               ; $4B51: $EA $8E $D2
    and  a                                        ; $4B54: $A7
    jr   nz, jr_01F_4B60                          ; $4B55: $20 $09

    ld   hl, $D270                                ; $4B57: $21 $70 $D2
    inc  [hl]                                     ; $4B5A: $34
    ld   a, $40                                   ; $4B5B: $3E $40
    ld   [$D27F], a                               ; $4B5D: $EA $7F $D2

jr_01F_4B60:
    ld   de, Data_01F_67CB                        ; $4B60: $11 $CB $67
    call Call_000_04A4                            ; $4B63: $CD $A4 $04
    call Call_000_04D0                            ; $4B66: $CD $D0 $04
    ret                                           ; $4B69: $C9


Jump_01F_4B6A:
    xor  a                                        ; $4B6A: $AF
    ldh  [$FFA5], a                               ; $4B6B: $E0 $A5
    ldh  [$FFA3], a                               ; $4B6D: $E0 $A3
    call Call_01F_58E5                            ; $4B6F: $CD $E5 $58
    call Call_000_04D0                            ; $4B72: $CD $D0 $04
    ld   a, [$D27F]                               ; $4B75: $FA $7F $D2
    dec  a                                        ; $4B78: $3D
    ld   [$D27F], a                               ; $4B79: $EA $7F $D2
    and  a                                        ; $4B7C: $A7
    ret  nz                                       ; $4B7D: $C0

    ld   hl, $D270                                ; $4B7E: $21 $70 $D2
    inc  [hl]                                     ; $4B81: $34
    ld   a, $80                                   ; $4B82: $3E $80
    ld   [$D27F], a                               ; $4B84: $EA $7F $D2
    ld   a, $2D                                   ; $4B87: $3E $2D
    ld   [$D360], a                               ; $4B89: $EA $60 $D3
    ret                                           ; $4B8C: $C9


Jump_01F_4B8D:
    xor  a                                        ; $4B8D: $AF
    ldh  [$FFA5], a                               ; $4B8E: $E0 $A5
    ld   a, [$D278]                               ; $4B90: $FA $78 $D2
    ldh  [$FFA4], a                               ; $4B93: $E0 $A4
    ld   de, Data_01F_64BF                        ; $4B95: $11 $BF $64
    call Call_000_04A4                            ; $4B98: $CD $A4 $04
    call Call_000_04D0                            ; $4B9B: $CD $D0 $04
    ld   a, [$D27F]                               ; $4B9E: $FA $7F $D2
    dec  a                                        ; $4BA1: $3D
    ld   [$D27F], a                               ; $4BA2: $EA $7F $D2
    and  a                                        ; $4BA5: $A7
    ret  nz                                       ; $4BA6: $C0

    ld   hl, $D270                                ; $4BA7: $21 $70 $D2
    inc  [hl]                                     ; $4BAA: $34
    ld   a, $07                                   ; $4BAB: $3E $07
    ld   [$CFD1], a                               ; $4BAD: $EA $D1 $CF
    ld   a, $09                                   ; $4BB0: $3E $09
    ld   [$C0A0], a                               ; $4BB2: $EA $A0 $C0
    ld   [$D2D4], a                               ; $4BB5: $EA $D4 $D2
    ld   a, $01                                   ; $4BB8: $3E $01
    ld   [$D2B8], a                               ; $4BBA: $EA $B8 $D2
    ret                                           ; $4BBD: $C9


Jump_01F_4BBE:
    call Call_000_03E7                            ; $4BBE: $CD $E7 $03
    call Call_000_185A                            ; $4BC1: $CD $5A $18
    ld_hl_asset Tilemap_1F_6C5F                   ; $4BC4: $21 $5F $6C
    ld   bc, $9800                                ; $4BC7: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $4BCA: $CD $3B $04
    call Call_01F_5440                            ; $4BCD: $CD $40 $54
    ld   bc, $8000                                ; $4BD0: $01 $00 $80
    ld   de, $8800                                ; $4BD3: $11 $00 $88
    call Call_000_19B3                            ; $4BD6: $CD $B3 $19
    ld   bc, $9000                                ; $4BD9: $01 $00 $90
    ld   de, $9100                                ; $4BDC: $11 $00 $91
    call Call_000_1A09                            ; $4BDF: $CD $09 $1A
    xor  a                                        ; $4BE2: $AF
    ldh  [$FFA5], a                               ; $4BE3: $E0 $A5
    ldh  [rSCY], a                                ; $4BE5: $E0 $42
    ldh  [rSCX], a                                ; $4BE7: $E0 $43
    ldh  [$FFA1], a                               ; $4BE9: $E0 $A1
    ldh  [$FFA0], a                               ; $4BEB: $E0 $A0
    ldh  [$FFA4], a                               ; $4BED: $E0 $A4
    ldh  [$FFA3], a                               ; $4BEF: $E0 $A3
    ld   [$D281], a                               ; $4BF1: $EA $81 $D2
    ld   [$D27F], a                               ; $4BF4: $EA $7F $D2
    ld   [$D2D4], a                               ; $4BF7: $EA $D4 $D2
    call Call_000_04D0                            ; $4BFA: $CD $D0 $04
    ld   a, $FF                                   ; $4BFD: $3E $FF
    ld   [$D368], a                               ; $4BFF: $EA $68 $D3
    ld   [$D3E3], a                               ; $4C02: $EA $E3 $D3
    call Call_000_1500                            ; $4C05: $CD $00 $15
    ld   a, $E4                                   ; $4C08: $3E $E4
    ldh  [rBGP], a                                ; $4C0A: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $4C18
    ld   a, $90                                   ; v1.1 $4C1A
    ldh  [$FF48], a                               ; v1.1 $4C1C
    ldh  [$FFAB], a                               ; v1.1 $4C1E
    ld   a, $D0                                   ; v1.1 $4C20
    ldh  [$FF49], a                               ; v1.1 $4C22
    ldh  [$FFAC], a                               ; v1.1 $4C24
ELSE
    ld   a, $90                                   ; $4C0C: $3E $90
    ldh  [rOBP0], a                               ; $4C0E: $E0 $48
    ld   a, $D0                                   ; $4C10: $3E $D0
    ldh  [rOBP1], a                               ; $4C12: $E0 $49
ENDC
    ld   a, $C7                                   ; $4C14: $3E $C7
    ldh  [rLCDC], a                               ; $4C16: $E0 $40
    ld   hl, $D270                                ; $4C18: $21 $70 $D2
    inc  [hl]                                     ; $4C1B: $34
    ld   a, $06                                   ; $4C1C: $3E $06
    ld   [$D368], a                               ; $4C1E: $EA $68 $D3
    ld   a, $70                                   ; $4C21: $3E $70
    ld   [$D27F], a                               ; $4C23: $EA $7F $D2
    ld   a, $01                                   ; $4C26: $3E $01
    ld   [$D2B8], a                               ; $4C28: $EA $B8 $D2
    ld   [$D2D4], a                               ; $4C2B: $EA $D4 $D2
    ret                                           ; $4C2E: $C9


Jump_01F_4C2F:
    ld   a, [$D27F]                               ; $4C2F: $FA $7F $D2
    dec  a                                        ; $4C32: $3D
    ld   [$D27F], a                               ; $4C33: $EA $7F $D2
    and  a                                        ; $4C36: $A7
    ret  nz                                       ; $4C37: $C0

    ld   hl, $D270                                ; $4C38: $21 $70 $D2
    inc  [hl]                                     ; $4C3B: $34
    ret                                           ; $4C3C: $C9


Jump_01F_4C3D:
    ret                                           ; $4C3D: $C9


Jump_01F_4C3E:
    ld   a, [$D2B4]                               ; $4C3E: $FA $B4 $D2
    and  a                                        ; $4C41: $A7
    ret  z                                        ; $4C42: $C8

    xor  a                                        ; $4C43: $AF
    ld   [$D2B4], a                               ; $4C44: $EA $B4 $D2
    ld   hl, $D270                                ; $4C47: $21 $70 $D2
    inc  [hl]                                     ; $4C4A: $34
    ld   a, $01                                   ; $4C4B: $3E $01
    ld   [$D27F], a                               ; $4C4D: $EA $7F $D2
    ret                                           ; $4C50: $C9


Jump_01F_4C51:
    xor  a                                        ; $4C51: $AF
    ldh  [$FFA5], a                               ; $4C52: $E0 $A5
    ld   a, [$D27F]                               ; $4C54: $FA $7F $D2
    dec  a                                        ; $4C57: $3D
    ld   [$D27F], a                               ; $4C58: $EA $7F $D2
    jr   nz, jr_01F_4C8B                          ; $4C5B: $20 $2E

    ld   a, $02                                   ; $4C5D: $3E $02
    ld   [$D27F], a                               ; $4C5F: $EA $7F $D2
    ld   hl, Data_01F_6322                        ; $4C62: $21 $22 $63
    ld   d, $00                                   ; $4C65: $16 $00
    ld   a, [$D295]                               ; $4C67: $FA $95 $D2
    inc  a                                        ; $4C6A: $3C
    ld   [$D295], a                               ; $4C6B: $EA $95 $D2
    cp   $1B                                      ; $4C6E: $FE $1B
    jr   nz, jr_01F_4C7B                          ; $4C70: $20 $09

    ld   hl, $D270                                ; $4C72: $21 $70 $D2
    inc  [hl]                                     ; $4C75: $34
    ld   a, $01                                   ; $4C76: $3E $01
    ld   [$D27F], a                               ; $4C78: $EA $7F $D2

jr_01F_4C7B:
    ld   e, a                                     ; $4C7B: $5F
    add  hl, de                                   ; $4C7C: $19
    ld   a, [hl]                                  ; $4C7D: $7E
    ld   [$D296], a                               ; $4C7E: $EA $96 $D2
    ld   hl, Data_01F_6366                        ; $4C81: $21 $66 $63
    add  hl, de                                   ; $4C84: $19
    ld   a, [hl]                                  ; $4C85: $7E
    sub  $A8                                      ; $4C86: $D6 $A8
    ld   [$D297], a                               ; $4C88: $EA $97 $D2

jr_01F_4C8B:
    ld   a, [$D296]                               ; $4C8B: $FA $96 $D2
    ldh  [$FFA4], a                               ; $4C8E: $E0 $A4
    ld   a, [$D297]                               ; $4C90: $FA $97 $D2
    ldh  [$FFA3], a                               ; $4C93: $E0 $A3
    call Call_01F_58FA                            ; $4C95: $CD $FA $58
    call Call_000_04A4                            ; $4C98: $CD $A4 $04
    xor  a                                        ; $4C9B: $AF
    ldh  [$FFA4], a                               ; $4C9C: $E0 $A4
    ld   de, Data_01F_69D3                        ; $4C9E: $11 $D3 $69
    call Call_000_04A4                            ; $4CA1: $CD $A4 $04
    call Call_000_04D0                            ; $4CA4: $CD $D0 $04
    ret                                           ; $4CA7: $C9


Jump_01F_4CA8:
    xor  a                                        ; $4CA8: $AF
    ldh  [$FFA5], a                               ; $4CA9: $E0 $A5
    ld   a, [$D27F]                               ; $4CAB: $FA $7F $D2
    dec  a                                        ; $4CAE: $3D
    ld   [$D27F], a                               ; $4CAF: $EA $7F $D2
    jr   nz, jr_01F_4CE4                          ; $4CB2: $20 $30

    ld   a, $02                                   ; $4CB4: $3E $02
    ld   [$D27F], a                               ; $4CB6: $EA $7F $D2
    ld   hl, Data_01F_6322                        ; $4CB9: $21 $22 $63
    ld   d, $00                                   ; $4CBC: $16 $00
    ld   a, [$D295]                               ; $4CBE: $FA $95 $D2
    inc  a                                        ; $4CC1: $3C
    ld   [$D295], a                               ; $4CC2: $EA $95 $D2
    cp   $44                                      ; $4CC5: $FE $44
    jr   nz, jr_01F_4CD2                          ; $4CC7: $20 $09

    ld   hl, $D270                                ; $4CC9: $21 $70 $D2
    inc  [hl]                                     ; $4CCC: $34
    ld   a, $01                                   ; $4CCD: $3E $01
    ld   [$D280], a                               ; $4CCF: $EA $80 $D2

jr_01F_4CD2:
    ld   e, a                                     ; $4CD2: $5F
    add  hl, de                                   ; $4CD3: $19
    ld   a, [hl]                                  ; $4CD4: $7E
    sub  $38                                      ; $4CD5: $D6 $38
    ld   [$D296], a                               ; $4CD7: $EA $96 $D2
    ld   hl, Data_01F_6366                        ; $4CDA: $21 $66 $63
    add  hl, de                                   ; $4CDD: $19
    ld   a, [hl]                                  ; $4CDE: $7E
    sub  $78                                      ; $4CDF: $D6 $78
    ld   [$D297], a                               ; $4CE1: $EA $97 $D2

jr_01F_4CE4:
    ld   a, [$D296]                               ; $4CE4: $FA $96 $D2
    ldh  [$FFA4], a                               ; $4CE7: $E0 $A4
    ld   a, [$D297]                               ; $4CE9: $FA $97 $D2
    ldh  [$FFA3], a                               ; $4CEC: $E0 $A3
    ld   de, Data_01F_6927                        ; $4CEE: $11 $27 $69
    call Call_000_04A4                            ; $4CF1: $CD $A4 $04
    xor  a                                        ; $4CF4: $AF
    ldh  [$FFA4], a                               ; $4CF5: $E0 $A4
    ldh  a, [$FFA3]                               ; $4CF7: $F0 $A3
    sub  $30                                      ; $4CF9: $D6 $30
    ldh  [$FFA3], a                               ; $4CFB: $E0 $A3
    ld   de, Data_01F_69D3                        ; $4CFD: $11 $D3 $69
    call Call_000_04A4                            ; $4D00: $CD $A4 $04
    call Call_000_04D0                            ; $4D03: $CD $D0 $04
    ret                                           ; $4D06: $C9


Jump_01F_4D07:
    xor  a                                        ; $4D07: $AF
    ldh  [$FFA5], a                               ; $4D08: $E0 $A5
    ld   a, [$D280]                               ; $4D0A: $FA $80 $D2
    and  a                                        ; $4D0D: $A7
    jr   z, jr_01F_4D1E                           ; $4D0E: $28 $0E

    xor  a                                        ; $4D10: $AF
    ld   [$D280], a                               ; $4D11: $EA $80 $D2
    ld   a, $00                                   ; $4D14: $3E $00
    ld   [$D296], a                               ; $4D16: $EA $96 $D2
    ld   a, $10                                   ; $4D19: $3E $10
    ld   [$D297], a                               ; $4D1B: $EA $97 $D2

jr_01F_4D1E:
    ld   a, [$D27F]                               ; $4D1E: $FA $7F $D2
    dec  a                                        ; $4D21: $3D
    ld   [$D27F], a                               ; $4D22: $EA $7F $D2
    jr   nz, jr_01F_4D44                          ; $4D25: $20 $1D

    ld   a, $04                                   ; $4D27: $3E $04
    ld   [$D27F], a                               ; $4D29: $EA $7F $D2
    ld   a, [$D297]                               ; $4D2C: $FA $97 $D2
    dec  a                                        ; $4D2F: $3D
    ld   [$D297], a                               ; $4D30: $EA $97 $D2
    jr   nz, jr_01F_4D44                          ; $4D33: $20 $0F

    ld   hl, $D270                                ; $4D35: $21 $70 $D2
    inc  [hl]                                     ; $4D38: $34
    ld   a, $01                                   ; $4D39: $3E $01
    ld   [$D2B6], a                               ; $4D3B: $EA $B6 $D2
    ld   [$D28F], a                               ; $4D3E: $EA $8F $D2
    ld   [$D27F], a                               ; $4D41: $EA $7F $D2

jr_01F_4D44:
    ld   a, [$D296]                               ; $4D44: $FA $96 $D2
    ldh  [$FFA4], a                               ; $4D47: $E0 $A4
    ld   a, [$D297]                               ; $4D49: $FA $97 $D2
    ldh  [$FFA3], a                               ; $4D4C: $E0 $A3
    ld   de, Data_01F_6947                        ; $4D4E: $11 $47 $69
    call Call_000_04A4                            ; $4D51: $CD $A4 $04
    call Call_000_04D0                            ; $4D54: $CD $D0 $04
    ret                                           ; $4D57: $C9


Jump_01F_4D58:
    xor  a                                        ; $4D58: $AF
    ldh  [$FFA5], a                               ; $4D59: $E0 $A5
    ldh  [$FFA4], a                               ; $4D5B: $E0 $A4
    ldh  [$FFA3], a                               ; $4D5D: $E0 $A3
    ld   [$D295], a                               ; $4D5F: $EA $95 $D2
    call Call_01F_5938                            ; $4D62: $CD $38 $59
    call Call_000_04A4                            ; $4D65: $CD $A4 $04
    ld   a, $A0                                   ; $4D68: $3E $A0
    ldh  [$FFA3], a                               ; $4D6A: $E0 $A3
    ld   de, Data_01F_69D3                        ; $4D6C: $11 $D3 $69
    call Call_000_04A4                            ; $4D6F: $CD $A4 $04
    call Call_000_04D0                            ; $4D72: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4D75: $FA $B4 $D2
    and  a                                        ; $4D78: $A7
    ret  z                                        ; $4D79: $C8

    xor  a                                        ; $4D7A: $AF
    ld   [$D2B4], a                               ; $4D7B: $EA $B4 $D2
    ld   hl, $D270                                ; $4D7E: $21 $70 $D2
    ld   a, [$D28F]                               ; $4D81: $FA $8F $D2

jr_01F_4D84:
    inc  [hl]                                     ; $4D84: $34
    dec  a                                        ; $4D85: $3D
    jr   nz, jr_01F_4D84                          ; $4D86: $20 $FC

    ret                                           ; $4D88: $C9


Call_01F_4D89:
    xor  a                                        ; $4D89: $AF
    ldh  [$FFA5], a                               ; $4D8A: $E0 $A5
    ld   a, $02                                   ; $4D8C: $3E $02
    ld   [$D27F], a                               ; $4D8E: $EA $7F $D2
    ld   hl, Data_01F_62F8                        ; $4D91: $21 $F8 $62
    ld   d, $00                                   ; $4D94: $16 $00
    ld   a, [$D295]                               ; $4D96: $FA $95 $D2
    inc  a                                        ; $4D99: $3C
    ld   [$D295], a                               ; $4D9A: $EA $95 $D2
    cp   $2A                                      ; $4D9D: $FE $2A
    jr   nz, jr_01F_4DAD                          ; $4D9F: $20 $0C

    ld   b, a                                     ; $4DA1: $47
    ld   a, $02                                   ; $4DA2: $3E $02
    ld   [$D28F], a                               ; $4DA4: $EA $8F $D2
    ld   a, $2B                                   ; $4DA7: $3E $2B
    ld   [$D270], a                               ; $4DA9: $EA $70 $D2
    ld   a, b                                     ; $4DAC: $78

jr_01F_4DAD:
    ld   e, a                                     ; $4DAD: $5F
    add  hl, de                                   ; $4DAE: $19
    ld   a, [hl]                                  ; $4DAF: $7E
    ld   b, a                                     ; $4DB0: $47
    ld   a, [$D296]                               ; $4DB1: $FA $96 $D2
    add  b                                        ; $4DB4: $80
    ld   [$D296], a                               ; $4DB5: $EA $96 $D2
    ld   a, [$D296]                               ; $4DB8: $FA $96 $D2
    add  $28                                      ; $4DBB: $C6 $28
    ldh  [$FFA4], a                               ; $4DBD: $E0 $A4
    ld   a, [$D297]                               ; $4DBF: $FA $97 $D2
    add  $A0                                      ; $4DC2: $C6 $A0
    ldh  [$FFA3], a                               ; $4DC4: $E0 $A3
    call Call_01F_58FA                            ; $4DC6: $CD $FA $58
    call Call_000_04A4                            ; $4DC9: $CD $A4 $04
    ld   a, $A0                                   ; $4DCC: $3E $A0
    ldh  [$FFA3], a                               ; $4DCE: $E0 $A3
    xor  a                                        ; $4DD0: $AF
    ldh  [$FFA4], a                               ; $4DD1: $E0 $A4
    ld   de, Data_01F_69D3                        ; $4DD3: $11 $D3 $69
    call Call_000_04A4                            ; $4DD6: $CD $A4 $04
    call Call_000_04D0                            ; $4DD9: $CD $D0 $04
    ret                                           ; $4DDC: $C9


Jump_01F_4DDD:
    xor  a                                        ; $4DDD: $AF
    ldh  [$FFA5], a                               ; $4DDE: $E0 $A5
    ld   a, $03                                   ; $4DE0: $3E $03
    ld   [$D28F], a                               ; $4DE2: $EA $8F $D2
    ld   a, $2B                                   ; $4DE5: $3E $2B
    ld   [$D270], a                               ; $4DE7: $EA $70 $D2
    ret                                           ; $4DEA: $C9


Jump_01F_4DEB:
    call Call_01F_4D89                            ; $4DEB: $CD $89 $4D
    ld   a, [$D28F]                               ; $4DEE: $FA $8F $D2
    cp   $02                                      ; $4DF1: $FE $02
    jr   nz, jr_01F_4DFA                          ; $4DF3: $20 $05

    ld   a, $04                                   ; $4DF5: $3E $04
    ld   [$D28F], a                               ; $4DF7: $EA $8F $D2

jr_01F_4DFA:
    ret                                           ; $4DFA: $C9


Jump_01F_4DFB:
    ld   a, [$CF59]                               ; $4DFB: $FA $59 $CF
    and  $80                                      ; $4DFE: $E6 $80
    jr   nz, jr_01F_4E0F                          ; $4E00: $20 $0D

    ld   a, [$CF50]                               ; $4E02: $FA $50 $CF
    cp   $03                                      ; $4E05: $FE $03
    jr   nz, jr_01F_4E0C                          ; $4E07: $20 $03

    jp   Jump_01F_4EE9                            ; $4E09: $C3 $E9 $4E


jr_01F_4E0C:
    jp   Jump_01F_4E5A                            ; $4E0C: $C3 $5A $4E


jr_01F_4E0F:
    ld   a, [$CF50]                               ; $4E0F: $FA $50 $CF
    cp   $03                                      ; $4E12: $FE $03
    jr   nz, jr_01F_4E19                          ; $4E14: $20 $03

    jp   Jump_01F_4E76                            ; $4E16: $C3 $76 $4E


jr_01F_4E19:
    call Call_01F_4D89                            ; $4E19: $CD $89 $4D
    ld   a, $30                                   ; $4E1C: $3E $30
    ld   [$D270], a                               ; $4E1E: $EA $70 $D2
    ret                                           ; $4E21: $C9


Jump_01F_4E22:
    call Call_01F_4D89                            ; $4E22: $CD $89 $4D
    ld   a, [$D28F]                               ; $4E25: $FA $8F $D2
    cp   $02                                      ; $4E28: $FE $02
    jr   nz, jr_01F_4E3A                          ; $4E2A: $20 $0E

    ld   a, $05                                   ; $4E2C: $3E $05
    ld   [$D28F], a                               ; $4E2E: $EA $8F $D2
    ld   a, $30                                   ; $4E31: $3E $30
    ld   [$D270], a                               ; $4E33: $EA $70 $D2
    xor  a                                        ; $4E36: $AF
    ld   [$D295], a                               ; $4E37: $EA $95 $D2

jr_01F_4E3A:
    ld   a, [$D2B4]                               ; $4E3A: $FA $B4 $D2
    and  a                                        ; $4E3D: $A7
    ret  z                                        ; $4E3E: $C8

    xor  a                                        ; $4E3F: $AF
    ld   [$D2B4], a                               ; $4E40: $EA $B4 $D2

Jump_01F_4E43:
    ld   a, $0A                                   ; $4E43: $3E $0A
    ld   [$CFD1], a                               ; $4E45: $EA $D1 $CF
    ld   a, $09                                   ; $4E48: $3E $09
    ld   [$C0A0], a                               ; $4E4A: $EA $A0 $C0
    ld   [$D2D4], a                               ; $4E4D: $EA $D4 $D2
    ld   a, $01                                   ; $4E50: $3E $01
    ld   [$D2B8], a                               ; $4E52: $EA $B8 $D2
    xor  a                                        ; $4E55: $AF
    ld   [$CFD2], a                               ; $4E56: $EA $D2 $CF
    ret                                           ; $4E59: $C9


Jump_01F_4E5A:
    xor  a                                        ; $4E5A: $AF
    ldh  [$FFA5], a                               ; $4E5B: $E0 $A5
    ldh  [$FFA4], a                               ; $4E5D: $E0 $A4
    ldh  [$FFA3], a                               ; $4E5F: $E0 $A3
    ld   de, Data_01F_6947                        ; $4E61: $11 $47 $69
    call Call_000_04A4                            ; $4E64: $CD $A4 $04
    call Call_000_04D0                            ; $4E67: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4E6A: $FA $B4 $D2
    and  a                                        ; $4E6D: $A7
    ret  z                                        ; $4E6E: $C8

    xor  a                                        ; $4E6F: $AF
    ld   [$D2B4], a                               ; $4E70: $EA $B4 $D2
    jp   Jump_01F_4E43                            ; $4E73: $C3 $43 $4E


Jump_01F_4E76:
    xor  a                                        ; $4E76: $AF
    ldh  [$FFA5], a                               ; $4E77: $E0 $A5
    ld   a, $28                                   ; $4E79: $3E $28
    ldh  [$FFA4], a                               ; $4E7B: $E0 $A4
    ldh  a, [$FFA9]                               ; $4E7D: $F0 $A9
    and  $01                                      ; $4E7F: $E6 $01
    jr   nz, jr_01F_4EA5                          ; $4E81: $20 $22

    ld   hl, Data_01F_63AA                        ; $4E83: $21 $AA $63
    ld   d, $00                                   ; $4E86: $16 $00
    ld   a, [$D295]                               ; $4E88: $FA $95 $D2
    inc  a                                        ; $4E8B: $3C
    ld   [$D295], a                               ; $4E8C: $EA $95 $D2
    cp   $48                                      ; $4E8F: $FE $48
    jr   nz, jr_01F_4E97                          ; $4E91: $20 $04

    xor  a                                        ; $4E93: $AF
    ld   [$D295], a                               ; $4E94: $EA $95 $D2

jr_01F_4E97:
    ld   e, a                                     ; $4E97: $5F
    add  hl, de                                   ; $4E98: $19
    ld   a, [hl]                                  ; $4E99: $7E
    ld   b, a                                     ; $4E9A: $47
    ld   [$D2CF], a                               ; $4E9B: $EA $CF $D2
    ld   a, [$D297]                               ; $4E9E: $FA $97 $D2
    add  b                                        ; $4EA1: $80
    ld   [$D297], a                               ; $4EA2: $EA $97 $D2

jr_01F_4EA5:
    ld   a, [$D297]                               ; $4EA5: $FA $97 $D2
    add  $A0                                      ; $4EA8: $C6 $A0
    ldh  [$FFA3], a                               ; $4EAA: $E0 $A3
    ld   a, [$D2CF]                               ; $4EAC: $FA $CF $D2
    and  $F0                                      ; $4EAF: $E6 $F0
    jr   z, jr_01F_4EB8                           ; $4EB1: $28 $05

    call Call_01F_58FA                            ; $4EB3: $CD $FA $58
    jr   jr_01F_4EBB                              ; $4EB6: $18 $03

jr_01F_4EB8:
    call Call_01F_5919                            ; $4EB8: $CD $19 $59

jr_01F_4EBB:
    call Call_000_04A4                            ; $4EBB: $CD $A4 $04
    ld   a, [$D297]                               ; $4EBE: $FA $97 $D2
    add  $A0                                      ; $4EC1: $C6 $A0
    ldh  [$FFA3], a                               ; $4EC3: $E0 $A3
    xor  a                                        ; $4EC5: $AF
    ldh  [$FFA4], a                               ; $4EC6: $E0 $A4
    ld   de, Data_01F_69D3                        ; $4EC8: $11 $D3 $69
    call Call_000_04A4                            ; $4ECB: $CD $A4 $04
    call Call_000_04D0                            ; $4ECE: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4ED1: $FA $B4 $D2
    and  a                                        ; $4ED4: $A7
    ret  z                                        ; $4ED5: $C8

    xor  a                                        ; $4ED6: $AF
    ld   [$D2B4], a                               ; $4ED7: $EA $B4 $D2
    ld   [$D297], a                               ; $4EDA: $EA $97 $D2
    ld   [$D296], a                               ; $4EDD: $EA $96 $D2
    ld   [$D295], a                               ; $4EE0: $EA $95 $D2
    ld   [$D2CF], a                               ; $4EE3: $EA $CF $D2
    jp   Jump_01F_4E43                            ; $4EE6: $C3 $43 $4E


Jump_01F_4EE9:
    xor  a                                        ; $4EE9: $AF
    ldh  [$FFA5], a                               ; $4EEA: $E0 $A5
    ldh  [$FFA4], a                               ; $4EEC: $E0 $A4
    ldh  [$FFA3], a                               ; $4EEE: $E0 $A3
    ld   [$D295], a                               ; $4EF0: $EA $95 $D2
    call Call_01F_5938                            ; $4EF3: $CD $38 $59
    call Call_000_04A4                            ; $4EF6: $CD $A4 $04
    ld   a, $A0                                   ; $4EF9: $3E $A0
    ldh  [$FFA3], a                               ; $4EFB: $E0 $A3
    ld   de, Data_01F_69D3                        ; $4EFD: $11 $D3 $69
    call Call_000_04A4                            ; $4F00: $CD $A4 $04
    call Call_000_04D0                            ; $4F03: $CD $D0 $04
    ld   a, [$D2B4]                               ; $4F06: $FA $B4 $D2
    and  a                                        ; $4F09: $A7
    ret  z                                        ; $4F0A: $C8

    xor  a                                        ; $4F0B: $AF
    ld   [$D2B4], a                               ; $4F0C: $EA $B4 $D2
    jp   Jump_01F_4E43                            ; $4F0F: $C3 $43 $4E


Call_01F_4F12:
    call Call_000_03E7                            ; $4F12: $CD $E7 $03
    call Call_000_04EA                            ; $4F15: $CD $EA $04
    call Call_000_185A                            ; $4F18: $CD $5A $18
    ld   bc, $8600                                ; $4F1B: $01 $00 $86
    ld   de, $8800                                ; $4F1E: $11 $00 $88
    call Call_000_1912                            ; $4F21: $CD $12 $19
    ld   bc, $9500                                ; $4F24: $01 $00 $95
    ld   de, $9750                                ; $4F27: $11 $50 $97
    ld_hl_asset Gfx_1F_7D2A                       ; $4F2A: $21 $2A $7D
    decompress_ref call, DecompressPlanarRLE      ; $4F2D: $CD $5E $04
    ld   bc, $8800                                ; $4F30: $01 $00 $88
    ld   de, $9000                                ; $4F33: $11 $00 $90
    call Call_000_19CA                            ; $4F36: $CD $CA $19
    ld_hl_asset Tilemap_1F_6C5F                   ; $4F39: $21 $5F $6C
    ld   bc, $9C00                                ; $4F3C: $01 $00 $9C
    decompress_ref call, DecompressRLE            ; $4F3F: $CD $3B $04
    ld   a, $6C                                   ; $4F42: $3E $6C
    ld   [$9C02], a                               ; $4F44: $EA $02 $9C
    ld   a, $6D                                   ; $4F47: $3E $6D
    ld   [$9C03], a                               ; $4F49: $EA $03 $9C
    ld   a, $6E                                   ; $4F4C: $3E $6E
    ld   [$9C04], a                               ; $4F4E: $EA $04 $9C
    ld   a, $6F                                   ; $4F51: $3E $6F
    ld   [$9C05], a                               ; $4F53: $EA $05 $9C
    ld   a, $72                                   ; $4F56: $3E $72
    ld   [$9C22], a                               ; $4F58: $EA $22 $9C
    ld   a, $73                                   ; $4F5B: $3E $73
    ld   [$9C23], a                               ; $4F5D: $EA $23 $9C
    ld   a, $74                                   ; $4F60: $3E $74
    ld   [$9C24], a                               ; $4F62: $EA $24 $9C
    ld   a, $16                                   ; $4F65: $3E $16
    ld   [$9C43], a                               ; $4F67: $EA $43 $9C
    ld   [$9C44], a                               ; $4F6A: $EA $44 $9C
    ld   a, $70                                   ; $4F6D: $3E $70
    ld   [$9CEB], a                               ; $4F6F: $EA $EB $9C
    ld   [$9C91], a                               ; $4F72: $EA $91 $9C
    ld   [$9C09], a                               ; $4F75: $EA $09 $9C
    ld   [$9C40], a                               ; $4F78: $EA $40 $9C
    ld   [$9C81], a                               ; $4F7B: $EA $81 $9C
    ld   a, $71                                   ; $4F7E: $3E $71
    ld   [$9D0B], a                               ; $4F80: $EA $0B $9D
    ld   [$9CB1], a                               ; $4F83: $EA $B1 $9C
    ld   [$9C29], a                               ; $4F86: $EA $29 $9C
    ld   [$9C60], a                               ; $4F89: $EA $60 $9C
    ld   [$9CA1], a                               ; $4F8C: $EA $A1 $9C
    ld   [$9C0C], a                               ; $4F8F: $EA $0C $9C
    ld   a, $16                                   ; $4F92: $3E $16
    ld   [$9C12], a                               ; $4F94: $EA $12 $9C
    ld   [$9C13], a                               ; $4F97: $EA $13 $9C
    ld   [$9C30], a                               ; $4F9A: $EA $30 $9C
    ld   [$9C31], a                               ; $4F9D: $EA $31 $9C
    ld   [$9C32], a                               ; $4FA0: $EA $32 $9C
    ld   [$9C33], a                               ; $4FA3: $EA $33 $9C
    ld   [$9C50], a                               ; $4FA6: $EA $50 $9C
    ld   [$9C51], a                               ; $4FA9: $EA $51 $9C
    ld   [$9C52], a                               ; $4FAC: $EA $52 $9C
    ld   [$9C53], a                               ; $4FAF: $EA $53 $9C
    ld   [$9C6C], a                               ; $4FB2: $EA $6C $9C
    ld   [$9C70], a                               ; $4FB5: $EA $70 $9C
    ld   [$9C71], a                               ; $4FB8: $EA $71 $9C
    ld   [$9C8A], a                               ; $4FBB: $EA $8A $9C
    ld   [$9C8B], a                               ; $4FBE: $EA $8B $9C
    ld   [$9C8C], a                               ; $4FC1: $EA $8C $9C
    ld   [$9CAA], a                               ; $4FC4: $EA $AA $9C
    ld   [$9CAB], a                               ; $4FC7: $EA $AB $9C
    xor  a                                        ; $4FCA: $AF
    ldh  [$FFA5], a                               ; $4FCB: $E0 $A5
    ldh  [$FFA4], a                               ; $4FCD: $E0 $A4
    ldh  [$FFA3], a                               ; $4FCF: $E0 $A3
    ld   [$D272], a                               ; $4FD1: $EA $72 $D2
    ld   [$D273], a                               ; $4FD4: $EA $73 $D2
    ld   [$D290], a                               ; $4FD7: $EA $90 $D2
    ld   [$D291], a                               ; $4FDA: $EA $91 $D2
    ld   [$D292], a                               ; $4FDD: $EA $92 $D2
    ld   [$D293], a                               ; $4FE0: $EA $93 $D2
    ldh  [$FFA1], a                               ; $4FE3: $E0 $A1
    ldh  [rSCY], a                                ; $4FE5: $E0 $42
    ldh  [$FFA0], a                               ; $4FE7: $E0 $A0
    ldh  [rSCX], a                                ; $4FE9: $E0 $43
    ld   [$D29C], a                               ; $4FEB: $EA $9C $D2
    ld   [$D2D4], a                               ; $4FEE: $EA $D4 $D2
    ld   a, $05                                   ; $4FF1: $3E $05
    ld   [$D281], a                               ; $4FF3: $EA $81 $D2
    ld   a, $FF                                   ; $4FF6: $3E $FF
    ld   [$D2D3], a                               ; $4FF8: $EA $D3 $D2
    call Call_01F_57B1                            ; $4FFB: $CD $B1 $57
    call Call_000_04A4                            ; $4FFE: $CD $A4 $04
    ld   de, Data_01F_650F                        ; $5001: $11 $0F $65
    call Call_000_04A4                            ; $5004: $CD $A4 $04
    ld   de, Data_01F_6557                        ; $5007: $11 $57 $65
    call Call_000_04A4                            ; $500A: $CD $A4 $04
    ld   de, Data_01F_6847                        ; $500D: $11 $47 $68
    call Call_000_04A4                            ; $5010: $CD $A4 $04
    ld   de, Data_01F_684F                        ; $5013: $11 $4F $68
    call Call_000_04A4                            ; $5016: $CD $A4 $04
    call Call_000_04D0                            ; $5019: $CD $D0 $04
    ld   a, $FF                                   ; $501C: $3E $FF
    ld   [$D368], a                               ; $501E: $EA $68 $D3
    ld   [$D3E3], a                               ; $5021: $EA $E3 $D3
    call Call_000_1500                            ; $5024: $CD $00 $15
    ld   a, $E4                                   ; $5027: $3E $E4
    ldh  [rBGP], a                                ; $5029: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $503D
    ld   a, $90                                   ; v1.1 $503F
    ldh  [$FF48], a                               ; v1.1 $5041
    ldh  [$FFAB], a                               ; v1.1 $5043
    ld   a, $D0                                   ; v1.1 $5045
    ldh  [$FF49], a                               ; v1.1 $5047
    ldh  [$FFAC], a                               ; v1.1 $5049
ELSE
    ld   a, $90                                   ; $502B: $3E $90
    ldh  [rOBP0], a                               ; $502D: $E0 $48
    ld   a, $D0                                   ; $502F: $3E $D0
    ldh  [rOBP1], a                               ; $5031: $E0 $49
ENDC
    ld   a, $00                                   ; $5033: $3E $00
    ldh  [rWY], a                                 ; $5035: $E0 $4A
    ld   a, $07                                   ; $5037: $3E $07
    ldh  [rWX], a                                 ; $5039: $E0 $4B
    ld   a, $E7                                   ; $503B: $3E $E7
    ldh  [rLCDC], a                               ; $503D: $E0 $40
    ld   a, $01                                   ; $503F: $3E $01
    ld   [$D27F], a                               ; $5041: $EA $7F $D2
    ld   [$D2D0], a                               ; $5044: $EA $D0 $D2
    ld   [$CFD2], a                               ; $5047: $EA $D2 $CF
    ld   a, $1F                                   ; $504A: $3E $1F
    ld   [$D368], a                               ; $504C: $EA $68 $D3
    ld   a, $48                                   ; $504F: $3E $48
    ld   [$D2C4], a                               ; $5051: $EA $C4 $D2
IF DEF(V11)
    ld   a, $A0                                   ; v1.1 $506C
    ld   [$D29D], a                               ; v1.1 $506E
ENDC
    ld   hl, CreditNamesKanji                     ; $5054: $21 $3F $42
    ASSERT DEF(HACK) || BANK(CreditNamesKanji) == $1D  ; read by the credits code in bank $1D
    ld   a, h                                     ; $5057: $7C
    ld   [$D2D1], a                               ; $5058: $EA $D1 $D2
    ld   a, l                                     ; $505B: $7D
    ld   [$D2D2], a                               ; $505C: $EA $D2 $D2
    ld   a, $02                                   ; $505F: $3E $02
    ld   [$D2B8], a                               ; $5061: $EA $B8 $D2
    ret                                           ; $5064: $C9


Call_01F_5065:
    xor  a                                        ; $5065: $AF
    ldh  [$FFA5], a                               ; $5066: $E0 $A5
    ldh  [$FFA3], a                               ; $5068: $E0 $A3
    ld   a, [$D27F]                               ; $506A: $FA $7F $D2
    dec  a                                        ; $506D: $3D
    ld   [$D27F], a                               ; $506E: $EA $7F $D2
    jr   nz, jr_01F_5092                          ; $5071: $20 $1F

    ld   a, $05                                   ; $5073: $3E $05
    ld   [$D27F], a                               ; $5075: $EA $7F $D2
    ld   hl, Data_01F_62C8                        ; $5078: $21 $C8 $62
    ld   d, $00                                   ; $507B: $16 $00
    ld   a, [$D273]                               ; $507D: $FA $73 $D2
    inc  a                                        ; $5080: $3C
    ld   [$D273], a                               ; $5081: $EA $73 $D2
    cp   $30                                      ; $5084: $FE $30
    jr   nz, jr_01F_508C                          ; $5086: $20 $04

    xor  a                                        ; $5088: $AF
    ld   [$D273], a                               ; $5089: $EA $73 $D2

jr_01F_508C:
    ld   e, a                                     ; $508C: $5F
    add  hl, de                                   ; $508D: $19
    ld   a, [hl]                                  ; $508E: $7E
    ld   [$D272], a                               ; $508F: $EA $72 $D2

jr_01F_5092:
    ld   a, [$D272]                               ; $5092: $FA $72 $D2
    dec  a                                        ; $5095: $3D
    ldh  [$FFA4], a                               ; $5096: $E0 $A4
    call Call_01F_57B1                            ; $5098: $CD $B1 $57
    call Call_000_04A4                            ; $509B: $CD $A4 $04
    ldh  a, [$FFA4]                               ; $509E: $F0 $A4
    inc  a                                        ; $50A0: $3C
    ldh  [$FFA4], a                               ; $50A1: $E0 $A4
    ld   de, Data_01F_6557                        ; $50A3: $11 $57 $65
    call Call_000_04A4                            ; $50A6: $CD $A4 $04
    ldh  a, [$FFA4]                               ; $50A9: $F0 $A4
    ld   b, a                                     ; $50AB: $47
    ld   [$D294], a                               ; $50AC: $EA $94 $D2
    ld   hl, $D290                                ; $50AF: $21 $90 $D2
    call Call_01F_56F9                            ; $50B2: $CD $F9 $56
    ldh  a, [$FFA4]                               ; $50B5: $F0 $A4
    add  b                                        ; $50B7: $80
    ldh  [$FFA4], a                               ; $50B8: $E0 $A4
    ld   de, Data_01F_6847                        ; $50BA: $11 $47 $68
    call Call_000_04A4                            ; $50BD: $CD $A4 $04
    ld   hl, $D292                                ; $50C0: $21 $92 $D2
    ld   a, [$D27E]                               ; $50C3: $FA $7E $D2
    xor  $01                                      ; $50C6: $EE $01
    ld   [$D27E], a                               ; $50C8: $EA $7E $D2
    call Call_01F_56F9                            ; $50CB: $CD $F9 $56
    ld   a, [$D294]                               ; $50CE: $FA $94 $D2
    ld   b, a                                     ; $50D1: $47
    ldh  a, [$FFA4]                               ; $50D2: $F0 $A4
    add  b                                        ; $50D4: $80
    ldh  [$FFA4], a                               ; $50D5: $E0 $A4
    ld   de, Data_01F_684F                        ; $50D7: $11 $4F $68
    call Call_000_04A4                            ; $50DA: $CD $A4 $04
    ld   a, [$D291]                               ; $50DD: $FA $91 $D2
    cp   $C0                                      ; $50E0: $FE $C0
    jr   nz, jr_01F_50EB                          ; $50E2: $20 $07

    xor  a                                        ; $50E4: $AF
    ld   [$D290], a                               ; $50E5: $EA $90 $D2
    ld   [$D291], a                               ; $50E8: $EA $91 $D2

jr_01F_50EB:
    ld   a, [$D293]                               ; $50EB: $FA $93 $D2
    cp   $80                                      ; $50EE: $FE $80
    jr   nz, jr_01F_5100                          ; $50F0: $20 $0E

    ld   a, [$D290]                               ; $50F2: $FA $90 $D2
    cp   $60                                      ; $50F5: $FE $60
    jr   z, jr_01F_5100                           ; $50F7: $28 $07

    xor  a                                        ; $50F9: $AF
    ld   [$D292], a                               ; $50FA: $EA $92 $D2
    ld   [$D293], a                               ; $50FD: $EA $93 $D2

jr_01F_5100:
    call Call_000_04D0                            ; $5100: $CD $D0 $04
    call Call_000_1A20                            ; $5103: $CD $20 $1A
    ld   a, [$CF50]                               ; $5106: $FA $50 $CF
    cp   $02                                      ; $5109: $FE $02
    ret  nz                                       ; $510B: $C0

Call_01F_510C:
Jump_01F_510C:
    ld   a, [$D2CE]                               ; $510C: $FA $CE $D2
    and  a                                        ; $510F: $A7
    ret  z                                        ; $5110: $C8

    ld   a, [$D281]                               ; $5111: $FA $81 $D2
    dec  a                                        ; $5114: $3D
    ld   [$D281], a                               ; $5115: $EA $81 $D2
    ret  nz                                       ; $5118: $C0

    ld   a, $07                                   ; $5119: $3E $07
    ld   [$D281], a                               ; $511B: $EA $81 $D2
    ld   a, [$D2D3]                               ; $511E: $FA $D3 $D2
    dec  a                                        ; $5121: $3D
    ld   [$D2D3], a                               ; $5122: $EA $D3 $D2
    ret  nz                                       ; $5125: $C0

    ld   a, $0E                                   ; $5126: $3E $0E
    ld   [$CFD1], a                               ; $5128: $EA $D1 $CF
    ld   a, $09                                   ; $512B: $3E $09
    ld   [$C0A0], a                               ; $512D: $EA $A0 $C0
    ld   a, $02                                   ; $5130: $3E $02
    ld   [$D2B8], a                               ; $5132: $EA $B8 $D2
    xor  a                                        ; $5135: $AF
    ld   [$D281], a                               ; $5136: $EA $81 $D2
    ld   [$D2D3], a                               ; $5139: $EA $D3 $D2
    ld   [$D2CE], a                               ; $513C: $EA $CE $D2
    ld   [$CFD2], a                               ; $513F: $EA $D2 $CF
    ret                                           ; $5142: $C9


Call_01F_5143:
    call Call_000_03E7                            ; $5143: $CD $E7 $03
    call Call_000_04EA                            ; $5146: $CD $EA $04
    ld_hl_asset Gfx_1F_70E1                       ; $5149: $21 $E1 $70
    decompress_ref call, DecompressPlanarRLE_AllTiles; $514C: $CD $58 $04
    ld_hl_asset Tilemap_1F_6FC8                   ; $514F: $21 $C8 $6F
    ld   bc, $9800                                ; $5152: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $5155: $CD $3B $04
    ld   a, $01                                   ; $5158: $3E $01
    ld   [$CFD2], a                               ; $515A: $EA $D2 $CF
    xor  a                                        ; $515D: $AF
    ldh  [rSCY], a                                ; $515E: $E0 $42
    ldh  [rSCX], a                                ; $5160: $E0 $43
    ldh  [$FFA1], a                               ; $5162: $E0 $A1
    ldh  [$FFA0], a                               ; $5164: $E0 $A0
    ldh  [$FFA3], a                               ; $5166: $E0 $A3
    ldh  [$FFA4], a                               ; $5168: $E0 $A4
    ldh  [$FFA5], a                               ; $516A: $E0 $A5
    ld   [$D2B8], a                               ; $516C: $EA $B8 $D2
    ld   [$D2D4], a                               ; $516F: $EA $D4 $D2
    ld   [$D2B8], a                               ; $5172: $EA $B8 $D2
    ld   de, Data_01F_69DF                        ; $5175: $11 $DF $69
    call Call_000_04A4                            ; $5178: $CD $A4 $04
    ld   de, Data_01F_6A4F                        ; $517B: $11 $4F $6A
    call Call_000_04A4                            ; $517E: $CD $A4 $04
    call Call_000_04D0                            ; $5181: $CD $D0 $04
    ld   a, $FF                                   ; $5184: $3E $FF
    ld   [$D368], a                               ; $5186: $EA $68 $D3
    ld   [$D3E3], a                               ; $5189: $EA $E3 $D3
    call Call_000_1500                            ; $518C: $CD $00 $15
    ld   a, $E4                                   ; $518F: $3E $E4
    ldh  [rBGP], a                                ; $5191: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $51B0
    ldh  [$FF48], a                               ; v1.1 $51B2
    ldh  [$FFAB], a                               ; v1.1 $51B4
    ld   a, $D0                                   ; v1.1 $51B6
    ldh  [$FF49], a                               ; v1.1 $51B8
    ldh  [$FFAC], a                               ; v1.1 $51BA
ELSE
    ldh  [rOBP0], a                               ; $5193: $E0 $48
    ld   a, $D0                                   ; $5195: $3E $D0
    ldh  [rOBP1], a                               ; $5197: $E0 $49
ENDC
    ld   a, $C3                                   ; $5199: $3E $C3
    ldh  [rLCDC], a                               ; $519B: $E0 $40
    ldh  a, [rIE]                                 ; $519D: $F0 $FF
    res  1, a                                     ; $519F: $CB $8F
    ldh  [rIE], a                                 ; $51A1: $E0 $FF
    ld   a, $02                                   ; $51A3: $3E $02
    ld   [$D368], a                               ; $51A5: $EA $68 $D3
    ret                                           ; $51A8: $C9


Call_01F_51A9:
    ldh  a, [$FF81]                               ; $51A9: $F0 $81
    and  a                                        ; $51AB: $A7
    jr   z, jr_01F_51B1                           ; $51AC: $28 $03

    call Call_01F_51C8                            ; $51AE: $CD $C8 $51

jr_01F_51B1:
    xor  a                                        ; $51B1: $AF
    ldh  [$FFA5], a                               ; $51B2: $E0 $A5
    ldh  [$FFA4], a                               ; $51B4: $E0 $A4
    ldh  [$FFA3], a                               ; $51B6: $E0 $A3
    call Call_01F_59A6                            ; $51B8: $CD $A6 $59
    call Call_000_04A4                            ; $51BB: $CD $A4 $04
    call Call_01F_5971                            ; $51BE: $CD $71 $59
    call Call_000_04A4                            ; $51C1: $CD $A4 $04
    call Call_000_04D0                            ; $51C4: $CD $D0 $04
    ret                                           ; $51C7: $C9


Call_01F_51C8:
Jump_01F_51C8:
    ld   a, $FF                                   ; $51C8: $3E $FF
    ld   [$CFD1], a                               ; $51CA: $EA $D1 $CF
    ld   a, $09                                   ; $51CD: $3E $09
    ld   [$C0A0], a                               ; $51CF: $EA $A0 $C0
    ret                                           ; $51D2: $C9


Call_01F_51D3:
    call Call_000_03E7                            ; $51D3: $CD $E7 $03
    call Call_000_04EA                            ; $51D6: $CD $EA $04
    ld   a, $FF                                   ; $51D9: $3E $FF
    ld   [$D368], a                               ; $51DB: $EA $68 $D3
    ld   [$D3E3], a                               ; $51DE: $EA $E3 $D3
    call Call_000_1500                            ; $51E1: $CD $00 $15
    ld   a, $01                                   ; $51E4: $3E $01
    ld   [$CFD2], a                               ; $51E6: $EA $D2 $CF
    xor  a                                        ; $51E9: $AF
    ldh  [$FFA5], a                               ; $51EA: $E0 $A5
    ldh  [$FFA4], a                               ; $51EC: $E0 $A4
    ldh  [$FFA3], a                               ; $51EE: $E0 $A3
    ld   [$D29C], a                               ; $51F0: $EA $9C $D2
    ld   [$D2D4], a                               ; $51F3: $EA $D4 $D2
    ldh  a, [rDIV]                                ; $51F6: $F0 $04
    and  $07                                      ; $51F8: $E6 $07
    cp   $01                                      ; $51FA: $FE $01
    jr   z, jr_01F_5216                           ; $51FC: $28 $18

    cp   $02                                      ; $51FE: $FE $02
    jr   z, jr_01F_522D                           ; $5200: $28 $2B

    cp   $03                                      ; $5202: $FE $03
    jr   z, jr_01F_522D                           ; $5204: $28 $27

    cp   $04                                      ; $5206: $FE $04
    jr   z, jr_01F_5244                           ; $5208: $28 $3A

    cp   $05                                      ; $520A: $FE $05
    jr   z, jr_01F_525B                           ; $520C: $28 $4D

    cp   $06                                      ; $520E: $FE $06
    jr   z, jr_01F_5272                           ; $5210: $28 $60

    cp   $07                                      ; $5212: $FE $07
    jr   z, jr_01F_5272                           ; $5214: $28 $5C

jr_01F_5216:
    call Call_000_1A48                            ; $5216: $CD $48 $1A
    ld   bc, $8000                                ; $5219: $01 $00 $80
    ld   de, $8200                                ; $521C: $11 $00 $82
    call Call_000_1A5F                            ; $521F: $CD $5F $1A
    call Call_000_1A76                            ; $5222: $CD $76 $1A
    ld   de, Data_01F_6A6F                        ; $5225: $11 $6F $6A
    call Call_000_04A4                            ; $5228: $CD $A4 $04
    jr   jr_01F_5287                              ; $522B: $18 $5A

jr_01F_522D:
    call Call_000_1A90                            ; $522D: $CD $90 $1A
    ld   bc, $8000                                ; $5230: $01 $00 $80
    ld   de, $8200                                ; $5233: $11 $00 $82
    call Call_000_1AA7                            ; $5236: $CD $A7 $1A
    call Call_000_1ABE                            ; $5239: $CD $BE $1A
    ld   de, Data_01F_6A9F                        ; $523C: $11 $9F $6A
    call Call_000_04A4                            ; $523F: $CD $A4 $04
    jr   jr_01F_5287                              ; $5242: $18 $43

jr_01F_5244:
    call Call_000_1AD8                            ; $5244: $CD $D8 $1A
    ld   bc, $8000                                ; $5247: $01 $00 $80
    ld   de, $8200                                ; $524A: $11 $00 $82
    call Call_000_1AEF                            ; $524D: $CD $EF $1A
    call Call_000_1B06                            ; $5250: $CD $06 $1B
    ld   de, Data_01F_6B1F                        ; $5253: $11 $1F $6B
    call Call_000_04A4                            ; $5256: $CD $A4 $04
    jr   jr_01F_5287                              ; $5259: $18 $2C

jr_01F_525B:
    call Call_000_1B20                            ; $525B: $CD $20 $1B
    ld   bc, $8000                                ; $525E: $01 $00 $80
    ld   de, $8200                                ; $5261: $11 $00 $82
    call Call_000_1B37                            ; $5264: $CD $37 $1B
    call Call_000_1B4E                            ; $5267: $CD $4E $1B
    ld   de, jr_01F_6B97                          ; $526A: $11 $97 $6B
    call Call_000_04A4                            ; $526D: $CD $A4 $04
    jr   jr_01F_5287                              ; $5270: $18 $15

jr_01F_5272:
    call Call_000_1B68                            ; $5272: $CD $68 $1B
    ld   bc, $8000                                ; $5275: $01 $00 $80
    ld   de, $8200                                ; $5278: $11 $00 $82
    call Call_000_1B7F                            ; $527B: $CD $7F $1B
    call Call_000_1B96                            ; $527E: $CD $96 $1B
    ld   de, Data_01F_6BE7                        ; $5281: $11 $E7 $6B
    call Call_000_04A4                            ; $5284: $CD $A4 $04

jr_01F_5287:
    ld   bc, $8800                                ; $5287: $01 $00 $88
    ld   de, $9000                                ; $528A: $11 $00 $90
    call Call_000_19CA                            ; $528D: $CD $CA $19
    ld   a, $05                                   ; $5290: $3E $05
    ld   [$D281], a                               ; $5292: $EA $81 $D2
    ld   a, $FF                                   ; $5295: $3E $FF
    ld   [$D2D3], a                               ; $5297: $EA $D3 $D2
    ld   a, $E4                                   ; $529A: $3E $E4
    ldh  [rBGP], a                                ; $529C: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $52C1
    ldh  [$FF48], a                               ; v1.1 $52C3
    ldh  [$FFAB], a                               ; v1.1 $52C5
    ld   a, $D0                                   ; v1.1 $52C7
    ldh  [$FF49], a                               ; v1.1 $52C9
    ldh  [$FFAC], a                               ; v1.1 $52CB
ELSE
    ldh  [rOBP0], a                               ; $529E: $E0 $48
    ld   a, $D0                                   ; $52A0: $3E $D0
    ldh  [rOBP1], a                               ; $52A2: $E0 $49
ENDC
    ld   a, $00                                   ; $52A4: $3E $00
    ldh  [rWY], a                                 ; $52A6: $E0 $4A
    ld   a, $07                                   ; $52A8: $3E $07
    ldh  [rWX], a                                 ; $52AA: $E0 $4B
    ld   a, $4F                                   ; $52AC: $3E $4F
    ldh  [rLYC], a                                ; $52AE: $E0 $45
    ld   a, $40                                   ; $52B0: $3E $40
    ldh  [rSTAT], a                               ; $52B2: $E0 $41
    ldh  a, [rIE]                                 ; $52B4: $F0 $FF
    set  1, a                                     ; $52B6: $CB $CF
    ldh  [rIE], a                                 ; $52B8: $E0 $FF
    ld   a, $E3                                   ; $52BA: $3E $E3
    ldh  [rLCDC], a                               ; $52BC: $E0 $40
    call Call_000_04D0                            ; $52BE: $CD $D0 $04
IF DEF(V11)
    ld   a, $A0                                   ; v1.1 $52EA
ELSE
    ld   a, $05                                   ; $52C1: $3E $05
ENDC
    ld   [$D29D], a                               ; $52C3: $EA $9D $D2
    ld   a, $48                                   ; $52C6: $3E $48
    ld   [$D2C4], a                               ; $52C8: $EA $C4 $D2
    ld   a, [$C0A0]                               ; $52CB: $FA $A0 $C0
    cp   $0C                                      ; $52CE: $FE $0C
    jr   z, jr_01F_52E1                           ; $52D0: $28 $0F

IF DEF(HACK)
    ld   hl, CreditNamesHiragana | $8000          ; bit 15: tells HackCreditNameTile_1D it's this list
ELSE
    ld   hl, CreditNamesHiragana                  ; $52D2: $21 $CF $5E
    ASSERT BANK(CreditNamesHiragana) == $1D  ; read by the credits code in bank $1D
ENDC
    ld   a, $1F                                   ; $52D5: $3E $1F
    ld   [$D368], a                               ; $52D7: $EA $68 $D3
    ld   a, $03                                   ; $52DA: $3E $03
    ld   [$D2D0], a                               ; $52DC: $EA $D0 $D2
    jr   jr_01F_52EE                              ; $52DF: $18 $0D

jr_01F_52E1:
    ld   hl, CreditNamesKanji                     ; $52E1: $21 $3F $42
    ASSERT DEF(HACK) || BANK(CreditNamesKanji) == $1D  ; read by the credits code in bank $1D
    ld   a, $23                                   ; $52E4: $3E $23
    ld   [$D368], a                               ; $52E6: $EA $68 $D3
    ld   a, $02                                   ; $52E9: $3E $02
    ld   [$D2D0], a                               ; $52EB: $EA $D0 $D2

jr_01F_52EE:
    ld   a, h                                     ; $52EE: $7C
    ld   [$D2D1], a                               ; $52EF: $EA $D1 $D2
    ld   a, l                                     ; $52F2: $7D
    ld   [$D2D2], a                               ; $52F3: $EA $D2 $D2
    ld   a, $02                                   ; $52F6: $3E $02
    ld   [$D2B8], a                               ; $52F8: $EA $B8 $D2
    ret                                           ; $52FB: $C9


Call_01F_52FC:
    call Call_000_1A20                            ; $52FC: $CD $20 $1A
    ld   a, [$C0A3]                               ; $52FF: $FA $A3 $C0
    and  a                                        ; $5302: $A7
    ret  nz                                       ; $5303: $C0

    call Call_01F_510C                            ; $5304: $CD $0C $51
    ret                                           ; $5307: $C9


Call_01F_5308:
    call Call_000_03E7                            ; $5308: $CD $E7 $03
    call Call_000_04EA                            ; $530B: $CD $EA $04
    ld   bc, $8800                                ; $530E: $01 $00 $88
    ld   de, $9000                                ; $5311: $11 $00 $90
    call Call_000_19CA                            ; $5314: $CD $CA $19
    xor  a                                        ; $5317: $AF
    ldh  [$FFA5], a                               ; $5318: $E0 $A5
    ldh  [$FFA4], a                               ; $531A: $E0 $A4
    ldh  [$FFA3], a                               ; $531C: $E0 $A3
    ldh  [$FFA1], a                               ; $531E: $E0 $A1
    ldh  [rSCY], a                                ; $5320: $E0 $42
    ldh  [$FFA0], a                               ; $5322: $E0 $A0
    ldh  [rSCX], a                                ; $5324: $E0 $43
    ld   [$D29C], a                               ; $5326: $EA $9C $D2
    ld   [$D2D4], a                               ; $5329: $EA $D4 $D2
    ld   a, $05                                   ; $532C: $3E $05
    ld   [$D281], a                               ; $532E: $EA $81 $D2
    ld   a, $FF                                   ; $5331: $3E $FF
    ld   [$D2D3], a                               ; $5333: $EA $D3 $D2
IF DEF(V11)
    ld   a, $A0                                   ; v1.1 $535F
    ld   [$D29D], a                               ; v1.1 $5361
ENDC
    ld   a, $01                                   ; $5336: $3E $01
    ld   [$CFD2], a                               ; $5338: $EA $D2 $CF
    ld   a, $04                                   ; $533B: $3E $04
    ld   [$D2D0], a                               ; $533D: $EA $D0 $D2
    ld   a, $FF                                   ; $5340: $3E $FF
    ld   [$D368], a                               ; $5342: $EA $68 $D3
    ld   [$D3E3], a                               ; $5345: $EA $E3 $D3
    call Call_000_1500                            ; $5348: $CD $00 $15
    ld   a, $E4                                   ; $534B: $3E $E4
    ldh  [rBGP], a                                ; $534D: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $537D
    ld   a, $90                                   ; v1.1 $537F
    ldh  [$FF48], a                               ; v1.1 $5381
    ldh  [$FFAB], a                               ; v1.1 $5383
    ld   a, $D0                                   ; v1.1 $5385
    ldh  [$FF49], a                               ; v1.1 $5387
    ldh  [$FFAC], a                               ; v1.1 $5389
ELSE
    ld   a, $90                                   ; $534F: $3E $90
    ldh  [rOBP0], a                               ; $5351: $E0 $48
    ld   a, $D0                                   ; $5353: $3E $D0
    ldh  [rOBP1], a                               ; $5355: $E0 $49
ENDC
    ld   a, $00                                   ; $5357: $3E $00
    ldh  [rWY], a                                 ; $5359: $E0 $4A
    ld   a, $07                                   ; $535B: $3E $07
    ldh  [rWX], a                                 ; $535D: $E0 $4B
    call Call_000_0C69                            ; $535F: $CD $69 $0C
    ld   a, $4F                                   ; $5362: $3E $4F
    ldh  [rLYC], a                                ; $5364: $E0 $45
    ld   a, $40                                   ; $5366: $3E $40
    ldh  [rSTAT], a                               ; $5368: $E0 $41
    ldh  a, [rIE]                                 ; $536A: $F0 $FF
    set  1, a                                     ; $536C: $CB $CF
    ldh  [rIE], a                                 ; $536E: $E0 $FF
    ld   a, $E3                                   ; $5370: $3E $E3
    ldh  [rLCDC], a                               ; $5372: $E0 $40
    ld   a, $1F                                   ; $5374: $3E $1F
    ld   [$D368], a                               ; $5376: $EA $68 $D3
    ld   a, $48                                   ; $5379: $3E $48
    ld   [$D2C4], a                               ; $537B: $EA $C4 $D2
    ld   hl, CreditNamesKatakana                  ; $537E: $21 $44 $42
    ASSERT DEF(HACK) || BANK(CreditNamesKatakana) == $1C  ; read by the credits code in bank $1C
    ld   a, h                                     ; $5381: $7C
    ld   [$D2D1], a                               ; $5382: $EA $D1 $D2
    ld   a, l                                     ; $5385: $7D
    ld   [$D2D2], a                               ; $5386: $EA $D2 $D2
    ld   a, $02                                   ; $5389: $3E $02
    ld   [$D2B8], a                               ; $538B: $EA $B8 $D2
    ret                                           ; $538E: $C9


Call_01F_538F:
    call Call_000_1C3A                            ; $538F: $CD $3A $1C
    call Call_000_0C7D                            ; $5392: $CD $7D $0C
    jp   Jump_01F_510C                            ; $5395: $C3 $0C $51


Call_01F_5398:
    ld   a, [$CFD2]                               ; $5398: $FA $D2 $CF
    and  a                                        ; $539B: $A7
    jr   z, jr_01F_53A9                           ; $539C: $28 $0B

    ldh  a, [$FF81]                               ; $539E: $F0 $81
    and  a                                        ; $53A0: $A7
    ret  z                                        ; $53A1: $C8

    xor  a                                        ; $53A2: $AF
    ld   [$CFD2], a                               ; $53A3: $EA $D2 $CF
    jp   Jump_01F_51C8                            ; $53A6: $C3 $C8 $51


jr_01F_53A9:
    call Call_000_03E7                            ; $53A9: $CD $E7 $03
    call Call_000_04EA                            ; $53AC: $CD $EA $04
    call Call_000_03DC                            ; $53AF: $CD $DC $03
    call Call_000_1BB0                            ; $53B2: $CD $B0 $1B
    ld   a, [$D2D0]                               ; $53B5: $FA $D0 $D2
    cp   $02                                      ; $53B8: $FE $02
    jr   z, jr_01F_53CC                           ; $53BA: $28 $10

    cp   $03                                      ; $53BC: $FE $03
    jr   z, jr_01F_53D4                           ; $53BE: $28 $14

    cp   $04                                      ; $53C0: $FE $04
    jr   z, jr_01F_53DC                           ; $53C2: $28 $18

    ld   bc, $9800                                ; $53C4: $01 $00 $98
    call Call_000_1BF5                            ; $53C7: $CD $F5 $1B
    jr   jr_01F_53EB                              ; $53CA: $18 $1F

jr_01F_53CC:
    ld   bc, $9800                                ; $53CC: $01 $00 $98
    call Call_000_1BC7                            ; $53CF: $CD $C7 $1B
    jr   jr_01F_53EB                              ; $53D2: $18 $17

jr_01F_53D4:
    ld   bc, $9800                                ; $53D4: $01 $00 $98
    call Call_000_1BDE                            ; $53D7: $CD $DE $1B
    jr   jr_01F_53EB                              ; $53DA: $18 $0F

jr_01F_53DC:
    ld   bc, $8800                                ; $53DC: $01 $00 $88
    ld   de, $8E00                                ; $53DF: $11 $00 $8E
    call Call_000_1C62                            ; $53E2: $CD $62 $1C
    ld   bc, $9800                                ; $53E5: $01 $00 $98
    call Call_000_1C79                            ; $53E8: $CD $79 $1C

jr_01F_53EB:
    xor  a                                        ; $53EB: $AF
    ldh  [rSCY], a                                ; $53EC: $E0 $42
    ldh  [rSCX], a                                ; $53EE: $E0 $43
    ldh  [$FFA1], a                               ; $53F0: $E0 $A1
    ldh  [$FFA0], a                               ; $53F2: $E0 $A0
    ld   [$D2D0], a                               ; $53F4: $EA $D0 $D2
    ld   [$D2D4], a                               ; $53F7: $EA $D4 $D2
    ld   a, $01                                   ; $53FA: $3E $01
    ld   [$CFD2], a                               ; $53FC: $EA $D2 $CF
    ld   a, $FF                                   ; $53FF: $3E $FF
    ld   [$D368], a                               ; $5401: $EA $68 $D3
    ld   [$D3E3], a                               ; $5404: $EA $E3 $D3
    call Call_000_1500                            ; $5407: $CD $00 $15
    ld   a, $E4                                   ; $540A: $3E $E4
    ldh  [rBGP], a                                ; $540C: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $5442
    ldh  [$FF48], a                               ; v1.1 $5444
    ldh  [$FFAB], a                               ; v1.1 $5446
    ld   a, $D0                                   ; v1.1 $5448
    ldh  [$FF49], a                               ; v1.1 $544A
    ldh  [$FFAC], a                               ; v1.1 $544C
ELSE
    ldh  [rOBP0], a                               ; $540E: $E0 $48
    ld   a, $D0                                   ; $5410: $3E $D0
    ldh  [rOBP1], a                               ; $5412: $E0 $49
ENDC
    ld   a, $C3                                   ; $5414: $3E $C3
    ldh  [rLCDC], a                               ; $5416: $E0 $40
    ldh  a, [rIE]                                 ; $5418: $F0 $FF
    res  1, a                                     ; $541A: $CB $8F
    ldh  [rIE], a                                 ; $541C: $E0 $FF
    ld   a, $03                                   ; $541E: $3E $03
    ld   [$D368], a                               ; $5420: $EA $68 $D3
    ret                                           ; $5423: $C9


Call_01F_5424:
    ld   a, [$D2B5]                               ; $5424: $FA $B5 $D2
    rst  $28                                      ; $5427: $EF

    dw   Call_01F_5440                            ; $5428
    dw   Jump_01F_5497                            ; $542A
    dw   Jump_01F_54AA                            ; $542C
    dw   Jump_01F_54BD                            ; $542E
    dw   Jump_01F_54D0                            ; $5430
    dw   Jump_01F_54E3                            ; $5432
    dw   Jump_01F_54F6                            ; $5434
    dw   Jump_01F_5509                            ; $5436
    dw   Jump_01F_5589                            ; $5438
    dw   Jump_01F_560B                            ; $543A

    dw   Jump_01F_5633                            ; $543C
    dw   Jump_01F_5657                            ; $543E

Call_01F_5440:
    ld   a, $16                                   ; $5440: $3E $16
    ld   [$9812], a                               ; $5442: $EA $12 $98
    ld   [$9813], a                               ; $5445: $EA $13 $98
    ld   [$9830], a                               ; $5448: $EA $30 $98
    ld   [$9831], a                               ; $544B: $EA $31 $98
    ld   [$9832], a                               ; $544E: $EA $32 $98
    ld   [$9833], a                               ; $5451: $EA $33 $98
    ld   [$984E], a                               ; $5454: $EA $4E $98
    ld   [$984F], a                               ; $5457: $EA $4F $98
    ld   [$9850], a                               ; $545A: $EA $50 $98
    ld   [$9851], a                               ; $545D: $EA $51 $98
    ld   [$9852], a                               ; $5460: $EA $52 $98
    ld   [$9853], a                               ; $5463: $EA $53 $98
    ld   [$986C], a                               ; $5466: $EA $6C $98
    ld   [$986D], a                               ; $5469: $EA $6D $98
    ld   [$986E], a                               ; $546C: $EA $6E $98
    ld   [$986F], a                               ; $546F: $EA $6F $98
    ld   [$9870], a                               ; $5472: $EA $70 $98
    ld   [$9871], a                               ; $5475: $EA $71 $98
    ld   [$988A], a                               ; $5478: $EA $8A $98
    ld   [$988B], a                               ; $547B: $EA $8B $98
    ld   [$988C], a                               ; $547E: $EA $8C $98
    ld   [$988D], a                               ; $5481: $EA $8D $98
    ld   [$988E], a                               ; $5484: $EA $8E $98
    ld   [$988F], a                               ; $5487: $EA $8F $98
    ld   [$98AA], a                               ; $548A: $EA $AA $98
    ld   [$98AB], a                               ; $548D: $EA $AB $98
    ld   [$98AC], a                               ; $5490: $EA $AC $98
    ld   [$98AD], a                               ; $5493: $EA $AD $98
    ret                                           ; $5496: $C9


Jump_01F_5497:
    ld   bc, $8400                                ; $5497: $01 $00 $84
    ld   de, $8600                                ; $549A: $11 $00 $86
    call Call_000_1871                            ; $549D: $CD $71 $18
    ld   bc, $8600                                ; $54A0: $01 $00 $86
    ld   de, $8800                                ; $54A3: $11 $00 $88
    call Call_000_1888                            ; $54A6: $CD $88 $18
    ret                                           ; $54A9: $C9


Jump_01F_54AA:
    ld   bc, $8400                                ; $54AA: $01 $00 $84
    ld   de, $8600                                ; $54AD: $11 $00 $86
    call Call_000_1888                            ; $54B0: $CD $88 $18
    ld   bc, $8600                                ; $54B3: $01 $00 $86
    ld   de, $8800                                ; $54B6: $11 $00 $88
    call Call_000_189F                            ; $54B9: $CD $9F $18
    ret                                           ; $54BC: $C9


Jump_01F_54BD:
    ld   bc, $8400                                ; $54BD: $01 $00 $84
    ld   de, $8600                                ; $54C0: $11 $00 $86
    call Call_000_189F                            ; $54C3: $CD $9F $18
    ld   bc, $8600                                ; $54C6: $01 $00 $86
    ld   de, $8800                                ; $54C9: $11 $00 $88
    call Call_000_18B6                            ; $54CC: $CD $B6 $18
    ret                                           ; $54CF: $C9


Jump_01F_54D0:
    ld   bc, $8400                                ; $54D0: $01 $00 $84
    ld   de, $8600                                ; $54D3: $11 $00 $86
    call Call_000_18B6                            ; $54D6: $CD $B6 $18
    ld   bc, $8600                                ; $54D9: $01 $00 $86
    ld   de, $8800                                ; $54DC: $11 $00 $88
    call Call_000_18CD                            ; $54DF: $CD $CD $18
    ret                                           ; $54E2: $C9


Jump_01F_54E3:
    ld   bc, $8400                                ; $54E3: $01 $00 $84
    ld   de, $8600                                ; $54E6: $11 $00 $86
    call Call_000_18CD                            ; $54E9: $CD $CD $18
    ld   bc, $8600                                ; $54EC: $01 $00 $86
    ld   de, $8800                                ; $54EF: $11 $00 $88
    call Call_000_18E4                            ; $54F2: $CD $E4 $18
    ret                                           ; $54F5: $C9


Jump_01F_54F6:
    ld   bc, $8400                                ; $54F6: $01 $00 $84
    ld   de, $8600                                ; $54F9: $11 $00 $86
    call Call_000_18E4                            ; $54FC: $CD $E4 $18
    ld   bc, $8600                                ; $54FF: $01 $00 $86
    ld   de, $8800                                ; $5502: $11 $00 $88
    call Call_000_18FB                            ; $5505: $CD $FB $18
    ret                                           ; $5508: $C9


Jump_01F_5509:
    ld   bc, $8400                                ; $5509: $01 $00 $84
    ld   de, $8600                                ; $550C: $11 $00 $86
    call Call_000_18FB                            ; $550F: $CD $FB $18
    ld   bc, $8600                                ; $5512: $01 $00 $86
    ld   de, $8800                                ; $5515: $11 $00 $88
    call Call_000_1912                            ; $5518: $CD $12 $19
    ld   a, $16                                   ; $551B: $3E $16
    ld   [$9812], a                               ; $551D: $EA $12 $98
    ld   [$9813], a                               ; $5520: $EA $13 $98
    ld   [$9830], a                               ; $5523: $EA $30 $98
    ld   [$9831], a                               ; $5526: $EA $31 $98
    ld   [$9832], a                               ; $5529: $EA $32 $98
    ld   [$9833], a                               ; $552C: $EA $33 $98
    ld   [$984E], a                               ; $552F: $EA $4E $98
    ld   [$984F], a                               ; $5532: $EA $4F $98
    ld   [$9850], a                               ; $5535: $EA $50 $98
    ld   [$9851], a                               ; $5538: $EA $51 $98
    ld   [$986C], a                               ; $553B: $EA $6C $98
    ld   [$986D], a                               ; $553E: $EA $6D $98
    ld   [$986E], a                               ; $5541: $EA $6E $98
    ld   [$986F], a                               ; $5544: $EA $6F $98
    ld   [$988A], a                               ; $5547: $EA $8A $98
    ld   [$988B], a                               ; $554A: $EA $8B $98
    ld   [$988C], a                               ; $554D: $EA $8C $98
    ld   [$988D], a                               ; $5550: $EA $8D $98
    ld   [$988E], a                               ; $5553: $EA $8E $98
    ld   [$98AA], a                               ; $5556: $EA $AA $98
    ld   [$98AB], a                               ; $5559: $EA $AB $98
    ld   [$98AC], a                               ; $555C: $EA $AC $98
    ld   [$98AD], a                               ; $555F: $EA $AD $98
    xor  a                                        ; $5562: $AF
    ldh  [$FFA5], a                               ; $5563: $E0 $A5
    ldh  [$FFA4], a                               ; $5565: $E0 $A4
    ldh  [$FFA3], a                               ; $5567: $E0 $A3
    ld   [$D274], a                               ; $5569: $EA $74 $D2
    ld   [$D275], a                               ; $556C: $EA $75 $D2
    ld   de, Data_01F_650F                        ; $556F: $11 $0F $65
    call Call_000_04A4                            ; $5572: $CD $A4 $04
    ld   de, Data_01F_6627                        ; $5575: $11 $27 $66
    call Call_000_04A4                            ; $5578: $CD $A4 $04
    ld   a, $0A                                   ; $557B: $3E $0A
    ld   [$D270], a                               ; $557D: $EA $70 $D2
    ld   a, $1D                                   ; $5580: $3E $1D
    ld   [$D368], a                               ; $5582: $EA $68 $D3
    pop  bc                                       ; $5585: $C1
    jp   Jump_01F_411D                            ; $5586: $C3 $1D $41


Jump_01F_5589:
    ld   bc, $8400                                ; $5589: $01 $00 $84
    ld   de, $8600                                ; $558C: $11 $00 $86
    call Call_000_1957                            ; $558F: $CD $57 $19
    ld   bc, $8600                                ; $5592: $01 $00 $86
    ld   de, $8800                                ; $5595: $11 $00 $88
    call Call_000_196E                            ; $5598: $CD $6E $19
    ld   a, [$D2B7]                               ; $559B: $FA $B7 $D2
    and  a                                        ; $559E: $A7
    jr   z, jr_01F_55A8                           ; $559F: $28 $07

    ld   a, $1B                                   ; $55A1: $3E $1B
    ld   [$D368], a                               ; $55A3: $EA $68 $D3
    jr   jr_01F_55AD                              ; $55A6: $18 $05

jr_01F_55A8:
    ld   a, $1E                                   ; $55A8: $3E $1E
    ld   [$D368], a                               ; $55AA: $EA $68 $D3

Jump_01F_55AD:
jr_01F_55AD:
    ld   bc, $8300                                ; $55AD: $01 $00 $83
    ld   de, $8400                                ; $55B0: $11 $00 $84
    call Call_000_1929                            ; $55B3: $CD $29 $19
    ld   bc, $9100                                ; $55B6: $01 $00 $91
    ld   de, $9300                                ; $55B9: $11 $00 $93
    call Call_000_1940                            ; $55BC: $CD $40 $19
    ld_hl_asset Tilemap_1F_6D35                   ; $55BF: $21 $35 $6D
    ld   bc, $9800                                ; $55C2: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $55C5: $CD $3B $04
    ld   a, $F8                                   ; $55C8: $3E $F8
    ldh  [$FFA4], a                               ; $55CA: $E0 $A4
    ld   [$D278], a                               ; $55CC: $EA $78 $D2
    ld   a, $10                                   ; $55CF: $3E $10
    ldh  [$FFA3], a                               ; $55D1: $E0 $A3
    ld   [$D279], a                               ; $55D3: $EA $79 $D2
    ld   de, Data_01F_6473                        ; $55D6: $11 $73 $64
    call Call_000_04A4                            ; $55D9: $CD $A4 $04
    ld   a, $D8                                   ; $55DC: $3E $D8
    ld   [$D27B], a                               ; $55DE: $EA $7B $D2
    ldh  [$FFA4], a                               ; $55E1: $E0 $A4
    ld   a, $50                                   ; $55E3: $3E $50
    ld   [$D27C], a                               ; $55E5: $EA $7C $D2
    ldh  [$FFA3], a                               ; $55E8: $E0 $A3
    ld   de, Data_01F_66D3                        ; $55EA: $11 $D3 $66
    call Call_000_04A4                            ; $55ED: $CD $A4 $04
    ld   a, $17                                   ; $55F0: $3E $17
    ld   [$D270], a                               ; $55F2: $EA $70 $D2

Jump_01F_55F5:
    call Call_000_04D0                            ; $55F5: $CD $D0 $04
    ld   a, $E4                                   ; $55F8: $3E $E4
    ldh  [rBGP], a                                ; $55FA: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $5636
    ldh  [$FF48], a                               ; v1.1 $5638
    ldh  [$FFAB], a                               ; v1.1 $563A
    ld   a, $D0                                   ; v1.1 $563C
    ldh  [$FF49], a                               ; v1.1 $563E
    ldh  [$FFAC], a                               ; v1.1 $5640
ELSE
    ldh  [rOBP0], a                               ; $55FC: $E0 $48
    ld   a, $D0                                   ; $55FE: $3E $D0
    ldh  [rOBP1], a                               ; $5600: $E0 $49
ENDC
    ld   a, $40                                   ; $5602: $3E $40
    ld   a, [$D27F]                               ; $5604: $FA $7F $D2
    pop  bc                                       ; $5607: $C1
    jp   Jump_01F_412C                            ; $5608: $C3 $2C $41


Jump_01F_560B:
    ld   bc, $8400                                ; $560B: $01 $00 $84
    ld   de, $8600                                ; $560E: $11 $00 $86
    call Call_000_196E                            ; $5611: $CD $6E $19
    ld   bc, $8600                                ; $5614: $01 $00 $86
    ld   de, $8800                                ; $5617: $11 $00 $88
    call Call_000_1985                            ; $561A: $CD $85 $19
    ld   a, [$D2B7]                               ; $561D: $FA $B7 $D2
    and  a                                        ; $5620: $A7
    jr   nz, jr_01F_562B                          ; $5621: $20 $08

    ld   a, $1E                                   ; $5623: $3E $1E
    ld   [$D368], a                               ; $5625: $EA $68 $D3
    jp   Jump_01F_55AD                            ; $5628: $C3 $AD $55


jr_01F_562B:
    ld   a, $1B                                   ; $562B: $3E $1B
    ld   [$D368], a                               ; $562D: $EA $68 $D3
    jp   Jump_01F_55AD                            ; $5630: $C3 $AD $55


Jump_01F_5633:
    ld   bc, $8400                                ; $5633: $01 $00 $84
    ld   de, $8600                                ; $5636: $11 $00 $86
    call Call_000_1985                            ; $5639: $CD $85 $19
    ld   bc, $8600                                ; $563C: $01 $00 $86
    ld   de, $8800                                ; $563F: $11 $00 $88
    call Call_000_199C                            ; $5642: $CD $9C $19
    ld   a, [$D2B7]                               ; $5645: $FA $B7 $D2
    and  a                                        ; $5648: $A7
    jr   z, jr_01F_5650                           ; $5649: $28 $05

    ld   a, $1B                                   ; $564B: $3E $1B
    ld   [$D368], a                               ; $564D: $EA $68 $D3

jr_01F_5650:
    xor  a                                        ; $5650: $AF
    ld   [$D28E], a                               ; $5651: $EA $8E $D2
    jp   Jump_01F_55AD                            ; $5654: $C3 $AD $55


Jump_01F_5657:
    ld   bc, $8400                                ; $5657: $01 $00 $84
    ld   de, $8600                                ; $565A: $11 $00 $86
    call Call_000_1985                            ; $565D: $CD $85 $19
    ld   bc, $8600                                ; $5660: $01 $00 $86
    ld   de, $8800                                ; $5663: $11 $00 $88
    call Call_000_199C                            ; $5666: $CD $9C $19
    ld   bc, $9100                                ; $5669: $01 $00 $91
    ld   de, $9300                                ; $566C: $11 $00 $93
    call Call_000_1940                            ; $566F: $CD $40 $19
    ld_hl_asset Tilemap_1F_6D35                   ; $5672: $21 $35 $6D
    ld   bc, $9800                                ; $5675: $01 $00 $98
    decompress_ref call, DecompressRLE            ; $5678: $CD $3B $04
    ld   a, $38                                   ; $567B: $3E $38
    ldh  [$FFA1], a                               ; $567D: $E0 $A1
    ldh  [rSCY], a                                ; $567F: $E0 $42
    ld   a, $40                                   ; $5681: $3E $40
    ldh  [$FFA0], a                               ; $5683: $E0 $A0
    ldh  [rSCX], a                                ; $5685: $E0 $43
    ld   hl, $98E8                                ; $5687: $21 $E8 $98
    ld   c, $06                                   ; $568A: $0E $06

jr_01F_568C:
    ld   b, $0B                                   ; $568C: $06 $0B
    ld   a, $10                                   ; $568E: $3E $10

jr_01F_5690:
    ld   [hl+], a                                 ; $5690: $22
    dec  b                                        ; $5691: $05
    jr   nz, jr_01F_5690                          ; $5692: $20 $FC

    ld   d, $00                                   ; $5694: $16 $00
    ld   e, $15                                   ; $5696: $1E $15
    add  hl, de                                   ; $5698: $19
    dec  c                                        ; $5699: $0D
    jr   nz, jr_01F_568C                          ; $569A: $20 $F0

    ld   hl, $98EC                                ; $569C: $21 $EC $98
    ld   c, $07                                   ; $569F: $0E $07

jr_01F_56A1:
    ld   b, $07                                   ; $56A1: $06 $07
    ld   a, $7F                                   ; $56A3: $3E $7F

jr_01F_56A5:
    ld   [hl+], a                                 ; $56A5: $22
    dec  b                                        ; $56A6: $05
    jr   nz, jr_01F_56A5                          ; $56A7: $20 $FC

    ld   d, $00                                   ; $56A9: $16 $00
    ld   e, $19                                   ; $56AB: $1E $19
    add  hl, de                                   ; $56AD: $19
    dec  c                                        ; $56AE: $0D
    jr   nz, jr_01F_56A1                          ; $56AF: $20 $F0

    ld   b, $07                                   ; $56B1: $06 $07
    ld   hl, $99CC                                ; $56B3: $21 $CC $99
    ld   a, $8F                                   ; $56B6: $3E $8F

jr_01F_56B8:
    ld   [hl+], a                                 ; $56B8: $22
    dec  b                                        ; $56B9: $05
    jr   nz, jr_01F_56B8                          ; $56BA: $20 $FC

    ld   a, $1A                                   ; $56BC: $3E $1A
    ldh  [$FFA4], a                               ; $56BE: $E0 $A4
    ld   [$D278], a                               ; $56C0: $EA $78 $D2
    xor  a                                        ; $56C3: $AF
    ldh  [$FFA3], a                               ; $56C4: $E0 $A3
    ld   [$D279], a                               ; $56C6: $EA $79 $D2
    ld   de, Data_01F_64E3                        ; $56C9: $11 $E3 $64
    call Call_000_04A4                            ; $56CC: $CD $A4 $04
    ld   a, $B0                                   ; $56CF: $3E $B0
    ld   [$D28E], a                               ; $56D1: $EA $8E $D2
    ld   de, Data_01F_67CB                        ; $56D4: $11 $CB $67
    call Call_000_04A4                            ; $56D7: $CD $A4 $04
    ld   a, $20                                   ; $56DA: $3E $20
    ld   [$D270], a                               ; $56DC: $EA $70 $D2
    ld   a, [$D2B7]                               ; $56DF: $FA $B7 $D2
    and  a                                        ; $56E2: $A7
    jr   z, jr_01F_56EC                           ; $56E3: $28 $07

    ld   a, $20                                   ; $56E5: $3E $20
    ld   [$D368], a                               ; $56E7: $EA $68 $D3
    jr   jr_01F_56F6                              ; $56EA: $18 $0A

jr_01F_56EC:
    ld   a, $01                                   ; $56EC: $3E $01
    ld   [$D370], a                               ; $56EE: $EA $70 $D3
    ld   a, $FE                                   ; $56F1: $3E $FE
    ld   [$D29E], a                               ; $56F3: $EA $9E $D2

jr_01F_56F6:
    jp   Jump_01F_55F5                            ; $56F6: $C3 $F5 $55


Call_01F_56F9:
    ld   a, [$D27E]                               ; $56F9: $FA $7E $D2
    dec  a                                        ; $56FC: $3D
    ld   [$D27E], a                               ; $56FD: $EA $7E $D2
    jr   z, jr_01F_570E                           ; $5700: $28 $0C

    ld   a, $01                                   ; $5702: $3E $01
    ld   [$D27E], a                               ; $5704: $EA $7E $D2
    ld   a, [hl]                                  ; $5707: $7E
    dec  a                                        ; $5708: $3D
    ld   [hl+], a                                 ; $5709: $22
    ld   a, [hl]                                  ; $570A: $7E
    inc  a                                        ; $570B: $3C
    inc  a                                        ; $570C: $3C
    ld   [hl-], a                                 ; $570D: $32

jr_01F_570E:
    ld   a, [hl+]                                 ; $570E: $2A
    ldh  [$FFA4], a                               ; $570F: $E0 $A4
    ld   a, [hl]                                  ; $5711: $7E
    ldh  [$FFA3], a                               ; $5712: $E0 $A3
    ret                                           ; $5714: $C9


Call_01F_5715:
    ld   a, [$D27E]                               ; $5715: $FA $7E $D2
    dec  a                                        ; $5718: $3D
    ld   [$D27E], a                               ; $5719: $EA $7E $D2
    jr   z, jr_01F_572A                           ; $571C: $28 $0C

    ld   a, $01                                   ; $571E: $3E $01
    ld   [$D27E], a                               ; $5720: $EA $7E $D2
    ld   a, [hl]                                  ; $5723: $7E
    inc  a                                        ; $5724: $3C
    ld   [hl+], a                                 ; $5725: $22
    ld   a, [hl]                                  ; $5726: $7E
    dec  a                                        ; $5727: $3D
    dec  a                                        ; $5728: $3D
    ld   [hl-], a                                 ; $5729: $32

jr_01F_572A:
    ld   a, [hl+]                                 ; $572A: $2A
    ldh  [$FFA4], a                               ; $572B: $E0 $A4
    ld   a, [hl]                                  ; $572D: $7E
    ldh  [$FFA3], a                               ; $572E: $E0 $A3
    ret                                           ; $5730: $C9


    ld   a, [$D27E]                               ; $5731: $FA $7E $D2
    dec  a                                        ; $5734: $3D
    ld   [$D27E], a                               ; $5735: $EA $7E $D2
    jr   z, jr_01F_574C                           ; $5738: $28 $12

    ld   a, $01                                   ; $573A: $3E $01
    ld   [$D27E], a                               ; $573C: $EA $7E $D2
    ldh  a, [$FFA9]                               ; $573F: $F0 $A9
    and  $01                                      ; $5741: $E6 $01
    jr   z, jr_01F_574C                           ; $5743: $28 $07

    ld   a, [hl]                                  ; $5745: $7E
    dec  a                                        ; $5746: $3D
    ld   [hl+], a                                 ; $5747: $22
    ld   a, [hl]                                  ; $5748: $7E
    inc  a                                        ; $5749: $3C
    inc  a                                        ; $574A: $3C
    ld   [hl-], a                                 ; $574B: $32

jr_01F_574C:
    ld   a, [hl+]                                 ; $574C: $2A
    ldh  [$FFA4], a                               ; $574D: $E0 $A4
    ld   a, [hl]                                  ; $574F: $7E
    ldh  [$FFA3], a                               ; $5750: $E0 $A3
    ret                                           ; $5752: $C9


Call_01F_5753:
    ld   a, [$D27E]                               ; $5753: $FA $7E $D2
    and  a                                        ; $5756: $A7
    jr   z, jr_01F_57B0                           ; $5757: $28 $57

    ld   a, [$D272]                               ; $5759: $FA $72 $D2
    and  $03                                      ; $575C: $E6 $03
    and  a                                        ; $575E: $A7
    jr   nz, jr_01F_57B0                          ; $575F: $20 $4F

    ld   h, $99                                   ; $5761: $26 $99
    ld   l, $3E                                   ; $5763: $2E $3E
    ld   a, [$D282]                               ; $5765: $FA $82 $D2
    and  a                                        ; $5768: $A7
    jr   z, jr_01F_5777                           ; $5769: $28 $0C

jr_01F_576B:
    inc  hl                                       ; $576B: $23
    dec  a                                        ; $576C: $3D
    jr   z, jr_01F_5777                           ; $576D: $28 $08

    ld   d, $FF                                   ; $576F: $16 $FF
    ld   e, $E1                                   ; $5771: $1E $E1
    add  hl, de                                   ; $5773: $19
    dec  a                                        ; $5774: $3D
    jr   nz, jr_01F_576B                          ; $5775: $20 $F4

jr_01F_5777:
    ld   a, h                                     ; $5777: $7C
    ld   [$D283], a                               ; $5778: $EA $83 $D2
    ld   a, l                                     ; $577B: $7D
    ld   [$D284], a                               ; $577C: $EA $84 $D2
    ld   d, $00                                   ; $577F: $16 $00
    ld   e, $20                                   ; $5781: $1E $20
    add  hl, de                                   ; $5783: $19
    ld   a, h                                     ; $5784: $7C
    ld   [$D285], a                               ; $5785: $EA $85 $D2
    ld   a, l                                     ; $5788: $7D
    ld   [$D286], a                               ; $5789: $EA $86 $D2
    ld   h, b                                     ; $578C: $60
    ld   l, c                                     ; $578D: $69
    ld   a, [$D282]                               ; $578E: $FA $82 $D2
    and  a                                        ; $5791: $A7
    jr   z, jr_01F_57A1                           ; $5792: $28 $0D

    ld   d, $00                                   ; $5794: $16 $00
    ld   e, $05                                   ; $5796: $1E $05

jr_01F_5798:
    add  hl, de                                   ; $5798: $19
    dec  a                                        ; $5799: $3D
    jr   z, jr_01F_57A1                           ; $579A: $28 $05

    inc  hl                                       ; $579C: $23
    inc  hl                                       ; $579D: $23
    dec  a                                        ; $579E: $3D
    jr   nz, jr_01F_5798                          ; $579F: $20 $F7

jr_01F_57A1:
    ld   a, l                                     ; $57A1: $7D
    ld   [$D288], a                               ; $57A2: $EA $88 $D2
    ld   a, h                                     ; $57A5: $7C
    ld   [$D287], a                               ; $57A6: $EA $87 $D2
    ld   a, [$D282]                               ; $57A9: $FA $82 $D2
    inc  a                                        ; $57AC: $3C
    ld   [$D282], a                               ; $57AD: $EA $82 $D2

jr_01F_57B0:
    ret                                           ; $57B0: $C9


Call_01F_57B1:
    ld   de, Data_01F_649B                        ; $57B1: $11 $9B $64
    ld   a, [$D28C]                               ; $57B4: $FA $8C $D2
    inc  a                                        ; $57B7: $3C
    ld   [$D28C], a                               ; $57B8: $EA $8C $D2
    cp   $07                                      ; $57BB: $FE $07
    jr   nc, jr_01F_57C0                          ; $57BD: $30 $01

    ret                                           ; $57BF: $C9


jr_01F_57C0:
    ld   de, Data_01F_6473                        ; $57C0: $11 $73 $64
    ld   a, [$D28C]                               ; $57C3: $FA $8C $D2
    cp   $0A                                      ; $57C6: $FE $0A
    jr   nc, jr_01F_57CB                          ; $57C8: $30 $01

    ret                                           ; $57CA: $C9


jr_01F_57CB:
    ld   de, Data_01F_6487                        ; $57CB: $11 $87 $64
    ld   a, [$D28C]                               ; $57CE: $FA $8C $D2
    cp   $11                                      ; $57D1: $FE $11
    jr   nc, jr_01F_57D6                          ; $57D3: $30 $01

    ret                                           ; $57D5: $C9


jr_01F_57D6:
    ld   de, Data_01F_6473                        ; $57D6: $11 $73 $64
    ld   a, [$D28C]                               ; $57D9: $FA $8C $D2
    cp   $14                                      ; $57DC: $FE $14
    jr   nc, jr_01F_57E1                          ; $57DE: $30 $01

    ret                                           ; $57E0: $C9


jr_01F_57E1:
    xor  a                                        ; $57E1: $AF
    ld   [$D28C], a                               ; $57E2: $EA $8C $D2
    ret                                           ; $57E5: $C9


Call_01F_57E6:
    ld   a, [$D28A]                               ; $57E6: $FA $8A $D2
    ret  nz                                       ; $57E9: $C0

    ld   a, [$D28B]                               ; $57EA: $FA $8B $D2
    bit  3, a                                     ; $57ED: $CB $5F
    jr   z, jr_01F_5807                           ; $57EF: $28 $16

    ld   a, [$D289]                               ; $57F1: $FA $89 $D2
    ld   b, a                                     ; $57F4: $47
    inc  a                                        ; $57F5: $3C
    cp   $03                                      ; $57F6: $FE $03
    jr   nz, jr_01F_57FD                          ; $57F8: $20 $03

    ld   [$D28A], a                               ; $57FA: $EA $8A $D2

jr_01F_57FD:
    ld   [$D289], a                               ; $57FD: $EA $89 $D2
    ld   a, [$D278]                               ; $5800: $FA $78 $D2
    add  b                                        ; $5803: $80
    ld   [$D278], a                               ; $5804: $EA $78 $D2

jr_01F_5807:
    ld   a, [$D28B]                               ; $5807: $FA $8B $D2
    inc  a                                        ; $580A: $3C
    cp   $09                                      ; $580B: $FE $09
    jr   nz, jr_01F_5810                          ; $580D: $20 $01

    xor  a                                        ; $580F: $AF

jr_01F_5810:
    ld   [$D28B], a                               ; $5810: $EA $8B $D2
    ld   a, [$D278]                               ; $5813: $FA $78 $D2
    ldh  [$FFA4], a                               ; $5816: $E0 $A4
    ld   a, [$D279]                               ; $5818: $FA $79 $D2
    ldh  [$FFA3], a                               ; $581B: $E0 $A3
    ld   a, [$D28A]                               ; $581D: $FA $8A $D2
    and  a                                        ; $5820: $A7
    ld   de, Data_01F_6487                        ; $5821: $11 $87 $64
    jr   z, jr_01F_582D                           ; $5824: $28 $07

    xor  a                                        ; $5826: $AF
    ld   [$D278], a                               ; $5827: $EA $78 $D2
    ld   de, Data_01F_6473                        ; $582A: $11 $73 $64

jr_01F_582D:
    ret                                           ; $582D: $C9


Call_01F_582E:
    ld   de, Data_01F_6673                        ; $582E: $11 $73 $66
    ld   a, [$D28D]                               ; $5831: $FA $8D $D2
    inc  a                                        ; $5834: $3C
    ld   [$D28D], a                               ; $5835: $EA $8D $D2
    cp   $1E                                      ; $5838: $FE $1E
    jr   nc, jr_01F_583D                          ; $583A: $30 $01

    ret                                           ; $583C: $C9


jr_01F_583D:
    ld   de, Data_01F_66A3                        ; $583D: $11 $A3 $66
    ld   a, [$D28D]                               ; $5840: $FA $8D $D2
    cp   $3C                                      ; $5843: $FE $3C
    jr   nc, jr_01F_5848                          ; $5845: $30 $01

    ret                                           ; $5847: $C9


jr_01F_5848:
    xor  a                                        ; $5848: $AF
    ld   [$D28D], a                               ; $5849: $EA $8D $D2
    ret                                           ; $584C: $C9


Call_01F_584D:
    ld   de, Data_01F_66D3                        ; $584D: $11 $D3 $66
    ld   a, [$D28D]                               ; $5850: $FA $8D $D2
    inc  a                                        ; $5853: $3C
    ld   [$D28D], a                               ; $5854: $EA $8D $D2
    cp   $07                                      ; $5857: $FE $07
    jr   nc, jr_01F_585C                          ; $5859: $30 $01

    ret                                           ; $585B: $C9


jr_01F_585C:
    ld   de, Data_01F_6703                        ; $585C: $11 $03 $67
    ld   a, [$D28D]                               ; $585F: $FA $8D $D2
    cp   $0E                                      ; $5862: $FE $0E
    jr   nc, jr_01F_5867                          ; $5864: $30 $01

    ret                                           ; $5866: $C9


jr_01F_5867:
    xor  a                                        ; $5867: $AF
    ld   [$D28D], a                               ; $5868: $EA $8D $D2
    ret                                           ; $586B: $C9


Call_01F_586C:
    ld   de, Data_01F_6733                        ; $586C: $11 $33 $67
    ld   a, [$D28D]                               ; $586F: $FA $8D $D2
    inc  a                                        ; $5872: $3C
    ld   [$D28D], a                               ; $5873: $EA $8D $D2
    cp   $1E                                      ; $5876: $FE $1E
    jr   nc, jr_01F_587B                          ; $5878: $30 $01

    ret                                           ; $587A: $C9


jr_01F_587B:
    ld   de, Data_01F_6757                        ; $587B: $11 $57 $67
    ld   a, [$D28D]                               ; $587E: $FA $8D $D2
    cp   $3C                                      ; $5881: $FE $3C
    jr   nc, jr_01F_5886                          ; $5883: $30 $01

    ret                                           ; $5885: $C9


jr_01F_5886:
    xor  a                                        ; $5886: $AF
    ld   [$D28D], a                               ; $5887: $EA $8D $D2
    ret                                           ; $588A: $C9


Call_01F_588B:
    ld   de, Data_01F_677B                        ; $588B: $11 $7B $67
    ld   a, [$D28D]                               ; $588E: $FA $8D $D2
    inc  a                                        ; $5891: $3C
    ld   [$D28D], a                               ; $5892: $EA $8D $D2
    cp   $07                                      ; $5895: $FE $07
    jr   nc, jr_01F_589A                          ; $5897: $30 $01

    ret                                           ; $5899: $C9


jr_01F_589A:
    ld   de, Data_01F_679F                        ; $589A: $11 $9F $67
    ld   a, [$D28D]                               ; $589D: $FA $8D $D2
    cp   $0E                                      ; $58A0: $FE $0E
    jr   nc, jr_01F_58A5                          ; $58A2: $30 $01

    ret                                           ; $58A4: $C9


jr_01F_58A5:
    xor  a                                        ; $58A5: $AF
    ld   [$D28D], a                               ; $58A6: $EA $8D $D2
    ret                                           ; $58A9: $C9


Call_01F_58AA:
    ld   a, [$D274]                               ; $58AA: $FA $74 $D2
    ldh  [$FFA4], a                               ; $58AD: $E0 $A4
    ld   a, [$D275]                               ; $58AF: $FA $75 $D2
    ldh  [$FFA3], a                               ; $58B2: $E0 $A3
    ld   de, Data_01F_63F3                        ; $58B4: $11 $F3 $63
    call Call_000_04A4                            ; $58B7: $CD $A4 $04
    ld   de, Data_01F_6553                        ; $58BA: $11 $53 $65
    call Call_000_04A4                            ; $58BD: $CD $A4 $04
    ret                                           ; $58C0: $C9


Call_01F_58C1:
    xor  a                                        ; $58C1: $AF
    ldh  [$FFA4], a                               ; $58C2: $E0 $A4
    ldh  [$FFA3], a                               ; $58C4: $E0 $A3
    ld   de, Data_01F_666B                        ; $58C6: $11 $6B $66
    call Call_000_04A4                            ; $58C9: $CD $A4 $04
    ld   a, $30                                   ; $58CC: $3E $30
    ldh  [$FFA3], a                               ; $58CE: $E0 $A3
    ld   de, Data_01F_666B                        ; $58D0: $11 $6B $66
    call Call_000_04A4                            ; $58D3: $CD $A4 $04
    ld   a, $18                                   ; $58D6: $3E $18
    ldh  [$FFA3], a                               ; $58D8: $E0 $A3
    ld   a, $10                                   ; $58DA: $3E $10
    ldh  [$FFA4], a                               ; $58DC: $E0 $A4
    ld   de, Data_01F_666B                        ; $58DE: $11 $6B $66
    call Call_000_04A4                            ; $58E1: $CD $A4 $04
    ret                                           ; $58E4: $C9


Call_01F_58E5:
    ld   a, [$D278]                               ; $58E5: $FA $78 $D2
    ldh  [$FFA4], a                               ; $58E8: $E0 $A4
    ld   de, Data_01F_64E3                        ; $58EA: $11 $E3 $64
    call Call_000_04A4                            ; $58ED: $CD $A4 $04
    xor  a                                        ; $58F0: $AF
    ldh  [$FFA4], a                               ; $58F1: $E0 $A4
    ld   de, Data_01F_683B                        ; $58F3: $11 $3B $68
    call Call_000_04A4                            ; $58F6: $CD $A4 $04
    ret                                           ; $58F9: $C9


Call_01F_58FA:
    ld   de, Data_01F_6857                        ; $58FA: $11 $57 $68
    ld   a, [$D28D]                               ; $58FD: $FA $8D $D2
    inc  a                                        ; $5900: $3C
    ld   [$D28D], a                               ; $5901: $EA $8D $D2
    cp   $04                                      ; $5904: $FE $04
    jr   nc, jr_01F_5909                          ; $5906: $30 $01

    ret                                           ; $5908: $C9


jr_01F_5909:
    ld   de, Data_01F_688B                        ; $5909: $11 $8B $68
    ld   a, [$D28D]                               ; $590C: $FA $8D $D2
    cp   $08                                      ; $590F: $FE $08
    jr   nc, jr_01F_5914                          ; $5911: $30 $01

    ret                                           ; $5913: $C9


jr_01F_5914:
    xor  a                                        ; $5914: $AF
    ld   [$D28D], a                               ; $5915: $EA $8D $D2
    ret                                           ; $5918: $C9


Call_01F_5919:
    ld   de, Data_01F_68BF                        ; $5919: $11 $BF $68
    ld   a, [$D28D]                               ; $591C: $FA $8D $D2
    inc  a                                        ; $591F: $3C
    ld   [$D28D], a                               ; $5920: $EA $8D $D2
    cp   $04                                      ; $5923: $FE $04
    jr   nc, jr_01F_5928                          ; $5925: $30 $01

    ret                                           ; $5927: $C9


jr_01F_5928:
    ld   de, Data_01F_68F3                        ; $5928: $11 $F3 $68
    ld   a, [$D28D]                               ; $592B: $FA $8D $D2
    cp   $08                                      ; $592E: $FE $08
    jr   nc, jr_01F_5933                          ; $5930: $30 $01

    ret                                           ; $5932: $C9


jr_01F_5933:
    xor  a                                        ; $5933: $AF
    ld   [$D28D], a                               ; $5934: $EA $8D $D2
    ret                                           ; $5937: $C9


Call_01F_5938:
    ld   a, [$D298]                               ; $5938: $FA $98 $D2
    and  a                                        ; $593B: $A7
    jr   nz, jr_01F_5945                          ; $593C: $20 $07

    ldh  a, [$FFA9]                               ; $593E: $F0 $A9
    or   $10                                      ; $5940: $F6 $10
    ld   [$D298], a                               ; $5942: $EA $98 $D2

jr_01F_5945:
    ld   a, [$D298]                               ; $5945: $FA $98 $D2
    ld   b, a                                     ; $5948: $47
    ld   de, Data_01F_697B                        ; $5949: $11 $7B $69
    ld   a, [$D28D]                               ; $594C: $FA $8D $D2
    inc  a                                        ; $594F: $3C
    ld   [$D28D], a                               ; $5950: $EA $8D $D2
    cp   b                                        ; $5953: $B8
    jr   nc, jr_01F_5957                          ; $5954: $30 $01

    ret                                           ; $5956: $C9


jr_01F_5957:
    ld   de, Data_01F_69A7                        ; $5957: $11 $A7 $69
    ld   a, [$D28D]                               ; $595A: $FA $8D $D2
    inc  b                                        ; $595D: $04
    inc  b                                        ; $595E: $04
    inc  b                                        ; $595F: $04
    inc  b                                        ; $5960: $04
    inc  b                                        ; $5961: $04
    inc  b                                        ; $5962: $04
    inc  b                                        ; $5963: $04
    inc  b                                        ; $5964: $04
    cp   b                                        ; $5965: $B8
    jr   nc, jr_01F_5969                          ; $5966: $30 $01

    ret                                           ; $5968: $C9


jr_01F_5969:
    xor  a                                        ; $5969: $AF
    ld   [$D28D], a                               ; $596A: $EA $8D $D2
    ld   [$D298], a                               ; $596D: $EA $98 $D2
    ret                                           ; $5970: $C9


Call_01F_5971:
    ld   de, Data_01F_69DF                        ; $5971: $11 $DF $69
    ld   a, [$D28D]                               ; $5974: $FA $8D $D2
    inc  a                                        ; $5977: $3C
    ld   [$D28D], a                               ; $5978: $EA $8D $D2
    cp   $80                                      ; $597B: $FE $80
    jr   nc, jr_01F_5980                          ; $597D: $30 $01

    ret                                           ; $597F: $C9


jr_01F_5980:
    ld   de, Data_01F_69FF                        ; $5980: $11 $FF $69
    ld   a, [$D28D]                               ; $5983: $FA $8D $D2
    cp   $84                                      ; $5986: $FE $84
    jr   nc, jr_01F_598B                          ; $5988: $30 $01

    ret                                           ; $598A: $C9


jr_01F_598B:
    ld   de, Data_01F_6A1F                        ; $598B: $11 $1F $6A
    ld   a, [$D28D]                               ; $598E: $FA $8D $D2
    cp   $8B                                      ; $5991: $FE $8B
    jr   nc, jr_01F_5996                          ; $5993: $30 $01

    ret                                           ; $5995: $C9


jr_01F_5996:
    ld   de, Data_01F_6A1F                        ; $5996: $11 $1F $6A
    ld   a, [$D28D]                               ; $5999: $FA $8D $D2
    cp   $90                                      ; $599C: $FE $90
    jr   nc, jr_01F_59A1                          ; $599E: $30 $01

    ret                                           ; $59A0: $C9


jr_01F_59A1:
    xor  a                                        ; $59A1: $AF
    ld   [$D28D], a                               ; $59A2: $EA $8D $D2
    ret                                           ; $59A5: $C9


Call_01F_59A6:
    ld   de, Data_01F_6A5F                        ; $59A6: $11 $5F $6A
    ld   a, [$D28C]                               ; $59A9: $FA $8C $D2
    inc  a                                        ; $59AC: $3C
    ld   [$D28C], a                               ; $59AD: $EA $8C $D2
    cp   $D0                                      ; $59B0: $FE $D0
    jr   nc, jr_01F_59B5                          ; $59B2: $30 $01

    ret                                           ; $59B4: $C9


jr_01F_59B5:
    ld   de, Data_01F_6A4F                        ; $59B5: $11 $4F $6A
    ld   a, [$D28C]                               ; $59B8: $FA $8C $D2
    cp   $D8                                      ; $59BB: $FE $D8
    jr   nc, jr_01F_59C0                          ; $59BD: $30 $01

    ret                                           ; $59BF: $C9


jr_01F_59C0:
    ld   de, Data_01F_6A5F                        ; $59C0: $11 $5F $6A
    ld   a, [$D28C]                               ; $59C3: $FA $8C $D2
    cp   $DD                                      ; $59C6: $FE $DD
    jr   nc, jr_01F_59CB                          ; $59C8: $30 $01

    ret                                           ; $59CA: $C9


jr_01F_59CB:
    ld   de, Data_01F_6A3F                        ; $59CB: $11 $3F $6A
    ld   a, [$D28C]                               ; $59CE: $FA $8C $D2
    cp   $E5                                      ; $59D1: $FE $E5
    jr   nc, jr_01F_59D6                          ; $59D3: $30 $01

    ret                                           ; $59D5: $C9


jr_01F_59D6:
    xor  a                                        ; $59D6: $AF
    ld   [$D28C], a                               ; $59D7: $EA $8C $D2
    ret                                           ; $59DA: $C9


Call_01F_59DB:
    ldh  a, [rLCDC]                               ; $59DB: $F0 $40
    set  1, a                                     ; $59DD: $CB $CF
    ldh  [rLCDC], a                               ; $59DF: $E0 $40
    ld   a, [$D271]                               ; $59E1: $FA $71 $D2
    rst  $28                                      ; $59E4: $EF

    dw   Jump_01F_5A65                            ; $59E5
    dw   Jump_01F_5A47                            ; $59E7
    dw   Jump_01F_5A47                            ; $59E9
    dw   Jump_01F_5A56                            ; $59EB
    dw   Jump_01F_5A47                            ; $59ED
    dw   Jump_01F_5A56                            ; $59EF
    dw   Jump_01F_5A47                            ; $59F1
    dw   Jump_01F_5A56                            ; $59F3
    dw   Jump_01F_5A47                            ; $59F5
    dw   Jump_01F_5A65                            ; $59F7
    dw   Jump_01F_5A91                            ; $59F9
    dw   Jump_01F_5AB8                            ; $59FB
    dw   Jump_01F_5A47                            ; $59FD
    dw   Jump_01F_5A47                            ; $59FF
    dw   Jump_01F_5A47                            ; $5A01
    dw   Jump_01F_5A47                            ; $5A03
    dw   Jump_01F_5A47                            ; $5A05
    dw   Jump_01F_5A47                            ; $5A07
    dw   Jump_01F_5A47                            ; $5A09
    dw   Jump_01F_5A47                            ; $5A0B
    dw   Jump_01F_5A47                            ; $5A0D
    dw   Jump_01F_5A47                            ; $5A0F
    dw   Jump_01F_5A65                            ; $5A11
    dw   Jump_01F_5A65                            ; $5A13
    dw   Jump_01F_5A47                            ; $5A15
    dw   Jump_01F_5A47                            ; $5A17
    dw   Jump_01F_5A47                            ; $5A19

    dw   Jump_01F_5AE2                            ; $5A1B
    dw   Jump_01F_5A47                            ; $5A1D
    dw   Jump_01F_5A47                            ; $5A1F
    dw   Jump_01F_5A47                            ; $5A21
    dw   Jump_01F_5B23                            ; $5A23
    dw   Jump_01F_5A65                            ; $5A25
    dw   Jump_01F_5B7D                            ; $5A27
    dw   Jump_01F_5A47                            ; $5A29
    dw   Jump_01F_5A47                            ; $5A2B
    dw   Jump_01F_5A47                            ; $5A2D
    dw   Jump_01F_5A47                            ; $5A2F

    dw   Jump_01F_5BC8                            ; $5A31
    dw   Jump_01F_5A47                            ; $5A33
    dw   Jump_01F_5A47                            ; $5A35
    dw   Jump_01F_5A47                            ; $5A37
    dw   Jump_01F_5A47                            ; $5A39
    dw   Jump_01F_5A47                            ; $5A3B
    dw   Jump_01F_5A47                            ; $5A3D
    dw   Jump_01F_5A47                            ; $5A3F
    dw   Jump_01F_5A47                            ; $5A41
    dw   Jump_01F_5A47                            ; $5A43
    dw   Jump_01F_5A47                            ; $5A45

Jump_01F_5A47:
    ldh  a, [$FFA1]                               ; $5A47: $F0 $A1
    ldh  [rSCY], a                                ; $5A49: $E0 $42
    ldh  a, [$FFA0]                               ; $5A4B: $F0 $A0
    ldh  [rSCX], a                                ; $5A4D: $E0 $43
    ld   a, [$D270]                               ; $5A4F: $FA $70 $D2
    ld   [$D271], a                               ; $5A52: $EA $71 $D2
    ret                                           ; $5A55: $C9


Jump_01F_5A56:
    call Call_01F_60F5                            ; $5A56: $CD $F5 $60
    xor  a                                        ; $5A59: $AF
    ldh  [rSCY], a                                ; $5A5A: $E0 $42
    ldh  [rSCX], a                                ; $5A5C: $E0 $43
    ld   a, [$D270]                               ; $5A5E: $FA $70 $D2
    ld   [$D271], a                               ; $5A61: $EA $71 $D2
    ret                                           ; $5A64: $C9


Jump_01F_5A65:
    ldh  a, [$FFA1]                               ; $5A65: $F0 $A1
    ldh  [rSCY], a                                ; $5A67: $E0 $42
    ldh  a, [$FFA0]                               ; $5A69: $F0 $A0
    ldh  [rSCX], a                                ; $5A6B: $E0 $43
    ld   a, [$D299]                               ; $5A6D: $FA $99 $D2
    and  a                                        ; $5A70: $A7
    jr   z, jr_01F_5A8A                           ; $5A71: $28 $17

    ld   [$CFD1], a                               ; $5A73: $EA $D1 $CF
    ld   a, $09                                   ; $5A76: $3E $09
    ld   [$C0A0], a                               ; $5A78: $EA $A0 $C0
    ld   [$D2D4], a                               ; $5A7B: $EA $D4 $D2
    ld   a, $01                                   ; $5A7E: $3E $01
    ld   [$D2B8], a                               ; $5A80: $EA $B8 $D2
    xor  a                                        ; $5A83: $AF
    ld   [$D299], a                               ; $5A84: $EA $99 $D2
    ld   [$D271], a                               ; $5A87: $EA $71 $D2

jr_01F_5A8A:
    ld   a, [$D270]                               ; $5A8A: $FA $70 $D2
    ld   [$D271], a                               ; $5A8D: $EA $71 $D2
    ret                                           ; $5A90: $C9


Jump_01F_5A91:
    xor  a                                        ; $5A91: $AF
    ldh  [rSCY], a                                ; $5A92: $E0 $42
    ldh  [rSCX], a                                ; $5A94: $E0 $43
    ld   a, [$D27F]                               ; $5A96: $FA $7F $D2
    and  a                                        ; $5A99: $A7
    jr   z, jr_01F_5AB1                           ; $5A9A: $28 $15

    cp   $28                                      ; $5A9C: $FE $28
    jr   nc, jr_01F_5AB1                          ; $5A9E: $30 $11

    ld   a, $16                                   ; $5AA0: $3E $16
    ld   [$9853], a                               ; $5AA2: $EA $53 $98
    ld   [$9852], a                               ; $5AA5: $EA $52 $98
    ld   [$9870], a                               ; $5AA8: $EA $70 $98
    ld   [$9871], a                               ; $5AAB: $EA $71 $98
    ld   [$988F], a                               ; $5AAE: $EA $8F $98

jr_01F_5AB1:
    ld   a, [$D270]                               ; $5AB1: $FA $70 $D2
    ld   [$D271], a                               ; $5AB4: $EA $71 $D2
    ret                                           ; $5AB7: $C9


Jump_01F_5AB8:
    xor  a                                        ; $5AB8: $AF
    ldh  [rSCY], a                                ; $5AB9: $E0 $42
    ldh  [rSCX], a                                ; $5ABB: $E0 $43
    ld   a, $10                                   ; $5ABD: $3E $10
    ld   [$9872], a                               ; $5ABF: $EA $72 $98
    ld   a, $11                                   ; $5AC2: $3E $11
    ld   [$9873], a                               ; $5AC4: $EA $73 $98
    ld   a, $12                                   ; $5AC7: $3E $12
    ld   [$9892], a                               ; $5AC9: $EA $92 $98
    ld   a, $13                                   ; $5ACC: $3E $13
    ld   [$9893], a                               ; $5ACE: $EA $93 $98
    ld   a, $14                                   ; $5AD1: $3E $14
    ld   [$98B2], a                               ; $5AD3: $EA $B2 $98
    ld   a, $15                                   ; $5AD6: $3E $15
    ld   [$98B3], a                               ; $5AD8: $EA $B3 $98
    ld   a, [$D270]                               ; $5ADB: $FA $70 $D2
    ld   [$D271], a                               ; $5ADE: $EA $71 $D2
    ret                                           ; $5AE1: $C9


Jump_01F_5AE2:
    ld   a, [$98E6]                               ; $5AE2: $FA $E6 $98
    cp   $10                                      ; $5AE5: $FE $10
    ld   hl, $98E6                                ; $5AE7: $21 $E6 $98
    jr   nz, jr_01F_5B02                          ; $5AEA: $20 $16

    ld   a, [$9926]                               ; $5AEC: $FA $26 $99
    cp   $10                                      ; $5AEF: $FE $10
    ld   hl, $9926                                ; $5AF1: $21 $26 $99
    jr   nz, jr_01F_5B02                          ; $5AF4: $20 $0C

    ld   a, [$9966]                               ; $5AF6: $FA $66 $99
    cp   $10                                      ; $5AF9: $FE $10
    ld   hl, $9966                                ; $5AFB: $21 $66 $99
    jr   nz, jr_01F_5B02                          ; $5AFE: $20 $02

    jr   jr_01F_5B14                              ; $5B00: $18 $12

jr_01F_5B02:
    ld   c, $02                                   ; $5B02: $0E $02

jr_01F_5B04:
    ld   b, $0D                                   ; $5B04: $06 $0D
    ld   a, $10                                   ; $5B06: $3E $10

jr_01F_5B08:
    ld   [hl+], a                                 ; $5B08: $22
    dec  b                                        ; $5B09: $05
    jr   nz, jr_01F_5B08                          ; $5B0A: $20 $FC

    ld   d, $00                                   ; $5B0C: $16 $00
    ld   e, $15                                   ; $5B0E: $1E $15
    add  hl, de                                   ; $5B10: $19
    dec  c                                        ; $5B11: $0D
    jr   nz, jr_01F_5B04                          ; $5B12: $20 $F0

jr_01F_5B14:
    ldh  a, [$FFA1]                               ; $5B14: $F0 $A1
    ldh  [rSCY], a                                ; $5B16: $E0 $42
    ldh  a, [$FFA0]                               ; $5B18: $F0 $A0
    ldh  [rSCX], a                                ; $5B1A: $E0 $43
    ld   a, [$D270]                               ; $5B1C: $FA $70 $D2
    ld   [$D271], a                               ; $5B1F: $EA $71 $D2
    ret                                           ; $5B22: $C9


Jump_01F_5B23:
    ld   a, [$98EC]                               ; $5B23: $FA $EC $98
    cp   $7F                                      ; $5B26: $FE $7F
    ld   hl, $98EC                                ; $5B28: $21 $EC $98
    jr   nz, jr_01F_5B4F                          ; $5B2B: $20 $22

    ld   a, [$992C]                               ; $5B2D: $FA $2C $99
    cp   $7F                                      ; $5B30: $FE $7F
    ld   hl, $992C                                ; $5B32: $21 $2C $99
    jr   nz, jr_01F_5B4F                          ; $5B35: $20 $18

    ld   a, [$996C]                               ; $5B37: $FA $6C $99
    cp   $7F                                      ; $5B3A: $FE $7F
    ld   hl, $996C                                ; $5B3C: $21 $6C $99
    jr   nz, jr_01F_5B4F                          ; $5B3F: $20 $0E

    ld   a, [$99AC]                               ; $5B41: $FA $AC $99
    cp   $7F                                      ; $5B44: $FE $7F
    ld   hl, $99AC                                ; $5B46: $21 $AC $99
    ld   c, $01                                   ; $5B49: $0E $01
    jr   nz, jr_01F_5B51                          ; $5B4B: $20 $04

    jr   jr_01F_5B61                              ; $5B4D: $18 $12

jr_01F_5B4F:
    ld   c, $02                                   ; $5B4F: $0E $02

jr_01F_5B51:
    ld   b, $07                                   ; $5B51: $06 $07
    ld   a, $7F                                   ; $5B53: $3E $7F

jr_01F_5B55:
    ld   [hl+], a                                 ; $5B55: $22
    dec  b                                        ; $5B56: $05
    jr   nz, jr_01F_5B55                          ; $5B57: $20 $FC

    ld   d, $00                                   ; $5B59: $16 $00
    ld   e, $19                                   ; $5B5B: $1E $19
    add  hl, de                                   ; $5B5D: $19
    dec  c                                        ; $5B5E: $0D
    jr   nz, jr_01F_5B51                          ; $5B5F: $20 $F0

jr_01F_5B61:
    ld   a, [$99AC]                               ; $5B61: $FA $AC $99
    cp   $7F                                      ; $5B64: $FE $7F
    jr   nz, jr_01F_5B7A                          ; $5B66: $20 $12

    ld   a, [$99CC]                               ; $5B68: $FA $CC $99
    cp   $8F                                      ; $5B6B: $FE $8F
    jr   z, jr_01F_5B7A                           ; $5B6D: $28 $0B

    ld   b, $07                                   ; $5B6F: $06 $07
    ld   hl, $99CC                                ; $5B71: $21 $CC $99
    ld   a, $8F                                   ; $5B74: $3E $8F

jr_01F_5B76:
    ld   [hl+], a                                 ; $5B76: $22
    dec  b                                        ; $5B77: $05
    jr   nz, jr_01F_5B76                          ; $5B78: $20 $FC

jr_01F_5B7A:
    jp   Jump_01F_5A65                            ; $5B7A: $C3 $65 $5A


Jump_01F_5B7D:
    ld   a, [$98EC]                               ; $5B7D: $FA $EC $98
    cp   $10                                      ; $5B80: $FE $10
    ld   hl, $98EC                                ; $5B82: $21 $EC $98
    jr   nz, jr_01F_5BA7                          ; $5B85: $20 $20

    ld   a, [$992C]                               ; $5B87: $FA $2C $99
    cp   $10                                      ; $5B8A: $FE $10
    ld   hl, $992C                                ; $5B8C: $21 $2C $99
    jr   nz, jr_01F_5BA7                          ; $5B8F: $20 $16

    ld   a, [$996C]                               ; $5B91: $FA $6C $99
    cp   $10                                      ; $5B94: $FE $10
    ld   hl, $996C                                ; $5B96: $21 $6C $99
    jr   nz, jr_01F_5BA7                          ; $5B99: $20 $0C

    ld   a, [$99AC]                               ; $5B9B: $FA $AC $99
    cp   $10                                      ; $5B9E: $FE $10
    ld   hl, $99AC                                ; $5BA0: $21 $AC $99
    jr   nz, jr_01F_5BA7                          ; $5BA3: $20 $02

    jr   jr_01F_5BB9                              ; $5BA5: $18 $12

jr_01F_5BA7:
    ld   c, $02                                   ; $5BA7: $0E $02

jr_01F_5BA9:
    ld   b, $07                                   ; $5BA9: $06 $07
    ld   a, $10                                   ; $5BAB: $3E $10

jr_01F_5BAD:
    ld   [hl+], a                                 ; $5BAD: $22
    dec  b                                        ; $5BAE: $05
    jr   nz, jr_01F_5BAD                          ; $5BAF: $20 $FC

    ld   d, $00                                   ; $5BB1: $16 $00
    ld   e, $19                                   ; $5BB3: $1E $19
    add  hl, de                                   ; $5BB5: $19
    dec  c                                        ; $5BB6: $0D
    jr   nz, jr_01F_5BA9                          ; $5BB7: $20 $F0

jr_01F_5BB9:
    ldh  a, [$FFA1]                               ; $5BB9: $F0 $A1
    ldh  [rSCY], a                                ; $5BBB: $E0 $42
    ldh  a, [$FFA0]                               ; $5BBD: $F0 $A0
    ldh  [rSCX], a                                ; $5BBF: $E0 $43
    ld   a, [$D270]                               ; $5BC1: $FA $70 $D2
    ld   [$D271], a                               ; $5BC4: $EA $71 $D2
    ret                                           ; $5BC7: $C9


Jump_01F_5BC8:
    ld   a, [$D281]                               ; $5BC8: $FA $81 $D2
    ld   b, a                                     ; $5BCB: $47
    ld   a, [$D27F]                               ; $5BCC: $FA $7F $D2
    cp   b                                        ; $5BCF: $B8
    jr   c, jr_01F_5C26                           ; $5BD0: $38 $54

    ld   a, $40                                   ; $5BD2: $3E $40
    ld   [$9802], a                               ; $5BD4: $EA $02 $98
    ld   a, $41                                   ; $5BD7: $3E $41
    ld   [$9803], a                               ; $5BD9: $EA $03 $98
    ld   a, $42                                   ; $5BDC: $3E $42
    ld   [$9804], a                               ; $5BDE: $EA $04 $98
    ld   a, $1A                                   ; $5BE1: $3E $1A
    ld   [$9805], a                               ; $5BE3: $EA $05 $98
    ld   a, $43                                   ; $5BE6: $3E $43
    ld   [$9822], a                               ; $5BE8: $EA $22 $98
    ld   a, $44                                   ; $5BEB: $3E $44
    ld   [$9823], a                               ; $5BED: $EA $23 $98
    ld   a, $45                                   ; $5BF0: $3E $45
    ld   [$9824], a                               ; $5BF2: $EA $24 $98
    ld   a, $48                                   ; $5BF5: $3E $48
    ld   [$9843], a                               ; $5BF7: $EA $43 $98
    ld   a, $49                                   ; $5BFA: $3E $49
    ld   [$9844], a                               ; $5BFC: $EA $44 $98
    ld   a, $19                                   ; $5BFF: $3E $19
    ld   [$98EB], a                               ; $5C01: $EA $EB $98
    ld   [$9891], a                               ; $5C04: $EA $91 $98
    ld   [$9809], a                               ; $5C07: $EA $09 $98
    ld   [$9840], a                               ; $5C0A: $EA $40 $98
    ld   [$9881], a                               ; $5C0D: $EA $81 $98
    ld   a, $29                                   ; $5C10: $3E $29
    ld   [$990B], a                               ; $5C12: $EA $0B $99
    ld   [$98B1], a                               ; $5C15: $EA $B1 $98
    ld   [$9829], a                               ; $5C18: $EA $29 $98
    ld   [$9860], a                               ; $5C1B: $EA $60 $98
    ld   [$98A1], a                               ; $5C1E: $EA $A1 $98
    ld   [$980C], a                               ; $5C21: $EA $0C $98
    jr   jr_01F_5C76                              ; $5C24: $18 $50

jr_01F_5C26:
    ld   a, $9B                                   ; $5C26: $3E $9B
    ld   [$9802], a                               ; $5C28: $EA $02 $98
    ld   a, $AB                                   ; $5C2B: $3E $AB
    ld   [$9803], a                               ; $5C2D: $EA $03 $98
    ld   a, $BB                                   ; $5C30: $3E $BB
    ld   [$9804], a                               ; $5C32: $EA $04 $98
    ld   a, $CB                                   ; $5C35: $3E $CB
    ld   [$9805], a                               ; $5C37: $EA $05 $98
    ld   a, $DD                                   ; $5C3A: $3E $DD
    ld   [$9822], a                               ; $5C3C: $EA $22 $98
    ld   a, $EB                                   ; $5C3F: $3E $EB
    ld   [$9823], a                               ; $5C41: $EA $23 $98
    ld   a, $FB                                   ; $5C44: $3E $FB
    ld   [$9824], a                               ; $5C46: $EA $24 $98
    ld   a, $16                                   ; $5C49: $3E $16
    ld   [$9843], a                               ; $5C4B: $EA $43 $98
    ld   [$9844], a                               ; $5C4E: $EA $44 $98
    ld   a, $70                                   ; $5C51: $3E $70
    ld   [$98EB], a                               ; $5C53: $EA $EB $98
    ld   [$9891], a                               ; $5C56: $EA $91 $98
    ld   [$9809], a                               ; $5C59: $EA $09 $98
    ld   [$9840], a                               ; $5C5C: $EA $40 $98
    ld   [$9881], a                               ; $5C5F: $EA $81 $98
    ld   a, $71                                   ; $5C62: $3E $71
    ld   [$990B], a                               ; $5C64: $EA $0B $99
    ld   [$98B1], a                               ; $5C67: $EA $B1 $98
    ld   [$9829], a                               ; $5C6A: $EA $29 $98
    ld   [$9860], a                               ; $5C6D: $EA $60 $98
    ld   [$98A1], a                               ; $5C70: $EA $A1 $98
    ld   [$980C], a                               ; $5C73: $EA $0C $98

jr_01F_5C76:
    ld   a, [$D27F]                               ; $5C76: $FA $7F $D2
    inc  a                                        ; $5C79: $3C
    ld   [$D27F], a                               ; $5C7A: $EA $7F $D2
    cp   $08                                      ; $5C7D: $FE $08
    jr   nz, jr_01F_5C9D                          ; $5C7F: $20 $1C

    xor  a                                        ; $5C81: $AF
    ld   [$D27F], a                               ; $5C82: $EA $7F $D2
    ld   a, [$D281]                               ; $5C85: $FA $81 $D2
    inc  a                                        ; $5C88: $3C
    ld   [$D281], a                               ; $5C89: $EA $81 $D2
    cp   $10                                      ; $5C8C: $FE $10
    jr   nz, jr_01F_5C9D                          ; $5C8E: $20 $0D

    xor  a                                        ; $5C90: $AF
    ld   [$D281], a                               ; $5C91: $EA $81 $D2
    ld   hl, $D270                                ; $5C94: $21 $70 $D2
    inc  [hl]                                     ; $5C97: $34
    ld   a, $01                                   ; $5C98: $3E $01
    ld   [$D2B6], a                               ; $5C9A: $EA $B6 $D2

jr_01F_5C9D:
    ldh  a, [$FFA1]                               ; $5C9D: $F0 $A1
    ldh  [rSCY], a                                ; $5C9F: $E0 $42
    ldh  a, [$FFA0]                               ; $5CA1: $F0 $A0
    ldh  [rSCX], a                                ; $5CA3: $E0 $43
    ld   a, [$D270]                               ; $5CA5: $FA $70 $D2
    ld   [$D271], a                               ; $5CA8: $EA $71 $D2
    ret                                           ; $5CAB: $C9


Call_01F_5CAC:
    ldh  a, [rLCDC]                               ; $5CAC: $F0 $40
    set  5, a                                     ; $5CAE: $CB $EF
    set  1, a                                     ; $5CB0: $CB $CF
    ldh  [rLCDC], a                               ; $5CB2: $E0 $40
    ldh  a, [$FFA1]                               ; $5CB4: $F0 $A1
    ldh  [rSCY], a                                ; $5CB6: $E0 $42
    ldh  a, [$FFA0]                               ; $5CB8: $F0 $A0
    ldh  [rSCX], a                                ; $5CBA: $E0 $43
    call Call_000_1A34                            ; $5CBC: $CD $34 $1A
    ld   a, [$D27F]                               ; $5CBF: $FA $7F $D2
    cp   $05                                      ; $5CC2: $FE $05
    jp   nz, Jump_01F_60BD                        ; $5CC4: $C2 $BD $60

    ld   bc, $0064                                ; $5CC7: $01 $64 $00
    ld   hl, Data_01F_62C8                        ; $5CCA: $21 $C8 $62
    ld   d, $00                                   ; $5CCD: $16 $00
    ld   a, [$D273]                               ; $5CCF: $FA $73 $D2
    ld   e, a                                     ; $5CD2: $5F
    add  hl, de                                   ; $5CD3: $19
    ld   a, [hl]                                  ; $5CD4: $7E
    and  $1F                                      ; $5CD5: $E6 $1F
    rst  $28                                      ; $5CD7: $EF
    dw   Jump_01F_5ED1                            ; $5CD8
    dw   Jump_01F_5F09                            ; $5CDA
    dw   Jump_01F_5F3E                            ; $5CDC
    dw   Jump_01F_5F73                            ; $5CDE
    dw   Jump_01F_5FA8                            ; $5CE0
    dw   Jump_01F_5FDD                            ; $5CE2
    dw   Jump_01F_6015                            ; $5CE4
    dw   Jump_01F_604D                            ; $5CE6
    dw   Jump_01F_6085                            ; $5CE8
    dw   Jump_01F_60BD                            ; $5CEA
    dw   Jump_01F_60BD                            ; $5CEC
    dw   Jump_01F_60BD                            ; $5CEE
    dw   Jump_01F_60BD                            ; $5CF0
    dw   Jump_01F_60BD                            ; $5CF2
    dw   Jump_01F_60BD                            ; $5CF4
    dw   Jump_01F_60BD                            ; $5CF6
    dw   Jump_01F_60BD                            ; $5CF8
    dw   Jump_01F_60BD                            ; $5CFA
    dw   Jump_01F_60BD                            ; $5CFC
    dw   Jump_01F_60BD                            ; $5CFE
    dw   Jump_01F_60BD                            ; $5D00
    dw   Jump_01F_60BD                            ; $5D02
    dw   Jump_01F_60BD                            ; $5D04
    dw   Jump_01F_60BD                            ; $5D06
    dw   Jump_01F_5D18                            ; $5D08

    dw   Jump_01F_5D47                            ; $5D0A
    dw   Jump_01F_5D7E                            ; $5D0C
    dw   Jump_01F_5DB5                            ; $5D0E
    dw   Jump_01F_5DEC                            ; $5D10
    dw   Jump_01F_5E23                            ; $5D12
    dw   Jump_01F_5E5D                            ; $5D14
    dw   Jump_01F_5E97                            ; $5D16

Jump_01F_5D18:
    ld   a, $54                                   ; $5D18: $3E $54
    ld   [$9C2E], a                               ; $5D1A: $EA $2E $9C
    ld   a, $58                                   ; $5D1D: $3E $58
    ld   [$9C2F], a                               ; $5D1F: $EA $2F $9C
    ld   [$9C4D], a                               ; $5D22: $EA $4D $9C
    ld   a, $5C                                   ; $5D25: $3E $5C
    ld   [$9C4E], a                               ; $5D27: $EA $4E $9C
    ld   a, $60                                   ; $5D2A: $3E $60
    ld   [$9C4F], a                               ; $5D2C: $EA $4F $9C
    ld   [$9C6D], a                               ; $5D2F: $EA $6D $9C
    ld   a, $64                                   ; $5D32: $3E $64
    ld   [$9C6E], a                               ; $5D34: $EA $6E $9C
    ld   a, $68                                   ; $5D37: $3E $68
    ld   [$9C6F], a                               ; $5D39: $EA $6F $9C
    ld   [$9C8D], a                               ; $5D3C: $EA $8D $9C
    ld   a, $64                                   ; $5D3F: $3E $64
    ld   [$9C8C], a                               ; $5D41: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5D44: $C3 $BD $60


Jump_01F_5D47:
    ld   a, $53                                   ; $5D47: $3E $53
    ld   [$9C2E], a                               ; $5D49: $EA $2E $9C
    ld   a, $57                                   ; $5D4C: $3E $57
    ld   [$9C2F], a                               ; $5D4E: $EA $2F $9C
    ld   [$9C4D], a                               ; $5D51: $EA $4D $9C
    ld   a, $5B                                   ; $5D54: $3E $5B
    ld   [$9C4E], a                               ; $5D56: $EA $4E $9C
    ld   a, $5F                                   ; $5D59: $3E $5F
    ld   [$9C4F], a                               ; $5D5B: $EA $4F $9C
    ld   [$9C6D], a                               ; $5D5E: $EA $6D $9C
    ld   a, $63                                   ; $5D61: $3E $63
    ld   [$9C6E], a                               ; $5D63: $EA $6E $9C
    ld   a, $67                                   ; $5D66: $3E $67
    ld   [$9C6F], a                               ; $5D68: $EA $6F $9C
    ld   [$9C8D], a                               ; $5D6B: $EA $8D $9C
    ld   a, $6B                                   ; $5D6E: $3E $6B
    ld   [$9C8E], a                               ; $5D70: $EA $8E $9C
    ld   [$9CAC], a                               ; $5D73: $EA $AC $9C
    ld   a, $63                                   ; $5D76: $3E $63
    ld   [$9C8C], a                               ; $5D78: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5D7B: $C3 $BD $60


Jump_01F_5D7E:
    ld   a, $52                                   ; $5D7E: $3E $52
    ld   [$9C2E], a                               ; $5D80: $EA $2E $9C
    ld   a, $56                                   ; $5D83: $3E $56
    ld   [$9C2F], a                               ; $5D85: $EA $2F $9C
    ld   [$9C4D], a                               ; $5D88: $EA $4D $9C
    ld   a, $5A                                   ; $5D8B: $3E $5A
    ld   [$9C4E], a                               ; $5D8D: $EA $4E $9C
    ld   a, $5E                                   ; $5D90: $3E $5E
    ld   [$9C4F], a                               ; $5D92: $EA $4F $9C
    ld   [$9C6D], a                               ; $5D95: $EA $6D $9C
    ld   a, $62                                   ; $5D98: $3E $62
    ld   [$9C6E], a                               ; $5D9A: $EA $6E $9C
    ld   a, $66                                   ; $5D9D: $3E $66
    ld   [$9C6F], a                               ; $5D9F: $EA $6F $9C
    ld   [$9C8D], a                               ; $5DA2: $EA $8D $9C
    ld   a, $6A                                   ; $5DA5: $3E $6A
    ld   [$9C8E], a                               ; $5DA7: $EA $8E $9C
    ld   [$9CAC], a                               ; $5DAA: $EA $AC $9C
    ld   a, $62                                   ; $5DAD: $3E $62
    ld   [$9C8C], a                               ; $5DAF: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5DB2: $C3 $BD $60


Jump_01F_5DB5:
    ld   a, $51                                   ; $5DB5: $3E $51
    ld   [$9C2E], a                               ; $5DB7: $EA $2E $9C
    ld   a, $55                                   ; $5DBA: $3E $55
    ld   [$9C2F], a                               ; $5DBC: $EA $2F $9C
    ld   [$9C4D], a                               ; $5DBF: $EA $4D $9C
    ld   a, $59                                   ; $5DC2: $3E $59
    ld   [$9C4E], a                               ; $5DC4: $EA $4E $9C
    ld   a, $5D                                   ; $5DC7: $3E $5D
    ld   [$9C4F], a                               ; $5DC9: $EA $4F $9C
    ld   [$9C6D], a                               ; $5DCC: $EA $6D $9C
    ld   a, $61                                   ; $5DCF: $3E $61
    ld   [$9C6E], a                               ; $5DD1: $EA $6E $9C
    ld   a, $65                                   ; $5DD4: $3E $65
    ld   [$9C6F], a                               ; $5DD6: $EA $6F $9C
    ld   [$9C8D], a                               ; $5DD9: $EA $8D $9C
    ld   a, $69                                   ; $5DDC: $3E $69
    ld   [$9C8E], a                               ; $5DDE: $EA $8E $9C
    ld   [$9CAC], a                               ; $5DE1: $EA $AC $9C
    ld   a, $61                                   ; $5DE4: $3E $61
    ld   [$9C8C], a                               ; $5DE6: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5DE9: $C3 $BD $60


Jump_01F_5DEC:
    ld   a, $50                                   ; $5DEC: $3E $50
    ld   [$9C2E], a                               ; $5DEE: $EA $2E $9C
    ld   a, $54                                   ; $5DF1: $3E $54
    ld   [$9C2F], a                               ; $5DF3: $EA $2F $9C
    ld   [$9C4D], a                               ; $5DF6: $EA $4D $9C
    ld   a, $58                                   ; $5DF9: $3E $58
    ld   [$9C4E], a                               ; $5DFB: $EA $4E $9C
    ld   a, $5C                                   ; $5DFE: $3E $5C
    ld   [$9C4F], a                               ; $5E00: $EA $4F $9C
    ld   [$9C6D], a                               ; $5E03: $EA $6D $9C
    ld   a, $60                                   ; $5E06: $3E $60
    ld   [$9C6E], a                               ; $5E08: $EA $6E $9C
    ld   a, $64                                   ; $5E0B: $3E $64
    ld   [$9C6F], a                               ; $5E0D: $EA $6F $9C
    ld   [$9C8D], a                               ; $5E10: $EA $8D $9C
    ld   a, $68                                   ; $5E13: $3E $68
    ld   [$9C8E], a                               ; $5E15: $EA $8E $9C
    ld   [$9CAC], a                               ; $5E18: $EA $AC $9C
    ld   a, $60                                   ; $5E1B: $3E $60
    ld   [$9C8C], a                               ; $5E1D: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5E20: $C3 $BD $60


Jump_01F_5E23:
    ld   a, $53                                   ; $5E23: $3E $53
    ld   [$9C2F], a                               ; $5E25: $EA $2F $9C
    ld   [$9C4D], a                               ; $5E28: $EA $4D $9C
    ld   a, $57                                   ; $5E2B: $3E $57
    ld   [$9C4E], a                               ; $5E2D: $EA $4E $9C
    ld   a, $5B                                   ; $5E30: $3E $5B
    ld   [$9C4F], a                               ; $5E32: $EA $4F $9C
    ld   [$9C6D], a                               ; $5E35: $EA $6D $9C
    ld   a, $5F                                   ; $5E38: $3E $5F
    ld   [$9C6E], a                               ; $5E3A: $EA $6E $9C
    ld   a, $63                                   ; $5E3D: $3E $63
    ld   [$9C6F], a                               ; $5E3F: $EA $6F $9C
    ld   [$9C8D], a                               ; $5E42: $EA $8D $9C
    ld   a, $67                                   ; $5E45: $3E $67
    ld   [$9C8E], a                               ; $5E47: $EA $8E $9C
    ld   [$9CAC], a                               ; $5E4A: $EA $AC $9C
    ld   a, $6B                                   ; $5E4D: $3E $6B
    ld   [$9C8F], a                               ; $5E4F: $EA $8F $9C
    ld   [$9CAD], a                               ; $5E52: $EA $AD $9C
    ld   a, $5F                                   ; $5E55: $3E $5F
    ld   [$9C8C], a                               ; $5E57: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5E5A: $C3 $BD $60


Jump_01F_5E5D:
    ld   a, $52                                   ; $5E5D: $3E $52
    ld   [$9C2F], a                               ; $5E5F: $EA $2F $9C
    ld   [$9C4D], a                               ; $5E62: $EA $4D $9C
    ld   a, $56                                   ; $5E65: $3E $56
    ld   [$9C4E], a                               ; $5E67: $EA $4E $9C
    ld   a, $5A                                   ; $5E6A: $3E $5A
    ld   [$9C4F], a                               ; $5E6C: $EA $4F $9C
    ld   [$9C6D], a                               ; $5E6F: $EA $6D $9C
    ld   a, $5E                                   ; $5E72: $3E $5E
    ld   [$9C6E], a                               ; $5E74: $EA $6E $9C
    ld   a, $62                                   ; $5E77: $3E $62
    ld   [$9C6F], a                               ; $5E79: $EA $6F $9C
    ld   [$9C8D], a                               ; $5E7C: $EA $8D $9C
    ld   a, $66                                   ; $5E7F: $3E $66
    ld   [$9C8E], a                               ; $5E81: $EA $8E $9C
    ld   [$9CAC], a                               ; $5E84: $EA $AC $9C
    ld   a, $6A                                   ; $5E87: $3E $6A
    ld   [$9C8F], a                               ; $5E89: $EA $8F $9C
    ld   [$9CAD], a                               ; $5E8C: $EA $AD $9C
    ld   a, $5E                                   ; $5E8F: $3E $5E
    ld   [$9C8C], a                               ; $5E91: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5E94: $C3 $BD $60


Jump_01F_5E97:
    ld   a, $51                                   ; $5E97: $3E $51
    ld   [$9C2F], a                               ; $5E99: $EA $2F $9C
    ld   [$9C4D], a                               ; $5E9C: $EA $4D $9C
    ld   a, $55                                   ; $5E9F: $3E $55
    ld   [$9C4E], a                               ; $5EA1: $EA $4E $9C
    ld   a, $59                                   ; $5EA4: $3E $59
    ld   [$9C4F], a                               ; $5EA6: $EA $4F $9C
    ld   [$9C6D], a                               ; $5EA9: $EA $6D $9C
    ld   a, $5D                                   ; $5EAC: $3E $5D
    ld   [$9C6E], a                               ; $5EAE: $EA $6E $9C
    ld   a, $61                                   ; $5EB1: $3E $61
    ld   [$9C6F], a                               ; $5EB3: $EA $6F $9C
    ld   [$9C8D], a                               ; $5EB6: $EA $8D $9C
    ld   a, $65                                   ; $5EB9: $3E $65
    ld   [$9C8E], a                               ; $5EBB: $EA $8E $9C
    ld   [$9CAC], a                               ; $5EBE: $EA $AC $9C
    ld   a, $69                                   ; $5EC1: $3E $69
    ld   [$9C8F], a                               ; $5EC3: $EA $8F $9C
    ld   [$9CAD], a                               ; $5EC6: $EA $AD $9C
    ld   a, $5D                                   ; $5EC9: $3E $5D
    ld   [$9C8C], a                               ; $5ECB: $EA $8C $9C
    jp   Jump_01F_60BD                            ; $5ECE: $C3 $BD $60


Jump_01F_5ED1:
    ld   a, $50                                   ; $5ED1: $3E $50
    ld   [$9C2F], a                               ; $5ED3: $EA $2F $9C
    ld   [$9C4D], a                               ; $5ED6: $EA $4D $9C
    ld   [$9C8C], a                               ; $5ED9: $EA $8C $9C
    ld   a, $54                                   ; $5EDC: $3E $54
    ld   [$9C4E], a                               ; $5EDE: $EA $4E $9C
    ld   a, $58                                   ; $5EE1: $3E $58
    ld   [$9C4F], a                               ; $5EE3: $EA $4F $9C
    ld   [$9C6D], a                               ; $5EE6: $EA $6D $9C
    ld   a, $5C                                   ; $5EE9: $3E $5C
    ld   [$9C6E], a                               ; $5EEB: $EA $6E $9C
    ld   a, $60                                   ; $5EEE: $3E $60
    ld   [$9C6F], a                               ; $5EF0: $EA $6F $9C
    ld   [$9C8D], a                               ; $5EF3: $EA $8D $9C
    ld   a, $64                                   ; $5EF6: $3E $64
    ld   [$9C8E], a                               ; $5EF8: $EA $8E $9C
    ld   [$9CAC], a                               ; $5EFB: $EA $AC $9C
    ld   a, $68                                   ; $5EFE: $3E $68
    ld   [$9C8F], a                               ; $5F00: $EA $8F $9C
    ld   [$9CAD], a                               ; $5F03: $EA $AD $9C
    jp   Jump_01F_60BD                            ; $5F06: $C3 $BD $60


Jump_01F_5F09:
    ld   a, $53                                   ; $5F09: $3E $53
    ld   [$9C4E], a                               ; $5F0B: $EA $4E $9C
    ld   a, $57                                   ; $5F0E: $3E $57
    ld   [$9C4F], a                               ; $5F10: $EA $4F $9C
    ld   [$9C6D], a                               ; $5F13: $EA $6D $9C
    ld   a, $5B                                   ; $5F16: $3E $5B
    ld   [$9C6E], a                               ; $5F18: $EA $6E $9C
    ld   a, $5F                                   ; $5F1B: $3E $5F
    ld   [$9C6F], a                               ; $5F1D: $EA $6F $9C
    ld   [$9C8D], a                               ; $5F20: $EA $8D $9C
    ld   a, $63                                   ; $5F23: $3E $63
    ld   [$9C8E], a                               ; $5F25: $EA $8E $9C
    ld   [$9CAC], a                               ; $5F28: $EA $AC $9C
    ld   a, $67                                   ; $5F2B: $3E $67
    ld   [$9C8F], a                               ; $5F2D: $EA $8F $9C
    ld   [$9CAD], a                               ; $5F30: $EA $AD $9C
    ld   a, $6B                                   ; $5F33: $3E $6B
    ld   [$9CAE], a                               ; $5F35: $EA $AE $9C
    ld   [$9CCC], a                               ; $5F38: $EA $CC $9C
    jp   Jump_01F_60BD                            ; $5F3B: $C3 $BD $60


Jump_01F_5F3E:
    ld   a, $52                                   ; $5F3E: $3E $52
    ld   [$9C4E], a                               ; $5F40: $EA $4E $9C
    ld   a, $56                                   ; $5F43: $3E $56
    ld   [$9C4F], a                               ; $5F45: $EA $4F $9C
    ld   [$9C6D], a                               ; $5F48: $EA $6D $9C
    ld   a, $5A                                   ; $5F4B: $3E $5A
    ld   [$9C6E], a                               ; $5F4D: $EA $6E $9C
    ld   a, $5E                                   ; $5F50: $3E $5E
    ld   [$9C6F], a                               ; $5F52: $EA $6F $9C
    ld   [$9C8D], a                               ; $5F55: $EA $8D $9C
    ld   a, $62                                   ; $5F58: $3E $62
    ld   [$9C8E], a                               ; $5F5A: $EA $8E $9C
    ld   [$9CAC], a                               ; $5F5D: $EA $AC $9C
    ld   a, $66                                   ; $5F60: $3E $66
    ld   [$9C8F], a                               ; $5F62: $EA $8F $9C
    ld   [$9CAD], a                               ; $5F65: $EA $AD $9C
    ld   a, $6A                                   ; $5F68: $3E $6A
    ld   [$9CAE], a                               ; $5F6A: $EA $AE $9C
    ld   [$9CCC], a                               ; $5F6D: $EA $CC $9C
    jp   Jump_01F_60BD                            ; $5F70: $C3 $BD $60


Jump_01F_5F73:
    ld   a, $51                                   ; $5F73: $3E $51
    ld   [$9C4E], a                               ; $5F75: $EA $4E $9C
    ld   a, $55                                   ; $5F78: $3E $55
    ld   [$9C4F], a                               ; $5F7A: $EA $4F $9C
    ld   [$9C6D], a                               ; $5F7D: $EA $6D $9C
    ld   a, $59                                   ; $5F80: $3E $59
    ld   [$9C6E], a                               ; $5F82: $EA $6E $9C
    ld   a, $5D                                   ; $5F85: $3E $5D
    ld   [$9C6F], a                               ; $5F87: $EA $6F $9C
    ld   [$9C8D], a                               ; $5F8A: $EA $8D $9C
    ld   a, $61                                   ; $5F8D: $3E $61
    ld   [$9C8E], a                               ; $5F8F: $EA $8E $9C
    ld   [$9CAC], a                               ; $5F92: $EA $AC $9C
    ld   a, $65                                   ; $5F95: $3E $65
    ld   [$9C8F], a                               ; $5F97: $EA $8F $9C
    ld   [$9CAD], a                               ; $5F9A: $EA $AD $9C
    ld   a, $69                                   ; $5F9D: $3E $69
    ld   [$9CAE], a                               ; $5F9F: $EA $AE $9C
    ld   [$9CCC], a                               ; $5FA2: $EA $CC $9C
    jp   Jump_01F_60BD                            ; $5FA5: $C3 $BD $60


Jump_01F_5FA8:
    ld   a, $50                                   ; $5FA8: $3E $50
    ld   [$9C4E], a                               ; $5FAA: $EA $4E $9C
    ld   a, $54                                   ; $5FAD: $3E $54
    ld   [$9C4F], a                               ; $5FAF: $EA $4F $9C
    ld   [$9C6D], a                               ; $5FB2: $EA $6D $9C
    ld   a, $58                                   ; $5FB5: $3E $58
    ld   [$9C6E], a                               ; $5FB7: $EA $6E $9C
    ld   a, $5C                                   ; $5FBA: $3E $5C
    ld   [$9C6F], a                               ; $5FBC: $EA $6F $9C
    ld   [$9C8D], a                               ; $5FBF: $EA $8D $9C
    ld   a, $60                                   ; $5FC2: $3E $60
    ld   [$9C8E], a                               ; $5FC4: $EA $8E $9C
    ld   [$9CAC], a                               ; $5FC7: $EA $AC $9C
    ld   a, $64                                   ; $5FCA: $3E $64
    ld   [$9C8F], a                               ; $5FCC: $EA $8F $9C
    ld   [$9CAD], a                               ; $5FCF: $EA $AD $9C
    ld   a, $68                                   ; $5FD2: $3E $68
    ld   [$9CAE], a                               ; $5FD4: $EA $AE $9C
    ld   [$9CCC], a                               ; $5FD7: $EA $CC $9C
    jp   Jump_01F_60BD                            ; $5FDA: $C3 $BD $60


Jump_01F_5FDD:
    ld   a, $53                                   ; $5FDD: $3E $53
    ld   [$9C4F], a                               ; $5FDF: $EA $4F $9C
    ld   [$9C6D], a                               ; $5FE2: $EA $6D $9C
    ld   a, $57                                   ; $5FE5: $3E $57
    ld   [$9C6E], a                               ; $5FE7: $EA $6E $9C
    ld   a, $5B                                   ; $5FEA: $3E $5B
    ld   [$9C6F], a                               ; $5FEC: $EA $6F $9C
    ld   [$9C8D], a                               ; $5FEF: $EA $8D $9C
    ld   a, $5F                                   ; $5FF2: $3E $5F
    ld   [$9C8E], a                               ; $5FF4: $EA $8E $9C
    ld   [$9CAC], a                               ; $5FF7: $EA $AC $9C
    ld   a, $63                                   ; $5FFA: $3E $63
    ld   [$9C8F], a                               ; $5FFC: $EA $8F $9C
    ld   [$9CAD], a                               ; $5FFF: $EA $AD $9C
    ld   a, $67                                   ; $6002: $3E $67
    ld   [$9CAE], a                               ; $6004: $EA $AE $9C
    ld   [$9CCC], a                               ; $6007: $EA $CC $9C
    ld   a, $6B                                   ; $600A: $3E $6B
    ld   [$9CAF], a                               ; $600C: $EA $AF $9C
    ld   [$9CCD], a                               ; $600F: $EA $CD $9C
    jp   Jump_01F_60BD                            ; $6012: $C3 $BD $60


Jump_01F_6015:
    ld   a, $52                                   ; $6015: $3E $52
    ld   [$9C4F], a                               ; $6017: $EA $4F $9C
    ld   [$9C6D], a                               ; $601A: $EA $6D $9C
    ld   a, $56                                   ; $601D: $3E $56
    ld   [$9C6E], a                               ; $601F: $EA $6E $9C
    ld   a, $5A                                   ; $6022: $3E $5A
    ld   [$9C6F], a                               ; $6024: $EA $6F $9C
    ld   [$9C8D], a                               ; $6027: $EA $8D $9C
    ld   a, $5E                                   ; $602A: $3E $5E
    ld   [$9C8E], a                               ; $602C: $EA $8E $9C
    ld   [$9CAC], a                               ; $602F: $EA $AC $9C
    ld   a, $62                                   ; $6032: $3E $62
    ld   [$9C8F], a                               ; $6034: $EA $8F $9C
    ld   [$9CAD], a                               ; $6037: $EA $AD $9C
    ld   a, $66                                   ; $603A: $3E $66
    ld   [$9CAE], a                               ; $603C: $EA $AE $9C
    ld   [$9CCC], a                               ; $603F: $EA $CC $9C
    ld   a, $6A                                   ; $6042: $3E $6A
    ld   [$9CAF], a                               ; $6044: $EA $AF $9C
    ld   [$9CCD], a                               ; $6047: $EA $CD $9C
    jp   Jump_01F_60BD                            ; $604A: $C3 $BD $60


Jump_01F_604D:
    ld   a, $51                                   ; $604D: $3E $51
    ld   [$9C4F], a                               ; $604F: $EA $4F $9C
    ld   [$9C6D], a                               ; $6052: $EA $6D $9C
    ld   a, $55                                   ; $6055: $3E $55
    ld   [$9C6E], a                               ; $6057: $EA $6E $9C
    ld   a, $59                                   ; $605A: $3E $59
    ld   [$9C6F], a                               ; $605C: $EA $6F $9C
    ld   [$9C8D], a                               ; $605F: $EA $8D $9C
    ld   a, $5D                                   ; $6062: $3E $5D
    ld   [$9C8E], a                               ; $6064: $EA $8E $9C
    ld   [$9CAC], a                               ; $6067: $EA $AC $9C
    ld   a, $61                                   ; $606A: $3E $61
    ld   [$9C8F], a                               ; $606C: $EA $8F $9C
    ld   [$9CAD], a                               ; $606F: $EA $AD $9C
    ld   a, $65                                   ; $6072: $3E $65
    ld   [$9CAE], a                               ; $6074: $EA $AE $9C
    ld   [$9CCC], a                               ; $6077: $EA $CC $9C
    ld   a, $69                                   ; $607A: $3E $69
    ld   [$9CAF], a                               ; $607C: $EA $AF $9C
    ld   [$9CCD], a                               ; $607F: $EA $CD $9C
    jp   Jump_01F_60BD                            ; $6082: $C3 $BD $60


Jump_01F_6085:
    ld   a, $50                                   ; $6085: $3E $50
    ld   [$9C4F], a                               ; $6087: $EA $4F $9C
    ld   [$9C6D], a                               ; $608A: $EA $6D $9C
    ld   a, $54                                   ; $608D: $3E $54
    ld   [$9C6E], a                               ; $608F: $EA $6E $9C
    ld   a, $58                                   ; $6092: $3E $58
    ld   [$9C6F], a                               ; $6094: $EA $6F $9C
    ld   [$9C8D], a                               ; $6097: $EA $8D $9C
    ld   a, $5C                                   ; $609A: $3E $5C
    ld   [$9C8E], a                               ; $609C: $EA $8E $9C
    ld   [$9CAC], a                               ; $609F: $EA $AC $9C
    ld   a, $60                                   ; $60A2: $3E $60
    ld   [$9C8F], a                               ; $60A4: $EA $8F $9C
    ld   [$9CAD], a                               ; $60A7: $EA $AD $9C
    ld   a, $64                                   ; $60AA: $3E $64
    ld   [$9CAE], a                               ; $60AC: $EA $AE $9C
    ld   [$9CCC], a                               ; $60AF: $EA $CC $9C
    ld   a, $68                                   ; $60B2: $3E $68
    ld   [$9CAF], a                               ; $60B4: $EA $AF $9C
    ld   [$9CCD], a                               ; $60B7: $EA $CD $9C
    jp   Jump_01F_60BD                            ; $60BA: $C3 $BD $60


Jump_01F_60BD:
    ld   a, [$D270]                               ; $60BD: $FA $70 $D2
    ld   [$D271], a                               ; $60C0: $EA $71 $D2

Call_01F_60C3:
    ret                                           ; $60C3: $C9


    xor  a                                        ; $60C4: $AF
    ldh  [rSCY], a                                ; $60C5: $E0 $42
    ldh  [rSCX], a                                ; $60C7: $E0 $43
    ret                                           ; $60C9: $C9


Call_01F_60CA:
    ldh  a, [rLCDC]                               ; $60CA: $F0 $40
    set  5, a                                     ; $60CC: $CB $EF
    set  1, a                                     ; $60CE: $CB $CF
    ldh  [rLCDC], a                               ; $60D0: $E0 $40
    ldh  a, [$FFA1]                               ; $60D2: $F0 $A1
    ldh  [rSCY], a                                ; $60D4: $E0 $42
    ldh  a, [$FFA0]                               ; $60D6: $F0 $A0
    ldh  [rSCX], a                                ; $60D8: $E0 $43
    call Call_000_1A34                            ; $60DA: $CD $34 $1A
    ret                                           ; $60DD: $C9


Call_01F_60DE:
    call Call_000_0C91                            ; $60DE: $CD $91 $0C
    ldh  a, [rLCDC]                               ; $60E1: $F0 $40
    set  5, a                                     ; $60E3: $CB $EF
    set  1, a                                     ; $60E5: $CB $CF
    ldh  [rLCDC], a                               ; $60E7: $E0 $40
    ldh  a, [$FFA1]                               ; $60E9: $F0 $A1
    ldh  [rSCY], a                                ; $60EB: $E0 $42
    ldh  a, [$FFA0]                               ; $60ED: $F0 $A0
    ldh  [rSCX], a                                ; $60EF: $E0 $43
    call Call_000_1C4E                            ; $60F1: $CD $4E $1C
    ret                                           ; $60F4: $C9


Call_01F_60F5:
    ld   a, [$D283]                               ; $60F5: $FA $83 $D2
    ld   b, a                                     ; $60F8: $47
    ld   a, [$D284]                               ; $60F9: $FA $84 $D2
    ld   c, a                                     ; $60FC: $4F
    ld   a, [$D287]                               ; $60FD: $FA $87 $D2
    ld   h, a                                     ; $6100: $67
    ld   a, [$D288]                               ; $6101: $FA $88 $D2
    ld   l, a                                     ; $6104: $6F
    ld   a, [hl+]                                 ; $6105: $2A
    ld   [bc], a                                  ; $6106: $02
    ld   a, [hl]                                  ; $6107: $7E
    cp   $FF                                      ; $6108: $FE $FF
    jr   z, jr_01F_611F                           ; $610A: $28 $13

    ld   a, [$D285]                               ; $610C: $FA $85 $D2
    ld   b, a                                     ; $610F: $47
    ld   a, [$D286]                               ; $6110: $FA $86 $D2
    ld   c, a                                     ; $6113: $4F
    ld   a, [hl+]                                 ; $6114: $2A
    ld   [bc], a                                  ; $6115: $02
    inc  bc                                       ; $6116: $03
    ld   a, [hl+]                                 ; $6117: $2A
    ld   [bc], a                                  ; $6118: $02
    inc  bc                                       ; $6119: $03
    ld   a, [hl+]                                 ; $611A: $2A
    ld   [bc], a                                  ; $611B: $02
    inc  bc                                       ; $611C: $03
    ld   a, [hl+]                                 ; $611D: $2A
    ld   [bc], a                                  ; $611E: $02

jr_01F_611F:
    ret                                           ; $611F: $C9


Data_01F_6120:
    DB   $3E, $12, $13, $14, $15, $3F, $FF, $3E, $12, $13, $14, $15, $3F, $FF, $1D, $12
    DB   $13, $1B, $1C, $11, $FF, $10, $12, $13, $14, $15, $11, $FF, $10, $12, $13, $14
    DB   $15, $11, $FF, $10, $12, $13, $14, $15, $11, $FF, $10, $12, $13, $14, $15, $11
    DB   $FF, $10, $12, $13, $14, $15, $11, $FF, $10, $12, $13, $14, $15, $11, $FF, $10
    DB   $12, $13, $14, $15, $11, $FF, $10, $12, $13, $14, $15, $11, $FF

    DB   $10                                      ; $616D: $10
    ld   [de], a                                  ; $616E: $12
    inc  de                                       ; $616F: $13
    inc  d                                        ; $6170: $14
    dec  d                                        ; $6171: $15
    DB   $11                                      ; $6172: $11
    rst  $38                                      ; $6173: $FF

Data_01F_6174:
    DB   $16, $16, $16, $16, $16, $16, $FF, $25, $16, $16, $16, $16, $26, $FF, $21, $33
    DB   $34, $35, $36, $16, $FF, $16, $16, $16, $16, $16, $16, $FF, $16, $16, $16, $16
    DB   $16, $16, $FF, $16, $16, $16, $16, $16, $16, $FF

    ld   d, $16                                   ; $619E: $16 $16
    ld   d, $16                                   ; $61A0: $16 $16
    ld   d, $16                                   ; $61A2: $16 $16
    rst  $38                                      ; $61A4: $FF
    ld   d, $16                                   ; $61A5: $16 $16
    ld   d, $16                                   ; $61A7: $16 $16
    ld   d, $16                                   ; $61A9: $16 $16
    rst  $38                                      ; $61AB: $FF
    ld   d, $16                                   ; $61AC: $16 $16
    ld   d, $16                                   ; $61AE: $16 $16
    ld   d, $16                                   ; $61B0: $16 $16
    rst  $38                                      ; $61B2: $FF
    ld   d, $16                                   ; $61B3: $16 $16
    ld   d, $16                                   ; $61B5: $16 $16
    ld   d, $16                                   ; $61B7: $16 $16
    rst  $38                                      ; $61B9: $FF
    ld   d, $16                                   ; $61BA: $16 $16
    ld   d, $16                                   ; $61BC: $16 $16
    ld   d, $16                                   ; $61BE: $16 $16
    rst  $38                                      ; $61C0: $FF
    ld   d, $16                                   ; $61C1: $16 $16
    ld   d, $16                                   ; $61C3: $16 $16
    ld   d, $16                                   ; $61C5: $16 $16
    rst  $38                                      ; $61C7: $FF

Data_01F_61C8:
    DB   $28, $28, $28, $28

Data_01F_61CC:
    DB   $28, $26, $24, $22, $20, $1E, $1C, $1A, $18, $16, $14, $12
    DB   $10, $0E, $0C, $0A, $08, $06, $04, $02, $01, $00, $00, $01, $02, $03, $04, $06
    DB   $09, $0C, $0F, $12, $14, $16, $19, $1C, $20, $24, $29, $2E, $34, $3A, $41, $48
    DB   $4F, $55, $5A, $5E, $60, $60, $5E, $5C, $59, $57, $51, $4C, $47, $41, $3E, $3A
    DB   $38, $37, $36, $34, $33, $35, $38, $3B, $3D, $3E, $3F, $3F, $3E, $3E, $3D, $3C
    DB   $3B, $39, $38, $37, $34, $30, $2E, $2C, $2B, $2A, $29, $28, $27, $26, $25, $24
    DB   $23, $22, $21, $21, $20, $1F, $1F, $1E, $1E, $1E, $1D, $1D, $1D, $1C, $1C, $1C
    DB   $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C, $1C

Data_01F_6248:
    DB   $88, $88, $88, $88

Data_01F_624C:
    DB   $88, $88, $88, $88, $88, $88, $87, $87, $86, $86, $85, $85
    DB   $84, $84, $83, $83, $82, $81, $80, $7E, $7C, $7A, $78, $77, $76, $74, $72, $71
    DB   $6F, $6C, $6B, $6A, $69, $68, $67, $66, $64, $63, $62, $61, $5F, $5D, $5B, $58
    DB   $56, $53, $50, $4C, $46, $41, $3D, $3B, $38, $37, $36, $36, $36, $37, $38, $3B
    DB   $3D, $40, $43, $46, $49, $4C, $4D, $4C, $4B, $49, $47, $44, $42, $3F, $3D, $3B
    DB   $39, $37, $36, $34, $33, $32, $33, $34, $36, $37, $39, $3B, $3D, $3F, $40, $41
    DB   $42, $43, $44, $45, $46, $46, $45, $43, $41, $3F, $3E, $3C, $3B, $3A, $39, $38
    DB   $37, $36, $35, $34, $33, $32, $31, $30, $2F, $2E, $2D, $2C, $2B, $2A, $29, $28

Data_01F_62C8:
    nop                                           ; $62C8: $00
    ld   bc, $0302                                ; $62C9: $01 $02 $03
    inc  b                                        ; $62CC: $04
    dec  b                                        ; $62CD: $05
    ld   b, $07                                   ; $62CE: $06 $07
    rlca                                          ; $62D0: $07
    ld   [$0808], sp                              ; $62D1: $08 $08 $08
    ld   [$0808], sp                              ; $62D4: $08 $08 $08
    rlca                                          ; $62D7: $07
    rlca                                          ; $62D8: $07
    ld   b, $05                                   ; $62D9: $06 $05
    inc  b                                        ; $62DB: $04
    inc  bc                                       ; $62DC: $03
    ld   [bc], a                                  ; $62DD: $02
    ld   bc, $FF00                                ; $62DE: $01 $00 $FF
    cp   $FD                                      ; $62E1: $FE $FD
    DB   $FC                                      ; $62E3: $FC
    ei                                            ; $62E4: $FB
    ei                                            ; $62E5: $FB
    ld   a, [$F9F9]                               ; $62E6: $FA $F9 $F9
    ld   hl, sp-$08                               ; $62E9: $F8 $F8
    ld   hl, sp-$08                               ; $62EB: $F8 $F8
    ld   hl, sp-$08                               ; $62ED: $F8 $F8
    ld   sp, hl                                   ; $62EF: $F9
    ld   sp, hl                                   ; $62F0: $F9
    ld   a, [$FBFB]                               ; $62F1: $FA $FB $FB
    DB   $FC                                      ; $62F4: $FC
    DB   $FD                                      ; $62F5: $FD
    cp   $FF                                      ; $62F6: $FE $FF

Data_01F_62F8:
    nop                                           ; $62F8: $00
    DB   $FD                                      ; $62F9: $FD
    DB   $FD                                      ; $62FA: $FD
    cp   $FE                                      ; $62FB: $FE $FE
    cp   $FE                                      ; $62FD: $FE $FE
    cp   $FE                                      ; $62FF: $FE $FE
    cp   $FF                                      ; $6301: $FE $FF
    rst  $38                                      ; $6303: $FF
    nop                                           ; $6304: $00
    rst  $38                                      ; $6305: $FF
    nop                                           ; $6306: $00
    rst  $38                                      ; $6307: $FF
    nop                                           ; $6308: $00
    nop                                           ; $6309: $00
    rst  $38                                      ; $630A: $FF
    nop                                           ; $630B: $00
    nop                                           ; $630C: $00
    nop                                           ; $630D: $00
    nop                                           ; $630E: $00
    nop                                           ; $630F: $00
    ld   bc, $0000                                ; $6310: $01 $00 $00
    ld   bc, $0100                                ; $6313: $01 $00 $01
    nop                                           ; $6316: $00
    ld   bc, $0201                                ; $6317: $01 $01 $02
    ld   [bc], a                                  ; $631A: $02
    ld   [bc], a                                  ; $631B: $02
    ld   [bc], a                                  ; $631C: $02
    ld   [bc], a                                  ; $631D: $02
    ld   [bc], a                                  ; $631E: $02
    ld   [bc], a                                  ; $631F: $02
    inc  bc                                       ; $6320: $03
    inc  bc                                       ; $6321: $03

Data_01F_6322:
    nop                                           ; $6322: $00
    nop                                           ; $6323: $00
    nop                                           ; $6324: $00
    nop                                           ; $6325: $00
    ld   bc, $0101                                ; $6326: $01 $01 $01
    ld   [bc], a                                  ; $6329: $02
    ld   [bc], a                                  ; $632A: $02
    inc  bc                                       ; $632B: $03
    inc  bc                                       ; $632C: $03
    inc  b                                        ; $632D: $04
    dec  b                                        ; $632E: $05
    ld   b, $08                                   ; $632F: $06 $08
    ld   a, [bc]                                  ; $6331: $0A
    inc  c                                        ; $6332: $0C
    ld   c, $10                                   ; $6333: $0E $10
    ld   [de], a                                  ; $6335: $12
    dec  d                                        ; $6336: $15
    jr   @+$1D                                    ; $6337: $18 $1B

    ld   e, $21                                   ; $6339: $1E $21
    inc  h                                        ; $633B: $24
    jr   z, @+$2A                                 ; $633C: $28 $28

    ld   h, $24                                   ; $633E: $26 $24
    inc  hl                                       ; $6340: $23
    ld   [hl+], a                                 ; $6341: $22
    ld   hl, $1F20                                ; $6342: $21 $20 $1F
    ld   e, $1D                                   ; $6345: $1E $1D
    inc  e                                        ; $6347: $1C
    inc  e                                        ; $6348: $1C
    dec  de                                       ; $6349: $1B
    dec  de                                       ; $634A: $1B
    ld   a, [de]                                  ; $634B: $1A
    ld   a, [de]                                  ; $634C: $1A
    add  hl, de                                   ; $634D: $19
    add  hl, de                                   ; $634E: $19
    jr   jr_01F_6369                              ; $634F: $18 $18

    jr   jr_01F_636B                              ; $6351: $18 $18

    jr   jr_01F_636D                              ; $6353: $18 $18

    add  hl, de                                   ; $6355: $19
    add  hl, de                                   ; $6356: $19
    ld   a, [de]                                  ; $6357: $1A
    ld   a, [de]                                  ; $6358: $1A
    dec  de                                       ; $6359: $1B
    dec  de                                       ; $635A: $1B
    inc  e                                        ; $635B: $1C
    inc  e                                        ; $635C: $1C
    dec  e                                        ; $635D: $1D
    ld   e, $1F                                   ; $635E: $1E $1F
    jr   nz, jr_01F_6383                          ; $6360: $20 $21

    ld   [hl+], a                                 ; $6362: $22
    inc  hl                                       ; $6363: $23
    inc  h                                        ; $6364: $24
    DB   $26

Data_01F_6366:
    DB   $A8
    and  a                                        ; $6367: $A7
    and  [hl]                                     ; $6368: $A6

jr_01F_6369:
    and  l                                        ; $6369: $A5
    and  e                                        ; $636A: $A3

jr_01F_636B:
    and  c                                        ; $636B: $A1
    sbc  a                                        ; $636C: $9F

jr_01F_636D:
    sbc  l                                        ; $636D: $9D
    sbc  e                                        ; $636E: $9B
    sbc  c                                        ; $636F: $99
    sub  a                                        ; $6370: $97
    sub  l                                        ; $6371: $95
    sub  e                                        ; $6372: $93
    sub  c                                        ; $6373: $91
    adc  a                                        ; $6374: $8F
    adc  l                                        ; $6375: $8D
    adc  e                                        ; $6376: $8B
    adc  c                                        ; $6377: $89
    add  a                                        ; $6378: $87
    add  l                                        ; $6379: $85
    add  e                                        ; $637A: $83
    add  c                                        ; $637B: $81
    ld   a, a                                     ; $637C: $7F
    ld   a, l                                     ; $637D: $7D
    ld   a, e                                     ; $637E: $7B
    ld   a, c                                     ; $637F: $79
    ld   a, b                                     ; $6380: $78
    ld   a, b                                     ; $6381: $78
    ld   [hl], a                                  ; $6382: $77

jr_01F_6383:
    halt                                          ; $6383: $76
    ld   [hl], l                                  ; $6384: $75
    ld   [hl], h                                  ; $6385: $74
    ld   [hl], e                                  ; $6386: $73
    ld   [hl], d                                  ; $6387: $72
    ld   [hl], c                                  ; $6388: $71
    ld   [hl], b                                  ; $6389: $70
    ld   l, a                                     ; $638A: $6F
    ld   l, [hl]                                  ; $638B: $6E
    ld   l, l                                     ; $638C: $6D
    ld   l, h                                     ; $638D: $6C
    ld   l, e                                     ; $638E: $6B
    ld   l, d                                     ; $638F: $6A
    ld   l, c                                     ; $6390: $69
    ld   l, b                                     ; $6391: $68
    ld   h, a                                     ; $6392: $67
    ld   h, [hl]                                  ; $6393: $66
    ld   h, l                                     ; $6394: $65
    ld   h, h                                     ; $6395: $64
    ld   h, e                                     ; $6396: $63
    ld   h, d                                     ; $6397: $62
    ld   h, c                                     ; $6398: $61
    ld   h, b                                     ; $6399: $60
    ld   e, a                                     ; $639A: $5F
    ld   e, [hl]                                  ; $639B: $5E
    ld   e, l                                     ; $639C: $5D
    ld   e, h                                     ; $639D: $5C
    ld   e, e                                     ; $639E: $5B
    ld   e, d                                     ; $639F: $5A
    ld   e, c                                     ; $63A0: $59
    ld   e, b                                     ; $63A1: $58
    ld   d, a                                     ; $63A2: $57
    ld   d, [hl]                                  ; $63A3: $56
    ld   d, l                                     ; $63A4: $55
    ld   d, h                                     ; $63A5: $54
    ld   d, e                                     ; $63A6: $53
    ld   d, d                                     ; $63A7: $52
    ld   d, c                                     ; $63A8: $51
    ld   d, b                                     ; $63A9: $50

Data_01F_63AA:
    dec  b                                        ; $63AA: $05
    dec  b                                        ; $63AB: $05
    dec  b                                        ; $63AC: $05
    dec  b                                        ; $63AD: $05
    dec  b                                        ; $63AE: $05
    inc  b                                        ; $63AF: $04
    inc  b                                        ; $63B0: $04
    inc  b                                        ; $63B1: $04
    inc  b                                        ; $63B2: $04
    inc  bc                                       ; $63B3: $03
    inc  bc                                       ; $63B4: $03
    inc  bc                                       ; $63B5: $03
    ld   [bc], a                                  ; $63B6: $02
    ld   [bc], a                                  ; $63B7: $02
    ld   bc, $0001                                ; $63B8: $01 $01 $00
    nop                                           ; $63BB: $00
    nop                                           ; $63BC: $00
    nop                                           ; $63BD: $00
    rst  $38                                      ; $63BE: $FF
    rst  $38                                      ; $63BF: $FF
    cp   $FE                                      ; $63C0: $FE $FE
    DB   $FD                                      ; $63C2: $FD
    DB   $FD                                      ; $63C3: $FD
    DB   $FD                                      ; $63C4: $FD
    DB   $FC                                      ; $63C5: $FC
    DB   $FC                                      ; $63C6: $FC
    DB   $FC                                      ; $63C7: $FC
    DB   $FC                                      ; $63C8: $FC
    ei                                            ; $63C9: $FB
    ei                                            ; $63CA: $FB
    ei                                            ; $63CB: $FB
    ei                                            ; $63CC: $FB
    ei                                            ; $63CD: $FB
    ei                                            ; $63CE: $FB
    ei                                            ; $63CF: $FB
    ei                                            ; $63D0: $FB
    ei                                            ; $63D1: $FB
    ei                                            ; $63D2: $FB
    DB   $FC                                      ; $63D3: $FC
    DB   $FC                                      ; $63D4: $FC
    DB   $FC                                      ; $63D5: $FC
    DB   $FC                                      ; $63D6: $FC
    DB   $FD                                      ; $63D7: $FD
    DB   $FD                                      ; $63D8: $FD
    DB   $FD                                      ; $63D9: $FD
    cp   $FE                                      ; $63DA: $FE $FE
    rst  $38                                      ; $63DC: $FF
    rst  $38                                      ; $63DD: $FF
    nop                                           ; $63DE: $00
    nop                                           ; $63DF: $00
    nop                                           ; $63E0: $00
    nop                                           ; $63E1: $00
    ld   bc, $0201                                ; $63E2: $01 $01 $02
    ld   [bc], a                                  ; $63E5: $02
    inc  bc                                       ; $63E6: $03
    inc  bc                                       ; $63E7: $03
    inc  bc                                       ; $63E8: $03
    inc  b                                        ; $63E9: $04
    inc  b                                        ; $63EA: $04
    inc  b                                        ; $63EB: $04
    inc  b                                        ; $63EC: $04
    dec  b                                        ; $63ED: $05
    dec  b                                        ; $63EE: $05
    dec  b                                        ; $63EF: $05
    dec  b                                        ; $63F0: $05
    dec  b                                        ; $63F1: $05
    dec  b                                        ; $63F2: $05

Data_01F_63F3:
    DB   $20, $40, $40, $10, $20, $48, $42, $10, $20, $50, $44, $10, $20, $58, $46, $10
    DB   $30, $40, $48, $10, $30, $48, $4A, $10, $30, $50, $4C, $10, $30, $58, $4E, $10
    DB   $30, $60, $50, $10, $30, $68, $52, $10, $40, $40, $54, $10, $40, $48, $56, $10
    DB   $40, $50, $58, $10, $40, $58, $5A, $10, $40, $60, $5C, $10, $40, $68, $5E, $1F

Data_01F_6433:
    DB   $50, $E0, $60, $10, $50, $E8, $62, $10, $50, $F0, $64, $10, $50, $F8, $66, $10
    DB   $60, $E0, $68, $10, $60, $E8, $6A, $10, $60, $F0, $6C, $10, $60, $F8, $6E, $10
    DB   $60, $00, $70, $10, $60, $08, $72, $10, $70, $E0, $74, $10, $70, $E8, $76, $10
    DB   $70, $F0, $78, $10, $70, $F8, $7A, $10, $70, $00, $7C, $10, $70, $08, $7E, $1F

Data_01F_6473:
    DB   $20, $50, $10, $10, $20, $58, $12, $10, $30, $50, $26, $10, $30, $58, $28, $10
    DB   $30, $60, $2A, $1F

Data_01F_6487:
    DB   $20, $50, $00, $10, $20, $58, $02, $10, $30, $50, $04, $10
    DB   $30, $58, $06, $10, $30, $60, $08, $1F

Data_01F_649B:
    DB   $20, $50, $00, $10, $20, $58, $02, $10
    DB   $30, $50, $0A, $10, $30, $58, $0C, $10, $30, $60, $0E, $1F

Data_01F_64AF:
    DB   $20, $58, $14, $10
    DB   $20, $60, $16, $10, $30, $58, $18, $10, $30, $60, $20, $1F

Data_01F_64BF:
    DB   $20, $58, $14, $10
    DB   $20, $60, $16, $10, $30, $58, $22, $10, $30, $60, $24, $1F

Data_01F_64CF:
    DB   $20, $50, $30, $10
    DB   $20, $58, $32, $10, $30, $50, $34, $10, $30, $58, $36, $10, $30, $60, $2C, $1F

Data_01F_64E3:
    jr   nz, @+$5A                                ; $64E3: $20 $58

    ld   d, [hl]                                  ; $64E5: $56
    DB   $10                                      ; $64E6: $10
    jr   nz, @+$62                                ; $64E7: $20 $60

    ld   e, b                                     ; $64E9: $58
    DB   $10                                      ; $64EA: $10
    jr   nc, @+$5A                                ; $64EB: $30 $58

jr_01F_64ED:
    ld   e, d                                     ; $64ED: $5A
    DB   $10                                      ; $64EE: $10
    jr   nc, @+$62                                ; $64EF: $30 $60

jr_01F_64F1:
    ld   e, h                                     ; $64F1: $5C
    rra                                           ; $64F2: $1F

Data_01F_64F3:
    DB   $64, $F0, $1A, $00, $64, $F8, $1C, $00, $64, $00, $1E, $0F

    jr   @+$2A                                    ; $64FF: $18 $28

    jr   nc, jr_01F_6503                          ; $6501: $30 $00

jr_01F_6503:
    jr   @+$32                                    ; $6503: $18 $30

    ld   [hl-], a                                 ; $6505: $32
    rrca                                          ; $6506: $0F
    jr   @-$7E                                    ; $6507: $18 $80

    jr   nc, jr_01F_650B                          ; $6509: $30 $00

jr_01F_650B:
    jr   @-$76                                    ; $650B: $18 $88

    ld   [hl-], a                                 ; $650D: $32
    rrca                                          ; $650E: $0F

Data_01F_650F:
    DB   $2C, $60, $60, $00, $28, $68, $60, $00, $38, $68, $62, $00, $24, $70, $60, $00
    DB   $34, $70, $62, $00, $20, $78, $60, $00, $30, $78, $62, $00, $1C, $80, $60, $00
    DB   $2C, $80, $62, $00, $18, $88, $60, $00, $28, $88, $62, $00, $14, $90, $60, $00
    DB   $24, $90, $62, $00, $10, $98, $60, $00, $20, $98, $62, $00, $0C, $A0, $60, $00
    DB   $1C, $A0, $62, $0F

Data_01F_6553:
    DB   $2C, $60, $60, $0F

Data_01F_6557:
    inc  l                                        ; $6557: $2C
    ld   h, b                                     ; $6558: $60
    ld   h, b                                     ; $6559: $60
    nop                                           ; $655A: $00
    inc  a                                        ; $655B: $3C
    ld   h, b                                     ; $655C: $60
    ld   h, d                                     ; $655D: $62
    nop                                           ; $655E: $00
    jr   z, jr_01F_65C9                           ; $655F: $28 $68

    ld   h, b                                     ; $6561: $60
    nop                                           ; $6562: $00
    jr   jr_01F_64ED                              ; $6563: $18 $88

    ld   h, b                                     ; $6565: $60
    nop                                           ; $6566: $00
    jr   z, jr_01F_64F1                           ; $6567: $28 $88

    ld   h, d                                     ; $6569: $62
    nop                                           ; $656A: $00
    inc  d                                        ; $656B: $14
    sub  b                                        ; $656C: $90
    ld   h, b                                     ; $656D: $60
    nop                                           ; $656E: $00
    inc  h                                        ; $656F: $24
    sub  b                                        ; $6570: $90
    ld   h, d                                     ; $6571: $62
    nop                                           ; $6572: $00
    DB   $10                                      ; $6573: $10
    sbc  b                                        ; $6574: $98
    ld   h, b                                     ; $6575: $60
    nop                                           ; $6576: $00
    jr   nz, @-$66                                ; $6577: $20 $98

    ld   h, d                                     ; $6579: $62
    nop                                           ; $657A: $00
    inc  c                                        ; $657B: $0C
    and  b                                        ; $657C: $A0
    ld   h, b                                     ; $657D: $60
    nop                                           ; $657E: $00
    inc  e                                        ; $657F: $1C
    and  b                                        ; $6580: $A0
    ld   h, d                                     ; $6581: $62
    nop                                           ; $6582: $00
    ld   e, b                                     ; $6583: $58
    ld   [$0060], sp                              ; $6584: $08 $60 $00
    ld   d, h                                     ; $6587: $54
    DB   $10                                      ; $6588: $10
    ld   h, b                                     ; $6589: $60
    nop                                           ; $658A: $00
    ld   h, h                                     ; $658B: $64
    DB   $10                                      ; $658C: $10
    ld   h, d                                     ; $658D: $62
    nop                                           ; $658E: $00
    ld   d, b                                     ; $658F: $50
    jr   @+$62                                    ; $6590: $18 $60

    nop                                           ; $6592: $00
    ld   h, b                                     ; $6593: $60
    jr   @+$64                                    ; $6594: $18 $62

    nop                                           ; $6596: $00
    ld   c, h                                     ; $6597: $4C
    jr   nz, @+$62                                ; $6598: $20 $60

    nop                                           ; $659A: $00
    ld   e, h                                     ; $659B: $5C
    jr   nz, @+$64                                ; $659C: $20 $62

    nop                                           ; $659E: $00
    ld   c, b                                     ; $659F: $48
    jr   z, @+$62                                 ; $65A0: $28 $60

    nop                                           ; $65A2: $00
    ld   e, b                                     ; $65A3: $58
    jr   z, @+$64                                 ; $65A4: $28 $62

    nop                                           ; $65A6: $00
    ld   b, h                                     ; $65A7: $44
    jr   nc, @+$62                                ; $65A8: $30 $60

    nop                                           ; $65AA: $00
    ld   d, h                                     ; $65AB: $54
    jr   nc, @+$64                                ; $65AC: $30 $62

    nop                                           ; $65AE: $00
    ld   b, b                                     ; $65AF: $40
    jr   c, @+$62                                 ; $65B0: $38 $60

    nop                                           ; $65B2: $00
    ld   d, b                                     ; $65B3: $50
    jr   c, @+$64                                 ; $65B4: $38 $62

    nop                                           ; $65B6: $00
    inc  a                                        ; $65B7: $3C
    ld   b, b                                     ; $65B8: $40
    ld   h, b                                     ; $65B9: $60
    nop                                           ; $65BA: $00
    ld   c, h                                     ; $65BB: $4C
    ld   b, b                                     ; $65BC: $40
    ld   h, d                                     ; $65BD: $62
    nop                                           ; $65BE: $00
    jr   c, @+$4A                                 ; $65BF: $38 $48

    ld   h, b                                     ; $65C1: $60
    nop                                           ; $65C2: $00
    ld   c, b                                     ; $65C3: $48
    ld   c, b                                     ; $65C4: $48
    ld   h, d                                     ; $65C5: $62
    nop                                           ; $65C6: $00
    inc  [hl]                                     ; $65C7: $34
    ld   d, b                                     ; $65C8: $50

jr_01F_65C9:
    ld   h, b                                     ; $65C9: $60
    nop                                           ; $65CA: $00
    ld   b, h                                     ; $65CB: $44
    ld   d, b                                     ; $65CC: $50
    ld   h, d                                     ; $65CD: $62
    nop                                           ; $65CE: $00
    jr   c, @+$5A                                 ; $65CF: $38 $58

    ld   a, h                                     ; $65D1: $7C
    rrca                                          ; $65D2: $0F

Data_01F_65D3:
    DB   $28, $88, $64, $1F

Data_01F_65D7:
    DB   $28, $88, $66, $1F

Data_01F_65DB:
    DB   $28, $88, $68, $1F

Data_01F_65DF:
    DB   $28, $88, $6A, $1F

Data_01F_65E3:
    DB   $20, $40, $40, $10, $20, $48, $42, $10, $20, $50, $44, $10, $20, $58, $70, $10
    DB   $20, $60, $72, $10, $30, $40, $48, $10, $30, $48, $4A, $10, $30, $50, $4C, $10
    DB   $30, $58, $74, $10, $30, $60, $76, $10, $30, $68, $52, $10, $40, $40, $54, $10
    DB   $40, $48, $56, $10, $40, $50, $58, $10, $40, $58, $5A, $10, $40, $60, $5C, $10
    DB   $40, $68, $5E, $1F

Data_01F_6627:
    DB   $20, $40, $40, $10, $20, $48, $42, $10, $20, $50, $44, $10
    DB   $20, $58, $70, $10, $20, $60, $72, $10, $30, $40, $48, $10, $30, $48, $4A, $10
    DB   $30, $50, $4C, $10, $30, $58, $78, $10, $30, $60, $7A, $10, $30, $68, $52, $10
    DB   $40, $40, $54, $10, $40, $48, $56, $10, $40, $50, $58, $10, $40, $58, $5A, $10
    DB   $40, $60, $5C, $10, $40, $68, $5E, $1F

Data_01F_666B:
    DB   $10, $08, $38, $00, $10, $10, $3A, $0F

Data_01F_6673:
    DB   $54, $E4, $60, $10, $54, $EC, $62, $10, $54, $F4, $64, $10, $54, $FC, $66, $10
    DB   $64, $E4, $68, $10, $64, $EC, $6A, $10, $64, $F4, $6C, $10, $64, $FC, $6E, $10
    DB   $74, $E4, $70, $10, $74, $EC, $72, $10, $74, $F4, $74, $10, $74, $FC, $76, $1F

Data_01F_66A3:
    DB   $54, $E4, $60, $10, $54, $EC, $78, $10, $54, $F4, $7A, $10, $54, $FC, $7C, $10
    DB   $64, $E4, $68, $10, $64, $EC, $6A, $10, $64, $F4, $6C, $10, $64, $FC, $7E, $10
    DB   $74, $E4, $70, $10, $74, $EC, $72, $10, $74, $F4, $74, $10, $74, $FC, $76, $1F

Data_01F_66D3:
    DB   $54, $E4, $40, $10, $54, $EC, $42, $10, $54, $F4, $44, $10, $54, $FC, $46, $10
    DB   $64, $E4, $48, $10, $64, $EC, $4A, $10, $64, $F4, $4C, $10, $64, $FC, $4E, $10
    DB   $74, $E4, $50, $10, $74, $EC, $52, $10, $74, $F4, $54, $10, $74, $FC, $56, $1F

Data_01F_6703:
    DB   $54, $E4, $40, $10, $54, $EC, $58, $10, $54, $F4, $5A, $10, $54, $FC, $5C, $10
    DB   $64, $E4, $48, $10, $64, $EC, $4A, $10, $64, $F4, $4C, $10, $64, $FC, $5E, $10
    DB   $74, $E4, $50, $10, $74, $EC, $52, $10, $74, $F4, $54, $10, $74, $FC, $56, $1F

Data_01F_6733:
    ld   d, b                                     ; $6733: $50
    add  sp, $60                                  ; $6734: $E8 $60
    DB   $10                                      ; $6736: $10
    ld   d, b                                     ; $6737: $50
    ldh  a, [$FF62]                               ; $6738: $F0 $62
    DB   $10                                      ; $673A: $10
    ld   d, b                                     ; $673B: $50
    ld   hl, sp+$64                               ; $673C: $F8 $64
    DB   $10                                      ; $673E: $10
    ld   h, b                                     ; $673F: $60
    ldh  [$FF66], a                               ; $6740: $E0 $66
    DB   $10                                      ; $6742: $10
    ld   h, b                                     ; $6743: $60
    add  sp, $68                                  ; $6744: $E8 $68
    DB   $10                                      ; $6746: $10
    ld   h, b                                     ; $6747: $60
    ldh  a, [rOCPS]                               ; $6748: $F0 $6A
    DB   $10                                      ; $674A: $10
    ld   h, b                                     ; $674B: $60
    ld   hl, sp+$6C                               ; $674C: $F8 $6C
    DB   $10                                      ; $674E: $10
    ld   [hl], b                                  ; $674F: $70
    add  sp, $6E                                  ; $6750: $E8 $6E
    DB   $10                                      ; $6752: $10
    ld   [hl], b                                  ; $6753: $70
    ldh  a, [rSVBK]                               ; $6754: $F0 $70
    rra                                           ; $6756: $1F

Data_01F_6757:
    ld   c, a                                     ; $6757: $4F
    add  sp, $60                                  ; $6758: $E8 $60
    DB   $10                                      ; $675A: $10
    ld   c, a                                     ; $675B: $4F
    ldh  a, [$FF62]                               ; $675C: $F0 $62
    DB   $10                                      ; $675E: $10
    ld   c, a                                     ; $675F: $4F
    ld   hl, sp+$64                               ; $6760: $F8 $64
    DB   $10                                      ; $6762: $10
    ld   e, a                                     ; $6763: $5F
    ldh  [$FF66], a                               ; $6764: $E0 $66
    DB   $10                                      ; $6766: $10
    ld   e, a                                     ; $6767: $5F
    add  sp, $68                                  ; $6768: $E8 $68
    DB   $10                                      ; $676A: $10
    ld   e, a                                     ; $676B: $5F
    ldh  a, [rOCPS]                               ; $676C: $F0 $6A
    DB   $10                                      ; $676E: $10
    ld   e, a                                     ; $676F: $5F
    ld   hl, sp+$6C                               ; $6770: $F8 $6C
    DB   $10                                      ; $6772: $10
    ld   [hl], b                                  ; $6773: $70
    add  sp, $72                                  ; $6774: $E8 $72
    DB   $10                                      ; $6776: $10
    ld   [hl], b                                  ; $6777: $70
    ldh  a, [$FF74]                               ; $6778: $F0 $74
    rra                                           ; $677A: $1F

Data_01F_677B:
    ld   d, b                                     ; $677B: $50
    add  sp, $40                                  ; $677C: $E8 $40
    DB   $10                                      ; $677E: $10
    ld   d, b                                     ; $677F: $50
    ldh  a, [rSCY]                                ; $6780: $F0 $42
    DB   $10                                      ; $6782: $10
    ld   d, b                                     ; $6783: $50

jr_01F_6784:
    ld   hl, sp+$44                               ; $6784: $F8 $44
    DB   $10                                      ; $6786: $10
    ld   h, b                                     ; $6787: $60
    ldh  [rDMA], a                                ; $6788: $E0 $46
    DB   $10                                      ; $678A: $10
    ld   h, b                                     ; $678B: $60
    add  sp, $48                                  ; $678C: $E8 $48
    DB   $10                                      ; $678E: $10
    ld   h, b                                     ; $678F: $60
    ldh  a, [rWY]                                 ; $6790: $F0 $4A
    DB   $10                                      ; $6792: $10
    ld   h, b                                     ; $6793: $60
    ld   hl, sp+$4C                               ; $6794: $F8 $4C
    DB   $10                                      ; $6796: $10
    ld   [hl], b                                  ; $6797: $70
    add  sp, $4E                                  ; $6798: $E8 $4E
    DB   $10                                      ; $679A: $10
    ld   [hl], b                                  ; $679B: $70
    ldh  a, [$FF50]                               ; $679C: $F0 $50
    rra                                           ; $679E: $1F

Data_01F_679F:
    ld   c, a                                     ; $679F: $4F
    add  sp, $40                                  ; $67A0: $E8 $40
    DB   $10                                      ; $67A2: $10
    ld   c, a                                     ; $67A3: $4F
    ldh  a, [rSCY]                                ; $67A4: $F0 $42
    DB   $10                                      ; $67A6: $10
    ld   c, a                                     ; $67A7: $4F
    ld   hl, sp+$44                               ; $67A8: $F8 $44
    DB   $10                                      ; $67AA: $10
    ld   e, a                                     ; $67AB: $5F
    ldh  [rDMA], a                                ; $67AC: $E0 $46
    DB   $10                                      ; $67AE: $10
    ld   e, a                                     ; $67AF: $5F
    add  sp, $48                                  ; $67B0: $E8 $48
    DB   $10                                      ; $67B2: $10
    ld   e, a                                     ; $67B3: $5F
    ldh  a, [rWY]                                 ; $67B4: $F0 $4A
    DB   $10                                      ; $67B6: $10
    ld   e, a                                     ; $67B7: $5F
    ld   hl, sp+$4C                               ; $67B8: $F8 $4C
    DB   $10                                      ; $67BA: $10
    ld   [hl], b                                  ; $67BB: $70
    add  sp, $52                                  ; $67BC: $E8 $52
    DB   $10                                      ; $67BE: $10
    ld   [hl], b                                  ; $67BF: $70
    ldh  a, [rHDMA4]                              ; $67C0: $F0 $54
    rra                                           ; $67C2: $1F

Data_01F_67C3:
    DB   $20, $40, $3C, $10, $20, $48, $3E, $1F

Data_01F_67CB:
    ld   h, b                                     ; $67CB: $60
    DB   $28, $60                                 ; $67CC: data, not code

jr_01F_67CE:
    nop                                           ; $67CE: $00
    ld   h, b                                     ; $67CF: $60
    DB   $30, $62                                 ; $67D0: data, not code

    nop                                           ; $67D2: $00
    ld   h, b                                     ; $67D3: $60

jr_01F_67D4:
    jr   c, @+$66                                 ; $67D4: $38 $64

    nop                                           ; $67D6: $00
    ld   h, b                                     ; $67D7: $60
    ld   b, b                                     ; $67D8: $40
    ld   h, [hl]                                  ; $67D9: $66
    nop                                           ; $67DA: $00
    ld   h, b                                     ; $67DB: $60
    ld   c, b                                     ; $67DC: $48
    ld   l, b                                     ; $67DD: $68
    nop                                           ; $67DE: $00
    ld   h, b                                     ; $67DF: $60
    ld   d, b                                     ; $67E0: $50
    ld   l, d                                     ; $67E1: $6A
    nop                                           ; $67E2: $00
    ld   h, b                                     ; $67E3: $60
    ld   e, b                                     ; $67E4: $58
    ld   h, b                                     ; $67E5: $60

jr_01F_67E6:
    DB   $20, $70                                 ; $67E6: data, not code

    DB   $28, $6C                                 ; $67E8: data, not code

    nop                                           ; $67EA: $00
    ld   [hl], b                                  ; $67EB: $70
    DB   $30, $6E                                 ; $67EC: data, not code

    nop                                           ; $67EE: $00
    ld   [hl], b                                  ; $67EF: $70
    DB   $38, $70                                 ; $67F0: data, not code

    nop                                           ; $67F2: $00
    ld   [hl], b                                  ; $67F3: $70
    ld   b, b                                     ; $67F4: $40
    ld   [hl], d                                  ; $67F5: $72
    nop                                           ; $67F6: $00
    ld   [hl], b                                  ; $67F7: $70
    ld   c, b                                     ; $67F8: $48
    ld   [hl], h                                  ; $67F9: $74
    nop                                           ; $67FA: $00
    ld   [hl], b                                  ; $67FB: $70
    ld   d, b                                     ; $67FC: $50
    ld   l, [hl]                                  ; $67FD: $6E
    DB   $20, $70                                 ; $67FE: data, not code

    ld   e, b                                     ; $6800: $58
    ld   l, h                                     ; $6801: $6C
    DB   $20, $80                                 ; $6802: data, not code

    jr   z, @+$78                                 ; $6804: $28 $76

    nop                                           ; $6806: $00
    add  b                                        ; $6807: $80
    DB   $30, $78                                 ; $6808: data, not code

    nop                                           ; $680A: $00
    add  b                                        ; $680B: $80
    jr   c, @+$7C                                 ; $680C: $38 $7A

    nop                                           ; $680E: $00
    add  b                                        ; $680F: $80
    ld   b, b                                     ; $6810: $40
    ld   a, h                                     ; $6811: $7C
    nop                                           ; $6812: $00
    add  b                                        ; $6813: $80
    ld   c, b                                     ; $6814: $48
    ld   a, [hl]                                  ; $6815: $7E
    nop                                           ; $6816: $00
    add  b                                        ; $6817: $80
    ld   d, b                                     ; $6818: $50
    sbc  h                                        ; $6819: $9C
    nop                                           ; $681A: $00
    add  b                                        ; $681B: $80
    ld   e, b                                     ; $681C: $58
    sbc  [hl]                                     ; $681D: $9E
    nop                                           ; $681E: $00
    sub  b                                        ; $681F: $90
    DB   $28, $AC                                 ; $6820: data, not code

    nop                                           ; $6822: $00
    sub  b                                        ; $6823: $90
    DB   $30, $AE                                 ; $6824: data, not code

    nop                                           ; $6826: $00
    sub  b                                        ; $6827: $90
    DB   $38, $BC                                 ; $6828: data, not code

    nop                                           ; $682A: $00
    sub  b                                        ; $682B: $90
    ld   b, b                                     ; $682C: $40

jr_01F_682D:
    cp   [hl]                                     ; $682D: $BE

jr_01F_682E:
    nop                                           ; $682E: $00
    sub  b                                        ; $682F: $90
    ld   c, b                                     ; $6830: $48
    cp   h                                        ; $6831: $BC
    jr   nz, @-$6E                                ; $6832: $20 $90

jr_01F_6834:
    ld   d, b                                     ; $6834: $50
    call z, $9000                                 ; $6835: $CC $00 $90
    ld   e, b                                     ; $6838: $58

jr_01F_6839:
    adc  $0F                                      ; $6839: $CE $0F

Data_01F_683B:
    ld   e, b                                     ; $683B: $58
    ld   c, b                                     ; $683C: $48
    sbc  $00                                      ; $683D: $DE $00
    ld   e, b                                     ; $683F: $58
    ld   d, b                                     ; $6840: $50
    DB   $EC                                      ; $6841: $EC
    nop                                           ; $6842: $00
    ld   d, b                                     ; $6843: $50
    ld   e, b                                     ; $6844: $58

jr_01F_6845:
    xor  $0F                                      ; $6845: $EE $0F

Data_01F_6847:
    ld   d, b                                     ; $6847: $50
    ldh  [$FF30], a                               ; $6848: $E0 $30
    nop                                           ; $684A: $00
    ld   d, b                                     ; $684B: $50
    add  sp, $32                                  ; $684C: $E8 $32
    rrca                                          ; $684E: $0F

Data_01F_684F:
    ld   h, b                                     ; $684F: $60
    jr   nc, @+$36                                ; $6850: $30 $34

    nop                                           ; $6852: $00
    ld   h, b                                     ; $6853: $60
    jr   c, jr_01F_688C                           ; $6854: $38 $36

jr_01F_6856:
    rrca                                          ; $6856: $0F

Data_01F_6857:
    nop                                           ; $6857: $00

jr_01F_6858:
    xor  b                                        ; $6858: $A8
    nop                                           ; $6859: $00
    nop                                           ; $685A: $00
    nop                                           ; $685B: $00

jr_01F_685C:
    or   b                                        ; $685C: $B0
    ld   [bc], a                                  ; $685D: $02
    nop                                           ; $685E: $00
    nop                                           ; $685F: $00
    cp   b                                        ; $6860: $B8

jr_01F_6861:
    inc  b                                        ; $6861: $04

jr_01F_6862:
    nop                                           ; $6862: $00
    nop                                           ; $6863: $00
    ret  nz                                       ; $6864: $C0

    ld   b, $00                                   ; $6865: $06 $00
    DB   $10                                      ; $6867: $10
    xor  b                                        ; $6868: $A8
    ld   [$1000], sp                              ; $6869: $08 $00 $10
    or   b                                        ; $686C: $B0

jr_01F_686D:
    ld   a, [bc]                                  ; $686D: $0A
    nop                                           ; $686E: $00
    DB   $10                                      ; $686F: $10

jr_01F_6870:
    cp   b                                        ; $6870: $B8
    inc  c                                        ; $6871: $0C
    nop                                           ; $6872: $00
    DB   $10                                      ; $6873: $10
    ret  nz                                       ; $6874: $C0

    ld   c, $00                                   ; $6875: $0E $00
    jr   nz, @-$56                                ; $6877: $20 $A8

jr_01F_6879:
    stop                                          ; $6879: $10 $00
    DB   $20, $B0                                 ; $687B: data, not code

    ld   [de], a                                  ; $687D: $12
    nop                                           ; $687E: $00
    DB   $20, $B8                                 ; $687F: data, not code

    inc  d                                        ; $6881: $14

jr_01F_6882:
    nop                                           ; $6882: $00
    DB   $20, $C0                                 ; $6883: data, not code

jr_01F_6885:
    ld   d, $00                                   ; $6885: $16 $00
    jr   @-$36                                    ; $6887: $18 $C8

    jr   @+$11                                    ; $6889: $18 $0F

Data_01F_688B:
    nop                                           ; $688B: $00

jr_01F_688C:
    xor  b                                        ; $688C: $A8
    nop                                           ; $688D: $00
    nop                                           ; $688E: $00
    nop                                           ; $688F: $00
    or   b                                        ; $6890: $B0
    ld   [bc], a                                  ; $6891: $02
    nop                                           ; $6892: $00
    nop                                           ; $6893: $00
    cp   b                                        ; $6894: $B8

jr_01F_6895:
    inc  b                                        ; $6895: $04
    nop                                           ; $6896: $00
    nop                                           ; $6897: $00
    ret  nz                                       ; $6898: $C0

    ld   b, $00                                   ; $6899: $06 $00
    DB   $10                                      ; $689B: $10
    xor  b                                        ; $689C: $A8
    ld   a, [de]                                  ; $689D: $1A
    nop                                           ; $689E: $00
    DB   $10                                      ; $689F: $10
    or   b                                        ; $68A0: $B0
    inc  e                                        ; $68A1: $1C
    nop                                           ; $68A2: $00
    DB   $10                                      ; $68A3: $10
    cp   b                                        ; $68A4: $B8
    inc  c                                        ; $68A5: $0C
    nop                                           ; $68A6: $00
    DB   $10                                      ; $68A7: $10
    ret  nz                                       ; $68A8: $C0

    ld   e, $00                                   ; $68A9: $1E $00
    jr   nz, @-$56                                ; $68AB: $20 $A8

jr_01F_68AD:
    DB   $20, $00                                 ; $68AD: data, not code

jr_01F_68AF:
    DB   $20, $B0                                 ; $68AF: data, not code

    ld   [hl+], a                                 ; $68B1: $22
    nop                                           ; $68B2: $00
    DB   $20, $B8                                 ; $68B3: data, not code

    inc  h                                        ; $68B5: $24
    nop                                           ; $68B6: $00
    DB   $20, $C0                                 ; $68B7: data, not code

jr_01F_68B9:
    ld   h, $00                                   ; $68B9: $26 $00
    DB   $20, $C8                                 ; $68BB: data, not code

    DB   $28, $0F                                 ; $68BD: data, not code

Data_01F_68BF:
    nop                                           ; $68BF: $00
    xor  b                                        ; $68C0: $A8
    ld   b, $20                                   ; $68C1: $06 $20
    nop                                           ; $68C3: $00
    or   b                                        ; $68C4: $B0

jr_01F_68C5:
    inc  b                                        ; $68C5: $04
    jr   nz, jr_01F_68C8                          ; $68C6: $20 $00

jr_01F_68C8:
    cp   b                                        ; $68C8: $B8

jr_01F_68C9:
    ld   [bc], a                                  ; $68C9: $02
    jr   nz, jr_01F_68CC                          ; $68CA: $20 $00

jr_01F_68CC:
    ret  nz                                       ; $68CC: $C0

    nop                                           ; $68CD: $00

jr_01F_68CE:
    jr   nz, jr_01F_68E0                          ; $68CE: $20 $10

    xor  b                                        ; $68D0: $A8
    ld   c, $20                                   ; $68D1: $0E $20
    DB   $10                                      ; $68D3: $10
    or   b                                        ; $68D4: $B0
    inc  c                                        ; $68D5: $0C
    jr   nz, jr_01F_68E8                          ; $68D6: $20 $10

    cp   b                                        ; $68D8: $B8
    ld   a, [bc]                                  ; $68D9: $0A
    jr   nz, jr_01F_68EC                          ; $68DA: $20 $10

    ret  nz                                       ; $68DC: $C0

    ld   [$2020], sp                              ; $68DD: $08 $20 $20

jr_01F_68E0:
    xor  b                                        ; $68E0: $A8
    ld   d, $20                                   ; $68E1: $16 $20
    jr   nz, jr_01F_6895                          ; $68E3: $20 $B0

    inc  d                                        ; $68E5: $14
    jr   nz, jr_01F_6908                          ; $68E6: $20 $20

jr_01F_68E8:
    cp   b                                        ; $68E8: $B8
    ld   [de], a                                  ; $68E9: $12
    jr   nz, jr_01F_690C                          ; $68EA: $20 $20

jr_01F_68EC:
    ret  nz                                       ; $68EC: $C0

    DB   $10                                      ; $68ED: $10
    jr   nz, jr_01F_6908                          ; $68EE: $20 $18

    and  b                                        ; $68F0: $A0
    jr   @+$31                                    ; $68F1: $18 $2F

Data_01F_68F3:
    nop                                           ; $68F3: $00
    xor  b                                        ; $68F4: $A8
    ld   b, $20                                   ; $68F5: $06 $20
    nop                                           ; $68F7: $00
    or   b                                        ; $68F8: $B0
    inc  b                                        ; $68F9: $04
    jr   nz, jr_01F_68FC                          ; $68FA: $20 $00

jr_01F_68FC:
    cp   b                                        ; $68FC: $B8
    ld   [bc], a                                  ; $68FD: $02
    jr   nz, jr_01F_6900                          ; $68FE: $20 $00

jr_01F_6900:
    ret  nz                                       ; $6900: $C0

    nop                                           ; $6901: $00
    jr   nz, jr_01F_6914                          ; $6902: $20 $10

    xor  b                                        ; $6904: $A8
    ld   e, $20                                   ; $6905: $1E $20
    DB   $10                                      ; $6907: $10

jr_01F_6908:
    or   b                                        ; $6908: $B0
    inc  c                                        ; $6909: $0C
    jr   nz, jr_01F_691C                          ; $690A: $20 $10

jr_01F_690C:
    cp   b                                        ; $690C: $B8
    inc  e                                        ; $690D: $1C
    jr   nz, jr_01F_6920                          ; $690E: $20 $10

    ret  nz                                       ; $6910: $C0

    ld   a, [de]                                  ; $6911: $1A
    jr   nz, @+$22                                ; $6912: $20 $20

jr_01F_6914:
    xor  b                                        ; $6914: $A8
    ld   h, $20                                   ; $6915: $26 $20
    jr   nz, jr_01F_68C9                          ; $6917: $20 $B0

    inc  h                                        ; $6919: $24
    jr   nz, jr_01F_693C                          ; $691A: $20 $20

jr_01F_691C:
    cp   b                                        ; $691C: $B8
    ld   [hl+], a                                 ; $691D: $22
    jr   nz, jr_01F_6940                          ; $691E: $20 $20

jr_01F_6920:
    ret  nz                                       ; $6920: $C0

    jr   nz, jr_01F_6943                          ; $6921: $20 $20

    jr   nz, jr_01F_68C5                          ; $6923: $20 $A0

    jr   z, jr_01F_6956                           ; $6925: $28 $2F

Data_01F_6927:
    DB   $38, $78                                 ; $6927: data, not code

    ld   b, [hl]                                  ; $6929: $46
    nop                                           ; $692A: $00
    DB   $38, $80                                 ; $692B: data, not code

    ld   c, b                                     ; $692D: $48
    nop                                           ; $692E: $00
    DB   $38, $88                                 ; $692F: data, not code

    ld   c, d                                     ; $6931: $4A
    nop                                           ; $6932: $00
    DB   $38, $90                                 ; $6933: data, not code

    ld   c, h                                     ; $6935: $4C
    nop                                           ; $6936: $00
    ld   c, b                                     ; $6937: $48
    ld   a, b                                     ; $6938: $78
    ld   c, [hl]                                  ; $6939: $4E
    nop                                           ; $693A: $00
    ld   c, b                                     ; $693B: $48

jr_01F_693C:
    add  b                                        ; $693C: $80
    ld   d, b                                     ; $693D: $50
    nop                                           ; $693E: $00
    ld   c, b                                     ; $693F: $48

jr_01F_6940:
    adc  b                                        ; $6940: $88
    ld   d, d                                     ; $6941: $52
    nop                                           ; $6942: $00

jr_01F_6943:
    ld   c, b                                     ; $6943: $48
    sub  b                                        ; $6944: $90
    ld   d, h                                     ; $6945: $54
    rrca                                          ; $6946: $0F

Data_01F_6947:
    ld   b, b                                     ; $6947: $40
    DB   $38, $30                                 ; $6948: data, not code

    nop                                           ; $694A: $00
    ld   b, b                                     ; $694B: $40
    ld   b, b                                     ; $694C: $40
    ld   [hl-], a                                 ; $694D: $32
    nop                                           ; $694E: $00
    ld   b, b                                     ; $694F: $40
    ld   c, b                                     ; $6950: $48
    inc  [hl]                                     ; $6951: $34
    nop                                           ; $6952: $00
    ld   b, b                                     ; $6953: $40
    ld   d, b                                     ; $6954: $50
    ld   h, h                                     ; $6955: $64

jr_01F_6956:
    nop                                           ; $6956: $00
    ld   b, b                                     ; $6957: $40
    ld   e, b                                     ; $6958: $58
    ld   h, [hl]                                  ; $6959: $66
    nop                                           ; $695A: $00
    ld   b, b                                     ; $695B: $40
    ld   h, b                                     ; $695C: $60
    ld   l, b                                     ; $695D: $68
    nop                                           ; $695E: $00
    ld   d, b                                     ; $695F: $50
    jr   c, @+$6C                                 ; $6960: $38 $6A

    nop                                           ; $6962: $00
    ld   d, b                                     ; $6963: $50
    ld   b, b                                     ; $6964: $40
    ld   l, h                                     ; $6965: $6C
    nop                                           ; $6966: $00
    ld   d, b                                     ; $6967: $50
    ld   c, b                                     ; $6968: $48
    ld   l, [hl]                                  ; $6969: $6E
    nop                                           ; $696A: $00
    ld   d, b                                     ; $696B: $50
    ld   d, b                                     ; $696C: $50
    ld   [hl], b                                  ; $696D: $70
    nop                                           ; $696E: $00
    ld   d, b                                     ; $696F: $50
    ld   e, b                                     ; $6970: $58
    ld   [hl], d                                  ; $6971: $72
    nop                                           ; $6972: $00
    ld   d, b                                     ; $6973: $50
    ld   h, b                                     ; $6974: $60
    ld   [hl], h                                  ; $6975: $74
    nop                                           ; $6976: $00
    ld   c, b                                     ; $6977: $48
    ld   l, b                                     ; $6978: $68
    halt                                          ; $6979: $76

jr_01F_697A:
    rrca                                          ; $697A: $0F

Data_01F_697B:
    DB   $30, $48                                 ; $697B: data, not code

    DB   $30, $00                                 ; $697D: data, not code

jr_01F_697F:
    DB   $30, $50                                 ; $697F: data, not code

    ld   [hl-], a                                 ; $6981: $32
    nop                                           ; $6982: $00
    DB   $30, $58                                 ; $6983: data, not code

    inc  [hl]                                     ; $6985: $34
    nop                                           ; $6986: $00
    ld   b, b                                     ; $6987: $40
    ld   c, b                                     ; $6988: $48
    ld   [hl], $00                                ; $6989: $36 $00
    ld   b, b                                     ; $698B: $40
    ld   d, b                                     ; $698C: $50
    DB   $38, $00                                 ; $698D: data, not code

jr_01F_698F:
    ld   b, b                                     ; $698F: $40
    ld   e, b                                     ; $6990: $58
    ld   a, [hl-]                                 ; $6991: $3A
    nop                                           ; $6992: $00
    jr   c, @+$62                                 ; $6993: $38 $60

    ld   b, d                                     ; $6995: $42
    nop                                           ; $6996: $00
    ld   d, b                                     ; $6997: $50
    ld   c, b                                     ; $6998: $48
    ld   d, [hl]                                  ; $6999: $56
    nop                                           ; $699A: $00
    ld   d, b                                     ; $699B: $50
    ld   d, b                                     ; $699C: $50
    ld   e, b                                     ; $699D: $58
    nop                                           ; $699E: $00
    ld   d, b                                     ; $699F: $50
    ld   e, b                                     ; $69A0: $58

jr_01F_69A1:
    ld   e, d                                     ; $69A1: $5A
    nop                                           ; $69A2: $00
    ld   c, b                                     ; $69A3: $48
    ld   h, b                                     ; $69A4: $60
    ld   e, h                                     ; $69A5: $5C
    rrca                                          ; $69A6: $0F

Data_01F_69A7:
    jr   nc, @+$4A                                ; $69A7: $30 $48

    DB   $30, $00                                 ; $69A9: data, not code

jr_01F_69AB:
    ld   b, b                                     ; $69AB: $40
    ld   c, b                                     ; $69AC: $48
    ld   [hl], $00                                ; $69AD: $36 $00
    ld   b, b                                     ; $69AF: $40
    ld   d, b                                     ; $69B0: $50
    DB   $38, $00                                 ; $69B1: data, not code

jr_01F_69B3:
    ld   b, b                                     ; $69B3: $40
    ld   e, b                                     ; $69B4: $58
    ld   a, [hl-]                                 ; $69B5: $3A
    nop                                           ; $69B6: $00
    jr   c, @+$62                                 ; $69B7: $38 $60

    ld   b, d                                     ; $69B9: $42
    nop                                           ; $69BA: $00
    ld   d, b                                     ; $69BB: $50
    ld   c, b                                     ; $69BC: $48
    ld   d, [hl]                                  ; $69BD: $56
    nop                                           ; $69BE: $00
    ld   d, b                                     ; $69BF: $50
    ld   d, b                                     ; $69C0: $50
    ld   e, b                                     ; $69C1: $58
    nop                                           ; $69C2: $00
    ld   d, b                                     ; $69C3: $50
    ld   e, b                                     ; $69C4: $58

jr_01F_69C5:
    ld   e, d                                     ; $69C5: $5A
    nop                                           ; $69C6: $00
    ld   c, b                                     ; $69C7: $48
    ld   h, b                                     ; $69C8: $60
    ld   e, h                                     ; $69C9: $5C
    nop                                           ; $69CA: $00
    jr   nc, @+$52                                ; $69CB: $30 $50

    ld   a, b                                     ; $69CD: $78
    nop                                           ; $69CE: $00
    jr   nc, @+$5A                                ; $69CF: $30 $58

jr_01F_69D1:
    ld   a, d                                     ; $69D1: $7A
    rrca                                          ; $69D2: $0F

Data_01F_69D3:
    ld   d, b                                     ; $69D3: $50
    or   b                                        ; $69D4: $B0
    ld   e, [hl]                                  ; $69D5: $5E
    nop                                           ; $69D6: $00
    ld   d, b                                     ; $69D7: $50
    cp   b                                        ; $69D8: $B8
    ld   h, b                                     ; $69D9: $60
    nop                                           ; $69DA: $00
    ld   d, b                                     ; $69DB: $50
    ret  nz                                       ; $69DC: $C0

jr_01F_69DD:
    ld   h, d                                     ; $69DD: $62
    rrca                                          ; $69DE: $0F

Data_01F_69DF:
    DB   $38, $18, $02, $00, $38, $20, $03, $00, $38, $28, $04, $00, $40, $18, $12, $00
    DB   $40, $20, $13, $00, $40, $28, $14, $00, $48, $18, $22, $00, $48, $20, $23, $0F

Data_01F_69FF:
    DB   $38, $18, $05, $00, $38, $20, $06, $00, $38, $28, $07, $00, $40, $18, $15, $00
    DB   $40, $20, $16, $00, $40, $28, $17, $00, $48, $18, $25, $00, $48, $20, $26, $0F

Data_01F_6A1F:
    DB   $38, $18, $08, $00, $38, $20, $09, $00, $38, $28, $0A, $00, $40, $18, $18, $00
    DB   $40, $20, $19, $00, $40, $28, $1A, $00, $48, $18, $28, $00, $48, $20, $29, $0F

Data_01F_6A3F:
    DB   $78, $68, $0B, $10, $78, $70, $0C, $10, $80, $68, $1B, $10, $80, $70, $1C, $1F

Data_01F_6A4F:
    DB   $80, $78, $00, $10, $80, $80, $01, $10, $88, $78, $10, $10, $88, $80, $11, $1F

Data_01F_6A5F:
    DB   $80, $78, $91, $00, $80, $80, $92, $00, $88, $78, $A1, $00, $88, $80, $A2, $0F

Data_01F_6A6F:
    DB   $10                                      ; $6A6F: $10
    jr   z, jr_01F_6A8A                           ; $6A70: $28 $18

    nop                                           ; $6A72: $00
    DB   $10                                      ; $6A73: $10
    jr   nc, jr_01F_6A8F                          ; $6A74: $30 $19

    nop                                           ; $6A76: $00
    DB   $10                                      ; $6A77: $10
    jr   c, jr_01F_6A94                           ; $6A78: $38 $1A

    nop                                           ; $6A7A: $00
    ld   d, b                                     ; $6A7B: $50
    jr   c, jr_01F_6A94                           ; $6A7C: $38 $16

    nop                                           ; $6A7E: $00
    ld   d, b                                     ; $6A7F: $50
    ld   b, b                                     ; $6A80: $40

jr_01F_6A81:
    rla                                           ; $6A81: $17
    nop                                           ; $6A82: $00
    ld   d, b                                     ; $6A83: $50
    ld   d, b                                     ; $6A84: $50
    ld   de, $5000                                ; $6A85: $11 $00 $50
    add  b                                        ; $6A88: $80
    rra                                           ; $6A89: $1F

jr_01F_6A8A:
    nop                                           ; $6A8A: $00
    ld   e, b                                     ; $6A8B: $58
    jr   c, jr_01F_6A98                           ; $6A8C: $38 $0A

    nop                                           ; $6A8E: $00

jr_01F_6A8F:
    ld   e, b                                     ; $6A8F: $58
    ld   b, b                                     ; $6A90: $40
    dec  bc                                       ; $6A91: $0B
    nop                                           ; $6A92: $00
    ld   e, b                                     ; $6A93: $58

jr_01F_6A94:
    ld   c, b                                     ; $6A94: $48
    inc  c                                        ; $6A95: $0C
    nop                                           ; $6A96: $00
    ld   e, b                                     ; $6A97: $58

jr_01F_6A98:
    ld   d, b                                     ; $6A98: $50
    inc  bc                                       ; $6A99: $03
    nop                                           ; $6A9A: $00
    ld   e, b                                     ; $6A9B: $58
    ld   a, b                                     ; $6A9C: $78
    ld   c, $0F                                   ; $6A9D: $0E $0F

Data_01F_6A9F:
    DB   $38, $20                                 ; $6A9F: data, not code

    inc  e                                        ; $6AA1: $1C
    nop                                           ; $6AA2: $00
    DB   $38, $28                                 ; $6AA3: data, not code

    dec  e                                        ; $6AA5: $1D
    nop                                           ; $6AA6: $00
    DB   $38, $30                                 ; $6AA7: data, not code

    ld   e, $00                                   ; $6AA9: $1E $00
    DB   $38, $38                                 ; $6AAB: data, not code

    rra                                           ; $6AAD: $1F
    nop                                           ; $6AAE: $00
    jr   nz, @-$66                                ; $6AAF: $20 $98

    ld   [bc], a                                  ; $6AB1: $02
    nop                                           ; $6AB2: $00
    jr   nz, @-$5E                                ; $6AB3: $20 $A0

    inc  bc                                       ; $6AB5: $03
    nop                                           ; $6AB6: $00
    jr   z, @-$6E                                 ; $6AB7: $28 $90

    ld   de, $2800                                ; $6AB9: $11 $00 $28
    sbc  b                                        ; $6ABC: $98
    ld   [de], a                                  ; $6ABD: $12
    nop                                           ; $6ABE: $00
    jr   z, @-$5E                                 ; $6ABF: $28 $A0

jr_01F_6AC1:
    inc  de                                       ; $6AC1: $13
    nop                                           ; $6AC2: $00
    jr   nc, @-$76                                ; $6AC3: $30 $88

jr_01F_6AC5:
    inc  c                                        ; $6AC5: $0C
    nop                                           ; $6AC6: $00
    jr   nc, @-$6E                                ; $6AC7: $30 $90

    dec  c                                        ; $6AC9: $0D
    nop                                           ; $6ACA: $00
    jr   nc, @-$66                                ; $6ACB: $30 $98

jr_01F_6ACD:
    ld   c, $00                                   ; $6ACD: $0E $00
    jr   nc, @-$5E                                ; $6ACF: $30 $A0

    rrca                                          ; $6AD1: $0F
    nop                                           ; $6AD2: $00
    jr   c, @-$76                                 ; $6AD3: $38 $88

    inc  b                                        ; $6AD5: $04
    nop                                           ; $6AD6: $00
    jr   c, @-$6E                                 ; $6AD7: $38 $90

jr_01F_6AD9:
    dec  b                                        ; $6AD9: $05
    nop                                           ; $6ADA: $00
    jr   c, @-$66                                 ; $6ADB: $38 $98

    ld   b, $00                                   ; $6ADD: $06 $00
    DB   $38, $A0                                 ; $6ADF: data, not code

    rlca                                          ; $6AE1: $07
    nop                                           ; $6AE2: $00
    ld   b, b                                     ; $6AE3: $40
    adc  b                                        ; $6AE4: $88

jr_01F_6AE5:
    inc  d                                        ; $6AE5: $14
    nop                                           ; $6AE6: $00
    ld   b, b                                     ; $6AE7: $40
    sub  b                                        ; $6AE8: $90
    dec  d                                        ; $6AE9: $15
    nop                                           ; $6AEA: $00
    ld   b, b                                     ; $6AEB: $40
    sbc  b                                        ; $6AEC: $98
    ld   d, $00                                   ; $6AED: $16 $00
    ld   b, b                                     ; $6AEF: $40
    and  b                                        ; $6AF0: $A0
    rla                                           ; $6AF1: $17
    nop                                           ; $6AF2: $00
    ld   c, b                                     ; $6AF3: $48
    adc  b                                        ; $6AF4: $88
    nop                                           ; $6AF5: $00
    nop                                           ; $6AF6: $00
    ld   c, b                                     ; $6AF7: $48
    sub  b                                        ; $6AF8: $90
    ld   bc, $5000                                ; $6AF9: $01 $00 $50
    adc  b                                        ; $6AFC: $88
    ld   [$5000], sp                              ; $6AFD: $08 $00 $50
    sub  b                                        ; $6B00: $90
    add  hl, bc                                   ; $6B01: $09
    nop                                           ; $6B02: $00
    ld   d, b                                     ; $6B03: $50
    sbc  b                                        ; $6B04: $98
    ld   a, [bc]                                  ; $6B05: $0A
    nop                                           ; $6B06: $00
    ld   d, b                                     ; $6B07: $50
    and  b                                        ; $6B08: $A0

jr_01F_6B09:
    dec  bc                                       ; $6B09: $0B
    nop                                           ; $6B0A: $00
    ld   e, b                                     ; $6B0B: $58
    DB   $28, $10                                 ; $6B0C: data, not code

    nop                                           ; $6B0E: $00
    ld   e, b                                     ; $6B0F: $58
    adc  b                                        ; $6B10: $88
    DB   $18, $00                                 ; $6B11: data, not code

jr_01F_6B13:
    ld   e, b                                     ; $6B13: $58
    sub  b                                        ; $6B14: $90
    add  hl, de                                   ; $6B15: $19
    nop                                           ; $6B16: $00
    ld   e, b                                     ; $6B17: $58
    sbc  b                                        ; $6B18: $98
    ld   a, [de]                                  ; $6B19: $1A
    nop                                           ; $6B1A: $00
    ld   e, b                                     ; $6B1B: $58
    and  b                                        ; $6B1C: $A0
    dec  de                                       ; $6B1D: $1B

jr_01F_6B1E:
    rrca                                          ; $6B1E: $0F

Data_01F_6B1F:
    DB   $10                                      ; $6B1F: $10
    DB   $10                                      ; $6B20: $10
    rlca                                          ; $6B21: $07
    nop                                           ; $6B22: $00
    DB   $10                                      ; $6B23: $10
    jr   jr_01F_6B2E                              ; $6B24: $18 $08

    nop                                           ; $6B26: $00
    jr   jr_01F_6B39                              ; $6B27: $18 $10

    ld   bc, $1800                                ; $6B29: $01 $00 $18
    jr   @+$04                                    ; $6B2C: $18 $02

jr_01F_6B2E:
    nop                                           ; $6B2E: $00
    jr   @+$22                                    ; $6B2F: $18 $20

    inc  bc                                       ; $6B31: $03
    nop                                           ; $6B32: $00
    jr   jr_01F_6B5D                              ; $6B33: $18 $28

    inc  b                                        ; $6B35: $04
    nop                                           ; $6B36: $00
    jr   jr_01F_6B69                              ; $6B37: $18 $30

jr_01F_6B39:
    dec  b                                        ; $6B39: $05
    nop                                           ; $6B3A: $00
    jr   jr_01F_6B75                              ; $6B3B: $18 $38

    ld   b, $00                                   ; $6B3D: $06 $00
    jr   jr_01F_6BB9                              ; $6B3F: $18 $78

    ld   c, $00                                   ; $6B41: $0E $00
    jr   jr_01F_6AC5                              ; $6B43: $18 $80

    rrca                                          ; $6B45: $0F
    nop                                           ; $6B46: $00
    jr   nz, @+$0A                                ; $6B47: $20 $08

    stop                                          ; $6B49: $10 $00
    jr   nz, jr_01F_6B5D                          ; $6B4B: $20 $10

    ld   de, $2000                                ; $6B4D: $11 $00 $20
    jr   @+$14                                    ; $6B50: $18 $12

    nop                                           ; $6B52: $00
    jr   nz, jr_01F_6B75                          ; $6B53: $20 $20

    inc  de                                       ; $6B55: $13
    nop                                           ; $6B56: $00
    jr   nz, @+$2A                                ; $6B57: $20 $28

    inc  d                                        ; $6B59: $14
    nop                                           ; $6B5A: $00
    jr   nz, jr_01F_6B8D                          ; $6B5B: $20 $30

jr_01F_6B5D:
    dec  d                                        ; $6B5D: $15
    nop                                           ; $6B5E: $00
    jr   nz, @+$3A                                ; $6B5F: $20 $38

    ld   d, $00                                   ; $6B61: $16 $00
    jr   nz, @+$42                                ; $6B63: $20 $40

    rla                                           ; $6B65: $17
    nop                                           ; $6B66: $00
    jr   nc, jr_01F_6B09                          ; $6B67: $30 $A0

jr_01F_6B69:
    dec  c                                        ; $6B69: $0D
    nop                                           ; $6B6A: $00
    jr   c, jr_01F_6BB5                           ; $6B6B: $38 $48

    dec  e                                        ; $6B6D: $1D
    nop                                           ; $6B6E: $00
    jr   c, jr_01F_6BC1                           ; $6B6F: $38 $50

    ld   e, $00                                   ; $6B71: $1E $00
    jr   c, jr_01F_6BCD                           ; $6B73: $38 $58

jr_01F_6B75:
    rra                                           ; $6B75: $1F
    nop                                           ; $6B76: $00
    ld   e, b                                     ; $6B77: $58
    jr   nz, jr_01F_6B92                          ; $6B78: $20 $18

    nop                                           ; $6B7A: $00
    ld   e, b                                     ; $6B7B: $58
    jr   z, jr_01F_6B97                           ; $6B7C: $28 $19

    nop                                           ; $6B7E: $00
    ld   e, b                                     ; $6B7F: $58
    jr   nc, jr_01F_6B9C                          ; $6B80: $30 $1A

    nop                                           ; $6B82: $00
    ld   e, b                                     ; $6B83: $58
    jr   c, @+$1D                                 ; $6B84: $38 $1B

    nop                                           ; $6B86: $00
    ld   e, b                                     ; $6B87: $58
    ld   a, b                                     ; $6B88: $78

jr_01F_6B89:
    add  hl, bc                                   ; $6B89: $09
    nop                                           ; $6B8A: $00
    ld   e, b                                     ; $6B8B: $58
    add  b                                        ; $6B8C: $80

jr_01F_6B8D:
    ld   a, [bc]                                  ; $6B8D: $0A
    nop                                           ; $6B8E: $00
    ld   e, b                                     ; $6B8F: $58
    adc  b                                        ; $6B90: $88
    dec  bc                                       ; $6B91: $0B

jr_01F_6B92:
    nop                                           ; $6B92: $00
    ld   e, b                                     ; $6B93: $58
    sub  b                                        ; $6B94: $90

jr_01F_6B95:
    inc  c                                        ; $6B95: $0C
    rrca                                          ; $6B96: $0F

jr_01F_6B97:
    DB   $10                                      ; $6B97: $10
    ld   [$0010], sp                              ; $6B98: $08 $10 $00
    DB   $10                                      ; $6B9B: $10

jr_01F_6B9C:
    DB   $10                                      ; $6B9C: $10
    ld   de, $1000                                ; $6B9D: $11 $00 $10
    jr   jr_01F_6BB4                              ; $6BA0: $18 $12

    nop                                           ; $6BA2: $00
    DB   $10                                      ; $6BA3: $10
    jr   nz, jr_01F_6BB9                          ; $6BA4: $20 $13

    nop                                           ; $6BA6: $00
    DB   $10                                      ; $6BA7: $10
    jr   z, @+$16                                 ; $6BA8: $28 $14

    nop                                           ; $6BAA: $00
    DB   $10                                      ; $6BAB: $10
    jr   nc, jr_01F_6BC3                          ; $6BAC: $30 $15

    nop                                           ; $6BAE: $00
    DB   $10                                      ; $6BAF: $10
    jr   c, @+$18                                 ; $6BB0: $38 $16

    nop                                           ; $6BB2: $00
    DB   $10                                      ; $6BB3: $10

jr_01F_6BB4:
    ld   b, b                                     ; $6BB4: $40

jr_01F_6BB5:
    rla                                           ; $6BB5: $17
    nop                                           ; $6BB6: $00
    jr   jr_01F_6C19                              ; $6BB7: $18 $60

jr_01F_6BB9:
    dec  c                                        ; $6BB9: $0D
    nop                                           ; $6BBA: $00
    jr   jr_01F_6C1D                              ; $6BBB: $18 $60

jr_01F_6BBD:
    ld   c, $00                                   ; $6BBD: $0E $00
    jr   jr_01F_6C21                              ; $6BBF: $18 $60

jr_01F_6BC1:
    rrca                                          ; $6BC1: $0F
    nop                                           ; $6BC2: $00

jr_01F_6BC3:
    jr   z, @+$2A                                 ; $6BC3: $28 $28

    add  hl, de                                   ; $6BC5: $19
    nop                                           ; $6BC6: $00
    jr   z, @+$32                                 ; $6BC7: $28 $30

    ld   a, [de]                                  ; $6BC9: $1A
    nop                                           ; $6BCA: $00
    jr   z, jr_01F_6C05                           ; $6BCB: $28 $38

jr_01F_6BCD:
    dec  de                                       ; $6BCD: $1B
    nop                                           ; $6BCE: $00
    jr   z, jr_01F_6C11                           ; $6BCF: $28 $40

    inc  e                                        ; $6BD1: $1C
    nop                                           ; $6BD2: $00
    jr   z, jr_01F_6C25                           ; $6BD3: $28 $50

    jr   jr_01F_6BD7                              ; $6BD5: $18 $00

jr_01F_6BD7:
    ld   d, b                                     ; $6BD7: $50
    ld   d, b                                     ; $6BD8: $50

jr_01F_6BD9:
    dec  e                                        ; $6BD9: $1D
    nop                                           ; $6BDA: $00
    ld   d, b                                     ; $6BDB: $50
    ld   e, b                                     ; $6BDC: $58
    ld   e, $00                                   ; $6BDD: $1E $00
    ld   d, b                                     ; $6BDF: $50
    ld   h, b                                     ; $6BE0: $60
    rra                                           ; $6BE1: $1F
    nop                                           ; $6BE2: $00
    ld   d, b                                     ; $6BE3: $50
    ld   l, b                                     ; $6BE4: $68
    ld   a, [bc]                                  ; $6BE5: $0A
    rrca                                          ; $6BE6: $0F

Data_01F_6BE7:
    DB   $10                                      ; $6BE7: $10
    DB   $10                                      ; $6BE8: $10
    ld   de, $1000                                ; $6BE9: $11 $00 $10
    jr   @+$14                                    ; $6BEC: $18 $12

    nop                                           ; $6BEE: $00
    DB   $10                                      ; $6BEF: $10
    jr   nz, jr_01F_6C05                          ; $6BF0: $20 $13

    nop                                           ; $6BF2: $00
    DB   $10                                      ; $6BF3: $10
    jr   z, jr_01F_6C0A                           ; $6BF4: $28 $14

    nop                                           ; $6BF6: $00
    DB   $10                                      ; $6BF7: $10
    jr   nc, jr_01F_6C0F                          ; $6BF8: $30 $15

    nop                                           ; $6BFA: $00
    DB   $10                                      ; $6BFB: $10
    ld   h, b                                     ; $6BFC: $60
    dec  de                                       ; $6BFD: $1B
    nop                                           ; $6BFE: $00
    jr   jr_01F_6B89                              ; $6BFF: $18 $88

    add  hl, bc                                   ; $6C01: $09
    nop                                           ; $6C02: $00
    jr   jr_01F_6B95                              ; $6C03: $18 $90

jr_01F_6C05:
    ld   a, [bc]                                  ; $6C05: $0A
    nop                                           ; $6C06: $00
    jr   @-$66                                    ; $6C07: $18 $98

    dec  bc                                       ; $6C09: $0B

jr_01F_6C0A:
    nop                                           ; $6C0A: $00
    jr   nz, jr_01F_6C4D                          ; $6C0B: $20 $40

    inc  b                                        ; $6C0D: $04
    nop                                           ; $6C0E: $00

jr_01F_6C0F:
    jr   nz, @-$76                                ; $6C0F: $20 $88

jr_01F_6C11:
    dec  e                                        ; $6C11: $1D
    nop                                           ; $6C12: $00
    jr   nz, @-$6E                                ; $6C13: $20 $90

    ld   e, $00                                   ; $6C15: $1E $00
    jr   z, @-$66                                 ; $6C17: $28 $98

jr_01F_6C19:
    ld   b, $00                                   ; $6C19: $06 $00
    jr   z, jr_01F_6BBD                           ; $6C1B: $28 $A0

jr_01F_6C1D:
    rlca                                          ; $6C1D: $07
    nop                                           ; $6C1E: $00
    jr   nc, jr_01F_6C49                          ; $6C1F: $30 $28

jr_01F_6C21:
    dec  b                                        ; $6C21: $05
    nop                                           ; $6C22: $00
    jr   nc, jr_01F_6BBD                          ; $6C23: $30 $98

jr_01F_6C25:
    ld   [$3000], sp                              ; $6C25: $08 $00 $30
    and  b                                        ; $6C28: $A0
    rra                                           ; $6C29: $1F
    nop                                           ; $6C2A: $00
    jr   c, jr_01F_6BB5                           ; $6C2B: $38 $88

    ld   bc, $3800                                ; $6C2D: $01 $00 $38
    sub  b                                        ; $6C30: $90
    ld   [bc], a                                  ; $6C31: $02
    nop                                           ; $6C32: $00
    jr   c, jr_01F_6BCD                           ; $6C33: $38 $98

    inc  c                                        ; $6C35: $0C
    nop                                           ; $6C36: $00
    jr   c, jr_01F_6BD9                           ; $6C37: $38 $A0

    dec  c                                        ; $6C39: $0D
    nop                                           ; $6C3A: $00
    ld   b, b                                     ; $6C3B: $40
    adc  b                                        ; $6C3C: $88
    nop                                           ; $6C3D: $00
    nop                                           ; $6C3E: $00
    ld   b, b                                     ; $6C3F: $40
    sub  b                                        ; $6C40: $90
    stop                                          ; $6C41: $10 $00
    ld   b, b                                     ; $6C43: $40
    sbc  b                                        ; $6C44: $98
    ld   c, $00                                   ; $6C45: $0E $00
    ld   b, b                                     ; $6C47: $40
    and  b                                        ; $6C48: $A0

jr_01F_6C49:
    rrca                                          ; $6C49: $0F
    nop                                           ; $6C4A: $00
    ld   c, b                                     ; $6C4B: $48
    adc  b                                        ; $6C4C: $88

jr_01F_6C4D:
    inc  bc                                       ; $6C4D: $03
    nop                                           ; $6C4E: $00
    ld   e, b                                     ; $6C4F: $58
    DB   $10                                      ; $6C50: $10
    ld   d, $00                                   ; $6C51: $16 $00
    ld   e, b                                     ; $6C53: $58
    jr   @+$19                                    ; $6C54: $18 $17

    nop                                           ; $6C56: $00
    ld   e, b                                     ; $6C57: $58
    jr   nz, @+$1A                                ; $6C58: $20 $18

    nop                                           ; $6C5A: $00
    ld   e, b                                     ; $6C5B: $58
    jr   z, @+$1B                                 ; $6C5C: $28 $19

    rrca                                          ; $6C5E: $0F

; RLE, unpacks to $0140 bytes -> $9800, $9C00
    asset Tilemap_1F_6C5F, "gfx/rle/tilemap_1F_6C5F.rle", $00D6, $1F, $19


; RLE, unpacks to $03FA bytes -> $9800
    asset Tilemap_1F_6D35, "gfx/rle/tilemap_1F_6D35.rle", $0293, $1F, $19


; RLE, unpacks to $0240 bytes -> $9800
    asset Tilemap_1F_6FC8, "gfx/rle/tilemap_1F_6FC8.rle", $0119, $1F, $19


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
    asset Gfx_1F_70E1, "gfx/rle/gfx_1F_70E1.rle", $0C49, $1F, $19


; RLE, bitplanes separated, unpacks to $0250 bytes -> $9500-9750
    asset Gfx_1F_7D2A, "gfx/rle/gfx_1F_7D2A.rle", $01E1, $1F, $19

; $F5 bytes of free space start at $7F0B.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

