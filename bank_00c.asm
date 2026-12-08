; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00c", ROMX[$4000], BANK[$c]

Call_00C_4000:
    ld   a, [$D70A]                               ; $4000: $FA $0A $D7
    inc  a                                        ; $4003: $3C
    ld   [$D70A], a                               ; $4004: $EA $0A $D7
    ld   a, [$D70B]                               ; $4007: $FA $0B $D7
    rst  $28                                      ; $400A: $EF

    dw   Jump_00C_407B                            ; $400B
    dw   Jump_00C_40C1                            ; $400D
    dw   Jump_00C_4113                            ; $400F
    dw   Jump_00C_4120                            ; $4011

    dw   Jump_00C_4141                            ; $4013
    dw   Jump_00C_4142                            ; $4015
    dw   Jump_00C_4142                            ; $4017
    dw   Jump_00C_4142                            ; $4019

    dw   Jump_00C_4143                            ; $401B
    dw   Jump_00C_418C                            ; $401D
    dw   Jump_00C_41DE                            ; $401F
    dw   Jump_00C_41EB                            ; $4021

    dw   Jump_00C_420C                            ; $4023
    dw   Jump_00C_420C                            ; $4025
    dw   Jump_00C_420C                            ; $4027
    dw   Jump_00C_420C                            ; $4029

    dw   Jump_00C_420D                            ; $402B
    dw   Jump_00C_4256                            ; $402D
    dw   Jump_00C_42A8                            ; $402F
    dw   Jump_00C_42B5                            ; $4031

    dw   Jump_00C_42D6                            ; $4033
    dw   Jump_00C_42D6                            ; $4035
    dw   Jump_00C_42D6                            ; $4037
    dw   Jump_00C_42D6                            ; $4039

    dw   Jump_00C_42D7                            ; $403B
    dw   Jump_00C_432C                            ; $403D
    dw   Jump_00C_437E                            ; $403F
    dw   Jump_00C_438B                            ; $4041

    dw   Jump_00C_43AC                            ; $4043
    dw   Jump_00C_43AC                            ; $4045
    dw   Jump_00C_43AC                            ; $4047
    dw   Jump_00C_43AC                            ; $4049

    dw   Jump_00C_43AC                            ; $404B
    dw   Jump_00C_43F5                            ; $404D
    dw   Jump_00C_4447                            ; $404F
    dw   Jump_00C_4454                            ; $4051

    dw   Jump_00C_4475                            ; $4053
    dw   Jump_00C_4475                            ; $4055
    dw   Jump_00C_4475                            ; $4057
    dw   Jump_00C_4475                            ; $4059

    dw   Jump_00C_4476                            ; $405B
    dw   Jump_00C_44C5                            ; $405D
    dw   Jump_00C_4517                            ; $405F
    dw   Jump_00C_4524                            ; $4061

    dw   Jump_00C_4545                            ; $4063
    dw   Jump_00C_4545                            ; $4065
    dw   Jump_00C_4545                            ; $4067
    dw   Jump_00C_4545                            ; $4069

    dw   Jump_00C_4546                            ; $406B
    dw   jr_00C_45A4                              ; $406D
    dw   jr_00C_4614                              ; $406F
    dw   jr_00C_463E                              ; $4071
    dw   Jump_00C_4674                            ; $4073

    dw   Jump_00C_467F                            ; $4075
    dw   Jump_00C_467F                            ; $4077
    dw   Jump_00C_467F                            ; $4079

Jump_00C_407B:
    ld   a, $1D                                   ; $407B: $3E $1D
    ld   [$D368], a                               ; $407D: $EA $68 $D3
    call Call_000_03E7                            ; $4080: $CD $E7 $03
    call Call_000_04EA                            ; $4083: $CD $EA $04
    call Call_000_03DC                            ; $4086: $CD $DC $03
    call Call_00C_4819                            ; $4089: $CD $19 $48
    ld   a, BANK(Gfx_06_4DBD)                     ; $408C: $3E $06
    assert_far_rle_bank Gfx_06_4DBD
    ld   [$D532], a                               ; $408E: $EA $32 $D5
    ld   hl, Gfx_06_4DBD                          ; $4091: $21 $BD $4D
    ld   bc, $8000                                ; $4094: $01 $00 $80
    ld   de, $9800                                ; $4097: $11 $00 $98
    call Call_00C_46CC                            ; $409A: $CD $CC $46
    ld   a, BANK(Tilemap_06_40B4)                 ; $409D: $3E $06
    assert_far_rle_bank Tilemap_06_40B4
    ld   [$D532], a                               ; $409F: $EA $32 $D5
    ld   hl, Tilemap_06_40B4                      ; $40A2: $21 $B4 $40
    ld   bc, $9800                                ; $40A5: $01 $00 $98
    call Call_00C_46B8                            ; $40A8: $CD $B8 $46
    ld   a, $01                                   ; $40AB: $3E $01
    ld   [$D70B], a                               ; $40AD: $EA $0B $D7
    ld   de, Data_003_7505                        ; $40B0: $11 $05 $75
    call Call_000_23E6                            ; $40B3: $CD $E6 $23
    ld   de, Data_003_7515                        ; $40B6: $11 $15 $75
    call Call_000_23E6                            ; $40B9: $CD $E6 $23
    ld   a, $83                                   ; $40BC: $3E $83
    ldh  [rLCDC], a                               ; $40BE: $E0 $40
    ret                                           ; $40C0: $C9


Jump_00C_40C1:
    ldh  a, [$FF81]                               ; $40C1: $F0 $81
    bit  0, a                                     ; $40C3: $CB $47
    jr   nz, jr_00C_40E6                          ; $40C5: $20 $1F

    bit  3, a                                     ; $40C7: $CB $5F
    jr   z, jr_00C_40D9                           ; $40C9: $28 $0E

    call Call_00C_46AA                            ; $40CB: $CD $AA $46
    ld   a, $04                                   ; $40CE: $3E $04
    ld   [$CFD1], a                               ; $40D0: $EA $D1 $CF
    ld   a, $09                                   ; $40D3: $3E $09
    ld   [$C0A0], a                               ; $40D5: $EA $A0 $C0
    ret                                           ; $40D8: $C9


jr_00C_40D9:
    call Call_00C_4743                            ; $40D9: $CD $43 $47
    call Call_000_23FA                            ; $40DC: $CD $FA $23
    call Call_000_240E                            ; $40DF: $CD $0E $24
    call Call_000_04D0                            ; $40E2: $CD $D0 $04
    ret                                           ; $40E5: $C9


jr_00C_40E6:
    ld   a, $3D                                   ; $40E6: $3E $3D
    ld   [$D360], a                               ; $40E8: $EA $60 $D3
    ld   de, $98B1                                ; $40EB: $11 $B1 $98
    ld   a, $A0                                   ; $40EE: $3E $A0
    call Call_00C_47DA                            ; $40F0: $CD $DA $47
    ld   de, Data_00A_5605                        ; $40F3: $11 $05 $56
    call Call_00C_4809                            ; $40F6: $CD $09 $48
    ld   hl, Text_0D_41A3                         ; $40F9: $21 $A3 $41
    ld   de, $8800                                ; $40FC: $11 $00 $88
    ld   b, BANK(Text_0D_41A3)                    ; $40FF: $06 $0D
    assert_text_bank Text_0D_41A3
    call Call_00C_46E0                            ; $4101: $CD $E0 $46
    ld   a, $02                                   ; $4104: $3E $02
    ld   [$D70B], a                               ; $4106: $EA $0B $D7
    call Call_000_23FA                            ; $4109: $CD $FA $23
    call Call_000_240E                            ; $410C: $CD $0E $24
    call Call_000_04D0                            ; $410F: $CD $D0 $04
    ret                                           ; $4112: $C9


Jump_00C_4113:
    call Call_00C_4701                            ; $4113: $CD $01 $47
    call Call_000_23FA                            ; $4116: $CD $FA $23
    call Call_000_240E                            ; $4119: $CD $0E $24
    call Call_000_04D0                            ; $411C: $CD $D0 $04
    ret                                           ; $411F: $C9


Jump_00C_4120:
    ldh  a, [$FF81]                               ; $4120: $F0 $81
    bit  0, a                                     ; $4122: $CB $47
    jr   nz, jr_00C_4133                          ; $4124: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $4126
    jr   nz, jr_00C_4133                          ; v1.1 $4128
ENDC
    call Call_00C_4743                            ; $4126: $CD $43 $47
    call Call_000_23FA                            ; $4129: $CD $FA $23
    call Call_000_240E                            ; $412C: $CD $0E $24
    call Call_000_04D0                            ; $412F: $CD $D0 $04
    ret                                           ; $4132: $C9


jr_00C_4133:
    call Call_00C_46AA                            ; $4133: $CD $AA $46
    ld   a, $04                                   ; $4136: $3E $04
    ld   [$CFD1], a                               ; $4138: $EA $D1 $CF
    ld   a, $09                                   ; $413B: $3E $09
    ld   [$C0A0], a                               ; $413D: $EA $A0 $C0
    ret                                           ; $4140: $C9


Jump_00C_4141:
    ret                                           ; $4141: $C9


Jump_00C_4142:
    ret                                           ; $4142: $C9


Jump_00C_4143:
    ld   a, $1D                                   ; $4143: $3E $1D
    ld   [$D368], a                               ; $4145: $EA $68 $D3
    call Call_000_03E7                            ; $4148: $CD $E7 $03
    call Call_000_04EA                            ; $414B: $CD $EA $04
    call Call_000_03DC                            ; $414E: $CD $DC $03
    call Call_00C_4819                            ; $4151: $CD $19 $48
    ld   a, BANK(Gfx_06_5A8E)                     ; $4154: $3E $06
    assert_far_rle_bank Gfx_06_5A8E
    ld   [$D532], a                               ; $4156: $EA $32 $D5
    ld   hl, Gfx_06_5A8E                          ; $4159: $21 $8E $5A
    ld   bc, $8000                                ; $415C: $01 $00 $80
    ld   de, $9800                                ; $415F: $11 $00 $98
    call Call_00C_46CC                            ; $4162: $CD $CC $46
    ld   a, BANK(Tilemap_06_4298)                 ; $4165: $3E $06
    assert_far_rle_bank Tilemap_06_4298
    ld   [$D532], a                               ; $4167: $EA $32 $D5
    ld   hl, Tilemap_06_4298                      ; $416A: $21 $98 $42
    ld   bc, $9800                                ; $416D: $01 $00 $98
    call Call_00C_46B8                            ; $4170: $CD $B8 $46
    ld   a, $09                                   ; $4173: $3E $09
    ld   [$D70B], a                               ; $4175: $EA $0B $D7
    ld   de, Data_003_7525                        ; $4178: $11 $25 $75
    call Call_000_23E6                            ; $417B: $CD $E6 $23
    ld   de, Data_003_7535                        ; $417E: $11 $35 $75
    call Call_000_23E6                            ; $4181: $CD $E6 $23
    call Call_000_2422                            ; $4184: $CD $22 $24
    ld   a, $83                                   ; $4187: $3E $83
    ldh  [rLCDC], a                               ; $4189: $E0 $40
    ret                                           ; $418B: $C9


Jump_00C_418C:
    ldh  a, [$FF81]                               ; $418C: $F0 $81
    bit  0, a                                     ; $418E: $CB $47
    jr   nz, jr_00C_41B1                          ; $4190: $20 $1F

    bit  3, a                                     ; $4192: $CB $5F
    jr   z, jr_00C_41A4                           ; $4194: $28 $0E

    call Call_00C_46AA                            ; $4196: $CD $AA $46
    ld   a, $04                                   ; $4199: $3E $04
    ld   [$CFD1], a                               ; $419B: $EA $D1 $CF
    ld   a, $09                                   ; $419E: $3E $09
    ld   [$C0A0], a                               ; $41A0: $EA $A0 $C0
    ret                                           ; $41A3: $C9


jr_00C_41A4:
    call Call_00C_4762                            ; $41A4: $CD $62 $47
    call Call_000_23FA                            ; $41A7: $CD $FA $23
    call Call_000_240E                            ; $41AA: $CD $0E $24
    call Call_000_04D0                            ; $41AD: $CD $D0 $04
    ret                                           ; $41B0: $C9


jr_00C_41B1:
    ld   a, $3D                                   ; $41B1: $3E $3D
    ld   [$D360], a                               ; $41B3: $EA $60 $D3
    ld   de, $9971                                ; $41B6: $11 $71 $99
    ld   a, $A0                                   ; $41B9: $3E $A0
    call Call_00C_47DA                            ; $41BB: $CD $DA $47
    ld   de, Data_00A_5636                        ; $41BE: $11 $36 $56
    call Call_00C_4809                            ; $41C1: $CD $09 $48
    ld   hl, Text_0D_4553                         ; $41C4: $21 $53 $45
    ld   de, $8800                                ; $41C7: $11 $00 $88
    ld   b, BANK(Text_0D_4553)                    ; $41CA: $06 $0D
    assert_text_bank Text_0D_4553
    call Call_00C_46E0                            ; $41CC: $CD $E0 $46
    ld   a, $0A                                   ; $41CF: $3E $0A
    ld   [$D70B], a                               ; $41D1: $EA $0B $D7
    call Call_000_23FA                            ; $41D4: $CD $FA $23
    call Call_000_240E                            ; $41D7: $CD $0E $24
    call Call_000_04D0                            ; $41DA: $CD $D0 $04
    ret                                           ; $41DD: $C9


Jump_00C_41DE:
    call Call_00C_4701                            ; $41DE: $CD $01 $47
    call Call_000_23FA                            ; $41E1: $CD $FA $23
    call Call_000_240E                            ; $41E4: $CD $0E $24
    call Call_000_04D0                            ; $41E7: $CD $D0 $04
    ret                                           ; $41EA: $C9


Jump_00C_41EB:
    ldh  a, [$FF81]                               ; $41EB: $F0 $81
    bit  0, a                                     ; $41ED: $CB $47
    jr   nz, jr_00C_41FE                          ; $41EF: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $41F5
    jr   nz, jr_00C_41FE                          ; v1.1 $41F7
ENDC
    call Call_00C_4762                            ; $41F1: $CD $62 $47
    call Call_000_23FA                            ; $41F4: $CD $FA $23
    call Call_000_240E                            ; $41F7: $CD $0E $24
    call Call_000_04D0                            ; $41FA: $CD $D0 $04
    ret                                           ; $41FD: $C9


jr_00C_41FE:
    call Call_00C_46AA                            ; $41FE: $CD $AA $46
    ld   a, $04                                   ; $4201: $3E $04
    ld   [$CFD1], a                               ; $4203: $EA $D1 $CF
    ld   a, $09                                   ; $4206: $3E $09
    ld   [$C0A0], a                               ; $4208: $EA $A0 $C0
    ret                                           ; $420B: $C9


Jump_00C_420C:
    ret                                           ; $420C: $C9


Jump_00C_420D:
    ld   a, $1D                                   ; $420D: $3E $1D
    ld   [$D368], a                               ; $420F: $EA $68 $D3
    call Call_000_03E7                            ; $4212: $CD $E7 $03
    call Call_000_04EA                            ; $4215: $CD $EA $04
    call Call_000_03DC                            ; $4218: $CD $DC $03
    call Call_00C_4819                            ; $421B: $CD $19 $48
    ld   a, BANK(Gfx_06_6A07)                     ; $421E: $3E $06
    assert_far_rle_bank Gfx_06_6A07
    ld   [$D532], a                               ; $4220: $EA $32 $D5
    ld   hl, Gfx_06_6A07                          ; $4223: $21 $07 $6A
    ld   bc, $8000                                ; $4226: $01 $00 $80
    ld   de, $9800                                ; $4229: $11 $00 $98
    call Call_00C_46CC                            ; $422C: $CD $CC $46
    ld   a, BANK(Tilemap_06_44A9)                 ; $422F: $3E $06
    assert_far_rle_bank Tilemap_06_44A9
    ld   [$D532], a                               ; $4231: $EA $32 $D5
    ld   hl, Tilemap_06_44A9                      ; $4234: $21 $A9 $44
    ld   bc, $9800                                ; $4237: $01 $00 $98
    call Call_00C_46B8                            ; $423A: $CD $B8 $46
    ld   a, $11                                   ; $423D: $3E $11
    ld   [$D70B], a                               ; $423F: $EA $0B $D7
    ld   de, Data_003_7545                        ; $4242: $11 $45 $75
    call Call_000_23E6                            ; $4245: $CD $E6 $23
    ld   de, Data_003_7555                        ; $4248: $11 $55 $75
    call Call_000_23E6                            ; $424B: $CD $E6 $23
    call Call_000_2422                            ; $424E: $CD $22 $24
    ld   a, $83                                   ; $4251: $3E $83
    ldh  [rLCDC], a                               ; $4253: $E0 $40
    ret                                           ; $4255: $C9


Jump_00C_4256:
    ldh  a, [$FF81]                               ; $4256: $F0 $81
    bit  0, a                                     ; $4258: $CB $47
    jr   nz, jr_00C_427B                          ; $425A: $20 $1F

    bit  3, a                                     ; $425C: $CB $5F
    jr   z, jr_00C_426E                           ; $425E: $28 $0E

    call Call_00C_46AA                            ; $4260: $CD $AA $46
    ld   a, $04                                   ; $4263: $3E $04
    ld   [$CFD1], a                               ; $4265: $EA $D1 $CF
    ld   a, $09                                   ; $4268: $3E $09
    ld   [$C0A0], a                               ; $426A: $EA $A0 $C0
    ret                                           ; $426D: $C9


jr_00C_426E:
    call Call_00C_4743                            ; $426E: $CD $43 $47
    call Call_000_23FA                            ; $4271: $CD $FA $23
    call Call_000_240E                            ; $4274: $CD $0E $24
    call Call_000_04D0                            ; $4277: $CD $D0 $04
    ret                                           ; $427A: $C9


jr_00C_427B:
    ld   a, $3D                                   ; $427B: $3E $3D
    ld   [$D360], a                               ; $427D: $EA $60 $D3
    ld   de, $98B1                                ; $4280: $11 $B1 $98
    ld   a, $A0                                   ; $4283: $3E $A0
    call Call_00C_47DA                            ; $4285: $CD $DA $47
    ld   de, Data_00A_5605                        ; $4288: $11 $05 $56
    call Call_00C_4809                            ; $428B: $CD $09 $48
    ld   hl, Text_0D_484B                         ; $428E: $21 $4B $48
    ld   de, $8800                                ; $4291: $11 $00 $88
    ld   b, BANK(Text_0D_484B)                    ; $4294: $06 $0D
    assert_text_bank Text_0D_484B
    call Call_00C_46E0                            ; $4296: $CD $E0 $46
    ld   a, $12                                   ; $4299: $3E $12
    ld   [$D70B], a                               ; $429B: $EA $0B $D7
    call Call_000_23FA                            ; $429E: $CD $FA $23
    call Call_000_240E                            ; $42A1: $CD $0E $24
    call Call_000_04D0                            ; $42A4: $CD $D0 $04
    ret                                           ; $42A7: $C9


Jump_00C_42A8:
    call Call_00C_4701                            ; $42A8: $CD $01 $47
    call Call_000_23FA                            ; $42AB: $CD $FA $23
    call Call_000_240E                            ; $42AE: $CD $0E $24
    call Call_000_04D0                            ; $42B1: $CD $D0 $04
    ret                                           ; $42B4: $C9


Jump_00C_42B5:
    ldh  a, [$FF81]                               ; $42B5: $F0 $81
    bit  0, a                                     ; $42B7: $CB $47
    jr   nz, jr_00C_42C8                          ; $42B9: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $42C3
    jr   nz, jr_00C_42C8                          ; v1.1 $42C5
ENDC
    call Call_00C_4743                            ; $42BB: $CD $43 $47
    call Call_000_23FA                            ; $42BE: $CD $FA $23
    call Call_000_240E                            ; $42C1: $CD $0E $24
    call Call_000_04D0                            ; $42C4: $CD $D0 $04
    ret                                           ; $42C7: $C9


jr_00C_42C8:
    call Call_00C_46AA                            ; $42C8: $CD $AA $46
    ld   a, $04                                   ; $42CB: $3E $04
    ld   [$CFD1], a                               ; $42CD: $EA $D1 $CF
    ld   a, $09                                   ; $42D0: $3E $09
    ld   [$C0A0], a                               ; $42D2: $EA $A0 $C0
    ret                                           ; $42D5: $C9


Jump_00C_42D6:
    ret                                           ; $42D6: $C9


Jump_00C_42D7:
    ld   a, $1D                                   ; $42D7: $3E $1D
    ld   [$D368], a                               ; $42D9: $EA $68 $D3
    call Call_000_03E7                            ; $42DC: $CD $E7 $03
    call Call_000_04EA                            ; $42DF: $CD $EA $04
    call Call_000_03DC                            ; $42E2: $CD $DC $03
    call Call_00C_4819                            ; $42E5: $CD $19 $48
    ld   a, BANK(Gfx_0B_4000)                     ; $42E8: $3E $0B
    assert_far_rle_bank Gfx_0B_4000
    ld   [$D532], a                               ; $42EA: $EA $32 $D5
    ld   hl, Gfx_0B_4000                          ; $42ED: $21 $00 $40
    ld   bc, $8000                                ; $42F0: $01 $00 $80
    ld   de, $9800                                ; $42F3: $11 $00 $98
    call Call_00C_46CC                            ; $42F6: $CD $CC $46
    ld   a, BANK(Tilemap_06_46C7)                 ; $42F9: $3E $06
    assert_far_rle_bank Tilemap_06_46C7
    ld   [$D532], a                               ; $42FB: $EA $32 $D5
    ld   hl, Tilemap_06_46C7                      ; $42FE: $21 $C7 $46
    ld   bc, $9800                                ; $4301: $01 $00 $98
    call Call_00C_46B8                            ; $4304: $CD $B8 $46
    ld   a, $19                                   ; $4307: $3E $19
    ld   [$D70B], a                               ; $4309: $EA $0B $D7
    ld   de, Data_003_7565                        ; $430C: $11 $65 $75
    call Call_000_23E6                            ; $430F: $CD $E6 $23
    ld   de, Data_003_7575                        ; $4312: $11 $75 $75
    call Call_000_23E6                            ; $4315: $CD $E6 $23
    ld   de, Data_003_7585                        ; $4318: $11 $85 $75
    call Call_000_23E6                            ; $431B: $CD $E6 $23
    ld   de, Data_003_7595                        ; $431E: $11 $95 $75
    call Call_000_23E6                            ; $4321: $CD $E6 $23
    call Call_000_2422                            ; $4324: $CD $22 $24
    ld   a, $83                                   ; $4327: $3E $83
    ldh  [rLCDC], a                               ; $4329: $E0 $40
    ret                                           ; $432B: $C9


Jump_00C_432C:
    ldh  a, [$FF81]                               ; $432C: $F0 $81
    bit  0, a                                     ; $432E: $CB $47
    jr   nz, jr_00C_4351                          ; $4330: $20 $1F

    bit  3, a                                     ; $4332: $CB $5F
    jr   z, jr_00C_4344                           ; $4334: $28 $0E

    call Call_00C_46AA                            ; $4336: $CD $AA $46
    ld   a, $04                                   ; $4339: $3E $04
    ld   [$CFD1], a                               ; $433B: $EA $D1 $CF
    ld   a, $09                                   ; $433E: $3E $09
    ld   [$C0A0], a                               ; $4340: $EA $A0 $C0
    ret                                           ; $4343: $C9


jr_00C_4344:
    call Call_00C_4743                            ; $4344: $CD $43 $47
    call Call_000_23FA                            ; $4347: $CD $FA $23
    call Call_000_240E                            ; $434A: $CD $0E $24
    call Call_000_04D0                            ; $434D: $CD $D0 $04
    ret                                           ; $4350: $C9


jr_00C_4351:
    ld   a, $3D                                   ; $4351: $3E $3D
    ld   [$D360], a                               ; $4353: $EA $60 $D3
    ld   de, $98B1                                ; $4356: $11 $B1 $98
    ld   a, $A0                                   ; $4359: $3E $A0
    call Call_00C_47DA                            ; $435B: $CD $DA $47
    ld   de, Data_00A_5605                        ; $435E: $11 $05 $56
    call Call_00C_4809                            ; $4361: $CD $09 $48
    ld   hl, Text_0D_4BEB                         ; $4364: $21 $EB $4B
    ld   de, $8800                                ; $4367: $11 $00 $88
    ld   b, BANK(Text_0D_4BEB)                    ; $436A: $06 $0D
    assert_text_bank Text_0D_4BEB
    call Call_00C_46E0                            ; $436C: $CD $E0 $46
    ld   a, $1A                                   ; $436F: $3E $1A
    ld   [$D70B], a                               ; $4371: $EA $0B $D7
    call Call_000_23FA                            ; $4374: $CD $FA $23
    call Call_000_240E                            ; $4377: $CD $0E $24
    call Call_000_04D0                            ; $437A: $CD $D0 $04
    ret                                           ; $437D: $C9


Jump_00C_437E:
    call Call_00C_4701                            ; $437E: $CD $01 $47
    call Call_000_23FA                            ; $4381: $CD $FA $23
    call Call_000_240E                            ; $4384: $CD $0E $24
    call Call_000_04D0                            ; $4387: $CD $D0 $04
    ret                                           ; $438A: $C9


Jump_00C_438B:
    ldh  a, [$FF81]                               ; $438B: $F0 $81
    bit  0, a                                     ; $438D: $CB $47
    jr   nz, jr_00C_439E                          ; $438F: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $439D
    jr   nz, jr_00C_439E                          ; v1.1 $439F
ENDC
    call Call_00C_4743                            ; $4391: $CD $43 $47
    call Call_000_23FA                            ; $4394: $CD $FA $23
    call Call_000_240E                            ; $4397: $CD $0E $24
    call Call_000_04D0                            ; $439A: $CD $D0 $04
    ret                                           ; $439D: $C9


jr_00C_439E:
    call Call_00C_46AA                            ; $439E: $CD $AA $46
    ld   a, $04                                   ; $43A1: $3E $04
    ld   [$CFD1], a                               ; $43A3: $EA $D1 $CF
    ld   a, $09                                   ; $43A6: $3E $09
    ld   [$C0A0], a                               ; $43A8: $EA $A0 $C0
    ret                                           ; $43AB: $C9


Jump_00C_43AC:
    ld   a, $1D                                   ; $43AC: $3E $1D
    ld   [$D368], a                               ; $43AE: $EA $68 $D3
    call Call_000_03E7                            ; $43B1: $CD $E7 $03
    call Call_000_04EA                            ; $43B4: $CD $EA $04
    call Call_000_03DC                            ; $43B7: $CD $DC $03
    call Call_00C_4819                            ; $43BA: $CD $19 $48
    ld   a, BANK(Gfx_0B_5031)                     ; $43BD: $3E $0B
    assert_far_rle_bank Gfx_0B_5031
    ld   [$D532], a                               ; $43BF: $EA $32 $D5
    ld   hl, Gfx_0B_5031                          ; $43C2: $21 $31 $50
    ld   bc, $8000                                ; $43C5: $01 $00 $80
    ld   de, $9800                                ; $43C8: $11 $00 $98
    call Call_00C_46CC                            ; $43CB: $CD $CC $46
    ld   a, BANK(Tilemap_06_4932)                 ; $43CE: $3E $06
    assert_far_rle_bank Tilemap_06_4932
    ld   [$D532], a                               ; $43D0: $EA $32 $D5
    ld   hl, Tilemap_06_4932                      ; $43D3: $21 $32 $49
    ld   bc, $9800                                ; $43D6: $01 $00 $98
    call Call_00C_46B8                            ; $43D9: $CD $B8 $46
    ld   a, $21                                   ; $43DC: $3E $21
    ld   [$D70B], a                               ; $43DE: $EA $0B $D7
    ld   de, Data_003_75B5                        ; $43E1: $11 $B5 $75
    call Call_000_23E6                            ; $43E4: $CD $E6 $23
    ld   de, Data_003_75C5                        ; $43E7: $11 $C5 $75
    call Call_000_23E6                            ; $43EA: $CD $E6 $23
    call Call_000_2422                            ; $43ED: $CD $22 $24
    ld   a, $83                                   ; $43F0: $3E $83
    ldh  [rLCDC], a                               ; $43F2: $E0 $40
    ret                                           ; $43F4: $C9


Jump_00C_43F5:
    ldh  a, [$FF81]                               ; $43F5: $F0 $81
    bit  0, a                                     ; $43F7: $CB $47
    jr   nz, jr_00C_441A                          ; $43F9: $20 $1F

    bit  3, a                                     ; $43FB: $CB $5F
    jr   z, jr_00C_440D                           ; $43FD: $28 $0E

    call Call_00C_46AA                            ; $43FF: $CD $AA $46
    ld   a, $04                                   ; $4402: $3E $04
    ld   [$CFD1], a                               ; $4404: $EA $D1 $CF
    ld   a, $09                                   ; $4407: $3E $09
    ld   [$C0A0], a                               ; $4409: $EA $A0 $C0
    ret                                           ; $440C: $C9


jr_00C_440D:
    call Call_00C_4781                            ; $440D: $CD $81 $47
    call Call_000_23FA                            ; $4410: $CD $FA $23
    call Call_000_240E                            ; $4413: $CD $0E $24
    call Call_000_04D0                            ; $4416: $CD $D0 $04
    ret                                           ; $4419: $C9


jr_00C_441A:
    ld   a, $3D                                   ; $441A: $3E $3D
    ld   [$D360], a                               ; $441C: $EA $60 $D3
    ld   de, $9891                                ; $441F: $11 $91 $98
    ld   a, $A0                                   ; $4422: $3E $A0
    call Call_00C_47DA                            ; $4424: $CD $DA $47
    ld   de, Data_00A_5667                        ; $4427: $11 $67 $56
    call Call_00C_4809                            ; $442A: $CD $09 $48
    ld   hl, Text_0D_4EFB                         ; $442D: $21 $FB $4E
    ld   de, $8800                                ; $4430: $11 $00 $88
    ld   b, BANK(Text_0D_4EFB)                    ; $4433: $06 $0D
    assert_text_bank Text_0D_4EFB
    call Call_00C_46E0                            ; $4435: $CD $E0 $46
    ld   a, $22                                   ; $4438: $3E $22
    ld   [$D70B], a                               ; $443A: $EA $0B $D7
    call Call_000_23FA                            ; $443D: $CD $FA $23
    call Call_000_240E                            ; $4440: $CD $0E $24
    call Call_000_04D0                            ; $4443: $CD $D0 $04
    ret                                           ; $4446: $C9


Jump_00C_4447:
    call Call_00C_4701                            ; $4447: $CD $01 $47
    call Call_000_23FA                            ; $444A: $CD $FA $23
    call Call_000_240E                            ; $444D: $CD $0E $24
    call Call_000_04D0                            ; $4450: $CD $D0 $04
    ret                                           ; $4453: $C9


Jump_00C_4454:
    ldh  a, [$FF81]                               ; $4454: $F0 $81
    bit  0, a                                     ; $4456: $CB $47
    jr   nz, jr_00C_4467                          ; $4458: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $446A
    jr   nz, jr_00C_4467                          ; v1.1 $446C
ENDC
    call Call_00C_4781                            ; $445A: $CD $81 $47
    call Call_000_23FA                            ; $445D: $CD $FA $23
    call Call_000_240E                            ; $4460: $CD $0E $24
    call Call_000_04D0                            ; $4463: $CD $D0 $04
    ret                                           ; $4466: $C9


jr_00C_4467:
    call Call_00C_46AA                            ; $4467: $CD $AA $46
    ld   a, $04                                   ; $446A: $3E $04
    ld   [$CFD1], a                               ; $446C: $EA $D1 $CF
    ld   a, $09                                   ; $446F: $3E $09
    ld   [$C0A0], a                               ; $4471: $EA $A0 $C0
    ret                                           ; $4474: $C9


Jump_00C_4475:
    ret                                           ; $4475: $C9


Jump_00C_4476:
    ld   a, $1D                                   ; $4476: $3E $1D
    ld   [$D368], a                               ; $4478: $EA $68 $D3
    call Call_000_03E7                            ; $447B: $CD $E7 $03
    call Call_000_04EA                            ; $447E: $CD $EA $04
    call Call_000_03DC                            ; $4481: $CD $DC $03
    call Call_00C_4819                            ; $4484: $CD $19 $48
    ld   a, BANK(Gfx_0B_6022)                     ; $4487: $3E $0B
    assert_far_rle_bank Gfx_0B_6022
    ld   [$D532], a                               ; $4489: $EA $32 $D5
    ld   hl, Gfx_0B_6022                          ; $448C: $21 $22 $60
    ld   bc, $8000                                ; $448F: $01 $00 $80
    ld   de, $9800                                ; $4492: $11 $00 $98
    call Call_00C_46CC                            ; $4495: $CD $CC $46
    ld   a, BANK(Tilemap_06_4B5B)                 ; $4498: $3E $06
    assert_far_rle_bank Tilemap_06_4B5B
    ld   [$D532], a                               ; $449A: $EA $32 $D5
    ld   hl, Tilemap_06_4B5B                      ; $449D: $21 $5B $4B
    ld   bc, $9800                                ; $44A0: $01 $00 $98
    call Call_00C_46B8                            ; $44A3: $CD $B8 $46
    ld   a, $29                                   ; $44A6: $3E $29
    ld   [$D70B], a                               ; $44A8: $EA $0B $D7
    ld   de, Data_003_75D5                        ; $44AB: $11 $D5 $75
    call Call_000_23E6                            ; $44AE: $CD $E6 $23
    ld   de, Data_003_75E5                        ; $44B1: $11 $E5 $75
    call Call_000_23E6                            ; $44B4: $CD $E6 $23
    ld   de, Data_003_75F5                        ; $44B7: $11 $F5 $75
    call Call_000_23E6                            ; $44BA: $CD $E6 $23
    call Call_000_2422                            ; $44BD: $CD $22 $24
    ld   a, $83                                   ; $44C0: $3E $83
    ldh  [rLCDC], a                               ; $44C2: $E0 $40
    ret                                           ; $44C4: $C9


Jump_00C_44C5:
    ldh  a, [$FF81]                               ; $44C5: $F0 $81
    bit  0, a                                     ; $44C7: $CB $47
    jr   nz, jr_00C_44EA                          ; $44C9: $20 $1F

    bit  3, a                                     ; $44CB: $CB $5F
    jr   z, jr_00C_44DD                           ; $44CD: $28 $0E

    call Call_00C_46AA                            ; $44CF: $CD $AA $46
    ld   a, $04                                   ; $44D2: $3E $04
    ld   [$CFD1], a                               ; $44D4: $EA $D1 $CF
    ld   a, $09                                   ; $44D7: $3E $09
    ld   [$C0A0], a                               ; $44D9: $EA $A0 $C0
    ret                                           ; $44DC: $C9


jr_00C_44DD:
    call Call_00C_4743                            ; $44DD: $CD $43 $47
    call Call_000_23FA                            ; $44E0: $CD $FA $23
    call Call_000_240E                            ; $44E3: $CD $0E $24
    call Call_000_04D0                            ; $44E6: $CD $D0 $04
    ret                                           ; $44E9: $C9


jr_00C_44EA:
    ld   a, $3D                                   ; $44EA: $3E $3D
    ld   [$D360], a                               ; $44EC: $EA $60 $D3
    ld   de, $98B1                                ; $44EF: $11 $B1 $98
    ld   a, $A0                                   ; $44F2: $3E $A0
    call Call_00C_47DA                            ; $44F4: $CD $DA $47
    ld   de, Data_00A_5605                        ; $44F7: $11 $05 $56
    call Call_00C_4809                            ; $44FA: $CD $09 $48
    ld   hl, Text_0D_5593                         ; $44FD: $21 $93 $55
    ld   de, $8800                                ; $4500: $11 $00 $88
    ld   b, BANK(Text_0D_5593)                    ; $4503: $06 $0D
    assert_text_bank Text_0D_5593
    call Call_00C_46E0                            ; $4505: $CD $E0 $46
    ld   a, $2A                                   ; $4508: $3E $2A
    ld   [$D70B], a                               ; $450A: $EA $0B $D7
    call Call_000_23FA                            ; $450D: $CD $FA $23
    call Call_000_240E                            ; $4510: $CD $0E $24
    call Call_000_04D0                            ; $4513: $CD $D0 $04
    ret                                           ; $4516: $C9


Jump_00C_4517:
    call Call_00C_4701                            ; $4517: $CD $01 $47
    call Call_000_23FA                            ; $451A: $CD $FA $23
    call Call_000_240E                            ; $451D: $CD $0E $24
    call Call_000_04D0                            ; $4520: $CD $D0 $04
    ret                                           ; $4523: $C9


Jump_00C_4524:
    ldh  a, [$FF81]                               ; $4524: $F0 $81
    bit  0, a                                     ; $4526: $CB $47
    jr   nz, jr_00C_4537                          ; $4528: $20 $0D

IF DEF(V11)
    bit  3, a                                     ; v1.1 $453E
    jr   nz, jr_00C_4537                          ; v1.1 $4540
ENDC
    call Call_00C_4743                            ; $452A: $CD $43 $47
    call Call_000_23FA                            ; $452D: $CD $FA $23
    call Call_000_240E                            ; $4530: $CD $0E $24
    call Call_000_04D0                            ; $4533: $CD $D0 $04
    ret                                           ; $4536: $C9


jr_00C_4537:
    call Call_00C_46AA                            ; $4537: $CD $AA $46
    ld   a, $04                                   ; $453A: $3E $04
    ld   [$CFD1], a                               ; $453C: $EA $D1 $CF
    ld   a, $09                                   ; $453F: $3E $09
    ld   [$C0A0], a                               ; $4541: $EA $A0 $C0
    ret                                           ; $4544: $C9


Jump_00C_4545:
    ret                                           ; $4545: $C9


Jump_00C_4546:
    call Call_00C_46AA                            ; $4546: $CD $AA $46
    ld   a, $1B                                   ; $4549: $3E $1B
    ld   [$D368], a                               ; $454B: $EA $68 $D3
    call Call_000_03E7                            ; $454E: $CD $E7 $03
    call Call_000_04EA                            ; $4551: $CD $EA $04
    call Call_000_03DC                            ; $4554: $CD $DC $03
    call Call_00C_4819                            ; $4557: $CD $19 $48
    ld   a, BANK(Gfx_0B_6ECB)                     ; $455A: $3E $0B
    assert_far_rle_bank Gfx_0B_6ECB
    ld   [$D532], a                               ; $455C: $EA $32 $D5
    ld   hl, Gfx_0B_6ECB                          ; $455F: $21 $CB $6E
    ld   bc, $8000                                ; $4562: $01 $00 $80
    ld   de, $9800                                ; $4565: $11 $00 $98
    call Call_00C_46CC                            ; $4568: $CD $CC $46
    ld   a, BANK(Tilemap_06_4CB7)                 ; $456B: $3E $06
    assert_far_rle_bank Tilemap_06_4CB7
    ld   [$D532], a                               ; $456D: $EA $32 $D5
    ld   hl, Tilemap_06_4CB7                      ; $4570: $21 $B7 $4C
    ld   bc, $9800                                ; $4573: $01 $00 $98
    call Call_00C_46B8                            ; $4576: $CD $B8 $46
    ld   a, $31                                   ; $4579: $3E $31
    ld   [$D70B], a                               ; $457B: $EA $0B $D7
    ld   de, Data_003_7605                        ; $457E: $11 $05 $76
    call Call_000_23E6                            ; $4581: $CD $E6 $23
    ld   de, Data_003_7615                        ; $4584: $11 $15 $76
    call Call_000_23E6                            ; $4587: $CD $E6 $23
    ld   de, Data_003_7615                        ; $458A: $11 $15 $76
    call Call_000_23E6                            ; $458D: $CD $E6 $23
    ld   de, Data_003_7625                        ; $4590: $11 $25 $76
    call Call_000_23E6                            ; $4593: $CD $E6 $23
    ld   de, Data_003_7625                        ; $4596: $11 $25 $76
    call Call_000_23E6                            ; $4599: $CD $E6 $23
    call Call_000_2422                            ; $459C: $CD $22 $24
    ld   a, $83                                   ; $459F: $3E $83
    ldh  [rLCDC], a                               ; $45A1: $E0 $40
    ret                                           ; $45A3: $C9


jr_00C_45A4:
    ldh  a, [rLY]                                 ; $45A4: $F0 $44
    cp   $50                                      ; $45A6: $FE $50
    jr   nc, jr_00C_45A4                          ; $45A8: $30 $FA

jr_00C_45AA:
    ldh  a, [rLY]                                 ; $45AA: $F0 $44
    cp   $2E                                      ; $45AC: $FE $2E
    jr   c, jr_00C_45AA                           ; $45AE: $38 $FA

    call Call_00C_4680                            ; $45B0: $CD $80 $46
    ld   a, $83                                   ; $45B3: $3E $83
    ldh  [rLCDC], a                               ; $45B5: $E0 $40
    ldh  a, [$FF81]                               ; $45B7: $F0 $81
    bit  0, a                                     ; $45B9: $CB $47
    jr   nz, jr_00C_45DD                          ; $45BB: $20 $20

    bit  3, a                                     ; $45BD: $CB $5F
    jr   z, jr_00C_45CF                           ; $45BF: $28 $0E

    call Call_00C_46AA                            ; $45C1: $CD $AA $46
    ld   a, $04                                   ; $45C4: $3E $04
    ld   [$CFD1], a                               ; $45C6: $EA $D1 $CF
    ld   a, $09                                   ; $45C9: $3E $09
    ld   [$C0A0], a                               ; $45CB: $EA $A0 $C0
    ret                                           ; $45CE: $C9


jr_00C_45CF:
    call Call_00C_4743                            ; $45CF: $CD $43 $47
    call Call_000_23FA                            ; $45D2: $CD $FA $23
    call Call_000_240E                            ; $45D5: $CD $0E $24
    call Call_000_04D0                            ; $45D8: $CD $D0 $04
    jr   jr_00C_4609                              ; $45DB: $18 $2C

jr_00C_45DD:
    ld   a, $3D                                   ; $45DD: $3E $3D
    ld   [$D360], a                               ; $45DF: $EA $60 $D3
    ld   de, $98B1                                ; $45E2: $11 $B1 $98
    ld   a, $A0                                   ; $45E5: $3E $A0
    call Call_00C_47DA                            ; $45E7: $CD $DA $47
    ld   de, Data_00A_5605                        ; $45EA: $11 $05 $56
    call Call_00C_4809                            ; $45ED: $CD $09 $48
    ld   hl, Text_0D_58EB                         ; $45F0: $21 $EB $58
    ld   de, $8800                                ; $45F3: $11 $00 $88
    ld   b, BANK(Text_0D_58EB)                    ; $45F6: $06 $0D
    assert_text_bank Text_0D_58EB
    call Call_00C_46E0                            ; $45F8: $CD $E0 $46
    ld   a, $32                                   ; $45FB: $3E $32
    ld   [$D70B], a                               ; $45FD: $EA $0B $D7
    call Call_000_23FA                            ; $4600: $CD $FA $23
    call Call_000_240E                            ; $4603: $CD $0E $24
    call Call_000_04D0                            ; $4606: $CD $D0 $04

jr_00C_4609:
    ldh  a, [rLY]                                 ; $4609: $F0 $44
    cp   $80                                      ; $460B: $FE $80
    jr   c, jr_00C_4609                           ; $460D: $38 $FA

    ld   a, $81                                   ; $460F: $3E $81
    ldh  [rLCDC], a                               ; $4611: $E0 $40
    ret                                           ; $4613: $C9


jr_00C_4614:
    ldh  a, [rLY]                                 ; $4614: $F0 $44
    cp   $50                                      ; $4616: $FE $50
    jr   nc, jr_00C_4614                          ; $4618: $30 $FA

jr_00C_461A:
    ldh  a, [rLY]                                 ; $461A: $F0 $44
    cp   $2E                                      ; $461C: $FE $2E
    jr   c, jr_00C_461A                           ; $461E: $38 $FA

    call Call_00C_4680                            ; $4620: $CD $80 $46
    ld   a, $83                                   ; $4623: $3E $83
    ldh  [rLCDC], a                               ; $4625: $E0 $40
    call Call_00C_4701                            ; $4627: $CD $01 $47
    call Call_000_23FA                            ; $462A: $CD $FA $23
    call Call_000_240E                            ; $462D: $CD $0E $24
    call Call_000_04D0                            ; $4630: $CD $D0 $04

jr_00C_4633:
    ldh  a, [rLY]                                 ; $4633: $F0 $44
    cp   $80                                      ; $4635: $FE $80
    jr   c, jr_00C_4633                           ; $4637: $38 $FA

    ld   a, $81                                   ; $4639: $3E $81
    ldh  [rLCDC], a                               ; $463B: $E0 $40
    ret                                           ; $463D: $C9


jr_00C_463E:
    ldh  a, [rLY]                                 ; $463E: $F0 $44
    cp   $50                                      ; $4640: $FE $50
    jr   nc, jr_00C_463E                          ; $4642: $30 $FA

    ldh  a, [$FF81]                               ; $4644: $F0 $81
    bit  0, a                                     ; $4646: $CB $47
    jr   nz, jr_00C_466B                          ; $4648: $20 $21

IF DEF(V11)
    bit  3, a                                     ; v1.1 $4662
    jr   nz, jr_00C_466B                          ; v1.1 $4664
ENDC
jr_00C_464A:
    ldh  a, [rLY]                                 ; $464A: $F0 $44
    cp   $2E                                      ; $464C: $FE $2E
    jr   c, jr_00C_464A                           ; $464E: $38 $FA

    call Call_00C_4680                            ; $4650: $CD $80 $46
    ld   a, $83                                   ; $4653: $3E $83
    ldh  [rLCDC], a                               ; $4655: $E0 $40
    call Call_000_23FA                            ; $4657: $CD $FA $23
    call Call_000_240E                            ; $465A: $CD $0E $24
    call Call_000_04D0                            ; $465D: $CD $D0 $04

jr_00C_4660:
    ldh  a, [rLY]                                 ; $4660: $F0 $44
    cp   $80                                      ; $4662: $FE $80
    jr   c, jr_00C_4660                           ; $4664: $38 $FA

    ld   a, $81                                   ; $4666: $3E $81
    ldh  [rLCDC], a                               ; $4668: $E0 $40
    ret                                           ; $466A: $C9


jr_00C_466B:
    call Call_00C_46AA                            ; $466B: $CD $AA $46
    ld   a, $34                                   ; $466E: $3E $34
    ld   [$D70B], a                               ; $4670: $EA $0B $D7
    ret                                           ; $4673: $C9


Jump_00C_4674:
    ld   a, $04                                   ; $4674: $3E $04
    ld   [$CFD1], a                               ; $4676: $EA $D1 $CF
    ld   a, $09                                   ; $4679: $3E $09
    ld   [$C0A0], a                               ; $467B: $EA $A0 $C0
    ret                                           ; $467E: $C9


Jump_00C_467F:
    ret                                           ; $467F: $C9


Call_00C_4680:
jr_00C_4680:
    ldh  a, [rSTAT]                               ; $4680: $F0 $41
    and  $03                                      ; $4682: $E6 $03
    and  a                                        ; $4684: $A7
    jr   nz, jr_00C_4680                          ; $4685: $20 $F9

jr_00C_4687:
    ldh  a, [rSTAT]                               ; $4687: $F0 $41
    and  $03                                      ; $4689: $E6 $03
    and  a                                        ; $468B: $A7
    jr   z, jr_00C_4687                           ; $468C: $28 $F9

jr_00C_468E:
    ldh  a, [rSTAT]                               ; $468E: $F0 $41
    and  $03                                      ; $4690: $E6 $03
    and  a                                        ; $4692: $A7
    jr   nz, jr_00C_468E                          ; $4693: $20 $F9

    ret                                           ; $4695: $C9


Call_00C_4696:
    ld   a, [$D540]                               ; $4696: $FA $40 $D5
    ld   hl, $D541                                ; $4699: $21 $41 $D5
    ld   d, $00                                   ; $469C: $16 $00
    ld   e, a                                     ; $469E: $5F
    add  hl, de                                   ; $469F: $19
    ld   [hl], b                                  ; $46A0: $70
    ret                                           ; $46A1: $C9


Call_00C_46A2:
    ld   a, [$D540]                               ; $46A2: $FA $40 $D5
    inc  a                                        ; $46A5: $3C
    ld   [$D540], a                               ; $46A6: $EA $40 $D5
    ret                                           ; $46A9: $C9


Call_00C_46AA:
    xor  a                                        ; $46AA: $AF
    ld   [$D662], a                               ; $46AB: $EA $62 $D6
    ld   [$D664], a                               ; $46AE: $EA $64 $D6
    ld   [$D667], a                               ; $46B1: $EA $67 $D6
    ld   [$D666], a                               ; $46B4: $EA $66 $D6
    ret                                           ; $46B7: $C9


Call_00C_46B8:
    ld   a, h                                     ; $46B8: $7C
    ld   [$D52E], a                               ; $46B9: $EA $2E $D5
    ld   a, l                                     ; $46BC: $7D
    ld   [$D52F], a                               ; $46BD: $EA $2F $D5
    ld   a, b                                     ; $46C0: $78
    ld   [$D530], a                               ; $46C1: $EA $30 $D5
    ld   a, c                                     ; $46C4: $79
    ld   [$D531], a                               ; $46C5: $EA $31 $D5
    call FarDecompressRLE                         ; $46C8: $CD $AF $21
    ret                                           ; $46CB: $C9


Call_00C_46CC:
    ld   a, h                                     ; $46CC: $7C
    ld   [$D52E], a                               ; $46CD: $EA $2E $D5
    ld   a, l                                     ; $46D0: $7D
    ld   [$D52F], a                               ; $46D1: $EA $2F $D5
    ld   a, d                                     ; $46D4: $7A
    ld   [$D77A], a                               ; $46D5: $EA $7A $D7
    ld   a, e                                     ; $46D8: $7B
    ld   [$D77B], a                               ; $46D9: $EA $7B $D7
    call FarDecompressPlanarRLE                   ; $46DC: $CD $FF $20
    ret                                           ; $46DF: $C9


Call_00C_46E0:
    xor  a                                        ; $46E0: $AF
    ld   [$D775], a                               ; $46E1: $EA $75 $D7
    ld   a, h                                     ; $46E4: $7C
    ld   [$D770], a                               ; $46E5: $EA $70 $D7
    ld   a, l                                     ; $46E8: $7D
    ld   [$D771], a                               ; $46E9: $EA $71 $D7
    ld   a, d                                     ; $46EC: $7A
    ld   [$D772], a                               ; $46ED: $EA $72 $D7
    ld   a, e                                     ; $46F0: $7B
    ld   [$D773], a                               ; $46F1: $EA $73 $D7
    ld   a, b                                     ; $46F4: $78
    ld   [$D774], a                               ; $46F5: $EA $74 $D7
    ld   b, $0A                                   ; $46F8: $06 $0A
    call Call_00C_4696                            ; $46FA: $CD $96 $46
    call Call_00C_46A2                            ; $46FD: $CD $A2 $46
    ret                                           ; $4700: $C9


Call_00C_4701:
    ldh  a, [$FF81]                               ; $4701: $F0 $81
    bit  3, a                                     ; $4703: $CB $5F
    jr   z, jr_00C_4722                           ; $4705: $28 $1B

    call Call_00C_46AA                            ; $4707: $CD $AA $46
    xor  a                                        ; $470A: $AF
    ld   [$D776], a                               ; $470B: $EA $76 $D7
    ld   [$D775], a                               ; $470E: $EA $75 $D7
    ld   [$D540], a                               ; $4711: $EA $40 $D5
    ld   [$D777], a                               ; $4714: $EA $77 $D7
    ld   a, $04                                   ; $4717: $3E $04
    ld   [$CFD1], a                               ; $4719: $EA $D1 $CF
    ld   a, $09                                   ; $471C: $3E $09
    ld   [$C0A0], a                               ; $471E: $EA $A0 $C0
    ret                                           ; $4721: $C9


jr_00C_4722:
    ld   a, [$D776]                               ; $4722: $FA $76 $D7
    and  a                                        ; $4725: $A7
    jr   z, jr_00C_4738                           ; $4726: $28 $10

    ldh  a, [$FF81]                               ; $4728: $F0 $81
    bit  0, a                                     ; $472A: $CB $47
    ret  z                                        ; $472C: $C8

    ld   a, $3D                                   ; $472D: $3E $3D
    ld   [$D360], a                               ; $472F: $EA $60 $D3
    ld   a, $02                                   ; $4732: $3E $02
    ld   [$D776], a                               ; $4734: $EA $76 $D7
    ret                                           ; $4737: $C9


jr_00C_4738:
    ldh  a, [$FF81]                               ; $4738: $F0 $81
    bit  0, a                                     ; $473A: $CB $47
    ret  z                                        ; $473C: $C8

    ld   a, $10                                   ; $473D: $3E $10
    ld   [$D775], a                               ; $473F: $EA $75 $D7
    ret                                           ; $4742: $C9


Call_00C_4743:
    ld   a, [$D70A]                               ; $4743: $FA $0A $D7
    and  $0F                                      ; $4746: $E6 $0F
    ret  nz                                       ; $4748: $C0

    ld   a, [$D70A]                               ; $4749: $FA $0A $D7
    bit  4, a                                     ; $474C: $CB $67
    jr   z, jr_00C_4759                           ; $474E: $28 $09

    ld   a, $A0                                   ; $4750: $3E $A0
    ld   de, $98B1                                ; $4752: $11 $B1 $98
    call Call_00C_47DA                            ; $4755: $CD $DA $47
    ret                                           ; $4758: $C9


jr_00C_4759:
    ld   de, $98B1                                ; $4759: $11 $B1 $98
    ld   a, $A1                                   ; $475C: $3E $A1
    call Call_00C_47DA                            ; $475E: $CD $DA $47
    ret                                           ; $4761: $C9


Call_00C_4762:
    ld   a, [$D70A]                               ; $4762: $FA $0A $D7
    and  $0F                                      ; $4765: $E6 $0F
    ret  nz                                       ; $4767: $C0

    ld   a, [$D70A]                               ; $4768: $FA $0A $D7
    bit  4, a                                     ; $476B: $CB $67
    jr   z, jr_00C_4778                           ; $476D: $28 $09

    ld   a, $A0                                   ; $476F: $3E $A0
    ld   de, $9971                                ; $4771: $11 $71 $99
    call Call_00C_47DA                            ; $4774: $CD $DA $47
    ret                                           ; $4777: $C9


jr_00C_4778:
    ld   de, $9971                                ; $4778: $11 $71 $99
    ld   a, $A1                                   ; $477B: $3E $A1
    call Call_00C_47DA                            ; $477D: $CD $DA $47
    ret                                           ; $4780: $C9


Call_00C_4781:
    ld   a, [$D70A]                               ; $4781: $FA $0A $D7
    and  $0F                                      ; $4784: $E6 $0F
    ret  nz                                       ; $4786: $C0

    ld   a, [$D70A]                               ; $4787: $FA $0A $D7
    bit  4, a                                     ; $478A: $CB $67
    jr   z, jr_00C_4797                           ; $478C: $28 $09

    ld   a, $A0                                   ; $478E: $3E $A0
    ld   de, $9891                                ; $4790: $11 $91 $98
    call Call_00C_47DA                            ; $4793: $CD $DA $47
    ret                                           ; $4796: $C9


jr_00C_4797:
    ld   de, $9891                                ; $4797: $11 $91 $98
    ld   a, $A1                                   ; $479A: $3E $A1
    call Call_00C_47DA                            ; $479C: $CD $DA $47
    ret                                           ; $479F: $C9


    ld   a, [$D69F]                               ; $47A0: $FA $9F $D6
    cp   $10                                      ; $47A3: $FE $10
    jr   c, jr_00C_47A8                           ; $47A5: $38 $01

    ret                                           ; $47A7: $C9


jr_00C_47A8:
    ld   b, a                                     ; $47A8: $47
    add  a                                        ; $47A9: $87
    add  b                                        ; $47AA: $80
    ld   c, a                                     ; $47AB: $4F
    ld   b, $00                                   ; $47AC: $06 $00
    ld   hl, $D6A0                                ; $47AE: $21 $A0 $D6
    add  hl, bc                                   ; $47B1: $09

jr_00C_47B2:
    ld   a, [de]                                  ; $47B2: $1A
    ld   [hl+], a                                 ; $47B3: $22
    inc  de                                       ; $47B4: $13
    ld   a, [de]                                  ; $47B5: $1A
    ld   [hl+], a                                 ; $47B6: $22
    inc  de                                       ; $47B7: $13
    ld   a, [de]                                  ; $47B8: $1A
    ld   [hl+], a                                 ; $47B9: $22
    inc  de                                       ; $47BA: $13
    ld   a, [$D69F]                               ; $47BB: $FA $9F $D6
    inc  a                                        ; $47BE: $3C
    ld   [$D69F], a                               ; $47BF: $EA $9F $D6
    cp   $10                                      ; $47C2: $FE $10
    jr   c, jr_00C_47C8                           ; $47C4: $38 $02

    jr   jr_00C_47CF                              ; $47C6: $18 $07

jr_00C_47C8:
    ld   a, [de]                                  ; $47C8: $1A
    cp   $FF                                      ; $47C9: $FE $FF
    jr   z, jr_00C_47CF                           ; $47CB: $28 $02

    jr   jr_00C_47B2                              ; $47CD: $18 $E3

jr_00C_47CF:
    ld   [hl], $FF                                ; $47CF: $36 $FF
    ld   b, $09                                   ; $47D1: $06 $09
    call Call_00C_4696                            ; $47D3: $CD $96 $46
    call Call_00C_46A2                            ; $47D6: $CD $A2 $46
    ret                                           ; $47D9: $C9


Call_00C_47DA:
    ld   [$D69C], a                               ; $47DA: $EA $9C $D6
    ld   a, [$D69F]                               ; $47DD: $FA $9F $D6
    cp   $0F                                      ; $47E0: $FE $0F
    jr   c, jr_00C_47E5                           ; $47E2: $38 $01

    ret                                           ; $47E4: $C9


jr_00C_47E5:
    ld   c, a                                     ; $47E5: $4F
    add  a                                        ; $47E6: $87
    add  c                                        ; $47E7: $81
    ld   c, a                                     ; $47E8: $4F
    ld   b, $00                                   ; $47E9: $06 $00
    ld   hl, $D6A0                                ; $47EB: $21 $A0 $D6
    add  hl, bc                                   ; $47EE: $09
    ld   a, d                                     ; $47EF: $7A
    ld   [hl+], a                                 ; $47F0: $22
    ld   a, e                                     ; $47F1: $7B
    ld   [hl+], a                                 ; $47F2: $22
    ld   a, [$D69C]                               ; $47F3: $FA $9C $D6
    ld   [hl+], a                                 ; $47F6: $22
    ld   [hl], $FF                                ; $47F7: $36 $FF
    ld   a, [$D69F]                               ; $47F9: $FA $9F $D6
    inc  a                                        ; $47FC: $3C
    ld   [$D69F], a                               ; $47FD: $EA $9F $D6
    ld   b, $09                                   ; $4800: $06 $09
    call Call_00C_4696                            ; $4802: $CD $96 $46
    call Call_00C_46A2                            ; $4805: $CD $A2 $46
    ret                                           ; $4808: $C9


Call_00C_4809:
    ld   hl, $D690                                ; $4809: $21 $90 $D6
    ld   a, d                                     ; $480C: $7A
    ld   [hl+], a                                 ; $480D: $22
    ld   a, e                                     ; $480E: $7B
    ld   [hl], a                                  ; $480F: $77
    ld   b, $08                                   ; $4810: $06 $08
    call Call_00C_4696                            ; $4812: $CD $96 $46
    call Call_00C_46A2                            ; $4815: $CD $A2 $46
    ret                                           ; $4818: $C9


Call_00C_4819:
    ld   a, $E4                                   ; $4819: $3E $E4
    ldh  [rBGP], a                                ; $481B: $E0 $47
IF DEF(V11)
    ldh  [$FFAD], a                               ; v1.1 $4839
    ld   a, $E4                                   ; v1.1 $483B
    ldh  [$FF48], a                               ; v1.1 $483D
    ldh  [$FFAB], a                               ; v1.1 $483F
    ld   a, $D0                                   ; v1.1 $4841
    ldh  [$FF49], a                               ; v1.1 $4843
    ldh  [$FFAC], a                               ; v1.1 $4845
ELSE
    ld   a, $E4                                   ; $481D: $3E $E4
    ldh  [rOBP0], a                               ; $481F: $E0 $48
    ld   a, $D0                                   ; $4821: $3E $D0
    ldh  [rOBP1], a                               ; $4823: $E0 $49
ENDC
    xor  a                                        ; $4825: $AF
    ldh  [rSCX], a                                ; $4826: $E0 $43
    ldh  [rSCY], a                                ; $4828: $E0 $42
    ldh  [$FFA0], a                               ; $482A: $E0 $A0
    ldh  [$FFA1], a                               ; $482C: $E0 $A1
    ret                                           ; $482E: $C9


Call_00C_482F:
    ld   a, [$D550]                               ; $482F: $FA $50 $D5
    and  $7F                                      ; $4832: $E6 $7F
    rst  $28                                      ; $4834: $EF

    dw   Jump_000_2000                            ; $4835

    dw   Jump_00C_485D                            ; $4837
    dw   Jump_00C_4867                            ; $4839
    dw   Jump_00C_4872                            ; $483B
    dw   Jump_00C_487D                            ; $483D
    dw   Jump_00C_4888                            ; $483F
    dw   Jump_00C_4892                            ; $4841
    dw   Jump_00C_489C                            ; $4843
    dw   Jump_00C_48A6                            ; $4845
    dw   Jump_00C_48B0                            ; $4847
    dw   Jump_00C_48BA                            ; $4849

    dw   Jump_00C_48C4                            ; $484B

    dw   Jump_00C_48C5                            ; $484D
    dw   Jump_00C_48CF                            ; $484F
    dw   Jump_00C_48D9                            ; $4851
    dw   Jump_00C_48E3                            ; $4853
    dw   Jump_00C_48F4                            ; $4855
    dw   Jump_00C_48FE                            ; $4857
    dw   Jump_00C_4908                            ; $4859
    dw   Jump_00C_4912                            ; $485B

Jump_00C_485D:
    ld   a, [$D555]                               ; $485D: $FA $55 $D5
    rst  $28                                      ; $4860: $EF

    dw   Jump_00C_491C                            ; $4861
    dw   Jump_00C_4925                            ; $4863
    dw   Jump_00C_493A                            ; $4865

Jump_00C_4867:
    ld   a, [$D555]                               ; $4867: $FA $55 $D5
    rst  $28                                      ; $486A: $EF

    dw   Jump_00C_4965                            ; $486B
    dw   Jump_00C_496E                            ; $486D
    dw   Jump_00C_4983                            ; $486F

    ret                                           ; $4871: $C9


Jump_00C_4872:
    ld   a, [$D555]                               ; $4872: $FA $55 $D5
    rst  $28                                      ; $4875: $EF

    dw   Jump_00C_49AE                            ; $4876
    dw   Jump_00C_49B5                            ; $4878

    dw   Jump_00C_49C5                            ; $487A
    ret                                           ; $487C: $C9


Jump_00C_487D:
    ld   a, [$D555]                               ; $487D: $FA $55 $D5
    rst  $28                                      ; $4880: $EF

    dw   Jump_00C_49C6                            ; $4881
    dw   Jump_00C_49CD                            ; $4883

    dw   Jump_00C_49FD                            ; $4885
    ret                                           ; $4887: $C9


Jump_00C_4888:
    ld   a, [$D555]                               ; $4888: $FA $55 $D5
    rst  $28                                      ; $488B: $EF

    dw   Jump_00C_49FE                            ; $488C
    dw   Jump_00C_4A07                            ; $488E
    dw   Jump_00C_4A1C                            ; $4890

Jump_00C_4892:
    ld   a, [$D555]                               ; $4892: $FA $55 $D5

jr_00C_4895:
    rst  $28                                      ; $4895: $EF

    dw   Jump_00C_4A47                            ; $4896
    dw   Jump_00C_4A53                            ; $4898
    dw   Jump_00C_4A65                            ; $489A

Jump_00C_489C:
    ld   a, [$D555]                               ; $489C: $FA $55 $D5
    rst  $28                                      ; $489F: $EF

    dw   Jump_00C_4A9D                            ; $48A0
    dw   Jump_00C_4AA6                            ; $48A2
    dw   Jump_00C_4ABB                            ; $48A4

Jump_00C_48A6:
    ld   a, [$D555]                               ; $48A6: $FA $55 $D5
    rst  $28                                      ; $48A9: $EF

    dw   Jump_00C_4AE6                            ; $48AA
    dw   Jump_00C_4AEC                            ; $48AC

    dw   Jump_00C_4B08                            ; $48AE

Jump_00C_48B0:
    ld   a, [$D555]                               ; $48B0: $FA $55 $D5
    rst  $28                                      ; $48B3: $EF

    dw   Jump_00C_4B09                            ; $48B4
    dw   Jump_00C_4B0F                            ; $48B6

    dw   Jump_00C_4B35                            ; $48B8

Jump_00C_48BA:
    ld   a, [$D555]                               ; $48BA: $FA $55 $D5
    rst  $28                                      ; $48BD: $EF

    dw   Jump_00C_4B36                            ; $48BE
    dw   Jump_00C_4B3C                            ; $48C0

    dw   Jump_00C_4B58                            ; $48C2

Jump_00C_48C4:
    ret                                           ; $48C4: $C9


Jump_00C_48C5:
    ld   a, [$D555]                               ; $48C5: $FA $55 $D5
    rst  $28                                      ; $48C8: $EF

    dw   Jump_00C_4B59                            ; $48C9
    dw   Jump_00C_4B65                            ; $48CB
    dw   Jump_00C_4B77                            ; $48CD

Jump_00C_48CF:
    ld   a, [$D555]                               ; $48CF: $FA $55 $D5
    rst  $28                                      ; $48D2: $EF

    dw   Jump_00C_4BB2                            ; $48D3
    dw   Jump_00C_4BB9                            ; $48D5

    dw   Jump_00C_4BF4                            ; $48D7

Jump_00C_48D9:
    ld   a, [$D555]                               ; $48D9: $FA $55 $D5
    rst  $28                                      ; $48DC: $EF

    dw   Jump_00C_4C11                            ; $48DD
    dw   Jump_00C_4C18                            ; $48DF

    dw   Jump_00C_4C2F                            ; $48E1

Jump_00C_48E3:
    ld   a, [$D55C]                               ; $48E3: $FA $5C $D5
    inc  a                                        ; $48E6: $3C
    ld   [$D55C], a                               ; $48E7: $EA $5C $D5
    ld   a, [$D555]                               ; $48EA: $FA $55 $D5
    rst  $28                                      ; $48ED: $EF

    dw   Jump_00C_4C30                            ; $48EE
    dw   Jump_00C_4C3C                            ; $48F0
    dw   Jump_00C_4C51                            ; $48F2

Jump_00C_48F4:
    ld   a, [$D555]                               ; $48F4: $FA $55 $D5
    rst  $28                                      ; $48F7: $EF

    dw   Jump_00C_4CC1                            ; $48F8
    dw   Jump_00C_4CCA                            ; $48FA
    dw   Jump_00C_4CDF                            ; $48FC

Jump_00C_48FE:
    ld   a, [$D555]                               ; $48FE: $FA $55 $D5
    rst  $28                                      ; $4901: $EF

    dw   Jump_00C_4D0A                            ; $4902
    dw   Jump_00C_4D13                            ; $4904
    dw   Jump_00C_4D28                            ; $4906

Jump_00C_4908:
    ld   a, [$D555]                               ; $4908: $FA $55 $D5
    rst  $28                                      ; $490B: $EF

    dw   Jump_00C_4D53                            ; $490C
    dw   Jump_00C_4D6B                            ; $490E

    dw   Jump_00C_4DA2                            ; $4910

Jump_00C_4912:
    ld   a, [$D555]                               ; $4912: $FA $55 $D5
    rst  $28                                      ; $4915: $EF

    dw   Jump_00C_4DA3                            ; $4916
    dw   Jump_00C_4DBB                            ; $4918

    dw   Jump_00C_4DF8                            ; $491A

Jump_00C_491C:
    call Call_00C_4E0B                            ; $491C: $CD $0B $4E
    ldh  a, [rDIV]                                ; $491F: $F0 $04
    ld   [$D55D], a                               ; $4921: $EA $5D $D5
    ret                                           ; $4924: $C9


Jump_00C_4925:
    ld   a, [$D55D]                               ; $4925: $FA $5D $D5
    dec  a                                        ; $4928: $3D
    jr   nz, jr_00C_4936                          ; $4929: $20 $0B

    call Call_00C_4DF9                            ; $492B: $CD $F9 $4D
    call Call_00C_4E0B                            ; $492E: $CD $0B $4E
    xor  a                                        ; $4931: $AF
    ld   [$D559], a                               ; $4932: $EA $59 $D5
    ret                                           ; $4935: $C9


jr_00C_4936:
    ld   [$D55D], a                               ; $4936: $EA $5D $D5
    ret                                           ; $4939: $C9


Jump_00C_493A:
    ld   a, [$D559]                               ; $493A: $FA $59 $D5
    cp   $04                                      ; $493D: $FE $04
    jr   nc, jr_00C_4946                          ; $493F: $30 $05

    xor  a                                        ; $4941: $AF
    ld   [$D558], a                               ; $4942: $EA $58 $D5
    ret                                           ; $4945: $C9


jr_00C_4946:
    cp   $0E                                      ; $4946: $FE $0E
    jr   nc, jr_00C_4950                          ; $4948: $30 $06

    ld   a, $01                                   ; $494A: $3E $01
    ld   [$D558], a                               ; $494C: $EA $58 $D5
    ret                                           ; $494F: $C9


jr_00C_4950:
    cp   $12                                      ; $4950: $FE $12
    jr   nc, jr_00C_4959                          ; $4952: $30 $05

    xor  a                                        ; $4954: $AF
    ld   [$D558], a                               ; $4955: $EA $58 $D5
    ret                                           ; $4958: $C9


jr_00C_4959:
    call Call_00C_4E02                            ; $4959: $CD $02 $4E
    call Call_00C_4E13                            ; $495C: $CD $13 $4E
    ldh  a, [rDIV]                                ; $495F: $F0 $04
    ld   [$D55D], a                               ; $4961: $EA $5D $D5
    ret                                           ; $4964: $C9


Jump_00C_4965:
    call Call_00C_4E0B                            ; $4965: $CD $0B $4E
    ldh  a, [rDIV]                                ; $4968: $F0 $04
    ld   [$D55D], a                               ; $496A: $EA $5D $D5
    ret                                           ; $496D: $C9


Jump_00C_496E:
    ld   a, [$D55D]                               ; $496E: $FA $5D $D5
    dec  a                                        ; $4971: $3D
    jr   nz, jr_00C_497F                          ; $4972: $20 $0B

    call Call_00C_4DF9                            ; $4974: $CD $F9 $4D
    call Call_00C_4E0B                            ; $4977: $CD $0B $4E
    xor  a                                        ; $497A: $AF
    ld   [$D559], a                               ; $497B: $EA $59 $D5
    ret                                           ; $497E: $C9


jr_00C_497F:
    ld   [$D55D], a                               ; $497F: $EA $5D $D5
    ret                                           ; $4982: $C9


Jump_00C_4983:
    ld   a, [$D559]                               ; $4983: $FA $59 $D5
    cp   $04                                      ; $4986: $FE $04
    jr   nc, jr_00C_498F                          ; $4988: $30 $05

    xor  a                                        ; $498A: $AF
    ld   [$D558], a                               ; $498B: $EA $58 $D5
    ret                                           ; $498E: $C9


jr_00C_498F:
    cp   $0E                                      ; $498F: $FE $0E
    jr   nc, jr_00C_4999                          ; $4991: $30 $06

    ld   a, $01                                   ; $4993: $3E $01
    ld   [$D558], a                               ; $4995: $EA $58 $D5
    ret                                           ; $4998: $C9


jr_00C_4999:
    cp   $12                                      ; $4999: $FE $12
    jr   nc, jr_00C_49A2                          ; $499B: $30 $05

    xor  a                                        ; $499D: $AF
    ld   [$D558], a                               ; $499E: $EA $58 $D5
    ret                                           ; $49A1: $C9


jr_00C_49A2:
    call Call_00C_4E02                            ; $49A2: $CD $02 $4E
    call Call_00C_4E13                            ; $49A5: $CD $13 $4E
    ldh  a, [rDIV]                                ; $49A8: $F0 $04
    ld   [$D55D], a                               ; $49AA: $EA $5D $D5
    ret                                           ; $49AD: $C9


Jump_00C_49AE:
    call Call_00C_4DF9                            ; $49AE: $CD $F9 $4D
    call Call_00C_4E0B                            ; $49B1: $CD $0B $4E
    ret                                           ; $49B4: $C9


Jump_00C_49B5:
    ld   a, [$D559]                               ; $49B5: $FA $59 $D5
    and  $0F                                      ; $49B8: $E6 $0F
    ret  nz                                       ; $49BA: $C0

    ld   a, [$D558]                               ; $49BB: $FA $58 $D5
    inc  a                                        ; $49BE: $3C
    and  $03                                      ; $49BF: $E6 $03
    ld   [$D558], a                               ; $49C1: $EA $58 $D5
    ret                                           ; $49C4: $C9


Jump_00C_49C5:
    ret                                           ; $49C5: $C9


Jump_00C_49C6:
    call Call_00C_4DF9                            ; $49C6: $CD $F9 $4D
    call Call_00C_4E0B                            ; $49C9: $CD $0B $4E
    ret                                           ; $49CC: $C9


Jump_00C_49CD:
    ld   a, [$D559]                               ; $49CD: $FA $59 $D5
    cp   $1C                                      ; $49D0: $FE $1C
    jr   nc, jr_00C_49DA                          ; $49D2: $30 $06

    ld   a, $00                                   ; $49D4: $3E $00
    ld   [$D558], a                               ; $49D6: $EA $58 $D5
    ret                                           ; $49D9: $C9


jr_00C_49DA:
    cp   $24                                      ; $49DA: $FE $24
    jr   nc, jr_00C_49E4                          ; $49DC: $30 $06

    ld   a, $01                                   ; $49DE: $3E $01
    ld   [$D558], a                               ; $49E0: $EA $58 $D5
    ret                                           ; $49E3: $C9


jr_00C_49E4:
    cp   $46                                      ; $49E4: $FE $46
    jr   nc, jr_00C_49EE                          ; $49E6: $30 $06

    ld   a, $02                                   ; $49E8: $3E $02
    ld   [$D558], a                               ; $49EA: $EA $58 $D5
    ret                                           ; $49ED: $C9


jr_00C_49EE:
    cp   $4E                                      ; $49EE: $FE $4E
    jr   nc, jr_00C_49F8                          ; $49F0: $30 $06

    ld   a, $01                                   ; $49F2: $3E $01
    ld   [$D558], a                               ; $49F4: $EA $58 $D5
    ret                                           ; $49F7: $C9


jr_00C_49F8:
    xor  a                                        ; $49F8: $AF
    ld   [$D559], a                               ; $49F9: $EA $59 $D5
    ret                                           ; $49FC: $C9


Jump_00C_49FD:
    ret                                           ; $49FD: $C9


Jump_00C_49FE:
    ldh  a, [rDIV]                                ; $49FE: $F0 $04
    ld   [$D55D], a                               ; $4A00: $EA $5D $D5
    call Call_00C_4E0B                            ; $4A03: $CD $0B $4E
    ret                                           ; $4A06: $C9


Jump_00C_4A07:
    ld   a, [$D55D]                               ; $4A07: $FA $5D $D5
    dec  a                                        ; $4A0A: $3D
    jr   nz, jr_00C_4A18                          ; $4A0B: $20 $0B

    call Call_00C_4DF9                            ; $4A0D: $CD $F9 $4D
    call Call_00C_4E0B                            ; $4A10: $CD $0B $4E
    xor  a                                        ; $4A13: $AF
    ld   [$D559], a                               ; $4A14: $EA $59 $D5
    ret                                           ; $4A17: $C9


jr_00C_4A18:
    ld   [$D55D], a                               ; $4A18: $EA $5D $D5
    ret                                           ; $4A1B: $C9


Jump_00C_4A1C:
    ld   a, [$D559]                               ; $4A1C: $FA $59 $D5
    cp   $04                                      ; $4A1F: $FE $04
    jr   nc, jr_00C_4A28                          ; $4A21: $30 $05

    xor  a                                        ; $4A23: $AF
    ld   [$D558], a                               ; $4A24: $EA $58 $D5
    ret                                           ; $4A27: $C9


jr_00C_4A28:
    cp   $0E                                      ; $4A28: $FE $0E
    jr   nc, jr_00C_4A32                          ; $4A2A: $30 $06

    ld   a, $01                                   ; $4A2C: $3E $01
    ld   [$D558], a                               ; $4A2E: $EA $58 $D5
    ret                                           ; $4A31: $C9


jr_00C_4A32:
    cp   $12                                      ; $4A32: $FE $12
    jr   nc, jr_00C_4A3B                          ; $4A34: $30 $05

    xor  a                                        ; $4A36: $AF
    ld   [$D558], a                               ; $4A37: $EA $58 $D5
    ret                                           ; $4A3A: $C9


jr_00C_4A3B:
    call Call_00C_4E02                            ; $4A3B: $CD $02 $4E
    call Call_00C_4E13                            ; $4A3E: $CD $13 $4E
    ldh  a, [rDIV]                                ; $4A41: $F0 $04
    ld   [$D55D], a                               ; $4A43: $EA $5D $D5
    ret                                           ; $4A46: $C9


Jump_00C_4A47:
    ldh  a, [rDIV]                                ; $4A47: $F0 $04
    ld   [$D55D], a                               ; $4A49: $EA $5D $D5
    call Call_00C_4E0B                            ; $4A4C: $CD $0B $4E
    call Call_00C_4DF9                            ; $4A4F: $CD $F9 $4D
    ret                                           ; $4A52: $C9


Jump_00C_4A53:
    ld   a, [$D55D]                               ; $4A53: $FA $5D $D5
    dec  a                                        ; $4A56: $3D
    jr   nz, jr_00C_4A61                          ; $4A57: $20 $08

    call Call_00C_4E0B                            ; $4A59: $CD $0B $4E
    xor  a                                        ; $4A5C: $AF
    ld   [$D559], a                               ; $4A5D: $EA $59 $D5
    ret                                           ; $4A60: $C9


jr_00C_4A61:
    ld   [$D55D], a                               ; $4A61: $EA $5D $D5
    ret                                           ; $4A64: $C9


Jump_00C_4A65:
    ld   a, [$D559]                               ; $4A65: $FA $59 $D5
    cp   $06                                      ; $4A68: $FE $06
    jr   nc, jr_00C_4A72                          ; $4A6A: $30 $06

    ld   a, $00                                   ; $4A6C: $3E $00
    ld   [$D558], a                               ; $4A6E: $EA $58 $D5
    ret                                           ; $4A71: $C9


jr_00C_4A72:
    cp   $09                                      ; $4A72: $FE $09
    jr   nc, jr_00C_4A7C                          ; $4A74: $30 $06

    ld   a, $01                                   ; $4A76: $3E $01
    ld   [$D558], a                               ; $4A78: $EA $58 $D5
    ret                                           ; $4A7B: $C9


jr_00C_4A7C:
    cp   $0F                                      ; $4A7C: $FE $0F
    jr   nc, jr_00C_4A86                          ; $4A7E: $30 $06

    ld   a, $02                                   ; $4A80: $3E $02
    ld   [$D558], a                               ; $4A82: $EA $58 $D5
    ret                                           ; $4A85: $C9


jr_00C_4A86:
    cp   $12                                      ; $4A86: $FE $12
    jr   nc, jr_00C_4A90                          ; $4A88: $30 $06

    ld   a, $01                                   ; $4A8A: $3E $01
    ld   [$D558], a                               ; $4A8C: $EA $58 $D5
    ret                                           ; $4A8F: $C9


jr_00C_4A90:
    xor  a                                        ; $4A90: $AF
    ld   [$D559], a                               ; $4A91: $EA $59 $D5
    ldh  a, [rDIV]                                ; $4A94: $F0 $04
    ld   [$D55D], a                               ; $4A96: $EA $5D $D5
    call Call_00C_4E13                            ; $4A99: $CD $13 $4E
    ret                                           ; $4A9C: $C9


Jump_00C_4A9D:
    ldh  a, [rDIV]                                ; $4A9D: $F0 $04
    ld   [$D55D], a                               ; $4A9F: $EA $5D $D5
    call Call_00C_4E0B                            ; $4AA2: $CD $0B $4E
    ret                                           ; $4AA5: $C9


Jump_00C_4AA6:
    ld   a, [$D55D]                               ; $4AA6: $FA $5D $D5
    dec  a                                        ; $4AA9: $3D
    jr   nz, jr_00C_4AB7                          ; $4AAA: $20 $0B

    call Call_00C_4DF9                            ; $4AAC: $CD $F9 $4D
    call Call_00C_4E0B                            ; $4AAF: $CD $0B $4E
    xor  a                                        ; $4AB2: $AF
    ld   [$D559], a                               ; $4AB3: $EA $59 $D5
    ret                                           ; $4AB6: $C9


jr_00C_4AB7:
    ld   [$D55D], a                               ; $4AB7: $EA $5D $D5
    ret                                           ; $4ABA: $C9


Jump_00C_4ABB:
    ld   a, [$D559]                               ; $4ABB: $FA $59 $D5
    cp   $04                                      ; $4ABE: $FE $04
    jr   nc, jr_00C_4AC7                          ; $4AC0: $30 $05

    xor  a                                        ; $4AC2: $AF
    ld   [$D558], a                               ; $4AC3: $EA $58 $D5
    ret                                           ; $4AC6: $C9


jr_00C_4AC7:
    cp   $0E                                      ; $4AC7: $FE $0E
    jr   nc, jr_00C_4AD1                          ; $4AC9: $30 $06

    ld   a, $01                                   ; $4ACB: $3E $01
    ld   [$D558], a                               ; $4ACD: $EA $58 $D5
    ret                                           ; $4AD0: $C9


jr_00C_4AD1:
    cp   $12                                      ; $4AD1: $FE $12
    jr   nc, jr_00C_4ADA                          ; $4AD3: $30 $05

    xor  a                                        ; $4AD5: $AF
    ld   [$D558], a                               ; $4AD6: $EA $58 $D5
    ret                                           ; $4AD9: $C9


jr_00C_4ADA:
    call Call_00C_4E02                            ; $4ADA: $CD $02 $4E
    call Call_00C_4E13                            ; $4ADD: $CD $13 $4E
    ldh  a, [rDIV]                                ; $4AE0: $F0 $04
    ld   [$D55D], a                               ; $4AE2: $EA $5D $D5
    ret                                           ; $4AE5: $C9


Jump_00C_4AE6:
    call Call_00C_4E0B                            ; $4AE6: $CD $0B $4E
    call Call_00C_4DF9                            ; $4AE9: $CD $F9 $4D

Jump_00C_4AEC:
    ld   a, [$D559]                               ; $4AEC: $FA $59 $D5
    cp   $1E                                      ; $4AEF: $FE $1E
    jr   nc, jr_00C_4AF9                          ; $4AF1: $30 $06

    ld   a, $00                                   ; $4AF3: $3E $00
    ld   [$D558], a                               ; $4AF5: $EA $58 $D5
    ret                                           ; $4AF8: $C9


jr_00C_4AF9:
    cp   $36                                      ; $4AF9: $FE $36
    jr   nc, jr_00C_4B03                          ; $4AFB: $30 $06

    ld   a, $01                                   ; $4AFD: $3E $01
    ld   [$D558], a                               ; $4AFF: $EA $58 $D5
    ret                                           ; $4B02: $C9


jr_00C_4B03:
    xor  a                                        ; $4B03: $AF
    ld   [$D559], a                               ; $4B04: $EA $59 $D5
    ret                                           ; $4B07: $C9


Jump_00C_4B08:
    ret                                           ; $4B08: $C9


Jump_00C_4B09:
    call Call_00C_4E0B                            ; $4B09: $CD $0B $4E
    call Call_00C_4DF9                            ; $4B0C: $CD $F9 $4D

Jump_00C_4B0F:
    ld   a, [$D559]                               ; $4B0F: $FA $59 $D5
    cp   $18                                      ; $4B12: $FE $18
    jr   nc, jr_00C_4B1C                          ; $4B14: $30 $06

    ld   a, $00                                   ; $4B16: $3E $00
    ld   [$D558], a                               ; $4B18: $EA $58 $D5
    ret                                           ; $4B1B: $C9


jr_00C_4B1C:
    cp   $30                                      ; $4B1C: $FE $30
    jr   nc, jr_00C_4B26                          ; $4B1E: $30 $06

    ld   a, $01                                   ; $4B20: $3E $01
    ld   [$D558], a                               ; $4B22: $EA $58 $D5
    ret                                           ; $4B25: $C9


jr_00C_4B26:
    cp   $48                                      ; $4B26: $FE $48
    jr   nc, jr_00C_4B30                          ; $4B28: $30 $06

    ld   a, $02                                   ; $4B2A: $3E $02
    ld   [$D558], a                               ; $4B2C: $EA $58 $D5
    ret                                           ; $4B2F: $C9


jr_00C_4B30:
    xor  a                                        ; $4B30: $AF
    ld   [$D559], a                               ; $4B31: $EA $59 $D5
    ret                                           ; $4B34: $C9


Jump_00C_4B35:
    ret                                           ; $4B35: $C9


Jump_00C_4B36:
    call Call_00C_4E0B                            ; $4B36: $CD $0B $4E
    call Call_00C_4DF9                            ; $4B39: $CD $F9 $4D

Jump_00C_4B3C:
    ld   a, [$D559]                               ; $4B3C: $FA $59 $D5
    cp   $1A                                      ; $4B3F: $FE $1A
    jr   nc, jr_00C_4B49                          ; $4B41: $30 $06

    ld   a, $00                                   ; $4B43: $3E $00
    ld   [$D558], a                               ; $4B45: $EA $58 $D5
    ret                                           ; $4B48: $C9


jr_00C_4B49:
    cp   $3A                                      ; $4B49: $FE $3A
    jr   nc, jr_00C_4B53                          ; $4B4B: $30 $06

    ld   a, $01                                   ; $4B4D: $3E $01
    ld   [$D558], a                               ; $4B4F: $EA $58 $D5
    ret                                           ; $4B52: $C9


jr_00C_4B53:
    xor  a                                        ; $4B53: $AF
    ld   [$D559], a                               ; $4B54: $EA $59 $D5
    ret                                           ; $4B57: $C9


Jump_00C_4B58:
    ret                                           ; $4B58: $C9


Jump_00C_4B59:
    ldh  a, [rDIV]                                ; $4B59: $F0 $04
    ld   [$D55D], a                               ; $4B5B: $EA $5D $D5
    call Call_00C_4E0B                            ; $4B5E: $CD $0B $4E
    call Call_00C_4DF9                            ; $4B61: $CD $F9 $4D
    ret                                           ; $4B64: $C9


Jump_00C_4B65:
    ld   a, [$D55D]                               ; $4B65: $FA $5D $D5
    dec  a                                        ; $4B68: $3D
    jr   nz, jr_00C_4B73                          ; $4B69: $20 $08

    call Call_00C_4E0B                            ; $4B6B: $CD $0B $4E
    xor  a                                        ; $4B6E: $AF
    ld   [$D559], a                               ; $4B6F: $EA $59 $D5
    ret                                           ; $4B72: $C9


jr_00C_4B73:
    ld   [$D55D], a                               ; $4B73: $EA $5D $D5
    ret                                           ; $4B76: $C9


Jump_00C_4B77:
    ld   a, [$D559]                               ; $4B77: $FA $59 $D5
    cp   $06                                      ; $4B7A: $FE $06
    jr   nc, jr_00C_4B84                          ; $4B7C: $30 $06

    ld   a, $00                                   ; $4B7E: $3E $00
    ld   [$D558], a                               ; $4B80: $EA $58 $D5
    ret                                           ; $4B83: $C9


jr_00C_4B84:
    cp   $09                                      ; $4B84: $FE $09
    jr   nc, jr_00C_4B8E                          ; $4B86: $30 $06

    ld   a, $01                                   ; $4B88: $3E $01
    ld   [$D558], a                               ; $4B8A: $EA $58 $D5
    ret                                           ; $4B8D: $C9


jr_00C_4B8E:
    cp   $0F                                      ; $4B8E: $FE $0F
    jr   nc, jr_00C_4B98                          ; $4B90: $30 $06

    ld   a, $02                                   ; $4B92: $3E $02
    ld   [$D558], a                               ; $4B94: $EA $58 $D5
    ret                                           ; $4B97: $C9


jr_00C_4B98:
    cp   $12                                      ; $4B98: $FE $12
    jr   nc, jr_00C_4BA2                          ; $4B9A: $30 $06

    ld   a, $01                                   ; $4B9C: $3E $01
    ld   [$D558], a                               ; $4B9E: $EA $58 $D5
    ret                                           ; $4BA1: $C9


jr_00C_4BA2:
    xor  a                                        ; $4BA2: $AF
    ld   [$D559], a                               ; $4BA3: $EA $59 $D5
    ld   [$D558], a                               ; $4BA6: $EA $58 $D5
    ldh  a, [rDIV]                                ; $4BA9: $F0 $04
    ld   [$D55D], a                               ; $4BAB: $EA $5D $D5
    call Call_00C_4E13                            ; $4BAE: $CD $13 $4E
    ret                                           ; $4BB1: $C9


Jump_00C_4BB2:
    call Call_00C_4E0B                            ; $4BB2: $CD $0B $4E
    call Call_00C_4DF9                            ; $4BB5: $CD $F9 $4D
    ret                                           ; $4BB8: $C9


Jump_00C_4BB9:
    ld   a, [$D559]                               ; $4BB9: $FA $59 $D5
    and  $03                                      ; $4BBC: $E6 $03
    jr   nz, jr_00C_4BE1                          ; $4BBE: $20 $21

    ld   a, [$D55D]                               ; $4BC0: $FA $5D $D5
    cp   $1B                                      ; $4BC3: $FE $1B
    jr   z, jr_00C_4BCD                           ; $4BC5: $28 $06

    inc  a                                        ; $4BC7: $3C
    ld   [$D55D], a                               ; $4BC8: $EA $5D $D5
    jr   jr_00C_4BD1                              ; $4BCB: $18 $04

jr_00C_4BCD:
    xor  a                                        ; $4BCD: $AF
    ld   [$D55D], a                               ; $4BCE: $EA $5D $D5

jr_00C_4BD1:
    ld   hl, Data_00C_4BF5                        ; $4BD1: $21 $F5 $4B
    ld   b, $00                                   ; $4BD4: $06 $00
    ld   c, a                                     ; $4BD6: $4F
    add  hl, bc                                   ; $4BD7: $09
    ld   a, [hl]                                  ; $4BD8: $7E
    ld   b, a                                     ; $4BD9: $47
    ld   a, [$D553]                               ; $4BDA: $FA $53 $D5
    add  b                                        ; $4BDD: $80
    ld   [$D553], a                               ; $4BDE: $EA $53 $D5

jr_00C_4BE1:
    ld   a, [$D559]                               ; $4BE1: $FA $59 $D5
    cp   $10                                      ; $4BE4: $FE $10
    ret  nz                                       ; $4BE6: $C0

    xor  a                                        ; $4BE7: $AF
    ld   [$D559], a                               ; $4BE8: $EA $59 $D5
    ld   a, [$D558]                               ; $4BEB: $FA $58 $D5
    xor  $01                                      ; $4BEE: $EE $01
    ld   [$D558], a                               ; $4BF0: $EA $58 $D5
    ret                                           ; $4BF3: $C9


Jump_00C_4BF4:
    ret                                           ; $4BF4: $C9


Data_00C_4BF5:
    DB   $02, $02, $01, $01, $01, $00, $00, $00, $00, $FF, $FF, $FF, $FE, $FE, $FE, $FE
    DB   $FF, $FF, $FF, $00, $00, $00, $00, $01, $01, $01, $02, $02

Jump_00C_4C11:
    call Call_00C_4E0B                            ; $4C11: $CD $0B $4E
    call Call_00C_4DF9                            ; $4C14: $CD $F9 $4D
    ret                                           ; $4C17: $C9


Jump_00C_4C18:
    ld   a, [$D559]                               ; $4C18: $FA $59 $D5
    bit  1, a                                     ; $4C1B: $CB $4F
    ret  z                                        ; $4C1D: $C8

    ld   a, [$D558]                               ; $4C1E: $FA $58 $D5
    cp   $0F                                      ; $4C21: $FE $0F
    jr   z, jr_00C_4C2A                           ; $4C23: $28 $05

    inc  a                                        ; $4C25: $3C
    ld   [$D558], a                               ; $4C26: $EA $58 $D5
    ret                                           ; $4C29: $C9


jr_00C_4C2A:
    xor  a                                        ; $4C2A: $AF
    ld   [$D558], a                               ; $4C2B: $EA $58 $D5
    ret                                           ; $4C2E: $C9


Jump_00C_4C2F:
    ret                                           ; $4C2F: $C9


Jump_00C_4C30:
    ldh  a, [rDIV]                                ; $4C30: $F0 $04
    ld   [$D55D], a                               ; $4C32: $EA $5D $D5
    call Call_00C_4E0B                            ; $4C35: $CD $0B $4E
    call Call_00C_4DF9                            ; $4C38: $CD $F9 $4D
    ret                                           ; $4C3B: $C9


Jump_00C_4C3C:
    call Call_00C_4C99                            ; $4C3C: $CD $99 $4C
    ld   a, [$D55D]                               ; $4C3F: $FA $5D $D5
    dec  a                                        ; $4C42: $3D
    jr   nz, jr_00C_4C4D                          ; $4C43: $20 $08

    call Call_00C_4E0B                            ; $4C45: $CD $0B $4E
    xor  a                                        ; $4C48: $AF
    ld   [$D559], a                               ; $4C49: $EA $59 $D5
    ret                                           ; $4C4C: $C9


jr_00C_4C4D:
    ld   [$D55D], a                               ; $4C4D: $EA $5D $D5
    ret                                           ; $4C50: $C9


Jump_00C_4C51:
    call Call_00C_4C99                            ; $4C51: $CD $99 $4C
    ld   a, [$D559]                               ; $4C54: $FA $59 $D5
    cp   $04                                      ; $4C57: $FE $04
    jr   nc, jr_00C_4C61                          ; $4C59: $30 $06

    ld   a, $01                                   ; $4C5B: $3E $01
    ld   [$D558], a                               ; $4C5D: $EA $58 $D5
    ret                                           ; $4C60: $C9


jr_00C_4C61:
    cp   $0E                                      ; $4C61: $FE $0E
    jr   nc, jr_00C_4C6B                          ; $4C63: $30 $06

    ld   a, $02                                   ; $4C65: $3E $02
    ld   [$D558], a                               ; $4C67: $EA $58 $D5
    ret                                           ; $4C6A: $C9


jr_00C_4C6B:
    cp   $12                                      ; $4C6B: $FE $12
    jr   nc, jr_00C_4C75                          ; $4C6D: $30 $06

    ld   a, $01                                   ; $4C6F: $3E $01
    ld   [$D558], a                               ; $4C71: $EA $58 $D5
    ret                                           ; $4C74: $C9


jr_00C_4C75:
    cp   $1C                                      ; $4C75: $FE $1C
    jr   nc, jr_00C_4C7F                          ; $4C77: $30 $06

    ld   a, $02                                   ; $4C79: $3E $02
    ld   [$D558], a                               ; $4C7B: $EA $58 $D5
    ret                                           ; $4C7E: $C9


jr_00C_4C7F:
    cp   $20                                      ; $4C7F: $FE $20
    jr   nc, jr_00C_4C89                          ; $4C81: $30 $06

    ld   a, $01                                   ; $4C83: $3E $01
    ld   [$D558], a                               ; $4C85: $EA $58 $D5
    ret                                           ; $4C88: $C9


jr_00C_4C89:
    xor  a                                        ; $4C89: $AF
    ld   [$D559], a                               ; $4C8A: $EA $59 $D5
    ld   [$D558], a                               ; $4C8D: $EA $58 $D5
    ldh  a, [rDIV]                                ; $4C90: $F0 $04
    ld   [$D55D], a                               ; $4C92: $EA $5D $D5
    call Call_00C_4E13                            ; $4C95: $CD $13 $4E
    ret                                           ; $4C98: $C9


Call_00C_4C99:
    ld   a, [$D55C]                               ; $4C99: $FA $5C $D5
    and  $03                                      ; $4C9C: $E6 $03
    ret  nz                                       ; $4C9E: $C0

    ld   a, [$D55B]                               ; $4C9F: $FA $5B $D5
    cp   $1B                                      ; $4CA2: $FE $1B
    jr   z, jr_00C_4CAC                           ; $4CA4: $28 $06

    inc  a                                        ; $4CA6: $3C
    ld   [$D55B], a                               ; $4CA7: $EA $5B $D5
    jr   jr_00C_4CB0                              ; $4CAA: $18 $04

jr_00C_4CAC:
    xor  a                                        ; $4CAC: $AF
    ld   [$D55B], a                               ; $4CAD: $EA $5B $D5

jr_00C_4CB0:
    ld   hl, Data_00C_4BF5                        ; $4CB0: $21 $F5 $4B
    ld   b, $00                                   ; $4CB3: $06 $00
    ld   c, a                                     ; $4CB5: $4F
    add  hl, bc                                   ; $4CB6: $09
    ld   a, [hl]                                  ; $4CB7: $7E
    ld   b, a                                     ; $4CB8: $47
    ld   a, [$D553]                               ; $4CB9: $FA $53 $D5
    add  b                                        ; $4CBC: $80
    ld   [$D553], a                               ; $4CBD: $EA $53 $D5
    ret                                           ; $4CC0: $C9


Jump_00C_4CC1:
    ldh  a, [rDIV]                                ; $4CC1: $F0 $04
    ld   [$D55D], a                               ; $4CC3: $EA $5D $D5
    call Call_00C_4E0B                            ; $4CC6: $CD $0B $4E
    ret                                           ; $4CC9: $C9


Jump_00C_4CCA:
    ld   a, [$D55D]                               ; $4CCA: $FA $5D $D5
    dec  a                                        ; $4CCD: $3D
    jr   nz, jr_00C_4CDB                          ; $4CCE: $20 $0B

    call Call_00C_4DF9                            ; $4CD0: $CD $F9 $4D
    call Call_00C_4E0B                            ; $4CD3: $CD $0B $4E
    xor  a                                        ; $4CD6: $AF
    ld   [$D559], a                               ; $4CD7: $EA $59 $D5
    ret                                           ; $4CDA: $C9


jr_00C_4CDB:
    ld   [$D55D], a                               ; $4CDB: $EA $5D $D5
    ret                                           ; $4CDE: $C9


Jump_00C_4CDF:
    ld   a, [$D559]                               ; $4CDF: $FA $59 $D5
    cp   $04                                      ; $4CE2: $FE $04
    jr   nc, jr_00C_4CEB                          ; $4CE4: $30 $05

    xor  a                                        ; $4CE6: $AF
    ld   [$D558], a                               ; $4CE7: $EA $58 $D5
    ret                                           ; $4CEA: $C9


jr_00C_4CEB:
    cp   $0E                                      ; $4CEB: $FE $0E
    jr   nc, jr_00C_4CF5                          ; $4CED: $30 $06

    ld   a, $01                                   ; $4CEF: $3E $01
    ld   [$D558], a                               ; $4CF1: $EA $58 $D5
    ret                                           ; $4CF4: $C9


jr_00C_4CF5:
    cp   $12                                      ; $4CF5: $FE $12
    jr   nc, jr_00C_4CFE                          ; $4CF7: $30 $05

    xor  a                                        ; $4CF9: $AF
    ld   [$D558], a                               ; $4CFA: $EA $58 $D5
    ret                                           ; $4CFD: $C9


jr_00C_4CFE:
    call Call_00C_4E02                            ; $4CFE: $CD $02 $4E
    call Call_00C_4E13                            ; $4D01: $CD $13 $4E
    ldh  a, [rDIV]                                ; $4D04: $F0 $04
    ld   [$D55D], a                               ; $4D06: $EA $5D $D5
    ret                                           ; $4D09: $C9


Jump_00C_4D0A:
    ldh  a, [rDIV]                                ; $4D0A: $F0 $04
    ld   [$D55D], a                               ; $4D0C: $EA $5D $D5
    call Call_00C_4E0B                            ; $4D0F: $CD $0B $4E
    ret                                           ; $4D12: $C9


Jump_00C_4D13:
    ld   a, [$D55D]                               ; $4D13: $FA $5D $D5
    dec  a                                        ; $4D16: $3D
    jr   nz, jr_00C_4D24                          ; $4D17: $20 $0B

    call Call_00C_4DF9                            ; $4D19: $CD $F9 $4D
    call Call_00C_4E0B                            ; $4D1C: $CD $0B $4E
    xor  a                                        ; $4D1F: $AF
    ld   [$D559], a                               ; $4D20: $EA $59 $D5
    ret                                           ; $4D23: $C9


jr_00C_4D24:
    ld   [$D55D], a                               ; $4D24: $EA $5D $D5
    ret                                           ; $4D27: $C9


Jump_00C_4D28:
    ld   a, [$D559]                               ; $4D28: $FA $59 $D5
    cp   $02                                      ; $4D2B: $FE $02
    jr   nc, jr_00C_4D34                          ; $4D2D: $30 $05

    xor  a                                        ; $4D2F: $AF
    ld   [$D558], a                               ; $4D30: $EA $58 $D5
    ret                                           ; $4D33: $C9


jr_00C_4D34:
    cp   $0C                                      ; $4D34: $FE $0C
    jr   nc, jr_00C_4D3E                          ; $4D36: $30 $06

    ld   a, $01                                   ; $4D38: $3E $01
    ld   [$D558], a                               ; $4D3A: $EA $58 $D5
    ret                                           ; $4D3D: $C9


jr_00C_4D3E:
    cp   $10                                      ; $4D3E: $FE $10
    jr   nc, jr_00C_4D47                          ; $4D40: $30 $05

    xor  a                                        ; $4D42: $AF
    ld   [$D558], a                               ; $4D43: $EA $58 $D5
    ret                                           ; $4D46: $C9


jr_00C_4D47:
    call Call_00C_4E02                            ; $4D47: $CD $02 $4E
    call Call_00C_4E13                            ; $4D4A: $CD $13 $4E
    ldh  a, [rDIV]                                ; $4D4D: $F0 $04
    ld   [$D55D], a                               ; $4D4F: $EA $5D $D5
    ret                                           ; $4D52: $C9


Jump_00C_4D53:
    ld   a, [$D667]                               ; $4D53: $FA $67 $D6
    and  $01                                      ; $4D56: $E6 $01
    jr   z, jr_00C_4D64                           ; $4D58: $28 $0A

    ld   a, $88                                   ; $4D5A: $3E $88
    ld   [$D552], a                               ; $4D5C: $EA $52 $D5
    ld   a, $C0                                   ; $4D5F: $3E $C0
    ld   [$D553], a                               ; $4D61: $EA $53 $D5

jr_00C_4D64:
    call Call_00C_4E0B                            ; $4D64: $CD $0B $4E
    call Call_00C_4DF9                            ; $4D67: $CD $F9 $4D
    ret                                           ; $4D6A: $C9


Jump_00C_4D6B:
    ld   a, [$D553]                               ; $4D6B: $FA $53 $D5
    and  a                                        ; $4D6E: $A7
    jr   z, jr_00C_4D76                           ; $4D6F: $28 $05

    dec  a                                        ; $4D71: $3D
    ld   [$D553], a                               ; $4D72: $EA $53 $D5
    ret                                           ; $4D75: $C9


jr_00C_4D76:
    ld   a, $A0                                   ; $4D76: $3E $A0
    ld   [$D553], a                               ; $4D78: $EA $53 $D5
    ldh  a, [rDIV]                                ; $4D7B: $F0 $04
    and  $03                                      ; $4D7D: $E6 $03
    and  a                                        ; $4D7F: $A7
    jr   nz, jr_00C_4D88                          ; $4D80: $20 $06

    ld   a, $58                                   ; $4D82: $3E $58
    ld   [$D552], a                               ; $4D84: $EA $52 $D5
    ret                                           ; $4D87: $C9


jr_00C_4D88:
    cp   $01                                      ; $4D88: $FE $01
    jr   nz, jr_00C_4D92                          ; $4D8A: $20 $06

    ld   a, $68                                   ; $4D8C: $3E $68
    ld   [$D552], a                               ; $4D8E: $EA $52 $D5
    ret                                           ; $4D91: $C9


jr_00C_4D92:
    cp   $02                                      ; $4D92: $FE $02
    jr   nz, jr_00C_4D9C                          ; $4D94: $20 $06

    ld   a, $78                                   ; $4D96: $3E $78
    ld   [$D552], a                               ; $4D98: $EA $52 $D5
    ret                                           ; $4D9B: $C9


jr_00C_4D9C:
    ld   a, $88                                   ; $4D9C: $3E $88
    ld   [$D552], a                               ; $4D9E: $EA $52 $D5
    ret                                           ; $4DA1: $C9


Jump_00C_4DA2:
    ret                                           ; $4DA2: $C9


Jump_00C_4DA3:
    ld   a, [$D667]                               ; $4DA3: $FA $67 $D6
    and  $01                                      ; $4DA6: $E6 $01
    jr   z, jr_00C_4DB4                           ; $4DA8: $28 $0A

    ld   a, $50                                   ; $4DAA: $3E $50
    ld   [$D552], a                               ; $4DAC: $EA $52 $D5
    ld   a, $D0                                   ; $4DAF: $3E $D0
    ld   [$D553], a                               ; $4DB1: $EA $53 $D5

jr_00C_4DB4:
    call Call_00C_4E0B                            ; $4DB4: $CD $0B $4E
    call Call_00C_4DF9                            ; $4DB7: $CD $F9 $4D
    ret                                           ; $4DBA: $C9


Jump_00C_4DBB:
    ld   a, [$D559]                               ; $4DBB: $FA $59 $D5
    and  $01                                      ; $4DBE: $E6 $01
    ret  nz                                       ; $4DC0: $C0

    ld   a, [$D553]                               ; $4DC1: $FA $53 $D5
    and  a                                        ; $4DC4: $A7
    jr   z, jr_00C_4DCC                           ; $4DC5: $28 $05

    dec  a                                        ; $4DC7: $3D
    ld   [$D553], a                               ; $4DC8: $EA $53 $D5
    ret                                           ; $4DCB: $C9


jr_00C_4DCC:
    ld   a, $A0                                   ; $4DCC: $3E $A0
    ld   [$D553], a                               ; $4DCE: $EA $53 $D5
    ldh  a, [rDIV]                                ; $4DD1: $F0 $04
    and  $03                                      ; $4DD3: $E6 $03
    and  a                                        ; $4DD5: $A7
    jr   nz, jr_00C_4DDE                          ; $4DD6: $20 $06

    ld   a, $50                                   ; $4DD8: $3E $50
    ld   [$D552], a                               ; $4DDA: $EA $52 $D5
    ret                                           ; $4DDD: $C9


jr_00C_4DDE:
    cp   $01                                      ; $4DDE: $FE $01
    jr   nz, jr_00C_4DE8                          ; $4DE0: $20 $06

    ld   a, $60                                   ; $4DE2: $3E $60
    ld   [$D552], a                               ; $4DE4: $EA $52 $D5
    ret                                           ; $4DE7: $C9


jr_00C_4DE8:
    cp   $02                                      ; $4DE8: $FE $02
    jr   nz, jr_00C_4DF2                          ; $4DEA: $20 $06

    ld   a, $70                                   ; $4DEC: $3E $70
    ld   [$D552], a                               ; $4DEE: $EA $52 $D5
    ret                                           ; $4DF1: $C9


jr_00C_4DF2:
    ld   a, $80                                   ; $4DF2: $3E $80
    ld   [$D552], a                               ; $4DF4: $EA $52 $D5
    ret                                           ; $4DF7: $C9


Jump_00C_4DF8:
    ret                                           ; $4DF8: $C9


Call_00C_4DF9:
    ld   a, [$D550]                               ; $4DF9: $FA $50 $D5
    or   $80                                      ; $4DFC: $F6 $80
    ld   [$D550], a                               ; $4DFE: $EA $50 $D5
    ret                                           ; $4E01: $C9


Call_00C_4E02:
    ld   a, [$D550]                               ; $4E02: $FA $50 $D5
    and  $7F                                      ; $4E05: $E6 $7F
    ld   [$D550], a                               ; $4E07: $EA $50 $D5
    ret                                           ; $4E0A: $C9


Call_00C_4E0B:
    ld   a, [$D555]                               ; $4E0B: $FA $55 $D5
    inc  a                                        ; $4E0E: $3C
    ld   [$D555], a                               ; $4E0F: $EA $55 $D5
    ret                                           ; $4E12: $C9


Call_00C_4E13:
    ld   a, [$D555]                               ; $4E13: $FA $55 $D5
    dec  a                                        ; $4E16: $3D
    ld   [$D555], a                               ; $4E17: $EA $55 $D5
    ret                                           ; $4E1A: $C9


    xor  a                                        ; $4E1B: $AF
    ld   [$D550], a                               ; $4E1C: $EA $50 $D5
    ld   [$D551], a                               ; $4E1F: $EA $51 $D5
    ld   [$D552], a                               ; $4E22: $EA $52 $D5
    ld   [$D553], a                               ; $4E25: $EA $53 $D5
    ld   [$D554], a                               ; $4E28: $EA $54 $D5
    ld   [$D555], a                               ; $4E2B: $EA $55 $D5
    ld   [$D556], a                               ; $4E2E: $EA $56 $D5
    ld   [$D557], a                               ; $4E31: $EA $57 $D5
    ld   [$D558], a                               ; $4E34: $EA $58 $D5
    ld   [$D559], a                               ; $4E37: $EA $59 $D5
    ld   [$D55A], a                               ; $4E3A: $EA $5A $D5
    ld   [$D55B], a                               ; $4E3D: $EA $5B $D5
    ld   [$D55C], a                               ; $4E40: $EA $5C $D5
    ld   [$D55D], a                               ; $4E43: $EA $5D $D5
    ld   [$D55E], a                               ; $4E46: $EA $5E $D5
    ld   [$D55F], a                               ; $4E49: $EA $5F $D5
    ld   a, [$D662]                               ; $4E4C: $FA $62 $D6
    dec  a                                        ; $4E4F: $3D
    ld   [$D662], a                               ; $4E50: $EA $62 $D6
    ld   a, [$D666]                               ; $4E53: $FA $66 $D6
    xor  $FF                                      ; $4E56: $EE $FF
    ld   b, a                                     ; $4E58: $47
    ld   a, [$D664]                               ; $4E59: $FA $64 $D6
    and  b                                        ; $4E5C: $A0
    ld   [$D664], a                               ; $4E5D: $EA $64 $D6
    ret                                           ; $4E60: $C9


Call_00C_4E61:
    ld   a, BANK(Tilemap_05_4DA6)                 ; $4E61: $3E $05
    assert_far_copy_bank Tilemap_05_4DA6
    ld   [$D532], a                               ; $4E63: $EA $32 $D5
    ld   hl, Tilemap_05_4DA6                      ; $4E66: $21 $A6 $4D
    ld   bc, $9C00                                ; $4E69: $01 $00 $9C
    ld   de, $0100                                ; $4E6C: $11 $00 $01
    call Call_00C_6499                            ; $4E6F: $CD $99 $64
    ld   a, [$CFD3]                               ; $4E72: $FA $D3 $CF
    and  a                                        ; $4E75: $A7
    jr   z, jr_00C_4E85                           ; $4E76: $28 $0D

    ld   hl, $9CEC                                ; $4E78: $21 $EC $9C
    ld   a, $7F                                   ; $4E7B: $3E $7F
    ld   [hl+], a                                 ; $4E7D: $22
    ld   [hl+], a                                 ; $4E7E: $22
    ld   [hl+], a                                 ; $4E7F: $22
    ld   [hl+], a                                 ; $4E80: $22
    ld   [hl+], a                                 ; $4E81: $22
    ld   [hl+], a                                 ; $4E82: $22
    ld   [hl+], a                                 ; $4E83: $22
    ld   [hl], a                                  ; $4E84: $77

jr_00C_4E85:
    xor  a                                        ; $4E85: $AF
    ld   [$D510], a                               ; $4E86: $EA $10 $D5
    ld   [$D511], a                               ; $4E89: $EA $11 $D5
    ld   [$D514], a                               ; $4E8C: $EA $14 $D5
    ld   [$D515], a                               ; $4E8F: $EA $15 $D5
    ld   [$D768], a                               ; $4E92: $EA $68 $D7
    ld   [$D769], a                               ; $4E95: $EA $69 $D7
    ld   [$D76A], a                               ; $4E98: $EA $6A $D7
    ld   [$D76B], a                               ; $4E9B: $EA $6B $D7
    ld   [$D76C], a                               ; $4E9E: $EA $6C $D7
    ld   [$D780], a                               ; $4EA1: $EA $80 $D7
    ld   [$D2B6], a                               ; $4EA4: $EA $B6 $D2
    ld   [$D793], a                               ; $4EA7: $EA $93 $D7
    ld   [$D540], a                               ; $4EAA: $EA $40 $D5
    ld   [$D79D], a                               ; $4EAD: $EA $9D $D7
    ld   [$D79B], a                               ; $4EB0: $EA $9B $D7
    ld   a, $95                                   ; $4EB3: $3E $95
    ld   [$D772], a                               ; $4EB5: $EA $72 $D7
    xor  a                                        ; $4EB8: $AF
    ld   [$D773], a                               ; $4EB9: $EA $73 $D7
    ld   [$D777], a                               ; $4EBC: $EA $77 $D7
    ld   [$D774], a                               ; $4EBF: $EA $74 $D7
    ld   [$D770], a                               ; $4EC2: $EA $70 $D7
    ld   [$D771], a                               ; $4EC5: $EA $71 $D7
    ld   [$D772], a                               ; $4EC8: $EA $72 $D7
    ld   [$D773], a                               ; $4ECB: $EA $73 $D7
    ld   [$D76D], a                               ; $4ECE: $EA $6D $D7
    ld   [$D776], a                               ; $4ED1: $EA $76 $D7
    ld   a, [$D2B7]                               ; $4ED4: $FA $B7 $D2
    and  a                                        ; $4ED7: $A7
    jr   z, jr_00C_4F30                           ; $4ED8: $28 $56

    ld   a, $A0                                   ; $4EDA: $3E $A0
    ld   [$D510], a                               ; $4EDC: $EA $10 $D5
    call Call_00C_6E89                            ; $4EDF: $CD $89 $6E
    ld   a, [$CF51]                               ; $4EE2: $FA $51 $CF
    and  a                                        ; $4EE5: $A7
    jr   z, jr_00C_4F06                           ; $4EE6: $28 $1E

    cp   $01                                      ; $4EE8: $FE $01
    jr   z, jr_00C_4F0C                           ; $4EEA: $28 $20

    cp   $02                                      ; $4EEC: $FE $02
    jr   z, jr_00C_4F12                           ; $4EEE: $28 $22

    cp   $03                                      ; $4EF0: $FE $03
    jr   z, jr_00C_4F18                           ; $4EF2: $28 $24

    cp   $04                                      ; $4EF4: $FE $04
    jr   z, jr_00C_4F1E                           ; $4EF6: $28 $26

    cp   $05                                      ; $4EF8: $FE $05
    jr   z, jr_00C_4F24                           ; $4EFA: $28 $28

    cp   $06                                      ; $4EFC: $FE $06
    jr   z, jr_00C_4F2A                           ; $4EFE: $28 $2A

    ld   a, $FD                                   ; $4F00: $3E $FD
    ld   [$D767], a                               ; $4F02: $EA $67 $D7
    ret                                           ; $4F05: $C9


jr_00C_4F06:
    ld   a, $03                                   ; $4F06: $3E $03
    ld   [$D767], a                               ; $4F08: $EA $67 $D7
    ret                                           ; $4F0B: $C9


jr_00C_4F0C:
    ld   a, $13                                   ; $4F0C: $3E $13
    ld   [$D767], a                               ; $4F0E: $EA $67 $D7
    ret                                           ; $4F11: $C9


jr_00C_4F12:
    ld   a, $23                                   ; $4F12: $3E $23
    ld   [$D767], a                               ; $4F14: $EA $67 $D7
    ret                                           ; $4F17: $C9


jr_00C_4F18:
    ld   a, $33                                   ; $4F18: $3E $33
    ld   [$D767], a                               ; $4F1A: $EA $67 $D7
    ret                                           ; $4F1D: $C9


jr_00C_4F1E:
    ld   a, $43                                   ; $4F1E: $3E $43
    ld   [$D767], a                               ; $4F20: $EA $67 $D7
    ret                                           ; $4F23: $C9


jr_00C_4F24:
    ld   a, $53                                   ; $4F24: $3E $53
    ld   [$D767], a                               ; $4F26: $EA $67 $D7
    ret                                           ; $4F29: $C9


jr_00C_4F2A:
    ld   a, $63                                   ; $4F2A: $3E $63
    ld   [$D767], a                               ; $4F2C: $EA $67 $D7
    ret                                           ; $4F2F: $C9


jr_00C_4F30:
    ld   a, [$CFD3]                               ; $4F30: $FA $D3 $CF
    and  a                                        ; $4F33: $A7
    jr   z, jr_00C_4F39                           ; $4F34: $28 $03

    inc  a                                        ; $4F36: $3C
    jr   jr_00C_4F3C                              ; $4F37: $18 $03

jr_00C_4F39:
    ld   a, [$CF51]                               ; $4F39: $FA $51 $CF

jr_00C_4F3C:
    add  a                                        ; $4F3C: $87

jr_00C_4F3D:
    add  a                                        ; $4F3D: $87
    add  a                                        ; $4F3E: $87
    add  a                                        ; $4F3F: $87
    ld   [$D767], a                               ; $4F40: $EA $67 $D7
    call Call_000_2309                            ; $4F43: $CD $09 $23

    dw   Jump_00C_5146                            ; $4F46

    dw   Jump_000_2000                            ; $4F48

    dw   Jump_000_2000                            ; $4F4A

    dw   Jump_000_2000                            ; $4F4C

    dw   Jump_000_2000                            ; $4F4E

    dw   Jump_000_2000                            ; $4F50

    dw   Jump_000_2000                            ; $4F52

    dw   Jump_000_2000                            ; $4F54

    dw   Jump_000_2000                            ; $4F56

    dw   Jump_000_2000                            ; $4F58

    dw   Jump_000_2000                            ; $4F5A

    dw   Jump_000_2000                            ; $4F5C

    dw   Jump_000_2000                            ; $4F5E

    dw   Jump_000_2000                            ; $4F60

    dw   Jump_000_2000                            ; $4F62

    dw   Jump_000_2000                            ; $4F64

    dw   Jump_00C_517C                            ; $4F66

    dw   Jump_000_2000                            ; $4F68

    dw   Jump_000_2000                            ; $4F6A

    dw   Jump_000_2000                            ; $4F6C

    dw   Jump_000_2000                            ; $4F6E

    dw   Jump_000_2000                            ; $4F70

    dw   Jump_000_2000                            ; $4F72

    dw   Jump_000_2000                            ; $4F74

    dw   Jump_000_2000                            ; $4F76

    dw   Jump_000_2000                            ; $4F78

    dw   Jump_000_2000                            ; $4F7A

    dw   Jump_000_2000                            ; $4F7C

    dw   Jump_000_2000                            ; $4F7E

    dw   Jump_000_2000                            ; $4F80

    dw   Jump_000_2000                            ; $4F82

    dw   Jump_000_2000                            ; $4F84

    dw   Jump_00C_5189                            ; $4F86

    dw   Jump_000_2000                            ; $4F88

    dw   Jump_000_2000                            ; $4F8A

    dw   Jump_000_2000                            ; $4F8C

    dw   Jump_000_2000                            ; $4F8E

    dw   Jump_000_2000                            ; $4F90

    dw   Jump_000_2000                            ; $4F92

    dw   Jump_000_2000                            ; $4F94

    dw   Jump_000_2000                            ; $4F96

    dw   Jump_000_2000                            ; $4F98

    dw   Jump_000_2000                            ; $4F9A

    dw   Jump_000_2000                            ; $4F9C

    dw   Jump_000_2000                            ; $4F9E

    dw   Jump_000_2000                            ; $4FA0

    dw   Jump_000_2000                            ; $4FA2

    dw   Jump_000_2000                            ; $4FA4

    dw   Jump_00C_5196                            ; $4FA6

    dw   Jump_000_2000                            ; $4FA8

    dw   Jump_000_2000                            ; $4FAA

    dw   Jump_000_2000                            ; $4FAC

    dw   Jump_000_2000                            ; $4FAE

    dw   Jump_000_2000                            ; $4FB0

    dw   Jump_000_2000                            ; $4FB2

    dw   Jump_000_2000                            ; $4FB4

    dw   Jump_000_2000                            ; $4FB6

    dw   Jump_000_2000                            ; $4FB8

    dw   Jump_000_2000                            ; $4FBA

    dw   Jump_000_2000                            ; $4FBC

    dw   Jump_000_2000                            ; $4FBE

    dw   Jump_000_2000                            ; $4FC0

    dw   Jump_000_2000                            ; $4FC2

    dw   Jump_000_2000                            ; $4FC4

    dw   Jump_00C_51A3                            ; $4FC6

    dw   Jump_000_2000                            ; $4FC8

    dw   Jump_000_2000                            ; $4FCA

    dw   Jump_000_2000                            ; $4FCC

    dw   Jump_000_2000                            ; $4FCE

    dw   Jump_000_2000                            ; $4FD0

    dw   Jump_000_2000                            ; $4FD2

    dw   Jump_000_2000                            ; $4FD4

    dw   Jump_000_2000                            ; $4FD6

    dw   Jump_000_2000                            ; $4FD8

    dw   Jump_000_2000                            ; $4FDA

    dw   Jump_000_2000                            ; $4FDC

    dw   Jump_000_2000                            ; $4FDE

    dw   Jump_000_2000                            ; $4FE0

    dw   Jump_000_2000                            ; $4FE2

    dw   Jump_000_2000                            ; $4FE4

    dw   Jump_00C_51B0                            ; $4FE6

    dw   Jump_000_2000                            ; $4FE8

    dw   Jump_000_2000                            ; $4FEA

    dw   Jump_000_2000                            ; $4FEC

    dw   Jump_000_2000                            ; $4FEE

    dw   Jump_000_2000                            ; $4FF0

    dw   Jump_000_2000                            ; $4FF2

    dw   Jump_000_2000                            ; $4FF4

    dw   Jump_000_2000                            ; $4FF6

    dw   Jump_000_2000                            ; $4FF8

    dw   Jump_000_2000                            ; $4FFA

    dw   Jump_000_2000                            ; $4FFC

    dw   Jump_000_2000                            ; $4FFE

    dw   Jump_000_2000                            ; $5000

    dw   Jump_000_2000                            ; $5002

    dw   Jump_000_2000                            ; $5004

    dw   Jump_00C_51BD                            ; $5006

    dw   Jump_000_2000                            ; $5008

    dw   Jump_000_2000                            ; $500A

    dw   Jump_000_2000                            ; $500C

    dw   Jump_000_2000                            ; $500E

    dw   Jump_000_2000                            ; $5010

    dw   Jump_000_2000                            ; $5012

    dw   Jump_000_2000                            ; $5014

    dw   Jump_000_2000                            ; $5016

    dw   Jump_000_2000                            ; $5018

    dw   Jump_000_2000                            ; $501A

    dw   Jump_000_2000                            ; $501C

    dw   Jump_000_2000                            ; $501E

    dw   Jump_000_2000                            ; $5020

    dw   Jump_000_2000                            ; $5022

    dw   Jump_000_2000                            ; $5024

    dw   Jump_00C_51C7                            ; $5026

    dw   Jump_000_2000                            ; $5028

    dw   Jump_000_2000                            ; $502A

    dw   Jump_000_2000                            ; $502C

    dw   Jump_000_2000                            ; $502E

    dw   Jump_000_2000                            ; $5030

    dw   Jump_000_2000                            ; $5032

    dw   Jump_000_2000                            ; $5034

    dw   Jump_000_2000                            ; $5036

    dw   Jump_000_2000                            ; $5038

    dw   Jump_000_2000                            ; $503A

    dw   Jump_000_2000                            ; $503C

    dw   Jump_000_2000                            ; $503E

    dw   Jump_000_2000                            ; $5040

    dw   Jump_000_2000                            ; $5042

    dw   Jump_000_2000                            ; $5044

    dw   Jump_00C_51D1                            ; $5046

    dw   Jump_000_2000                            ; $5048

    dw   Jump_000_2000                            ; $504A

    dw   Jump_000_2000                            ; $504C

    dw   Jump_000_2000                            ; $504E

    dw   Jump_000_2000                            ; $5050

    dw   Jump_000_2000                            ; $5052

    dw   Jump_000_2000                            ; $5054

    dw   Jump_000_2000                            ; $5056

    dw   Jump_000_2000                            ; $5058

    dw   Jump_000_2000                            ; $505A

    dw   Jump_000_2000                            ; $505C

    dw   Jump_000_2000                            ; $505E

    dw   Jump_000_2000                            ; $5060

    dw   Jump_000_2000                            ; $5062

    dw   Jump_000_2000                            ; $5064

    dw   Jump_00C_520B                            ; $5066

    dw   Jump_000_2000                            ; $5068

    dw   Jump_000_2000                            ; $506A

    dw   Jump_000_2000                            ; $506C

    dw   Jump_000_2000                            ; $506E

    dw   Jump_000_2000                            ; $5070

    dw   Jump_000_2000                            ; $5072

    dw   Jump_000_2000                            ; $5074

    dw   Jump_000_2000                            ; $5076

    dw   Jump_000_2000                            ; $5078

    dw   Jump_000_2000                            ; $507A

    dw   Jump_000_2000                            ; $507C

    dw   Jump_000_2000                            ; $507E

    dw   Jump_000_2000                            ; $5080

    dw   Jump_000_2000                            ; $5082

    dw   Jump_000_2000                            ; $5084

    dw   Jump_00C_5245                            ; $5086
    dw   Jump_000_2000                            ; $5088

    dw   Jump_000_2000                            ; $508A

    dw   Jump_000_2000                            ; $508C

    dw   Jump_000_2000                            ; $508E

    dw   Jump_000_2000                            ; $5090

    dw   Jump_000_2000                            ; $5092

    dw   Jump_000_2000                            ; $5094

    dw   Jump_000_2000                            ; $5096

    dw   Jump_000_2000                            ; $5098

    dw   Jump_000_2000                            ; $509A

    dw   Jump_000_2000                            ; $509C

    dw   Jump_000_2000                            ; $509E

    dw   Jump_000_2000                            ; $50A0

    dw   Jump_000_2000                            ; $50A2

    dw   Jump_000_2000                            ; $50A4

    dw   Jump_00C_527F                            ; $50A6
    dw   Jump_000_2000                            ; $50A8

    dw   Jump_000_2000                            ; $50AA

    dw   Jump_000_2000                            ; $50AC

    dw   Jump_000_2000                            ; $50AE

    dw   Jump_000_2000                            ; $50B0

    dw   Jump_000_2000                            ; $50B2

    dw   Jump_000_2000                            ; $50B4

    dw   Jump_000_2000                            ; $50B6

    dw   Jump_000_2000                            ; $50B8

    dw   Jump_000_2000                            ; $50BA

    dw   Jump_000_2000                            ; $50BC

    dw   Jump_000_2000                            ; $50BE

    dw   Jump_000_2000                            ; $50C0

    dw   Jump_000_2000                            ; $50C2

    dw   Jump_000_2000                            ; $50C4

    dw   Jump_00C_529A                            ; $50C6
    dw   Jump_000_2000                            ; $50C8

    dw   Jump_000_2000                            ; $50CA

    dw   Jump_000_2000                            ; $50CC

    dw   Jump_000_2000                            ; $50CE

    dw   Jump_000_2000                            ; $50D0

    dw   Jump_000_2000                            ; $50D2

    dw   Jump_000_2000                            ; $50D4

    dw   Jump_000_2000                            ; $50D6

    dw   Jump_000_2000                            ; $50D8

    dw   Jump_000_2000                            ; $50DA

    dw   Jump_000_2000                            ; $50DC

    dw   Jump_000_2000                            ; $50DE

    dw   Jump_000_2000                            ; $50E0

    dw   Jump_000_2000                            ; $50E2

    dw   Jump_000_2000                            ; $50E4

    dw   Jump_00C_529A                            ; $50E6
    dw   Jump_000_2000                            ; $50E8

    dw   Jump_000_2000                            ; $50EA

    dw   Jump_000_2000                            ; $50EC

    dw   Jump_000_2000                            ; $50EE

    dw   Jump_000_2000                            ; $50F0

    dw   Jump_000_2000                            ; $50F2

    dw   Jump_000_2000                            ; $50F4

    dw   Jump_000_2000                            ; $50F6

    dw   Jump_000_2000                            ; $50F8

    dw   Jump_000_2000                            ; $50FA

    dw   Jump_000_2000                            ; $50FC

    dw   Jump_000_2000                            ; $50FE

    dw   Jump_000_2000                            ; $5100

    dw   Jump_000_2000                            ; $5102

    dw   Jump_000_2000                            ; $5104

    dw   Jump_00C_529A                            ; $5106
    dw   Jump_000_2000                            ; $5108

    dw   Jump_000_2000                            ; $510A

    dw   Jump_000_2000                            ; $510C

    dw   Jump_000_2000                            ; $510E

    dw   Jump_000_2000                            ; $5110

    dw   Jump_000_2000                            ; $5112

    dw   Jump_000_2000                            ; $5114

    dw   Jump_000_2000                            ; $5116

    dw   Jump_000_2000                            ; $5118

    dw   Jump_000_2000                            ; $511A

    dw   Jump_000_2000                            ; $511C

    dw   Jump_000_2000                            ; $511E

    dw   Jump_000_2000                            ; $5120

    dw   Jump_000_2000                            ; $5122

    dw   Jump_000_2000                            ; $5124

    dw   Jump_00C_529A                            ; $5126
    dw   Jump_000_2000                            ; $5128

    dw   Jump_000_2000                            ; $512A

    dw   Jump_000_2000                            ; $512C

    dw   Jump_000_2000                            ; $512E

    dw   Jump_000_2000                            ; $5130

    dw   Jump_000_2000                            ; $5132

    dw   Jump_000_2000                            ; $5134

    dw   Jump_000_2000                            ; $5136

    dw   Jump_000_2000                            ; $5138

    dw   Jump_000_2000                            ; $513A

    dw   Jump_000_2000                            ; $513C

    dw   Jump_000_2000                            ; $513E

    dw   Jump_000_2000                            ; $5140

    dw   Jump_000_2000                            ; $5142

    dw   Jump_000_2000                            ; $5144

Jump_00C_5146:
    xor  a                                        ; $5146: $AF
    ld   [$C0A5], a                               ; $5147: $EA $A5 $C0
    ld   a, $80                                   ; $514A: $3E $80
    ld   [$CF59], a                               ; $514C: $EA $59 $CF
    ld   a, $80                                   ; $514F: $3E $80
    call Call_00C_5158                            ; $5151: $CD $58 $51
    call Call_00C_6632                            ; $5154: $CD $32 $66
    ret                                           ; $5157: $C9


Call_00C_5158:
    ld   [$9C42], a                               ; $5158: $EA $42 $9C
    inc  a                                        ; $515B: $3C
    ld   [$9C43], a                               ; $515C: $EA $43 $9C
    inc  a                                        ; $515F: $3C
    ld   [$9C44], a                               ; $5160: $EA $44 $9C
    inc  a                                        ; $5163: $3C
    ld   [$9C62], a                               ; $5164: $EA $62 $9C
    inc  a                                        ; $5167: $3C
    ld   [$9C63], a                               ; $5168: $EA $63 $9C
    inc  a                                        ; $516B: $3C
    ld   [$9C64], a                               ; $516C: $EA $64 $9C
    inc  a                                        ; $516F: $3C
    ld   [$9C82], a                               ; $5170: $EA $82 $9C
    inc  a                                        ; $5173: $3C
    ld   [$9C83], a                               ; $5174: $EA $83 $9C
    inc  a                                        ; $5177: $3C
    ld   [$9C84], a                               ; $5178: $EA $84 $9C
    ret                                           ; $517B: $C9


Jump_00C_517C:
    xor  a                                        ; $517C: $AF
    ld   [$C0A5], a                               ; $517D: $EA $A5 $C0
    ld   a, $90                                   ; $5180: $3E $90
    call Call_00C_5158                            ; $5182: $CD $58 $51
    call Call_00C_6640                            ; $5185: $CD $40 $66
    ret                                           ; $5188: $C9


Jump_00C_5189:
    xor  a                                        ; $5189: $AF
    ld   [$C0A5], a                               ; $518A: $EA $A5 $C0
    ld   a, $A0                                   ; $518D: $3E $A0
    call Call_00C_5158                            ; $518F: $CD $58 $51
    call Call_00C_664C                            ; $5192: $CD $4C $66
    ret                                           ; $5195: $C9


Jump_00C_5196:
    xor  a                                        ; $5196: $AF
    ld   [$C0A5], a                               ; $5197: $EA $A5 $C0
    ld   a, $B0                                   ; $519A: $3E $B0
    call Call_00C_5158                            ; $519C: $CD $58 $51
    call Call_00C_664C                            ; $519F: $CD $4C $66
    ret                                           ; $51A2: $C9


Jump_00C_51A3:
    xor  a                                        ; $51A3: $AF
    ld   [$C0A5], a                               ; $51A4: $EA $A5 $C0
    ld   a, $C0                                   ; $51A7: $3E $C0
    call Call_00C_5158                            ; $51A9: $CD $58 $51
    call Call_00C_665A                            ; $51AC: $CD $5A $66
    ret                                           ; $51AF: $C9


Jump_00C_51B0:
    xor  a                                        ; $51B0: $AF
    ld   [$C0A5], a                               ; $51B1: $EA $A5 $C0
    ld   a, $D0                                   ; $51B4: $3E $D0
    call Call_00C_5158                            ; $51B6: $CD $58 $51
    call Call_00C_6668                            ; $51B9: $CD $68 $66
    ret                                           ; $51BC: $C9


Jump_00C_51BD:
    xor  a                                        ; $51BD: $AF
    ld   [$C0A5], a                               ; $51BE: $EA $A5 $C0
    ld   a, $E0                                   ; $51C1: $3E $E0
    call Call_00C_5158                            ; $51C3: $CD $58 $51
    ret                                           ; $51C6: $C9


Jump_00C_51C7:
    xor  a                                        ; $51C7: $AF
    ld   [$C0A5], a                               ; $51C8: $EA $A5 $C0
    ld   a, $F0                                   ; $51CB: $3E $F0
    call Call_00C_5158                            ; $51CD: $CD $58 $51
    ret                                           ; $51D0: $C9


Jump_00C_51D1:
    xor  a                                        ; $51D1: $AF
    ld   [$C0A5], a                               ; $51D2: $EA $A5 $C0
    ld   a, BANK(Gfx_04_66E9)                     ; $51D5: $3E $04
    assert_far_rle_bank Gfx_04_66E9
    ld   [$D532], a                               ; $51D7: $EA $32 $D5
    ld   hl, Gfx_04_66E9                          ; $51DA: $21 $E9 $66
    ld   bc, $9300                                ; $51DD: $01 $00 $93
    ld   de, $9400                                ; $51E0: $11 $00 $94
    call Call_00C_46CC                            ; $51E3: $CD $CC $46
    ld   a, BANK(Gfx_04_67D2)                     ; $51E6: $3E $04
    assert_far_rle_bank Gfx_04_67D2
    ld   [$D532], a                               ; $51E8: $EA $32 $D5
    ld   hl, Gfx_04_67D2                          ; $51EB: $21 $D2 $67
    ld   bc, $9400                                ; $51EE: $01 $00 $94
    ld   de, $9500                                ; $51F1: $11 $00 $95
    call Call_00C_46CC                            ; $51F4: $CD $CC $46
    ld   a, $30                                   ; $51F7: $3E $30
    call Call_00C_5158                            ; $51F9: $CD $58 $51
    xor  a                                        ; $51FC: $AF
    ld   [$D510], a                               ; $51FD: $EA $10 $D5
    ld   hl, $9C16                                ; $5200: $21 $16 $9C
    ld   a, $06                                   ; $5203: $3E $06
    ld   [hl+], a                                 ; $5205: $22
    inc  a                                        ; $5206: $3C
    ld   [hl+], a                                 ; $5207: $22
    inc  a                                        ; $5208: $3C
    ld   [hl], a                                  ; $5209: $77
    ret                                           ; $520A: $C9


Jump_00C_520B:
    xor  a                                        ; $520B: $AF
    ld   [$C0A5], a                               ; $520C: $EA $A5 $C0
    ld   a, BANK(Gfx_04_6883)                     ; $520F: $3E $04
    assert_far_rle_bank Gfx_04_6883
    ld   [$D532], a                               ; $5211: $EA $32 $D5
    ld   hl, Gfx_04_6883                          ; $5214: $21 $83 $68
    ld   bc, $9300                                ; $5217: $01 $00 $93
    ld   de, $9400                                ; $521A: $11 $00 $94
    call Call_00C_46CC                            ; $521D: $CD $CC $46
    ld   a, BANK(Gfx_04_67D2)                     ; $5220: $3E $04
    assert_far_rle_bank Gfx_04_67D2
    ld   [$D532], a                               ; $5222: $EA $32 $D5
    ld   hl, Gfx_04_67D2                          ; $5225: $21 $D2 $67
    ld   bc, $9400                                ; $5228: $01 $00 $94
    ld   de, $9500                                ; $522B: $11 $00 $95
    call Call_00C_46CC                            ; $522E: $CD $CC $46
    ld   a, $40                                   ; $5231: $3E $40
    call Call_00C_5158                            ; $5233: $CD $58 $51
    xor  a                                        ; $5236: $AF
    ld   [$D510], a                               ; $5237: $EA $10 $D5
    ld   hl, $9C16                                ; $523A: $21 $16 $9C
    ld   a, $06                                   ; $523D: $3E $06
    ld   [hl+], a                                 ; $523F: $22
    inc  a                                        ; $5240: $3C
    ld   [hl+], a                                 ; $5241: $22
    inc  a                                        ; $5242: $3C
    ld   [hl], a                                  ; $5243: $77
    ret                                           ; $5244: $C9


Jump_00C_5245:
    xor  a                                        ; $5245: $AF
    ld   [$C0A5], a                               ; $5246: $EA $A5 $C0
    ld   a, BANK(Gfx_04_6883)                     ; $5249: $3E $04
    assert_far_rle_bank Gfx_04_6883
    ld   [$D532], a                               ; $524B: $EA $32 $D5
    ld   hl, Gfx_04_6883                          ; $524E: $21 $83 $68
    ld   bc, $9300                                ; $5251: $01 $00 $93
    ld   de, $9400                                ; $5254: $11 $00 $94
    call Call_00C_46CC                            ; $5257: $CD $CC $46
    ld   a, BANK(Gfx_04_696C)                     ; $525A: $3E $04
    assert_far_rle_bank Gfx_04_696C
    ld   [$D532], a                               ; $525C: $EA $32 $D5
    ld   hl, Gfx_04_696C                          ; $525F: $21 $6C $69
    ld   bc, $9400                                ; $5262: $01 $00 $94
    ld   de, $9500                                ; $5265: $11 $00 $95
    call Call_00C_46CC                            ; $5268: $CD $CC $46
    ld   a, $30                                   ; $526B: $3E $30
    call Call_00C_5158                            ; $526D: $CD $58 $51
    xor  a                                        ; $5270: $AF
    ld   [$D510], a                               ; $5271: $EA $10 $D5
    ld   hl, $9C16                                ; $5274: $21 $16 $9C
    ld   a, $06                                   ; $5277: $3E $06
    ld   [hl+], a                                 ; $5279: $22
    inc  a                                        ; $527A: $3C
    ld   [hl+], a                                 ; $527B: $22
    inc  a                                        ; $527C: $3C
    ld   [hl], a                                  ; $527D: $77
    ret                                           ; $527E: $C9


Jump_00C_527F:
    ld   a, BANK(Gfx_04_696C)                     ; $527F: $3E $04
    assert_far_rle_bank Gfx_04_696C
    ld   [$D532], a                               ; $5281: $EA $32 $D5
    ld   hl, Gfx_04_696C                          ; $5284: $21 $6C $69
    ld   bc, $9400                                ; $5287: $01 $00 $94
    ld   de, $9500                                ; $528A: $11 $00 $95
    call Call_00C_46CC                            ; $528D: $CD $CC $46
    ld   a, $40                                   ; $5290: $3E $40
    call Call_00C_5158                            ; $5292: $CD $58 $51
    xor  a                                        ; $5295: $AF
    ld   [$D510], a                               ; $5296: $EA $10 $D5
    ret                                           ; $5299: $C9


Jump_00C_529A:
    ret                                           ; $529A: $C9


Call_00C_529B:
    ld   a, [$D79D]                               ; $529B: $FA $9D $D7
    cp   $10                                      ; $529E: $FE $10
    jr   z, jr_00C_52A7                           ; $52A0: $28 $05

    inc  a                                        ; $52A2: $3C
    ld   [$D79D], a                               ; $52A3: $EA $9D $D7
    ret                                           ; $52A6: $C9


jr_00C_52A7:
    ld   a, [$CFD3]                               ; $52A7: $FA $D3 $CF
    and  a                                        ; $52AA: $A7
    jr   nz, jr_00C_5301                          ; $52AB: $20 $54

    ld   a, [$D79C]                               ; $52AD: $FA $9C $D7
IF DEF(V11)
    cp   $01                                      ; v1.1 $52D2
    jr   nc, jr_00C_5301                          ; v1.1 $52D4
    ldh  a, [$FF81]                               ; v1.1 $52D6
    bit  3, a                                     ; v1.1 $52D8
    jr   z, jr_00C_5301                           ; v1.1 $52DA
    ld   a, [$CF51]                               ; v1.1 $52DC
    cp   $07                                      ; v1.1 $52DF
    jr   c, V11_00C_52FA                          ; v1.1 $52E1
    xor  a                                        ; v1.1 $52E3
ELSE
    cp   $02                                      ; $52B0: $FE $02
    jr   z, jr_00C_5301                           ; $52B2: $28 $4D

    ldh  a, [$FF81]                               ; $52B4: $F0 $81
    bit  3, a                                     ; $52B6: $CB $5F
    jr   z, jr_00C_5301                           ; $52B8: $28 $47

    ld   a, [$CF51]                               ; $52BA: $FA $51 $CF
    cp   $07                                      ; $52BD: $FE $07
    jr   c, jr_00C_52ED                           ; $52BF: $38 $2C

    ld   a, [$D79C]                               ; $52C1: $FA $9C $D7
    and  a                                        ; $52C4: $A7
    jr   nz, jr_00C_52E6                          ; $52C5: $20 $1F

    ld   a, [$D79B]                               ; $52C7: $FA $9B $D7
    and  a                                        ; $52CA: $A7
    jr   nz, jr_00C_52ED                          ; $52CB: $20 $20
ENDC

    ld   [$D270], a                               ; $52CD: $EA $70 $D2
    ld   a, $09                                   ; $52D0: $3E $09
    ld   [$C0A0], a                               ; $52D2: $EA $A0 $C0
    ld   a, $07                                   ; $52D5: $3E $07
    ld   [$CFD1], a                               ; $52D7: $EA $D1 $CF
    ld   a, $01                                   ; $52DA: $3E $01
    ld   [$D2B8], a                               ; $52DC: $EA $B8 $D2
    ld   [$D2B7], a                               ; $52DF: $EA $B7 $D2
IF DEF(V11)
    ret                                           ; v1.1 $52F9
V11_00C_52FA:
    ld   a, $05                                   ; v1.1 $52FA
    ld   [$D780], a                               ; v1.1 $52FC
    ld   a, $08                                   ; v1.1 $52FF
    ld   [$D767], a                               ; v1.1 $5301
    ld   a, $01                                   ; v1.1 $5304
    ld   [$D2B8], a                               ; v1.1 $5306
ELSE
    ld   [$D79B], a                               ; $52E2: $EA $9B $D7
    ret                                           ; $52E5: $C9


jr_00C_52E6:
    ld   a, $02                                   ; $52E6: $3E $02
    ld   [$D79C], a                               ; $52E8: $EA $9C $D7
    jr   jr_00C_5301                              ; $52EB: $18 $14

jr_00C_52ED:
    ld   a, $05                                   ; $52ED: $3E $05
    ld   [$D780], a                               ; $52EF: $EA $80 $D7
    ld   a, $08                                   ; $52F2: $3E $08
    ld   [$D767], a                               ; $52F4: $EA $67 $D7
    ld   a, $01                                   ; $52F7: $3E $01
    ld   [$D2B8], a                               ; $52F9: $EA $B8 $D2
    xor  a                                        ; $52FC: $AF
    ld   [$D79B], a                               ; $52FD: $EA $9B $D7
ENDC
    ret                                           ; $5300: $C9


jr_00C_5301:
    ld   a, [$D70E]                               ; $5301: $FA $0E $D7
    inc  a                                        ; $5304: $3C
    ld   [$D70E], a                               ; $5305: $EA $0E $D7
    ld   a, [$D767]                               ; $5308: $FA $67 $D7
    call Call_000_2309                            ; $530B: $CD $09 $23

    dw   Jump_00C_550E                            ; $530E
    dw   Jump_00C_5529                            ; $5310
    dw   Jump_00C_552D                            ; $5312
    dw   Jump_00C_556B                            ; $5314
    dw   Jump_00C_5580                            ; $5316
    dw   Jump_00C_55D0                            ; $5318
    dw   Jump_00C_55D4                            ; $531A
    dw   Jump_00C_55DD                            ; $531C

    dw   Jump_00C_55DE                            ; $531E
    dw   Jump_000_2000                            ; $5320

    dw   Jump_000_2000                            ; $5322

    dw   Jump_000_2000                            ; $5324

    dw   Jump_000_2000                            ; $5326

    dw   Jump_000_2000                            ; $5328

    dw   Jump_000_2000                            ; $532A

    dw   Jump_000_2000                            ; $532C

    dw   Jump_00C_55DF                            ; $532E
    dw   Jump_00C_55EE                            ; $5330
    dw   Jump_00C_55F2                            ; $5332
    dw   Jump_00C_5630                            ; $5334
    dw   Jump_00C_5645                            ; $5336
    dw   Jump_00C_5695                            ; $5338
    dw   Jump_00C_5699                            ; $533A
    dw   Jump_00C_56A2                            ; $533C

    dw   Jump_00C_56A3                            ; $533E
    dw   Jump_000_2000                            ; $5340

    dw   Jump_000_2000                            ; $5342

    dw   Jump_000_2000                            ; $5344

    dw   Jump_000_2000                            ; $5346

    dw   Jump_000_2000                            ; $5348

    dw   Jump_000_2000                            ; $534A

    dw   Jump_000_2000                            ; $534C

    dw   Jump_00C_56A4                            ; $534E
    dw   Jump_00C_56B3                            ; $5350
    dw   Jump_00C_56B7                            ; $5352
    dw   Jump_00C_56F5                            ; $5354
    dw   Jump_00C_570A                            ; $5356
    dw   Jump_00C_575A                            ; $5358
    dw   Jump_00C_575E                            ; $535A
    dw   Jump_00C_5767                            ; $535C

    dw   Jump_00C_5768                            ; $535E
    dw   Jump_000_2000                            ; $5360

    dw   Jump_000_2000                            ; $5362

    dw   Jump_000_2000                            ; $5364

    dw   Jump_000_2000                            ; $5366

    dw   Jump_000_2000                            ; $5368

    dw   Jump_000_2000                            ; $536A

    dw   Jump_000_2000                            ; $536C

    dw   Jump_00C_5769                            ; $536E
    dw   Jump_00C_5778                            ; $5370
    dw   Jump_00C_577C                            ; $5372
    dw   Jump_00C_57BA                            ; $5374
    dw   Jump_00C_57CF                            ; $5376
    dw   Jump_00C_581F                            ; $5378
    dw   Jump_00C_5823                            ; $537A
    dw   Jump_00C_582C                            ; $537C

    dw   Jump_00C_582D                            ; $537E
    dw   Jump_000_2000                            ; $5380

    dw   Jump_000_2000                            ; $5382

    dw   Jump_000_2000                            ; $5384

    dw   Jump_000_2000                            ; $5386

    dw   Jump_000_2000                            ; $5388

    dw   Jump_000_2000                            ; $538A

    dw   Jump_000_2000                            ; $538C

    dw   Jump_00C_582E                            ; $538E
    dw   Jump_00C_583D                            ; $5390
    dw   Jump_00C_5841                            ; $5392
    dw   Jump_00C_587F                            ; $5394
    dw   Jump_00C_5894                            ; $5396
    dw   Jump_00C_58E4                            ; $5398
    dw   Jump_00C_58E8                            ; $539A
    dw   Jump_00C_58F1                            ; $539C

    dw   Jump_00C_58F2                            ; $539E
    dw   Jump_000_2000                            ; $53A0

    dw   Jump_000_2000                            ; $53A2

    dw   Jump_000_2000                            ; $53A4

    dw   Jump_000_2000                            ; $53A6

    dw   Jump_000_2000                            ; $53A8

    dw   Jump_000_2000                            ; $53AA

    dw   Jump_000_2000                            ; $53AC

    dw   Jump_00C_58F3                            ; $53AE
    dw   Jump_00C_5902                            ; $53B0
    dw   Jump_00C_5906                            ; $53B2
    dw   Jump_00C_5944                            ; $53B4
    dw   Jump_00C_5959                            ; $53B6
    dw   Jump_00C_59A9                            ; $53B8
    dw   Jump_00C_59AD                            ; $53BA
    dw   Jump_00C_59B6                            ; $53BC

    dw   Jump_00C_59B7                            ; $53BE
    dw   Jump_000_2000                            ; $53C0

    dw   Jump_000_2000                            ; $53C2

    dw   Jump_000_2000                            ; $53C4

    dw   Jump_000_2000                            ; $53C6

    dw   Jump_000_2000                            ; $53C8

    dw   Jump_000_2000                            ; $53CA

    dw   Jump_000_2000                            ; $53CC

    dw   Jump_00C_59B8                            ; $53CE
    dw   Jump_00C_59C7                            ; $53D0
    dw   Jump_00C_59CB                            ; $53D2
    dw   Jump_00C_5A09                            ; $53D4
    dw   Jump_00C_5A1E                            ; $53D6
    dw   Jump_00C_5A6E                            ; $53D8
    dw   Jump_00C_5A72                            ; $53DA
    dw   Jump_00C_5A7B                            ; $53DC

    dw   Jump_00C_5A7C                            ; $53DE
    dw   Jump_000_2000                            ; $53E0

    dw   Jump_000_2000                            ; $53E2

    dw   Jump_000_2000                            ; $53E4

    dw   Jump_000_2000                            ; $53E6

    dw   Jump_000_2000                            ; $53E8

    dw   Jump_000_2000                            ; $53EA

    dw   Jump_000_2000                            ; $53EC

    dw   Jump_00C_5A7D                            ; $53EE
    dw   Jump_00C_5A8C                            ; $53F0
    dw   Jump_00C_5A90                            ; $53F2
    dw   Jump_00C_5ACE                            ; $53F4
    dw   Jump_00C_5AE4                            ; $53F6
    dw   Jump_00C_5B2C                            ; $53F8
    dw   Jump_00C_5B30                            ; $53FA
    dw   Jump_00C_5B39                            ; $53FC
    dw   Jump_00C_5B53                            ; $53FE
    dw   Jump_00C_5B57                            ; $5400
    dw   Jump_00C_5B96                            ; $5402
    dw   Jump_00C_5BA7                            ; $5404
    dw   Jump_00C_5BAB                            ; $5406

    dw   Jump_00C_5BAB                            ; $5408
    dw   Jump_00C_5BAB                            ; $540A
    dw   Jump_00C_5BAB                            ; $540C

    dw   Jump_00C_5BAC                            ; $540E
    dw   Jump_00C_5BC1                            ; $5410
    dw   Jump_00C_5BC5                            ; $5412
    dw   Jump_00C_5BD4                            ; $5414
    dw   Jump_00C_5BEE                            ; $5416
    dw   Jump_00C_5BF2                            ; $5418
    dw   Jump_00C_5BF6                            ; $541A
    dw   Jump_00C_5BFA                            ; $541C
    dw   Jump_00C_5BFE                            ; $541E

    dw   Jump_000_2000                            ; $5420

    dw   Jump_000_2000                            ; $5422

    dw   Jump_000_2000                            ; $5424

    dw   Jump_000_2000                            ; $5426

    dw   Jump_000_2000                            ; $5428

    dw   Jump_000_2000                            ; $542A

    dw   Jump_000_2000                            ; $542C

    dw   Jump_00C_5BFF                            ; $542E
    dw   Jump_00C_5C14                            ; $5430
    dw   Jump_00C_5C18                            ; $5432
    dw   Jump_00C_5C27                            ; $5434

    dw   Jump_00C_5C41                            ; $5436
    dw   Jump_00C_5C45                            ; $5438
    dw   Jump_00C_5C49                            ; $543A
    dw   Jump_00C_5C4D                            ; $543C
    dw   Jump_00C_5C51                            ; $543E
    dw   Jump_000_2000                            ; $5440

    dw   Jump_000_2000                            ; $5442

    dw   Jump_000_2000                            ; $5444

    dw   Jump_000_2000                            ; $5446

    dw   Jump_000_2000                            ; $5448

    dw   Jump_000_2000                            ; $544A

    dw   Jump_000_2000                            ; $544C

    dw   Jump_00C_5C52                            ; $544E
    dw   Jump_00C_5C67                            ; $5450
    dw   Jump_00C_5C6B                            ; $5452
    dw   Jump_00C_5C7A                            ; $5454
    dw   Jump_00C_5C9B                            ; $5456
    dw   Jump_00C_5C9F                            ; $5458
    dw   Jump_00C_5CA3                            ; $545A
    dw   Jump_00C_5CA7                            ; $545C
    dw   Jump_00C_5CAB                            ; $545E
    dw   Jump_000_2000                            ; $5460

    dw   Jump_000_2000                            ; $5462

    dw   Jump_000_2000                            ; $5464

    dw   Jump_000_2000                            ; $5466

    dw   Jump_000_2000                            ; $5468

    dw   Jump_000_2000                            ; $546A

    dw   Jump_000_2000                            ; $546C

    dw   Jump_00C_5CAC                            ; $546E
    dw   Jump_00C_5CC1                            ; $5470
    dw   Jump_00C_5CC5                            ; $5472
    dw   Jump_00C_5CEC                            ; $5474
    dw   Jump_00C_5CF0                            ; $5476
    dw   Jump_00C_5CFF                            ; $5478
    dw   Jump_00C_5D2C                            ; $547A
IF DEF(V11)
    dw   V11_00C_5D3F                             ; v1.1 $5485
    dw   Jump_00C_5D55                            ; v1.1 $5487
    dw   Jump_00C_5D59                            ; v1.1 $5489
    dw   Jump_00C_5D7E                            ; v1.1 $548B
    dw   Jump_00C_5D82                            ; v1.1 $548D
    dw   Jump_00C_5DA7                            ; v1.1 $548F
    dw   Jump_00C_5DAB                            ; v1.1 $5491
    dw   Jump_00C_5DD0                            ; v1.1 $5493
    dw   Jump_00C_5DD4                            ; v1.1 $5495
    dw   Jump_00C_5DF9                            ; v1.1 $5497
    dw   Jump_00C_5DFD                            ; v1.1 $5499
    dw   Jump_00C_5E22                            ; v1.1 $549B
    dw   Jump_00C_5E26                            ; v1.1 $549D
    dw   Jump_00C_5E4B                            ; v1.1 $549F
    dw   Jump_00C_5E4F                            ; v1.1 $54A1
    dw   Jump_00C_5E64                            ; v1.1 $54A3
    dw   Jump_00C_5E68                            ; v1.1 $54A5
    dw   Jump_00C_5E75                            ; v1.1 $54A7
    dw   Jump_00C_5E92                            ; v1.1 $54A9
    dw   Jump_00C_5E96                            ; v1.1 $54AB
    dw   Jump_00C_5EBE                            ; v1.1 $54AD
    dw   Jump_00C_5EC2                            ; v1.1 $54AF
    dw   Jump_00C_5EDF                            ; v1.1 $54B1
    dw   Jump_00C_5EE3                            ; v1.1 $54B3
    dw   Jump_00C_5EFB                            ; v1.1 $54B5
    dw   Jump_00C_5EFF                            ; v1.1 $54B7
    dw   Jump_00C_5F1C                            ; v1.1 $54B9
    dw   Jump_00C_5F20                            ; v1.1 $54BB
    dw   Jump_00C_5F48                            ; v1.1 $54BD
    dw   Jump_00C_5F4C                            ; v1.1 $54BF
    dw   Jump_00C_5F74                            ; v1.1 $54C1
    dw   Jump_00C_5F78                            ; v1.1 $54C3
    dw   Jump_00C_5FA0                            ; v1.1 $54C5
    dw   Jump_00C_5FA4                            ; v1.1 $54C7
    dw   Jump_00C_5FBC                            ; v1.1 $54C9
    dw   Jump_00C_5FC0                            ; v1.1 $54CB
    dw   Jump_00C_5FE8                            ; v1.1 $54CD
    dw   Jump_00C_5FEC                            ; v1.1 $54CF
    dw   Jump_00C_6014                            ; v1.1 $54D1
    dw   Jump_00C_6018                            ; v1.1 $54D3
    dw   Jump_00C_6040                            ; v1.1 $54D5
    dw   Jump_00C_6044                            ; v1.1 $54D7
    dw   Jump_00C_6061                            ; v1.1 $54D9
    dw   Jump_00C_6065                            ; v1.1 $54DB
    dw   Jump_00C_60C5                            ; v1.1 $54DD
    dw   Jump_00C_60C9                            ; v1.1 $54DF
    dw   Jump_00C_60E6                            ; v1.1 $54E1
    dw   Jump_00C_60EA                            ; v1.1 $54E3
    dw   Jump_00C_60F0                            ; v1.1 $54E5
    dw   Jump_00C_60F4                            ; v1.1 $54E7
    dw   Jump_00C_6111                            ; v1.1 $54E9
    dw   Jump_00C_6115                            ; v1.1 $54EB
    dw   Jump_00C_612D                            ; v1.1 $54ED
    dw   Jump_00C_6131                            ; v1.1 $54EF
    dw   Jump_00C_6137                            ; v1.1 $54F1
    dw   Jump_00C_613B                            ; v1.1 $54F3
    dw   Jump_00C_6158                            ; v1.1 $54F5
    dw   Jump_00C_615C                            ; v1.1 $54F7
    dw   Jump_00C_6174                            ; v1.1 $54F9
    dw   Jump_00C_6178                            ; v1.1 $54FB
    dw   Jump_00C_617E                            ; v1.1 $54FD
    dw   Jump_00C_6182                            ; v1.1 $54FF
    dw   Jump_00C_619A                            ; v1.1 $5501
    dw   Jump_00C_619E                            ; v1.1 $5503
    dw   Jump_00C_61BB                            ; v1.1 $5505
    dw   Jump_00C_61BF                            ; v1.1 $5507
    dw   Jump_00C_61D7                            ; v1.1 $5509
    dw   Jump_00C_61DB                            ; v1.1 $550B
    dw   Jump_00C_61F3                            ; v1.1 $550D
    dw   Jump_00C_61F7                            ; v1.1 $550F
    dw   Jump_00C_61FD                            ; v1.1 $5511
    dw   Jump_00C_6201                            ; v1.1 $5513
ELSE
    dw   Jump_00C_5D30                            ; $547C

    dw   Jump_00C_5D55                            ; $547E
    dw   Jump_00C_5D59                            ; $5480
    dw   Jump_00C_5D7E                            ; $5482
    dw   Jump_00C_5D82                            ; $5484
    dw   Jump_00C_5DA7                            ; $5486
    dw   Jump_00C_5DAB                            ; $5488

    dw   Jump_00C_5DD0                            ; $548A
    dw   Jump_00C_5DD4                            ; $548C
    dw   Jump_00C_5DF9                            ; $548E
    dw   Jump_00C_5DFD                            ; $5490
    dw   Jump_00C_5E22                            ; $5492
    dw   Jump_00C_5E26                            ; $5494
    dw   Jump_00C_5E4B                            ; $5496
    dw   Jump_00C_5E4F                            ; $5498
    dw   Jump_00C_5E64                            ; $549A
    dw   Jump_00C_5E68                            ; $549C
    dw   Jump_00C_5E75                            ; $549E

    dw   Jump_00C_5E92                            ; $54A0
    dw   Jump_00C_5E96                            ; $54A2
    dw   Jump_00C_5EBE                            ; $54A4
    dw   Jump_00C_5EC2                            ; $54A6

    dw   Jump_00C_5EDF                            ; $54A8
    dw   Jump_00C_5EE3                            ; $54AA
    dw   Jump_00C_5EFB                            ; $54AC
    dw   Jump_00C_5EFF                            ; $54AE
    dw   Jump_00C_5F1C                            ; $54B0
    dw   Jump_00C_5F20                            ; $54B2

    dw   Jump_00C_5F48                            ; $54B4
    dw   Jump_00C_5F4C                            ; $54B6
    dw   Jump_00C_5F74                            ; $54B8
    dw   Jump_00C_5F78                            ; $54BA
    dw   Jump_00C_5FA0                            ; $54BC
    dw   Jump_00C_5FA4                            ; $54BE
    dw   Jump_00C_5FBC                            ; $54C0

    dw   Jump_00C_5FC0                            ; $54C2
    dw   Jump_00C_5FE8                            ; $54C4
    dw   Jump_00C_5FEC                            ; $54C6
    dw   Jump_00C_6014                            ; $54C8
    dw   Jump_00C_6018                            ; $54CA

    dw   Jump_00C_6040                            ; $54CC
    dw   Jump_00C_6044                            ; $54CE
    dw   Jump_00C_6061                            ; $54D0
    dw   Jump_00C_6065                            ; $54D2
    dw   Jump_00C_60C5                            ; $54D4


    dw   Jump_00C_60C9                            ; $54D6
    dw   Jump_00C_60E6                            ; $54D8
    dw   Jump_00C_60EA                            ; $54DA
    dw   Jump_00C_60F0                            ; $54DC
    dw   Jump_00C_60F4                            ; $54DE
    dw   Jump_00C_6111                            ; $54E0
    dw   Jump_00C_6115                            ; $54E2
    dw   Jump_00C_612D                            ; $54E4
    dw   Jump_00C_6131                            ; $54E6
    dw   Jump_00C_6137                            ; $54E8
    dw   Jump_00C_613B                            ; $54EA
    dw   Jump_00C_6158                            ; $54EC
    dw   Jump_00C_615C                            ; $54EE
    dw   Jump_00C_6174                            ; $54F0
    dw   Jump_00C_6178                            ; $54F2
    dw   Jump_00C_617E                            ; $54F4
    dw   Jump_00C_6182                            ; $54F6
    dw   Jump_00C_619A                            ; $54F8
    dw   Jump_00C_619E                            ; $54FA
    dw   Jump_00C_61BB                            ; $54FC
    dw   Jump_00C_61BF                            ; $54FE
    dw   Jump_00C_61D7                            ; $5500
    dw   Jump_00C_61DB                            ; $5502
    dw   Jump_00C_61F3                            ; $5504
    dw   Jump_00C_61F7                            ; $5506
    dw   Jump_00C_61FD                            ; $5508
    dw   Jump_00C_6201                            ; $550A
ENDC
    dw   Jump_00C_6201                            ; $550C

Jump_00C_550E:
    ld   a, [$D70E]                               ; $550E: $FA $0E $D7
    cp   $3F                                      ; $5511: $FE $3F

jr_00C_5513:
    jr   z, jr_00C_551A                           ; $5513: $28 $05

    ldh  a, [$FF81]                               ; $5515: $F0 $81
    bit  0, a                                     ; $5517: $CB $47
    ret  z                                        ; $5519: $C8

jr_00C_551A:
    ld   hl, Text_05_4FA6                         ; $551A: $21 $A6 $4F
    ld   de, $9500                                ; $551D: $11 $00 $95
    ld   b, BANK(Text_05_4FA6)                    ; $5520: $06 $05
    assert_text_bank Text_05_4FA6
    call Call_00C_46E0                            ; $5522: $CD $E0 $46
    call Call_00C_64B5                            ; $5525: $CD $B5 $64
    ret                                           ; $5528: $C9


Jump_00C_5529:
    call Call_00C_64BD                            ; $5529: $CD $BD $64

jr_00C_552C:
    ret                                           ; $552C: $C9


Jump_00C_552D:
    ld   a, [$D510]                               ; $552D: $FA $10 $D5
    cp   $A0                                      ; $5530: $FE $A0
    jr   z, jr_00C_5558                           ; $5532: $28 $24

    inc  a                                        ; $5534: $3C
    inc  a                                        ; $5535: $3C
    ld   [$D510], a                               ; $5536: $EA $10 $D5
    cp   $40                                      ; $5539: $FE $40
    jr   nz, jr_00C_5541                          ; $553B: $20 $04

    call Call_00C_6673                            ; $553D: $CD $73 $66
    ret                                           ; $5540: $C9


jr_00C_5541:
    cp   $50                                      ; $5541: $FE $50
    jr   nz, jr_00C_5549                          ; $5543: $20 $04

    call Call_00C_66BE                            ; $5545: $CD $BE $66
    ret                                           ; $5548: $C9


jr_00C_5549:
    cp   $60                                      ; $5549: $FE $60
    jr   nz, jr_00C_5551                          ; $554B: $20 $04

    call Call_00C_6709                            ; $554D: $CD $09 $67
    ret                                           ; $5550: $C9


jr_00C_5551:
    cp   $70                                      ; $5551: $FE $70
    ret  nz                                       ; $5553: $C0

    call Call_00C_6754                            ; $5554: $CD $54 $67
    ret                                           ; $5557: $C9


jr_00C_5558:
    call Call_00C_64B5                            ; $5558: $CD $B5 $64
    xor  a                                        ; $555B: $AF
    ld   [$D70E], a                               ; $555C: $EA $0E $D7
    ld   hl, $9C55                                ; $555F: $21 $55 $9C
    call Call_00C_6A60                            ; $5562: $CD $60 $6A
    ld   a, $2D                                   ; $5565: $3E $2D
    ld   [$D360], a                               ; $5567: $EA $60 $D3
    ret                                           ; $556A: $C9


Jump_00C_556B:
    ld   a, [$D70E]                               ; $556B: $FA $0E $D7
    cp   $3F                                      ; $556E: $FE $3F
    ret  nz                                       ; $5570: $C0

    ld   a, $01                                   ; $5571: $3E $01
    ld   [$D2B4], a                               ; $5573: $EA $B4 $D2
    ld   hl, $9C55                                ; $5576: $21 $55 $9C
    call Call_00C_6AA8                            ; $5579: $CD $A8 $6A
    call Call_00C_64B5                            ; $557C: $CD $B5 $64
    ret                                           ; $557F: $C9


Jump_00C_5580:
    ld   a, [$D2B6]                               ; $5580: $FA $B6 $D2
    and  a                                        ; $5583: $A7
    ret  z                                        ; $5584: $C8

    ld   a, [$D510]                               ; $5585: $FA $10 $D5
    and  a                                        ; $5588: $A7
    jr   z, jr_00C_55BA                           ; $5589: $28 $2F

    dec  a                                        ; $558B: $3D
    dec  a                                        ; $558C: $3D
    ld   [$D510], a                               ; $558D: $EA $10 $D5
    cp   $80                                      ; $5590: $FE $80
    jr   nz, jr_00C_5598                          ; $5592: $20 $04

    call Call_00C_6AFE                            ; $5594: $CD $FE $6A
    ret                                           ; $5597: $C9


jr_00C_5598:
    cp   $70                                      ; $5598: $FE $70
    jr   nz, jr_00C_55A0                          ; $559A: $20 $04

    call Call_00C_6B49                            ; $559C: $CD $49 $6B
    ret                                           ; $559F: $C9


jr_00C_55A0:
    cp   $60                                      ; $55A0: $FE $60
    jr   nz, jr_00C_55A8                          ; $55A2: $20 $04

    call Call_00C_6B98                            ; $55A4: $CD $98 $6B
    ret                                           ; $55A7: $C9


jr_00C_55A8:
    cp   $50                                      ; $55A8: $FE $50
    jr   nz, jr_00C_55B0                          ; $55AA: $20 $04

    call Call_00C_6BDD                            ; $55AC: $CD $DD $6B
    ret                                           ; $55AF: $C9


jr_00C_55B0:
    cp   $40                                      ; $55B0: $FE $40
    ret  nz                                       ; $55B2: $C0

    ld   de, Data_00A_577C                        ; $55B3: $11 $7C $57
    call Call_00C_4809                            ; $55B6: $CD $09 $48
    ret                                           ; $55B9: $C9


jr_00C_55BA:
    call Call_00C_64B5                            ; $55BA: $CD $B5 $64
    xor  a                                        ; $55BD: $AF
    ld   [$D510], a                               ; $55BE: $EA $10 $D5
    ld   [$D76C], a                               ; $55C1: $EA $6C $D7
    ld   hl, Text_05_5706                         ; $55C4: $21 $06 $57
    ld   de, $9500                                ; $55C7: $11 $00 $95
    ld   b, BANK(Text_05_5706)                    ; $55CA: $06 $05
    assert_text_bank Text_05_5706
    call Call_00C_46E0                            ; $55CC: $CD $E0 $46
    ret                                           ; $55CF: $C9


Jump_00C_55D0:
    call Call_00C_64BD                            ; $55D0: $CD $BD $64
    ret                                           ; $55D3: $C9


Jump_00C_55D4:
    ld   a, $01                                   ; $55D4: $3E $01
    ld   [$D2B4], a                               ; $55D6: $EA $B4 $D2
    call Call_00C_64B5                            ; $55D9: $CD $B5 $64
    ret                                           ; $55DC: $C9


Jump_00C_55DD:
    ret                                           ; $55DD: $C9


Jump_00C_55DE:
    ret                                           ; $55DE: $C9


Jump_00C_55DF:
    ld   hl, Text_05_579E                         ; $55DF: $21 $9E $57
    ld   de, $9500                                ; $55E2: $11 $00 $95
    ld   b, BANK(Text_05_579E)                    ; $55E5: $06 $05
    assert_text_bank Text_05_579E
    call Call_00C_46E0                            ; $55E7: $CD $E0 $46
    call Call_00C_64B5                            ; $55EA: $CD $B5 $64
    ret                                           ; $55ED: $C9


Jump_00C_55EE:
    call Call_00C_64BD                            ; $55EE: $CD $BD $64
    ret                                           ; $55F1: $C9


Jump_00C_55F2:
    ld   a, [$D510]                               ; $55F2: $FA $10 $D5
    cp   $A0                                      ; $55F5: $FE $A0
    jr   z, jr_00C_561D                           ; $55F7: $28 $24

    inc  a                                        ; $55F9: $3C
    inc  a                                        ; $55FA: $3C
    ld   [$D510], a                               ; $55FB: $EA $10 $D5
    cp   $40                                      ; $55FE: $FE $40
    jr   nz, jr_00C_5606                          ; $5600: $20 $04

    call Call_00C_6673                            ; $5602: $CD $73 $66
    ret                                           ; $5605: $C9


jr_00C_5606:
    cp   $50                                      ; $5606: $FE $50
    jr   nz, jr_00C_560E                          ; $5608: $20 $04

    call Call_00C_66BE                            ; $560A: $CD $BE $66
    ret                                           ; $560D: $C9


jr_00C_560E:
    cp   $60                                      ; $560E: $FE $60
    jr   nz, jr_00C_5616                          ; $5610: $20 $04

    call Call_00C_6709                            ; $5612: $CD $09 $67
    ret                                           ; $5615: $C9


jr_00C_5616:
    cp   $70                                      ; $5616: $FE $70
    ret  nz                                       ; $5618: $C0

    call Call_00C_6754                            ; $5619: $CD $54 $67
    ret                                           ; $561C: $C9


jr_00C_561D:
    call Call_00C_64B5                            ; $561D: $CD $B5 $64
    xor  a                                        ; $5620: $AF
    ld   [$D70E], a                               ; $5621: $EA $0E $D7
    ld   hl, $9C59                                ; $5624: $21 $59 $9C
    call Call_00C_6A60                            ; $5627: $CD $60 $6A
    ld   a, $2E                                   ; $562A: $3E $2E
    ld   [$D360], a                               ; $562C: $EA $60 $D3
    ret                                           ; $562F: $C9


Jump_00C_5630:
    ld   a, [$D70E]                               ; $5630: $FA $0E $D7
    cp   $3F                                      ; $5633: $FE $3F
    ret  nz                                       ; $5635: $C0

    ld   a, $01                                   ; $5636: $3E $01
    ld   [$D2B4], a                               ; $5638: $EA $B4 $D2
    ld   hl, $9C59                                ; $563B: $21 $59 $9C
    call Call_00C_6AA8                            ; $563E: $CD $A8 $6A
    call Call_00C_64B5                            ; $5641: $CD $B5 $64
    ret                                           ; $5644: $C9


Jump_00C_5645:
    ld   a, [$D2B6]                               ; $5645: $FA $B6 $D2
    and  a                                        ; $5648: $A7
    ret  z                                        ; $5649: $C8

    ld   a, [$D510]                               ; $564A: $FA $10 $D5
    and  a                                        ; $564D: $A7
    jr   z, jr_00C_567F                           ; $564E: $28 $2F

    dec  a                                        ; $5650: $3D
    dec  a                                        ; $5651: $3D
    ld   [$D510], a                               ; $5652: $EA $10 $D5
    cp   $80                                      ; $5655: $FE $80
    jr   nz, jr_00C_565D                          ; $5657: $20 $04

    call Call_00C_6AFE                            ; $5659: $CD $FE $6A
    ret                                           ; $565C: $C9


jr_00C_565D:
    cp   $70                                      ; $565D: $FE $70
    jr   nz, jr_00C_5665                          ; $565F: $20 $04

    call Call_00C_6B49                            ; $5661: $CD $49 $6B
    ret                                           ; $5664: $C9


jr_00C_5665:
    cp   $60                                      ; $5665: $FE $60
    jr   nz, jr_00C_566D                          ; $5667: $20 $04

    call Call_00C_6B98                            ; $5669: $CD $98 $6B
    ret                                           ; $566C: $C9


jr_00C_566D:
    cp   $50                                      ; $566D: $FE $50
    jr   nz, jr_00C_5675                          ; $566F: $20 $04

    call Call_00C_6BDD                            ; $5671: $CD $DD $6B
    ret                                           ; $5674: $C9


jr_00C_5675:
    cp   $40                                      ; $5675: $FE $40
    ret  nz                                       ; $5677: $C0

    ld   de, Data_00A_5798                        ; $5678: $11 $98 $57
    call Call_00C_4809                            ; $567B: $CD $09 $48
    ret                                           ; $567E: $C9


jr_00C_567F:
    call Call_00C_64B5                            ; $567F: $CD $B5 $64
    xor  a                                        ; $5682: $AF
    ld   [$D510], a                               ; $5683: $EA $10 $D5
    ld   [$D76C], a                               ; $5686: $EA $6C $D7
    ld   hl, Text_05_5806                         ; $5689: $21 $06 $58
    ld   de, $9500                                ; $568C: $11 $00 $95
    ld   b, BANK(Text_05_5806)                    ; $568F: $06 $05
    assert_text_bank Text_05_5806
    call Call_00C_46E0                            ; $5691: $CD $E0 $46
    ret                                           ; $5694: $C9


Jump_00C_5695:
    call Call_00C_64BD                            ; $5695: $CD $BD $64
    ret                                           ; $5698: $C9


Jump_00C_5699:
    ld   a, $01                                   ; $5699: $3E $01
    ld   [$D2B4], a                               ; $569B: $EA $B4 $D2
    call Call_00C_64B5                            ; $569E: $CD $B5 $64
    ret                                           ; $56A1: $C9


Jump_00C_56A2:
    ret                                           ; $56A2: $C9


Jump_00C_56A3:
    ret                                           ; $56A3: $C9


Jump_00C_56A4:
    ld   hl, Text_05_58A6                         ; $56A4: $21 $A6 $58
    ld   de, $9500                                ; $56A7: $11 $00 $95
    ld   b, BANK(Text_05_58A6)                    ; $56AA: $06 $05
    assert_text_bank Text_05_58A6
    call Call_00C_46E0                            ; $56AC: $CD $E0 $46
    call Call_00C_64B5                            ; $56AF: $CD $B5 $64
    ret                                           ; $56B2: $C9


Jump_00C_56B3:
    call Call_00C_64BD                            ; $56B3: $CD $BD $64
    ret                                           ; $56B6: $C9


Jump_00C_56B7:
    ld   a, [$D510]                               ; $56B7: $FA $10 $D5
    cp   $A0                                      ; $56BA: $FE $A0
    jr   z, jr_00C_56E2                           ; $56BC: $28 $24

    inc  a                                        ; $56BE: $3C
    inc  a                                        ; $56BF: $3C
    ld   [$D510], a                               ; $56C0: $EA $10 $D5
    cp   $40                                      ; $56C3: $FE $40
    jr   nz, jr_00C_56CB                          ; $56C5: $20 $04

    call Call_00C_67A5                            ; $56C7: $CD $A5 $67
    ret                                           ; $56CA: $C9


jr_00C_56CB:
    cp   $50                                      ; $56CB: $FE $50
    jr   nz, jr_00C_56D3                          ; $56CD: $20 $04

    call Call_00C_66BE                            ; $56CF: $CD $BE $66
    ret                                           ; $56D2: $C9


jr_00C_56D3:
    cp   $60                                      ; $56D3: $FE $60
    jr   nz, jr_00C_56DB                          ; $56D5: $20 $04

    call Call_00C_6709                            ; $56D7: $CD $09 $67
    ret                                           ; $56DA: $C9


jr_00C_56DB:
    cp   $70                                      ; $56DB: $FE $70
    ret  nz                                       ; $56DD: $C0

    call Call_00C_6754                            ; $56DE: $CD $54 $67
    ret                                           ; $56E1: $C9


jr_00C_56E2:
    call Call_00C_64B5                            ; $56E2: $CD $B5 $64
    xor  a                                        ; $56E5: $AF
    ld   [$D70E], a                               ; $56E6: $EA $0E $D7
    ld   hl, $9C5D                                ; $56E9: $21 $5D $9C
    call Call_00C_6A76                            ; $56EC: $CD $76 $6A
    ld   a, $2F                                   ; $56EF: $3E $2F
    ld   [$D360], a                               ; $56F1: $EA $60 $D3
    ret                                           ; $56F4: $C9


Jump_00C_56F5:
    ld   a, [$D70E]                               ; $56F5: $FA $0E $D7
    cp   $3F                                      ; $56F8: $FE $3F
    ret  nz                                       ; $56FA: $C0

    ld   a, $01                                   ; $56FB: $3E $01
    ld   [$D2B4], a                               ; $56FD: $EA $B4 $D2
    ld   hl, $9C5D                                ; $5700: $21 $5D $9C
    call Call_00C_6ABC                            ; $5703: $CD $BC $6A
    call Call_00C_64B5                            ; $5706: $CD $B5 $64
    ret                                           ; $5709: $C9


Jump_00C_570A:
    ld   a, [$D2B6]                               ; $570A: $FA $B6 $D2
    and  a                                        ; $570D: $A7
    ret  z                                        ; $570E: $C8

    ld   a, [$D510]                               ; $570F: $FA $10 $D5
    and  a                                        ; $5712: $A7
    jr   z, jr_00C_5744                           ; $5713: $28 $2F

    dec  a                                        ; $5715: $3D
    dec  a                                        ; $5716: $3D
    ld   [$D510], a                               ; $5717: $EA $10 $D5
    cp   $80                                      ; $571A: $FE $80
    jr   nz, jr_00C_5722                          ; $571C: $20 $04

    call Call_00C_6AFE                            ; $571E: $CD $FE $6A
    ret                                           ; $5721: $C9


jr_00C_5722:
    cp   $70                                      ; $5722: $FE $70
    jr   nz, jr_00C_572A                          ; $5724: $20 $04

    call Call_00C_6B49                            ; $5726: $CD $49 $6B
    ret                                           ; $5729: $C9


jr_00C_572A:
    cp   $60                                      ; $572A: $FE $60
    jr   nz, jr_00C_5732                          ; $572C: $20 $04

    call Call_00C_6B98                            ; $572E: $CD $98 $6B
    ret                                           ; $5731: $C9


jr_00C_5732:
    cp   $50                                      ; $5732: $FE $50
    jr   nz, jr_00C_573A                          ; $5734: $20 $04

    call Call_00C_6BDD                            ; $5736: $CD $DD $6B
    ret                                           ; $5739: $C9


jr_00C_573A:
    cp   $40                                      ; $573A: $FE $40
    ret  nz                                       ; $573C: $C0

    ld   de, Data_00A_57B4                        ; $573D: $11 $B4 $57
    call Call_00C_4809                            ; $5740: $CD $09 $48
    ret                                           ; $5743: $C9


jr_00C_5744:
    call Call_00C_64B5                            ; $5744: $CD $B5 $64
    xor  a                                        ; $5747: $AF
    ld   [$D510], a                               ; $5748: $EA $10 $D5
    ld   [$D76C], a                               ; $574B: $EA $6C $D7
    ld   hl, Text_05_5946                         ; $574E: $21 $46 $59
    ld   de, $9500                                ; $5751: $11 $00 $95
    ld   b, BANK(Text_05_5946)                    ; $5754: $06 $05
    assert_text_bank Text_05_5946
    call Call_00C_46E0                            ; $5756: $CD $E0 $46
    ret                                           ; $5759: $C9


Jump_00C_575A:
    call Call_00C_64BD                            ; $575A: $CD $BD $64
    ret                                           ; $575D: $C9


Jump_00C_575E:
    ld   a, $01                                   ; $575E: $3E $01
    ld   [$D2B4], a                               ; $5760: $EA $B4 $D2
    call Call_00C_64B5                            ; $5763: $CD $B5 $64
    ret                                           ; $5766: $C9


Jump_00C_5767:
    ret                                           ; $5767: $C9


Jump_00C_5768:
    ret                                           ; $5768: $C9


Jump_00C_5769:
    ld   hl, Text_05_59EE                         ; $5769: $21 $EE $59
    ld   de, $9500                                ; $576C: $11 $00 $95
    ld   b, BANK(Text_05_59EE)                    ; $576F: $06 $05
    assert_text_bank Text_05_59EE
    call Call_00C_46E0                            ; $5771: $CD $E0 $46
    call Call_00C_64B5                            ; $5774: $CD $B5 $64
    ret                                           ; $5777: $C9


Jump_00C_5778:
    call Call_00C_64BD                            ; $5778: $CD $BD $64
    ret                                           ; $577B: $C9


Jump_00C_577C:
    ld   a, [$D510]                               ; $577C: $FA $10 $D5
    cp   $A0                                      ; $577F: $FE $A0
    jr   z, jr_00C_57A7                           ; $5781: $28 $24

    inc  a                                        ; $5783: $3C
    inc  a                                        ; $5784: $3C
    ld   [$D510], a                               ; $5785: $EA $10 $D5
    cp   $40                                      ; $5788: $FE $40
    jr   nz, jr_00C_5790                          ; $578A: $20 $04

    call Call_00C_67A5                            ; $578C: $CD $A5 $67
    ret                                           ; $578F: $C9


jr_00C_5790:
    cp   $50                                      ; $5790: $FE $50
    jr   nz, jr_00C_5798                          ; $5792: $20 $04

    call Call_00C_67F0                            ; $5794: $CD $F0 $67
    ret                                           ; $5797: $C9


jr_00C_5798:
    cp   $60                                      ; $5798: $FE $60
    jr   nz, jr_00C_57A0                          ; $579A: $20 $04

    call Call_00C_683F                            ; $579C: $CD $3F $68
    ret                                           ; $579F: $C9


jr_00C_57A0:
    cp   $70                                      ; $57A0: $FE $70
    ret  nz                                       ; $57A2: $C0

    call Call_00C_6754                            ; $57A3: $CD $54 $67
    ret                                           ; $57A6: $C9


jr_00C_57A7:
    call Call_00C_64B5                            ; $57A7: $CD $B5 $64
    xor  a                                        ; $57AA: $AF
    ld   [$D70E], a                               ; $57AB: $EA $0E $D7
    ld   hl, $9C41                                ; $57AE: $21 $41 $9C
    call Call_00C_6A60                            ; $57B1: $CD $60 $6A
    ld   a, $30                                   ; $57B4: $3E $30
    ld   [$D360], a                               ; $57B6: $EA $60 $D3
    ret                                           ; $57B9: $C9


Jump_00C_57BA:
    ld   a, [$D70E]                               ; $57BA: $FA $0E $D7
    cp   $3F                                      ; $57BD: $FE $3F
    ret  nz                                       ; $57BF: $C0

    ld   a, $01                                   ; $57C0: $3E $01
    ld   [$D2B4], a                               ; $57C2: $EA $B4 $D2
    ld   hl, $9C41                                ; $57C5: $21 $41 $9C
    call Call_00C_6AA8                            ; $57C8: $CD $A8 $6A
    call Call_00C_64B5                            ; $57CB: $CD $B5 $64
    ret                                           ; $57CE: $C9


Jump_00C_57CF:
    ld   a, [$D2B6]                               ; $57CF: $FA $B6 $D2
    and  a                                        ; $57D2: $A7
    ret  z                                        ; $57D3: $C8

    ld   a, [$D510]                               ; $57D4: $FA $10 $D5
    and  a                                        ; $57D7: $A7
    jr   z, jr_00C_5809                           ; $57D8: $28 $2F

    dec  a                                        ; $57DA: $3D
    dec  a                                        ; $57DB: $3D
    ld   [$D510], a                               ; $57DC: $EA $10 $D5
    cp   $80                                      ; $57DF: $FE $80
    jr   nz, jr_00C_57E7                          ; $57E1: $20 $04

    call Call_00C_6AFE                            ; $57E3: $CD $FE $6A
    ret                                           ; $57E6: $C9


jr_00C_57E7:
    cp   $70                                      ; $57E7: $FE $70
    jr   nz, jr_00C_57EF                          ; $57E9: $20 $04

    call Call_00C_6B49                            ; $57EB: $CD $49 $6B
    ret                                           ; $57EE: $C9


jr_00C_57EF:
    cp   $60                                      ; $57EF: $FE $60
    jr   nz, jr_00C_57F7                          ; $57F1: $20 $04

    call Call_00C_6B98                            ; $57F3: $CD $98 $6B
    ret                                           ; $57F6: $C9


jr_00C_57F7:
    cp   $50                                      ; $57F7: $FE $50
    jr   nz, jr_00C_57FF                          ; $57F9: $20 $04

    call Call_00C_6BDD                            ; $57FB: $CD $DD $6B
    ret                                           ; $57FE: $C9


jr_00C_57FF:
    cp   $40                                      ; $57FF: $FE $40
    ret  nz                                       ; $5801: $C0

    ld   de, Data_00A_57D0                        ; $5802: $11 $D0 $57
    call Call_00C_4809                            ; $5805: $CD $09 $48
    ret                                           ; $5808: $C9


jr_00C_5809:
    call Call_00C_64B5                            ; $5809: $CD $B5 $64
    xor  a                                        ; $580C: $AF
    ld   [$D510], a                               ; $580D: $EA $10 $D5
    ld   [$D76C], a                               ; $5810: $EA $6C $D7
    ld   hl, Text_05_5A9E                         ; $5813: $21 $9E $5A
    ld   de, $9500                                ; $5816: $11 $00 $95
    ld   b, BANK(Text_05_5A9E)                    ; $5819: $06 $05
    assert_text_bank Text_05_5A9E
    call Call_00C_46E0                            ; $581B: $CD $E0 $46
    ret                                           ; $581E: $C9


Jump_00C_581F:
    call Call_00C_64BD                            ; $581F: $CD $BD $64
    ret                                           ; $5822: $C9


Jump_00C_5823:
    ld   a, $01                                   ; $5823: $3E $01
    ld   [$D2B4], a                               ; $5825: $EA $B4 $D2
    call Call_00C_64B5                            ; $5828: $CD $B5 $64
    ret                                           ; $582B: $C9


Jump_00C_582C:
    ret                                           ; $582C: $C9


Jump_00C_582D:
    ret                                           ; $582D: $C9


Jump_00C_582E:
    ld   hl, Text_05_5B3E                         ; $582E: $21 $3E $5B
    ld   de, $9500                                ; $5831: $11 $00 $95
    ld   b, BANK(Text_05_5B3E)                    ; $5834: $06 $05
    assert_text_bank Text_05_5B3E
    call Call_00C_46E0                            ; $5836: $CD $E0 $46
    call Call_00C_64B5                            ; $5839: $CD $B5 $64
    ret                                           ; $583C: $C9


Jump_00C_583D:
    call Call_00C_64BD                            ; $583D: $CD $BD $64
    ret                                           ; $5840: $C9


Jump_00C_5841:
    ld   a, [$D510]                               ; $5841: $FA $10 $D5
    cp   $A0                                      ; $5844: $FE $A0
    jr   z, jr_00C_586C                           ; $5846: $28 $24

    inc  a                                        ; $5848: $3C
    inc  a                                        ; $5849: $3C
    ld   [$D510], a                               ; $584A: $EA $10 $D5
    cp   $40                                      ; $584D: $FE $40
    jr   nz, jr_00C_5855                          ; $584F: $20 $04

    call Call_00C_67A5                            ; $5851: $CD $A5 $67
    ret                                           ; $5854: $C9


jr_00C_5855:
    cp   $50                                      ; $5855: $FE $50
    jr   nz, jr_00C_585D                          ; $5857: $20 $04

    call Call_00C_67F0                            ; $5859: $CD $F0 $67
    ret                                           ; $585C: $C9


jr_00C_585D:
    cp   $60                                      ; $585D: $FE $60
    jr   nz, jr_00C_5865                          ; $585F: $20 $04

    call Call_00C_683F                            ; $5861: $CD $3F $68
    ret                                           ; $5864: $C9


jr_00C_5865:
    cp   $70                                      ; $5865: $FE $70
    ret  nz                                       ; $5867: $C0

    call Call_00C_6754                            ; $5868: $CD $54 $67
    ret                                           ; $586B: $C9


jr_00C_586C:
    call Call_00C_64B5                            ; $586C: $CD $B5 $64
    xor  a                                        ; $586F: $AF
    ld   [$D70E], a                               ; $5870: $EA $0E $D7
    ld   hl, $9CB6                                ; $5873: $21 $B6 $9C
    call Call_00C_6A60                            ; $5876: $CD $60 $6A
    ld   a, $31                                   ; $5879: $3E $31
    ld   [$D360], a                               ; $587B: $EA $60 $D3
    ret                                           ; $587E: $C9


Jump_00C_587F:
    ld   a, [$D70E]                               ; $587F: $FA $0E $D7
    cp   $3F                                      ; $5882: $FE $3F
    ret  nz                                       ; $5884: $C0

    ld   a, $01                                   ; $5885: $3E $01
    ld   [$D2B4], a                               ; $5887: $EA $B4 $D2
    ld   hl, $9CB6                                ; $588A: $21 $B6 $9C
    call Call_00C_6AD3                            ; $588D: $CD $D3 $6A
    call Call_00C_64B5                            ; $5890: $CD $B5 $64
    ret                                           ; $5893: $C9


Jump_00C_5894:
    ld   a, [$D2B6]                               ; $5894: $FA $B6 $D2
    and  a                                        ; $5897: $A7
    ret  z                                        ; $5898: $C8

    ld   a, [$D510]                               ; $5899: $FA $10 $D5
    and  a                                        ; $589C: $A7
    jr   z, jr_00C_58CE                           ; $589D: $28 $2F

    dec  a                                        ; $589F: $3D
    dec  a                                        ; $58A0: $3D
    ld   [$D510], a                               ; $58A1: $EA $10 $D5
    cp   $80                                      ; $58A4: $FE $80
    jr   nz, jr_00C_58AC                          ; $58A6: $20 $04

    call Call_00C_6AFE                            ; $58A8: $CD $FE $6A
    ret                                           ; $58AB: $C9


jr_00C_58AC:
    cp   $70                                      ; $58AC: $FE $70
    jr   nz, jr_00C_58B4                          ; $58AE: $20 $04

    call Call_00C_6B49                            ; $58B0: $CD $49 $6B
    ret                                           ; $58B3: $C9


jr_00C_58B4:
    cp   $60                                      ; $58B4: $FE $60
    jr   nz, jr_00C_58BC                          ; $58B6: $20 $04

    call Call_00C_6B98                            ; $58B8: $CD $98 $6B
    ret                                           ; $58BB: $C9


jr_00C_58BC:
    cp   $50                                      ; $58BC: $FE $50
    jr   nz, jr_00C_58C4                          ; $58BE: $20 $04

    call Call_00C_6BDD                            ; $58C0: $CD $DD $6B
    ret                                           ; $58C3: $C9


jr_00C_58C4:
    cp   $40                                      ; $58C4: $FE $40
    ret  nz                                       ; $58C6: $C0

    ld   de, Data_00A_57EC                        ; $58C7: $11 $EC $57
    call Call_00C_4809                            ; $58CA: $CD $09 $48
    ret                                           ; $58CD: $C9


jr_00C_58CE:
    call Call_00C_64B5                            ; $58CE: $CD $B5 $64
    xor  a                                        ; $58D1: $AF
    ld   [$D510], a                               ; $58D2: $EA $10 $D5
    ld   [$D76C], a                               ; $58D5: $EA $6C $D7
    ld   hl, Text_05_5BDE                         ; $58D8: $21 $DE $5B
    ld   de, $9500                                ; $58DB: $11 $00 $95
    ld   b, BANK(Text_05_5BDE)                    ; $58DE: $06 $05
    assert_text_bank Text_05_5BDE
    call Call_00C_46E0                            ; $58E0: $CD $E0 $46
    ret                                           ; $58E3: $C9


Jump_00C_58E4:
    call Call_00C_64BD                            ; $58E4: $CD $BD $64
    ret                                           ; $58E7: $C9


Jump_00C_58E8:
    ld   a, $01                                   ; $58E8: $3E $01
    ld   [$D2B4], a                               ; $58EA: $EA $B4 $D2
    call Call_00C_64B5                            ; $58ED: $CD $B5 $64
    ret                                           ; $58F0: $C9


Jump_00C_58F1:
    ret                                           ; $58F1: $C9


Jump_00C_58F2:
    ret                                           ; $58F2: $C9


Jump_00C_58F3:
    ld   hl, Text_05_5C96                         ; $58F3: $21 $96 $5C
    ld   de, $9500                                ; $58F6: $11 $00 $95
    ld   b, BANK(Text_05_5C96)                    ; $58F9: $06 $05
    assert_text_bank Text_05_5C96
    call Call_00C_46E0                            ; $58FB: $CD $E0 $46
    call Call_00C_64B5                            ; $58FE: $CD $B5 $64
    ret                                           ; $5901: $C9


Jump_00C_5902:
    call Call_00C_64BD                            ; $5902: $CD $BD $64
    ret                                           ; $5905: $C9


Jump_00C_5906:
    ld   a, [$D510]                               ; $5906: $FA $10 $D5
    cp   $A0                                      ; $5909: $FE $A0
    jr   z, jr_00C_5931                           ; $590B: $28 $24

    inc  a                                        ; $590D: $3C
    inc  a                                        ; $590E: $3C
    ld   [$D510], a                               ; $590F: $EA $10 $D5
    cp   $40                                      ; $5912: $FE $40
    jr   nz, jr_00C_591A                          ; $5914: $20 $04

    call Call_00C_67A5                            ; $5916: $CD $A5 $67
    ret                                           ; $5919: $C9


jr_00C_591A:
    cp   $50                                      ; $591A: $FE $50
    jr   nz, jr_00C_5922                          ; $591C: $20 $04

    call Call_00C_67F0                            ; $591E: $CD $F0 $67
    ret                                           ; $5921: $C9


jr_00C_5922:
    cp   $60                                      ; $5922: $FE $60
    jr   nz, jr_00C_592A                          ; $5924: $20 $04

    call Call_00C_683F                            ; $5926: $CD $3F $68
    ret                                           ; $5929: $C9


jr_00C_592A:
    cp   $70                                      ; $592A: $FE $70
    ret  nz                                       ; $592C: $C0

    call Call_00C_6754                            ; $592D: $CD $54 $67
    ret                                           ; $5930: $C9


jr_00C_5931:
    call Call_00C_64B5                            ; $5931: $CD $B5 $64
    xor  a                                        ; $5934: $AF
    ld   [$D70E], a                               ; $5935: $EA $0E $D7
    ld   hl, $9CBA                                ; $5938: $21 $BA $9C
    call Call_00C_6A60                            ; $593B: $CD $60 $6A
    ld   a, $32                                   ; $593E: $3E $32
    ld   [$D360], a                               ; $5940: $EA $60 $D3
    ret                                           ; $5943: $C9


Jump_00C_5944:
    ld   a, [$D70E]                               ; $5944: $FA $0E $D7
    cp   $3F                                      ; $5947: $FE $3F
    ret  nz                                       ; $5949: $C0

    ld   a, $01                                   ; $594A: $3E $01
    ld   [$D2B4], a                               ; $594C: $EA $B4 $D2
    ld   hl, $9CBA                                ; $594F: $21 $BA $9C
    call Call_00C_6AD3                            ; $5952: $CD $D3 $6A
    call Call_00C_64B5                            ; $5955: $CD $B5 $64
    ret                                           ; $5958: $C9


Jump_00C_5959:
    ld   a, [$D2B6]                               ; $5959: $FA $B6 $D2
    and  a                                        ; $595C: $A7
    ret  z                                        ; $595D: $C8

    ld   a, [$D510]                               ; $595E: $FA $10 $D5
    and  a                                        ; $5961: $A7
    jr   z, jr_00C_5993                           ; $5962: $28 $2F

    dec  a                                        ; $5964: $3D
    dec  a                                        ; $5965: $3D
    ld   [$D510], a                               ; $5966: $EA $10 $D5
    cp   $80                                      ; $5969: $FE $80
    jr   nz, jr_00C_5971                          ; $596B: $20 $04

    call Call_00C_6AFE                            ; $596D: $CD $FE $6A
    ret                                           ; $5970: $C9


jr_00C_5971:
    cp   $70                                      ; $5971: $FE $70
    jr   nz, jr_00C_5979                          ; $5973: $20 $04

    call Call_00C_6B49                            ; $5975: $CD $49 $6B
    ret                                           ; $5978: $C9


jr_00C_5979:
    cp   $60                                      ; $5979: $FE $60
    jr   nz, jr_00C_5981                          ; $597B: $20 $04

    call Call_00C_6B98                            ; $597D: $CD $98 $6B
    ret                                           ; $5980: $C9


jr_00C_5981:
    cp   $50                                      ; $5981: $FE $50
    jr   nz, jr_00C_5989                          ; $5983: $20 $04

    call Call_00C_6BDD                            ; $5985: $CD $DD $6B
    ret                                           ; $5988: $C9


jr_00C_5989:
    cp   $40                                      ; $5989: $FE $40
    ret  nz                                       ; $598B: $C0

    ld   de, Data_00A_5808                        ; $598C: $11 $08 $58
    call Call_00C_4809                            ; $598F: $CD $09 $48
    ret                                           ; $5992: $C9


jr_00C_5993:
    call Call_00C_64B5                            ; $5993: $CD $B5 $64
    xor  a                                        ; $5996: $AF
    ld   [$D510], a                               ; $5997: $EA $10 $D5
    ld   [$D76C], a                               ; $599A: $EA $6C $D7
    ld   hl, Text_05_5D5E                         ; $599D: $21 $5E $5D
    ld   de, $9500                                ; $59A0: $11 $00 $95
    ld   b, BANK(Text_05_5D5E)                    ; $59A3: $06 $05
    assert_text_bank Text_05_5D5E
    call Call_00C_46E0                            ; $59A5: $CD $E0 $46
    ret                                           ; $59A8: $C9


Jump_00C_59A9:
    call Call_00C_64BD                            ; $59A9: $CD $BD $64
    ret                                           ; $59AC: $C9


Jump_00C_59AD:
    ld   a, $01                                   ; $59AD: $3E $01
    ld   [$D2B4], a                               ; $59AF: $EA $B4 $D2
    call Call_00C_64B5                            ; $59B2: $CD $B5 $64
    ret                                           ; $59B5: $C9


Jump_00C_59B6:
    ret                                           ; $59B6: $C9


Jump_00C_59B7:
    ret                                           ; $59B7: $C9


Jump_00C_59B8:
    ld   hl, Text_05_5DFE                         ; $59B8: $21 $FE $5D
    ld   de, $9500                                ; $59BB: $11 $00 $95
    ld   b, BANK(Text_05_5DFE)                    ; $59BE: $06 $05
    assert_text_bank Text_05_5DFE
    call Call_00C_46E0                            ; $59C0: $CD $E0 $46
    call Call_00C_64B5                            ; $59C3: $CD $B5 $64
    ret                                           ; $59C6: $C9


Jump_00C_59C7:
    call Call_00C_64BD                            ; $59C7: $CD $BD $64
    ret                                           ; $59CA: $C9


Jump_00C_59CB:
    ld   a, [$D510]                               ; $59CB: $FA $10 $D5
    cp   $A0                                      ; $59CE: $FE $A0
    jr   z, jr_00C_59F6                           ; $59D0: $28 $24

    inc  a                                        ; $59D2: $3C
    inc  a                                        ; $59D3: $3C
    ld   [$D510], a                               ; $59D4: $EA $10 $D5
    cp   $40                                      ; $59D7: $FE $40
    jr   nz, jr_00C_59DF                          ; $59D9: $20 $04

    call Call_00C_688A                            ; $59DB: $CD $8A $68
    ret                                           ; $59DE: $C9


jr_00C_59DF:
    cp   $50                                      ; $59DF: $FE $50
    jr   nz, jr_00C_59E7                          ; $59E1: $20 $04

    call Call_00C_67F0                            ; $59E3: $CD $F0 $67
    ret                                           ; $59E6: $C9


jr_00C_59E7:
    cp   $60                                      ; $59E7: $FE $60
    jr   nz, jr_00C_59EF                          ; $59E9: $20 $04

    call Call_00C_683F                            ; $59EB: $CD $3F $68
    ret                                           ; $59EE: $C9


jr_00C_59EF:
    cp   $70                                      ; $59EF: $FE $70
    ret  nz                                       ; $59F1: $C0

    call Call_00C_6754                            ; $59F2: $CD $54 $67
    ret                                           ; $59F5: $C9


jr_00C_59F6:
    call Call_00C_64B5                            ; $59F6: $CD $B5 $64
    xor  a                                        ; $59F9: $AF
    ld   [$D70E], a                               ; $59FA: $EA $0E $D7
    ld   hl, $9CBE                                ; $59FD: $21 $BE $9C
    call Call_00C_6A8F                            ; $5A00: $CD $8F $6A
    ld   a, $33                                   ; $5A03: $3E $33
    ld   [$D360], a                               ; $5A05: $EA $60 $D3
    ret                                           ; $5A08: $C9


Jump_00C_5A09:
    ld   a, [$D70E]                               ; $5A09: $FA $0E $D7
    cp   $3F                                      ; $5A0C: $FE $3F
    ret  nz                                       ; $5A0E: $C0

    ld   a, $01                                   ; $5A0F: $3E $01
    ld   [$D2B4], a                               ; $5A11: $EA $B4 $D2
    ld   hl, $9CBE                                ; $5A14: $21 $BE $9C
    call Call_00C_6AE7                            ; $5A17: $CD $E7 $6A
    call Call_00C_64B5                            ; $5A1A: $CD $B5 $64
    ret                                           ; $5A1D: $C9


Jump_00C_5A1E:
    ld   a, [$D2B6]                               ; $5A1E: $FA $B6 $D2
    and  a                                        ; $5A21: $A7
    ret  z                                        ; $5A22: $C8

    ld   a, [$D510]                               ; $5A23: $FA $10 $D5
    and  a                                        ; $5A26: $A7
    jr   z, jr_00C_5A58                           ; $5A27: $28 $2F

    dec  a                                        ; $5A29: $3D
    dec  a                                        ; $5A2A: $3D
    ld   [$D510], a                               ; $5A2B: $EA $10 $D5
    cp   $80                                      ; $5A2E: $FE $80
    jr   nz, jr_00C_5A36                          ; $5A30: $20 $04

    call Call_00C_6AFE                            ; $5A32: $CD $FE $6A
    ret                                           ; $5A35: $C9


jr_00C_5A36:
    cp   $70                                      ; $5A36: $FE $70
    jr   nz, jr_00C_5A3E                          ; $5A38: $20 $04

    call Call_00C_6B49                            ; $5A3A: $CD $49 $6B
    ret                                           ; $5A3D: $C9


jr_00C_5A3E:
    cp   $60                                      ; $5A3E: $FE $60
    jr   nz, jr_00C_5A46                          ; $5A40: $20 $04

    call Call_00C_6B98                            ; $5A42: $CD $98 $6B
    ret                                           ; $5A45: $C9


jr_00C_5A46:
    cp   $50                                      ; $5A46: $FE $50
    jr   nz, jr_00C_5A4E                          ; $5A48: $20 $04

    call Call_00C_6BDD                            ; $5A4A: $CD $DD $6B
    ret                                           ; $5A4D: $C9


jr_00C_5A4E:
    cp   $40                                      ; $5A4E: $FE $40
    ret  nz                                       ; $5A50: $C0

    ld   de, Data_00A_5824                        ; $5A51: $11 $24 $58
    call Call_00C_4809                            ; $5A54: $CD $09 $48
    ret                                           ; $5A57: $C9


jr_00C_5A58:
    call Call_00C_64B5                            ; $5A58: $CD $B5 $64
    xor  a                                        ; $5A5B: $AF
    ld   [$D510], a                               ; $5A5C: $EA $10 $D5
    ld   [$D76C], a                               ; $5A5F: $EA $6C $D7
    ld   hl, Text_05_5EA6                         ; $5A62: $21 $A6 $5E
    ld   de, $9500                                ; $5A65: $11 $00 $95
    ld   b, BANK(Text_05_5EA6)                    ; $5A68: $06 $05
    assert_text_bank Text_05_5EA6
    call Call_00C_46E0                            ; $5A6A: $CD $E0 $46
    ret                                           ; $5A6D: $C9


Jump_00C_5A6E:
    call Call_00C_64BD                            ; $5A6E: $CD $BD $64
    ret                                           ; $5A71: $C9


Jump_00C_5A72:
    ld   a, $01                                   ; $5A72: $3E $01
    ld   [$D2B4], a                               ; $5A74: $EA $B4 $D2
    call Call_00C_64B5                            ; $5A77: $CD $B5 $64
    ret                                           ; $5A7A: $C9


Jump_00C_5A7B:
    ret                                           ; $5A7B: $C9


Jump_00C_5A7C:
    ret                                           ; $5A7C: $C9


Jump_00C_5A7D:
    ld   hl, Text_05_5F5E                         ; $5A7D: $21 $5E $5F
    ld   de, $9500                                ; $5A80: $11 $00 $95
    ld   b, BANK(Text_05_5F5E)                    ; $5A83: $06 $05
    assert_text_bank Text_05_5F5E
    call Call_00C_46E0                            ; $5A85: $CD $E0 $46
    call Call_00C_64B5                            ; $5A88: $CD $B5 $64
    ret                                           ; $5A8B: $C9


Jump_00C_5A8C:
    call Call_00C_64BD                            ; $5A8C: $CD $BD $64
    ret                                           ; $5A8F: $C9


Jump_00C_5A90:
    ld   a, [$D510]                               ; $5A90: $FA $10 $D5
    cp   $A0                                      ; $5A93: $FE $A0
    jr   z, jr_00C_5ABB                           ; $5A95: $28 $24

    inc  a                                        ; $5A97: $3C
    inc  a                                        ; $5A98: $3C
    ld   [$D510], a                               ; $5A99: $EA $10 $D5
    cp   $40                                      ; $5A9C: $FE $40
    jr   nz, jr_00C_5AA4                          ; $5A9E: $20 $04

    call Call_00C_688A                            ; $5AA0: $CD $8A $68
    ret                                           ; $5AA3: $C9


jr_00C_5AA4:
    cp   $50                                      ; $5AA4: $FE $50
    jr   nz, jr_00C_5AAC                          ; $5AA6: $20 $04

    call Call_00C_68D9                            ; $5AA8: $CD $D9 $68
    ret                                           ; $5AAB: $C9


jr_00C_5AAC:
    cp   $60                                      ; $5AAC: $FE $60
    jr   nz, jr_00C_5AB4                          ; $5AAE: $20 $04

    call Call_00C_6928                            ; $5AB0: $CD $28 $69
    ret                                           ; $5AB3: $C9


jr_00C_5AB4:
    cp   $70                                      ; $5AB4: $FE $70
    ret  nz                                       ; $5AB6: $C0

    call Call_00C_6754                            ; $5AB7: $CD $54 $67
    ret                                           ; $5ABA: $C9


jr_00C_5ABB:
    call Call_00C_64B5                            ; $5ABB: $CD $B5 $64
    xor  a                                        ; $5ABE: $AF
    ld   [$D70E], a                               ; $5ABF: $EA $0E $D7
    ld   hl, $9CA2                                ; $5AC2: $21 $A2 $9C
    call Call_00C_6A60                            ; $5AC5: $CD $60 $6A
    ld   a, $34                                   ; $5AC8: $3E $34
    ld   [$D360], a                               ; $5ACA: $EA $60 $D3
    ret                                           ; $5ACD: $C9


Jump_00C_5ACE:
    ld   a, [$D70E]                               ; $5ACE: $FA $0E $D7
    cp   $3F                                      ; $5AD1: $FE $3F
    jr   z, jr_00C_5ADA                           ; $5AD3: $28 $05

    ldh  a, [$FF81]                               ; $5AD5: $F0 $81
    bit  0, a                                     ; $5AD7: $CB $47
    ret  z                                        ; $5AD9: $C8

jr_00C_5ADA:
    ld   hl, $9CA2                                ; $5ADA: $21 $A2 $9C
    call Call_00C_6AD3                            ; $5ADD: $CD $D3 $6A
    call Call_00C_64B5                            ; $5AE0: $CD $B5 $64
    ret                                           ; $5AE3: $C9


Jump_00C_5AE4:
    ld   a, [$D510]                               ; $5AE4: $FA $10 $D5
    and  a                                        ; $5AE7: $A7
    jr   z, jr_00C_5B19                           ; $5AE8: $28 $2F

    dec  a                                        ; $5AEA: $3D
    dec  a                                        ; $5AEB: $3D
    ld   [$D510], a                               ; $5AEC: $EA $10 $D5
    cp   $80                                      ; $5AEF: $FE $80
    jr   nz, jr_00C_5AF7                          ; $5AF1: $20 $04

    call Call_00C_6AFE                            ; $5AF3: $CD $FE $6A
    ret                                           ; $5AF6: $C9


jr_00C_5AF7:
    cp   $70                                      ; $5AF7: $FE $70
    jr   nz, jr_00C_5AFF                          ; $5AF9: $20 $04

    call Call_00C_6B49                            ; $5AFB: $CD $49 $6B
    ret                                           ; $5AFE: $C9


jr_00C_5AFF:
    cp   $60                                      ; $5AFF: $FE $60
    jr   nz, jr_00C_5B07                          ; $5B01: $20 $04

    call Call_00C_6B98                            ; $5B03: $CD $98 $6B
    ret                                           ; $5B06: $C9


jr_00C_5B07:
    cp   $50                                      ; $5B07: $FE $50
    jr   nz, jr_00C_5B0F                          ; $5B09: $20 $04

    call Call_00C_6BDD                            ; $5B0B: $CD $DD $6B
    ret                                           ; $5B0E: $C9


jr_00C_5B0F:
    cp   $40                                      ; $5B0F: $FE $40
    ret  nz                                       ; $5B11: $C0

    ld   de, Data_00A_5760                        ; $5B12: $11 $60 $57
    call Call_00C_4809                            ; $5B15: $CD $09 $48
    ret                                           ; $5B18: $C9


jr_00C_5B19:
    call Call_00C_64B5                            ; $5B19: $CD $B5 $64
    xor  a                                        ; $5B1C: $AF
    ld   [$D510], a                               ; $5B1D: $EA $10 $D5
    ld   hl, Text_05_6036                         ; $5B20: $21 $36 $60
    ld   de, $9500                                ; $5B23: $11 $00 $95
    ld   b, BANK(Text_05_6036)                    ; $5B26: $06 $05
    assert_text_bank Text_05_6036
    call Call_00C_46E0                            ; $5B28: $CD $E0 $46
    ret                                           ; $5B2B: $C9


Jump_00C_5B2C:
    call Call_00C_64BD                            ; $5B2C: $CD $BD $64
    ret                                           ; $5B2F: $C9


Jump_00C_5B30:
    ld   a, $01                                   ; $5B30: $3E $01
    ld   [$D2B4], a                               ; $5B32: $EA $B4 $D2
    call Call_00C_64B5                            ; $5B35: $CD $B5 $64
    ret                                           ; $5B38: $C9


Jump_00C_5B39:
    ld   a, [$D2B6]                               ; $5B39: $FA $B6 $D2
    and  a                                        ; $5B3C: $A7
    ret  z                                        ; $5B3D: $C8

    ld   de, Data_00A_5840                        ; $5B3E: $11 $40 $58
    call Call_00C_4809                            ; $5B41: $CD $09 $48
    ld   hl, Text_05_6306                         ; $5B44: $21 $06 $63
    ld   de, $9500                                ; $5B47: $11 $00 $95
    ld   b, BANK(Text_05_6306)                    ; $5B4A: $06 $05
    assert_text_bank Text_05_6306
    call Call_00C_46E0                            ; $5B4C: $CD $E0 $46
    call Call_00C_64B5                            ; $5B4F: $CD $B5 $64
    ret                                           ; $5B52: $C9


Jump_00C_5B53:
    call Call_00C_64BD                            ; $5B53: $CD $BD $64
    ret                                           ; $5B56: $C9


Jump_00C_5B57:
    call Call_00C_5B5B                            ; $5B57: $CD $5B $5B
    ret                                           ; $5B5A: $C9


Call_00C_5B5B:
    ld   a, [$D510]                               ; $5B5B: $FA $10 $D5
    cp   $A0                                      ; $5B5E: $FE $A0
    jr   z, jr_00C_5B8E                           ; $5B60: $28 $2C

    inc  a                                        ; $5B62: $3C
    inc  a                                        ; $5B63: $3C
    ld   [$D510], a                               ; $5B64: $EA $10 $D5
    cp   $02                                      ; $5B67: $FE $02
    jr   nz, jr_00C_5B6F                          ; $5B69: $20 $04

    call Call_00C_6CB0                            ; $5B6B: $CD $B0 $6C
    ret                                           ; $5B6E: $C9


jr_00C_5B6F:
    cp   $40                                      ; $5B6F: $FE $40
    jr   nz, jr_00C_5B77                          ; $5B71: $20 $04

    call Call_00C_6D2C                            ; $5B73: $CD $2C $6D
    ret                                           ; $5B76: $C9


jr_00C_5B77:
    cp   $50                                      ; $5B77: $FE $50
    jr   nz, jr_00C_5B7F                          ; $5B79: $20 $04

    call Call_00C_6D4C                            ; $5B7B: $CD $4C $6D
    ret                                           ; $5B7E: $C9


jr_00C_5B7F:
    cp   $60                                      ; $5B7F: $FE $60
    jr   nz, jr_00C_5B87                          ; $5B81: $20 $04

    call Call_00C_6D6C                            ; $5B83: $CD $6C $6D
    ret                                           ; $5B86: $C9


jr_00C_5B87:
    cp   $70                                      ; $5B87: $FE $70
    ret  nz                                       ; $5B89: $C0

    call Call_00C_6754                            ; $5B8A: $CD $54 $67
    ret                                           ; $5B8D: $C9


jr_00C_5B8E:
    call Call_00C_64B5                            ; $5B8E: $CD $B5 $64
    xor  a                                        ; $5B91: $AF
    ld   [$D70E], a                               ; $5B92: $EA $0E $D7
    ret                                           ; $5B95: $C9


Jump_00C_5B96:
    call Call_00C_64B5                            ; $5B96: $CD $B5 $64
    ret                                           ; $5B99: $C9


    call Call_00C_6CB0                            ; $5B9A: $CD $B0 $6C
    call Call_00C_6D2C                            ; $5B9D: $CD $2C $6D
    call Call_00C_6D4C                            ; $5BA0: $CD $4C $6D
    call Call_00C_6D6C                            ; $5BA3: $CD $6C $6D
    ret                                           ; $5BA6: $C9


Jump_00C_5BA7:
    call Call_00C_6202                            ; $5BA7: $CD $02 $62
    ret                                           ; $5BAA: $C9


Jump_00C_5BAB:
    ret                                           ; $5BAB: $C9


Jump_00C_5BAC:
    ld   de, Data_00A_5840                        ; $5BAC: $11 $40 $58
    call Call_00C_4809                            ; $5BAF: $CD $09 $48
    ld   hl, Text_05_657E                         ; $5BB2: $21 $7E $65
    ld   de, $9500                                ; $5BB5: $11 $00 $95
    ld   b, BANK(Text_05_657E)                    ; $5BB8: $06 $05
    assert_text_bank Text_05_657E
    call Call_00C_46E0                            ; $5BBA: $CD $E0 $46
    call Call_00C_64B5                            ; $5BBD: $CD $B5 $64
    ret                                           ; $5BC0: $C9


Jump_00C_5BC1:
    call Call_00C_64BD                            ; $5BC1: $CD $BD $64
    ret                                           ; $5BC4: $C9


Jump_00C_5BC5:
    ld   de, Data_00A_5744                        ; $5BC5: $11 $44 $57
    call Call_00C_4809                            ; $5BC8: $CD $09 $48
    ld   a, $01                                   ; $5BCB: $3E $01
    ld   [$D2B4], a                               ; $5BCD: $EA $B4 $D2
    call Call_00C_64B5                            ; $5BD0: $CD $B5 $64
    ret                                           ; $5BD3: $C9


Jump_00C_5BD4:
    ld   a, [$D2B6]                               ; $5BD4: $FA $B6 $D2
    and  a                                        ; $5BD7: $A7
    ret  z                                        ; $5BD8: $C8

    ld   de, Data_00A_585C                        ; $5BD9: $11 $5C $58
    call Call_00C_4809                            ; $5BDC: $CD $09 $48
    ld   hl, Text_05_661E                         ; $5BDF: $21 $1E $66
    ld   de, $9500                                ; $5BE2: $11 $00 $95
    ld   b, BANK(Text_05_661E)                    ; $5BE5: $06 $05
    assert_text_bank Text_05_661E
    call Call_00C_46E0                            ; $5BE7: $CD $E0 $46
    call Call_00C_64B5                            ; $5BEA: $CD $B5 $64
    ret                                           ; $5BED: $C9


Jump_00C_5BEE:
    call Call_00C_64BD                            ; $5BEE: $CD $BD $64
    ret                                           ; $5BF1: $C9


Jump_00C_5BF2:
    call Call_00C_5B5B                            ; $5BF2: $CD $5B $5B
    ret                                           ; $5BF5: $C9


Jump_00C_5BF6:
    call Call_00C_64B5                            ; $5BF6: $CD $B5 $64
    ret                                           ; $5BF9: $C9


Jump_00C_5BFA:
    call Call_00C_6202                            ; $5BFA: $CD $02 $62
    ret                                           ; $5BFD: $C9


Jump_00C_5BFE:
    ret                                           ; $5BFE: $C9


Jump_00C_5BFF:
    ld   de, Data_00A_585C                        ; $5BFF: $11 $5C $58
    call Call_00C_4809                            ; $5C02: $CD $09 $48
    ld   hl, Text_05_68A6                         ; $5C05: $21 $A6 $68
    ld   de, $9500                                ; $5C08: $11 $00 $95
    ld   b, BANK(Text_05_68A6)                    ; $5C0B: $06 $05
    assert_text_bank Text_05_68A6
    call Call_00C_46E0                            ; $5C0D: $CD $E0 $46
    call Call_00C_64B5                            ; $5C10: $CD $B5 $64
    ret                                           ; $5C13: $C9


Jump_00C_5C14:
    call Call_00C_64BD                            ; $5C14: $CD $BD $64
    ret                                           ; $5C17: $C9


Jump_00C_5C18:
    ld   de, Data_00A_5744                        ; $5C18: $11 $44 $57
    call Call_00C_4809                            ; $5C1B: $CD $09 $48
    ld   a, $01                                   ; $5C1E: $3E $01
    ld   [$D2B4], a                               ; $5C20: $EA $B4 $D2
    call Call_00C_64B5                            ; $5C23: $CD $B5 $64
    ret                                           ; $5C26: $C9


Jump_00C_5C27:
    ld   a, [$D2B6]                               ; $5C27: $FA $B6 $D2
    and  a                                        ; $5C2A: $A7
    ret  z                                        ; $5C2B: $C8

    ld   de, Data_00A_5878                        ; $5C2C: $11 $78 $58
    call Call_00C_4809                            ; $5C2F: $CD $09 $48
    ld   hl, Text_05_69C6                         ; $5C32: $21 $C6 $69
    ld   de, $9500                                ; $5C35: $11 $00 $95
    ld   b, BANK(Text_05_69C6)                    ; $5C38: $06 $05
    assert_text_bank Text_05_69C6
    call Call_00C_46E0                            ; $5C3A: $CD $E0 $46
    call Call_00C_64B5                            ; $5C3D: $CD $B5 $64
    ret                                           ; $5C40: $C9


Jump_00C_5C41:
    call Call_00C_64BD                            ; $5C41: $CD $BD $64
    ret                                           ; $5C44: $C9


Jump_00C_5C45:
    call Call_00C_5B5B                            ; $5C45: $CD $5B $5B
    ret                                           ; $5C48: $C9


Jump_00C_5C49:
    call Call_00C_64B5                            ; $5C49: $CD $B5 $64
    ret                                           ; $5C4C: $C9


Jump_00C_5C4D:
    call Call_00C_6202                            ; $5C4D: $CD $02 $62
    ret                                           ; $5C50: $C9


Jump_00C_5C51:
    ret                                           ; $5C51: $C9


Jump_00C_5C52:
    ld   de, Data_00A_5878                        ; $5C52: $11 $78 $58
    call Call_00C_4809                            ; $5C55: $CD $09 $48
    ld   hl, Text_05_6B7E                         ; $5C58: $21 $7E $6B
    ld   de, $9500                                ; $5C5B: $11 $00 $95
    ld   b, BANK(Text_05_6B7E)                    ; $5C5E: $06 $05
    assert_text_bank Text_05_6B7E
    call Call_00C_46E0                            ; $5C60: $CD $E0 $46
    call Call_00C_64B5                            ; $5C63: $CD $B5 $64
    ret                                           ; $5C66: $C9


Jump_00C_5C67:
    call Call_00C_64BD                            ; $5C67: $CD $BD $64
    ret                                           ; $5C6A: $C9


Jump_00C_5C6B:
    ld   de, Data_00A_5744                        ; $5C6B: $11 $44 $57
    call Call_00C_4809                            ; $5C6E: $CD $09 $48
    ld   a, $01                                   ; $5C71: $3E $01
    ld   [$D2B4], a                               ; $5C73: $EA $B4 $D2
    call Call_00C_64B5                            ; $5C76: $CD $B5 $64
    ret                                           ; $5C79: $C9


Jump_00C_5C7A:
    ld   a, [$D2B6]                               ; $5C7A: $FA $B6 $D2
    and  a                                        ; $5C7D: $A7
    ret  z                                        ; $5C7E: $C8

    ld   de, Data_00A_5894                        ; $5C7F: $11 $94 $58
    call Call_00C_4809                            ; $5C82: $CD $09 $48
    ld   hl, Text_05_6C86                         ; $5C85: $21 $86 $6C
    ld   de, $9500                                ; $5C88: $11 $00 $95
    ld   b, BANK(Text_05_6C86)                    ; $5C8B: $06 $05
    assert_text_bank Text_05_6C86
    call Call_00C_46E0                            ; $5C8D: $CD $E0 $46
    call Call_00C_64B5                            ; $5C90: $CD $B5 $64
    xor  a                                        ; $5C93: $AF
    ld   [$D76C], a                               ; $5C94: $EA $6C $D7
    ld   [$D793], a                               ; $5C97: $EA $93 $D7
    ret                                           ; $5C9A: $C9


Jump_00C_5C9B:
    call Call_00C_64BD                            ; $5C9B: $CD $BD $64
    ret                                           ; $5C9E: $C9


Jump_00C_5C9F:
    call Call_00C_5B5B                            ; $5C9F: $CD $5B $5B
    ret                                           ; $5CA2: $C9


Jump_00C_5CA3:
    call Call_00C_64B5                            ; $5CA3: $CD $B5 $64
    ret                                           ; $5CA6: $C9


Jump_00C_5CA7:
    call Call_00C_6202                            ; $5CA7: $CD $02 $62
    ret                                           ; $5CAA: $C9


Jump_00C_5CAB:
    ret                                           ; $5CAB: $C9


Jump_00C_5CAC:
    ld   de, Data_00A_5894                        ; $5CAC: $11 $94 $58
    call Call_00C_4809                            ; $5CAF: $CD $09 $48
    ld   hl, Text_05_7086                         ; $5CB2: $21 $86 $70
    ld   de, $9500                                ; $5CB5: $11 $00 $95
    ld   b, BANK(Text_05_7086)                    ; $5CB8: $06 $05
    assert_text_bank Text_05_7086
    call Call_00C_46E0                            ; $5CBA: $CD $E0 $46
    call Call_00C_64B5                            ; $5CBD: $CD $B5 $64
IF DEF(V11)
    call Call_00C_6D8C                            ; v1.1 $5CC9
ENDC
    ret                                           ; $5CC0: $C9


Jump_00C_5CC1:
    call Call_00C_64BD                            ; $5CC1: $CD $BD $64
    ret                                           ; $5CC4: $C9


Jump_00C_5CC5:
    xor  a                                        ; $5CC5: $AF
    ld   [$D76C], a                               ; $5CC6: $EA $6C $D7
    ld   a, [$CF59]                               ; $5CC9: $FA $59 $CF
    bit  7, a                                     ; $5CCC: $CB $7F
    jr   z, jr_00C_5CDD                           ; $5CCE: $28 $0D

    ld   hl, Text_05_729E                         ; $5CD0: $21 $9E $72
    ld   de, $9500                                ; $5CD3: $11 $00 $95
    ld   b, BANK(Text_05_729E)                    ; $5CD6: $06 $05
    assert_text_bank Text_05_729E
    call Call_00C_46E0                            ; $5CD8: $CD $E0 $46
    jr   jr_00C_5CE8                              ; $5CDB: $18 $0B

jr_00C_5CDD:
    ld   hl, Text_05_711E                         ; $5CDD: $21 $1E $71
    ld   de, $9500                                ; $5CE0: $11 $00 $95
    ld   b, BANK(Text_05_711E)                    ; $5CE3: $06 $05
    assert_text_bank Text_05_711E
    call Call_00C_46E0                            ; $5CE5: $CD $E0 $46

jr_00C_5CE8:
    call Call_00C_64B5                            ; $5CE8: $CD $B5 $64
    ret                                           ; $5CEB: $C9


Jump_00C_5CEC:
    call Call_00C_64BD                            ; $5CEC: $CD $BD $64
    ret                                           ; $5CEF: $C9


Jump_00C_5CF0:
    ld   de, Data_00A_5744                        ; $5CF0: $11 $44 $57
    call Call_00C_4809                            ; $5CF3: $CD $09 $48
    ld   a, $01                                   ; $5CF6: $3E $01
    ld   [$D2B4], a                               ; $5CF8: $EA $B4 $D2
    call Call_00C_64B5                            ; $5CFB: $CD $B5 $64
    ret                                           ; $5CFE: $C9


Jump_00C_5CFF:
    ld   a, [$D2B6]                               ; $5CFF: $FA $B6 $D2
    and  a                                        ; $5D02: $A7
    ret  z                                        ; $5D03: $C8

    ld   a, [$C0A5]                               ; $5D04: $FA $A5 $C0
    and  a                                        ; $5D07: $A7
    jr   z, jr_00C_5D13                           ; $5D08: $28 $09

    ld   a, [$D767]                               ; $5D0A: $FA $67 $D7
    inc  a                                        ; $5D0D: $3C
    inc  a                                        ; $5D0E: $3C
    ld   [$D767], a                               ; $5D0F: $EA $67 $D7
    ret                                           ; $5D12: $C9


jr_00C_5D13:
    ld   de, Data_00A_5760                        ; $5D13: $11 $60 $57
    call Call_00C_4809                            ; $5D16: $CD $09 $48
    ld   hl, Text_05_76BE                         ; $5D19: $21 $BE $76
    ld   de, $9500                                ; $5D1C: $11 $00 $95
    ld   b, BANK(Text_05_76BE)                    ; $5D1F: $06 $05
    assert_text_bank Text_05_76BE
    call Call_00C_46E0                            ; $5D21: $CD $E0 $46
    call Call_00C_64B5                            ; $5D24: $CD $B5 $64
    xor  a                                        ; $5D27: $AF
    ld   [$D2B6], a                               ; $5D28: $EA $B6 $D2
IF DEF(V11)
    call Call_00C_6D8C                            ; v1.1 $5D37
    ret                                           ; v1.1 $5D3A
Jump_00C_5D2C:
    call Call_00C_64BD                            ; v1.1 $5D3B
    ret                                           ; v1.1 $5D3E
V11_00C_5D3F:
    call Call_00C_6D8C                            ; v1.1 $5D3F
ELSE
    ret                                           ; $5D2B: $C9


Jump_00C_5D2C:
    call Call_00C_64BD                            ; $5D2C: $CD $BD $64
    ret                                           ; $5D2F: $C9
ENDC


Jump_00C_5D30:
    ld   a, [$C0A5]                               ; $5D30: $FA $A5 $C0
    cp   $01                                      ; $5D33: $FE $01
    jr   z, jr_00C_5D40                           ; $5D35: $28 $09

    ld   a, [$D767]                               ; $5D37: $FA $67 $D7
    inc  a                                        ; $5D3A: $3C
    inc  a                                        ; $5D3B: $3C
    ld   [$D767], a                               ; $5D3C: $EA $67 $D7
    ret                                           ; $5D3F: $C9


jr_00C_5D40:
    ld   de, Data_00A_577C                        ; $5D40: $11 $7C $57
    call Call_00C_4809                            ; $5D43: $CD $09 $48
    ld   hl, Text_05_779E                         ; $5D46: $21 $9E $77
    ld   de, $9500                                ; $5D49: $11 $00 $95
    ld   b, BANK(Text_05_779E)                    ; $5D4C: $06 $05
    assert_text_bank Text_05_779E
    call Call_00C_46E0                            ; $5D4E: $CD $E0 $46
    call Call_00C_64B5                            ; $5D51: $CD $B5 $64
    ret                                           ; $5D54: $C9


Jump_00C_5D55:
    call Call_00C_64BD                            ; $5D55: $CD $BD $64
    ret                                           ; $5D58: $C9


Jump_00C_5D59:
    ld   a, [$C0A5]                               ; $5D59: $FA $A5 $C0
    cp   $02                                      ; $5D5C: $FE $02
    jr   z, jr_00C_5D69                           ; $5D5E: $28 $09

    ld   a, [$D767]                               ; $5D60: $FA $67 $D7
    inc  a                                        ; $5D63: $3C
    inc  a                                        ; $5D64: $3C
    ld   [$D767], a                               ; $5D65: $EA $67 $D7
    ret                                           ; $5D68: $C9


jr_00C_5D69:
    ld   de, Data_00A_5798                        ; $5D69: $11 $98 $57
    call Call_00C_4809                            ; $5D6C: $CD $09 $48
    ld   hl, Text_05_7916                         ; $5D6F: $21 $16 $79
    ld   de, $9500                                ; $5D72: $11 $00 $95
    ld   b, BANK(Text_05_7916)                    ; $5D75: $06 $05
    assert_text_bank Text_05_7916
    call Call_00C_46E0                            ; $5D77: $CD $E0 $46
    call Call_00C_64B5                            ; $5D7A: $CD $B5 $64
    ret                                           ; $5D7D: $C9


Jump_00C_5D7E:
    call Call_00C_64BD                            ; $5D7E: $CD $BD $64
    ret                                           ; $5D81: $C9


Jump_00C_5D82:
    ld   a, [$C0A5]                               ; $5D82: $FA $A5 $C0
    cp   $03                                      ; $5D85: $FE $03
    jr   z, jr_00C_5D92                           ; $5D87: $28 $09

    ld   a, [$D767]                               ; $5D89: $FA $67 $D7
    inc  a                                        ; $5D8C: $3C
    inc  a                                        ; $5D8D: $3C
    ld   [$D767], a                               ; $5D8E: $EA $67 $D7
    ret                                           ; $5D91: $C9


jr_00C_5D92:
    ld   de, Data_00A_57B4                        ; $5D92: $11 $B4 $57
    call Call_00C_4809                            ; $5D95: $CD $09 $48
    ld   hl, Text_09_5BB7                         ; $5D98: $21 $B7 $5B
    ld   de, $9500                                ; $5D9B: $11 $00 $95
    ld   b, BANK(Text_09_5BB7)                    ; $5D9E: $06 $09
    assert_text_bank Text_09_5BB7
    call Call_00C_46E0                            ; $5DA0: $CD $E0 $46
    call Call_00C_64B5                            ; $5DA3: $CD $B5 $64
    ret                                           ; $5DA6: $C9


Jump_00C_5DA7:
    call Call_00C_64BD                            ; $5DA7: $CD $BD $64
    ret                                           ; $5DAA: $C9


Jump_00C_5DAB:
    ld   a, [$C0A5]                               ; $5DAB: $FA $A5 $C0
    cp   $04                                      ; $5DAE: $FE $04
    jr   z, jr_00C_5DBB                           ; $5DB0: $28 $09

    ld   a, [$D767]                               ; $5DB2: $FA $67 $D7
    inc  a                                        ; $5DB5: $3C
    inc  a                                        ; $5DB6: $3C
    ld   [$D767], a                               ; $5DB7: $EA $67 $D7
    ret                                           ; $5DBA: $C9


jr_00C_5DBB:
    ld   de, Data_00A_57D0                        ; $5DBB: $11 $D0 $57
    call Call_00C_4809                            ; $5DBE: $CD $09 $48
    ld   hl, Text_09_5D8F                         ; $5DC1: $21 $8F $5D
    ld   de, $9500                                ; $5DC4: $11 $00 $95
    ld   b, BANK(Text_09_5D8F)                    ; $5DC7: $06 $09
    assert_text_bank Text_09_5D8F
    call Call_00C_46E0                            ; $5DC9: $CD $E0 $46
    call Call_00C_64B5                            ; $5DCC: $CD $B5 $64
    ret                                           ; $5DCF: $C9


Jump_00C_5DD0:
    call Call_00C_64BD                            ; $5DD0: $CD $BD $64
    ret                                           ; $5DD3: $C9


Jump_00C_5DD4:
    ld   a, [$C0A5]                               ; $5DD4: $FA $A5 $C0
    cp   $05                                      ; $5DD7: $FE $05
    jr   z, jr_00C_5DE4                           ; $5DD9: $28 $09

    ld   a, [$D767]                               ; $5DDB: $FA $67 $D7
    inc  a                                        ; $5DDE: $3C
    inc  a                                        ; $5DDF: $3C
    ld   [$D767], a                               ; $5DE0: $EA $67 $D7
    ret                                           ; $5DE3: $C9


jr_00C_5DE4:
    ld   de, Data_00A_57EC                        ; $5DE4: $11 $EC $57
    call Call_00C_4809                            ; $5DE7: $CD $09 $48
    ld   hl, Text_09_5E47                         ; $5DEA: $21 $47 $5E
    ld   de, $9500                                ; $5DED: $11 $00 $95
    ld   b, BANK(Text_09_5E47)                    ; $5DF0: $06 $09
    assert_text_bank Text_09_5E47
    call Call_00C_46E0                            ; $5DF2: $CD $E0 $46
    call Call_00C_64B5                            ; $5DF5: $CD $B5 $64
    ret                                           ; $5DF8: $C9


Jump_00C_5DF9:
    call Call_00C_64BD                            ; $5DF9: $CD $BD $64
    ret                                           ; $5DFC: $C9


Jump_00C_5DFD:
    ld   a, [$C0A5]                               ; $5DFD: $FA $A5 $C0
    cp   $06                                      ; $5E00: $FE $06
    jr   z, jr_00C_5E0D                           ; $5E02: $28 $09

    ld   a, [$D767]                               ; $5E04: $FA $67 $D7
    inc  a                                        ; $5E07: $3C
    inc  a                                        ; $5E08: $3C
    ld   [$D767], a                               ; $5E09: $EA $67 $D7
    ret                                           ; $5E0C: $C9


jr_00C_5E0D:
    ld   de, Data_00A_5808                        ; $5E0D: $11 $08 $58
    call Call_00C_4809                            ; $5E10: $CD $09 $48
    ld   hl, Text_09_5F27                         ; $5E13: $21 $27 $5F
    ld   de, $9500                                ; $5E16: $11 $00 $95
    ld   b, BANK(Text_09_5F27)                    ; $5E19: $06 $09
    assert_text_bank Text_09_5F27
    call Call_00C_46E0                            ; $5E1B: $CD $E0 $46
    call Call_00C_64B5                            ; $5E1E: $CD $B5 $64
    ret                                           ; $5E21: $C9


Jump_00C_5E22:
    call Call_00C_64BD                            ; $5E22: $CD $BD $64
    ret                                           ; $5E25: $C9


Jump_00C_5E26:
    ld   a, [$C0A5]                               ; $5E26: $FA $A5 $C0
    cp   $07                                      ; $5E29: $FE $07
    jr   z, jr_00C_5E36                           ; $5E2B: $28 $09

    ld   a, [$D767]                               ; $5E2D: $FA $67 $D7
    inc  a                                        ; $5E30: $3C
    inc  a                                        ; $5E31: $3C
    ld   [$D767], a                               ; $5E32: $EA $67 $D7
    ret                                           ; $5E35: $C9


jr_00C_5E36:
    ld   de, Data_00A_5824                        ; $5E36: $11 $24 $58
    call Call_00C_4809                            ; $5E39: $CD $09 $48
    ld   hl, Text_09_60BF                         ; $5E3C: $21 $BF $60
    ld   de, $9500                                ; $5E3F: $11 $00 $95
    ld   b, BANK(Text_09_60BF)                    ; $5E42: $06 $09
    assert_text_bank Text_09_60BF
    call Call_00C_46E0                            ; $5E44: $CD $E0 $46
    call Call_00C_64B5                            ; $5E47: $CD $B5 $64
IF DEF(V11)
    call Call_00C_6D8C                            ; v1.1 $5E5C
ENDC
    ret                                           ; $5E4A: $C9


Jump_00C_5E4B:
    call Call_00C_64BD                            ; $5E4B: $CD $BD $64
    ret                                           ; $5E4E: $C9


Jump_00C_5E4F:
    ld   de, Data_00A_5760                        ; $5E4F: $11 $60 $57
    call Call_00C_4809                            ; $5E52: $CD $09 $48
    ld   hl, Text_09_61A7                         ; $5E55: $21 $A7 $61
    ld   de, $9500                                ; $5E58: $11 $00 $95
    ld   b, BANK(Text_09_61A7)                    ; $5E5B: $06 $09
    assert_text_bank Text_09_61A7
    call Call_00C_46E0                            ; $5E5D: $CD $E0 $46
    call Call_00C_64B5                            ; $5E60: $CD $B5 $64
IF DEF(V11)
    call Call_00C_6D8C                            ; v1.1 $5E78
ENDC
    ret                                           ; $5E63: $C9


Jump_00C_5E64:
    call Call_00C_64BD                            ; $5E64: $CD $BD $64
    ret                                           ; $5E67: $C9


Jump_00C_5E68:
    ld   a, $01                                   ; $5E68: $3E $01
    ld   [$D2B4], a                               ; $5E6A: $EA $B4 $D2
    call Call_00C_64B5                            ; $5E6D: $CD $B5 $64
    xor  a                                        ; $5E70: $AF
    ld   [$D76C], a                               ; $5E71: $EA $6C $D7
    ret                                           ; $5E74: $C9


Jump_00C_5E75:
    ld   a, [$D2B6]                               ; $5E75: $FA $B6 $D2
    and  a                                        ; $5E78: $A7
    ret  z                                        ; $5E79: $C8

    ld   de, Data_00A_58B0                        ; $5E7A: $11 $B0 $58
    call Call_00C_4809                            ; $5E7D: $CD $09 $48
    call Call_00C_6D8C                            ; $5E80: $CD $8C $6D
    ld   hl, Text_09_6247                         ; $5E83: $21 $47 $62
    ld   de, $9500                                ; $5E86: $11 $00 $95
    ld   b, BANK(Text_09_6247)                    ; $5E89: $06 $09
    assert_text_bank Text_09_6247
    call Call_00C_46E0                            ; $5E8B: $CD $E0 $46
    call Call_00C_64B5                            ; $5E8E: $CD $B5 $64
    ret                                           ; $5E91: $C9


Jump_00C_5E92:
    call Call_00C_64BD                            ; $5E92: $CD $BD $64
    ret                                           ; $5E95: $C9


Jump_00C_5E96:
    ld   a, [$CF59]                               ; $5E96: $FA $59 $CF
    bit  0, a                                     ; $5E99: $CB $47
    jr   nz, jr_00C_5EA6                          ; $5E9B: $20 $09

    ld   a, [$D767]                               ; $5E9D: $FA $67 $D7
    inc  a                                        ; $5EA0: $3C
    inc  a                                        ; $5EA1: $3C
    ld   [$D767], a                               ; $5EA2: $EA $67 $D7
    ret                                           ; $5EA5: $C9


jr_00C_5EA6:
    ld   de, Data_00A_577C                        ; $5EA6: $11 $7C $57
    call Call_00C_4809                            ; $5EA9: $CD $09 $48
    call Call_00C_6D8C                            ; $5EAC: $CD $8C $6D
    ld   hl, Text_09_627F                         ; $5EAF: $21 $7F $62
    ld   de, $9500                                ; $5EB2: $11 $00 $95
    ld   b, BANK(Text_09_627F)                    ; $5EB5: $06 $09
    assert_text_bank Text_09_627F
    call Call_00C_46E0                            ; $5EB7: $CD $E0 $46
    call Call_00C_64B5                            ; $5EBA: $CD $B5 $64
    ret                                           ; $5EBD: $C9


Jump_00C_5EBE:
    call Call_00C_64BD                            ; $5EBE: $CD $BD $64
    ret                                           ; $5EC1: $C9


Jump_00C_5EC2:
    ld   a, $01                                   ; $5EC2: $3E $01
    ld   [$D2B4], a                               ; $5EC4: $EA $B4 $D2
    ld   de, Data_00A_58B0                        ; $5EC7: $11 $B0 $58
    call Call_00C_4809                            ; $5ECA: $CD $09 $48
    call Call_00C_6D8C                            ; $5ECD: $CD $8C $6D
    ld   hl, Text_09_631F                         ; $5ED0: $21 $1F $63
    ld   de, $9500                                ; $5ED3: $11 $00 $95
    ld   b, BANK(Text_09_631F)                    ; $5ED6: $06 $09
    assert_text_bank Text_09_631F
    call Call_00C_46E0                            ; $5ED8: $CD $E0 $46
    call Call_00C_64B5                            ; $5EDB: $CD $B5 $64
    ret                                           ; $5EDE: $C9


Jump_00C_5EDF:
    call Call_00C_64BD                            ; $5EDF: $CD $BD $64
    ret                                           ; $5EE2: $C9


Jump_00C_5EE3:
    ld   de, Data_00A_5760                        ; $5EE3: $11 $60 $57
    call Call_00C_4809                            ; $5EE6: $CD $09 $48
    call Call_00C_6D8C                            ; $5EE9: $CD $8C $6D
    ld   hl, Text_09_63FF                         ; $5EEC: $21 $FF $63
    ld   de, $9500                                ; $5EEF: $11 $00 $95
    ld   b, BANK(Text_09_63FF)                    ; $5EF2: $06 $09
    assert_text_bank Text_09_63FF
    call Call_00C_46E0                            ; $5EF4: $CD $E0 $46
    call Call_00C_64B5                            ; $5EF7: $CD $B5 $64
    ret                                           ; $5EFA: $C9


Jump_00C_5EFB:
    call Call_00C_64BD                            ; $5EFB: $CD $BD $64
    ret                                           ; $5EFE: $C9


Jump_00C_5EFF:
    ld   a, $01                                   ; $5EFF: $3E $01
    ld   [$D2B4], a                               ; $5F01: $EA $B4 $D2
    ld   de, Data_00A_58B0                        ; $5F04: $11 $B0 $58
    call Call_00C_4809                            ; $5F07: $CD $09 $48
    call Call_00C_6D8C                            ; $5F0A: $CD $8C $6D
    ld   hl, Text_09_64B7                         ; $5F0D: $21 $B7 $64
    ld   de, $9500                                ; $5F10: $11 $00 $95
    ld   b, BANK(Text_09_64B7)                    ; $5F13: $06 $09
    assert_text_bank Text_09_64B7
    call Call_00C_46E0                            ; $5F15: $CD $E0 $46
    call Call_00C_64B5                            ; $5F18: $CD $B5 $64
    ret                                           ; $5F1B: $C9


Jump_00C_5F1C:
    call Call_00C_64BD                            ; $5F1C: $CD $BD $64
    ret                                           ; $5F1F: $C9


Jump_00C_5F20:
    ld   a, [$CF59]                               ; $5F20: $FA $59 $CF
    bit  1, a                                     ; $5F23: $CB $4F
    jr   nz, jr_00C_5F30                          ; $5F25: $20 $09

    ld   a, [$D767]                               ; $5F27: $FA $67 $D7
    inc  a                                        ; $5F2A: $3C
    inc  a                                        ; $5F2B: $3C
    ld   [$D767], a                               ; $5F2C: $EA $67 $D7
    ret                                           ; $5F2F: $C9


jr_00C_5F30:
    ld   de, Data_00A_5798                        ; $5F30: $11 $98 $57
    call Call_00C_4809                            ; $5F33: $CD $09 $48
    call Call_00C_6D8C                            ; $5F36: $CD $8C $6D
    ld   hl, Text_09_667F                         ; $5F39: $21 $7F $66
    ld   de, $9500                                ; $5F3C: $11 $00 $95
    ld   b, BANK(Text_09_667F)                    ; $5F3F: $06 $09
    assert_text_bank Text_09_667F
    call Call_00C_46E0                            ; $5F41: $CD $E0 $46
    call Call_00C_64B5                            ; $5F44: $CD $B5 $64
    ret                                           ; $5F47: $C9


Jump_00C_5F48:
    call Call_00C_64BD                            ; $5F48: $CD $BD $64
    ret                                           ; $5F4B: $C9


Jump_00C_5F4C:
    ld   a, [$CF59]                               ; $5F4C: $FA $59 $CF
    bit  2, a                                     ; $5F4F: $CB $57
    jr   nz, jr_00C_5F5C                          ; $5F51: $20 $09

    ld   a, [$D767]                               ; $5F53: $FA $67 $D7
    inc  a                                        ; $5F56: $3C
    inc  a                                        ; $5F57: $3C
    ld   [$D767], a                               ; $5F58: $EA $67 $D7
    ret                                           ; $5F5B: $C9


jr_00C_5F5C:
    ld   de, Data_00A_57B4                        ; $5F5C: $11 $B4 $57
    call Call_00C_4809                            ; $5F5F: $CD $09 $48
    call Call_00C_6D8C                            ; $5F62: $CD $8C $6D
    ld   hl, Text_09_6777                         ; $5F65: $21 $77 $67
    ld   de, $9500                                ; $5F68: $11 $00 $95
    ld   b, BANK(Text_09_6777)                    ; $5F6B: $06 $09
    assert_text_bank Text_09_6777
    call Call_00C_46E0                            ; $5F6D: $CD $E0 $46
    call Call_00C_64B5                            ; $5F70: $CD $B5 $64
    ret                                           ; $5F73: $C9


Jump_00C_5F74:
    call Call_00C_64BD                            ; $5F74: $CD $BD $64
    ret                                           ; $5F77: $C9


Jump_00C_5F78:
    ld   a, [$CF59]                               ; $5F78: $FA $59 $CF
    bit  3, a                                     ; $5F7B: $CB $5F
    jr   nz, jr_00C_5F88                          ; $5F7D: $20 $09

    ld   a, [$D767]                               ; $5F7F: $FA $67 $D7
    inc  a                                        ; $5F82: $3C
    inc  a                                        ; $5F83: $3C
    ld   [$D767], a                               ; $5F84: $EA $67 $D7
    ret                                           ; $5F87: $C9


jr_00C_5F88:
    ld   de, Data_00A_57D0                        ; $5F88: $11 $D0 $57
    call Call_00C_4809                            ; $5F8B: $CD $09 $48
    call Call_00C_6D8C                            ; $5F8E: $CD $8C $6D
    ld   hl, Text_09_6817                         ; $5F91: $21 $17 $68
    ld   de, $9500                                ; $5F94: $11 $00 $95
    ld   b, BANK(Text_09_6817)                    ; $5F97: $06 $09
    assert_text_bank Text_09_6817
    call Call_00C_46E0                            ; $5F99: $CD $E0 $46
    call Call_00C_64B5                            ; $5F9C: $CD $B5 $64
    ret                                           ; $5F9F: $C9


Jump_00C_5FA0:
    call Call_00C_64BD                            ; $5FA0: $CD $BD $64
    ret                                           ; $5FA3: $C9


Jump_00C_5FA4:
    ld   de, Data_00A_58B0                        ; $5FA4: $11 $B0 $58
    call Call_00C_4809                            ; $5FA7: $CD $09 $48
    call Call_00C_6D8C                            ; $5FAA: $CD $8C $6D
    ld   hl, Text_09_69FF                         ; $5FAD: $21 $FF $69
    ld   de, $9500                                ; $5FB0: $11 $00 $95
    ld   b, BANK(Text_09_69FF)                    ; $5FB3: $06 $09
    assert_text_bank Text_09_69FF
    call Call_00C_46E0                            ; $5FB5: $CD $E0 $46
    call Call_00C_64B5                            ; $5FB8: $CD $B5 $64
    ret                                           ; $5FBB: $C9


Jump_00C_5FBC:
    call Call_00C_64BD                            ; $5FBC: $CD $BD $64
    ret                                           ; $5FBF: $C9


Jump_00C_5FC0:
    ld   a, [$CF59]                               ; $5FC0: $FA $59 $CF
    bit  4, a                                     ; $5FC3: $CB $67
    jr   nz, jr_00C_5FD0                          ; $5FC5: $20 $09

    ld   a, [$D767]                               ; $5FC7: $FA $67 $D7
    inc  a                                        ; $5FCA: $3C
    inc  a                                        ; $5FCB: $3C
    ld   [$D767], a                               ; $5FCC: $EA $67 $D7
    ret                                           ; $5FCF: $C9


jr_00C_5FD0:
    ld   de, Data_00A_57EC                        ; $5FD0: $11 $EC $57
    call Call_00C_4809                            ; $5FD3: $CD $09 $48
    call Call_00C_6D8C                            ; $5FD6: $CD $8C $6D
    ld   hl, Text_09_6B47                         ; $5FD9: $21 $47 $6B
    ld   de, $9500                                ; $5FDC: $11 $00 $95
    ld   b, BANK(Text_09_6B47)                    ; $5FDF: $06 $09
    assert_text_bank Text_09_6B47
    call Call_00C_46E0                            ; $5FE1: $CD $E0 $46
    call Call_00C_64B5                            ; $5FE4: $CD $B5 $64
    ret                                           ; $5FE7: $C9


Jump_00C_5FE8:
    call Call_00C_64BD                            ; $5FE8: $CD $BD $64
    ret                                           ; $5FEB: $C9


Jump_00C_5FEC:
    ld   a, [$CF59]                               ; $5FEC: $FA $59 $CF
    bit  5, a                                     ; $5FEF: $CB $6F
    jr   nz, jr_00C_5FFC                          ; $5FF1: $20 $09

    ld   a, [$D767]                               ; $5FF3: $FA $67 $D7
    inc  a                                        ; $5FF6: $3C
    inc  a                                        ; $5FF7: $3C
    ld   [$D767], a                               ; $5FF8: $EA $67 $D7
    ret                                           ; $5FFB: $C9


jr_00C_5FFC:
    ld   de, Data_00A_5808                        ; $5FFC: $11 $08 $58
    call Call_00C_4809                            ; $5FFF: $CD $09 $48
    call Call_00C_6D8C                            ; $6002: $CD $8C $6D
    ld   hl, Text_09_6C27                         ; $6005: $21 $27 $6C
    ld   de, $9500                                ; $6008: $11 $00 $95
    ld   b, BANK(Text_09_6C27)                    ; $600B: $06 $09
    assert_text_bank Text_09_6C27
    call Call_00C_46E0                            ; $600D: $CD $E0 $46
    call Call_00C_64B5                            ; $6010: $CD $B5 $64
    ret                                           ; $6013: $C9


Jump_00C_6014:
    call Call_00C_64BD                            ; $6014: $CD $BD $64
    ret                                           ; $6017: $C9


Jump_00C_6018:
    ld   a, [$CF59]                               ; $6018: $FA $59 $CF
    bit  6, a                                     ; $601B: $CB $77
    jr   nz, jr_00C_6028                          ; $601D: $20 $09

    ld   a, [$D767]                               ; $601F: $FA $67 $D7
    inc  a                                        ; $6022: $3C
    inc  a                                        ; $6023: $3C
    ld   [$D767], a                               ; $6024: $EA $67 $D7
    ret                                           ; $6027: $C9


jr_00C_6028:
    ld   de, Data_00A_5824                        ; $6028: $11 $24 $58
    call Call_00C_4809                            ; $602B: $CD $09 $48
    call Call_00C_6D8C                            ; $602E: $CD $8C $6D
    ld   hl, Text_09_6D07                         ; $6031: $21 $07 $6D
    ld   de, $9500                                ; $6034: $11 $00 $95
    ld   b, BANK(Text_09_6D07)                    ; $6037: $06 $09
    assert_text_bank Text_09_6D07
    call Call_00C_46E0                            ; $6039: $CD $E0 $46
    call Call_00C_64B5                            ; $603C: $CD $B5 $64
    ret                                           ; $603F: $C9


Jump_00C_6040:
    call Call_00C_64BD                            ; $6040: $CD $BD $64
    ret                                           ; $6043: $C9


Jump_00C_6044:
    ld   a, $01                                   ; $6044: $3E $01
    ld   [$D2B4], a                               ; $6046: $EA $B4 $D2
    ld   de, Data_00A_58B0                        ; $6049: $11 $B0 $58
    call Call_00C_4809                            ; $604C: $CD $09 $48
    call Call_00C_6D8C                            ; $604F: $CD $8C $6D
    ld   hl, Text_09_6DEF                         ; $6052: $21 $EF $6D
    ld   de, $9500                                ; $6055: $11 $00 $95
    ld   b, BANK(Text_09_6DEF)                    ; $6058: $06 $09
    assert_text_bank Text_09_6DEF
    call Call_00C_46E0                            ; $605A: $CD $E0 $46
    call Call_00C_64B5                            ; $605D: $CD $B5 $64
    ret                                           ; $6060: $C9


Jump_00C_6061:
    call Call_00C_64BD                            ; $6061: $CD $BD $64
    ret                                           ; $6064: $C9


Jump_00C_6065:
    ld   de, Data_00A_5760                        ; $6065: $11 $60 $57
    call Call_00C_4809                            ; $6068: $CD $09 $48
    call Call_00C_6D8C                            ; $606B: $CD $8C $6D
    ld   a, [$CF50]                               ; $606E: $FA $50 $CF
    cp   $02                                      ; $6071: $FE $02
    jr   z, jr_00C_609E                           ; $6073: $28 $29

    ld   a, [$CF59]                               ; $6075: $FA $59 $CF
    bit  7, a                                     ; $6078: $CB $7F
    jr   nz, jr_00C_608D                          ; $607A: $20 $11

    ld   hl, Text_0E_538E                         ; $607C: $21 $8E $53
    ld   de, $9500                                ; $607F: $11 $00 $95
    ld   b, BANK(Text_0E_538E)                    ; $6082: $06 $0E
    assert_text_bank Text_0E_538E
    call Call_00C_46E0                            ; $6084: $CD $E0 $46
    ld   a, $F3                                   ; $6087: $3E $F3
    ld   [$D767], a                               ; $6089: $EA $67 $D7
    ret                                           ; $608C: $C9


jr_00C_608D:
    ld   hl, Text_0E_4DA6                         ; $608D: $21 $A6 $4D
    ld   de, $9500                                ; $6090: $11 $00 $95
    ld   b, BANK(Text_0E_4DA6)                    ; $6093: $06 $0E
    assert_text_bank Text_0E_4DA6
    call Call_00C_46E0                            ; $6095: $CD $E0 $46
    ld   a, $ED                                   ; $6098: $3E $ED
    ld   [$D767], a                               ; $609A: $EA $67 $D7
    ret                                           ; $609D: $C9


jr_00C_609E:
    ld   a, [$CF59]                               ; $609E: $FA $59 $CF
    bit  7, a                                     ; $60A1: $CB $7F
    jr   nz, jr_00C_60B6                          ; $60A3: $20 $11

    ld   hl, Text_0E_44F6                         ; $60A5: $21 $F6 $44
    ld   de, $9500                                ; $60A8: $11 $00 $95
    ld   b, BANK(Text_0E_44F6)                    ; $60AB: $06 $0E
    assert_text_bank Text_0E_44F6
    call Call_00C_46E0                            ; $60AD: $CD $E0 $46
    ld   a, $E7                                   ; $60B0: $3E $E7
    ld   [$D767], a                               ; $60B2: $EA $67 $D7
    ret                                           ; $60B5: $C9


jr_00C_60B6:
    ld   hl, Text_09_6EB7                         ; $60B6: $21 $B7 $6E
    ld   de, $9500                                ; $60B9: $11 $00 $95
    ld   b, BANK(Text_09_6EB7)                    ; $60BC: $06 $09
    assert_text_bank Text_09_6EB7
    call Call_00C_46E0                            ; $60BE: $CD $E0 $46
    call Call_00C_64B5                            ; $60C1: $CD $B5 $64
    ret                                           ; $60C4: $C9


Jump_00C_60C5:
    call Call_00C_64BD                            ; $60C5: $CD $BD $64
    ret                                           ; $60C8: $C9


Jump_00C_60C9:
    ld   a, $01                                   ; $60C9: $3E $01
    ld   [$D2B4], a                               ; $60CB: $EA $B4 $D2
    ld   de, Data_00A_58B0                        ; $60CE: $11 $B0 $58
    call Call_00C_4809                            ; $60D1: $CD $09 $48
    call Call_00C_6D8C                            ; $60D4: $CD $8C $6D
    ld   hl, Text_0E_41FE                         ; $60D7: $21 $FE $41
    ld   de, $9500                                ; $60DA: $11 $00 $95
    ld   b, BANK(Text_0E_41FE)                    ; $60DD: $06 $0E
    assert_text_bank Text_0E_41FE
    call Call_00C_46E0                            ; $60DF: $CD $E0 $46
    call Call_00C_64B5                            ; $60E2: $CD $B5 $64
    ret                                           ; $60E5: $C9


Jump_00C_60E6:
    call Call_00C_64BD                            ; $60E6: $CD $BD $64
    ret                                           ; $60E9: $C9


Jump_00C_60EA:
    ld   a, $01                                   ; $60EA: $3E $01
    ld   [$D2B4], a                               ; $60EC: $EA $B4 $D2
    ret                                           ; $60EF: $C9


Jump_00C_60F0:
    call Call_00C_64BD                            ; $60F0: $CD $BD $64
    ret                                           ; $60F3: $C9


Jump_00C_60F4:
    ld   de, Data_00A_58B0                        ; $60F4: $11 $B0 $58
    call Call_00C_4809                            ; $60F7: $CD $09 $48
    call Call_00C_6D8C                            ; $60FA: $CD $8C $6D
    ld   a, $01                                   ; $60FD: $3E $01
    ld   [$D2B4], a                               ; $60FF: $EA $B4 $D2
    ld   hl, Text_0E_484E                         ; $6102: $21 $4E $48
    ld   de, $9500                                ; $6105: $11 $00 $95
    ld   b, BANK(Text_0E_484E)                    ; $6108: $06 $0E
    assert_text_bank Text_0E_484E
    call Call_00C_46E0                            ; $610A: $CD $E0 $46
    call Call_00C_64B5                            ; $610D: $CD $B5 $64
    ret                                           ; $6110: $C9


Jump_00C_6111:
    call Call_00C_64BD                            ; $6111: $CD $BD $64
    ret                                           ; $6114: $C9


Jump_00C_6115:
    ld   de, Data_00A_5760                        ; $6115: $11 $60 $57
    call Call_00C_4809                            ; $6118: $CD $09 $48
    call Call_00C_6D8C                            ; $611B: $CD $8C $6D
    ld   hl, Text_0E_4AA6                         ; $611E: $21 $A6 $4A
    ld   de, $9500                                ; $6121: $11 $00 $95
    ld   b, BANK(Text_0E_4AA6)                    ; $6124: $06 $0E
    assert_text_bank Text_0E_4AA6
    call Call_00C_46E0                            ; $6126: $CD $E0 $46
    call Call_00C_64B5                            ; $6129: $CD $B5 $64
    ret                                           ; $612C: $C9


Jump_00C_612D:
    call Call_00C_64BD                            ; $612D: $CD $BD $64
    ret                                           ; $6130: $C9


Jump_00C_6131:
    ld   a, $01                                   ; $6131: $3E $01
    ld   [$D2B4], a                               ; $6133: $EA $B4 $D2
    ret                                           ; $6136: $C9


Jump_00C_6137:
    call Call_00C_64BD                            ; $6137: $CD $BD $64
    ret                                           ; $613A: $C9


Jump_00C_613B:
    ld   de, Data_00A_58B0                        ; $613B: $11 $B0 $58
    call Call_00C_4809                            ; $613E: $CD $09 $48
    call Call_00C_6D8C                            ; $6141: $CD $8C $6D
    ld   a, $01                                   ; $6144: $3E $01
    ld   [$D2B4], a                               ; $6146: $EA $B4 $D2
    ld   hl, Text_0E_4FDE                         ; $6149: $21 $DE $4F
    ld   de, $9500                                ; $614C: $11 $00 $95
    ld   b, BANK(Text_0E_4FDE)                    ; $614F: $06 $0E
    assert_text_bank Text_0E_4FDE
    call Call_00C_46E0                            ; $6151: $CD $E0 $46
    call Call_00C_64B5                            ; $6154: $CD $B5 $64
    ret                                           ; $6157: $C9


Jump_00C_6158:
    call Call_00C_64BD                            ; $6158: $CD $BD $64
    ret                                           ; $615B: $C9


Jump_00C_615C:
    ld   de, Data_00A_5760                        ; $615C: $11 $60 $57
    call Call_00C_4809                            ; $615F: $CD $09 $48
    call Call_00C_6D8C                            ; $6162: $CD $8C $6D
    ld   hl, Text_0E_503E                         ; $6165: $21 $3E $50
    ld   de, $9500                                ; $6168: $11 $00 $95
    ld   b, BANK(Text_0E_503E)                    ; $616B: $06 $0E
    assert_text_bank Text_0E_503E
    call Call_00C_46E0                            ; $616D: $CD $E0 $46
    call Call_00C_64B5                            ; $6170: $CD $B5 $64
    ret                                           ; $6173: $C9


Jump_00C_6174:
    call Call_00C_64BD                            ; $6174: $CD $BD $64
    ret                                           ; $6177: $C9


Jump_00C_6178:
    ld   a, $01                                   ; $6178: $3E $01
    ld   [$D2B4], a                               ; $617A: $EA $B4 $D2
    ret                                           ; $617D: $C9


Jump_00C_617E:
    call Call_00C_64BD                            ; $617E: $CD $BD $64
    ret                                           ; $6181: $C9


Jump_00C_6182:
    ld   de, Data_00A_58B0                        ; $6182: $11 $B0 $58
    call Call_00C_4809                            ; $6185: $CD $09 $48
    call Call_00C_6D8C                            ; $6188: $CD $8C $6D
    ld   hl, Text_0E_53CE                         ; $618B: $21 $CE $53
    ld   de, $9500                                ; $618E: $11 $00 $95
    ld   b, BANK(Text_0E_53CE)                    ; $6191: $06 $0E
    assert_text_bank Text_0E_53CE
    call Call_00C_46E0                            ; $6193: $CD $E0 $46
    call Call_00C_64B5                            ; $6196: $CD $B5 $64
    ret                                           ; $6199: $C9


Jump_00C_619A:
    call Call_00C_64BD                            ; $619A: $CD $BD $64
    ret                                           ; $619D: $C9


Jump_00C_619E:
    ld   a, $01                                   ; $619E: $3E $01
    ld   [$D2B4], a                               ; $61A0: $EA $B4 $D2
    ld   de, Data_00A_5760                        ; $61A3: $11 $60 $57
    call Call_00C_4809                            ; $61A6: $CD $09 $48
    call Call_00C_6D8C                            ; $61A9: $CD $8C $6D
    ld   hl, Text_0E_5426                         ; $61AC: $21 $26 $54
    ld   de, $9500                                ; $61AF: $11 $00 $95
    ld   b, BANK(Text_0E_5426)                    ; $61B2: $06 $0E
    assert_text_bank Text_0E_5426
    call Call_00C_46E0                            ; $61B4: $CD $E0 $46
    call Call_00C_64B5                            ; $61B7: $CD $B5 $64
    ret                                           ; $61BA: $C9


Jump_00C_61BB:
    call Call_00C_64BD                            ; $61BB: $CD $BD $64
    ret                                           ; $61BE: $C9


Jump_00C_61BF:
    ld   de, Data_00A_58B0                        ; $61BF: $11 $B0 $58
    call Call_00C_4809                            ; $61C2: $CD $09 $48
    call Call_00C_6D8C                            ; $61C5: $CD $8C $6D
    ld   hl, Text_0E_575E                         ; $61C8: $21 $5E $57
    ld   de, $9500                                ; $61CB: $11 $00 $95
    ld   b, BANK(Text_0E_575E)                    ; $61CE: $06 $0E
    assert_text_bank Text_0E_575E
    call Call_00C_46E0                            ; $61D0: $CD $E0 $46
    call Call_00C_64B5                            ; $61D3: $CD $B5 $64
    ret                                           ; $61D6: $C9


Jump_00C_61D7:
    call Call_00C_64BD                            ; $61D7: $CD $BD $64
    ret                                           ; $61DA: $C9


Jump_00C_61DB:
    ld   de, Data_00A_5760                        ; $61DB: $11 $60 $57
    call Call_00C_4809                            ; $61DE: $CD $09 $48
    call Call_00C_6D8C                            ; $61E1: $CD $8C $6D
    ld   hl, Text_0E_57DE                         ; $61E4: $21 $DE $57
    ld   de, $9500                                ; $61E7: $11 $00 $95
    ld   b, BANK(Text_0E_57DE)                    ; $61EA: $06 $0E
    assert_text_bank Text_0E_57DE
    call Call_00C_46E0                            ; $61EC: $CD $E0 $46
    call Call_00C_64B5                            ; $61EF: $CD $B5 $64
    ret                                           ; $61F2: $C9


Jump_00C_61F3:
    call Call_00C_64BD                            ; $61F3: $CD $BD $64
    ret                                           ; $61F6: $C9


Jump_00C_61F7:
    ld   a, $01                                   ; $61F7: $3E $01
    ld   [$D2B4], a                               ; $61F9: $EA $B4 $D2
    ret                                           ; $61FC: $C9


Jump_00C_61FD:
    call Call_00C_6202                            ; $61FD: $CD $02 $62
    ret                                           ; $6200: $C9


Jump_00C_6201:
    ret                                           ; $6201: $C9


Call_00C_6202:
    ld   a, [$D795]                               ; $6202: $FA $95 $D7
    and  a                                        ; $6205: $A7
    jr   z, jr_00C_6211                           ; $6206: $28 $09

    inc  a                                        ; $6208: $3C
    ld   [$D795], a                               ; $6209: $EA $95 $D7
    cp   $20                                      ; $620C: $FE $20
    jr   z, jr_00C_622D                           ; $620E: $28 $1D

    ret                                           ; $6210: $C9


jr_00C_6211:
    ld   a, [$D79C]                               ; $6211: $FA $9C $D7
    cp   $02                                      ; $6214: $FE $02
    jp   z, Jump_00C_62D0                         ; $6216: $CA $D0 $62

    ld   a, $01                                   ; $6219: $3E $01
    ld   [$D79C], a                               ; $621B: $EA $9C $D7
    ld   a, [$D795]                               ; $621E: $FA $95 $D7
    and  a                                        ; $6221: $A7
    jr   z, jr_00C_623D                           ; $6222: $28 $19

    inc  a                                        ; $6224: $3C
    ld   [$D795], a                               ; $6225: $EA $95 $D7
    cp   $20                                      ; $6228: $FE $20
    jr   z, jr_00C_622D                           ; $622A: $28 $01

    ret                                           ; $622C: $C9


jr_00C_622D:
    xor  a                                        ; $622D: $AF
    ld   [$D795], a                               ; $622E: $EA $95 $D7
    ld   [$D79C], a                               ; $6231: $EA $9C $D7
IF DEF(V11)
    ld   [$D79D], a                               ; v1.1 $624C
ENDC
    ld   a, $01                                   ; $6234: $3E $01
    ld   [$D2B4], a                               ; $6236: $EA $B4 $D2
    call Call_00C_64B5                            ; $6239: $CD $B5 $64
    ret                                           ; $623C: $C9


jr_00C_623D:
    ldh  a, [$FF81]                               ; $623D: $F0 $81
    and  a                                        ; $623F: $A7
    jr   nz, jr_00C_6246                          ; $6240: $20 $04

    call Call_00C_6D91                            ; $6242: $CD $91 $6D
    ret                                           ; $6245: $C9


jr_00C_6246:
    bit  0, a                                     ; $6246: $CB $47
    jp   z, Jump_00C_6253                         ; $6248: $CA $53 $62

    ld   a, $02                                   ; $624B: $3E $02
    ld   [$D79C], a                               ; $624D: $EA $9C $D7
    jp   Jump_00C_62D0                            ; $6250: $C3 $D0 $62


Jump_00C_6253:
    bit  2, a                                     ; $6253: $CB $57
IF DEF(V11)
    jp   z, V11_00C_628A                          ; v1.1 $6270
ELSE
    jp   z, Jump_00C_626F                         ; $6255: $CA $6F $62
ENDC

    call Call_00C_6C30                            ; $6258: $CD $30 $6C
    ld   a, [$D793]                               ; $625B: $FA $93 $D7
    cp   $07                                      ; $625E: $FE $07
    jr   z, jr_00C_6269                           ; $6260: $28 $07

    inc  a                                        ; $6262: $3C
    ld   [$D793], a                               ; $6263: $EA $93 $D7
    jp   Jump_00C_62D4                            ; $6266: $C3 $D4 $62


jr_00C_6269:
    xor  a                                        ; $6269: $AF
    ld   [$D793], a                               ; $626A: $EA $93 $D7
    jr   jr_00C_62D4                              ; $626D: $18 $65

IF DEF(V11)
V11_00C_628A:
    bit  3, a                                     ; v1.1 $628A
    jp   z, V11_00C_6297                          ; v1.1 $628C
    ld   a, $02                                   ; v1.1 $628F
    ld   [$D79C], a                               ; v1.1 $6291
    jp   Jump_00C_62D0                            ; v1.1 $6294
ENDC
Jump_00C_626F:
V11_00C_6297:
    bit  4, a                                     ; $626F: $CB $67
    jp   z, Jump_00C_6289                         ; $6271: $CA $89 $62

    ld   a, [$D793]                               ; $6274: $FA $93 $D7
    cp   $03                                      ; $6277: $FE $03
    ret  z                                        ; $6279: $C8

    cp   $07                                      ; $627A: $FE $07
    ret  z                                        ; $627C: $C8

    call Call_00C_6C30                            ; $627D: $CD $30 $6C
    ld   a, [$D793]                               ; $6280: $FA $93 $D7
    inc  a                                        ; $6283: $3C
    ld   [$D793], a                               ; $6284: $EA $93 $D7
    jr   jr_00C_62D4                              ; $6287: $18 $4B

Jump_00C_6289:
    bit  5, a                                     ; $6289: $CB $6F
    jp   z, Jump_00C_62A2                         ; $628B: $CA $A2 $62

    ld   a, [$D793]                               ; $628E: $FA $93 $D7
    and  a                                        ; $6291: $A7
    ret  z                                        ; $6292: $C8

    cp   $04                                      ; $6293: $FE $04
    ret  z                                        ; $6295: $C8

    call Call_00C_6C30                            ; $6296: $CD $30 $6C
    ld   a, [$D793]                               ; $6299: $FA $93 $D7
    dec  a                                        ; $629C: $3D
    ld   [$D793], a                               ; $629D: $EA $93 $D7
    jr   jr_00C_62D4                              ; $62A0: $18 $32

Jump_00C_62A2:
    bit  6, a                                     ; $62A2: $CB $77
    jp   z, Jump_00C_62BA                         ; $62A4: $CA $BA $62

    ld   a, [$D793]                               ; $62A7: $FA $93 $D7
    cp   $04                                      ; $62AA: $FE $04
    ret  c                                        ; $62AC: $D8

    call Call_00C_6C30                            ; $62AD: $CD $30 $6C
    ld   a, [$D793]                               ; $62B0: $FA $93 $D7
    sub  $04                                      ; $62B3: $D6 $04
    ld   [$D793], a                               ; $62B5: $EA $93 $D7
    jr   jr_00C_62D4                              ; $62B8: $18 $1A

Jump_00C_62BA:
    bit  7, a                                     ; $62BA: $CB $7F
    ret  z                                        ; $62BC: $C8

    ld   a, [$D793]                               ; $62BD: $FA $93 $D7
    cp   $04                                      ; $62C0: $FE $04
    ret  nc                                       ; $62C2: $D0

    call Call_00C_6C30                            ; $62C3: $CD $30 $6C
    ld   a, [$D793]                               ; $62C6: $FA $93 $D7
    add  $04                                      ; $62C9: $C6 $04
    ld   [$D793], a                               ; $62CB: $EA $93 $D7
    jr   jr_00C_62D4                              ; $62CE: $18 $04

Jump_00C_62D0:
    call Call_00C_636D                            ; $62D0: $CD $6D $63
    ret                                           ; $62D3: $C9


Jump_00C_62D4:
jr_00C_62D4:
    ld   a, $39                                   ; $62D4: $3E $39
    ld   [$D360], a                               ; $62D6: $EA $60 $D3
    ld   a, [$D793]                               ; $62D9: $FA $93 $D7
    and  a                                        ; $62DC: $A7
    jr   nz, jr_00C_62ED                          ; $62DD: $20 $0E

    call Call_00C_4680                            ; $62DF: $CD $80 $46
    ld   hl, $9C16                                ; $62E2: $21 $16 $9C
    ld   a, $06                                   ; $62E5: $3E $06
    ld   [hl+], a                                 ; $62E7: $22
    inc  a                                        ; $62E8: $3C
    ld   [hl+], a                                 ; $62E9: $22
    inc  a                                        ; $62EA: $3C
    ld   [hl], a                                  ; $62EB: $77
    ret                                           ; $62EC: $C9


jr_00C_62ED:
    cp   $01                                      ; $62ED: $FE $01
    jr   nz, jr_00C_62FF                          ; $62EF: $20 $0E

    call Call_00C_4680                            ; $62F1: $CD $80 $46
    ld   hl, $9C1A                                ; $62F4: $21 $1A $9C
    ld   a, $06                                   ; $62F7: $3E $06
    ld   [hl+], a                                 ; $62F9: $22
    inc  a                                        ; $62FA: $3C
    ld   [hl+], a                                 ; $62FB: $22
    inc  a                                        ; $62FC: $3C
    ld   [hl], a                                  ; $62FD: $77
    ret                                           ; $62FE: $C9


jr_00C_62FF:
    cp   $02                                      ; $62FF: $FE $02
    jr   nz, jr_00C_6314                          ; $6301: $20 $11

    call Call_00C_4680                            ; $6303: $CD $80 $46
    ld   hl, $9C1E                                ; $6306: $21 $1E $9C
    ld   a, $06                                   ; $6309: $3E $06
    ld   [hl+], a                                 ; $630B: $22
    inc  a                                        ; $630C: $3C
    ld   [hl], a                                  ; $630D: $77
    inc  a                                        ; $630E: $3C
    ld   hl, $9C00                                ; $630F: $21 $00 $9C
    ld   [hl], a                                  ; $6312: $77
    ret                                           ; $6313: $C9


jr_00C_6314:
    cp   $03                                      ; $6314: $FE $03
    jr   nz, jr_00C_6326                          ; $6316: $20 $0E

    call Call_00C_4680                            ; $6318: $CD $80 $46
    ld   hl, $9C02                                ; $631B: $21 $02 $9C
    ld   a, $06                                   ; $631E: $3E $06
    ld   [hl+], a                                 ; $6320: $22
    inc  a                                        ; $6321: $3C
    ld   [hl+], a                                 ; $6322: $22
    inc  a                                        ; $6323: $3C
    ld   [hl], a                                  ; $6324: $77
    ret                                           ; $6325: $C9


jr_00C_6326:
    cp   $04                                      ; $6326: $FE $04
    jr   nz, jr_00C_6338                          ; $6328: $20 $0E

    call Call_00C_4680                            ; $632A: $CD $80 $46
    ld   hl, $9C77                                ; $632D: $21 $77 $9C
    ld   a, $06                                   ; $6330: $3E $06
    ld   [hl+], a                                 ; $6332: $22
    inc  a                                        ; $6333: $3C
    ld   [hl+], a                                 ; $6334: $22
    inc  a                                        ; $6335: $3C
    ld   [hl], a                                  ; $6336: $77
    ret                                           ; $6337: $C9


jr_00C_6338:
    cp   $05                                      ; $6338: $FE $05
    jr   nz, jr_00C_634A                          ; $633A: $20 $0E

    call Call_00C_4680                            ; $633C: $CD $80 $46
    ld   hl, $9C7B                                ; $633F: $21 $7B $9C
    ld   a, $06                                   ; $6342: $3E $06
    ld   [hl+], a                                 ; $6344: $22
    inc  a                                        ; $6345: $3C
    ld   [hl+], a                                 ; $6346: $22
    inc  a                                        ; $6347: $3C
    ld   [hl], a                                  ; $6348: $77
    ret                                           ; $6349: $C9


jr_00C_634A:
    cp   $06                                      ; $634A: $FE $06
    jr   nz, jr_00C_635F                          ; $634C: $20 $11

    call Call_00C_4680                            ; $634E: $CD $80 $46
    ld   hl, $9C7F                                ; $6351: $21 $7F $9C
    ld   a, $06                                   ; $6354: $3E $06
    ld   [hl], a                                  ; $6356: $77
    inc  a                                        ; $6357: $3C
    ld   hl, $9C60                                ; $6358: $21 $60 $9C
    ld   [hl+], a                                 ; $635B: $22
    inc  a                                        ; $635C: $3C
    ld   [hl], a                                  ; $635D: $77
    ret                                           ; $635E: $C9


jr_00C_635F:
    call Call_00C_4680                            ; $635F: $CD $80 $46
    ld   hl, $9C63                                ; $6362: $21 $63 $9C
    ld   a, $06                                   ; $6365: $3E $06
    ld   [hl+], a                                 ; $6367: $22
    inc  a                                        ; $6368: $3C
    ld   [hl+], a                                 ; $6369: $22
    inc  a                                        ; $636A: $3C
    ld   [hl], a                                  ; $636B: $77
    ret                                           ; $636C: $C9


Call_00C_636D:
    ld   a, [$CF59]                               ; $636D: $FA $59 $CF
    ld   b, a                                     ; $6370: $47
    ld   a, [$D793]                               ; $6371: $FA $93 $D7
    ld   c, a                                     ; $6374: $4F
    and  a                                        ; $6375: $A7
    jr   nz, jr_00C_637C                          ; $6376: $20 $04

    ld   a, $2D                                   ; $6378: $3E $2D
    jr   jr_00C_63D7                              ; $637A: $18 $5B

jr_00C_637C:
    cp   $01                                      ; $637C: $FE $01
    jr   nz, jr_00C_6388                          ; $637E: $20 $08

    bit  0, b                                     ; $6380: $CB $40
    jr   z, jr_00C_63CC                           ; $6382: $28 $48

    ld   a, $2E                                   ; $6384: $3E $2E
    jr   jr_00C_63D7                              ; $6386: $18 $4F

jr_00C_6388:
    cp   $02                                      ; $6388: $FE $02
    jr   nz, jr_00C_6394                          ; $638A: $20 $08

    bit  1, b                                     ; $638C: $CB $48
    jr   z, jr_00C_63CC                           ; $638E: $28 $3C

    ld   a, $2F                                   ; $6390: $3E $2F
    jr   jr_00C_63D7                              ; $6392: $18 $43

jr_00C_6394:
    cp   $03                                      ; $6394: $FE $03
    jr   nz, jr_00C_63A0                          ; $6396: $20 $08

    bit  2, b                                     ; $6398: $CB $50
    jr   z, jr_00C_63CC                           ; $639A: $28 $30

    ld   a, $30                                   ; $639C: $3E $30
    jr   jr_00C_63D7                              ; $639E: $18 $37

jr_00C_63A0:
    cp   $04                                      ; $63A0: $FE $04
    jr   nz, jr_00C_63AC                          ; $63A2: $20 $08

    bit  3, b                                     ; $63A4: $CB $58
    jr   z, jr_00C_63CC                           ; $63A6: $28 $24

    ld   a, $31                                   ; $63A8: $3E $31
    jr   jr_00C_63D7                              ; $63AA: $18 $2B

jr_00C_63AC:
    cp   $05                                      ; $63AC: $FE $05
    jr   nz, jr_00C_63B8                          ; $63AE: $20 $08

    bit  4, b                                     ; $63B0: $CB $60
    jr   z, jr_00C_63CC                           ; $63B2: $28 $18

    ld   a, $32                                   ; $63B4: $3E $32
    jr   jr_00C_63D7                              ; $63B6: $18 $1F

jr_00C_63B8:
    cp   $06                                      ; $63B8: $FE $06
    jr   nz, jr_00C_63C4                          ; $63BA: $20 $08

    bit  5, b                                     ; $63BC: $CB $68
    jr   z, jr_00C_63CC                           ; $63BE: $28 $0C

    ld   a, $33                                   ; $63C0: $3E $33
    jr   jr_00C_63D7                              ; $63C2: $18 $13

jr_00C_63C4:
    bit  6, b                                     ; $63C4: $CB $70
    jr   z, jr_00C_63CC                           ; $63C6: $28 $04

    ld   a, $34                                   ; $63C8: $3E $34
    jr   jr_00C_63D7                              ; $63CA: $18 $0B

jr_00C_63CC:
    ld   a, $45                                   ; $63CC: $3E $45
    ld   [$D360], a                               ; $63CE: $EA $60 $D3
    ld   a, $01                                   ; $63D1: $3E $01
    ld   [$D79C], a                               ; $63D3: $EA $9C $D7
    ret                                           ; $63D6: $C9


jr_00C_63D7:
    ld   [$D360], a                               ; $63D7: $EA $60 $D3
    ld   a, c                                     ; $63DA: $79
    ld   [$C0A5], a                               ; $63DB: $EA $A5 $C0
    ld   a, $01                                   ; $63DE: $3E $01
    ld   [$D795], a                               ; $63E0: $EA $95 $D7
    ret                                           ; $63E3: $C9


    ld   a, [$CF59]                               ; $63E4: $FA $59 $CF
    ld   b, a                                     ; $63E7: $47
    ld   a, [$D793]                               ; $63E8: $FA $93 $D7
    ld   c, a                                     ; $63EB: $4F
    and  a                                        ; $63EC: $A7
    jr   nz, jr_00C_63F3                          ; $63ED: $20 $04

    ld   a, $2D                                   ; $63EF: $3E $2D
    jr   jr_00C_6449                              ; $63F1: $18 $56

jr_00C_63F3:
    cp   $01                                      ; $63F3: $FE $01
    jr   nz, jr_00C_63FF                          ; $63F5: $20 $08

    bit  0, b                                     ; $63F7: $CB $40
    jr   z, jr_00C_6443                           ; $63F9: $28 $48

    ld   a, $2E                                   ; $63FB: $3E $2E
    jr   jr_00C_6449                              ; $63FD: $18 $4A

jr_00C_63FF:
    cp   $02                                      ; $63FF: $FE $02
    jr   nz, jr_00C_640B                          ; $6401: $20 $08

    bit  1, b                                     ; $6403: $CB $48
    jr   z, jr_00C_6443                           ; $6405: $28 $3C

    ld   a, $2F                                   ; $6407: $3E $2F
    jr   jr_00C_6449                              ; $6409: $18 $3E

jr_00C_640B:
    cp   $03                                      ; $640B: $FE $03
    jr   nz, jr_00C_6417                          ; $640D: $20 $08

    bit  2, b                                     ; $640F: $CB $50
    jr   z, jr_00C_6443                           ; $6411: $28 $30

    ld   a, $30                                   ; $6413: $3E $30
    jr   jr_00C_6449                              ; $6415: $18 $32

jr_00C_6417:
    cp   $04                                      ; $6417: $FE $04
    jr   nz, jr_00C_6423                          ; $6419: $20 $08

    bit  3, b                                     ; $641B: $CB $58
    jr   z, jr_00C_6443                           ; $641D: $28 $24

    ld   a, $31                                   ; $641F: $3E $31
    jr   jr_00C_6449                              ; $6421: $18 $26

jr_00C_6423:
    cp   $05                                      ; $6423: $FE $05
    jr   nz, jr_00C_642F                          ; $6425: $20 $08

    bit  4, b                                     ; $6427: $CB $60
    jr   z, jr_00C_6443                           ; $6429: $28 $18

    ld   a, $32                                   ; $642B: $3E $32
    jr   jr_00C_6449                              ; $642D: $18 $1A

jr_00C_642F:
    cp   $06                                      ; $642F: $FE $06
    jr   nz, jr_00C_643B                          ; $6431: $20 $08

    bit  5, b                                     ; $6433: $CB $68
    jr   z, jr_00C_6443                           ; $6435: $28 $0C

    ld   a, $33                                   ; $6437: $3E $33
    jr   jr_00C_6449                              ; $6439: $18 $0E

jr_00C_643B:
    bit  6, b                                     ; $643B: $CB $70
    jr   z, jr_00C_6443                           ; $643D: $28 $04

    ld   a, $34                                   ; $643F: $3E $34
    jr   jr_00C_6449                              ; $6441: $18 $06

jr_00C_6443:
    ld   a, $45                                   ; $6443: $3E $45
    ld   [$D360], a                               ; $6445: $EA $60 $D3
    ret                                           ; $6448: $C9


jr_00C_6449:
    ld   [$D360], a                               ; $6449: $EA $60 $D3
    ld   a, c                                     ; $644C: $79
    ld   [$C0A5], a                               ; $644D: $EA $A5 $C0
    ret                                           ; $6450: $C9


Call_00C_6451:
    ld   a, $01                                   ; $6451: $3E $01

jr_00C_6453:
    dec  a                                        ; $6453: $3D
    jr   nz, jr_00C_6453                          ; $6454: $20 $FD

    ldh  a, [rLCDC]                               ; $6456: $F0 $40
    and  $DE                                      ; $6458: $E6 $DE
    or   $08                                      ; $645A: $F6 $08
    ldh  [rLCDC], a                               ; $645C: $E0 $40
    ldh  a, [rLCDC]                               ; $645E: $F0 $40
    or   $01                                      ; $6460: $F6 $01
    ldh  [rLCDC], a                               ; $6462: $E0 $40
    ld   a, [$D510]                               ; $6464: $FA $10 $D5
    ldh  [rSCX], a                                ; $6467: $E0 $43
    ld   a, $B0                                   ; $6469: $3E $B0
    ldh  [rSCY], a                                ; $646B: $E0 $42
    ret                                           ; $646D: $C9


Call_00C_646E:
    ldh  a, [rLCDC]                               ; $646E: $F0 $40
    and  $C7                                      ; $6470: $E6 $C7
    ldh  [rLCDC], a                               ; $6472: $E0 $40
    call Call_000_2436                            ; $6474: $CD $36 $24
    ld   a, [$D780]                               ; $6477: $FA $80 $D7
    and  a                                        ; $647A: $A7
    ret  z                                        ; $647B: $C8

    ld   [$CFD1], a                               ; $647C: $EA $D1 $CF
    ld   a, $09                                   ; $647F: $3E $09
    ld   [$C0A0], a                               ; $6481: $EA $A0 $C0
    ld   [$D2D4], a                               ; $6484: $EA $D4 $D2
    xor  a                                        ; $6487: $AF
    ldh  [rSCX], a                                ; $6488: $E0 $43
    ldh  [rSCY], a                                ; $648A: $E0 $42
    ld   [$D780], a                               ; $648C: $EA $80 $D7
    ld   [$D540], a                               ; $648F: $EA $40 $D5
    ld   [$D270], a                               ; $6492: $EA $70 $D2
    ld   [$D271], a                               ; $6495: $EA $71 $D2
    ret                                           ; $6498: $C9


Call_00C_6499:
    ld   a, h                                     ; $6499: $7C
    ld   [$D52E], a                               ; $649A: $EA $2E $D5
    ld   a, l                                     ; $649D: $7D
    ld   [$D52F], a                               ; $649E: $EA $2F $D5
    ld   a, b                                     ; $64A1: $78
    ld   [$D530], a                               ; $64A2: $EA $30 $D5
    ld   a, c                                     ; $64A5: $79
    ld   [$D531], a                               ; $64A6: $EA $31 $D5
    ld   a, d                                     ; $64A9: $7A
    ld   [$D696], a                               ; $64AA: $EA $96 $D6
    ld   a, e                                     ; $64AD: $7B
    ld   [$D697], a                               ; $64AE: $EA $97 $D6
    call FarCopy                                  ; $64B1: $CD $74 $22
    ret                                           ; $64B4: $C9


Call_00C_64B5:
    ld   a, [$D767]                               ; $64B5: $FA $67 $D7
    inc  a                                        ; $64B8: $3C
    ld   [$D767], a                               ; $64B9: $EA $67 $D7
    ret                                           ; $64BC: $C9


Call_00C_64BD:
    ld   a, [$D76D]                               ; $64BD: $FA $6D $D7
    and  a                                        ; $64C0: $A7
    jr   z, jr_00C_64D3                           ; $64C1: $28 $10

    ldh  a, [$FF81]                               ; $64C3: $F0 $81
    bit  0, a                                     ; $64C5: $CB $47
    ret  z                                        ; $64C7: $C8

    ld   a, $3D                                   ; $64C8: $3E $3D
    ld   [$D360], a                               ; $64CA: $EA $60 $D3
    ld   a, $02                                   ; $64CD: $3E $02
    ld   [$D76D], a                               ; $64CF: $EA $6D $D7
    ret                                           ; $64D2: $C9


jr_00C_64D3:
    ld   a, [$D776]                               ; $64D3: $FA $76 $D7
    and  a                                        ; $64D6: $A7
    jr   z, jr_00C_64E9                           ; $64D7: $28 $10

    ldh  a, [$FF81]                               ; $64D9: $F0 $81
    bit  0, a                                     ; $64DB: $CB $47
    ret  z                                        ; $64DD: $C8

    ld   a, $02                                   ; $64DE: $3E $02
    ld   [$D776], a                               ; $64E0: $EA $76 $D7
    ld   a, $3D                                   ; $64E3: $3E $3D
    ld   [$D360], a                               ; $64E5: $EA $60 $D3
    ret                                           ; $64E8: $C9


jr_00C_64E9:
    ldh  a, [$FF81]                               ; $64E9: $F0 $81
    bit  0, a                                     ; $64EB: $CB $47
    ret  z                                        ; $64ED: $C8

    ld   a, $10                                   ; $64EE: $3E $10
    ld   [$D775], a                               ; $64F0: $EA $75 $D7
    ret                                           ; $64F3: $C9


    call Call_00C_4680                            ; $64F4: $CD $80 $46
    ld   hl, $9C00                                ; $64F7: $21 $00 $9C
    ld   a, $0C                                   ; $64FA: $3E $0C
    ld   [hl+], a                                 ; $64FC: $22
    ld   [hl], a                                  ; $64FD: $77
    ld   hl, $9C20                                ; $64FE: $21 $20 $9C
    ld   a, $A2                                   ; $6501: $3E $A2
    ld   [hl+], a                                 ; $6503: $22
    ld   a, $09                                   ; $6504: $3E $09
    ld   [hl], a                                  ; $6506: $77
    call Call_00C_4680                            ; $6507: $CD $80 $46
    ld   hl, $9C40                                ; $650A: $21 $40 $9C
    ld   a, $A5                                   ; $650D: $3E $A5
    ld   [hl+], a                                 ; $650F: $22
    ld   a, $09                                   ; $6510: $3E $09
    ld   [hl], a                                  ; $6512: $77
    ld   hl, $9C60                                ; $6513: $21 $60 $9C
    ld   a, $0A                                   ; $6516: $3E $0A
    ld   [hl+], a                                 ; $6518: $22
    ld   [hl], a                                  ; $6519: $77
    call Call_00C_4680                            ; $651A: $CD $80 $46
    ld   hl, $9C80                                ; $651D: $21 $80 $9C
    ld   a, $E1                                   ; $6520: $3E $E1
    ld   [hl+], a                                 ; $6522: $22
    ld   a, $E2                                   ; $6523: $3E $E2
    ld   [hl], a                                  ; $6525: $77
    ld   hl, $9CA0                                ; $6526: $21 $A0 $9C
    ld   a, $E4                                   ; $6529: $3E $E4
    ld   [hl+], a                                 ; $652B: $22
    ld   a, $E5                                   ; $652C: $3E $E5
    ld   [hl], a                                  ; $652E: $77
    call Call_00C_4680                            ; $652F: $CD $80 $46
    ld   hl, $9CC0                                ; $6532: $21 $C0 $9C
    ld   a, $0B                                   ; $6535: $3E $0B
    ld   [hl+], a                                 ; $6537: $22
    ld   [hl], a                                  ; $6538: $77
    ld   hl, $9CE0                                ; $6539: $21 $E0 $9C
    ld   a, $0F                                   ; $653C: $3E $0F
    ld   [hl+], a                                 ; $653E: $22
    ld   a, $72                                   ; $653F: $3E $72
    ld   [hl], a                                  ; $6541: $77
    ret                                           ; $6542: $C9


    call Call_00C_4680                            ; $6543: $CD $80 $46
    ld   hl, $9C02                                ; $6546: $21 $02 $9C
    ld   a, $0C                                   ; $6549: $3E $0C
    ld   [hl+], a                                 ; $654B: $22
    ld   [hl], a                                  ; $654C: $77
    ld   hl, $9C22                                ; $654D: $21 $22 $9C
    ld   a, $B3                                   ; $6550: $3E $B3
    ld   [hl+], a                                 ; $6552: $22
    ld   a, $B4                                   ; $6553: $3E $B4
    ld   [hl], a                                  ; $6555: $77
    call Call_00C_4680                            ; $6556: $CD $80 $46
    ld   hl, $9C42                                ; $6559: $21 $42 $9C
    ld   a, $B6                                   ; $655C: $3E $B6
    ld   [hl+], a                                 ; $655E: $22
    ld   a, $B7                                   ; $655F: $3E $B7
    ld   [hl], a                                  ; $6561: $77
    ld   hl, $9C62                                ; $6562: $21 $62 $9C
    ld   a, $0A                                   ; $6565: $3E $0A
    ld   [hl+], a                                 ; $6567: $22
    ld   [hl], a                                  ; $6568: $77
    call Call_00C_4680                            ; $6569: $CD $80 $46
    ld   hl, $9C82                                ; $656C: $21 $82 $9C
    ld   a, $09                                   ; $656F: $3E $09
    ld   [hl+], a                                 ; $6571: $22
    ld   a, $F0                                   ; $6572: $3E $F0
    ld   [hl], a                                  ; $6574: $77
    ld   hl, $9CA2                                ; $6575: $21 $A2 $9C
    ld   a, $09                                   ; $6578: $3E $09
    ld   [hl+], a                                 ; $657A: $22
    ld   a, $F3                                   ; $657B: $3E $F3
    ld   [hl], a                                  ; $657D: $77
    call Call_00C_4680                            ; $657E: $CD $80 $46
    ld   hl, $9CC2                                ; $6581: $21 $C2 $9C
    ld   a, $0B                                   ; $6584: $3E $0B
    ld   [hl+], a                                 ; $6586: $22
    ld   [hl], a                                  ; $6587: $77
    ld   hl, $9CE2                                ; $6588: $21 $E2 $9C
    ld   a, $73                                   ; $658B: $3E $73
    ld   [hl+], a                                 ; $658D: $22
    ld   a, $74                                   ; $658E: $3E $74
    ld   [hl], a                                  ; $6590: $77
    ret                                           ; $6591: $C9


    call Call_00C_4680                            ; $6592: $CD $80 $46
    ld   hl, $9C04                                ; $6595: $21 $04 $9C
    ld   a, $0C                                   ; $6598: $3E $0C
    ld   [hl+], a                                 ; $659A: $22
    ld   [hl], a                                  ; $659B: $77
    ld   hl, $9C24                                ; $659C: $21 $24 $9C
    ld   a, $B5                                   ; $659F: $3E $B5
    ld   [hl+], a                                 ; $65A1: $22
    ld   a, $09                                   ; $65A2: $3E $09
    ld   [hl], a                                  ; $65A4: $77
    call Call_00C_4680                            ; $65A5: $CD $80 $46
    ld   hl, $9C44                                ; $65A8: $21 $44 $9C
    ld   a, $B8                                   ; $65AB: $3E $B8
    ld   [hl+], a                                 ; $65AD: $22
    ld   a, $09                                   ; $65AE: $3E $09
    ld   [hl], a                                  ; $65B0: $77
    ld   hl, $9C64                                ; $65B1: $21 $64 $9C
    ld   a, $0A                                   ; $65B4: $3E $0A
    ld   [hl+], a                                 ; $65B6: $22
    ld   [hl], a                                  ; $65B7: $77
    call Call_00C_4680                            ; $65B8: $CD $80 $46
    ld   hl, $9C84                                ; $65BB: $21 $84 $9C
    ld   a, $F1                                   ; $65BE: $3E $F1
    ld   [hl+], a                                 ; $65C0: $22
    ld   a, $F2                                   ; $65C1: $3E $F2
    ld   [hl], a                                  ; $65C3: $77
    ld   hl, $9CA4                                ; $65C4: $21 $A4 $9C
    ld   a, $F4                                   ; $65C7: $3E $F4
    ld   [hl+], a                                 ; $65C9: $22
    ld   a, $F5                                   ; $65CA: $3E $F5
    ld   [hl], a                                  ; $65CC: $77
    call Call_00C_4680                            ; $65CD: $CD $80 $46
    ld   hl, $9CC4                                ; $65D0: $21 $C4 $9C
    ld   a, $0B                                   ; $65D3: $3E $0B
    ld   [hl+], a                                 ; $65D5: $22
    ld   [hl], a                                  ; $65D6: $77
    ld   hl, $9CE4                                ; $65D7: $21 $E4 $9C
    ld   a, $75                                   ; $65DA: $3E $75
    ld   [hl+], a                                 ; $65DC: $22
    ld   a, $76                                   ; $65DD: $3E $76
    ld   [hl], a                                  ; $65DF: $77
    ret                                           ; $65E0: $C9


    call Call_00C_4680                            ; $65E1: $CD $80 $46
    ld   hl, $9C06                                ; $65E4: $21 $06 $9C
    ld   a, $0C                                   ; $65E7: $3E $0C
    ld   [hl+], a                                 ; $65E9: $22
    ld   a, $09                                   ; $65EA: $3E $09
    ld   [hl], a                                  ; $65EC: $77
    ld   hl, $9C26                                ; $65ED: $21 $26 $9C
    ld   a, $7F                                   ; $65F0: $3E $7F
    ld   [hl+], a                                 ; $65F2: $22
    ld   a, $09                                   ; $65F3: $3E $09
    ld   [hl], a                                  ; $65F5: $77
    call Call_00C_4680                            ; $65F6: $CD $80 $46
    ld   hl, $9C46                                ; $65F9: $21 $46 $9C
    ld   a, $7F                                   ; $65FC: $3E $7F
    ld   [hl+], a                                 ; $65FE: $22
    ld   a, $09                                   ; $65FF: $3E $09
    ld   [hl], a                                  ; $6601: $77
    ld   hl, $9C66                                ; $6602: $21 $66 $9C
    ld   a, $0A                                   ; $6605: $3E $0A
    ld   [hl+], a                                 ; $6607: $22
    ld   a, $09                                   ; $6608: $3E $09
    ld   [hl], a                                  ; $660A: $77
    call Call_00C_4680                            ; $660B: $CD $80 $46
    ld   hl, $9C86                                ; $660E: $21 $86 $9C
    ld   a, $09                                   ; $6611: $3E $09
    ld   [hl+], a                                 ; $6613: $22
    ld   [hl], a                                  ; $6614: $77
    ld   hl, $9CA6                                ; $6615: $21 $A6 $9C
    ld   a, $09                                   ; $6618: $3E $09
    ld   [hl+], a                                 ; $661A: $22
    ld   [hl], a                                  ; $661B: $77
    call Call_00C_4680                            ; $661C: $CD $80 $46
    ld   hl, $9CC6                                ; $661F: $21 $C6 $9C
    ld   a, $0B                                   ; $6622: $3E $0B
    ld   [hl+], a                                 ; $6624: $22
    ld   a, $0E                                   ; $6625: $3E $0E
    ld   [hl], a                                  ; $6627: $77
    ld   hl, $9CE6                                ; $6628: $21 $E6 $9C
    ld   a, $72                                   ; $662B: $3E $72
    ld   [hl+], a                                 ; $662D: $22
    ld   a, $73                                   ; $662E: $3E $73
    ld   [hl], a                                  ; $6630: $77
    ret                                           ; $6631: $C9


Call_00C_6632:
    ld   a, $7F                                   ; $6632: $3E $7F
    ld   hl, $9C3A                                ; $6634: $21 $3A $9C
    ld   [hl+], a                                 ; $6637: $22
    ld   [hl+], a                                 ; $6638: $22
    ld   [hl], a                                  ; $6639: $77
    ld   hl, $9C5A                                ; $663A: $21 $5A $9C
    ld   [hl+], a                                 ; $663D: $22
    ld   [hl+], a                                 ; $663E: $22
    ld   [hl], a                                  ; $663F: $77

Call_00C_6640:
    ld   a, $7F                                   ; $6640: $3E $7F
    ld   hl, $9C3E                                ; $6642: $21 $3E $9C
    ld   [hl+], a                                 ; $6645: $22
    ld   [hl], a                                  ; $6646: $77
    ld   hl, $9C5E                                ; $6647: $21 $5E $9C
    ld   [hl+], a                                 ; $664A: $22
    ld   [hl], a                                  ; $664B: $77

Call_00C_664C:
    ld   a, $7F                                   ; $664C: $3E $7F
    ld   hl, $9C97                                ; $664E: $21 $97 $9C
    ld   [hl+], a                                 ; $6651: $22
    ld   [hl+], a                                 ; $6652: $22
    ld   [hl], a                                  ; $6653: $77
    ld   hl, $9CB7                                ; $6654: $21 $B7 $9C
    ld   [hl+], a                                 ; $6657: $22
    ld   [hl+], a                                 ; $6658: $22
    ld   [hl], a                                  ; $6659: $77

Call_00C_665A:
    ld   a, $7F                                   ; $665A: $3E $7F
    ld   hl, $9C9B                                ; $665C: $21 $9B $9C
    ld   [hl+], a                                 ; $665F: $22
    ld   [hl+], a                                 ; $6660: $22
    ld   [hl], a                                  ; $6661: $77
    ld   hl, $9CBB                                ; $6662: $21 $BB $9C
    ld   [hl+], a                                 ; $6665: $22
    ld   [hl+], a                                 ; $6666: $22
    ld   [hl], a                                  ; $6667: $77

Call_00C_6668:
    ld   a, $7F                                   ; $6668: $3E $7F
    ld   hl, $9C9F                                ; $666A: $21 $9F $9C
    ld   [hl], a                                  ; $666D: $77
    ld   hl, $9CBF                                ; $666E: $21 $BF $9C
    ld   [hl], a                                  ; $6671: $77
    ret                                           ; $6672: $C9


Call_00C_6673:
    call Call_00C_4680                            ; $6673: $CD $80 $46
    ld   hl, $9C00                                ; $6676: $21 $00 $9C
    ld   a, $0C                                   ; $6679: $3E $0C
    ld   [hl+], a                                 ; $667B: $22
    ld   [hl], a                                  ; $667C: $77
    ld   hl, $9C20                                ; $667D: $21 $20 $9C
    ld   a, $7F                                   ; $6680: $3E $7F
    ld   [hl+], a                                 ; $6682: $22
    ld   a, $09                                   ; $6683: $3E $09
    ld   [hl], a                                  ; $6685: $77
    call Call_00C_4680                            ; $6686: $CD $80 $46
    ld   hl, $9C40                                ; $6689: $21 $40 $9C
    ld   a, $7F                                   ; $668C: $3E $7F
    ld   [hl+], a                                 ; $668E: $22
    ld   a, $09                                   ; $668F: $3E $09
    ld   [hl], a                                  ; $6691: $77
    ld   hl, $9C60                                ; $6692: $21 $60 $9C
    ld   a, $0A                                   ; $6695: $3E $0A
    ld   [hl+], a                                 ; $6697: $22
    ld   [hl], a                                  ; $6698: $77
    call Call_00C_4680                            ; $6699: $CD $80 $46
    ld   hl, $9C80                                ; $669C: $21 $80 $9C
    ld   a, $7F                                   ; $669F: $3E $7F
    ld   [hl+], a                                 ; $66A1: $22
    ld   [hl], a                                  ; $66A2: $77
    ld   hl, $9CA0                                ; $66A3: $21 $A0 $9C
    ld   a, $7F                                   ; $66A6: $3E $7F
    ld   [hl+], a                                 ; $66A8: $22
    ld   [hl], a                                  ; $66A9: $77
    call Call_00C_4680                            ; $66AA: $CD $80 $46
    ld   hl, $9CC0                                ; $66AD: $21 $C0 $9C
    ld   a, $0B                                   ; $66B0: $3E $0B
    ld   [hl+], a                                 ; $66B2: $22
    ld   [hl], a                                  ; $66B3: $77
    ld   hl, $9CE0                                ; $66B4: $21 $E0 $9C
    ld   a, $0F                                   ; $66B7: $3E $0F
    ld   [hl+], a                                 ; $66B9: $22
    ld   a, $72                                   ; $66BA: $3E $72
    ld   [hl], a                                  ; $66BC: $77
    ret                                           ; $66BD: $C9


Call_00C_66BE:
    call Call_00C_4680                            ; $66BE: $CD $80 $46
    ld   hl, $9C02                                ; $66C1: $21 $02 $9C
    ld   a, $0C                                   ; $66C4: $3E $0C
    ld   [hl+], a                                 ; $66C6: $22
    ld   [hl], a                                  ; $66C7: $77
    ld   hl, $9C22                                ; $66C8: $21 $22 $9C
    ld   a, $7F                                   ; $66CB: $3E $7F
    ld   [hl+], a                                 ; $66CD: $22
    ld   [hl], a                                  ; $66CE: $77
    call Call_00C_4680                            ; $66CF: $CD $80 $46
    ld   hl, $9C42                                ; $66D2: $21 $42 $9C
    ld   a, $7F                                   ; $66D5: $3E $7F
    ld   [hl+], a                                 ; $66D7: $22
    ld   [hl], a                                  ; $66D8: $77
    ld   hl, $9C62                                ; $66D9: $21 $62 $9C
    ld   a, $0A                                   ; $66DC: $3E $0A
    ld   [hl+], a                                 ; $66DE: $22
    ld   [hl], a                                  ; $66DF: $77
    call Call_00C_4680                            ; $66E0: $CD $80 $46
    ld   hl, $9C82                                ; $66E3: $21 $82 $9C
    ld   a, $09                                   ; $66E6: $3E $09
    ld   [hl+], a                                 ; $66E8: $22
    ld   a, $7F                                   ; $66E9: $3E $7F
    ld   [hl], a                                  ; $66EB: $77
    ld   hl, $9CA2                                ; $66EC: $21 $A2 $9C
    ld   a, $09                                   ; $66EF: $3E $09
    ld   [hl+], a                                 ; $66F1: $22
    ld   a, $7F                                   ; $66F2: $3E $7F
    ld   [hl], a                                  ; $66F4: $77
    call Call_00C_4680                            ; $66F5: $CD $80 $46
    ld   hl, $9CC2                                ; $66F8: $21 $C2 $9C
    ld   a, $0B                                   ; $66FB: $3E $0B
    ld   [hl+], a                                 ; $66FD: $22
    ld   [hl], a                                  ; $66FE: $77
    ld   hl, $9CE2                                ; $66FF: $21 $E2 $9C
    ld   a, $73                                   ; $6702: $3E $73
    ld   [hl+], a                                 ; $6704: $22
    ld   a, $74                                   ; $6705: $3E $74
    ld   [hl], a                                  ; $6707: $77
    ret                                           ; $6708: $C9


Call_00C_6709:
    call Call_00C_4680                            ; $6709: $CD $80 $46
    ld   hl, $9C04                                ; $670C: $21 $04 $9C
    ld   a, $0C                                   ; $670F: $3E $0C
    ld   [hl+], a                                 ; $6711: $22
    ld   [hl], a                                  ; $6712: $77
    ld   hl, $9C24                                ; $6713: $21 $24 $9C
    ld   a, $7F                                   ; $6716: $3E $7F
    ld   [hl+], a                                 ; $6718: $22
    ld   a, $09                                   ; $6719: $3E $09
    ld   [hl], a                                  ; $671B: $77
    call Call_00C_4680                            ; $671C: $CD $80 $46
    ld   hl, $9C44                                ; $671F: $21 $44 $9C
    ld   a, $7F                                   ; $6722: $3E $7F
    ld   [hl+], a                                 ; $6724: $22
    ld   a, $09                                   ; $6725: $3E $09
    ld   [hl], a                                  ; $6727: $77
    ld   hl, $9C64                                ; $6728: $21 $64 $9C
    ld   a, $0A                                   ; $672B: $3E $0A
    ld   [hl+], a                                 ; $672D: $22
    ld   [hl], a                                  ; $672E: $77
    call Call_00C_4680                            ; $672F: $CD $80 $46
    ld   hl, $9C84                                ; $6732: $21 $84 $9C
    ld   a, $7F                                   ; $6735: $3E $7F
    ld   [hl+], a                                 ; $6737: $22
    ld   [hl], a                                  ; $6738: $77
    ld   hl, $9CA4                                ; $6739: $21 $A4 $9C
    ld   a, $7F                                   ; $673C: $3E $7F
    ld   [hl+], a                                 ; $673E: $22
    ld   [hl], a                                  ; $673F: $77
    call Call_00C_4680                            ; $6740: $CD $80 $46
    ld   hl, $9CC4                                ; $6743: $21 $C4 $9C
    ld   a, $0B                                   ; $6746: $3E $0B
    ld   [hl+], a                                 ; $6748: $22
    ld   [hl], a                                  ; $6749: $77
    ld   hl, $9CE4                                ; $674A: $21 $E4 $9C
    ld   a, $75                                   ; $674D: $3E $75
    ld   [hl+], a                                 ; $674F: $22
    ld   a, $76                                   ; $6750: $3E $76
    ld   [hl], a                                  ; $6752: $77
    ret                                           ; $6753: $C9


Call_00C_6754:
    call Call_00C_4680                            ; $6754: $CD $80 $46
    ld   hl, $9C06                                ; $6757: $21 $06 $9C
    ld   a, $0C                                   ; $675A: $3E $0C
    ld   [hl+], a                                 ; $675C: $22
    ld   a, $09                                   ; $675D: $3E $09
    ld   [hl], a                                  ; $675F: $77
    ld   hl, $9C26                                ; $6760: $21 $26 $9C
    ld   a, $7F                                   ; $6763: $3E $7F
    ld   [hl+], a                                 ; $6765: $22
    ld   a, $09                                   ; $6766: $3E $09
    ld   [hl], a                                  ; $6768: $77
    call Call_00C_4680                            ; $6769: $CD $80 $46
    ld   hl, $9C46                                ; $676C: $21 $46 $9C
    ld   a, $7F                                   ; $676F: $3E $7F
    ld   [hl+], a                                 ; $6771: $22
    ld   a, $09                                   ; $6772: $3E $09
    ld   [hl], a                                  ; $6774: $77
    ld   hl, $9C66                                ; $6775: $21 $66 $9C
    ld   a, $0A                                   ; $6778: $3E $0A
    ld   [hl+], a                                 ; $677A: $22
    ld   a, $09                                   ; $677B: $3E $09
    ld   [hl], a                                  ; $677D: $77
    call Call_00C_4680                            ; $677E: $CD $80 $46
    ld   hl, $9C86                                ; $6781: $21 $86 $9C
    ld   a, $09                                   ; $6784: $3E $09
    ld   [hl+], a                                 ; $6786: $22
    ld   [hl], a                                  ; $6787: $77
    ld   hl, $9CA6                                ; $6788: $21 $A6 $9C
    ld   a, $09                                   ; $678B: $3E $09
    ld   [hl+], a                                 ; $678D: $22
    ld   [hl], a                                  ; $678E: $77
    call Call_00C_4680                            ; $678F: $CD $80 $46
    ld   hl, $9CC6                                ; $6792: $21 $C6 $9C
    ld   a, $0B                                   ; $6795: $3E $0B
    ld   [hl+], a                                 ; $6797: $22
    ld   a, $0E                                   ; $6798: $3E $0E
    ld   [hl], a                                  ; $679A: $77
    ld   hl, $9CE6                                ; $679B: $21 $E6 $9C
    ld   a, $72                                   ; $679E: $3E $72
    ld   [hl+], a                                 ; $67A0: $22
    ld   a, $73                                   ; $67A1: $3E $73
    ld   [hl], a                                  ; $67A3: $77
    ret                                           ; $67A4: $C9


Call_00C_67A5:
    call Call_00C_4680                            ; $67A5: $CD $80 $46
    ld   hl, $9C00                                ; $67A8: $21 $00 $9C
    ld   a, $0C                                   ; $67AB: $3E $0C
    ld   [hl+], a                                 ; $67AD: $22
    ld   [hl], a                                  ; $67AE: $77
    ld   hl, $9C20                                ; $67AF: $21 $20 $9C
    ld   a, $A2                                   ; $67B2: $3E $A2
    ld   [hl+], a                                 ; $67B4: $22
    ld   a, $09                                   ; $67B5: $3E $09
    ld   [hl], a                                  ; $67B7: $77
    call Call_00C_4680                            ; $67B8: $CD $80 $46
    ld   hl, $9C40                                ; $67BB: $21 $40 $9C
    ld   a, $A5                                   ; $67BE: $3E $A5
    ld   [hl+], a                                 ; $67C0: $22
    ld   a, $09                                   ; $67C1: $3E $09
    ld   [hl], a                                  ; $67C3: $77
    ld   hl, $9C60                                ; $67C4: $21 $60 $9C
    ld   a, $0A                                   ; $67C7: $3E $0A
    ld   [hl+], a                                 ; $67C9: $22
    ld   [hl], a                                  ; $67CA: $77
    call Call_00C_4680                            ; $67CB: $CD $80 $46
    ld   hl, $9C80                                ; $67CE: $21 $80 $9C
    ld   a, $7F                                   ; $67D1: $3E $7F
    ld   [hl+], a                                 ; $67D3: $22
    ld   [hl], a                                  ; $67D4: $77
    ld   hl, $9CA0                                ; $67D5: $21 $A0 $9C
    ld   a, $7F                                   ; $67D8: $3E $7F
    ld   [hl+], a                                 ; $67DA: $22
    ld   [hl], a                                  ; $67DB: $77
    call Call_00C_4680                            ; $67DC: $CD $80 $46
    ld   hl, $9CC0                                ; $67DF: $21 $C0 $9C
    ld   a, $0B                                   ; $67E2: $3E $0B
    ld   [hl+], a                                 ; $67E4: $22
    ld   [hl], a                                  ; $67E5: $77
    ld   hl, $9CE0                                ; $67E6: $21 $E0 $9C
    ld   a, $0F                                   ; $67E9: $3E $0F
    ld   [hl+], a                                 ; $67EB: $22
    ld   a, $72                                   ; $67EC: $3E $72
    ld   [hl], a                                  ; $67EE: $77
    ret                                           ; $67EF: $C9


Call_00C_67F0:
    call Call_00C_4680                            ; $67F0: $CD $80 $46
    ld   hl, $9C02                                ; $67F3: $21 $02 $9C
    ld   a, $0C                                   ; $67F6: $3E $0C
    ld   [hl+], a                                 ; $67F8: $22
    ld   [hl], a                                  ; $67F9: $77
    ld   hl, $9C22                                ; $67FA: $21 $22 $9C
    ld   a, $B3                                   ; $67FD: $3E $B3
    ld   [hl+], a                                 ; $67FF: $22
    ld   a, $B4                                   ; $6800: $3E $B4
    ld   [hl], a                                  ; $6802: $77
    call Call_00C_4680                            ; $6803: $CD $80 $46
    ld   hl, $9C42                                ; $6806: $21 $42 $9C
    ld   a, $B6                                   ; $6809: $3E $B6
    ld   [hl+], a                                 ; $680B: $22
    ld   a, $B7                                   ; $680C: $3E $B7
    ld   [hl], a                                  ; $680E: $77
    ld   hl, $9C62                                ; $680F: $21 $62 $9C
    ld   a, $0A                                   ; $6812: $3E $0A
    ld   [hl+], a                                 ; $6814: $22
    ld   [hl], a                                  ; $6815: $77
    call Call_00C_4680                            ; $6816: $CD $80 $46
    ld   hl, $9C82                                ; $6819: $21 $82 $9C
    ld   a, $09                                   ; $681C: $3E $09
    ld   [hl+], a                                 ; $681E: $22
    ld   a, $7F                                   ; $681F: $3E $7F
    ld   [hl], a                                  ; $6821: $77
    ld   hl, $9CA2                                ; $6822: $21 $A2 $9C
    ld   a, $09                                   ; $6825: $3E $09
    ld   [hl+], a                                 ; $6827: $22
    ld   a, $7F                                   ; $6828: $3E $7F
    ld   [hl], a                                  ; $682A: $77
    call Call_00C_4680                            ; $682B: $CD $80 $46
    ld   hl, $9CC2                                ; $682E: $21 $C2 $9C
    ld   a, $0B                                   ; $6831: $3E $0B
    ld   [hl+], a                                 ; $6833: $22
    ld   [hl], a                                  ; $6834: $77
    ld   hl, $9CE2                                ; $6835: $21 $E2 $9C
    ld   a, $73                                   ; $6838: $3E $73
    ld   [hl+], a                                 ; $683A: $22
    ld   a, $74                                   ; $683B: $3E $74
    ld   [hl], a                                  ; $683D: $77
    ret                                           ; $683E: $C9


Call_00C_683F:
    call Call_00C_4680                            ; $683F: $CD $80 $46
    ld   hl, $9C04                                ; $6842: $21 $04 $9C
    ld   a, $0C                                   ; $6845: $3E $0C
    ld   [hl+], a                                 ; $6847: $22
    ld   [hl], a                                  ; $6848: $77
    ld   hl, $9C24                                ; $6849: $21 $24 $9C
    ld   a, $B5                                   ; $684C: $3E $B5
    ld   [hl+], a                                 ; $684E: $22
    ld   a, $09                                   ; $684F: $3E $09
    ld   [hl], a                                  ; $6851: $77
    call Call_00C_4680                            ; $6852: $CD $80 $46
    ld   hl, $9C44                                ; $6855: $21 $44 $9C
    ld   a, $B8                                   ; $6858: $3E $B8
    ld   [hl+], a                                 ; $685A: $22
    ld   a, $09                                   ; $685B: $3E $09
    ld   [hl], a                                  ; $685D: $77
    ld   hl, $9C64                                ; $685E: $21 $64 $9C
    ld   a, $0A                                   ; $6861: $3E $0A
    ld   [hl+], a                                 ; $6863: $22
    ld   [hl], a                                  ; $6864: $77
    call Call_00C_4680                            ; $6865: $CD $80 $46
    ld   hl, $9C84                                ; $6868: $21 $84 $9C
    ld   a, $7F                                   ; $686B: $3E $7F
    ld   [hl+], a                                 ; $686D: $22
    ld   [hl], a                                  ; $686E: $77
    ld   hl, $9CA4                                ; $686F: $21 $A4 $9C
    ld   a, $7F                                   ; $6872: $3E $7F
    ld   [hl+], a                                 ; $6874: $22
    ld   [hl], a                                  ; $6875: $77
    call Call_00C_4680                            ; $6876: $CD $80 $46
    ld   hl, $9CC4                                ; $6879: $21 $C4 $9C
    ld   a, $0B                                   ; $687C: $3E $0B
    ld   [hl+], a                                 ; $687E: $22
    ld   [hl], a                                  ; $687F: $77
    ld   hl, $9CE4                                ; $6880: $21 $E4 $9C
    ld   a, $75                                   ; $6883: $3E $75
    ld   [hl+], a                                 ; $6885: $22
    ld   a, $76                                   ; $6886: $3E $76
    ld   [hl], a                                  ; $6888: $77
    ret                                           ; $6889: $C9


Call_00C_688A:
    call Call_00C_4680                            ; $688A: $CD $80 $46
    ld   hl, $9C00                                ; $688D: $21 $00 $9C
    ld   a, $0C                                   ; $6890: $3E $0C
    ld   [hl+], a                                 ; $6892: $22
    ld   [hl], a                                  ; $6893: $77
    ld   hl, $9C20                                ; $6894: $21 $20 $9C
    ld   a, $A2                                   ; $6897: $3E $A2
    ld   [hl+], a                                 ; $6899: $22
    ld   a, $09                                   ; $689A: $3E $09
    ld   [hl], a                                  ; $689C: $77
    call Call_00C_4680                            ; $689D: $CD $80 $46
    ld   hl, $9C40                                ; $68A0: $21 $40 $9C
    ld   a, $A5                                   ; $68A3: $3E $A5
    ld   [hl+], a                                 ; $68A5: $22
    ld   a, $09                                   ; $68A6: $3E $09
    ld   [hl], a                                  ; $68A8: $77
    ld   hl, $9C60                                ; $68A9: $21 $60 $9C
    ld   a, $0A                                   ; $68AC: $3E $0A
    ld   [hl+], a                                 ; $68AE: $22
    ld   [hl], a                                  ; $68AF: $77
    call Call_00C_4680                            ; $68B0: $CD $80 $46
    ld   hl, $9C80                                ; $68B3: $21 $80 $9C
    ld   a, $E1                                   ; $68B6: $3E $E1
    ld   [hl+], a                                 ; $68B8: $22
    ld   a, $E2                                   ; $68B9: $3E $E2
    ld   [hl], a                                  ; $68BB: $77
    ld   hl, $9CA0                                ; $68BC: $21 $A0 $9C
    ld   a, $E4                                   ; $68BF: $3E $E4
    ld   [hl+], a                                 ; $68C1: $22
    ld   a, $E5                                   ; $68C2: $3E $E5
    ld   [hl], a                                  ; $68C4: $77
    call Call_00C_4680                            ; $68C5: $CD $80 $46
    ld   hl, $9CC0                                ; $68C8: $21 $C0 $9C
    ld   a, $0B                                   ; $68CB: $3E $0B
    ld   [hl+], a                                 ; $68CD: $22
    ld   [hl], a                                  ; $68CE: $77
    ld   hl, $9CE0                                ; $68CF: $21 $E0 $9C
    ld   a, $0F                                   ; $68D2: $3E $0F
    ld   [hl+], a                                 ; $68D4: $22
    ld   a, $72                                   ; $68D5: $3E $72
    ld   [hl], a                                  ; $68D7: $77
    ret                                           ; $68D8: $C9


Call_00C_68D9:
    call Call_00C_4680                            ; $68D9: $CD $80 $46
    ld   hl, $9C02                                ; $68DC: $21 $02 $9C
    ld   a, $0C                                   ; $68DF: $3E $0C
    ld   [hl+], a                                 ; $68E1: $22
    ld   [hl], a                                  ; $68E2: $77
    ld   hl, $9C22                                ; $68E3: $21 $22 $9C
    ld   a, $B3                                   ; $68E6: $3E $B3
    ld   [hl+], a                                 ; $68E8: $22
    ld   a, $B4                                   ; $68E9: $3E $B4
    ld   [hl], a                                  ; $68EB: $77
    call Call_00C_4680                            ; $68EC: $CD $80 $46
    ld   hl, $9C42                                ; $68EF: $21 $42 $9C
    ld   a, $B6                                   ; $68F2: $3E $B6
    ld   [hl+], a                                 ; $68F4: $22
    ld   a, $B7                                   ; $68F5: $3E $B7
    ld   [hl], a                                  ; $68F7: $77
    ld   hl, $9C62                                ; $68F8: $21 $62 $9C
    ld   a, $0A                                   ; $68FB: $3E $0A
    ld   [hl+], a                                 ; $68FD: $22
    ld   [hl], a                                  ; $68FE: $77
    call Call_00C_4680                            ; $68FF: $CD $80 $46
    ld   hl, $9C82                                ; $6902: $21 $82 $9C
    ld   a, $09                                   ; $6905: $3E $09
    ld   [hl+], a                                 ; $6907: $22
    ld   a, $F0                                   ; $6908: $3E $F0
    ld   [hl], a                                  ; $690A: $77
    ld   hl, $9CA2                                ; $690B: $21 $A2 $9C
    ld   a, $09                                   ; $690E: $3E $09
    ld   [hl+], a                                 ; $6910: $22
    ld   a, $F3                                   ; $6911: $3E $F3
    ld   [hl], a                                  ; $6913: $77
    call Call_00C_4680                            ; $6914: $CD $80 $46
    ld   hl, $9CC2                                ; $6917: $21 $C2 $9C
    ld   a, $0B                                   ; $691A: $3E $0B
    ld   [hl+], a                                 ; $691C: $22
    ld   [hl], a                                  ; $691D: $77
    ld   hl, $9CE2                                ; $691E: $21 $E2 $9C
    ld   a, $73                                   ; $6921: $3E $73
    ld   [hl+], a                                 ; $6923: $22
    ld   a, $74                                   ; $6924: $3E $74
    ld   [hl], a                                  ; $6926: $77
    ret                                           ; $6927: $C9


Call_00C_6928:
    call Call_00C_4680                            ; $6928: $CD $80 $46
    ld   hl, $9C04                                ; $692B: $21 $04 $9C
    ld   a, $0C                                   ; $692E: $3E $0C
    ld   [hl+], a                                 ; $6930: $22
    ld   [hl], a                                  ; $6931: $77
    ld   hl, $9C24                                ; $6932: $21 $24 $9C
    ld   a, $B5                                   ; $6935: $3E $B5
    ld   [hl+], a                                 ; $6937: $22
    ld   a, $09                                   ; $6938: $3E $09
    ld   [hl], a                                  ; $693A: $77
    call Call_00C_4680                            ; $693B: $CD $80 $46
    ld   hl, $9C44                                ; $693E: $21 $44 $9C
    ld   a, $B8                                   ; $6941: $3E $B8
    ld   [hl+], a                                 ; $6943: $22
    ld   a, $09                                   ; $6944: $3E $09
    ld   [hl], a                                  ; $6946: $77
    ld   hl, $9C64                                ; $6947: $21 $64 $9C
    ld   a, $0A                                   ; $694A: $3E $0A
    ld   [hl+], a                                 ; $694C: $22
    ld   [hl], a                                  ; $694D: $77
    call Call_00C_4680                            ; $694E: $CD $80 $46
    ld   hl, $9C84                                ; $6951: $21 $84 $9C
    ld   a, $F1                                   ; $6954: $3E $F1
    ld   [hl+], a                                 ; $6956: $22
    ld   a, $F2                                   ; $6957: $3E $F2
    ld   [hl], a                                  ; $6959: $77
    ld   hl, $9CA4                                ; $695A: $21 $A4 $9C
    ld   a, $F4                                   ; $695D: $3E $F4
    ld   [hl+], a                                 ; $695F: $22
    ld   a, $F5                                   ; $6960: $3E $F5
    ld   [hl], a                                  ; $6962: $77
    call Call_00C_4680                            ; $6963: $CD $80 $46
    ld   hl, $9CC4                                ; $6966: $21 $C4 $9C
    ld   a, $0B                                   ; $6969: $3E $0B
    ld   [hl+], a                                 ; $696B: $22
    ld   [hl], a                                  ; $696C: $77
    ld   hl, $9CE4                                ; $696D: $21 $E4 $9C
    ld   a, $75                                   ; $6970: $3E $75
    ld   [hl+], a                                 ; $6972: $22
    ld   a, $76                                   ; $6973: $3E $76
    ld   [hl], a                                  ; $6975: $77
    ret                                           ; $6976: $C9


Call_00C_6977:
    call Call_00C_4680                            ; $6977: $CD $80 $46
    ld   hl, $9C00                                ; $697A: $21 $00 $9C
    ld   a, $0C                                   ; $697D: $3E $0C
    ld   [hl+], a                                 ; $697F: $22
    ld   [hl], a                                  ; $6980: $77
    ld   hl, $9C20                                ; $6981: $21 $20 $9C
    ld   a, $7F                                   ; $6984: $3E $7F
    ld   [hl+], a                                 ; $6986: $22
    ld   a, $09                                   ; $6987: $3E $09
    ld   [hl], a                                  ; $6989: $77
    call Call_00C_4680                            ; $698A: $CD $80 $46
    ld   hl, $9C40                                ; $698D: $21 $40 $9C
    ld   a, $7F                                   ; $6990: $3E $7F
    ld   [hl+], a                                 ; $6992: $22
    ld   a, $09                                   ; $6993: $3E $09
    ld   [hl], a                                  ; $6995: $77
    ld   hl, $9C60                                ; $6996: $21 $60 $9C
    ld   a, $0A                                   ; $6999: $3E $0A
    ld   [hl+], a                                 ; $699B: $22
    ld   [hl], a                                  ; $699C: $77
    call Call_00C_4680                            ; $699D: $CD $80 $46
    ld   hl, $9C80                                ; $69A0: $21 $80 $9C
    ld   a, $E1                                   ; $69A3: $3E $E1
    ld   [hl+], a                                 ; $69A5: $22
    ld   a, $E2                                   ; $69A6: $3E $E2
    ld   [hl], a                                  ; $69A8: $77
    ld   hl, $9CA0                                ; $69A9: $21 $A0 $9C
    ld   a, $E4                                   ; $69AC: $3E $E4
    ld   [hl+], a                                 ; $69AE: $22
    ld   a, $E5                                   ; $69AF: $3E $E5
    ld   [hl], a                                  ; $69B1: $77
    call Call_00C_4680                            ; $69B2: $CD $80 $46
    ld   hl, $9CC0                                ; $69B5: $21 $C0 $9C
    ld   a, $0B                                   ; $69B8: $3E $0B
    ld   [hl+], a                                 ; $69BA: $22
    ld   [hl], a                                  ; $69BB: $77
    ld   hl, $9CE0                                ; $69BC: $21 $E0 $9C
    ld   a, $0F                                   ; $69BF: $3E $0F
    ld   [hl+], a                                 ; $69C1: $22
    ld   a, $72                                   ; $69C2: $3E $72
    ld   [hl], a                                  ; $69C4: $77
    ret                                           ; $69C5: $C9


Call_00C_69C6:
    call Call_00C_4680                            ; $69C6: $CD $80 $46
    ld   hl, $9C02                                ; $69C9: $21 $02 $9C
    ld   a, $0C                                   ; $69CC: $3E $0C
    ld   [hl+], a                                 ; $69CE: $22
    ld   [hl], a                                  ; $69CF: $77
    ld   hl, $9C22                                ; $69D0: $21 $22 $9C
    ld   a, $7F                                   ; $69D3: $3E $7F
    ld   [hl+], a                                 ; $69D5: $22
    ld   [hl], a                                  ; $69D6: $77
    call Call_00C_4680                            ; $69D7: $CD $80 $46
    ld   hl, $9C42                                ; $69DA: $21 $42 $9C
    ld   a, $7F                                   ; $69DD: $3E $7F
    ld   [hl+], a                                 ; $69DF: $22
    ld   [hl], a                                  ; $69E0: $77
    ld   hl, $9C62                                ; $69E1: $21 $62 $9C
    ld   a, $0A                                   ; $69E4: $3E $0A
    ld   [hl+], a                                 ; $69E6: $22
    ld   [hl], a                                  ; $69E7: $77
    call Call_00C_4680                            ; $69E8: $CD $80 $46
    ld   hl, $9C82                                ; $69EB: $21 $82 $9C
    ld   a, $09                                   ; $69EE: $3E $09
    ld   [hl+], a                                 ; $69F0: $22
    ld   a, $F0                                   ; $69F1: $3E $F0
    ld   [hl], a                                  ; $69F3: $77
    ld   hl, $9CA2                                ; $69F4: $21 $A2 $9C
    ld   a, $09                                   ; $69F7: $3E $09
    ld   [hl+], a                                 ; $69F9: $22
    ld   a, $F3                                   ; $69FA: $3E $F3
    ld   [hl], a                                  ; $69FC: $77
    call Call_00C_4680                            ; $69FD: $CD $80 $46
    ld   hl, $9CC2                                ; $6A00: $21 $C2 $9C
    ld   a, $0B                                   ; $6A03: $3E $0B
    ld   [hl+], a                                 ; $6A05: $22
    ld   [hl], a                                  ; $6A06: $77
    ld   hl, $9CE2                                ; $6A07: $21 $E2 $9C
    ld   a, $73                                   ; $6A0A: $3E $73
    ld   [hl+], a                                 ; $6A0C: $22
    ld   a, $74                                   ; $6A0D: $3E $74
    ld   [hl], a                                  ; $6A0F: $77
    ret                                           ; $6A10: $C9


Call_00C_6A11:
    call Call_00C_4680                            ; $6A11: $CD $80 $46
    ld   hl, $9C04                                ; $6A14: $21 $04 $9C
    ld   a, $0C                                   ; $6A17: $3E $0C
    ld   [hl+], a                                 ; $6A19: $22
    ld   [hl], a                                  ; $6A1A: $77
    ld   hl, $9C24                                ; $6A1B: $21 $24 $9C
    ld   a, $7F                                   ; $6A1E: $3E $7F
    ld   [hl+], a                                 ; $6A20: $22
    ld   a, $09                                   ; $6A21: $3E $09
    ld   [hl], a                                  ; $6A23: $77
    call Call_00C_4680                            ; $6A24: $CD $80 $46
    ld   hl, $9C44                                ; $6A27: $21 $44 $9C
    ld   a, $7F                                   ; $6A2A: $3E $7F
    ld   [hl+], a                                 ; $6A2C: $22
    ld   a, $09                                   ; $6A2D: $3E $09
    ld   [hl], a                                  ; $6A2F: $77
    ld   hl, $9C64                                ; $6A30: $21 $64 $9C
    ld   a, $0A                                   ; $6A33: $3E $0A
    ld   [hl+], a                                 ; $6A35: $22
    ld   [hl], a                                  ; $6A36: $77
    call Call_00C_4680                            ; $6A37: $CD $80 $46
    ld   hl, $9C84                                ; $6A3A: $21 $84 $9C
    ld   a, $F1                                   ; $6A3D: $3E $F1
    ld   [hl+], a                                 ; $6A3F: $22
    ld   a, $F2                                   ; $6A40: $3E $F2
    ld   [hl], a                                  ; $6A42: $77
    ld   hl, $9CA4                                ; $6A43: $21 $A4 $9C
    ld   a, $F4                                   ; $6A46: $3E $F4
    ld   [hl+], a                                 ; $6A48: $22
    ld   a, $F5                                   ; $6A49: $3E $F5
    ld   [hl], a                                  ; $6A4B: $77
    call Call_00C_4680                            ; $6A4C: $CD $80 $46
    ld   hl, $9CC4                                ; $6A4F: $21 $C4 $9C
    ld   a, $0B                                   ; $6A52: $3E $0B
    ld   [hl+], a                                 ; $6A54: $22
    ld   [hl], a                                  ; $6A55: $77
    ld   hl, $9CE4                                ; $6A56: $21 $E4 $9C
    ld   a, $75                                   ; $6A59: $3E $75
    ld   [hl+], a                                 ; $6A5B: $22
    ld   a, $76                                   ; $6A5C: $3E $76
    ld   [hl], a                                  ; $6A5E: $77
    ret                                           ; $6A5F: $C9


Call_00C_6A60:
    call Call_00C_4680                            ; $6A60: $CD $80 $46
    ld   a, $04                                   ; $6A63: $3E $04
    ld   [hl], a                                  ; $6A65: $77
    ld   de, $0020                                ; $6A66: $11 $20 $00
    add  hl, de                                   ; $6A69: $19
    call Call_00C_4680                            ; $6A6A: $CD $80 $46
    xor  a                                        ; $6A6D: $AF
    ld   [hl+], a                                 ; $6A6E: $22
    inc  a                                        ; $6A6F: $3C
    ld   [hl+], a                                 ; $6A70: $22
    inc  a                                        ; $6A71: $3C
    ld   [hl+], a                                 ; $6A72: $22
    inc  a                                        ; $6A73: $3C
    ld   [hl], a                                  ; $6A74: $77
    ret                                           ; $6A75: $C9


Call_00C_6A76:
    call Call_00C_4680                            ; $6A76: $CD $80 $46
    ld   a, $04                                   ; $6A79: $3E $04
    ld   [hl], a                                  ; $6A7B: $77
    ld   de, $0020                                ; $6A7C: $11 $20 $00
    add  hl, de                                   ; $6A7F: $19
    call Call_00C_4680                            ; $6A80: $CD $80 $46
    xor  a                                        ; $6A83: $AF
    ld   [hl+], a                                 ; $6A84: $22
    inc  a                                        ; $6A85: $3C
    ld   [hl+], a                                 ; $6A86: $22
    inc  a                                        ; $6A87: $3C
    ld   [hl], a                                  ; $6A88: $77
    inc  a                                        ; $6A89: $3C
    ld   hl, $9C60                                ; $6A8A: $21 $60 $9C
    ld   [hl], a                                  ; $6A8D: $77
    ret                                           ; $6A8E: $C9


Call_00C_6A8F:
    call Call_00C_4680                            ; $6A8F: $CD $80 $46
    ld   a, $04                                   ; $6A92: $3E $04
    ld   [hl], a                                  ; $6A94: $77
    ld   de, $0020                                ; $6A95: $11 $20 $00
    add  hl, de                                   ; $6A98: $19
    call Call_00C_4680                            ; $6A99: $CD $80 $46
    xor  a                                        ; $6A9C: $AF
    ld   [hl+], a                                 ; $6A9D: $22
    inc  a                                        ; $6A9E: $3C
    ld   [hl], a                                  ; $6A9F: $77
    inc  a                                        ; $6AA0: $3C
    ld   hl, $9CC0                                ; $6AA1: $21 $C0 $9C
    ld   [hl+], a                                 ; $6AA4: $22
    inc  a                                        ; $6AA5: $3C
    ld   [hl], a                                  ; $6AA6: $77
    ret                                           ; $6AA7: $C9


Call_00C_6AA8:
    call Call_00C_4680                            ; $6AA8: $CD $80 $46
    ld   a, $09                                   ; $6AAB: $3E $09
    ld   [hl], a                                  ; $6AAD: $77
    ld   de, $0020                                ; $6AAE: $11 $20 $00
    add  hl, de                                   ; $6AB1: $19
    call Call_00C_4680                            ; $6AB2: $CD $80 $46
    ld   a, $0A                                   ; $6AB5: $3E $0A
    ld   [hl+], a                                 ; $6AB7: $22
    ld   [hl+], a                                 ; $6AB8: $22
    ld   [hl+], a                                 ; $6AB9: $22
    ld   [hl], a                                  ; $6ABA: $77
    ret                                           ; $6ABB: $C9


Call_00C_6ABC:
    call Call_00C_4680                            ; $6ABC: $CD $80 $46
    ld   a, $09                                   ; $6ABF: $3E $09
    ld   [hl], a                                  ; $6AC1: $77
    ld   de, $0020                                ; $6AC2: $11 $20 $00
    add  hl, de                                   ; $6AC5: $19
    call Call_00C_4680                            ; $6AC6: $CD $80 $46
    ld   a, $0A                                   ; $6AC9: $3E $0A
    ld   [hl+], a                                 ; $6ACB: $22
    ld   [hl+], a                                 ; $6ACC: $22
    ld   [hl], a                                  ; $6ACD: $77
    ld   hl, $9C60                                ; $6ACE: $21 $60 $9C
    ld   [hl], a                                  ; $6AD1: $77
    ret                                           ; $6AD2: $C9


Call_00C_6AD3:
    call Call_00C_4680                            ; $6AD3: $CD $80 $46
    ld   a, $09                                   ; $6AD6: $3E $09
    ld   [hl], a                                  ; $6AD8: $77
    ld   de, $0020                                ; $6AD9: $11 $20 $00
    add  hl, de                                   ; $6ADC: $19
    call Call_00C_4680                            ; $6ADD: $CD $80 $46
    ld   a, $0B                                   ; $6AE0: $3E $0B
    ld   [hl+], a                                 ; $6AE2: $22
    ld   [hl+], a                                 ; $6AE3: $22
    ld   [hl+], a                                 ; $6AE4: $22
    ld   [hl], a                                  ; $6AE5: $77
    ret                                           ; $6AE6: $C9


Call_00C_6AE7:
    call Call_00C_4680                            ; $6AE7: $CD $80 $46
    ld   a, $09                                   ; $6AEA: $3E $09
    ld   [hl], a                                  ; $6AEC: $77
    ld   de, $0020                                ; $6AED: $11 $20 $00
    add  hl, de                                   ; $6AF0: $19
    call Call_00C_4680                            ; $6AF1: $CD $80 $46
    ld   a, $0B                                   ; $6AF4: $3E $0B
    ld   [hl+], a                                 ; $6AF6: $22
    ld   [hl+], a                                 ; $6AF7: $22
    ld   hl, $9CC0                                ; $6AF8: $21 $C0 $9C
    ld   [hl+], a                                 ; $6AFB: $22
    ld   [hl], a                                  ; $6AFC: $77
    ret                                           ; $6AFD: $C9


Call_00C_6AFE:
    call Call_00C_4680                            ; $6AFE: $CD $80 $46
    ld   hl, $9C06                                ; $6B01: $21 $06 $9C
    ld   a, $77                                   ; $6B04: $3E $77
    ld   [hl+], a                                 ; $6B06: $22
    ld   [hl], a                                  ; $6B07: $77
    ld   hl, $9C26                                ; $6B08: $21 $26 $9C
    ld   a, $50                                   ; $6B0B: $3E $50
    ld   [hl+], a                                 ; $6B0D: $22
    ld   a, $51                                   ; $6B0E: $3E $51
    ld   [hl], a                                  ; $6B10: $77
    call Call_00C_4680                            ; $6B11: $CD $80 $46
    ld   hl, $9C46                                ; $6B14: $21 $46 $9C
    ld   a, $7F                                   ; $6B17: $3E $7F
    ld   [hl+], a                                 ; $6B19: $22
    ld   [hl], a                                  ; $6B1A: $77
    ld   hl, $9C66                                ; $6B1B: $21 $66 $9C
    ld   a, $7F                                   ; $6B1E: $3E $7F
    ld   [hl+], a                                 ; $6B20: $22
    ld   a, $5B                                   ; $6B21: $3E $5B
    ld   [hl], a                                  ; $6B23: $77
    call Call_00C_4680                            ; $6B24: $CD $80 $46
    ld   hl, $9C86                                ; $6B27: $21 $86 $9C
    ld   a, $7F                                   ; $6B2A: $3E $7F
    ld   [hl+], a                                 ; $6B2C: $22
    ld   [hl], a                                  ; $6B2D: $77
    ld   hl, $9CA6                                ; $6B2E: $21 $A6 $9C
    ld   a, $7F                                   ; $6B31: $3E $7F
    ld   [hl+], a                                 ; $6B33: $22
    ld   a, $65                                   ; $6B34: $3E $65
    ld   [hl], a                                  ; $6B36: $77
    call Call_00C_4680                            ; $6B37: $CD $80 $46
    ld   hl, $9CC6                                ; $6B3A: $21 $C6 $9C
    ld   a, $79                                   ; $6B3D: $3E $79
    ld   [hl+], a                                 ; $6B3F: $22
    ld   [hl], a                                  ; $6B40: $77
    ld   hl, $9CE6                                ; $6B41: $21 $E6 $9C
    ld   a, $7F                                   ; $6B44: $3E $7F
    ld   [hl+], a                                 ; $6B46: $22
    ld   [hl], a                                  ; $6B47: $77
    ret                                           ; $6B48: $C9


Call_00C_6B49:
    call Call_00C_4680                            ; $6B49: $CD $80 $46
    ld   hl, $9C04                                ; $6B4C: $21 $04 $9C
    ld   a, $77                                   ; $6B4F: $3E $77
    ld   [hl+], a                                 ; $6B51: $22
    ld   [hl], a                                  ; $6B52: $77
    ld   hl, $9C24                                ; $6B53: $21 $24 $9C
    ld   a, $FF                                   ; $6B56: $3E $FF
    ld   [hl+], a                                 ; $6B58: $22
    ld   a, $7F                                   ; $6B59: $3E $7F
    ld   [hl], a                                  ; $6B5B: $77
    call Call_00C_4680                            ; $6B5C: $CD $80 $46
    ld   hl, $9C44                                ; $6B5F: $21 $44 $9C
    ld   a, $7F                                   ; $6B62: $3E $7F
    ld   [hl+], a                                 ; $6B64: $22
    ld   a, $FC                                   ; $6B65: $3E $FC
    ld   [hl], a                                  ; $6B67: $77
    ld   hl, $9C64                                ; $6B68: $21 $64 $9C
    ld   a, $7F                                   ; $6B6B: $3E $7F
    ld   [hl+], a                                 ; $6B6D: $22
    ld   a, $FC                                   ; $6B6E: $3E $FC
    ld   [hl], a                                  ; $6B70: $77
    call Call_00C_4680                            ; $6B71: $CD $80 $46
    ld   hl, $9C84                                ; $6B74: $21 $84 $9C
    ld   a, $7F                                   ; $6B77: $3E $7F
    ld   [hl+], a                                 ; $6B79: $22
    ld   a, $FC                                   ; $6B7A: $3E $FC
    ld   [hl], a                                  ; $6B7C: $77
    ld   hl, $9CA4                                ; $6B7D: $21 $A4 $9C
    ld   a, $FD                                   ; $6B80: $3E $FD
    ld   [hl+], a                                 ; $6B82: $22
    ld   a, $7F                                   ; $6B83: $3E $7F
    ld   [hl], a                                  ; $6B85: $77
    call Call_00C_4680                            ; $6B86: $CD $80 $46
    ld   hl, $9CC4                                ; $6B89: $21 $C4 $9C
    ld   a, $79                                   ; $6B8C: $3E $79
    ld   [hl+], a                                 ; $6B8E: $22
    ld   [hl], a                                  ; $6B8F: $77
    ld   hl, $9CE4                                ; $6B90: $21 $E4 $9C
    ld   a, $7F                                   ; $6B93: $3E $7F
    ld   [hl+], a                                 ; $6B95: $22
    ld   [hl], a                                  ; $6B96: $77
    ret                                           ; $6B97: $C9


Call_00C_6B98:
    call Call_00C_4680                            ; $6B98: $CD $80 $46
    ld   hl, $9C02                                ; $6B9B: $21 $02 $9C
    ld   a, $77                                   ; $6B9E: $3E $77
    ld   [hl+], a                                 ; $6BA0: $22
    ld   [hl], a                                  ; $6BA1: $77
    ld   hl, $9C22                                ; $6BA2: $21 $22 $9C
    ld   a, $FF                                   ; $6BA5: $3E $FF
    ld   [hl+], a                                 ; $6BA7: $22
    ld   [hl], a                                  ; $6BA8: $77
    call Call_00C_4680                            ; $6BA9: $CD $80 $46
    ld   hl, $9C42                                ; $6BAC: $21 $42 $9C
    ld   a, $7F                                   ; $6BAF: $3E $7F
    ld   [hl+], a                                 ; $6BB1: $22
    ld   [hl], a                                  ; $6BB2: $77
    ld   hl, $9C62                                ; $6BB3: $21 $62 $9C
    ld   a, $7F                                   ; $6BB6: $3E $7F
    ld   [hl+], a                                 ; $6BB8: $22
    ld   [hl], a                                  ; $6BB9: $77
    call Call_00C_4680                            ; $6BBA: $CD $80 $46
    ld   hl, $9C82                                ; $6BBD: $21 $82 $9C
    ld   a, $7F                                   ; $6BC0: $3E $7F
    ld   [hl+], a                                 ; $6BC2: $22
    ld   [hl], a                                  ; $6BC3: $77
    ld   hl, $9CA2                                ; $6BC4: $21 $A2 $9C
    ld   a, $FD                                   ; $6BC7: $3E $FD
    ld   [hl+], a                                 ; $6BC9: $22
    ld   [hl], a                                  ; $6BCA: $77
    call Call_00C_4680                            ; $6BCB: $CD $80 $46
    ld   hl, $9CC2                                ; $6BCE: $21 $C2 $9C
    ld   a, $79                                   ; $6BD1: $3E $79
    ld   [hl+], a                                 ; $6BD3: $22
    ld   [hl], a                                  ; $6BD4: $77
    ld   hl, $9CE2                                ; $6BD5: $21 $E2 $9C
    ld   a, $7F                                   ; $6BD8: $3E $7F
    ld   [hl+], a                                 ; $6BDA: $22
    ld   [hl], a                                  ; $6BDB: $77
    ret                                           ; $6BDC: $C9


Call_00C_6BDD:
    call Call_00C_4680                            ; $6BDD: $CD $80 $46
    ld   hl, $9C00                                ; $6BE0: $21 $00 $9C
    ld   a, $7B                                   ; $6BE3: $3E $7B
    ld   [hl+], a                                 ; $6BE5: $22
    ld   a, $77                                   ; $6BE6: $3E $77
    ld   [hl], a                                  ; $6BE8: $77
    ld   hl, $9C20                                ; $6BE9: $21 $20 $9C
    ld   a, $78                                   ; $6BEC: $3E $78
    ld   [hl+], a                                 ; $6BEE: $22
    ld   a, $7F                                   ; $6BEF: $3E $7F
    ld   [hl], a                                  ; $6BF1: $77
    call Call_00C_4680                            ; $6BF2: $CD $80 $46
    ld   hl, $9C40                                ; $6BF5: $21 $40 $9C
    ld   a, $78                                   ; $6BF8: $3E $78
    ld   [hl+], a                                 ; $6BFA: $22
    ld   a, $FE                                   ; $6BFB: $3E $FE
    ld   [hl], a                                  ; $6BFD: $77
    ld   hl, $9C60                                ; $6BFE: $21 $60 $9C
    ld   a, $78                                   ; $6C01: $3E $78
    ld   [hl+], a                                 ; $6C03: $22
    ld   a, $FE                                   ; $6C04: $3E $FE
    ld   [hl], a                                  ; $6C06: $77
    call Call_00C_4680                            ; $6C07: $CD $80 $46
    ld   hl, $9C80                                ; $6C0A: $21 $80 $9C
    ld   a, $78                                   ; $6C0D: $3E $78
    ld   [hl+], a                                 ; $6C0F: $22
    ld   a, $FE                                   ; $6C10: $3E $FE
    ld   [hl], a                                  ; $6C12: $77
    ld   hl, $9CA0                                ; $6C13: $21 $A0 $9C
    ld   a, $78                                   ; $6C16: $3E $78
    ld   [hl+], a                                 ; $6C18: $22
    ld   a, $7F                                   ; $6C19: $3E $7F
    ld   [hl], a                                  ; $6C1B: $77
    call Call_00C_4680                            ; $6C1C: $CD $80 $46
    ld   hl, $9CC0                                ; $6C1F: $21 $C0 $9C
    ld   a, $7C                                   ; $6C22: $3E $7C
    ld   [hl+], a                                 ; $6C24: $22
    ld   a, $79                                   ; $6C25: $3E $79
    ld   [hl], a                                  ; $6C27: $77
    ld   hl, $9CE0                                ; $6C28: $21 $E0 $9C
    ld   a, $7F                                   ; $6C2B: $3E $7F
    ld   [hl+], a                                 ; $6C2D: $22
    ld   [hl], a                                  ; $6C2E: $77
    ret                                           ; $6C2F: $C9


Call_00C_6C30:
    ld   a, [$D793]                               ; $6C30: $FA $93 $D7
    and  a                                        ; $6C33: $A7
    jr   nz, jr_00C_6C3D                          ; $6C34: $20 $07

    ld   hl, $9C16                                ; $6C36: $21 $16 $9C
    call Call_00C_6C86                            ; $6C39: $CD $86 $6C
    ret                                           ; $6C3C: $C9


jr_00C_6C3D:
    cp   $01                                      ; $6C3D: $FE $01
    jr   nz, jr_00C_6C48                          ; $6C3F: $20 $07

    ld   hl, $9C1A                                ; $6C41: $21 $1A $9C
    call Call_00C_6C86                            ; $6C44: $CD $86 $6C
    ret                                           ; $6C47: $C9


jr_00C_6C48:
    cp   $02                                      ; $6C48: $FE $02
    jr   nz, jr_00C_6C53                          ; $6C4A: $20 $07

    ld   hl, $9C1E                                ; $6C4C: $21 $1E $9C
    call Call_00C_6C8F                            ; $6C4F: $CD $8F $6C
    ret                                           ; $6C52: $C9


jr_00C_6C53:
    cp   $03                                      ; $6C53: $FE $03
    jr   nz, jr_00C_6C5E                          ; $6C55: $20 $07

    ld   hl, $9C02                                ; $6C57: $21 $02 $9C
    call Call_00C_6C86                            ; $6C5A: $CD $86 $6C
    ret                                           ; $6C5D: $C9


jr_00C_6C5E:
    cp   $04                                      ; $6C5E: $FE $04
    jr   nz, jr_00C_6C69                          ; $6C60: $20 $07

    ld   hl, $9C77                                ; $6C62: $21 $77 $9C
    call Call_00C_6C9B                            ; $6C65: $CD $9B $6C
    ret                                           ; $6C68: $C9


jr_00C_6C69:
    cp   $05                                      ; $6C69: $FE $05
    jr   nz, jr_00C_6C74                          ; $6C6B: $20 $07

    ld   hl, $9C7B                                ; $6C6D: $21 $7B $9C
    call Call_00C_6C9B                            ; $6C70: $CD $9B $6C
    ret                                           ; $6C73: $C9


jr_00C_6C74:
    cp   $06                                      ; $6C74: $FE $06
    jr   nz, jr_00C_6C7F                          ; $6C76: $20 $07

    ld   hl, $9C7F                                ; $6C78: $21 $7F $9C
    call Call_00C_6CA4                            ; $6C7B: $CD $A4 $6C
    ret                                           ; $6C7E: $C9


jr_00C_6C7F:
    ld   hl, $9C63                                ; $6C7F: $21 $63 $9C
    call Call_00C_6C9B                            ; $6C82: $CD $9B $6C
    ret                                           ; $6C85: $C9


Call_00C_6C86:
    call Call_00C_4680                            ; $6C86: $CD $80 $46
    ld   a, $0C                                   ; $6C89: $3E $0C
    ld   [hl+], a                                 ; $6C8B: $22
    ld   [hl+], a                                 ; $6C8C: $22
    ld   [hl], a                                  ; $6C8D: $77
    ret                                           ; $6C8E: $C9


Call_00C_6C8F:
    call Call_00C_4680                            ; $6C8F: $CD $80 $46
    ld   a, $0C                                   ; $6C92: $3E $0C
    ld   [hl+], a                                 ; $6C94: $22
    ld   [hl+], a                                 ; $6C95: $22
    ld   hl, $9C00                                ; $6C96: $21 $00 $9C
    ld   [hl], a                                  ; $6C99: $77
    ret                                           ; $6C9A: $C9


Call_00C_6C9B:
    call Call_00C_4680                            ; $6C9B: $CD $80 $46
    ld   a, $0A                                   ; $6C9E: $3E $0A
    ld   [hl+], a                                 ; $6CA0: $22
    ld   [hl+], a                                 ; $6CA1: $22
    ld   [hl], a                                  ; $6CA2: $77
    ret                                           ; $6CA3: $C9


Call_00C_6CA4:
    call Call_00C_4680                            ; $6CA4: $CD $80 $46
    ld   a, $0A                                   ; $6CA7: $3E $0A
    ld   [hl+], a                                 ; $6CA9: $22
    ld   hl, $9C60                                ; $6CAA: $21 $60 $9C
    ld   [hl+], a                                 ; $6CAD: $22
    ld   [hl], a                                  ; $6CAE: $77
    ret                                           ; $6CAF: $C9


Call_00C_6CB0:
    ld   a, [$CF59]                               ; $6CB0: $FA $59 $CF
    bit  0, a                                     ; $6CB3: $CB $47
    jr   z, jr_00C_6CB9                           ; $6CB5: $28 $02

    jr   jr_00C_6CCA                              ; $6CB7: $18 $11

jr_00C_6CB9:
    call Call_00C_4680                            ; $6CB9: $CD $80 $46
    ld   a, $7F                                   ; $6CBC: $3E $7F
    ld   hl, $9C3A                                ; $6CBE: $21 $3A $9C
    ld   [hl+], a                                 ; $6CC1: $22
    ld   [hl+], a                                 ; $6CC2: $22
    ld   [hl], a                                  ; $6CC3: $77
    ld   hl, $9C5A                                ; $6CC4: $21 $5A $9C
    ld   [hl+], a                                 ; $6CC7: $22
    ld   [hl+], a                                 ; $6CC8: $22
    ld   [hl], a                                  ; $6CC9: $77

jr_00C_6CCA:
    ld   a, [$CF59]                               ; $6CCA: $FA $59 $CF
    bit  1, a                                     ; $6CCD: $CB $4F
    jr   z, jr_00C_6CD3                           ; $6CCF: $28 $02

    jr   jr_00C_6CE2                              ; $6CD1: $18 $0F

jr_00C_6CD3:
    call Call_00C_4680                            ; $6CD3: $CD $80 $46
    ld   a, $7F                                   ; $6CD6: $3E $7F
    ld   hl, $9C3E                                ; $6CD8: $21 $3E $9C
    ld   [hl+], a                                 ; $6CDB: $22
    ld   [hl], a                                  ; $6CDC: $77
    ld   hl, $9C5E                                ; $6CDD: $21 $5E $9C
    ld   [hl+], a                                 ; $6CE0: $22
    ld   [hl], a                                  ; $6CE1: $77

jr_00C_6CE2:
    ld   a, [$CF59]                               ; $6CE2: $FA $59 $CF
    bit  3, a                                     ; $6CE5: $CB $5F
    jr   z, jr_00C_6CEB                           ; $6CE7: $28 $02

    jr   jr_00C_6CFC                              ; $6CE9: $18 $11

jr_00C_6CEB:
    call Call_00C_4680                            ; $6CEB: $CD $80 $46
    ld   a, $7F                                   ; $6CEE: $3E $7F
    ld   hl, $9C97                                ; $6CF0: $21 $97 $9C
    ld   [hl+], a                                 ; $6CF3: $22
    ld   [hl+], a                                 ; $6CF4: $22
    ld   [hl], a                                  ; $6CF5: $77
    ld   hl, $9CB7                                ; $6CF6: $21 $B7 $9C
    ld   [hl+], a                                 ; $6CF9: $22
    ld   [hl+], a                                 ; $6CFA: $22
    ld   [hl], a                                  ; $6CFB: $77

jr_00C_6CFC:
    ld   a, [$CF59]                               ; $6CFC: $FA $59 $CF
    bit  4, a                                     ; $6CFF: $CB $67
    jr   z, jr_00C_6D05                           ; $6D01: $28 $02

    jr   jr_00C_6D16                              ; $6D03: $18 $11

jr_00C_6D05:
    call Call_00C_4680                            ; $6D05: $CD $80 $46
    ld   a, $7F                                   ; $6D08: $3E $7F
    ld   hl, $9C9B                                ; $6D0A: $21 $9B $9C
    ld   [hl+], a                                 ; $6D0D: $22
    ld   [hl+], a                                 ; $6D0E: $22
    ld   [hl], a                                  ; $6D0F: $77
    ld   hl, $9CBB                                ; $6D10: $21 $BB $9C
    ld   [hl+], a                                 ; $6D13: $22
    ld   [hl+], a                                 ; $6D14: $22
    ld   [hl], a                                  ; $6D15: $77

jr_00C_6D16:
    ld   a, [$CF59]                               ; $6D16: $FA $59 $CF
    bit  5, a                                     ; $6D19: $CB $6F
    jr   z, jr_00C_6D1E                           ; $6D1B: $28 $01

    ret                                           ; $6D1D: $C9


jr_00C_6D1E:
    call Call_00C_4680                            ; $6D1E: $CD $80 $46
    ld   a, $7F                                   ; $6D21: $3E $7F
    ld   hl, $9C9F                                ; $6D23: $21 $9F $9C
    ld   [hl], a                                  ; $6D26: $77
    ld   hl, $9CBF                                ; $6D27: $21 $BF $9C
    ld   [hl], a                                  ; $6D2A: $77
    ret                                           ; $6D2B: $C9


Call_00C_6D2C:
    ld   a, [$CF59]                               ; $6D2C: $FA $59 $CF
    and  $22                                      ; $6D2F: $E6 $22
    and  a                                        ; $6D31: $A7
    jr   nz, jr_00C_6D38                          ; $6D32: $20 $04

    call Call_00C_6673                            ; $6D34: $CD $73 $66
    ret                                           ; $6D37: $C9


jr_00C_6D38:
    cp   $02                                      ; $6D38: $FE $02
    jr   nz, jr_00C_6D40                          ; $6D3A: $20 $04

    call Call_00C_67A5                            ; $6D3C: $CD $A5 $67
    ret                                           ; $6D3F: $C9


jr_00C_6D40:
    cp   $20                                      ; $6D40: $FE $20
    jr   nz, jr_00C_6D48                          ; $6D42: $20 $04

    call Call_00C_6977                            ; $6D44: $CD $77 $69
    ret                                           ; $6D47: $C9


jr_00C_6D48:
    call Call_00C_688A                            ; $6D48: $CD $8A $68
    ret                                           ; $6D4B: $C9


Call_00C_6D4C:
    ld   a, [$CF59]                               ; $6D4C: $FA $59 $CF
    and  $44                                      ; $6D4F: $E6 $44
    and  a                                        ; $6D51: $A7
    jr   nz, jr_00C_6D58                          ; $6D52: $20 $04

    call Call_00C_66BE                            ; $6D54: $CD $BE $66
    ret                                           ; $6D57: $C9


jr_00C_6D58:
    cp   $04                                      ; $6D58: $FE $04
    jr   nz, jr_00C_6D60                          ; $6D5A: $20 $04

    call Call_00C_67F0                            ; $6D5C: $CD $F0 $67
    ret                                           ; $6D5F: $C9


jr_00C_6D60:
    cp   $40                                      ; $6D60: $FE $40
    jr   nz, jr_00C_6D68                          ; $6D62: $20 $04

    call Call_00C_69C6                            ; $6D64: $CD $C6 $69
    ret                                           ; $6D67: $C9


jr_00C_6D68:
    call Call_00C_68D9                            ; $6D68: $CD $D9 $68
    ret                                           ; $6D6B: $C9


Call_00C_6D6C:
    ld   a, [$CF59]                               ; $6D6C: $FA $59 $CF
    and  $44                                      ; $6D6F: $E6 $44
    and  a                                        ; $6D71: $A7
    jr   nz, jr_00C_6D78                          ; $6D72: $20 $04

    call Call_00C_6709                            ; $6D74: $CD $09 $67
    ret                                           ; $6D77: $C9


jr_00C_6D78:
    cp   $04                                      ; $6D78: $FE $04
    jr   nz, jr_00C_6D80                          ; $6D7A: $20 $04

    call Call_00C_683F                            ; $6D7C: $CD $3F $68
    ret                                           ; $6D7F: $C9


jr_00C_6D80:
    cp   $40                                      ; $6D80: $FE $40
    jr   nz, jr_00C_6D88                          ; $6D82: $20 $04

    call Call_00C_6A11                            ; $6D84: $CD $11 $6A
    ret                                           ; $6D87: $C9


jr_00C_6D88:
    call Call_00C_6928                            ; $6D88: $CD $28 $69
    ret                                           ; $6D8B: $C9


Call_00C_6D8C:
    xor  a                                        ; $6D8C: $AF
    ld   [$D76C], a                               ; $6D8D: $EA $6C $D7
    ret                                           ; $6D90: $C9


Call_00C_6D91:
    ld   a, [$D70E]                               ; $6D91: $FA $0E $D7
    and  $0F                                      ; $6D94: $E6 $0F
    ret  nz                                       ; $6D96: $C0

    ld   a, [$D70E]                               ; $6D97: $FA $0E $D7
    and  $10                                      ; $6D9A: $E6 $10
    jp   nz, Jump_00C_6E33                        ; $6D9C: $C2 $33 $6E

    ld   a, [$D793]                               ; $6D9F: $FA $93 $D7
    and  a                                        ; $6DA2: $A7
    jr   nz, jr_00C_6DB3                          ; $6DA3: $20 $0E

    call Call_00C_4680                            ; $6DA5: $CD $80 $46
    ld   hl, $9C16                                ; $6DA8: $21 $16 $9C
    ld   a, $06                                   ; $6DAB: $3E $06
    ld   [hl+], a                                 ; $6DAD: $22
    inc  a                                        ; $6DAE: $3C
    ld   [hl+], a                                 ; $6DAF: $22
    inc  a                                        ; $6DB0: $3C
    ld   [hl], a                                  ; $6DB1: $77
    ret                                           ; $6DB2: $C9


jr_00C_6DB3:
    cp   $01                                      ; $6DB3: $FE $01
    jr   nz, jr_00C_6DC5                          ; $6DB5: $20 $0E

    call Call_00C_4680                            ; $6DB7: $CD $80 $46
    ld   hl, $9C1A                                ; $6DBA: $21 $1A $9C
    ld   a, $06                                   ; $6DBD: $3E $06
    ld   [hl+], a                                 ; $6DBF: $22
    inc  a                                        ; $6DC0: $3C
    ld   [hl+], a                                 ; $6DC1: $22
    inc  a                                        ; $6DC2: $3C
    ld   [hl], a                                  ; $6DC3: $77
    ret                                           ; $6DC4: $C9


jr_00C_6DC5:
    cp   $02                                      ; $6DC5: $FE $02
    jr   nz, jr_00C_6DDA                          ; $6DC7: $20 $11

    call Call_00C_4680                            ; $6DC9: $CD $80 $46
    ld   hl, $9C1E                                ; $6DCC: $21 $1E $9C
    ld   a, $06                                   ; $6DCF: $3E $06
    ld   [hl+], a                                 ; $6DD1: $22
    inc  a                                        ; $6DD2: $3C
    ld   [hl], a                                  ; $6DD3: $77
    inc  a                                        ; $6DD4: $3C
    ld   hl, $9C00                                ; $6DD5: $21 $00 $9C
    ld   [hl], a                                  ; $6DD8: $77
    ret                                           ; $6DD9: $C9


jr_00C_6DDA:
    cp   $03                                      ; $6DDA: $FE $03
    jr   nz, jr_00C_6DEC                          ; $6DDC: $20 $0E

    call Call_00C_4680                            ; $6DDE: $CD $80 $46
    ld   hl, $9C02                                ; $6DE1: $21 $02 $9C
    ld   a, $06                                   ; $6DE4: $3E $06
    ld   [hl+], a                                 ; $6DE6: $22
    inc  a                                        ; $6DE7: $3C
    ld   [hl+], a                                 ; $6DE8: $22
    inc  a                                        ; $6DE9: $3C
    ld   [hl], a                                  ; $6DEA: $77
    ret                                           ; $6DEB: $C9


jr_00C_6DEC:
    cp   $04                                      ; $6DEC: $FE $04
    jr   nz, jr_00C_6DFE                          ; $6DEE: $20 $0E

    call Call_00C_4680                            ; $6DF0: $CD $80 $46
    ld   hl, $9C77                                ; $6DF3: $21 $77 $9C
    ld   a, $06                                   ; $6DF6: $3E $06
    ld   [hl+], a                                 ; $6DF8: $22
    inc  a                                        ; $6DF9: $3C
    ld   [hl+], a                                 ; $6DFA: $22
    inc  a                                        ; $6DFB: $3C
    ld   [hl], a                                  ; $6DFC: $77
    ret                                           ; $6DFD: $C9


jr_00C_6DFE:
    cp   $05                                      ; $6DFE: $FE $05
    jr   nz, jr_00C_6E10                          ; $6E00: $20 $0E

    call Call_00C_4680                            ; $6E02: $CD $80 $46
    ld   hl, $9C7B                                ; $6E05: $21 $7B $9C
    ld   a, $06                                   ; $6E08: $3E $06
    ld   [hl+], a                                 ; $6E0A: $22
    inc  a                                        ; $6E0B: $3C
    ld   [hl+], a                                 ; $6E0C: $22
    inc  a                                        ; $6E0D: $3C
    ld   [hl], a                                  ; $6E0E: $77
    ret                                           ; $6E0F: $C9


jr_00C_6E10:
    cp   $06                                      ; $6E10: $FE $06
    jr   nz, jr_00C_6E25                          ; $6E12: $20 $11

    call Call_00C_4680                            ; $6E14: $CD $80 $46
    ld   hl, $9C7F                                ; $6E17: $21 $7F $9C
    ld   a, $06                                   ; $6E1A: $3E $06
    ld   [hl], a                                  ; $6E1C: $77
    inc  a                                        ; $6E1D: $3C
    ld   hl, $9C60                                ; $6E1E: $21 $60 $9C
    ld   [hl+], a                                 ; $6E21: $22
    inc  a                                        ; $6E22: $3C
    ld   [hl], a                                  ; $6E23: $77
    ret                                           ; $6E24: $C9


jr_00C_6E25:
    call Call_00C_4680                            ; $6E25: $CD $80 $46
    ld   hl, $9C63                                ; $6E28: $21 $63 $9C
    ld   a, $06                                   ; $6E2B: $3E $06
    ld   [hl+], a                                 ; $6E2D: $22
    inc  a                                        ; $6E2E: $3C
    ld   [hl+], a                                 ; $6E2F: $22
    inc  a                                        ; $6E30: $3C
    ld   [hl], a                                  ; $6E31: $77
    ret                                           ; $6E32: $C9


Jump_00C_6E33:
    ld   a, [$D793]                               ; $6E33: $FA $93 $D7
    and  a                                        ; $6E36: $A7
    jr   nz, jr_00C_6E40                          ; $6E37: $20 $07

    ld   hl, $9C16                                ; $6E39: $21 $16 $9C
    call Call_00C_6C86                            ; $6E3C: $CD $86 $6C
    ret                                           ; $6E3F: $C9


jr_00C_6E40:
    cp   $01                                      ; $6E40: $FE $01
    jr   nz, jr_00C_6E4B                          ; $6E42: $20 $07

    ld   hl, $9C1A                                ; $6E44: $21 $1A $9C
    call Call_00C_6C86                            ; $6E47: $CD $86 $6C
    ret                                           ; $6E4A: $C9


jr_00C_6E4B:
    cp   $02                                      ; $6E4B: $FE $02
    jr   nz, jr_00C_6E56                          ; $6E4D: $20 $07

    ld   hl, $9C1E                                ; $6E4F: $21 $1E $9C
    call Call_00C_6C8F                            ; $6E52: $CD $8F $6C
    ret                                           ; $6E55: $C9


jr_00C_6E56:
    cp   $03                                      ; $6E56: $FE $03
    jr   nz, jr_00C_6E61                          ; $6E58: $20 $07

    ld   hl, $9C02                                ; $6E5A: $21 $02 $9C
    call Call_00C_6C86                            ; $6E5D: $CD $86 $6C
    ret                                           ; $6E60: $C9


jr_00C_6E61:
    cp   $04                                      ; $6E61: $FE $04
    jr   nz, jr_00C_6E6C                          ; $6E63: $20 $07

    ld   hl, $9C77                                ; $6E65: $21 $77 $9C
    call Call_00C_6C9B                            ; $6E68: $CD $9B $6C
    ret                                           ; $6E6B: $C9


jr_00C_6E6C:
    cp   $05                                      ; $6E6C: $FE $05
    jr   nz, jr_00C_6E77                          ; $6E6E: $20 $07

    ld   hl, $9C7B                                ; $6E70: $21 $7B $9C
    call Call_00C_6C9B                            ; $6E73: $CD $9B $6C
    ret                                           ; $6E76: $C9


jr_00C_6E77:
    cp   $06                                      ; $6E77: $FE $06
    jr   nz, jr_00C_6E82                          ; $6E79: $20 $07

    ld   hl, $9C7F                                ; $6E7B: $21 $7F $9C
    call Call_00C_6CA4                            ; $6E7E: $CD $A4 $6C
    ret                                           ; $6E81: $C9


jr_00C_6E82:
    ld   hl, $9C63                                ; $6E82: $21 $63 $9C
    call Call_00C_6C9B                            ; $6E85: $CD $9B $6C
    ret                                           ; $6E88: $C9


Call_00C_6E89:
    ld   hl, $9C00                                ; $6E89: $21 $00 $9C
    ld   a, $0C                                   ; $6E8C: $3E $0C
    ld   [hl+], a                                 ; $6E8E: $22
    ld   [hl+], a                                 ; $6E8F: $22
    ld   [hl+], a                                 ; $6E90: $22
    ld   [hl+], a                                 ; $6E91: $22
    ld   [hl+], a                                 ; $6E92: $22
    ld   [hl+], a                                 ; $6E93: $22
    ld   [hl+], a                                 ; $6E94: $22
    ld   a, $09                                   ; $6E95: $3E $09
    ld   [hl], a                                  ; $6E97: $77
    ld   hl, $9C20                                ; $6E98: $21 $20 $9C
    ld   a, $A2                                   ; $6E9B: $3E $A2
    ld   [hl+], a                                 ; $6E9D: $22
    ld   a, $09                                   ; $6E9E: $3E $09
    ld   [hl+], a                                 ; $6EA0: $22
    ld   a, $B3                                   ; $6EA1: $3E $B3
    ld   [hl+], a                                 ; $6EA3: $22
    inc  a                                        ; $6EA4: $3C
    ld   [hl+], a                                 ; $6EA5: $22
    inc  a                                        ; $6EA6: $3C
    ld   [hl+], a                                 ; $6EA7: $22
    ld   a, $09                                   ; $6EA8: $3E $09
    ld   [hl+], a                                 ; $6EAA: $22
    ld   a, $7F                                   ; $6EAB: $3E $7F
    ld   [hl+], a                                 ; $6EAD: $22
    ld   a, $09                                   ; $6EAE: $3E $09
    ld   [hl], a                                  ; $6EB0: $77
    ld   hl, $9C40                                ; $6EB1: $21 $40 $9C
    ld   a, $A5                                   ; $6EB4: $3E $A5
    ld   [hl+], a                                 ; $6EB6: $22
    ld   a, $09                                   ; $6EB7: $3E $09
    ld   [hl+], a                                 ; $6EB9: $22
    ld   a, $B6                                   ; $6EBA: $3E $B6
    ld   [hl+], a                                 ; $6EBC: $22
    inc  a                                        ; $6EBD: $3C
    ld   [hl+], a                                 ; $6EBE: $22
    inc  a                                        ; $6EBF: $3C
    ld   [hl+], a                                 ; $6EC0: $22
    ld   a, $09                                   ; $6EC1: $3E $09
    ld   [hl+], a                                 ; $6EC3: $22
    ld   a, $7F                                   ; $6EC4: $3E $7F
    ld   [hl+], a                                 ; $6EC6: $22
    ld   a, $09                                   ; $6EC7: $3E $09
    ld   [hl], a                                  ; $6EC9: $77
    ld   hl, $9C60                                ; $6ECA: $21 $60 $9C
    ld   a, $0A                                   ; $6ECD: $3E $0A
    ld   [hl+], a                                 ; $6ECF: $22
    ld   [hl+], a                                 ; $6ED0: $22
    ld   [hl+], a                                 ; $6ED1: $22
    ld   [hl+], a                                 ; $6ED2: $22
    ld   [hl+], a                                 ; $6ED3: $22
    ld   [hl+], a                                 ; $6ED4: $22
    ld   [hl+], a                                 ; $6ED5: $22
    ld   a, $09                                   ; $6ED6: $3E $09
    ld   [hl], a                                  ; $6ED8: $77
    ld   hl, $9C80                                ; $6ED9: $21 $80 $9C
    ld   a, $E1                                   ; $6EDC: $3E $E1
    ld   [hl+], a                                 ; $6EDE: $22
    inc  a                                        ; $6EDF: $3C
    ld   [hl+], a                                 ; $6EE0: $22
    ld   a, $09                                   ; $6EE1: $3E $09
    ld   [hl+], a                                 ; $6EE3: $22
    ld   a, $F0                                   ; $6EE4: $3E $F0
    ld   [hl+], a                                 ; $6EE6: $22
    inc  a                                        ; $6EE7: $3C
    ld   [hl+], a                                 ; $6EE8: $22
    inc  a                                        ; $6EE9: $3C
    ld   [hl+], a                                 ; $6EEA: $22
    ld   a, $09                                   ; $6EEB: $3E $09
    ld   [hl+], a                                 ; $6EED: $22
    ld   [hl], a                                  ; $6EEE: $77
    ld   hl, $9CA0                                ; $6EEF: $21 $A0 $9C
    ld   a, $E4                                   ; $6EF2: $3E $E4
    ld   [hl+], a                                 ; $6EF4: $22
    inc  a                                        ; $6EF5: $3C
    ld   [hl+], a                                 ; $6EF6: $22
    ld   a, $09                                   ; $6EF7: $3E $09
    ld   [hl+], a                                 ; $6EF9: $22
    ld   a, $F3                                   ; $6EFA: $3E $F3
    ld   [hl+], a                                 ; $6EFC: $22
    inc  a                                        ; $6EFD: $3C
    ld   [hl+], a                                 ; $6EFE: $22
    inc  a                                        ; $6EFF: $3C
    ld   [hl+], a                                 ; $6F00: $22
    ld   a, $09                                   ; $6F01: $3E $09
    ld   [hl+], a                                 ; $6F03: $22
    ld   [hl], a                                  ; $6F04: $77
    ld   hl, $9CC0                                ; $6F05: $21 $C0 $9C
    ld   a, $0B                                   ; $6F08: $3E $0B
    ld   [hl+], a                                 ; $6F0A: $22
    ld   [hl+], a                                 ; $6F0B: $22
    ld   [hl+], a                                 ; $6F0C: $22
    ld   [hl+], a                                 ; $6F0D: $22
    ld   [hl+], a                                 ; $6F0E: $22
    ld   [hl+], a                                 ; $6F0F: $22
    ld   [hl+], a                                 ; $6F10: $22
    ld   a, $0E                                   ; $6F11: $3E $0E
    ld   [hl], a                                  ; $6F13: $77
    ld   hl, $9CE0                                ; $6F14: $21 $E0 $9C
    ld   a, $0F                                   ; $6F17: $3E $0F
    ld   [hl+], a                                 ; $6F19: $22
    ld   a, $72                                   ; $6F1A: $3E $72
    ld   [hl+], a                                 ; $6F1C: $22
    inc  a                                        ; $6F1D: $3C
    ld   [hl+], a                                 ; $6F1E: $22
    inc  a                                        ; $6F1F: $3C
    ld   [hl+], a                                 ; $6F20: $22
    inc  a                                        ; $6F21: $3C
    ld   [hl+], a                                 ; $6F22: $22
    inc  a                                        ; $6F23: $3C
    ld   [hl+], a                                 ; $6F24: $22
    ld   a, $72                                   ; $6F25: $3E $72
    ld   [hl+], a                                 ; $6F27: $22
    inc  a                                        ; $6F28: $3C
    ld   [hl], a                                  ; $6F29: $77
    ld   a, [$CF59]                               ; $6F2A: $FA $59 $CF
    bit  0, a                                     ; $6F2D: $CB $47
    jr   z, jr_00C_6F33                           ; $6F2F: $28 $02

    jr   jr_00C_6F41                              ; $6F31: $18 $0E

jr_00C_6F33:
    ld   a, $7F                                   ; $6F33: $3E $7F
    ld   hl, $9C3A                                ; $6F35: $21 $3A $9C
    ld   [hl+], a                                 ; $6F38: $22
    ld   [hl+], a                                 ; $6F39: $22
    ld   [hl], a                                  ; $6F3A: $77
    ld   hl, $9C5A                                ; $6F3B: $21 $5A $9C
    ld   [hl+], a                                 ; $6F3E: $22
    ld   [hl+], a                                 ; $6F3F: $22
    ld   [hl], a                                  ; $6F40: $77

jr_00C_6F41:
    ld   a, [$CF59]                               ; $6F41: $FA $59 $CF
    bit  1, a                                     ; $6F44: $CB $4F
    jr   z, jr_00C_6F4A                           ; $6F46: $28 $02

    jr   jr_00C_6F5E                              ; $6F48: $18 $14

jr_00C_6F4A:
    ld   a, $7F                                   ; $6F4A: $3E $7F
    ld   hl, $9C3E                                ; $6F4C: $21 $3E $9C
    ld   [hl+], a                                 ; $6F4F: $22
    ld   [hl], a                                  ; $6F50: $77
    ld   hl, $9C20                                ; $6F51: $21 $20 $9C
    ld   [hl], a                                  ; $6F54: $77
    ld   hl, $9C5E                                ; $6F55: $21 $5E $9C
    ld   [hl+], a                                 ; $6F58: $22
    ld   [hl], a                                  ; $6F59: $77
    ld   hl, $9C40                                ; $6F5A: $21 $40 $9C
    ld   [hl], a                                  ; $6F5D: $77

jr_00C_6F5E:
    ld   a, [$CF59]                               ; $6F5E: $FA $59 $CF
    bit  2, a                                     ; $6F61: $CB $57
    jr   z, jr_00C_6F67                           ; $6F63: $28 $02

    jr   jr_00C_6F75                              ; $6F65: $18 $0E

jr_00C_6F67:
    ld   a, $7F                                   ; $6F67: $3E $7F
    ld   hl, $9C22                                ; $6F69: $21 $22 $9C
    ld   [hl+], a                                 ; $6F6C: $22
    ld   [hl+], a                                 ; $6F6D: $22
    ld   [hl], a                                  ; $6F6E: $77
    ld   hl, $9C42                                ; $6F6F: $21 $42 $9C
    ld   [hl+], a                                 ; $6F72: $22
    ld   [hl+], a                                 ; $6F73: $22
    ld   [hl], a                                  ; $6F74: $77

jr_00C_6F75:
    ld   a, [$CF59]                               ; $6F75: $FA $59 $CF
    bit  3, a                                     ; $6F78: $CB $5F
    jr   z, jr_00C_6F7E                           ; $6F7A: $28 $02

    jr   jr_00C_6F8C                              ; $6F7C: $18 $0E

jr_00C_6F7E:
    ld   a, $7F                                   ; $6F7E: $3E $7F
    ld   hl, $9C97                                ; $6F80: $21 $97 $9C
    ld   [hl+], a                                 ; $6F83: $22
    ld   [hl+], a                                 ; $6F84: $22
    ld   [hl], a                                  ; $6F85: $77
    ld   hl, $9CB7                                ; $6F86: $21 $B7 $9C
    ld   [hl+], a                                 ; $6F89: $22
    ld   [hl+], a                                 ; $6F8A: $22
    ld   [hl], a                                  ; $6F8B: $77

jr_00C_6F8C:
    ld   a, [$CF59]                               ; $6F8C: $FA $59 $CF
    bit  4, a                                     ; $6F8F: $CB $67
    jr   z, jr_00C_6F95                           ; $6F91: $28 $02

    jr   jr_00C_6FA3                              ; $6F93: $18 $0E

jr_00C_6F95:
    ld   a, $7F                                   ; $6F95: $3E $7F
    ld   hl, $9C9B                                ; $6F97: $21 $9B $9C
    ld   [hl+], a                                 ; $6F9A: $22
    ld   [hl+], a                                 ; $6F9B: $22
    ld   [hl], a                                  ; $6F9C: $77
    ld   hl, $9CBB                                ; $6F9D: $21 $BB $9C
    ld   [hl+], a                                 ; $6FA0: $22
    ld   [hl+], a                                 ; $6FA1: $22
    ld   [hl], a                                  ; $6FA2: $77

jr_00C_6FA3:
    ld   a, [$CF59]                               ; $6FA3: $FA $59 $CF
    bit  5, a                                     ; $6FA6: $CB $6F
    jr   z, jr_00C_6FAC                           ; $6FA8: $28 $02

    jr   jr_00C_6FC0                              ; $6FAA: $18 $14

jr_00C_6FAC:
    ld   a, $7F                                   ; $6FAC: $3E $7F
    ld   hl, $9C9F                                ; $6FAE: $21 $9F $9C
    ld   [hl], a                                  ; $6FB1: $77
    ld   hl, $9C80                                ; $6FB2: $21 $80 $9C
    ld   [hl+], a                                 ; $6FB5: $22
    ld   [hl], a                                  ; $6FB6: $77
    ld   hl, $9CBF                                ; $6FB7: $21 $BF $9C
    ld   [hl], a                                  ; $6FBA: $77
    ld   hl, $9CA0                                ; $6FBB: $21 $A0 $9C
    ld   [hl+], a                                 ; $6FBE: $22
    ld   [hl], a                                  ; $6FBF: $77

jr_00C_6FC0:
    ld   a, [$CF59]                               ; $6FC0: $FA $59 $CF
    bit  6, a                                     ; $6FC3: $CB $77
    jr   z, jr_00C_6FC8                           ; $6FC5: $28 $01

    ret                                           ; $6FC7: $C9


jr_00C_6FC8:
    ld   a, $7F                                   ; $6FC8: $3E $7F
    ld   hl, $9C83                                ; $6FCA: $21 $83 $9C
    ld   [hl+], a                                 ; $6FCD: $22
    ld   [hl+], a                                 ; $6FCE: $22
    ld   [hl], a                                  ; $6FCF: $77
    ld   hl, $9CA3                                ; $6FD0: $21 $A3 $9C
    ld   [hl+], a                                 ; $6FD3: $22
    ld   [hl+], a                                 ; $6FD4: $22
    ld   [hl], a                                  ; $6FD5: $77
    ret                                           ; $6FD6: $C9

; $1029 bytes of free space start at $6FD7.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

