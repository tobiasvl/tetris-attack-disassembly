; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $009", ROMX[$4000], BANK[$9]

Call_009_4000:
    xor  a                                        ; $4000: $AF
    ld   [$D501], a                               ; $4001: $EA $01 $D5
    ld   [$D502], a                               ; $4004: $EA $02 $D5
    ld   [$D503], a                               ; $4007: $EA $03 $D5
    ld   [$D504], a                               ; $400A: $EA $04 $D5
    ld   [$D506], a                               ; $400D: $EA $06 $D5
    ld   [$D508], a                               ; $4010: $EA $08 $D5
    ld   [$D50A], a                               ; $4013: $EA $0A $D5
    ld   [$D50C], a                               ; $4016: $EA $0C $D5
    ld   [$D50D], a                               ; $4019: $EA $0D $D5
    ld   [$D50E], a                               ; $401C: $EA $0E $D5
    ld   [$D50F], a                               ; $401F: $EA $0F $D5
    ld   [$D660], a                               ; $4022: $EA $60 $D6
    ld   [$D661], a                               ; $4025: $EA $61 $D6
    ld   [$D662], a                               ; $4028: $EA $62 $D6
    ld   [$D663], a                               ; $402B: $EA $63 $D6
    ld   [$D664], a                               ; $402E: $EA $64 $D6
    ld   [$D665], a                               ; $4031: $EA $65 $D6
    ld   [$D666], a                               ; $4034: $EA $66 $D6
    ld   [$D667], a                               ; $4037: $EA $67 $D6
    ld   [$D540], a                               ; $403A: $EA $40 $D5
    ld   [$D541], a                               ; $403D: $EA $41 $D5
    ld   [$D690], a                               ; $4040: $EA $90 $D6
    ld   [$D691], a                               ; $4043: $EA $91 $D6
    ld   [$D692], a                               ; $4046: $EA $92 $D6
    ld   [$D693], a                               ; $4049: $EA $93 $D6
    ld   [$D694], a                               ; $404C: $EA $94 $D6
    ld   [$D695], a                               ; $404F: $EA $95 $D6
    ld   [$D69F], a                               ; $4052: $EA $9F $D6
    ld   [$D6A0], a                               ; $4055: $EA $A0 $D6
    ld   [$D6A1], a                               ; $4058: $EA $A1 $D6
    ld   [$D6A2], a                               ; $405B: $EA $A2 $D6
    ld   [$D709], a                               ; $405E: $EA $09 $D7
    ld   [$D70A], a                               ; $4061: $EA $0A $D7
    ld   [$D794], a                               ; $4064: $EA $94 $D7
    ld   a, $01                                   ; $4067: $3E $01
    ld   [$D670], a                               ; $4069: $EA $70 $D6
    ld   a, $03                                   ; $406C: $3E $03
    ld   [$D500], a                               ; $406E: $EA $00 $D5
    ret                                           ; $4071: $C9


Call_009_4072:
    ret                                           ; $4072: $C9


Call_009_4073:
    ret                                           ; $4073: $C9


Call_009_4074:
    ret                                           ; $4074: $C9


Call_009_4075:
    ld   a, [$D76D]                               ; $4075: $FA $6D $D7
    and  a                                        ; $4078: $A7
    jr   z, jr_009_408D                           ; $4079: $28 $12

    cp   $01                                      ; $407B: $FE $01
    jr   nz, jr_009_4083                          ; $407D: $20 $04

    call Call_009_41EF                            ; $407F: $CD $EF $41
    ret                                           ; $4082: $C9


jr_009_4083:
    call Call_009_420B                            ; $4083: $CD $0B $42
    ld   de, $9CD1                                ; $4086: $11 $D1 $9C
    ld   a, $79                                   ; $4089: $3E $79
    ld   [de], a                                  ; $408B: $12
    ret                                           ; $408C: $C9


jr_009_408D:
    ld   a, [$D777]                               ; $408D: $FA $77 $D7
    and  a                                        ; $4090: $A7
    jr   z, jr_009_40C7                           ; $4091: $28 $34

    ld   a, [$D772]                               ; $4093: $FA $72 $D7
    ld   h, a                                     ; $4096: $67
    ld   a, [$D773]                               ; $4097: $FA $73 $D7
    ld   l, a                                     ; $409A: $6F
    xor  a                                        ; $409B: $AF
    ld   [hl+], a                                 ; $409C: $22
    ld   [hl+], a                                 ; $409D: $22
    ld   [hl+], a                                 ; $409E: $22
    ld   [hl+], a                                 ; $409F: $22
    ld   [hl+], a                                 ; $40A0: $22
    ld   [hl+], a                                 ; $40A1: $22
    ld   [hl+], a                                 ; $40A2: $22
    ld   [hl+], a                                 ; $40A3: $22
    ld   [hl+], a                                 ; $40A4: $22
    ld   [hl+], a                                 ; $40A5: $22
    ld   [hl+], a                                 ; $40A6: $22
    ld   [hl+], a                                 ; $40A7: $22
    ld   [hl+], a                                 ; $40A8: $22
    ld   [hl+], a                                 ; $40A9: $22
    ld   [hl+], a                                 ; $40AA: $22
    ld   [hl+], a                                 ; $40AB: $22
    ld   a, h                                     ; $40AC: $7C
    cp   $97                                      ; $40AD: $FE $97
    jr   nz, jr_009_40BE                          ; $40AF: $20 $0D

    ld   a, $95                                   ; $40B1: $3E $95
    ld   [$D772], a                               ; $40B3: $EA $72 $D7
    xor  a                                        ; $40B6: $AF
    ld   [$D773], a                               ; $40B7: $EA $73 $D7
    ld   [$D777], a                               ; $40BA: $EA $77 $D7
    ret                                           ; $40BD: $C9


jr_009_40BE:
    ld   a, h                                     ; $40BE: $7C
    ld   [$D772], a                               ; $40BF: $EA $72 $D7
    ld   a, l                                     ; $40C2: $7D
    ld   [$D773], a                               ; $40C3: $EA $73 $D7
    ret                                           ; $40C6: $C9


jr_009_40C7:
    ld   a, [$D776]                               ; $40C7: $FA $76 $D7
    and  a                                        ; $40CA: $A7
    jr   z, jr_009_40E8                           ; $40CB: $28 $1B

    cp   $01                                      ; $40CD: $FE $01
    jr   nz, jr_009_40DB                          ; $40CF: $20 $0A

    ld   a, [$D70E]                               ; $40D1: $FA $0E $D7
    and  $0F                                      ; $40D4: $E6 $0F
    ret  nz                                       ; $40D6: $C0

    call Call_009_41EF                            ; $40D7: $CD $EF $41
    ret                                           ; $40DA: $C9


jr_009_40DB:
    xor  a                                        ; $40DB: $AF
    ld   [$D776], a                               ; $40DC: $EA $76 $D7
    ld   a, $01                                   ; $40DF: $3E $01
    ld   [$D777], a                               ; $40E1: $EA $77 $D7
    call Call_009_4204                            ; $40E4: $CD $04 $42
    ret                                           ; $40E7: $C9


jr_009_40E8:
    ld   a, [$D775]                               ; $40E8: $FA $75 $D7
    bit  4, a                                     ; $40EB: $CB $67
    jr   nz, jr_009_40F7                          ; $40ED: $20 $08

    cp   $04                                      ; $40EF: $FE $04
    jr   nz, jr_009_40F9                          ; $40F1: $20 $06

    xor  a                                        ; $40F3: $AF
    ld   [$D775], a                               ; $40F4: $EA $75 $D7

jr_009_40F7:
    jr   jr_009_40FE                              ; $40F7: $18 $05

jr_009_40F9:
    inc  a                                        ; $40F9: $3C
    ld   [$D775], a                               ; $40FA: $EA $75 $D7
    ret                                           ; $40FD: $C9


jr_009_40FE:
    ld   a, [$D772]                               ; $40FE: $FA $72 $D7
    ld   d, a                                     ; $4101: $57
    ld   a, [$D773]                               ; $4102: $FA $73 $D7
    ld   e, a                                     ; $4105: $5F
    ld   a, [$D770]                               ; $4106: $FA $70 $D7
    ld   h, a                                     ; $4109: $67
    ld   a, [$D771]                               ; $410A: $FA $71 $D7
    ld   l, a                                     ; $410D: $6F
    ld   a, [hl+]                                 ; $410E: $2A
    cp   $FF                                      ; $410F: $FE $FF
    jr   z, jr_009_413D                           ; $4111: $28 $2A

    ld   [de], a                                  ; $4113: $12
    inc  de                                       ; $4114: $13
    ld   [de], a                                  ; $4115: $12
    inc  de                                       ; $4116: $13
    ld   a, [hl+]                                 ; $4117: $2A
    ld   [de], a                                  ; $4118: $12
    inc  de                                       ; $4119: $13
    ld   [de], a                                  ; $411A: $12
    inc  de                                       ; $411B: $13
    ld   a, [hl+]                                 ; $411C: $2A
    ld   [de], a                                  ; $411D: $12
    inc  de                                       ; $411E: $13
    ld   [de], a                                  ; $411F: $12
    inc  de                                       ; $4120: $13
    ld   a, [hl+]                                 ; $4121: $2A
    ld   [de], a                                  ; $4122: $12
    inc  de                                       ; $4123: $13
    ld   [de], a                                  ; $4124: $12
    inc  de                                       ; $4125: $13
    ld   a, [hl+]                                 ; $4126: $2A
    ld   [de], a                                  ; $4127: $12
    inc  de                                       ; $4128: $13
    ld   [de], a                                  ; $4129: $12
    inc  de                                       ; $412A: $13
    ld   a, [hl+]                                 ; $412B: $2A
    ld   [de], a                                  ; $412C: $12
    inc  de                                       ; $412D: $13
    ld   [de], a                                  ; $412E: $12
    inc  de                                       ; $412F: $13
    ld   a, [hl+]                                 ; $4130: $2A
    ld   [de], a                                  ; $4131: $12
    inc  de                                       ; $4132: $13
    ld   [de], a                                  ; $4133: $12
    inc  de                                       ; $4134: $13
    ld   a, [hl+]                                 ; $4135: $2A
    ld   [de], a                                  ; $4136: $12
    inc  de                                       ; $4137: $13
    ld   [de], a                                  ; $4138: $12
    inc  de                                       ; $4139: $13
    jp   Jump_009_41D9                            ; $413A: $C3 $D9 $41


jr_009_413D:
    ld   a, [hl+]                                 ; $413D: $2A
    cp   $FF                                      ; $413E: $FE $FF
    jr   z, jr_009_4172                           ; $4140: $28 $30

    ld   bc, $0006                                ; $4142: $01 $06 $00
    add  hl, bc                                   ; $4145: $09
    ld   a, h                                     ; $4146: $7C
    ld   [$D770], a                               ; $4147: $EA $70 $D7
    ld   a, l                                     ; $414A: $7D
    ld   [$D771], a                               ; $414B: $EA $71 $D7
    ld   a, [$D76C]                               ; $414E: $FA $6C $D7
    and  a                                        ; $4151: $A7
    jr   nz, jr_009_4163                          ; $4152: $20 $0F

    inc  a                                        ; $4154: $3C
    ld   [$D76C], a                               ; $4155: $EA $6C $D7
    ld   a, $95                                   ; $4158: $3E $95
    ld   [$D772], a                               ; $415A: $EA $72 $D7
    ld   a, $B0                                   ; $415D: $3E $B0
    ld   [$D773], a                               ; $415F: $EA $73 $D7
    ret                                           ; $4162: $C9


jr_009_4163:
    xor  a                                        ; $4163: $AF
    ld   [$D76C], a                               ; $4164: $EA $6C $D7
    ld   a, $96                                   ; $4167: $3E $96
    ld   [$D772], a                               ; $4169: $EA $72 $D7
    ld   a, $50                                   ; $416C: $3E $50
    ld   [$D773], a                               ; $416E: $EA $73 $D7
    ret                                           ; $4171: $C9


jr_009_4172:
    ld   a, [hl+]                                 ; $4172: $2A
    cp   $FF                                      ; $4173: $FE $FF
    jr   z, jr_009_4198                           ; $4175: $28 $21

    ld   bc, $0005                                ; $4177: $01 $05 $00
    add  hl, bc                                   ; $417A: $09
    ld   a, h                                     ; $417B: $7C
    ld   [$D770], a                               ; $417C: $EA $70 $D7
    ld   a, l                                     ; $417F: $7D
    ld   [$D771], a                               ; $4180: $EA $71 $D7
    ld   a, $95                                   ; $4183: $3E $95
    ld   [$D772], a                               ; $4185: $EA $72 $D7
    xor  a                                        ; $4188: $AF
    ld   [$D773], a                               ; $4189: $EA $73 $D7
    ld   [$D775], a                               ; $418C: $EA $75 $D7
    ld   [$D76C], a                               ; $418F: $EA $6C $D7
    ld   a, $01                                   ; $4192: $3E $01
    ld   [$D776], a                               ; $4194: $EA $76 $D7
    ret                                           ; $4197: $C9


jr_009_4198:
    ld   a, $01                                   ; $4198: $3E $01
    ld   [$D76D], a                               ; $419A: $EA $6D $D7
    ld   a, $95                                   ; $419D: $3E $95
    ld   [$D772], a                               ; $419F: $EA $72 $D7
    xor  a                                        ; $41A2: $AF
    ld   [$D773], a                               ; $41A3: $EA $73 $D7
    ret                                           ; $41A6: $C9


    ld   a, [$D767]                               ; $41A7: $FA $67 $D7
    inc  a                                        ; $41AA: $3C
    ld   [$D767], a                               ; $41AB: $EA $67 $D7
    xor  a                                        ; $41AE: $AF
    ld   [$D774], a                               ; $41AF: $EA $74 $D7
    ld   [$D770], a                               ; $41B2: $EA $70 $D7
    ld   [$D771], a                               ; $41B5: $EA $71 $D7
    ld   [$D772], a                               ; $41B8: $EA $72 $D7
    ld   [$D773], a                               ; $41BB: $EA $73 $D7
    ld   a, [$D540]                               ; $41BE: $FA $40 $D5
    dec  a                                        ; $41C1: $3D
    jr   nz, jr_009_41C8                          ; $41C2: $20 $04

    ld   [$D540], a                               ; $41C4: $EA $40 $D5
    ret                                           ; $41C7: $C9


jr_009_41C8:
    ld   [$D540], a                               ; $41C8: $EA $40 $D5
    ld   b, a                                     ; $41CB: $47
    ld   hl, $D541                                ; $41CC: $21 $41 $D5
    ld   de, $D542                                ; $41CF: $11 $42 $D5

jr_009_41D2:
    ld   a, [de]                                  ; $41D2: $1A
    ld   [hl+], a                                 ; $41D3: $22
    dec  b                                        ; $41D4: $05
    ret  z                                        ; $41D5: $C8

    inc  de                                       ; $41D6: $13
    jr   jr_009_41D2                              ; $41D7: $18 $F9

Jump_009_41D9:
    ld   a, h                                     ; $41D9: $7C
    ld   [$D770], a                               ; $41DA: $EA $70 $D7
    ld   a, l                                     ; $41DD: $7D
    ld   [$D771], a                               ; $41DE: $EA $71 $D7
    ld   a, d                                     ; $41E1: $7A
    ld   [$D772], a                               ; $41E2: $EA $72 $D7
    ld   a, e                                     ; $41E5: $7B
    ld   [$D773], a                               ; $41E6: $EA $73 $D7
    ld   a, $3D                                   ; $41E9: $3E $3D
    ld   [$D360], a                               ; $41EB: $EA $60 $D3
    ret                                           ; $41EE: $C9


Call_009_41EF:
    ld   a, [$D70E]                               ; $41EF: $FA $0E $D7
    bit  4, a                                     ; $41F2: $CB $67
    jr   z, jr_009_41FD                           ; $41F4: $28 $07

    ld   de, $9CD1                                ; $41F6: $11 $D1 $9C
    ld   a, $79                                   ; $41F9: $3E $79
    ld   [de], a                                  ; $41FB: $12
    ret                                           ; $41FC: $C9


jr_009_41FD:
    ld   de, $9CD1                                ; $41FD: $11 $D1 $9C
    ld   a, $05                                   ; $4200: $3E $05
    ld   [de], a                                  ; $4202: $12
    ret                                           ; $4203: $C9


Call_009_4204:
    ld   de, $9CD1                                ; $4204: $11 $D1 $9C
    ld   a, $79                                   ; $4207: $3E $79
    ld   [de], a                                  ; $4209: $12
    ret                                           ; $420A: $C9


Call_009_420B:
    ld   a, [$D772]                               ; $420B: $FA $72 $D7
    ld   h, a                                     ; $420E: $67
    ld   a, [$D773]                               ; $420F: $FA $73 $D7
    ld   l, a                                     ; $4212: $6F
    xor  a                                        ; $4213: $AF
    ld   [hl+], a                                 ; $4214: $22
    ld   [hl+], a                                 ; $4215: $22
    ld   [hl+], a                                 ; $4216: $22
    ld   [hl+], a                                 ; $4217: $22
    ld   [hl+], a                                 ; $4218: $22
    ld   [hl+], a                                 ; $4219: $22
    ld   [hl+], a                                 ; $421A: $22
    ld   [hl+], a                                 ; $421B: $22
    ld   [hl+], a                                 ; $421C: $22
    ld   [hl+], a                                 ; $421D: $22
    ld   [hl+], a                                 ; $421E: $22
    ld   [hl+], a                                 ; $421F: $22
    ld   [hl+], a                                 ; $4220: $22
    ld   [hl+], a                                 ; $4221: $22
    ld   [hl+], a                                 ; $4222: $22
    ld   [hl+], a                                 ; $4223: $22
    ld   a, h                                     ; $4224: $7C
    cp   $97                                      ; $4225: $FE $97
    jr   nz, jr_009_426A                          ; $4227: $20 $41

    ld   a, $95                                   ; $4229: $3E $95
    ld   [$D772], a                               ; $422B: $EA $72 $D7
    xor  a                                        ; $422E: $AF
    ld   [$D773], a                               ; $422F: $EA $73 $D7
    ld   [$D777], a                               ; $4232: $EA $77 $D7
    ld   a, [$D767]                               ; $4235: $FA $67 $D7
    inc  a                                        ; $4238: $3C
    ld   [$D767], a                               ; $4239: $EA $67 $D7
    xor  a                                        ; $423C: $AF
    ld   [$D774], a                               ; $423D: $EA $74 $D7
    ld   [$D770], a                               ; $4240: $EA $70 $D7
    ld   [$D771], a                               ; $4243: $EA $71 $D7
    ld   [$D772], a                               ; $4246: $EA $72 $D7
    ld   [$D773], a                               ; $4249: $EA $73 $D7
    ld   [$D76D], a                               ; $424C: $EA $6D $D7
    ld   a, [$D540]                               ; $424F: $FA $40 $D5
    dec  a                                        ; $4252: $3D
    jr   nz, jr_009_4259                          ; $4253: $20 $04

    ld   [$D540], a                               ; $4255: $EA $40 $D5
    ret                                           ; $4258: $C9


jr_009_4259:
    ld   [$D540], a                               ; $4259: $EA $40 $D5
    ld   b, a                                     ; $425C: $47
    ld   hl, $D541                                ; $425D: $21 $41 $D5
    ld   de, $D542                                ; $4260: $11 $42 $D5

jr_009_4263:
    ld   a, [de]                                  ; $4263: $1A
    ld   [hl+], a                                 ; $4264: $22
    dec  b                                        ; $4265: $05
    ret  z                                        ; $4266: $C8

    inc  de                                       ; $4267: $13
    jr   jr_009_4263                              ; $4268: $18 $F9

jr_009_426A:
    ld   a, h                                     ; $426A: $7C
    ld   [$D772], a                               ; $426B: $EA $72 $D7
    ld   a, l                                     ; $426E: $7D
    ld   [$D773], a                               ; $426F: $EA $73 $D7
    ret                                           ; $4272: $C9


Call_009_4273:
IF DEF(V11)
    ld   a, [$D763]                               ; v1.1 $4273
    and  a                                        ; v1.1 $4276
    ret  nz                                       ; v1.1 $4277
ENDC
    ldh  a, [$FF81]                               ; $4273: $F0 $81
    and  a                                        ; $4275: $A7
    ret  z                                        ; $4276: $C8

    bit  0, a                                     ; $4277: $CB $47
    jp   z, Jump_009_4454                         ; $4279: $CA $54 $44

    ld   a, $39                                   ; $427C: $3E $39
    ld   [$D360], a                               ; $427E: $EA $60 $D3
    call Call_009_4521                            ; $4281: $CD $21 $45
    call Call_009_454E                            ; $4284: $CD $4E $45
    ld   a, [hl]                                  ; $4287: $7E
    cp   $68                                      ; $4288: $FE $68
    jr   nz, jr_009_4299                          ; $428A: $20 $0D

    call Call_009_49C6                            ; $428C: $CD $C6 $49
    ld   a, [$D2B3]                               ; $428F: $FA $B3 $D2
    and  a                                        ; $4292: $A7
    jr   z, jr_009_42E1                           ; $4293: $28 $4C

    call Call_009_42E5                            ; $4295: $CD $E5 $42
    ret                                           ; $4298: $C9


jr_009_4299:
    cp   $66                                      ; $4299: $FE $66
    jr   nz, jr_009_42A7                          ; $429B: $20 $0A

    ld   a, [$D762]                               ; $429D: $FA $62 $D7
    and  a                                        ; $42A0: $A7
    ret  z                                        ; $42A1: $C8

    dec  a                                        ; $42A2: $3D
    ld   [$D762], a                               ; $42A3: $EA $62 $D7
    ret                                           ; $42A6: $C9


jr_009_42A7:
    cp   $67                                      ; $42A7: $FE $67
    jr   nz, jr_009_42AD                          ; $42A9: $20 $02

    jr   jr_009_42CA                              ; $42AB: $18 $1D

jr_009_42AD:
    ld   b, a                                     ; $42AD: $47
    ld   hl, $D2A0                                ; $42AE: $21 $A0 $D2
    ld   a, [$D762]                               ; $42B1: $FA $62 $D7
    add  l                                        ; $42B4: $85
    ld   l, a                                     ; $42B5: $6F
    ld   a, b                                     ; $42B6: $78
    ld   [hl], a                                  ; $42B7: $77
    ld   a, [$D762]                               ; $42B8: $FA $62 $D7
    ld   d, $99                                   ; $42BB: $16 $99
    add  $46                                      ; $42BD: $C6 $46
    ld   e, a                                     ; $42BF: $5F
    call Call_009_4521                            ; $42C0: $CD $21 $45
    call Call_009_454E                            ; $42C3: $CD $4E $45
    ld   a, [hl]                                  ; $42C6: $7E
    call Call_009_4564                            ; $42C7: $CD $64 $45

IF DEF(V11)
    ld   a, [$D760]                               ; v1.1 $42CF
    ld   [$D7A0], a                               ; v1.1 $42D2
    ld   a, [$D761]                               ; v1.1 $42D5
    ld   [$D7A1], a                               ; v1.1 $42D8
    ld   a, [$D762]                               ; v1.1 $42DB
    ld   [$D7A2], a                               ; v1.1 $42DE
ENDC
jr_009_42CA:
    ld   a, [$D762]                               ; $42CA: $FA $62 $D7
    cp   $07                                      ; $42CD: $FE $07
    jr   z, jr_009_42D6                           ; $42CF: $28 $05

    inc  a                                        ; $42D1: $3C
    ld   [$D762], a                               ; $42D2: $EA $62 $D7
    ret                                           ; $42D5: $C9


jr_009_42D6:
    ld   a, $88                                   ; $42D6: $3E $88
    ld   [$D760], a                               ; $42D8: $EA $60 $D7
    ld   a, $80                                   ; $42DB: $3E $80
    ld   [$D761], a                               ; $42DD: $EA $61 $D7
    ret                                           ; $42E0: $C9


jr_009_42E1:
    call Call_009_42F7                            ; $42E1: $CD $F7 $42
    ret                                           ; $42E4: $C9


Call_009_42E5:
    ld   a, $01                                   ; $42E5: $3E $01
    ld   [$D763], a                               ; $42E7: $EA $63 $D7
    xor  a                                        ; $42EA: $AF
    ld   [$D2B3], a                               ; $42EB: $EA $B3 $D2
    ld   [$D762], a                               ; $42EE: $EA $62 $D7
    ld   a, $45                                   ; $42F1: $3E $45
    ld   [$D360], a                               ; $42F3: $EA $60 $D3
    ret                                           ; $42F6: $C9


Call_009_42F7:
    ld   a, $04                                   ; $42F7: $3E $04
    ld   [$D360], a                               ; $42F9: $EA $60 $D3
    ld   a, [$D2AD]                               ; $42FC: $FA $AD $D2
    rla                                           ; $42FF: $17
    jr   nc, jr_009_4378                          ; $4300: $30 $76

    ld   a, [$D501]                               ; $4302: $FA $01 $D5
    cp   $66                                      ; $4305: $FE $66
    jp   nz, Jump_009_444B                        ; $4307: $C2 $4B $44

    call Call_009_4736                            ; $430A: $CD $36 $47
    call Call_009_47FD                            ; $430D: $CD $FD $47
    ld   a, [$D763]                               ; $4310: $FA $63 $D7
    and  a                                        ; $4313: $A7
    jr   z, jr_009_431D                           ; $4314: $28 $07

IF DEF(V11)
ELSE
    xor  a                                        ; $4316: $AF
    ld   [$D763], a                               ; $4317: $EA $63 $D7
ENDC
    jp   Jump_009_444B                            ; $431A: $C3 $4B $44


jr_009_431D:
    ld   a, $07                                   ; $431D: $3E $07
    ld   [$CFD1], a                               ; $431F: $EA $D1 $CF
    ld   a, $09                                   ; $4322: $3E $09
    ld   [$C0A0], a                               ; $4324: $EA $A0 $C0
    ld   a, [$C0A3]                               ; $4327: $FA $A3 $C0
    ld   [$CF50], a                               ; $432A: $EA $50 $CF
    ld   a, [$D2AF]                               ; $432D: $FA $AF $D2
    ld   [$CF51], a                               ; $4330: $EA $51 $CF
    ld   a, [$C0B1]                               ; $4333: $FA $B1 $C0
    ld   [$CF52], a                               ; $4336: $EA $52 $CF
    ld   a, [$C0B2]                               ; $4339: $FA $B2 $C0
    ld   [$CF53], a                               ; $433C: $EA $53 $CF
    ld   a, [$C0B3]                               ; $433F: $FA $B3 $C0
    ld   [$CF54], a                               ; $4342: $EA $54 $CF
    ld   a, [$C0B4]                               ; $4345: $FA $B4 $C0
    ld   [$CF55], a                               ; $4348: $EA $55 $CF
    ld   a, [$C0B5]                               ; $434B: $FA $B5 $C0
    ld   [$CF56], a                               ; $434E: $EA $56 $CF
    ld   a, [$D2B0]                               ; $4351: $FA $B0 $D2
    ld   [$CF57], a                               ; $4354: $EA $57 $CF
    ld   a, [$D2B1]                               ; $4357: $FA $B1 $D2
    ld   [$CF58], a                               ; $435A: $EA $58 $CF
    ld   a, [$D2B2]                               ; $435D: $FA $B2 $D2
    ld   [$CF59], a                               ; $4360: $EA $59 $CF
    ld   a, $01                                   ; $4363: $3E $01
    ld   [$D79B], a                               ; $4365: $EA $9B $D7
    ld   a, [$CF51]                               ; $4368: $FA $51 $CF
    cp   $07                                      ; $436B: $FE $07
    jr   c, jr_009_4373                           ; $436D: $38 $04

    ld   [$D2B7], a                               ; $436F: $EA $B7 $D2
    ret                                           ; $4372: $C9


jr_009_4373:
    xor  a                                        ; $4373: $AF
    ld   [$D2B7], a                               ; $4374: $EA $B7 $D2
    ret                                           ; $4377: $C9


jr_009_4378:
    rla                                           ; $4378: $17
    jr   nc, jr_009_43DB                          ; $4379: $30 $60

    ld   a, [$D501]                               ; $437B: $FA $01 $D5
    cp   $46                                      ; $437E: $FE $46
    jp   nz, Jump_009_444B                        ; $4380: $C2 $4B $44

    call Call_009_478C                            ; $4383: $CD $8C $47
    ld   a, [$D763]                               ; $4386: $FA $63 $D7
    and  a                                        ; $4389: $A7
    jr   z, jr_009_4393                           ; $438A: $28 $07

IF DEF(V11)
ELSE
    xor  a                                        ; $438C: $AF
    ld   [$D763], a                               ; $438D: $EA $63 $D7
ENDC
    jp   Jump_009_444B                            ; $4390: $C3 $4B $44


jr_009_4393:
    ld   a, [$D2AE]                               ; $4393: $FA $AE $D2
    ld   [$CF60], a                               ; $4396: $EA $60 $CF
    ld   [$CF6C], a                               ; $4399: $EA $6C $CF
    dec  a                                        ; $439C: $3D
    ld   [$D672], a                               ; $439D: $EA $72 $D6
    ld   a, [$D2AF]                               ; $43A0: $FA $AF $D2
    ld   [$CF61], a                               ; $43A3: $EA $61 $CF
    ld   [$CF6D], a                               ; $43A6: $EA $6D $CF
    ld   a, [$C0E0]                               ; $43A9: $FA $E0 $C0
    ld   [$CF62], a                               ; $43AC: $EA $62 $CF
    ld   a, [$C0E1]                               ; $43AF: $FA $E1 $C0
    ld   [$CF63], a                               ; $43B2: $EA $63 $CF
    ld   a, [$C0E2]                               ; $43B5: $FA $E2 $C0
    ld   [$CF64], a                               ; $43B8: $EA $64 $CF
    ld   a, [$C0E3]                               ; $43BB: $FA $E3 $C0
    ld   [$CF65], a                               ; $43BE: $EA $65 $CF
    ld   a, [$C0E4]                               ; $43C1: $FA $E4 $C0
    ld   [$CF66], a                               ; $43C4: $EA $66 $CF
    xor  a                                        ; $43C7: $AF
    ld   [$CF67], a                               ; $43C8: $EA $67 $CF
    ld   [$CF68], a                               ; $43CB: $EA $68 $CF
    ld   [$CF69], a                               ; $43CE: $EA $69 $CF
    ld   [$CF6A], a                               ; $43D1: $EA $6A $CF
    ld   [$CF6B], a                               ; $43D4: $EA $6B $CF
    call Call_009_4593                            ; $43D7: $CD $93 $45
    ret                                           ; $43DA: $C9


jr_009_43DB:
    ld   a, [$D501]                               ; $43DB: $FA $01 $D5
    cp   $56                                      ; $43DE: $FE $56
    jp   nz, Jump_009_444B                        ; $43E0: $C2 $4B $44

    call Call_009_46C9                            ; $43E3: $CD $C9 $46
    ld   a, [$D763]                               ; $43E6: $FA $63 $D7
    and  a                                        ; $43E9: $A7
    jr   z, jr_009_43F3                           ; $43EA: $28 $07

IF DEF(V11)
ELSE
    xor  a                                        ; $43EC: $AF
    ld   [$D763], a                               ; $43ED: $EA $63 $D7
ENDC
    jp   Jump_009_444B                            ; $43F0: $C3 $4B $44


jr_009_43F3:
    ld   a, [$C0A3]                               ; $43F3: $FA $A3 $C0
    ld   [$CF40], a                               ; $43F6: $EA $40 $CF
    ld   a, [$D2AE]                               ; $43F9: $FA $AE $D2
    ld   [$CF41], a                               ; $43FC: $EA $41 $CF
    ld   [$CF48], a                               ; $43FF: $EA $48 $CF
    ld   a, [$D2AF]                               ; $4402: $FA $AF $D2
    ld   [$CF42], a                               ; $4405: $EA $42 $CF
    ld   [$CF49], a                               ; $4408: $EA $49 $CF
    ld   a, [$C0B1]                               ; $440B: $FA $B1 $C0
    ld   [$CF43], a                               ; $440E: $EA $43 $CF
    ld   a, [$C0B2]                               ; $4411: $FA $B2 $C0
    ld   [$CF44], a                               ; $4414: $EA $44 $CF
    ld   a, [$C0B3]                               ; $4417: $FA $B3 $C0
    ld   [$CF45], a                               ; $441A: $EA $45 $CF
    ld   a, [$C0B4]                               ; $441D: $FA $B4 $C0
    ld   [$CF46], a                               ; $4420: $EA $46 $CF
    ld   a, [$C0B5]                               ; $4423: $FA $B5 $C0
    ld   [$CF47], a                               ; $4426: $EA $47 $CF
    ld   a, $53                                   ; $4429: $3E $53
    ld   [$D501], a                               ; $442B: $EA $01 $D5
    xor  a                                        ; $442E: $AF
    ld   [$D50E], a                               ; $442F: $EA $0E $D5
    ld   [$D662], a                               ; $4432: $EA $62 $D6
    ld   [$D664], a                               ; $4435: $EA $64 $D6
    ld   [$D667], a                               ; $4438: $EA $67 $D6
    ld   [$D666], a                               ; $443B: $EA $66 $D6
    ld   [$D66A], a                               ; $443E: $EA $6A $D6
    ld   [$D66C], a                               ; $4441: $EA $6C $D6
    ld   [$D66F], a                               ; $4444: $EA $6F $D6
    ld   [$D66E], a                               ; $4447: $EA $6E $D6
    ret                                           ; $444A: $C9


Jump_009_444B:
    call Call_009_42E5                            ; $444B: $CD $E5 $42
    ld   a, $45                                   ; $444E: $3E $45
    ld   [$D360], a                               ; $4450: $EA $60 $D3
    ret                                           ; $4453: $C9


Jump_009_4454:
    bit  1, a                                     ; $4454: $CB $4F
    jr   z, jr_009_4496                           ; $4456: $28 $3E

IF DEF(V11)
    ld   a, [$D760]                               ; v1.1 $4463
    cp   $88                                      ; v1.1 $4466
    jr   nz, V11_009_4489                         ; v1.1 $4468
    ld   a, [$D761]                               ; v1.1 $446A
    cp   $80                                      ; v1.1 $446D
    jr   nz, V11_009_4489                         ; v1.1 $446F
    ld   a, [$D7A0]                               ; v1.1 $4471
    ld   [$D760], a                               ; v1.1 $4474
    ld   a, [$D7A1]                               ; v1.1 $4477
    ld   [$D761], a                               ; v1.1 $447A
    ld   a, [$D7A2]                               ; v1.1 $447D
    ld   [$D762], a                               ; v1.1 $4480
    ld   a, $39                                   ; v1.1 $4483
    ld   [$D360], a                               ; v1.1 $4485
    ret                                           ; v1.1 $4488
ENDC
V11_009_4489:
    ld   a, [$D762]                               ; $4458: $FA $62 $D7
    and  a                                        ; $445B: $A7
    jr   z, jr_009_4468                           ; $445C: $28 $0A

    dec  a                                        ; $445E: $3D
    ld   [$D762], a                               ; $445F: $EA $62 $D7
    ld   a, $39                                   ; $4462: $3E $39
    ld   [$D360], a                               ; $4464: $EA $60 $D3
    ret                                           ; $4467: $C9


jr_009_4468:
    ld   a, $4E                                   ; $4468: $3E $4E
    ld   [$D360], a                               ; $446A: $EA $60 $D3
    call Call_009_4675                            ; $446D: $CD $75 $46
    xor  a                                        ; $4470: $AF
    ld   [$D762], a                               ; $4471: $EA $62 $D7
IF DEF(V11)
    ld   [$D7A2], a                               ; v1.1 $44A5
ENDC
    ld   [$D2A7], a                               ; $4474: $EA $A7 $D2
    ld   [$D2A6], a                               ; $4477: $EA $A6 $D2
    ld   [$D2A5], a                               ; $447A: $EA $A5 $D2
    ld   [$D2A4], a                               ; $447D: $EA $A4 $D2
    ld   [$D2A3], a                               ; $4480: $EA $A3 $D2
    ld   [$D2A2], a                               ; $4483: $EA $A2 $D2
    ld   [$D2A1], a                               ; $4486: $EA $A1 $D2
    ld   [$D2A0], a                               ; $4489: $EA $A0 $D2
IF DEF(V11)
    ld   a, $88                                   ; v1.1 $44C0
    ld   [$D7A0], a                               ; v1.1 $44C2
    ld   a, $80                                   ; v1.1 $44C5
    ld   [$D7A1], a                               ; v1.1 $44C7
ENDC
    ld   a, [$D501]                               ; $448C: $FA $01 $D5
    add  $07                                      ; $448F: $C6 $07
    ld   [$D501], a                               ; $4491: $EA $01 $D5
    ret                                           ; $4494: $C9


    ret                                           ; $4495: $C9


jr_009_4496:
    bit  3, a                                     ; $4496: $CB $5F
    jr   z, jr_009_449B                           ; $4498: $28 $01

    ret                                           ; $449A: $C9


jr_009_449B:
    bit  2, a                                     ; $449B: $CB $57
    jr   z, jr_009_449F                           ; $449D: $28 $00

jr_009_449F:
    bit  4, a                                     ; $449F: $CB $67
    jr   z, jr_009_44BF                           ; $44A1: $28 $1C

jr_009_44A3:
    ld   a, [$D760]                               ; $44A3: $FA $60 $D7
    cp   $81                                      ; $44A6: $FE $81
    ret  nc                                       ; $44A8: $D0

    add  $08                                      ; $44A9: $C6 $08
    ld   [$D760], a                               ; $44AB: $EA $60 $D7
    ld   a, $39                                   ; $44AE: $3E $39
    ld   [$D360], a                               ; $44B0: $EA $60 $D3
    call Call_009_4521                            ; $44B3: $CD $21 $45
    call Call_009_454E                            ; $44B6: $CD $4E $45
    ld   a, [hl]                                  ; $44B9: $7E
    cp   $68                                      ; $44BA: $FE $68
    jr   nc, jr_009_44A3                          ; $44BC: $30 $E5

    ret                                           ; $44BE: $C9


jr_009_44BF:
    bit  5, a                                     ; $44BF: $CB $6F
    jr   z, jr_009_44DF                           ; $44C1: $28 $1C

jr_009_44C3:
    ld   a, [$D760]                               ; $44C3: $FA $60 $D7
    cp   $17                                      ; $44C6: $FE $17
    ret  c                                        ; $44C8: $D8

    sub  $08                                      ; $44C9: $D6 $08
    ld   [$D760], a                               ; $44CB: $EA $60 $D7
    ld   a, $39                                   ; $44CE: $3E $39
    ld   [$D360], a                               ; $44D0: $EA $60 $D3
    call Call_009_4521                            ; $44D3: $CD $21 $45
    call Call_009_454E                            ; $44D6: $CD $4E $45
    ld   a, [hl]                                  ; $44D9: $7E
    cp   $68                                      ; $44DA: $FE $68
    jr   nc, jr_009_44C3                          ; $44DC: $30 $E5

    ret                                           ; $44DE: $C9


jr_009_44DF:
    bit  6, a                                     ; $44DF: $CB $77
    jr   z, jr_009_44F4                           ; $44E1: $28 $11

    ld   a, [$D761]                               ; $44E3: $FA $61 $D7
    cp   $61                                      ; $44E6: $FE $61
    ret  c                                        ; $44E8: $D8

    sub  $10                                      ; $44E9: $D6 $10
    ld   [$D761], a                               ; $44EB: $EA $61 $D7
    ld   a, $39                                   ; $44EE: $3E $39
    ld   [$D360], a                               ; $44F0: $EA $60 $D3
    ret                                           ; $44F3: $C9


jr_009_44F4:
    bit  7, a                                     ; $44F4: $CB $7F
    jr   z, jr_009_4520                           ; $44F6: $28 $28

    ld   a, [$D761]                               ; $44F8: $FA $61 $D7
    cp   $71                                      ; $44FB: $FE $71
    ret  nc                                       ; $44FD: $D0

    add  $10                                      ; $44FE: $C6 $10
    ld   [$D761], a                               ; $4500: $EA $61 $D7
    ld   a, $39                                   ; $4503: $3E $39
    ld   [$D360], a                               ; $4505: $EA $60 $D3
    call Call_009_4521                            ; $4508: $CD $21 $45
    call Call_009_454E                            ; $450B: $CD $4E $45
    ld   a, [hl]                                  ; $450E: $7E
    cp   $69                                      ; $450F: $FE $69
    ret  c                                        ; $4511: $D8

    ld   a, [$D761]                               ; $4512: $FA $61 $D7
    sub  $10                                      ; $4515: $D6 $10
    ld   [$D761], a                               ; $4517: $EA $61 $D7
    ld   a, $00                                   ; $451A: $3E $00
    ld   [$D360], a                               ; $451C: $EA $60 $D3
    ret                                           ; $451F: $C9


jr_009_4520:
    ret                                           ; $4520: $C9


Call_009_4521:
    ld   a, [$D760]                               ; $4521: $FA $60 $D7
    srl  a                                        ; $4524: $CB $3F
    srl  a                                        ; $4526: $CB $3F
    srl  a                                        ; $4528: $CB $3F
    ld   b, $00                                   ; $452A: $06 $00
    ld   c, a                                     ; $452C: $4F
    ld   a, [$D761]                               ; $452D: $FA $61 $D7
    srl  a                                        ; $4530: $CB $3F
    srl  a                                        ; $4532: $CB $3F
    or   $80                                      ; $4534: $F6 $80
    ld   h, a                                     ; $4536: $67
    ld   l, a                                     ; $4537: $6F
    srl  h                                        ; $4538: $CB $3C
    srl  h                                        ; $453A: $CB $3C
    srl  h                                        ; $453C: $CB $3C
    srl  h                                        ; $453E: $CB $3C
    ld   a, h                                     ; $4540: $7C
    or   $90                                      ; $4541: $F6 $90
    ld   h, a                                     ; $4543: $67
    sla  l                                        ; $4544: $CB $25
    sla  l                                        ; $4546: $CB $25
    sla  l                                        ; $4548: $CB $25
    sla  l                                        ; $454A: $CB $25
    add  hl, bc                                   ; $454C: $09
    ret                                           ; $454D: $C9


Call_009_454E:
jr_009_454E:
    ldh  a, [rSTAT]                               ; $454E: $F0 $41
    and  $03                                      ; $4550: $E6 $03
    and  a                                        ; $4552: $A7
    jr   nz, jr_009_454E                          ; $4553: $20 $F9

jr_009_4555:
    ldh  a, [rSTAT]                               ; $4555: $F0 $41
    and  $03                                      ; $4557: $E6 $03
    and  a                                        ; $4559: $A7
    jr   z, jr_009_4555                           ; $455A: $28 $F9

jr_009_455C:
    ldh  a, [rSTAT]                               ; $455C: $F0 $41
    and  $03                                      ; $455E: $E6 $03
    and  a                                        ; $4560: $A7
    jr   nz, jr_009_455C                          ; $4561: $20 $F9

    ret                                           ; $4563: $C9


Call_009_4564:
    ld   [$D69C], a                               ; $4564: $EA $9C $D6
    ld   a, [$D69F]                               ; $4567: $FA $9F $D6
    cp   $0F                                      ; $456A: $FE $0F
    jr   c, jr_009_456F                           ; $456C: $38 $01

    ret                                           ; $456E: $C9


jr_009_456F:
    ld   c, a                                     ; $456F: $4F
    add  a                                        ; $4570: $87
    add  c                                        ; $4571: $81
    ld   c, a                                     ; $4572: $4F
    ld   b, $00                                   ; $4573: $06 $00
    ld   hl, $D6A0                                ; $4575: $21 $A0 $D6
    add  hl, bc                                   ; $4578: $09
    ld   a, d                                     ; $4579: $7A
    ld   [hl+], a                                 ; $457A: $22
    ld   a, e                                     ; $457B: $7B
    ld   [hl+], a                                 ; $457C: $22
    ld   a, [$D69C]                               ; $457D: $FA $9C $D6
    ld   [hl+], a                                 ; $4580: $22
    ld   [hl], $FF                                ; $4581: $36 $FF
    ld   a, [$D69F]                               ; $4583: $FA $9F $D6
    inc  a                                        ; $4586: $3C
    ld   [$D69F], a                               ; $4587: $EA $9F $D6
    ld   b, $09                                   ; $458A: $06 $09
    call Call_009_4661                            ; $458C: $CD $61 $46
    call Call_009_466D                            ; $458F: $CD $6D $46
    ret                                           ; $4592: $C9


Call_009_4593:
    ld   a, $05                                   ; $4593: $3E $05
    ld   [$D6F0], a                               ; $4595: $EA $F0 $D6
    ld   [$D6F1], a                               ; $4598: $EA $F1 $D6
    ld   [$D6F2], a                               ; $459B: $EA $F2 $D6
    ld   [$D6F3], a                               ; $459E: $EA $F3 $D6
    ld   [$D6F4], a                               ; $45A1: $EA $F4 $D6
    ld   [$D6F5], a                               ; $45A4: $EA $F5 $D6
    ld   a, [$CF60]                               ; $45A7: $FA $60 $CF
    dec  a                                        ; $45AA: $3D
    ld   c, a                                     ; $45AB: $4F
    ld   b, $00                                   ; $45AC: $06 $00
    ld   hl, $D6F0                                ; $45AE: $21 $F0 $D6
    add  hl, bc                                   ; $45B1: $09
    ld   a, [$CF61]                               ; $45B2: $FA $61 $CF

jr_009_45B5:
    ld   [hl+], a                                 ; $45B5: $22
    ld   a, l                                     ; $45B6: $7D
    cp   $06                                      ; $45B7: $FE $06
    jr   z, jr_009_45BE                           ; $45B9: $28 $03

    xor  a                                        ; $45BB: $AF
    jr   jr_009_45B5                              ; $45BC: $18 $F7

jr_009_45BE:
    ld   a, [$CF60]                               ; $45BE: $FA $60 $CF
    cp   $01                                      ; $45C1: $FE $01
    jr   nz, jr_009_45CE                          ; $45C3: $20 $09

    xor  a                                        ; $45C5: $AF
    ld   [$D672], a                               ; $45C6: $EA $72 $D6
    ld   hl, Data_00A_61CC                        ; $45C9: $21 $CC $61
    jr   jr_009_461F                              ; $45CC: $18 $51

jr_009_45CE:
    cp   $02                                      ; $45CE: $FE $02
    jr   nz, jr_009_45DC                          ; $45D0: $20 $0A

    ld   a, $01                                   ; $45D2: $3E $01
    ld   [$D672], a                               ; $45D4: $EA $72 $D6
    ld   hl, Data_00A_634C                        ; $45D7: $21 $4C $63
    jr   jr_009_461F                              ; $45DA: $18 $43

jr_009_45DC:
    cp   $03                                      ; $45DC: $FE $03
    jr   nz, jr_009_45EA                          ; $45DE: $20 $0A

    ld   a, $02                                   ; $45E0: $3E $02
    ld   [$D672], a                               ; $45E2: $EA $72 $D6
    ld   hl, Data_00A_64CC                        ; $45E5: $21 $CC $64
    jr   jr_009_461F                              ; $45E8: $18 $35

jr_009_45EA:
    cp   $04                                      ; $45EA: $FE $04
    jr   nz, jr_009_45F8                          ; $45EC: $20 $0A

    ld   a, $03                                   ; $45EE: $3E $03
    ld   [$D672], a                               ; $45F0: $EA $72 $D6
    ld   hl, Data_00A_664C                        ; $45F3: $21 $4C $66
    jr   jr_009_461F                              ; $45F6: $18 $27

jr_009_45F8:
    cp   $05                                      ; $45F8: $FE $05
    jr   nz, jr_009_4606                          ; $45FA: $20 $0A

    ld   a, $04                                   ; $45FC: $3E $04
    ld   [$D672], a                               ; $45FE: $EA $72 $D6
    ld   hl, Data_00A_67CC                        ; $4601: $21 $CC $67
    jr   jr_009_461F                              ; $4604: $18 $19

jr_009_4606:
    cp   $06                                      ; $4606: $FE $06
    jr   nz, jr_009_4614                          ; $4608: $20 $0A

    ld   a, $05                                   ; $460A: $3E $05
    ld   [$D672], a                               ; $460C: $EA $72 $D6
    ld   hl, Data_00A_694C                        ; $460F: $21 $4C $69
    jr   jr_009_461F                              ; $4612: $18 $0B

jr_009_4614:
    ld   a, $05                                   ; $4614: $3E $05
    ld   [$D500], a                               ; $4616: $EA $00 $D5
    ld   a, $30                                   ; $4619: $3E $30
    ld   [$D70B], a                               ; $461B: $EA $0B $D7
    ret                                           ; $461E: $C9


jr_009_461F:
    ld   bc, $98C0                                ; $461F: $01 $C0 $98
    ld   de, $0180                                ; $4622: $11 $80 $01
    call Call_009_4683                            ; $4625: $CD $83 $46
    ld   a, $44                                   ; $4628: $3E $44
    ld   [$D535], a                               ; $462A: $EA $35 $D5
    ld   a, $7F                                   ; $462D: $3E $7F
    ld   [$D501], a                               ; $462F: $EA $01 $D5
    xor  a                                        ; $4632: $AF
    ld   [$D662], a                               ; $4633: $EA $62 $D6
    ld   [$D664], a                               ; $4636: $EA $64 $D6
    ld   [$D667], a                               ; $4639: $EA $67 $D6
    ld   [$D666], a                               ; $463C: $EA $66 $D6
    ret                                           ; $463F: $C9


    ld   a, h                                     ; $4640: $7C
    ld   [$D6D1], a                               ; $4641: $EA $D1 $D6
    ld   a, l                                     ; $4644: $7D
    ld   [$D6D2], a                               ; $4645: $EA $D2 $D6
    ld   a, b                                     ; $4648: $78
    ld   [$D6D3], a                               ; $4649: $EA $D3 $D6
    ld   a, c                                     ; $464C: $79
    ld   [$D6D4], a                               ; $464D: $EA $D4 $D6
    ld   a, d                                     ; $4650: $7A
    ld   [$D6D5], a                               ; $4651: $EA $D5 $D6
    ld   a, e                                     ; $4654: $7B
    ld   [$D6D6], a                               ; $4655: $EA $D6 $D6
    ld   b, $02                                   ; $4658: $06 $02
    call Call_009_4661                            ; $465A: $CD $61 $46
    call Call_009_466D                            ; $465D: $CD $6D $46
    ret                                           ; $4660: $C9


Call_009_4661:
    ld   a, [$D540]                               ; $4661: $FA $40 $D5
    ld   hl, $D541                                ; $4664: $21 $41 $D5
    ld   d, $00                                   ; $4667: $16 $00
    ld   e, a                                     ; $4669: $5F
    add  hl, de                                   ; $466A: $19
    ld   [hl], b                                  ; $466B: $70
    ret                                           ; $466C: $C9


Call_009_466D:
    ld   a, [$D540]                               ; $466D: $FA $40 $D5
    inc  a                                        ; $4670: $3C
    ld   [$D540], a                               ; $4671: $EA $40 $D5
    ret                                           ; $4674: $C9


Call_009_4675:
    xor  a                                        ; $4675: $AF
    ld   [$D662], a                               ; $4676: $EA $62 $D6
    ld   [$D664], a                               ; $4679: $EA $64 $D6
    ld   [$D667], a                               ; $467C: $EA $67 $D6
    ld   [$D666], a                               ; $467F: $EA $66 $D6
    ret                                           ; $4682: $C9


Call_009_4683:
    ld   a, h                                     ; $4683: $7C
    ld   [$D6D1], a                               ; $4684: $EA $D1 $D6
    ld   a, l                                     ; $4687: $7D
    ld   [$D6D2], a                               ; $4688: $EA $D2 $D6
    ld   a, b                                     ; $468B: $78
    ld   [$D6D3], a                               ; $468C: $EA $D3 $D6
    ld   a, c                                     ; $468F: $79
    ld   [$D6D4], a                               ; $4690: $EA $D4 $D6
    ld   a, d                                     ; $4693: $7A
    ld   [$D6D5], a                               ; $4694: $EA $D5 $D6
    ld   a, e                                     ; $4697: $7B
    ld   [$D6D6], a                               ; $4698: $EA $D6 $D6
    ld   b, $03                                   ; $469B: $06 $03
    call Call_009_4661                            ; $469D: $CD $61 $46
    call Call_009_466D                            ; $46A0: $CD $6D $46
    call Call_009_46A7                            ; $46A3: $CD $A7 $46
    ret                                           ; $46A6: $C9


Call_009_46A7:
    ld   a, [$D672]                               ; $46A7: $FA $72 $D6
    ld   b, $00                                   ; $46AA: $06 $00
    ld   c, a                                     ; $46AC: $4F
    ld   hl, $D6F0                                ; $46AD: $21 $F0 $D6
    add  hl, bc                                   ; $46B0: $09
    ld   a, [hl+]                                 ; $46B1: $2A
    add  [hl]                                     ; $46B2: $86
    cp   $0A                                      ; $46B3: $FE $0A
    jr   nz, jr_009_46C4                          ; $46B5: $20 $0D

    inc  hl                                       ; $46B7: $23
    ld   a, [hl]                                  ; $46B8: $7E
    and  a                                        ; $46B9: $A7
    jr   z, jr_009_46C2                           ; $46BA: $28 $06

    ld   a, $0A                                   ; $46BC: $3E $0A
    ld   [$D75A], a                               ; $46BE: $EA $5A $D7
    ret                                           ; $46C1: $C9


jr_009_46C2:
    ld   a, $0A                                   ; $46C2: $3E $0A

jr_009_46C4:
    dec  a                                        ; $46C4: $3D
    ld   [$D75A], a                               ; $46C5: $EA $5A $D7
    ret                                           ; $46C8: $C9


Call_009_46C9:
    ld   a, [$D2AE]                               ; $46C9: $FA $AE $D2
    and  a                                        ; $46CC: $A7
    jr   z, jr_009_46E3                           ; $46CD: $28 $14

    cp   $07                                      ; $46CF: $FE $07
    jr   c, jr_009_46D9                           ; $46D1: $38 $06

    ld   a, $01                                   ; $46D3: $3E $01
    ld   [$D763], a                               ; $46D5: $EA $63 $D7
    ret                                           ; $46D8: $C9


jr_009_46D9:
    ld   a, [$D2AF]                               ; $46D9: $FA $AF $D2
    and  a                                        ; $46DC: $A7
    jr   z, jr_009_46E3                           ; $46DD: $28 $04

    cp   $0B                                      ; $46DF: $FE $0B
    jr   c, jr_009_46E9                           ; $46E1: $38 $06

jr_009_46E3:
    ld   a, $01                                   ; $46E3: $3E $01
    ld   [$D763], a                               ; $46E5: $EA $63 $D7
    ret                                           ; $46E8: $C9


jr_009_46E9:
    ld   a, [$C0B1]                               ; $46E9: $FA $B1 $C0
    cp   $0A                                      ; $46EC: $FE $0A
    jr   c, jr_009_46F6                           ; $46EE: $38 $06

    ld   a, $01                                   ; $46F0: $3E $01
    ld   [$D763], a                               ; $46F2: $EA $63 $D7
    ret                                           ; $46F5: $C9


jr_009_46F6:
    ld   a, [$C0B2]                               ; $46F6: $FA $B2 $C0
    cp   $06                                      ; $46F9: $FE $06
    jr   c, jr_009_4703                           ; $46FB: $38 $06

    ld   a, $01                                   ; $46FD: $3E $01
    ld   [$D763], a                               ; $46FF: $EA $63 $D7
    ret                                           ; $4702: $C9


jr_009_4703:
    ld   a, [$C0B3]                               ; $4703: $FA $B3 $C0
    cp   $0A                                      ; $4706: $FE $0A
    jr   c, jr_009_4710                           ; $4708: $38 $06

    ld   a, $01                                   ; $470A: $3E $01
    ld   [$D763], a                               ; $470C: $EA $63 $D7
    ret                                           ; $470F: $C9


jr_009_4710:
    ld   a, [$C0B4]                               ; $4710: $FA $B4 $C0
    cp   $06                                      ; $4713: $FE $06
    jr   c, jr_009_471D                           ; $4715: $38 $06

    ld   a, $01                                   ; $4717: $3E $01
    ld   [$D763], a                               ; $4719: $EA $63 $D7
    ret                                           ; $471C: $C9


jr_009_471D:
    ld   a, [$C0B5]                               ; $471D: $FA $B5 $C0
    cp   $0A                                      ; $4720: $FE $0A
    jr   c, jr_009_472A                           ; $4722: $38 $06

    ld   a, $01                                   ; $4724: $3E $01
    ld   [$D763], a                               ; $4726: $EA $63 $D7
    ret                                           ; $4729: $C9


jr_009_472A:
    ld   a, [$C0A3]                               ; $472A: $FA $A3 $C0
    cp   $02                                      ; $472D: $FE $02
    ret  c                                        ; $472F: $D8

    ld   a, $01                                   ; $4730: $3E $01
    ld   [$D763], a                               ; $4732: $EA $63 $D7
    ret                                           ; $4735: $C9


Call_009_4736:
    ld   a, [$D2B0]                               ; $4736: $FA $B0 $D2
    cp   $0A                                      ; $4739: $FE $0A
    jr   c, jr_009_4743                           ; $473B: $38 $06

    ld   a, $02                                   ; $473D: $3E $02
    ld   [$D763], a                               ; $473F: $EA $63 $D7
    ret                                           ; $4742: $C9


jr_009_4743:
    ld   a, [$D2B1]                               ; $4743: $FA $B1 $D2
    cp   $0A                                      ; $4746: $FE $0A
    jr   c, jr_009_4750                           ; $4748: $38 $06

    ld   a, $02                                   ; $474A: $3E $02
    ld   [$D763], a                               ; $474C: $EA $63 $D7
    ret                                           ; $474F: $C9


jr_009_4750:
    ld   a, [$C0A3]                               ; $4750: $FA $A3 $C0
    and  a                                        ; $4753: $A7
    jr   z, jr_009_4768                           ; $4754: $28 $12

    cp   $01                                      ; $4756: $FE $01
    jr   z, jr_009_4774                           ; $4758: $28 $1A

    cp   $02                                      ; $475A: $FE $02
    jr   z, jr_009_4780                           ; $475C: $28 $22

    cp   $03                                      ; $475E: $FE $03
    jr   z, jr_009_4780                           ; $4760: $28 $1E

    ld   a, $02                                   ; $4762: $3E $02
    ld   [$D763], a                               ; $4764: $EA $63 $D7
    ret                                           ; $4767: $C9


jr_009_4768:
    ld   a, [$D2AF]                               ; $4768: $FA $AF $D2
    cp   $09                                      ; $476B: $FE $09
    ret  c                                        ; $476D: $D8

    ld   a, $02                                   ; $476E: $3E $02
    ld   [$D763], a                               ; $4770: $EA $63 $D7
    ret                                           ; $4773: $C9


jr_009_4774:
    ld   a, [$D2AF]                               ; $4774: $FA $AF $D2
    cp   $0A                                      ; $4777: $FE $0A
    ret  c                                        ; $4779: $D8

    ld   a, $02                                   ; $477A: $3E $02
    ld   [$D763], a                               ; $477C: $EA $63 $D7
    ret                                           ; $477F: $C9


jr_009_4780:
    ld   a, [$D2AF]                               ; $4780: $FA $AF $D2
    cp   $0B                                      ; $4783: $FE $0B
    ret  c                                        ; $4785: $D8

    ld   a, $02                                   ; $4786: $3E $02
    ld   [$D763], a                               ; $4788: $EA $63 $D7
    ret                                           ; $478B: $C9


Call_009_478C:
    ld   a, [$D2AE]                               ; $478C: $FA $AE $D2
    and  a                                        ; $478F: $A7
    jr   z, jr_009_479D                           ; $4790: $28 $0B

    cp   $07                                      ; $4792: $FE $07
    jr   nz, jr_009_47A3                          ; $4794: $20 $0D

    ld   a, [$D2AF]                               ; $4796: $FA $AF $D2
    cp   $05                                      ; $4799: $FE $05
    jr   z, jr_009_47BD                           ; $479B: $28 $20

jr_009_479D:
    ld   a, $03                                   ; $479D: $3E $03
    ld   [$D763], a                               ; $479F: $EA $63 $D7
    ret                                           ; $47A2: $C9


jr_009_47A3:
    cp   $08                                      ; $47A3: $FE $08
    jr   c, jr_009_47AD                           ; $47A5: $38 $06

    ld   a, $03                                   ; $47A7: $3E $03
    ld   [$D763], a                               ; $47A9: $EA $63 $D7
    ret                                           ; $47AC: $C9


jr_009_47AD:
    ld   a, [$D2AF]                               ; $47AD: $FA $AF $D2
    and  a                                        ; $47B0: $A7
    jr   z, jr_009_479D                           ; $47B1: $28 $EA

    cp   $06                                      ; $47B3: $FE $06
    jr   c, jr_009_47BD                           ; $47B5: $38 $06

    ld   a, $03                                   ; $47B7: $3E $03
    ld   [$D763], a                               ; $47B9: $EA $63 $D7
    ret                                           ; $47BC: $C9


jr_009_47BD:
    ld   a, [$C0E4]                               ; $47BD: $FA $E4 $C0
    cp   $0A                                      ; $47C0: $FE $0A
    jr   c, jr_009_47CA                           ; $47C2: $38 $06

    ld   a, $03                                   ; $47C4: $3E $03
    ld   [$D763], a                               ; $47C6: $EA $63 $D7
    ret                                           ; $47C9: $C9


jr_009_47CA:
    ld   a, [$C0E3]                               ; $47CA: $FA $E3 $C0
    cp   $0A                                      ; $47CD: $FE $0A
    jr   c, jr_009_47D7                           ; $47CF: $38 $06

    ld   a, $03                                   ; $47D1: $3E $03
    ld   [$D763], a                               ; $47D3: $EA $63 $D7
    ret                                           ; $47D6: $C9


jr_009_47D7:
    ld   a, [$C0E2]                               ; $47D7: $FA $E2 $C0
    cp   $0A                                      ; $47DA: $FE $0A
    jr   c, jr_009_47E4                           ; $47DC: $38 $06

    ld   a, $03                                   ; $47DE: $3E $03
    ld   [$D763], a                               ; $47E0: $EA $63 $D7
    ret                                           ; $47E3: $C9


jr_009_47E4:
    ld   a, [$C0E1]                               ; $47E4: $FA $E1 $C0
    cp   $0A                                      ; $47E7: $FE $0A
    jr   c, jr_009_47F1                           ; $47E9: $38 $06

    ld   a, $03                                   ; $47EB: $3E $03
    ld   [$D763], a                               ; $47ED: $EA $63 $D7
    ret                                           ; $47F0: $C9


jr_009_47F1:
    ld   a, [$C0E0]                               ; $47F1: $FA $E0 $C0
    cp   $0A                                      ; $47F4: $FE $0A
    ret  c                                        ; $47F6: $D8

    ld   a, $03                                   ; $47F7: $3E $03
    ld   [$D763], a                               ; $47F9: $EA $63 $D7
    ret                                           ; $47FC: $C9


Call_009_47FD:
    ld   a, [$D2AF]                               ; $47FD: $FA $AF $D2
    ld   b, $00                                   ; $4800: $06 $00
    ld   c, a                                     ; $4802: $4F
    ld   hl, Data_009_4829                        ; $4803: $21 $29 $48
    add  hl, bc                                   ; $4806: $09
    ld   a, [hl]                                  ; $4807: $7E
    and  a                                        ; $4808: $A7
    ret  z                                        ; $4809: $C8

    ld   d, a                                     ; $480A: $57
    ld   a, [$D2B2]                               ; $480B: $FA $B2 $D2
    and  d                                        ; $480E: $A2
    jr   z, jr_009_4817                           ; $480F: $28 $06

    ld   a, $02                                   ; $4811: $3E $02
    ld   [$D763], a                               ; $4813: $EA $63 $D7
    ret                                           ; $4816: $C9


jr_009_4817:
    ld   hl, Data_009_4837                        ; $4817: $21 $37 $48
    add  hl, bc                                   ; $481A: $09
    ld   d, [hl]                                  ; $481B: $56
    ld   a, [$D2B2]                               ; $481C: $FA $B2 $D2
    and  $7F                                      ; $481F: $E6 $7F
    cp   d                                        ; $4821: $BA
    ret  z                                        ; $4822: $C8

    ld   a, $02                                   ; $4823: $3E $02
    ld   [$D763], a                               ; $4825: $EA $63 $D7
    ret                                           ; $4828: $C9


Data_009_4829:
    ld   a, a                                     ; $4829: $7F
    ld   a, [hl]                                  ; $482A: $7E
    ld   a, h                                     ; $482B: $7C
    ld   a, b                                     ; $482C: $78
    ld   [hl], b                                  ; $482D: $70
    ld   h, b                                     ; $482E: $60
    ld   b, b                                     ; $482F: $40
    nop                                           ; $4830: $00
    nop                                           ; $4831: $00
    nop                                           ; $4832: $00
    nop                                           ; $4833: $00
    nop                                           ; $4834: $00
    nop                                           ; $4835: $00
    nop                                           ; $4836: $00

Data_009_4837:
    nop                                           ; $4837: $00
    ld   bc, $0703                                ; $4838: $01 $03 $07
    rrca                                          ; $483B: $0F
    rra                                           ; $483C: $1F
    ccf                                           ; $483D: $3F
    ld   a, a                                     ; $483E: $7F
    nop                                           ; $483F: $00
    nop                                           ; $4840: $00
    nop                                           ; $4841: $00
    nop                                           ; $4842: $00
    nop                                           ; $4843: $00
    nop                                           ; $4844: $00

Call_009_4845:
    call Call_009_495C                            ; $4845: $CD $5C $49
    call Call_009_4852                            ; $4848: $CD $52 $48
    call Call_009_4934                            ; $484B: $CD $34 $49
    call Call_009_4969                            ; $484E: $CD $69 $49
    ret                                           ; $4851: $C9


Call_009_4852:
    ld   a, [$D2AD]                               ; $4852: $FA $AD $D2
    and  $C0                                      ; $4855: $E6 $C0
    bit  7, a                                     ; $4857: $CB $7F
    jr   nz, jr_009_487A                          ; $4859: $20 $1F

    bit  6, a                                     ; $485B: $CB $77
    jr   nz, jr_009_486E                          ; $485D: $20 $0F

    ld   [$D2A8], a                               ; $485F: $EA $A8 $D2
    ld   hl, $C0B1                                ; $4862: $21 $B1 $C0
    call Call_009_48B1                            ; $4865: $CD $B1 $48
    call Call_009_488C                            ; $4868: $CD $8C $48
    jp   Jump_009_48D2                            ; $486B: $C3 $D2 $48


jr_009_486E:
    ld   [$D2A8], a                               ; $486E: $EA $A8 $D2
    ld   hl, $C0E0                                ; $4871: $21 $E0 $C0
    call Call_009_48B1                            ; $4874: $CD $B1 $48
    jp   Jump_009_488C                            ; $4877: $C3 $8C $48


jr_009_487A:
    ld   [$D2A8], a                               ; $487A: $EA $A8 $D2
    call Call_009_488C                            ; $487D: $CD $8C $48
    call Call_009_48D2                            ; $4880: $CD $D2 $48
    call Call_009_48E2                            ; $4883: $CD $E2 $48
    call Call_009_48FD                            ; $4886: $CD $FD $48
    jp   Jump_009_4919                            ; $4889: $C3 $19 $49


Call_009_488C:
Jump_009_488C:
    ld   a, [$D2A8]                               ; $488C: $FA $A8 $D2
    rlca                                          ; $488F: $07
    jr   c, jr_009_48A1                           ; $4890: $38 $0F

    ld   a, [$D2AE]                               ; $4892: $FA $AE $D2
    and  $0F                                      ; $4895: $E6 $0F
    swap a                                        ; $4897: $CB $37
    ld   b, a                                     ; $4899: $47
    ld   a, [$D2AB]                               ; $489A: $FA $AB $D2
    or   b                                        ; $489D: $B0
    ld   [$D2AB], a                               ; $489E: $EA $AB $D2

jr_009_48A1:
    ld   a, [$D2AF]                               ; $48A1: $FA $AF $D2
    and  $0F                                      ; $48A4: $E6 $0F
    swap a                                        ; $48A6: $CB $37
    ld   b, a                                     ; $48A8: $47
    ld   a, [$D2AA]                               ; $48A9: $FA $AA $D2
    or   b                                        ; $48AC: $B0
    ld   [$D2AA], a                               ; $48AD: $EA $AA $D2
    ret                                           ; $48B0: $C9


Call_009_48B1:
    ld   a, [hl+]                                 ; $48B1: $2A
    swap a                                        ; $48B2: $CB $37
    ld   [$D2A9], a                               ; $48B4: $EA $A9 $D2
    ld   a, [hl+]                                 ; $48B7: $2A
    ld   [$D2AB], a                               ; $48B8: $EA $AB $D2
    ld   a, [hl+]                                 ; $48BB: $2A
    ld   b, a                                     ; $48BC: $47
    ld   a, [$D2A9]                               ; $48BD: $FA $A9 $D2
    or   b                                        ; $48C0: $B0
    ld   [$D2A9], a                               ; $48C1: $EA $A9 $D2
    ld   a, [hl+]                                 ; $48C4: $2A
    ld   [$D2AC], a                               ; $48C5: $EA $AC $D2
    ld   a, [hl]                                  ; $48C8: $7E
    ld   b, a                                     ; $48C9: $47
    ld   a, [$D2A8]                               ; $48CA: $FA $A8 $D2
    or   b                                        ; $48CD: $B0
    ld   [$D2A8], a                               ; $48CE: $EA $A8 $D2
    ret                                           ; $48D1: $C9


Call_009_48D2:
Jump_009_48D2:
    ld   a, [$C0A3]                               ; $48D2: $FA $A3 $C0
    and  $03                                      ; $48D5: $E6 $03
    swap a                                        ; $48D7: $CB $37
    ld   b, a                                     ; $48D9: $47
    ld   a, [$D2A8]                               ; $48DA: $FA $A8 $D2
    or   b                                        ; $48DD: $B0
    ld   [$D2A8], a                               ; $48DE: $EA $A8 $D2
    ret                                           ; $48E1: $C9


Call_009_48E2:
    ld   a, [$D2B0]                               ; $48E2: $FA $B0 $D2
    and  $0F                                      ; $48E5: $E6 $0F
    ld   b, a                                     ; $48E7: $47
    ld   a, [$D2AB]                               ; $48E8: $FA $AB $D2
    or   b                                        ; $48EB: $B0
    ld   [$D2AB], a                               ; $48EC: $EA $AB $D2
    ld   a, [$D2B1]                               ; $48EF: $FA $B1 $D2
    and  $0F                                      ; $48F2: $E6 $0F
    ld   b, a                                     ; $48F4: $47
    ld   a, [$D2AC]                               ; $48F5: $FA $AC $D2
    or   b                                        ; $48F8: $B0
    ld   [$D2AC], a                               ; $48F9: $EA $AC $D2
    ret                                           ; $48FC: $C9


Call_009_48FD:
    ld   a, [$D2B2]                               ; $48FD: $FA $B2 $D2
    ld   c, a                                     ; $4900: $4F
    and  $F0                                      ; $4901: $E6 $F0
    ld   b, a                                     ; $4903: $47
    ld   a, [$D2A9]                               ; $4904: $FA $A9 $D2
    or   b                                        ; $4907: $B0
    ld   [$D2A9], a                               ; $4908: $EA $A9 $D2
    ld   a, c                                     ; $490B: $79
    and  $0F                                      ; $490C: $E6 $0F
    swap a                                        ; $490E: $CB $37
    ld   b, a                                     ; $4910: $47
    ld   a, [$D2AB]                               ; $4911: $FA $AB $D2
    or   b                                        ; $4914: $B0
    ld   [$D2AB], a                               ; $4915: $EA $AB $D2
    ret                                           ; $4918: $C9


Jump_009_4919:
    ldh  a, [rDIV]                                ; $4919: $F0 $04
    ld   c, a                                     ; $491B: $4F
    and  $0F                                      ; $491C: $E6 $0F
    ld   b, a                                     ; $491E: $47
    ld   a, [$D2A8]                               ; $491F: $FA $A8 $D2
    or   b                                        ; $4922: $B0
    ld   [$D2A8], a                               ; $4923: $EA $A8 $D2
    ld   a, c                                     ; $4926: $79
    and  $F0                                      ; $4927: $E6 $F0
    swap a                                        ; $4929: $CB $37
    ld   b, a                                     ; $492B: $47
    ld   a, [$D2A9]                               ; $492C: $FA $A9 $D2
    or   b                                        ; $492F: $B0
    ld   [$D2A9], a                               ; $4930: $EA $A9 $D2
    ret                                           ; $4933: $C9


Call_009_4934:
    ld   hl, $D2A8                                ; $4934: $21 $A8 $D2
    ld   c, $05                                   ; $4937: $0E $05
    ld   b, $00                                   ; $4939: $06 $00

jr_009_493B:
    ld   a, [hl+]                                 ; $493B: $2A
    add  b                                        ; $493C: $80
    ld   b, a                                     ; $493D: $47
    dec  c                                        ; $493E: $0D
    jr   nz, jr_009_493B                          ; $493F: $20 $FA

    ld   b, a                                     ; $4941: $47
    ld   a, $FF                                   ; $4942: $3E $FF
    sub  b                                        ; $4944: $90
    ld   c, a                                     ; $4945: $4F
    and  $F0                                      ; $4946: $E6 $F0
    ld   b, a                                     ; $4948: $47
    ld   a, [$D2AC]                               ; $4949: $FA $AC $D2
    or   b                                        ; $494C: $B0
    ld   [$D2AC], a                               ; $494D: $EA $AC $D2
    ld   a, c                                     ; $4950: $79
    and  $0F                                      ; $4951: $E6 $0F
    ld   b, a                                     ; $4953: $47
    ld   a, [$D2AA]                               ; $4954: $FA $AA $D2
    or   b                                        ; $4957: $B0
    ld   [$D2AA], a                               ; $4958: $EA $AA $D2
    ret                                           ; $495B: $C9


Call_009_495C:
    xor  a                                        ; $495C: $AF
    ld   hl, $D2A8                                ; $495D: $21 $A8 $D2
    ld   [hl+], a                                 ; $4960: $22
    ld   [hl+], a                                 ; $4961: $22
    ld   [hl+], a                                 ; $4962: $22
    ld   [hl+], a                                 ; $4963: $22
    ld   [hl+], a                                 ; $4964: $22
    ld   [$D2B3], a                               ; $4965: $EA $B3 $D2
    ret                                           ; $4968: $C9


Call_009_4969:
    ld   hl, $D2A8                                ; $4969: $21 $A8 $D2
    ld   de, $D2A0                                ; $496C: $11 $A0 $D2
    ld   b, $05                                   ; $496F: $06 $05

jr_009_4971:
    ld   a, [hl+]                                 ; $4971: $2A
    and  $1F                                      ; $4972: $E6 $1F
    add  $60                                      ; $4974: $C6 $60
    ld   [de], a                                  ; $4976: $12
    inc  de                                       ; $4977: $13
    dec  b                                        ; $4978: $05
    jr   nz, jr_009_4971                          ; $4979: $20 $F6

    ld   a, [$D2AA]                               ; $497B: $FA $AA $D2
    and  $E0                                      ; $497E: $E6 $E0
    rrca                                          ; $4980: $0F
    swap a                                        ; $4981: $CB $37
    ld   b, a                                     ; $4983: $47
    ld   a, [$D2A9]                               ; $4984: $FA $A9 $D2
    and  $60                                      ; $4987: $E6 $60
    rrca                                          ; $4989: $0F
    rrca                                          ; $498A: $0F
    or   b                                        ; $498B: $B0
    add  $60                                      ; $498C: $C6 $60
    ld   [$D2A5], a                               ; $498E: $EA $A5 $D2
    ld   a, [$D2AC]                               ; $4991: $FA $AC $D2
    and  $E0                                      ; $4994: $E6 $E0
    rrca                                          ; $4996: $0F
    swap a                                        ; $4997: $CB $37
    ld   b, a                                     ; $4999: $47
    ld   a, [$D2AB]                               ; $499A: $FA $AB $D2
    and  $60                                      ; $499D: $E6 $60
    rrca                                          ; $499F: $0F
    rrca                                          ; $49A0: $0F
    or   b                                        ; $49A1: $B0
    add  $60                                      ; $49A2: $C6 $60
    ld   [$D2A6], a                               ; $49A4: $EA $A6 $D2
    ld   a, [$D2AB]                               ; $49A7: $FA $AB $D2
    and  $80                                      ; $49AA: $E6 $80
    rlca                                          ; $49AC: $07
    ld   b, a                                     ; $49AD: $47
    ld   a, [$D2A9]                               ; $49AE: $FA $A9 $D2
    and  $80                                      ; $49B1: $E6 $80
    rlca                                          ; $49B3: $07
    rlca                                          ; $49B4: $07
    or   b                                        ; $49B5: $B0
    ld   b, a                                     ; $49B6: $47
    ld   a, [$D2A8]                               ; $49B7: $FA $A8 $D2
    and  $E0                                      ; $49BA: $E6 $E0
    rrca                                          ; $49BC: $0F
    rrca                                          ; $49BD: $0F
    rrca                                          ; $49BE: $0F
    or   b                                        ; $49BF: $B0
    add  $60                                      ; $49C0: $C6 $60
    ld   [$D2A7], a                               ; $49C2: $EA $A7 $D2
    ret                                           ; $49C5: $C9


Call_009_49C6:
    call Call_009_495C                            ; $49C6: $CD $5C $49
    call Call_009_4AA8                            ; $49C9: $CD $A8 $4A
    ret  nc                                       ; $49CC: $D0

    call Call_009_4A76                            ; $49CD: $CD $76 $4A
    ret  nz                                       ; $49D0: $C0

    call Call_009_49D5                            ; $49D1: $CD $D5 $49
    ret                                           ; $49D4: $C9


Call_009_49D5:
    ld   a, [$D2A8]                               ; $49D5: $FA $A8 $D2
    and  $C0                                      ; $49D8: $E6 $C0
    bit  7, a                                     ; $49DA: $CB $7F
    jr   nz, jr_009_4A00                          ; $49DC: $20 $22

    bit  6, a                                     ; $49DE: $CB $77
    jr   nz, jr_009_49F1                          ; $49E0: $20 $0F

    ld   [$D2AD], a                               ; $49E2: $EA $AD $D2
    call Call_009_4A0F                            ; $49E5: $CD $0F $4A
    ld   hl, $C0B1                                ; $49E8: $21 $B1 $C0
    call Call_009_4A32                            ; $49EB: $CD $32 $4A
    jp   Jump_009_4A27                            ; $49EE: $C3 $27 $4A


jr_009_49F1:
    ld   [$D2AD], a                               ; $49F1: $EA $AD $D2
    call Call_009_4A0F                            ; $49F4: $CD $0F $4A
    ld   hl, $C0E0                                ; $49F7: $21 $E0 $C0
    call Call_009_4A32                            ; $49FA: $CD $32 $4A
    jp   Jump_009_4A27                            ; $49FD: $C3 $27 $4A


jr_009_4A00:
    ld   [$D2AD], a                               ; $4A00: $EA $AD $D2
    call Call_009_4A0F                            ; $4A03: $CD $0F $4A
    call Call_009_4A27                            ; $4A06: $CD $27 $4A
    call Call_009_4A53                            ; $4A09: $CD $53 $4A
    jp   Jump_009_4A64                            ; $4A0C: $C3 $64 $4A


Call_009_4A0F:
    rlca                                          ; $4A0F: $07
    jr   c, jr_009_4A1C                           ; $4A10: $38 $0A

    ld   a, [$D2AB]                               ; $4A12: $FA $AB $D2
    and  $F0                                      ; $4A15: $E6 $F0
    swap a                                        ; $4A17: $CB $37
    ld   [$D2AE], a                               ; $4A19: $EA $AE $D2

jr_009_4A1C:
    ld   a, [$D2AA]                               ; $4A1C: $FA $AA $D2
    and  $F0                                      ; $4A1F: $E6 $F0
    swap a                                        ; $4A21: $CB $37
    ld   [$D2AF], a                               ; $4A23: $EA $AF $D2
    ret                                           ; $4A26: $C9


Call_009_4A27:
Jump_009_4A27:
    ld   a, [$D2A8]                               ; $4A27: $FA $A8 $D2
    and  $30                                      ; $4A2A: $E6 $30
    swap a                                        ; $4A2C: $CB $37
    ld   [$C0A3], a                               ; $4A2E: $EA $A3 $C0
    ret                                           ; $4A31: $C9


Call_009_4A32:
    ld   a, [$D2A9]                               ; $4A32: $FA $A9 $D2
    and  $F0                                      ; $4A35: $E6 $F0
    swap a                                        ; $4A37: $CB $37
    ld   [hl+], a                                 ; $4A39: $22
    ld   a, [$D2AB]                               ; $4A3A: $FA $AB $D2
    and  $0F                                      ; $4A3D: $E6 $0F
    ld   [hl+], a                                 ; $4A3F: $22
    ld   a, [$D2A9]                               ; $4A40: $FA $A9 $D2
    and  $0F                                      ; $4A43: $E6 $0F
    ld   [hl+], a                                 ; $4A45: $22
    ld   a, [$D2AC]                               ; $4A46: $FA $AC $D2
    and  $0F                                      ; $4A49: $E6 $0F
    ld   [hl+], a                                 ; $4A4B: $22
    ld   a, [$D2A8]                               ; $4A4C: $FA $A8 $D2
    and  $0F                                      ; $4A4F: $E6 $0F
    ld   [hl], a                                  ; $4A51: $77
    ret                                           ; $4A52: $C9


Call_009_4A53:
    ld   a, [$D2AB]                               ; $4A53: $FA $AB $D2
    and  $0F                                      ; $4A56: $E6 $0F
    ld   [$D2B0], a                               ; $4A58: $EA $B0 $D2
    ld   a, [$D2AC]                               ; $4A5B: $FA $AC $D2
    and  $0F                                      ; $4A5E: $E6 $0F
    ld   [$D2B1], a                               ; $4A60: $EA $B1 $D2
    ret                                           ; $4A63: $C9


Jump_009_4A64:
    ld   a, [$D2A9]                               ; $4A64: $FA $A9 $D2
    and  $F0                                      ; $4A67: $E6 $F0
    ld   b, a                                     ; $4A69: $47
    ld   a, [$D2AB]                               ; $4A6A: $FA $AB $D2
    and  $F0                                      ; $4A6D: $E6 $F0
    swap a                                        ; $4A6F: $CB $37
    or   b                                        ; $4A71: $B0
    ld   [$D2B2], a                               ; $4A72: $EA $B2 $D2
    ret                                           ; $4A75: $C9


Call_009_4A76:
    ld   a, [$D2A8]                               ; $4A76: $FA $A8 $D2
    ld   b, a                                     ; $4A79: $47
    ld   a, [$D2A9]                               ; $4A7A: $FA $A9 $D2
    add  b                                        ; $4A7D: $80
    ld   b, a                                     ; $4A7E: $47
    ld   a, [$D2AA]                               ; $4A7F: $FA $AA $D2
    and  $F0                                      ; $4A82: $E6 $F0
    add  b                                        ; $4A84: $80
    ld   b, a                                     ; $4A85: $47
    ld   a, [$D2AB]                               ; $4A86: $FA $AB $D2
    add  b                                        ; $4A89: $80
    ld   b, a                                     ; $4A8A: $47
    ld   a, [$D2AC]                               ; $4A8B: $FA $AC $D2
    and  $0F                                      ; $4A8E: $E6 $0F
    add  b                                        ; $4A90: $80
    ld   c, a                                     ; $4A91: $4F
    ld   a, [$D2AA]                               ; $4A92: $FA $AA $D2
    and  $0F                                      ; $4A95: $E6 $0F
    ld   b, a                                     ; $4A97: $47
    ld   a, [$D2AC]                               ; $4A98: $FA $AC $D2
    and  $F0                                      ; $4A9B: $E6 $F0
    or   b                                        ; $4A9D: $B0
    add  c                                        ; $4A9E: $81
    cp   $FF                                      ; $4A9F: $FE $FF
    ret  z                                        ; $4AA1: $C8

    ld   a, $01                                   ; $4AA2: $3E $01
    ld   [$D2B3], a                               ; $4AA4: $EA $B3 $D2
    ret                                           ; $4AA7: $C9


Call_009_4AA8:
    ld   hl, $D2A0                                ; $4AA8: $21 $A0 $D2
    ld   b, $08                                   ; $4AAB: $06 $08

jr_009_4AAD:
    ld   a, [hl+]                                 ; $4AAD: $2A
    cp   $60                                      ; $4AAE: $FE $60
    jr   c, jr_009_4AB8                           ; $4AB0: $38 $06

    ld   a, $01                                   ; $4AB2: $3E $01
    ld   [$D2B3], a                               ; $4AB4: $EA $B3 $D2
    ret                                           ; $4AB7: $C9


jr_009_4AB8:
    dec  b                                        ; $4AB8: $05
    jr   nz, jr_009_4AAD                          ; $4AB9: $20 $F2

    ld   hl, $D2A0                                ; $4ABB: $21 $A0 $D2
    ld   de, $D2A8                                ; $4ABE: $11 $A8 $D2
    ld   b, $05                                   ; $4AC1: $06 $05

jr_009_4AC3:
    ld   a, [hl+]                                 ; $4AC3: $2A
    sub  $40                                      ; $4AC4: $D6 $40
    ld   [de], a                                  ; $4AC6: $12
    inc  de                                       ; $4AC7: $13
    dec  b                                        ; $4AC8: $05
    jr   nz, jr_009_4AC3                          ; $4AC9: $20 $F8

    ld   a, [$D2A5]                               ; $4ACB: $FA $A5 $D2
    ld   b, a                                     ; $4ACE: $47
    and  $07                                      ; $4ACF: $E6 $07
    swap a                                        ; $4AD1: $CB $37
    rlca                                          ; $4AD3: $07
    ld   c, a                                     ; $4AD4: $4F
    ld   a, [$D2AA]                               ; $4AD5: $FA $AA $D2
    or   c                                        ; $4AD8: $B1
    ld   [$D2AA], a                               ; $4AD9: $EA $AA $D2
    ld   a, b                                     ; $4ADC: $78
    and  $18                                      ; $4ADD: $E6 $18
    rlca                                          ; $4ADF: $07
    rlca                                          ; $4AE0: $07
    ld   c, a                                     ; $4AE1: $4F
    ld   a, [$D2A9]                               ; $4AE2: $FA $A9 $D2
    or   c                                        ; $4AE5: $B1
    ld   [$D2A9], a                               ; $4AE6: $EA $A9 $D2
    ld   a, [$D2A6]                               ; $4AE9: $FA $A6 $D2
    ld   b, a                                     ; $4AEC: $47
    and  $07                                      ; $4AED: $E6 $07
    swap a                                        ; $4AEF: $CB $37
    rlca                                          ; $4AF1: $07
    ld   c, a                                     ; $4AF2: $4F
    ld   a, [$D2AC]                               ; $4AF3: $FA $AC $D2
    or   c                                        ; $4AF6: $B1
    ld   [$D2AC], a                               ; $4AF7: $EA $AC $D2
    ld   a, b                                     ; $4AFA: $78
    and  $18                                      ; $4AFB: $E6 $18
    rlca                                          ; $4AFD: $07
    rlca                                          ; $4AFE: $07
    ld   c, a                                     ; $4AFF: $4F
    ld   a, [$D2AB]                               ; $4B00: $FA $AB $D2
    or   c                                        ; $4B03: $B1
    ld   [$D2AB], a                               ; $4B04: $EA $AB $D2
    ld   a, [$D2A7]                               ; $4B07: $FA $A7 $D2
    ld   b, a                                     ; $4B0A: $47
    and  $1C                                      ; $4B0B: $E6 $1C
    rrca                                          ; $4B0D: $0F
    swap a                                        ; $4B0E: $CB $37
    ld   c, a                                     ; $4B10: $4F
    ld   a, [$D2A8]                               ; $4B11: $FA $A8 $D2
    or   c                                        ; $4B14: $B1
    ld   [$D2A8], a                               ; $4B15: $EA $A8 $D2
    ld   a, b                                     ; $4B18: $78
    and  $02                                      ; $4B19: $E6 $02
    rrca                                          ; $4B1B: $0F
    rrca                                          ; $4B1C: $0F
    ld   c, a                                     ; $4B1D: $4F
    ld   a, [$D2A9]                               ; $4B1E: $FA $A9 $D2
    or   c                                        ; $4B21: $B1
    ld   [$D2A9], a                               ; $4B22: $EA $A9 $D2
    ld   a, b                                     ; $4B25: $78
    and  $01                                      ; $4B26: $E6 $01
    rrca                                          ; $4B28: $0F
    ld   c, a                                     ; $4B29: $4F
    ld   a, [$D2AB]                               ; $4B2A: $FA $AB $D2
    or   c                                        ; $4B2D: $B1
    ld   [$D2AB], a                               ; $4B2E: $EA $AB $D2
    scf                                           ; $4B31: $37
    ret                                           ; $4B32: $C9


Call_009_4B33:
    ld   a, [$D550]                               ; $4B33: $FA $50 $D5
    and  $7F                                      ; $4B36: $E6 $7F
    rst  $28                                      ; $4B38: $EF

    dw   Jump_000_2000                            ; $4B39

    dw   Jump_009_4BBD                            ; $4B3B

    dw   Jump_009_4BC5                            ; $4B3D
    dw   Jump_009_4FE1                            ; $4B3F
    dw   Jump_009_4FE2                            ; $4B41

    dw   Jump_009_4BCD                            ; $4B43
    dw   Jump_009_4BE5                            ; $4B45
    dw   Jump_009_4BFD                            ; $4B47
    dw   Jump_009_4C15                            ; $4B49
    dw   Jump_009_4C2D                            ; $4B4B
    dw   Jump_009_4C45                            ; $4B4D
    dw   Jump_009_4C5D                            ; $4B4F
    dw   Jump_009_4DA9                            ; $4B51

    dw   Jump_009_4DB9                            ; $4B53
    dw   Jump_009_576C                            ; $4B55

    dw   Jump_009_4DB1                            ; $4B57
    dw   Jump_009_4C75                            ; $4B59
    dw   Jump_009_4C7D                            ; $4B5B
    dw   Jump_009_4C85                            ; $4B5D
    dw   Jump_009_4C8D                            ; $4B5F
    dw   Jump_009_4C95                            ; $4B61
    dw   Jump_009_4C9D                            ; $4B63
    dw   Jump_009_4CA5                            ; $4B65

    dw   Jump_009_4DC1                            ; $4B67
    dw   Jump_009_4CAD                            ; $4B69
    dw   Jump_009_4CBF                            ; $4B6B
    dw   Jump_009_4CD1                            ; $4B6D
    dw   Jump_009_4CE3                            ; $4B6F
    dw   Jump_009_4CF5                            ; $4B71
    dw   Jump_009_4D07                            ; $4B73
    dw   Jump_009_4D19                            ; $4B75


    dw   Jump_009_4DC9                            ; $4B77

    dw   Jump_009_4D2B                            ; $4B79
    dw   Jump_009_4D3D                            ; $4B7B
    dw   Jump_009_4D4F                            ; $4B7D
    dw   Jump_009_4D61                            ; $4B7F
    dw   Jump_009_4D73                            ; $4B81
    dw   Jump_009_4D85                            ; $4B83
    dw   Jump_009_4D97                            ; $4B85

    dw   Jump_009_4DD1                            ; $4B87

    dw   Jump_009_4DD9                            ; $4B89
    dw   Jump_009_4DF1                            ; $4B8B
    dw   Jump_009_4E09                            ; $4B8D
    dw   Jump_009_4E21                            ; $4B8F
    dw   Jump_009_4E29                            ; $4B91
    dw   Jump_009_4E31                            ; $4B93

    dw   Jump_009_4E39                            ; $4B95
    dw   Jump_009_4E4B                            ; $4B97
    dw   Jump_009_4E5D                            ; $4B99

    dw   Jump_009_4E6F                            ; $4B9B
    dw   Jump_009_4E81                            ; $4B9D
    dw   Jump_009_4E93                            ; $4B9F

    dw   Jump_009_4EA5                            ; $4BA1

    dw   Jump_009_4EB1                            ; $4BA3

    dw   Jump_009_4EBD                            ; $4BA5
    dw   Jump_009_4EC7                            ; $4BA7
    dw   Jump_009_4ED1                            ; $4BA9
    dw   Jump_009_4EDB                            ; $4BAB
    dw   Jump_009_4EE5                            ; $4BAD
    dw   Jump_009_4EEF                            ; $4BAF
    dw   Jump_009_4EF9                            ; $4BB1
    dw   Jump_009_4F03                            ; $4BB3
    dw   Jump_009_4F0D                            ; $4BB5
    dw   Jump_009_4F17                            ; $4BB7
    dw   Jump_009_4F21                            ; $4BB9

    dw   Jump_009_4F2D                            ; $4BBB

Jump_009_4BBD:
    ld   a, [$D555]                               ; $4BBD: $FA $55 $D5
    rst  $28                                      ; $4BC0: $EF

    dw   Jump_009_4F39                            ; $4BC1
    dw   Jump_009_4F49                            ; $4BC3

Jump_009_4BC5:
    ld   a, [$D555]                               ; $4BC5: $FA $55 $D5
    rst  $28                                      ; $4BC8: $EF
    dw   Jump_009_4F75                            ; $4BC9
    dw   Jump_009_4F85                            ; $4BCB

Jump_009_4BCD:
    ld   a, [$D555]                               ; $4BCD: $FA $55 $D5
    rst  $28                                      ; $4BD0: $EF

    dw   Jump_009_4FE3                            ; $4BD1
    dw   Jump_009_4FED                            ; $4BD3
    dw   Jump_009_4FF4                            ; $4BD5
    dw   Jump_009_5007                            ; $4BD7
    dw   Jump_009_500B                            ; $4BD9
    dw   Jump_009_500F                            ; $4BDB
    dw   Jump_009_5013                            ; $4BDD
    dw   Jump_009_5017                            ; $4BDF
    dw   Jump_009_501B                            ; $4BE1
    dw   Jump_009_501F                            ; $4BE3

Jump_009_4BE5:
    ld   a, [$D555]                               ; $4BE5: $FA $55 $D5
    rst  $28                                      ; $4BE8: $EF

    dw   Jump_009_5020                            ; $4BE9
    dw   Jump_009_502A                            ; $4BEB
    dw   Jump_009_5031                            ; $4BED
    dw   Jump_009_503F                            ; $4BEF
    dw   Jump_009_5048                            ; $4BF1
    dw   Jump_009_504C                            ; $4BF3
    dw   Jump_009_5050                            ; $4BF5
    dw   Jump_009_5054                            ; $4BF7
    dw   Jump_009_5058                            ; $4BF9
    dw   Jump_009_505C                            ; $4BFB

Jump_009_4BFD:
    ld   a, [$D555]                               ; $4BFD: $FA $55 $D5
    rst  $28                                      ; $4C00: $EF

    dw   Jump_009_505D                            ; $4C01
    dw   Jump_009_5067                            ; $4C03
    dw   Jump_009_506E                            ; $4C05
    dw   Jump_009_507C                            ; $4C07
    dw   Jump_009_5085                            ; $4C09
    dw   Jump_009_5089                            ; $4C0B
    dw   Jump_009_508D                            ; $4C0D
    dw   Jump_009_5091                            ; $4C0F
    dw   Jump_009_5095                            ; $4C11
    dw   Jump_009_5099                            ; $4C13

Jump_009_4C15:
    ld   a, [$D555]                               ; $4C15: $FA $55 $D5
    rst  $28                                      ; $4C18: $EF

    dw   Jump_009_509A                            ; $4C19
    dw   Jump_009_50A4                            ; $4C1B
    dw   Jump_009_50AB                            ; $4C1D
    dw   Jump_009_50B9                            ; $4C1F
    dw   Jump_009_50C2                            ; $4C21
    dw   Jump_009_50C6                            ; $4C23
    dw   Jump_009_50CA                            ; $4C25
    dw   Jump_009_50CE                            ; $4C27
    dw   Jump_009_50D2                            ; $4C29
    dw   Jump_009_50D6                            ; $4C2B

Jump_009_4C2D:
    ld   a, [$D555]                               ; $4C2D: $FA $55 $D5
    rst  $28                                      ; $4C30: $EF

    dw   Jump_009_50D7                            ; $4C31
    dw   Jump_009_50E1                            ; $4C33
    dw   Jump_009_50E8                            ; $4C35
    dw   Jump_009_50F6                            ; $4C37
    dw   Jump_009_50FF                            ; $4C39
    dw   Jump_009_5103                            ; $4C3B
    dw   Jump_009_5107                            ; $4C3D
    dw   Jump_009_510B                            ; $4C3F
    dw   Jump_009_510F                            ; $4C41
    dw   Jump_009_5113                            ; $4C43

Jump_009_4C45:
    ld   a, [$D555]                               ; $4C45: $FA $55 $D5
    rst  $28                                      ; $4C48: $EF

    dw   Jump_009_5114                            ; $4C49
    dw   Jump_009_511E                            ; $4C4B
    dw   Jump_009_5125                            ; $4C4D
    dw   Jump_009_5133                            ; $4C4F
    dw   Jump_009_513C                            ; $4C51
    dw   Jump_009_5140                            ; $4C53
    dw   Jump_009_5144                            ; $4C55
    dw   Jump_009_5148                            ; $4C57
    dw   Jump_009_514C                            ; $4C59
    dw   Jump_009_5150                            ; $4C5B

Jump_009_4C5D:
    ld   a, [$D555]                               ; $4C5D: $FA $55 $D5
    rst  $28                                      ; $4C60: $EF

    dw   Jump_009_5151                            ; $4C61
    dw   Jump_009_515B                            ; $4C63
    dw   Jump_009_5162                            ; $4C65
    dw   Jump_009_5170                            ; $4C67
    dw   Jump_009_5179                            ; $4C69
    dw   Jump_009_517D                            ; $4C6B
    dw   Jump_009_5181                            ; $4C6D
    dw   Jump_009_5185                            ; $4C6F
    dw   Jump_009_5189                            ; $4C71
    dw   Jump_009_518D                            ; $4C73

Jump_009_4C75:
    ld   a, [$D555]                               ; $4C75: $FA $55 $D5
    rst  $28                                      ; $4C78: $EF

    dw   Jump_009_518E                            ; $4C79
    dw   Jump_009_5195                            ; $4C7B

Jump_009_4C7D:
    ld   a, [$D555]                               ; $4C7D: $FA $55 $D5
    rst  $28                                      ; $4C80: $EF

    dw   Jump_009_5199                            ; $4C81
    dw   Jump_009_51A0                            ; $4C83

Jump_009_4C85:
    ld   a, [$D555]                               ; $4C85: $FA $55 $D5
    rst  $28                                      ; $4C88: $EF

    dw   Jump_009_51A4                            ; $4C89
    dw   Jump_009_51AB                            ; $4C8B

Jump_009_4C8D:
    ld   a, [$D555]                               ; $4C8D: $FA $55 $D5
    rst  $28                                      ; $4C90: $EF

    dw   Jump_009_51AF                            ; $4C91
    dw   Jump_009_51B6                            ; $4C93

Jump_009_4C95:
    ld   a, [$D555]                               ; $4C95: $FA $55 $D5
    rst  $28                                      ; $4C98: $EF

    dw   Jump_009_51BA                            ; $4C99
    dw   Jump_009_51C1                            ; $4C9B

Jump_009_4C9D:
    ld   a, [$D555]                               ; $4C9D: $FA $55 $D5
    rst  $28                                      ; $4CA0: $EF

    dw   Jump_009_51C5                            ; $4CA1
    dw   Jump_009_51CC                            ; $4CA3

Jump_009_4CA5:
    ld   a, [$D555]                               ; $4CA5: $FA $55 $D5
    rst  $28                                      ; $4CA8: $EF

    dw   Jump_009_51D0                            ; $4CA9
    dw   Jump_009_51D7                            ; $4CAB

Jump_009_4CAD:
    ld   a, [$D555]                               ; $4CAD: $FA $55 $D5
    rst  $28                                      ; $4CB0: $EF
    dw   Jump_009_51DB                            ; $4CB1
    dw   Jump_009_51E5                            ; $4CB3


    dw   Jump_009_51E9                            ; $4CB5
    dw   Jump_009_51ED                            ; $4CB7
    dw   Jump_009_51F1                            ; $4CB9
    dw   Jump_009_51F5                            ; $4CBB
    dw   Jump_009_51F9                            ; $4CBD

Jump_009_4CBF:
    ld   a, [$D555]                               ; $4CBF: $FA $55 $D5
    rst  $28                                      ; $4CC2: $EF
    dw   Jump_009_51FA                            ; $4CC3
    dw   Jump_009_5204                            ; $4CC5
    dw   Jump_009_5208                            ; $4CC7
    dw   Jump_009_520C                            ; $4CC9
    dw   Jump_009_5210                            ; $4CCB
    dw   Jump_009_5214                            ; $4CCD
    dw   Jump_009_5218                            ; $4CCF

Jump_009_4CD1:
    ld   a, [$D555]                               ; $4CD1: $FA $55 $D5
    rst  $28                                      ; $4CD4: $EF
    dw   Jump_009_5219                            ; $4CD5
    dw   Jump_009_5223                            ; $4CD7
    dw   Jump_009_5227                            ; $4CD9
    dw   Jump_009_522B                            ; $4CDB
    dw   Jump_009_522F                            ; $4CDD
    dw   Jump_009_5233                            ; $4CDF
    dw   Jump_009_5237                            ; $4CE1

Jump_009_4CE3:
    ld   a, [$D555]                               ; $4CE3: $FA $55 $D5
    rst  $28                                      ; $4CE6: $EF
    dw   Jump_009_5238                            ; $4CE7

    dw   Jump_009_5242                            ; $4CE9
    dw   Jump_009_5246                            ; $4CEB
    dw   Jump_009_524A                            ; $4CED
    dw   Jump_009_524E                            ; $4CEF
    dw   Jump_009_5252                            ; $4CF1
    dw   Jump_009_5256                            ; $4CF3

Jump_009_4CF5:
    ld   a, [$D555]                               ; $4CF5: $FA $55 $D5
    rst  $28                                      ; $4CF8: $EF
    dw   Jump_009_5257                            ; $4CF9
    dw   Jump_009_5261                            ; $4CFB
    dw   Jump_009_5265                            ; $4CFD
    dw   Jump_009_5269                            ; $4CFF
    dw   Jump_009_526D                            ; $4D01
    dw   Jump_009_5271                            ; $4D03
    dw   Jump_009_5275                            ; $4D05

Jump_009_4D07:
    ld   a, [$D555]                               ; $4D07: $FA $55 $D5
    rst  $28                                      ; $4D0A: $EF
    dw   Jump_009_5276                            ; $4D0B
    dw   Jump_009_5280                            ; $4D0D
    dw   Jump_009_5284                            ; $4D0F
    dw   Jump_009_5288                            ; $4D11
    dw   Jump_009_528C                            ; $4D13
    dw   Jump_009_5290                            ; $4D15
    dw   Jump_009_5294                            ; $4D17

Jump_009_4D19:
    ld   a, [$D555]                               ; $4D19: $FA $55 $D5
    rst  $28                                      ; $4D1C: $EF
    dw   Jump_009_5295                            ; $4D1D
    dw   Jump_009_529F                            ; $4D1F
    dw   Jump_009_52A3                            ; $4D21

jr_009_4D23:
    dw   Jump_009_52A7                            ; $4D23
    dw   Jump_009_52AB                            ; $4D25
    dw   Jump_009_52AF                            ; $4D27
    dw   Jump_009_52B3                            ; $4D29

Jump_009_4D2B:
    ld   a, [$D555]                               ; $4D2B: $FA $55 $D5
    rst  $28                                      ; $4D2E: $EF

    dw   Jump_009_52B4                            ; $4D2F
    dw   Jump_009_52BE                            ; $4D31

    dw   Jump_009_52C2                            ; $4D33

    dw   Jump_009_52C2                            ; $4D35
    dw   Jump_009_52C2                            ; $4D37

    dw   Jump_009_52C2                            ; $4D39

jr_009_4D3B:
    dw   Jump_009_52C2                            ; $4D3B

Jump_009_4D3D:
    ld   a, [$D555]                               ; $4D3D: $FA $55 $D5
    rst  $28                                      ; $4D40: $EF

    dw   Jump_009_52C3                            ; $4D41
    dw   Jump_009_52CD                            ; $4D43

    dw   Jump_009_52D1                            ; $4D45
    dw   Jump_009_52D1                            ; $4D47
    dw   Jump_009_52D1                            ; $4D49
    dw   Jump_009_52D1                            ; $4D4B
    dw   Jump_009_52D1                            ; $4D4D

Jump_009_4D4F:
    ld   a, [$D555]                               ; $4D4F: $FA $55 $D5
    rst  $28                                      ; $4D52: $EF

    dw   Jump_009_52D2                            ; $4D53
    dw   Jump_009_52DC                            ; $4D55

    dw   Jump_009_52E0                            ; $4D57
    dw   Jump_009_52E0                            ; $4D59
    dw   Jump_009_52E0                            ; $4D5B
    dw   Jump_009_52E0                            ; $4D5D
    dw   Jump_009_52E0                            ; $4D5F

Jump_009_4D61:
    ld   a, [$D555]                               ; $4D61: $FA $55 $D5
    rst  $28                                      ; $4D64: $EF

    dw   Jump_009_52E1                            ; $4D65
    dw   Jump_009_52EB                            ; $4D67

    dw   Jump_009_52EF                            ; $4D69
    dw   Jump_009_52EF                            ; $4D6B
    dw   Jump_009_52EF                            ; $4D6D
    dw   Jump_009_52EF                            ; $4D6F
    dw   Jump_009_52EF                            ; $4D71

Jump_009_4D73:
    ld   a, [$D555]                               ; $4D73: $FA $55 $D5
    rst  $28                                      ; $4D76: $EF

    dw   Jump_009_52F0                            ; $4D77
    dw   Jump_009_52FA                            ; $4D79

    dw   Jump_009_52FE                            ; $4D7B
    dw   Jump_009_52FE                            ; $4D7D
    dw   Jump_009_52FE                            ; $4D7F
    dw   Jump_009_52FE                            ; $4D81
    dw   Jump_009_52FE                            ; $4D83

Jump_009_4D85:
    ld   a, [$D555]                               ; $4D85: $FA $55 $D5
    rst  $28                                      ; $4D88: $EF

    dw   Jump_009_52FF                            ; $4D89
    dw   Jump_009_5309                            ; $4D8B

    dw   Jump_009_530D                            ; $4D8D
    dw   Jump_009_530D                            ; $4D8F
    dw   Jump_009_530D                            ; $4D91
    dw   Jump_009_530D                            ; $4D93
    dw   Jump_009_530D                            ; $4D95

Jump_009_4D97:
    ld   a, [$D555]                               ; $4D97: $FA $55 $D5
    rst  $28                                      ; $4D9A: $EF

    dw   Jump_009_530E                            ; $4D9B
    dw   Jump_009_5318                            ; $4D9D

    dw   Jump_009_531C                            ; $4D9F
    dw   Jump_009_531C                            ; $4DA1
    dw   Jump_009_531C                            ; $4DA3
    dw   Jump_009_531C                            ; $4DA5
    dw   Jump_009_531C                            ; $4DA7

Jump_009_4DA9:
    ld   a, [$D555]                               ; $4DA9: $FA $55 $D5
    rst  $28                                      ; $4DAC: $EF

    dw   Jump_009_55F1                            ; $4DAD
    dw   Jump_009_55FB                            ; $4DAF

Jump_009_4DB1:
    ld   a, [$D555]                               ; $4DB1: $FA $55 $D5
    rst  $28                                      ; $4DB4: $EF

    dw   Jump_009_565C                            ; $4DB5
    dw   Jump_009_5666                            ; $4DB7

Jump_009_4DB9:
    ld   a, [$D555]                               ; $4DB9: $FA $55 $D5
    rst  $28                                      ; $4DBC: $EF
    dw   Jump_009_56F9                            ; $4DBD
    dw   Jump_009_5700                            ; $4DBF

Jump_009_4DC1:
    ld   a, [$D555]                               ; $4DC1: $FA $55 $D5
    rst  $28                                      ; $4DC4: $EF
    dw   Jump_009_57E7                            ; $4DC5
    dw   Jump_009_57EE                            ; $4DC7

Jump_009_4DC9:
    ld   a, [$D555]                               ; $4DC9: $FA $55 $D5
    rst  $28                                      ; $4DCC: $EF
    dw   Jump_009_5809                            ; $4DCD
    dw   Jump_009_581A                            ; $4DCF

Jump_009_4DD1:
    ld   a, [$D555]                               ; $4DD1: $FA $55 $D5
    rst  $28                                      ; $4DD4: $EF
    dw   Jump_009_5824                            ; $4DD5
    dw   Jump_009_582B                            ; $4DD7

Jump_009_4DD9:
    ld   a, [$D555]                               ; $4DD9: $FA $55 $D5
    rst  $28                                      ; $4DDC: $EF

    dw   Jump_009_58BB                            ; $4DDD
    dw   Jump_009_58C5                            ; $4DDF
    dw   Jump_009_58CC                            ; $4DE1
    dw   Jump_009_58DA                            ; $4DE3
    dw   Jump_009_58E3                            ; $4DE5
    dw   Jump_009_58E7                            ; $4DE7
    dw   Jump_009_58EB                            ; $4DE9
    dw   Jump_009_58EF                            ; $4DEB
    dw   Jump_009_58F3                            ; $4DED

    dw   Jump_009_58F3                            ; $4DEF

Jump_009_4DF1:
    ld   a, [$D555]                               ; $4DF1: $FA $55 $D5
    rst  $28                                      ; $4DF4: $EF

    dw   Jump_009_58F4                            ; $4DF5
    dw   Jump_009_58FE                            ; $4DF7
    dw   Jump_009_5905                            ; $4DF9
    dw   Jump_009_5913                            ; $4DFB
    dw   Jump_009_591C                            ; $4DFD
    dw   Jump_009_5920                            ; $4DFF
    dw   Jump_009_5924                            ; $4E01
    dw   Jump_009_5928                            ; $4E03
    dw   Jump_009_592C                            ; $4E05
    dw   Jump_009_5930                            ; $4E07

Jump_009_4E09:
    ld   a, [$D555]                               ; $4E09: $FA $55 $D5
    rst  $28                                      ; $4E0C: $EF

    dw   Jump_009_5931                            ; $4E0D
    dw   Jump_009_593B                            ; $4E0F
    dw   Jump_009_5942                            ; $4E11
    dw   Jump_009_5950                            ; $4E13
    dw   Jump_009_5959                            ; $4E15
    dw   Jump_009_595D                            ; $4E17
    dw   Jump_009_5961                            ; $4E19
    dw   Jump_009_5965                            ; $4E1B
    dw   Jump_009_5969                            ; $4E1D

    dw   Jump_009_5972                            ; $4E1F

Jump_009_4E21:
    ld   a, [$D555]                               ; $4E21: $FA $55 $D5
    rst  $28                                      ; $4E24: $EF

    dw   Jump_009_5973                            ; $4E25
    dw   Jump_009_597A                            ; $4E27

Jump_009_4E29:
    ld   a, [$D555]                               ; $4E29: $FA $55 $D5
    rst  $28                                      ; $4E2C: $EF

    dw   Jump_009_597E                            ; $4E2D
    dw   Jump_009_5985                            ; $4E2F

Jump_009_4E31:
    ld   a, [$D555]                               ; $4E31: $FA $55 $D5
    rst  $28                                      ; $4E34: $EF

    dw   Jump_009_5989                            ; $4E35
    dw   Jump_009_5990                            ; $4E37

Jump_009_4E39:
    ld   a, [$D555]                               ; $4E39: $FA $55 $D5
    rst  $28                                      ; $4E3C: $EF
    dw   Jump_009_5994                            ; $4E3D
    dw   Jump_009_599E                            ; $4E3F
    dw   Jump_009_59A2                            ; $4E41
    dw   Jump_009_59A6                            ; $4E43
    dw   Jump_009_59AA                            ; $4E45
    dw   Jump_009_59AE                            ; $4E47
    dw   Jump_009_59B2                            ; $4E49

Jump_009_4E4B:
    ld   a, [$D555]                               ; $4E4B: $FA $55 $D5
    rst  $28                                      ; $4E4E: $EF
    dw   Jump_009_59B3                            ; $4E4F
    dw   Jump_009_59BD                            ; $4E51
    dw   Jump_009_59C1                            ; $4E53
    dw   Jump_009_59C5                            ; $4E55


    dw   Jump_009_59C9                            ; $4E57
    dw   Jump_009_59CD                            ; $4E59
    dw   Jump_009_59D1                            ; $4E5B

Jump_009_4E5D:
    ld   a, [$D555]                               ; $4E5D: $FA $55 $D5
    rst  $28                                      ; $4E60: $EF
    dw   Jump_009_59D2                            ; $4E61

    dw   Jump_009_59DC                            ; $4E63
    dw   Jump_009_59E0                            ; $4E65
    dw   Jump_009_59E4                            ; $4E67
    dw   Jump_009_59E8                            ; $4E69
    dw   Jump_009_59EC                            ; $4E6B
    dw   Jump_009_59F0                            ; $4E6D

Jump_009_4E6F:
    ld   a, [$D555]                               ; $4E6F: $FA $55 $D5
    rst  $28                                      ; $4E72: $EF

    dw   Jump_009_59F8                            ; $4E73
    dw   Jump_009_5A02                            ; $4E75

    dw   Jump_009_5A06                            ; $4E77
    dw   Jump_009_5A06                            ; $4E79
    dw   Jump_009_5A06                            ; $4E7B
    dw   Jump_009_5A06                            ; $4E7D
    dw   Jump_009_5A06                            ; $4E7F

Jump_009_4E81:
    ld   a, [$D555]                               ; $4E81: $FA $55 $D5
    rst  $28                                      ; $4E84: $EF

    dw   Jump_009_5A07                            ; $4E85
    dw   Jump_009_5A11                            ; $4E87

    dw   Jump_009_5A15                            ; $4E89
    dw   Jump_009_5A15                            ; $4E8B
    dw   Jump_009_5A15                            ; $4E8D
    dw   Jump_009_5A15                            ; $4E8F
    dw   Jump_009_5A15                            ; $4E91

Jump_009_4E93:
    ld   a, [$D555]                               ; $4E93: $FA $55 $D5
    rst  $28                                      ; $4E96: $EF

    dw   Jump_009_5A16                            ; $4E97
    dw   Jump_009_5A20                            ; $4E99

    dw   Jump_009_5A24                            ; $4E9B
    dw   Jump_009_5A24                            ; $4E9D
    dw   Jump_009_5A24                            ; $4E9F
    dw   Jump_009_5A24                            ; $4EA1
    dw   Jump_009_5A24                            ; $4EA3

Jump_009_4EA5:
    ld   a, [$D555]                               ; $4EA5: $FA $55 $D5
    rst  $28                                      ; $4EA8: $EF
    dw   Jump_009_5A25                            ; $4EA9
    dw   Jump_009_5A2C                            ; $4EAB
    dw   Jump_009_5A43                            ; $4EAD
    dw   Jump_009_5A47                            ; $4EAF

Jump_009_4EB1:
    ld   a, [$D555]                               ; $4EB1: $FA $55 $D5
    rst  $28                                      ; $4EB4: $EF

    dw   Jump_009_5A48                            ; $4EB5
    dw   Jump_009_5A4F                            ; $4EB7

    dw   Jump_009_5A88                            ; $4EB9
    dw   Jump_009_5A88                            ; $4EBB

Jump_009_4EBD:
    ld   a, [$D555]                               ; $4EBD: $FA $55 $D5
    rst  $28                                      ; $4EC0: $EF
    dw   Jump_009_5A89                            ; $4EC1
    dw   Jump_009_5A93                            ; $4EC3
    dw   Jump_009_5AAB                            ; $4EC5

Jump_009_4EC7:
    ld   a, [$D555]                               ; $4EC7: $FA $55 $D5
    rst  $28                                      ; $4ECA: $EF
    dw   Jump_009_5AD5                            ; $4ECB
    dw   Jump_009_5ADC                            ; $4ECD
    dw   Jump_009_5AE5                            ; $4ECF

Jump_009_4ED1:
    ld   a, [$D555]                               ; $4ED1: $FA $55 $D5
    rst  $28                                      ; $4ED4: $EF
    dw   Jump_009_5AE6                            ; $4ED5
    dw   Jump_009_5AED                            ; $4ED7
    dw   Jump_009_5AF6                            ; $4ED9

Jump_009_4EDB:
    ld   a, [$D555]                               ; $4EDB: $FA $55 $D5
    rst  $28                                      ; $4EDE: $EF
    dw   Jump_009_5AF7                            ; $4EDF
    dw   Jump_009_5AFE                            ; $4EE1
    dw   Jump_009_5B07                            ; $4EE3

Jump_009_4EE5:
    ld   a, [$D555]                               ; $4EE5: $FA $55 $D5
    rst  $28                                      ; $4EE8: $EF
    dw   Jump_009_5B08                            ; $4EE9
    dw   Jump_009_5B0F                            ; $4EEB
    dw   Jump_009_5B18                            ; $4EED

Jump_009_4EEF:
    ld   a, [$D555]                               ; $4EEF: $FA $55 $D5
    rst  $28                                      ; $4EF2: $EF
    dw   Jump_009_5B19                            ; $4EF3
    dw   Jump_009_5B20                            ; $4EF5

    dw   Jump_009_5B29                            ; $4EF7

Jump_009_4EF9:
    ld   a, [$D555]                               ; $4EF9: $FA $55 $D5
    rst  $28                                      ; $4EFC: $EF
    dw   Jump_009_5B2A                            ; $4EFD
    dw   Jump_009_5B31                            ; $4EFF
    dw   Jump_009_5B3A                            ; $4F01

Jump_009_4F03:
    ld   a, [$D555]                               ; $4F03: $FA $55 $D5
    rst  $28                                      ; $4F06: $EF
    dw   Jump_009_5B3B                            ; $4F07
    dw   Jump_009_5B42                            ; $4F09
    dw   Jump_009_5B4B                            ; $4F0B

Jump_009_4F0D:
    ld   a, [$D555]                               ; $4F0D: $FA $55 $D5
    rst  $28                                      ; $4F10: $EF
    dw   Jump_009_5B4C                            ; $4F11
    dw   Jump_009_5B53                            ; $4F13
    dw   Jump_009_5B5C                            ; $4F15

Jump_009_4F17:
    ld   a, [$D555]                               ; $4F17: $FA $55 $D5
    rst  $28                                      ; $4F1A: $EF
    dw   Jump_009_5B5D                            ; $4F1B
    dw   Jump_009_5B64                            ; $4F1D
    dw   Jump_009_5B6D                            ; $4F1F

Jump_009_4F21:
    ld   a, [$D555]                               ; $4F21: $FA $55 $D5
    rst  $28                                      ; $4F24: $EF
    dw   Jump_009_5B6E                            ; $4F25
    dw   Jump_009_5B75                            ; $4F27
    dw   Jump_009_5B75                            ; $4F29
    dw   Jump_009_5B75                            ; $4F2B

Jump_009_4F2D:
    ld   a, [$D555]                               ; $4F2D: $FA $55 $D5
    rst  $28                                      ; $4F30: $EF

    dw   Jump_009_5B76                            ; $4F31
    dw   Jump_009_5B7D                            ; $4F33

    dw   Jump_009_5BB6                            ; $4F35
    dw   Jump_009_5BB6                            ; $4F37

Jump_009_4F39:
    ld   a, [$D550]                               ; $4F39: $FA $50 $D5
    or   $80                                      ; $4F3C: $F6 $80
    ld   [$D550], a                               ; $4F3E: $EA $50 $D5
    ld   a, [$D555]                               ; $4F41: $FA $55 $D5
    inc  a                                        ; $4F44: $3C
    ld   [$D555], a                               ; $4F45: $EA $55 $D5
    ret                                           ; $4F48: $C9


Jump_009_4F49:
    ld   a, [$D50C]                               ; $4F49: $FA $0C $D5
    bit  0, a                                     ; $4F4C: $CB $47
    jr   nz, jr_009_4F5C                          ; $4F4E: $20 $0C

    ld   a, $28                                   ; $4F50: $3E $28

jr_009_4F52:
    ld   [$D552], a                               ; $4F52: $EA $52 $D5
    ld   a, $70                                   ; $4F55: $3E $70
    ld   [$D553], a                               ; $4F57: $EA $53 $D5
    jr   jr_009_4F66                              ; $4F5A: $18 $0A

jr_009_4F5C:
    ld   a, $60                                   ; $4F5C: $3E $60
    ld   [$D552], a                               ; $4F5E: $EA $52 $D5
    ld   a, $70                                   ; $4F61: $3E $70
    ld   [$D553], a                               ; $4F63: $EA $53 $D5

jr_009_4F66:
    ld   a, [$D559]                               ; $4F66: $FA $59 $D5
    and  $0F                                      ; $4F69: $E6 $0F
    ret  nz                                       ; $4F6B: $C0

    ld   a, [$D558]                               ; $4F6C: $FA $58 $D5
    xor  $01                                      ; $4F6F: $EE $01
    ld   [$D558], a                               ; $4F71: $EA $58 $D5
    ret                                           ; $4F74: $C9


Jump_009_4F75:
    ld   a, [$D550]                               ; $4F75: $FA $50 $D5
    or   $80                                      ; $4F78: $F6 $80
    ld   [$D550], a                               ; $4F7A: $EA $50 $D5
    ld   a, [$D555]                               ; $4F7D: $FA $55 $D5
    inc  a                                        ; $4F80: $3C
    ld   [$D555], a                               ; $4F81: $EA $55 $D5
    ret                                           ; $4F84: $C9


Jump_009_4F85:
    ld   a, [$D50D]                               ; $4F85: $FA $0D $D5
    cp   $01                                      ; $4F88: $FE $01
    jr   nz, jr_009_4F98                          ; $4F8A: $20 $0C

    ld   a, $28                                   ; $4F8C: $3E $28
    ld   [$D552], a                               ; $4F8E: $EA $52 $D5
    ld   a, $30                                   ; $4F91: $3E $30
    ld   [$D553], a                               ; $4F93: $EA $53 $D5
    jr   jr_009_4FD2                              ; $4F96: $18 $3A

jr_009_4F98:
    cp   $02                                      ; $4F98: $FE $02
    jr   nz, jr_009_4FA8                          ; $4F9A: $20 $0C

    ld   a, $28                                   ; $4F9C: $3E $28
    ld   [$D552], a                               ; $4F9E: $EA $52 $D5
    ld   a, $40                                   ; $4FA1: $3E $40
    ld   [$D553], a                               ; $4FA3: $EA $53 $D5
    jr   jr_009_4FD2                              ; $4FA6: $18 $2A

jr_009_4FA8:
    cp   $03                                      ; $4FA8: $FE $03
    jr   nz, jr_009_4FB8                          ; $4FAA: $20 $0C

    ld   a, $28                                   ; $4FAC: $3E $28
    ld   [$D552], a                               ; $4FAE: $EA $52 $D5
    ld   a, $50                                   ; $4FB1: $3E $50
    ld   [$D553], a                               ; $4FB3: $EA $53 $D5
    jr   jr_009_4FD2                              ; $4FB6: $18 $1A

jr_009_4FB8:
    cp   $04                                      ; $4FB8: $FE $04
    jr   nz, jr_009_4FC8                          ; $4FBA: $20 $0C

    ld   a, $28                                   ; $4FBC: $3E $28
    ld   [$D552], a                               ; $4FBE: $EA $52 $D5
    ld   a, $60                                   ; $4FC1: $3E $60
    ld   [$D553], a                               ; $4FC3: $EA $53 $D5
    jr   jr_009_4FD2                              ; $4FC6: $18 $0A

jr_009_4FC8:
    ld   a, $28                                   ; $4FC8: $3E $28
    ld   [$D552], a                               ; $4FCA: $EA $52 $D5
    ld   a, $70                                   ; $4FCD: $3E $70
    ld   [$D553], a                               ; $4FCF: $EA $53 $D5

jr_009_4FD2:
    ld   a, [$D559]                               ; $4FD2: $FA $59 $D5
    and  $0F                                      ; $4FD5: $E6 $0F
    ret  nz                                       ; $4FD7: $C0

    ld   a, [$D558]                               ; $4FD8: $FA $58 $D5
    xor  $01                                      ; $4FDB: $EE $01
    ld   [$D558], a                               ; $4FDD: $EA $58 $D5
    ret                                           ; $4FE0: $C9


Jump_009_4FE1:
    ret                                           ; $4FE1: $C9


Jump_009_4FE2:
    ret                                           ; $4FE2: $C9


Jump_009_4FE3:
    call Call_009_58B2                            ; $4FE3: $CD $B2 $58
    call Call_009_54FE                            ; $4FE6: $CD $FE $54
    call Call_009_531D                            ; $4FE9: $CD $1D $53
    ret                                           ; $4FEC: $C9


Jump_009_4FED:
    call Call_009_53AD                            ; $4FED: $CD $AD $53
    call Call_009_531D                            ; $4FF0: $CD $1D $53
    ret                                           ; $4FF3: $C9


Jump_009_4FF4:
    call Call_009_53B6                            ; $4FF4: $CD $B6 $53
    call Call_009_54FE                            ; $4FF7: $CD $FE $54
    xor  a                                        ; $4FFA: $AF
    ld   [$D559], a                               ; $4FFB: $EA $59 $D5
    ld   [$D55A], a                               ; $4FFE: $EA $5A $D5
    ld   a, $20                                   ; $5001: $3E $20
    ld   [$D55D], a                               ; $5003: $EA $5D $D5
    ret                                           ; $5006: $C9


Jump_009_5007:
    call Call_009_53E3                            ; $5007: $CD $E3 $53
    ret                                           ; $500A: $C9


Jump_009_500B:
    call Call_009_54E4                            ; $500B: $CD $E4 $54
    ret                                           ; $500E: $C9


Jump_009_500F:
    call Call_009_5407                            ; $500F: $CD $07 $54
    ret                                           ; $5012: $C9


Jump_009_5013:
    call Call_009_5424                            ; $5013: $CD $24 $54
    ret                                           ; $5016: $C9


Jump_009_5017:
    call Call_009_5449                            ; $5017: $CD $49 $54
    ret                                           ; $501A: $C9


Jump_009_501B:
    call Call_009_54FE                            ; $501B: $CD $FE $54
    ret                                           ; $501E: $C9


Jump_009_501F:
    ret                                           ; $501F: $C9


Jump_009_5020:
    call Call_009_58B2                            ; $5020: $CD $B2 $58
    call Call_009_54FE                            ; $5023: $CD $FE $54
    call Call_009_531D                            ; $5026: $CD $1D $53
    ret                                           ; $5029: $C9


Jump_009_502A:
    call Call_009_53AD                            ; $502A: $CD $AD $53
    call Call_009_531D                            ; $502D: $CD $1D $53
    ret                                           ; $5030: $C9


Jump_009_5031:
    call Call_009_53B6                            ; $5031: $CD $B6 $53
    call Call_009_54FE                            ; $5034: $CD $FE $54
    xor  a                                        ; $5037: $AF
    ld   [$D559], a                               ; $5038: $EA $59 $D5
    ld   [$D55A], a                               ; $503B: $EA $5A $D5
    ret                                           ; $503E: $C9


Jump_009_503F:
    call Call_009_53E3                            ; $503F: $CD $E3 $53
    ld   a, $1C                                   ; $5042: $3E $1C
    ld   [$D55D], a                               ; $5044: $EA $5D $D5
    ret                                           ; $5047: $C9


Jump_009_5048:
    call Call_009_54E4                            ; $5048: $CD $E4 $54
    ret                                           ; $504B: $C9


Jump_009_504C:
    call Call_009_5407                            ; $504C: $CD $07 $54
    ret                                           ; $504F: $C9


Jump_009_5050:
    call Call_009_5424                            ; $5050: $CD $24 $54
    ret                                           ; $5053: $C9


Jump_009_5054:
    call Call_009_5449                            ; $5054: $CD $49 $54
    ret                                           ; $5057: $C9


Jump_009_5058:
    call Call_009_54FE                            ; $5058: $CD $FE $54
    ret                                           ; $505B: $C9


Jump_009_505C:
    ret                                           ; $505C: $C9


Jump_009_505D:
    call Call_009_58B2                            ; $505D: $CD $B2 $58
    call Call_009_54FE                            ; $5060: $CD $FE $54
    call Call_009_531D                            ; $5063: $CD $1D $53
    ret                                           ; $5066: $C9


Jump_009_5067:
    call Call_009_53AD                            ; $5067: $CD $AD $53
    call Call_009_531D                            ; $506A: $CD $1D $53
    ret                                           ; $506D: $C9


Jump_009_506E:
    call Call_009_53B6                            ; $506E: $CD $B6 $53
    call Call_009_54FE                            ; $5071: $CD $FE $54
    xor  a                                        ; $5074: $AF
    ld   [$D559], a                               ; $5075: $EA $59 $D5
    ld   [$D55A], a                               ; $5078: $EA $5A $D5
    ret                                           ; $507B: $C9


Jump_009_507C:
    call Call_009_53E3                            ; $507C: $CD $E3 $53
    ld   a, $18                                   ; $507F: $3E $18
    ld   [$D55D], a                               ; $5081: $EA $5D $D5
    ret                                           ; $5084: $C9


Jump_009_5085:
    call Call_009_54E4                            ; $5085: $CD $E4 $54
    ret                                           ; $5088: $C9


Jump_009_5089:
    call Call_009_5407                            ; $5089: $CD $07 $54
    ret                                           ; $508C: $C9


Jump_009_508D:
    call Call_009_5424                            ; $508D: $CD $24 $54
    ret                                           ; $5090: $C9


Jump_009_5091:
    call Call_009_5449                            ; $5091: $CD $49 $54
    ret                                           ; $5094: $C9


Jump_009_5095:
    call Call_009_54FE                            ; $5095: $CD $FE $54
    ret                                           ; $5098: $C9


Jump_009_5099:
    ret                                           ; $5099: $C9


Jump_009_509A:
    call Call_009_58B2                            ; $509A: $CD $B2 $58
    call Call_009_54FE                            ; $509D: $CD $FE $54
    call Call_009_531D                            ; $50A0: $CD $1D $53
    ret                                           ; $50A3: $C9


Jump_009_50A4:
    call Call_009_53AD                            ; $50A4: $CD $AD $53
    call Call_009_531D                            ; $50A7: $CD $1D $53
    ret                                           ; $50AA: $C9


Jump_009_50AB:
    call Call_009_53B6                            ; $50AB: $CD $B6 $53
    call Call_009_54FE                            ; $50AE: $CD $FE $54
    xor  a                                        ; $50B1: $AF
    ld   [$D559], a                               ; $50B2: $EA $59 $D5
    ld   [$D55A], a                               ; $50B5: $EA $5A $D5
    ret                                           ; $50B8: $C9


Jump_009_50B9:
    call Call_009_53E3                            ; $50B9: $CD $E3 $53
    ld   a, $14                                   ; $50BC: $3E $14
    ld   [$D55D], a                               ; $50BE: $EA $5D $D5
    ret                                           ; $50C1: $C9


Jump_009_50C2:
    call Call_009_54E4                            ; $50C2: $CD $E4 $54
    ret                                           ; $50C5: $C9


Jump_009_50C6:
    call Call_009_5407                            ; $50C6: $CD $07 $54
    ret                                           ; $50C9: $C9


Jump_009_50CA:
    call Call_009_5424                            ; $50CA: $CD $24 $54
    ret                                           ; $50CD: $C9


Jump_009_50CE:
    call Call_009_5449                            ; $50CE: $CD $49 $54
    ret                                           ; $50D1: $C9


Jump_009_50D2:
    call Call_009_54FE                            ; $50D2: $CD $FE $54
    ret                                           ; $50D5: $C9


Jump_009_50D6:
    ret                                           ; $50D6: $C9


Jump_009_50D7:
    call Call_009_58B2                            ; $50D7: $CD $B2 $58
    call Call_009_54FE                            ; $50DA: $CD $FE $54
    call Call_009_531D                            ; $50DD: $CD $1D $53
    ret                                           ; $50E0: $C9


Jump_009_50E1:
    call Call_009_53AD                            ; $50E1: $CD $AD $53
    call Call_009_531D                            ; $50E4: $CD $1D $53
    ret                                           ; $50E7: $C9


Jump_009_50E8:
    call Call_009_53B6                            ; $50E8: $CD $B6 $53
    call Call_009_54FE                            ; $50EB: $CD $FE $54
    xor  a                                        ; $50EE: $AF
    ld   [$D559], a                               ; $50EF: $EA $59 $D5
    ld   [$D55A], a                               ; $50F2: $EA $5A $D5
    ret                                           ; $50F5: $C9


Jump_009_50F6:
    call Call_009_53E3                            ; $50F6: $CD $E3 $53
    ld   a, $10                                   ; $50F9: $3E $10
    ld   [$D55D], a                               ; $50FB: $EA $5D $D5
    ret                                           ; $50FE: $C9


Jump_009_50FF:
    call Call_009_54E4                            ; $50FF: $CD $E4 $54
    ret                                           ; $5102: $C9


Jump_009_5103:
    call Call_009_5407                            ; $5103: $CD $07 $54
    ret                                           ; $5106: $C9


Jump_009_5107:
    call Call_009_5424                            ; $5107: $CD $24 $54
    ret                                           ; $510A: $C9


Jump_009_510B:
    call Call_009_5449                            ; $510B: $CD $49 $54
    ret                                           ; $510E: $C9


Jump_009_510F:
    call Call_009_54FE                            ; $510F: $CD $FE $54
    ret                                           ; $5112: $C9


Jump_009_5113:
    ret                                           ; $5113: $C9


Jump_009_5114:
    call Call_009_58B2                            ; $5114: $CD $B2 $58
    call Call_009_54FE                            ; $5117: $CD $FE $54
    call Call_009_531D                            ; $511A: $CD $1D $53
    ret                                           ; $511D: $C9


Jump_009_511E:
    call Call_009_53AD                            ; $511E: $CD $AD $53
    call Call_009_531D                            ; $5121: $CD $1D $53
    ret                                           ; $5124: $C9


Jump_009_5125:
    call Call_009_53B6                            ; $5125: $CD $B6 $53
    call Call_009_54FE                            ; $5128: $CD $FE $54
    xor  a                                        ; $512B: $AF
    ld   [$D559], a                               ; $512C: $EA $59 $D5
    ld   [$D55A], a                               ; $512F: $EA $5A $D5
    ret                                           ; $5132: $C9


Jump_009_5133:
    call Call_009_53E3                            ; $5133: $CD $E3 $53
    ld   a, $0C                                   ; $5136: $3E $0C
    ld   [$D55D], a                               ; $5138: $EA $5D $D5
    ret                                           ; $513B: $C9


Jump_009_513C:
    call Call_009_54E4                            ; $513C: $CD $E4 $54
    ret                                           ; $513F: $C9


Jump_009_5140:
    call Call_009_5407                            ; $5140: $CD $07 $54
    ret                                           ; $5143: $C9


Jump_009_5144:
    call Call_009_5424                            ; $5144: $CD $24 $54
    ret                                           ; $5147: $C9


Jump_009_5148:
    call Call_009_5449                            ; $5148: $CD $49 $54
    ret                                           ; $514B: $C9


Jump_009_514C:
    call Call_009_54FE                            ; $514C: $CD $FE $54
    ret                                           ; $514F: $C9


Jump_009_5150:
    ret                                           ; $5150: $C9


Jump_009_5151:
    call Call_009_58B2                            ; $5151: $CD $B2 $58
    call Call_009_54FE                            ; $5154: $CD $FE $54
    call Call_009_531D                            ; $5157: $CD $1D $53
    ret                                           ; $515A: $C9


Jump_009_515B:
    call Call_009_53AD                            ; $515B: $CD $AD $53
    call Call_009_531D                            ; $515E: $CD $1D $53
    ret                                           ; $5161: $C9


Jump_009_5162:
    call Call_009_53B6                            ; $5162: $CD $B6 $53
    call Call_009_54FE                            ; $5165: $CD $FE $54
    xor  a                                        ; $5168: $AF
    ld   [$D559], a                               ; $5169: $EA $59 $D5
    ld   [$D55A], a                               ; $516C: $EA $5A $D5
    ret                                           ; $516F: $C9


Jump_009_5170:
    call Call_009_53E3                            ; $5170: $CD $E3 $53
    ld   a, $08                                   ; $5173: $3E $08
    ld   [$D55D], a                               ; $5175: $EA $5D $D5
    ret                                           ; $5178: $C9


Jump_009_5179:
    call Call_009_54E4                            ; $5179: $CD $E4 $54
    ret                                           ; $517C: $C9


Jump_009_517D:
    call Call_009_5407                            ; $517D: $CD $07 $54
    ret                                           ; $5180: $C9


Jump_009_5181:
    call Call_009_5424                            ; $5181: $CD $24 $54
    ret                                           ; $5184: $C9


Jump_009_5185:
    call Call_009_5449                            ; $5185: $CD $49 $54
    ret                                           ; $5188: $C9


Jump_009_5189:
    call Call_009_54FE                            ; $5189: $CD $FE $54
    ret                                           ; $518C: $C9


Jump_009_518D:
    ret                                           ; $518D: $C9


Jump_009_518E:
    call Call_009_58B2                            ; $518E: $CD $B2 $58
    call Call_009_54FE                            ; $5191: $CD $FE $54
    ret                                           ; $5194: $C9


Jump_009_5195:
    call Call_009_5506                            ; $5195: $CD $06 $55
    ret                                           ; $5198: $C9


Jump_009_5199:
    call Call_009_58B2                            ; $5199: $CD $B2 $58
    call Call_009_54FE                            ; $519C: $CD $FE $54
    ret                                           ; $519F: $C9


Jump_009_51A0:
    call Call_009_5506                            ; $51A0: $CD $06 $55
    ret                                           ; $51A3: $C9


Jump_009_51A4:
    call Call_009_58B2                            ; $51A4: $CD $B2 $58
    call Call_009_54FE                            ; $51A7: $CD $FE $54
    ret                                           ; $51AA: $C9


Jump_009_51AB:
    call Call_009_5506                            ; $51AB: $CD $06 $55
    ret                                           ; $51AE: $C9


Jump_009_51AF:
    call Call_009_58B2                            ; $51AF: $CD $B2 $58
    call Call_009_54FE                            ; $51B2: $CD $FE $54
    ret                                           ; $51B5: $C9


Jump_009_51B6:
    call Call_009_5506                            ; $51B6: $CD $06 $55
    ret                                           ; $51B9: $C9


Jump_009_51BA:
    call Call_009_58B2                            ; $51BA: $CD $B2 $58
    call Call_009_54FE                            ; $51BD: $CD $FE $54
    ret                                           ; $51C0: $C9


Jump_009_51C1:
    call Call_009_5506                            ; $51C1: $CD $06 $55
    ret                                           ; $51C4: $C9


Jump_009_51C5:
    call Call_009_58B2                            ; $51C5: $CD $B2 $58
    call Call_009_54FE                            ; $51C8: $CD $FE $54
    ret                                           ; $51CB: $C9


Jump_009_51CC:
    call Call_009_5506                            ; $51CC: $CD $06 $55
    ret                                           ; $51CF: $C9


Jump_009_51D0:
    call Call_009_58B2                            ; $51D0: $CD $B2 $58
    call Call_009_54FE                            ; $51D3: $CD $FE $54
    ret                                           ; $51D6: $C9


Jump_009_51D7:
    call Call_009_5506                            ; $51D7: $CD $06 $55
    ret                                           ; $51DA: $C9


Jump_009_51DB:
    call Call_009_58B2                            ; $51DB: $CD $B2 $58
    call Call_009_53A5                            ; $51DE: $CD $A5 $53
    call Call_009_54FE                            ; $51E1: $CD $FE $54
    ret                                           ; $51E4: $C9


Jump_009_51E5:
    call Call_009_53E3                            ; $51E5: $CD $E3 $53
    ret                                           ; $51E8: $C9


Jump_009_51E9:
    call Call_009_54E4                            ; $51E9: $CD $E4 $54
    ret                                           ; $51EC: $C9


Jump_009_51ED:
    call Call_009_5407                            ; $51ED: $CD $07 $54
    ret                                           ; $51F0: $C9


Jump_009_51F1:
    call Call_009_5424                            ; $51F1: $CD $24 $54
    ret                                           ; $51F4: $C9


Jump_009_51F5:
    call Call_009_5468                            ; $51F5: $CD $68 $54
    ret                                           ; $51F8: $C9


Jump_009_51F9:
    ret                                           ; $51F9: $C9


Jump_009_51FA:
    call Call_009_58B2                            ; $51FA: $CD $B2 $58
    call Call_009_53A5                            ; $51FD: $CD $A5 $53
    call Call_009_54FE                            ; $5200: $CD $FE $54
    ret                                           ; $5203: $C9


Jump_009_5204:
    call Call_009_53E3                            ; $5204: $CD $E3 $53
    ret                                           ; $5207: $C9


Jump_009_5208:
    call Call_009_54E4                            ; $5208: $CD $E4 $54
    ret                                           ; $520B: $C9


Jump_009_520C:
    call Call_009_5407                            ; $520C: $CD $07 $54
    ret                                           ; $520F: $C9


Jump_009_5210:
    call Call_009_5424                            ; $5210: $CD $24 $54
    ret                                           ; $5213: $C9


Jump_009_5214:
    call Call_009_5468                            ; $5214: $CD $68 $54
    ret                                           ; $5217: $C9


Jump_009_5218:
    ret                                           ; $5218: $C9


Jump_009_5219:
    call Call_009_58B2                            ; $5219: $CD $B2 $58
    call Call_009_53A5                            ; $521C: $CD $A5 $53
    call Call_009_54FE                            ; $521F: $CD $FE $54
    ret                                           ; $5222: $C9


Jump_009_5223:
    call Call_009_53E3                            ; $5223: $CD $E3 $53
    ret                                           ; $5226: $C9


Jump_009_5227:
    call Call_009_54E4                            ; $5227: $CD $E4 $54
    ret                                           ; $522A: $C9


Jump_009_522B:
    call Call_009_5407                            ; $522B: $CD $07 $54
    ret                                           ; $522E: $C9


Jump_009_522F:
    call Call_009_5424                            ; $522F: $CD $24 $54
    ret                                           ; $5232: $C9


Jump_009_5233:
    call Call_009_5468                            ; $5233: $CD $68 $54
    ret                                           ; $5236: $C9


Jump_009_5237:
    ret                                           ; $5237: $C9


Jump_009_5238:
    call Call_009_58B2                            ; $5238: $CD $B2 $58
    call Call_009_53A5                            ; $523B: $CD $A5 $53
    call Call_009_54FE                            ; $523E: $CD $FE $54
    ret                                           ; $5241: $C9


Jump_009_5242:
    call Call_009_53E3                            ; $5242: $CD $E3 $53
    ret                                           ; $5245: $C9


Jump_009_5246:
    call Call_009_54E4                            ; $5246: $CD $E4 $54
    ret                                           ; $5249: $C9


Jump_009_524A:
    call Call_009_5407                            ; $524A: $CD $07 $54
    ret                                           ; $524D: $C9


Jump_009_524E:
    call Call_009_5424                            ; $524E: $CD $24 $54
    ret                                           ; $5251: $C9


Jump_009_5252:
    call Call_009_5468                            ; $5252: $CD $68 $54
    ret                                           ; $5255: $C9


Jump_009_5256:
    ret                                           ; $5256: $C9


Jump_009_5257:
    call Call_009_58B2                            ; $5257: $CD $B2 $58
    call Call_009_53A5                            ; $525A: $CD $A5 $53
    call Call_009_54FE                            ; $525D: $CD $FE $54
    ret                                           ; $5260: $C9


Jump_009_5261:
    call Call_009_53E3                            ; $5261: $CD $E3 $53
    ret                                           ; $5264: $C9


Jump_009_5265:
    call Call_009_54E4                            ; $5265: $CD $E4 $54
    ret                                           ; $5268: $C9


Jump_009_5269:
    call Call_009_5407                            ; $5269: $CD $07 $54
    ret                                           ; $526C: $C9


Jump_009_526D:
    call Call_009_5424                            ; $526D: $CD $24 $54
    ret                                           ; $5270: $C9


Jump_009_5271:
    call Call_009_5468                            ; $5271: $CD $68 $54
    ret                                           ; $5274: $C9


Jump_009_5275:
    ret                                           ; $5275: $C9


Jump_009_5276:
    call Call_009_58B2                            ; $5276: $CD $B2 $58
    call Call_009_53A5                            ; $5279: $CD $A5 $53
    call Call_009_54FE                            ; $527C: $CD $FE $54
    ret                                           ; $527F: $C9


Jump_009_5280:
    call Call_009_53E3                            ; $5280: $CD $E3 $53
    ret                                           ; $5283: $C9


Jump_009_5284:
    call Call_009_54E4                            ; $5284: $CD $E4 $54
    ret                                           ; $5287: $C9


Jump_009_5288:
    call Call_009_5407                            ; $5288: $CD $07 $54
    ret                                           ; $528B: $C9


Jump_009_528C:
    call Call_009_5424                            ; $528C: $CD $24 $54
    ret                                           ; $528F: $C9


Jump_009_5290:
    call Call_009_5468                            ; $5290: $CD $68 $54
    ret                                           ; $5293: $C9


Jump_009_5294:
    ret                                           ; $5294: $C9


Jump_009_5295:
    call Call_009_58B2                            ; $5295: $CD $B2 $58
    call Call_009_53A5                            ; $5298: $CD $A5 $53
    call Call_009_54FE                            ; $529B: $CD $FE $54
    ret                                           ; $529E: $C9


Jump_009_529F:
    call Call_009_53E3                            ; $529F: $CD $E3 $53
    ret                                           ; $52A2: $C9


Jump_009_52A3:
    call Call_009_54E4                            ; $52A3: $CD $E4 $54
    ret                                           ; $52A6: $C9


Jump_009_52A7:
    call Call_009_5407                            ; $52A7: $CD $07 $54
    ret                                           ; $52AA: $C9


Jump_009_52AB:
    call Call_009_5424                            ; $52AB: $CD $24 $54
    ret                                           ; $52AE: $C9


Jump_009_52AF:
    call Call_009_5468                            ; $52AF: $CD $68 $54
    ret                                           ; $52B2: $C9


Jump_009_52B3:
    ret                                           ; $52B3: $C9


Jump_009_52B4:
    call Call_009_54FE                            ; $52B4: $CD $FE $54
    call Call_009_58B2                            ; $52B7: $CD $B2 $58
    call Call_009_554E                            ; $52BA: $CD $4E $55
    ret                                           ; $52BD: $C9


Jump_009_52BE:
    call Call_009_554E                            ; $52BE: $CD $4E $55
    ret                                           ; $52C1: $C9


Jump_009_52C2:
    ret                                           ; $52C2: $C9


Jump_009_52C3:
    call Call_009_54FE                            ; $52C3: $CD $FE $54
    call Call_009_58B2                            ; $52C6: $CD $B2 $58
    call Call_009_554E                            ; $52C9: $CD $4E $55
    ret                                           ; $52CC: $C9


Jump_009_52CD:
    call Call_009_554E                            ; $52CD: $CD $4E $55
    ret                                           ; $52D0: $C9


Jump_009_52D1:
    ret                                           ; $52D1: $C9


Jump_009_52D2:
    call Call_009_54FE                            ; $52D2: $CD $FE $54
    call Call_009_58B2                            ; $52D5: $CD $B2 $58
    call Call_009_554E                            ; $52D8: $CD $4E $55
    ret                                           ; $52DB: $C9


Jump_009_52DC:
    call Call_009_554E                            ; $52DC: $CD $4E $55
    ret                                           ; $52DF: $C9


Jump_009_52E0:
    ret                                           ; $52E0: $C9


Jump_009_52E1:
    call Call_009_54FE                            ; $52E1: $CD $FE $54
    call Call_009_58B2                            ; $52E4: $CD $B2 $58
    call Call_009_554E                            ; $52E7: $CD $4E $55
    ret                                           ; $52EA: $C9


Jump_009_52EB:
    call Call_009_554E                            ; $52EB: $CD $4E $55
    ret                                           ; $52EE: $C9


Jump_009_52EF:
    ret                                           ; $52EF: $C9


Jump_009_52F0:
    call Call_009_54FE                            ; $52F0: $CD $FE $54
    call Call_009_58B2                            ; $52F3: $CD $B2 $58
    call Call_009_554E                            ; $52F6: $CD $4E $55
    ret                                           ; $52F9: $C9


Jump_009_52FA:
    call Call_009_554E                            ; $52FA: $CD $4E $55
    ret                                           ; $52FD: $C9


Jump_009_52FE:
    ret                                           ; $52FE: $C9


Jump_009_52FF:
    call Call_009_54FE                            ; $52FF: $CD $FE $54
    call Call_009_58B2                            ; $5302: $CD $B2 $58
    call Call_009_554E                            ; $5305: $CD $4E $55
    ret                                           ; $5308: $C9


Jump_009_5309:
    call Call_009_554E                            ; $5309: $CD $4E $55
    ret                                           ; $530C: $C9


Jump_009_530D:
    ret                                           ; $530D: $C9


Jump_009_530E:
    call Call_009_54FE                            ; $530E: $CD $FE $54
    call Call_009_58B2                            ; $5311: $CD $B2 $58
    call Call_009_554E                            ; $5314: $CD $4E $55
    ret                                           ; $5317: $C9


Jump_009_5318:
    call Call_009_554E                            ; $5318: $CD $4E $55
    ret                                           ; $531B: $C9


Jump_009_531C:
    ret                                           ; $531C: $C9


Call_009_531D:
    ld   a, [$D50D]                               ; $531D: $FA $0D $D5
    dec  a                                        ; $5320: $3D
    jr   nz, jr_009_532E                          ; $5321: $20 $0B

    ld   a, $38                                   ; $5323: $3E $38
    ld   [$D553], a                               ; $5325: $EA $53 $D5
    xor  a                                        ; $5328: $AF
    ld   [$D558], a                               ; $5329: $EA $58 $D5
    jr   jr_009_5365                              ; $532C: $18 $37

jr_009_532E:
    dec  a                                        ; $532E: $3D
    jr   nz, jr_009_533D                          ; $532F: $20 $0C

    ld   a, $48                                   ; $5331: $3E $48
    ld   [$D553], a                               ; $5333: $EA $53 $D5
    ld   a, $01                                   ; $5336: $3E $01
    ld   [$D558], a                               ; $5338: $EA $58 $D5
    jr   jr_009_5365                              ; $533B: $18 $28

jr_009_533D:
    dec  a                                        ; $533D: $3D
    jr   nz, jr_009_534C                          ; $533E: $20 $0C

    ld   a, $58                                   ; $5340: $3E $58
    ld   [$D553], a                               ; $5342: $EA $53 $D5
    ld   a, $02                                   ; $5345: $3E $02
    ld   [$D558], a                               ; $5347: $EA $58 $D5
    jr   jr_009_5365                              ; $534A: $18 $19

jr_009_534C:
    dec  a                                        ; $534C: $3D
    jr   nz, jr_009_535B                          ; $534D: $20 $0C

    ld   a, $68                                   ; $534F: $3E $68
    ld   [$D553], a                               ; $5351: $EA $53 $D5
    ld   a, $03                                   ; $5354: $3E $03
    ld   [$D558], a                               ; $5356: $EA $58 $D5
    jr   jr_009_5365                              ; $5359: $18 $0A

jr_009_535B:
    ld   a, $78                                   ; $535B: $3E $78
    ld   [$D553], a                               ; $535D: $EA $53 $D5
    ld   a, $04                                   ; $5360: $3E $04
    ld   [$D558], a                               ; $5362: $EA $58 $D5

Call_009_5365:
jr_009_5365:
    ld   a, [$D559]                               ; $5365: $FA $59 $D5
    and  $03                                      ; $5368: $E6 $03
    jr   z, jr_009_5371                           ; $536A: $28 $05

    ld   a, [$D55A]                               ; $536C: $FA $5A $D5
    jr   jr_009_5382                              ; $536F: $18 $11

jr_009_5371:
    ld   a, [$D55A]                               ; $5371: $FA $5A $D5
    cp   $13                                      ; $5374: $FE $13
    jr   z, jr_009_537E                           ; $5376: $28 $06

    inc  a                                        ; $5378: $3C
    ld   [$D55A], a                               ; $5379: $EA $5A $D5
    jr   jr_009_5382                              ; $537C: $18 $04

jr_009_537E:
    xor  a                                        ; $537E: $AF
    ld   [$D55A], a                               ; $537F: $EA $5A $D5

jr_009_5382:
    ld   b, $00                                   ; $5382: $06 $00
    ld   c, a                                     ; $5384: $4F
    ld   hl, Data_009_5391                        ; $5385: $21 $91 $53
    add  hl, bc                                   ; $5388: $09
    ld   a, [$D553]                               ; $5389: $FA $53 $D5
    add  [hl]                                     ; $538C: $86
    ld   [$D553], a                               ; $538D: $EA $53 $D5
    ret                                           ; $5390: $C9


Data_009_5391:
    DB   $00, $01, $02, $02, $03, $03, $03, $02, $02, $01, $00, $FF, $FE, $FE, $FD, $FD
    DB   $FD, $FE, $FE, $FF

Call_009_53A5:
    ld   a, [$D50D]                               ; $53A5: $FA $0D $D5
    dec  a                                        ; $53A8: $3D
    ld   [$D558], a                               ; $53A9: $EA $58 $D5
    ret                                           ; $53AC: $C9


Call_009_53AD:
    ld   a, [$D6D9]                               ; $53AD: $FA $D9 $D6
    and  a                                        ; $53B0: $A7
    ret  z                                        ; $53B1: $C8

    call Call_009_54FE                            ; $53B2: $CD $FE $54
    ret                                           ; $53B5: $C9


Call_009_53B6:
    ld   a, [$D50D]                               ; $53B6: $FA $0D $D5
    dec  a                                        ; $53B9: $3D
    jr   nz, jr_009_53C2                          ; $53BA: $20 $06

    ld   a, $38                                   ; $53BC: $3E $38
    ld   [$D553], a                               ; $53BE: $EA $53 $D5
    ret                                           ; $53C1: $C9


jr_009_53C2:
    dec  a                                        ; $53C2: $3D
    jr   nz, jr_009_53CB                          ; $53C3: $20 $06

    ld   a, $48                                   ; $53C5: $3E $48
    ld   [$D553], a                               ; $53C7: $EA $53 $D5
    ret                                           ; $53CA: $C9


jr_009_53CB:
    dec  a                                        ; $53CB: $3D
    jr   nz, jr_009_53D4                          ; $53CC: $20 $06

    ld   a, $58                                   ; $53CE: $3E $58
    ld   [$D553], a                               ; $53D0: $EA $53 $D5
    ret                                           ; $53D3: $C9


jr_009_53D4:
    dec  a                                        ; $53D4: $3D
    jr   nz, jr_009_53DD                          ; $53D5: $20 $06

    ld   a, $68                                   ; $53D7: $3E $68
    ld   [$D553], a                               ; $53D9: $EA $53 $D5
    ret                                           ; $53DC: $C9


jr_009_53DD:
    ld   a, $78                                   ; $53DD: $3E $78
    ld   [$D553], a                               ; $53DF: $EA $53 $D5
    ret                                           ; $53E2: $C9


Call_009_53E3:
    ld   a, [$D559]                               ; $53E3: $FA $59 $D5
    and  $03                                      ; $53E6: $E6 $03
    ret  nz                                       ; $53E8: $C0

    ld   a, [$D55A]                               ; $53E9: $FA $5A $D5
    cp   $03                                      ; $53EC: $FE $03
    jr   nc, jr_009_53FC                          ; $53EE: $30 $0C

    inc  a                                        ; $53F0: $3C
    ld   [$D55A], a                               ; $53F1: $EA $5A $D5
    ld   a, [$D553]                               ; $53F4: $FA $53 $D5
    inc  a                                        ; $53F7: $3C
    ld   [$D553], a                               ; $53F8: $EA $53 $D5
    ret                                           ; $53FB: $C9


jr_009_53FC:
    xor  a                                        ; $53FC: $AF
    ld   [$D559], a                               ; $53FD: $EA $59 $D5
    ld   [$D55A], a                               ; $5400: $EA $5A $D5
    call Call_009_54FE                            ; $5403: $CD $FE $54
    ret                                           ; $5406: $C9


Call_009_5407:
    ld   a, [$D553]                               ; $5407: $FA $53 $D5
    cp   $13                                      ; $540A: $FE $13
    jr   c, jr_009_5414                           ; $540C: $38 $06

    sub  $04                                      ; $540E: $D6 $04
    ld   [$D553], a                               ; $5410: $EA $53 $D5
    ret                                           ; $5413: $C9


jr_009_5414:
    sub  $04                                      ; $5414: $D6 $04
    ld   [$D553], a                               ; $5416: $EA $53 $D5
    call Call_009_54FE                            ; $5419: $CD $FE $54
    xor  a                                        ; $541C: $AF
    ld   [$D559], a                               ; $541D: $EA $59 $D5
    ld   [$D55A], a                               ; $5420: $EA $5A $D5
    ret                                           ; $5423: $C9


Call_009_5424:
    ld   a, [$D559]                               ; $5424: $FA $59 $D5
    ld   b, a                                     ; $5427: $47
    cp   $08                                      ; $5428: $FE $08
    jr   nc, jr_009_5436                          ; $542A: $30 $0A

    ld   a, [$D553]                               ; $542C: $FA $53 $D5
    sub  $04                                      ; $542F: $D6 $04
    add  b                                        ; $5431: $80
    ld   [$D553], a                               ; $5432: $EA $53 $D5
    ret                                           ; $5435: $C9


jr_009_5436:
    call Call_009_54FE                            ; $5436: $CD $FE $54
    ld   a, [$D553]                               ; $5439: $FA $53 $D5
    add  $04                                      ; $543C: $C6 $04
    ld   a, [$D553]                               ; $543E: $FA $53 $D5
    xor  a                                        ; $5441: $AF
    ld   [$D559], a                               ; $5442: $EA $59 $D5
    ld   [$D55A], a                               ; $5445: $EA $5A $D5
    ret                                           ; $5448: $C9


Call_009_5449:
    ld   a, [$D553]                               ; $5449: $FA $53 $D5
    cp   $14                                      ; $544C: $FE $14
    jr   nc, jr_009_5456                          ; $544E: $30 $06

    add  $04                                      ; $5450: $C6 $04
    ld   [$D553], a                               ; $5452: $EA $53 $D5
    ret                                           ; $5455: $C9


jr_009_5456:
    ld   a, [$D553]                               ; $5456: $FA $53 $D5
    inc  a                                        ; $5459: $3C
    ld   [$D553], a                               ; $545A: $EA $53 $D5
    call Call_009_54FE                            ; $545D: $CD $FE $54
    xor  a                                        ; $5460: $AF
    ld   [$D559], a                               ; $5461: $EA $59 $D5
    ld   [$D55A], a                               ; $5464: $EA $5A $D5
    ret                                           ; $5467: $C9


Call_009_5468:
    ld   a, [$D50D]                               ; $5468: $FA $0D $D5
    dec  a                                        ; $546B: $3D
    jr   nz, jr_009_5482                          ; $546C: $20 $14

    ld   a, [$D553]                               ; $546E: $FA $53 $D5
    cp   $34                                      ; $5471: $FE $34
    jr   nc, jr_009_547B                          ; $5473: $30 $06

    add  $04                                      ; $5475: $C6 $04
    ld   [$D553], a                               ; $5477: $EA $53 $D5
    ret                                           ; $547A: $C9


jr_009_547B:
    ld   a, $38                                   ; $547B: $3E $38
    ld   [$D553], a                               ; $547D: $EA $53 $D5
    jr   jr_009_54D9                              ; $5480: $18 $57

jr_009_5482:
    dec  a                                        ; $5482: $3D
    jr   nz, jr_009_5499                          ; $5483: $20 $14

    ld   a, [$D553]                               ; $5485: $FA $53 $D5
    cp   $44                                      ; $5488: $FE $44
    jr   nc, jr_009_5492                          ; $548A: $30 $06

    add  $04                                      ; $548C: $C6 $04
    ld   [$D553], a                               ; $548E: $EA $53 $D5
    ret                                           ; $5491: $C9


jr_009_5492:
    ld   a, $48                                   ; $5492: $3E $48
    ld   [$D553], a                               ; $5494: $EA $53 $D5
    jr   jr_009_54D9                              ; $5497: $18 $40

jr_009_5499:
    dec  a                                        ; $5499: $3D
    jr   nz, jr_009_54B0                          ; $549A: $20 $14

    ld   a, [$D553]                               ; $549C: $FA $53 $D5
    cp   $54                                      ; $549F: $FE $54
    jr   nc, jr_009_54A9                          ; $54A1: $30 $06

    add  $04                                      ; $54A3: $C6 $04
    ld   [$D553], a                               ; $54A5: $EA $53 $D5
    ret                                           ; $54A8: $C9


jr_009_54A9:
    ld   a, $58                                   ; $54A9: $3E $58
    ld   [$D553], a                               ; $54AB: $EA $53 $D5
    jr   jr_009_54D9                              ; $54AE: $18 $29

jr_009_54B0:
    dec  a                                        ; $54B0: $3D
    jr   nz, jr_009_54C7                          ; $54B1: $20 $14

    ld   a, [$D553]                               ; $54B3: $FA $53 $D5
    cp   $64                                      ; $54B6: $FE $64
    jr   nc, jr_009_54C0                          ; $54B8: $30 $06

    add  $04                                      ; $54BA: $C6 $04
    ld   [$D553], a                               ; $54BC: $EA $53 $D5
    ret                                           ; $54BF: $C9


jr_009_54C0:
    ld   a, $68                                   ; $54C0: $3E $68
    ld   [$D553], a                               ; $54C2: $EA $53 $D5
    jr   jr_009_54D9                              ; $54C5: $18 $12

jr_009_54C7:
    ld   a, [$D553]                               ; $54C7: $FA $53 $D5
    cp   $74                                      ; $54CA: $FE $74
    jr   nc, jr_009_54D4                          ; $54CC: $30 $06

    add  $04                                      ; $54CE: $C6 $04
    ld   [$D553], a                               ; $54D0: $EA $53 $D5
    ret                                           ; $54D3: $C9


jr_009_54D4:
    ld   a, $78                                   ; $54D4: $3E $78
    ld   [$D553], a                               ; $54D6: $EA $53 $D5

jr_009_54D9:
    xor  a                                        ; $54D9: $AF
    ld   [$D559], a                               ; $54DA: $EA $59 $D5
    ld   [$D55A], a                               ; $54DD: $EA $5A $D5
    call Call_009_54FE                            ; $54E0: $CD $FE $54
    ret                                           ; $54E3: $C9


Call_009_54E4:
    ld   a, [$D55D]                               ; $54E4: $FA $5D $D5
    cp   $20                                      ; $54E7: $FE $20
    jr   nz, jr_009_54F9                          ; $54E9: $20 $0E

    xor  a                                        ; $54EB: $AF
    ld   [$D55D], a                               ; $54EC: $EA $5D $D5
    ld   [$D559], a                               ; $54EF: $EA $59 $D5
    ld   [$D55A], a                               ; $54F2: $EA $5A $D5
    call Call_009_54FE                            ; $54F5: $CD $FE $54
    ret                                           ; $54F8: $C9


jr_009_54F9:
    inc  a                                        ; $54F9: $3C
    ld   [$D55D], a                               ; $54FA: $EA $5D $D5
    ret                                           ; $54FD: $C9


Call_009_54FE:
    ld   a, [$D555]                               ; $54FE: $FA $55 $D5
    inc  a                                        ; $5501: $3C
    ld   [$D555], a                               ; $5502: $EA $55 $D5
    ret                                           ; $5505: $C9


Call_009_5506:
    ld   a, [$D50E]                               ; $5506: $FA $0E $D5
    and  a                                        ; $5509: $A7
    jr   nz, jr_009_5518                          ; $550A: $20 $0C

    ld   a, $38                                   ; $550C: $3E $38
    ld   [$D553], a                               ; $550E: $EA $53 $D5
    ld   a, $05                                   ; $5511: $3E $05
    ld   [$D558], a                               ; $5513: $EA $58 $D5
    jr   jr_009_5522                              ; $5516: $18 $0A

jr_009_5518:
    ld   a, $60                                   ; $5518: $3E $60
    ld   [$D553], a                               ; $551A: $EA $53 $D5
    ld   a, $06                                   ; $551D: $3E $06
    ld   [$D558], a                               ; $551F: $EA $58 $D5

jr_009_5522:
    ld   a, [$D559]                               ; $5522: $FA $59 $D5
    and  $03                                      ; $5525: $E6 $03
    jr   z, jr_009_552E                           ; $5527: $28 $05

    ld   a, [$D55A]                               ; $5529: $FA $5A $D5
    jr   jr_009_553F                              ; $552C: $18 $11

jr_009_552E:
    ld   a, [$D55A]                               ; $552E: $FA $5A $D5
    cp   $13                                      ; $5531: $FE $13
    jr   z, jr_009_553B                           ; $5533: $28 $06

    inc  a                                        ; $5535: $3C
    ld   [$D55A], a                               ; $5536: $EA $5A $D5
    jr   jr_009_553F                              ; $5539: $18 $04

jr_009_553B:
    xor  a                                        ; $553B: $AF
    ld   [$D55A], a                               ; $553C: $EA $5A $D5

jr_009_553F:
    ld   b, $00                                   ; $553F: $06 $00
    ld   c, a                                     ; $5541: $4F
    ld   hl, Data_009_5391                        ; $5542: $21 $91 $53
    add  hl, bc                                   ; $5545: $09
    ld   a, [$D553]                               ; $5546: $FA $53 $D5
    add  [hl]                                     ; $5549: $86
    ld   [$D553], a                               ; $554A: $EA $53 $D5
    ret                                           ; $554D: $C9


Call_009_554E:
    ld   a, [$D50E]                               ; $554E: $FA $0E $D5
    and  a                                        ; $5551: $A7
    jr   nz, jr_009_5560                          ; $5552: $20 $0C

    ld   a, $38                                   ; $5554: $3E $38
    ld   [$D553], a                               ; $5556: $EA $53 $D5
    ld   a, $07                                   ; $5559: $3E $07
    ld   [$D558], a                               ; $555B: $EA $58 $D5
    jr   jr_009_5579                              ; $555E: $18 $19

jr_009_5560:
    dec  a                                        ; $5560: $3D
    jr   nz, jr_009_556F                          ; $5561: $20 $0C

    ld   a, $48                                   ; $5563: $3E $48
    ld   [$D553], a                               ; $5565: $EA $53 $D5
    ld   a, $08                                   ; $5568: $3E $08
    ld   [$D558], a                               ; $556A: $EA $58 $D5
    jr   jr_009_5579                              ; $556D: $18 $0A

jr_009_556F:
    ld   a, $58                                   ; $556F: $3E $58
    ld   [$D553], a                               ; $5571: $EA $53 $D5
    ld   a, $09                                   ; $5574: $3E $09
    ld   [$D558], a                               ; $5576: $EA $58 $D5

jr_009_5579:
    ld   a, [$D559]                               ; $5579: $FA $59 $D5
    and  $03                                      ; $557C: $E6 $03
    jr   z, jr_009_5585                           ; $557E: $28 $05

    ld   a, [$D55A]                               ; $5580: $FA $5A $D5
    jr   jr_009_5596                              ; $5583: $18 $11

jr_009_5585:
    ld   a, [$D55A]                               ; $5585: $FA $5A $D5
    cp   $13                                      ; $5588: $FE $13
    jr   z, jr_009_5592                           ; $558A: $28 $06

    inc  a                                        ; $558C: $3C
    ld   [$D55A], a                               ; $558D: $EA $5A $D5
    jr   jr_009_5596                              ; $5590: $18 $04

jr_009_5592:
    xor  a                                        ; $5592: $AF
    ld   [$D55A], a                               ; $5593: $EA $5A $D5

jr_009_5596:
    ld   b, $00                                   ; $5596: $06 $00
    ld   c, a                                     ; $5598: $4F
    ld   hl, Data_009_5391                        ; $5599: $21 $91 $53
    add  hl, bc                                   ; $559C: $09
    ld   a, [$D553]                               ; $559D: $FA $53 $D5
    add  [hl]                                     ; $55A0: $86
    ld   [$D553], a                               ; $55A1: $EA $53 $D5
    ret                                           ; $55A4: $C9


    ld   a, $18                                   ; $55A5: $3E $18
    ld   [$D553], a                               ; $55A7: $EA $53 $D5
    ld   a, [$D550]                               ; $55AA: $FA $50 $D5
    and  $7F                                      ; $55AD: $E6 $7F
    cp   $05                                      ; $55AF: $FE $05
    jr   nz, jr_009_55B9                          ; $55B1: $20 $06

    ld   a, $30                                   ; $55B3: $3E $30
    ld   [$D552], a                               ; $55B5: $EA $52 $D5
    ret                                           ; $55B8: $C9


jr_009_55B9:
    cp   $06                                      ; $55B9: $FE $06
    jr   nz, jr_009_55C3                          ; $55BB: $20 $06

    ld   a, $38                                   ; $55BD: $3E $38
    ld   [$D552], a                               ; $55BF: $EA $52 $D5
    ret                                           ; $55C2: $C9


jr_009_55C3:
    cp   $07                                      ; $55C3: $FE $07
    jr   nz, jr_009_55CD                          ; $55C5: $20 $06

    ld   a, $40                                   ; $55C7: $3E $40
    ld   [$D552], a                               ; $55C9: $EA $52 $D5
    ret                                           ; $55CC: $C9


jr_009_55CD:
    cp   $08                                      ; $55CD: $FE $08
    jr   nz, jr_009_55D7                          ; $55CF: $20 $06

    ld   a, $48                                   ; $55D1: $3E $48
    ld   [$D552], a                               ; $55D3: $EA $52 $D5
    ret                                           ; $55D6: $C9


jr_009_55D7:
    cp   $09                                      ; $55D7: $FE $09
    jr   nz, jr_009_55E1                          ; $55D9: $20 $06

    ld   a, $50                                   ; $55DB: $3E $50
    ld   [$D552], a                               ; $55DD: $EA $52 $D5
    ret                                           ; $55E0: $C9


jr_009_55E1:
    cp   $0A                                      ; $55E1: $FE $0A
    jr   nz, jr_009_55EB                          ; $55E3: $20 $06

    ld   a, $58                                   ; $55E5: $3E $58
    ld   [$D552], a                               ; $55E7: $EA $52 $D5
    ret                                           ; $55EA: $C9


jr_009_55EB:
    ld   a, $60                                   ; $55EB: $3E $60
    ld   [$D552], a                               ; $55ED: $EA $52 $D5
    ret                                           ; $55F0: $C9


Jump_009_55F1:
    call Call_009_58B2                            ; $55F1: $CD $B2 $58
    call Call_009_5678                            ; $55F4: $CD $78 $56
    call Call_009_54FE                            ; $55F7: $CD $FE $54
    ret                                           ; $55FA: $C9


Jump_009_55FB:
    ld   a, [$D50E]                               ; $55FB: $FA $0E $D5
    and  a                                        ; $55FE: $A7
    jr   nz, jr_009_561D                          ; $55FF: $20 $1C

    ld   a, [$D671]                               ; $5601: $FA $71 $D6
    and  a                                        ; $5604: $A7
    jr   nz, jr_009_560D                          ; $5605: $20 $06

    ld   a, $01                                   ; $5607: $3E $01
    ld   [$D558], a                               ; $5609: $EA $58 $D5
    ret                                           ; $560C: $C9


jr_009_560D:
    cp   $01                                      ; $560D: $FE $01
    jr   nz, jr_009_5617                          ; $560F: $20 $06

    ld   a, $03                                   ; $5611: $3E $03
    ld   [$D558], a                               ; $5613: $EA $58 $D5
    ret                                           ; $5616: $C9


jr_009_5617:
    ld   a, $01                                   ; $5617: $3E $01
    ld   [$D558], a                               ; $5619: $EA $58 $D5
    ret                                           ; $561C: $C9


jr_009_561D:
    ldh  a, [$FF81]                               ; $561D: $F0 $81
    and  $30                                      ; $561F: $E6 $30
    jr   z, jr_009_564D                           ; $5621: $28 $2A

    ld   a, [$D671]                               ; $5623: $FA $71 $D6
    and  a                                        ; $5626: $A7
    jr   nz, jr_009_5634                          ; $5627: $20 $0B

    ld   a, $1B                                   ; $5629: $3E $1B
    ld   [$D552], a                               ; $562B: $EA $52 $D5
    xor  a                                        ; $562E: $AF
    ld   [$D558], a                               ; $562F: $EA $58 $D5
    jr   jr_009_564D                              ; $5632: $18 $19

jr_009_5634:
    cp   $01                                      ; $5634: $FE $01
    jr   nz, jr_009_5644                          ; $5636: $20 $0C

    ld   a, $43                                   ; $5638: $3E $43
    ld   [$D552], a                               ; $563A: $EA $52 $D5
    ld   a, $02                                   ; $563D: $3E $02
    ld   [$D558], a                               ; $563F: $EA $58 $D5
    jr   jr_009_564D                              ; $5642: $18 $09

jr_009_5644:
    ld   a, $73                                   ; $5644: $3E $73
    ld   [$D552], a                               ; $5646: $EA $52 $D5
    xor  a                                        ; $5649: $AF
    ld   [$D558], a                               ; $564A: $EA $58 $D5

jr_009_564D:
    ld   a, [$D559]                               ; $564D: $FA $59 $D5
    and  $0F                                      ; $5650: $E6 $0F
    ret  nz                                       ; $5652: $C0

    ld   a, [$D558]                               ; $5653: $FA $58 $D5
    xor  $01                                      ; $5656: $EE $01
    ld   [$D558], a                               ; $5658: $EA $58 $D5
    ret                                           ; $565B: $C9


Jump_009_565C:
    call Call_009_54FE                            ; $565C: $CD $FE $54
    call Call_009_56A1                            ; $565F: $CD $A1 $56
    call Call_009_58B2                            ; $5662: $CD $B2 $58
    ret                                           ; $5665: $C9


Jump_009_5666:
    call Call_009_56A1                            ; $5666: $CD $A1 $56
    ld   a, [$D559]                               ; $5669: $FA $59 $D5
    and  $0F                                      ; $566C: $E6 $0F
    ret  nz                                       ; $566E: $C0

    ld   a, [$D558]                               ; $566F: $FA $58 $D5
    xor  $01                                      ; $5672: $EE $01
    ld   [$D558], a                               ; $5674: $EA $58 $D5
    ret                                           ; $5677: $C9


Call_009_5678:
    ld   a, [$D671]                               ; $5678: $FA $71 $D6
    and  a                                        ; $567B: $A7
    jr   nz, jr_009_5688                          ; $567C: $20 $0A

    ld   a, $1B                                   ; $567E: $3E $1B
    ld   [$D552], a                               ; $5680: $EA $52 $D5
    xor  a                                        ; $5683: $AF
    ld   [$D558], a                               ; $5684: $EA $58 $D5
    ret                                           ; $5687: $C9


jr_009_5688:
    cp   $01                                      ; $5688: $FE $01
    jr   nz, jr_009_5697                          ; $568A: $20 $0B

    ld   a, $43                                   ; $568C: $3E $43
    ld   [$D552], a                               ; $568E: $EA $52 $D5
    ld   a, $02                                   ; $5691: $3E $02
    ld   [$D558], a                               ; $5693: $EA $58 $D5
    ret                                           ; $5696: $C9


jr_009_5697:
    ld   a, $73                                   ; $5697: $3E $73
    ld   [$D552], a                               ; $5699: $EA $52 $D5
    xor  a                                        ; $569C: $AF
    ld   [$D558], a                               ; $569D: $EA $58 $D5
    ret                                           ; $56A0: $C9


Call_009_56A1:
    ld   a, [$D672]                               ; $56A1: $FA $72 $D6
    and  a                                        ; $56A4: $A7
    jr   nz, jr_009_56B2                          ; $56A5: $20 $0B

    ld   a, $20                                   ; $56A7: $3E $20
    ld   [$D552], a                               ; $56A9: $EA $52 $D5
    ld   a, $50                                   ; $56AC: $3E $50
    ld   [$D553], a                               ; $56AE: $EA $53 $D5
    ret                                           ; $56B1: $C9


jr_009_56B2:
    cp   $01                                      ; $56B2: $FE $01
    jr   nz, jr_009_56C1                          ; $56B4: $20 $0B

    ld   a, $40                                   ; $56B6: $3E $40
    ld   [$D552], a                               ; $56B8: $EA $52 $D5
    ld   a, $50                                   ; $56BB: $3E $50
    ld   [$D553], a                               ; $56BD: $EA $53 $D5
    ret                                           ; $56C0: $C9


jr_009_56C1:
    cp   $02                                      ; $56C1: $FE $02
    jr   nz, jr_009_56D0                          ; $56C3: $20 $0B

    ld   a, $60                                   ; $56C5: $3E $60
    ld   [$D552], a                               ; $56C7: $EA $52 $D5
    ld   a, $50                                   ; $56CA: $3E $50
    ld   [$D553], a                               ; $56CC: $EA $53 $D5
    ret                                           ; $56CF: $C9


jr_009_56D0:
    cp   $03                                      ; $56D0: $FE $03
    jr   nz, jr_009_56DF                          ; $56D2: $20 $0B

    ld   a, $28                                   ; $56D4: $3E $28
    ld   [$D552], a                               ; $56D6: $EA $52 $D5
    ld   a, $70                                   ; $56D9: $3E $70
    ld   [$D553], a                               ; $56DB: $EA $53 $D5
    ret                                           ; $56DE: $C9


jr_009_56DF:
    cp   $04                                      ; $56DF: $FE $04
    jr   nz, jr_009_56EE                          ; $56E1: $20 $0B

    ld   a, $48                                   ; $56E3: $3E $48
    ld   [$D552], a                               ; $56E5: $EA $52 $D5
    ld   a, $70                                   ; $56E8: $3E $70
    ld   [$D553], a                               ; $56EA: $EA $53 $D5
    ret                                           ; $56ED: $C9


jr_009_56EE:
    ld   a, $68                                   ; $56EE: $3E $68
    ld   [$D552], a                               ; $56F0: $EA $52 $D5
    ld   a, $70                                   ; $56F3: $3E $70
    ld   [$D553], a                               ; $56F5: $EA $53 $D5
    ret                                           ; $56F8: $C9


Jump_009_56F9:
    call Call_009_58B2                            ; $56F9: $CD $B2 $58
    call Call_009_54FE                            ; $56FC: $CD $FE $54
    ret                                           ; $56FF: $C9


Jump_009_5700:
    ld   a, [$D68A]                               ; $5700: $FA $8A $D6
    and  $03                                      ; $5703: $E6 $03
    and  a                                        ; $5705: $A7
    jr   nz, jr_009_570F                          ; $5706: $20 $07

    ld   a, $10                                   ; $5708: $3E $10
    ld   [$D552], a                               ; $570A: $EA $52 $D5
    jr   jr_009_572A                              ; $570D: $18 $1B

jr_009_570F:
    cp   $01                                      ; $570F: $FE $01
    jr   nz, jr_009_571A                          ; $5711: $20 $07

    ld   a, $30                                   ; $5713: $3E $30
    ld   [$D552], a                               ; $5715: $EA $52 $D5
    jr   jr_009_572A                              ; $5718: $18 $10

jr_009_571A:
    cp   $02                                      ; $571A: $FE $02
    jr   nz, jr_009_5725                          ; $571C: $20 $07

    ld   a, $50                                   ; $571E: $3E $50
    ld   [$D552], a                               ; $5720: $EA $52 $D5
    jr   jr_009_572A                              ; $5723: $18 $05

jr_009_5725:
    ld   a, $70                                   ; $5725: $3E $70
    ld   [$D552], a                               ; $5727: $EA $52 $D5

jr_009_572A:
    ld   a, [$D68A]                               ; $572A: $FA $8A $D6
    cp   $04                                      ; $572D: $FE $04
    jr   nc, jr_009_5738                          ; $572F: $30 $07

    ld   a, $30                                   ; $5731: $3E $30
    ld   [$D553], a                               ; $5733: $EA $53 $D5
    jr   jr_009_5748                              ; $5736: $18 $10

jr_009_5738:
    cp   $08                                      ; $5738: $FE $08
    jr   nc, jr_009_5743                          ; $573A: $30 $07

    ld   a, $50                                   ; $573C: $3E $50
    ld   [$D553], a                               ; $573E: $EA $53 $D5
    jr   jr_009_5748                              ; $5741: $18 $05

jr_009_5743:
    ld   a, $70                                   ; $5743: $3E $70
    ld   [$D553], a                               ; $5745: $EA $53 $D5

jr_009_5748:
    ld   a, [$D77C]                               ; $5748: $FA $7C $D7
    and  a                                        ; $574B: $A7
    jr   z, jr_009_575D                           ; $574C: $28 $0F

    ld   a, [$D559]                               ; $574E: $FA $59 $D5
    and  $03                                      ; $5751: $E6 $03
    ret  nz                                       ; $5753: $C0

    ld   a, [$D558]                               ; $5754: $FA $58 $D5
    xor  $01                                      ; $5757: $EE $01
    ld   [$D558], a                               ; $5759: $EA $58 $D5
    ret                                           ; $575C: $C9


jr_009_575D:
    ld   a, [$D559]                               ; $575D: $FA $59 $D5
    and  $07                                      ; $5760: $E6 $07
    ret  nz                                       ; $5762: $C0

    ld   a, [$D558]                               ; $5763: $FA $58 $D5
    xor  $01                                      ; $5766: $EE $01
    ld   [$D558], a                               ; $5768: $EA $58 $D5
    ret                                           ; $576B: $C9


Jump_009_576C:
    ld   a, [$D555]                               ; $576C: $FA $55 $D5
    rst  $28                                      ; $576F: $EF
    dw   Jump_009_5774                            ; $5770
    dw   Jump_009_577B                            ; $5772

Jump_009_5774:
    call Call_009_58B2                            ; $5774: $CD $B2 $58
    call Call_009_54FE                            ; $5777: $CD $FE $54
    ret                                           ; $577A: $C9


Jump_009_577B:
    ld   a, [$D68E]                               ; $577B: $FA $8E $D6
    and  $03                                      ; $577E: $E6 $03
    and  a                                        ; $5780: $A7
    jr   nz, jr_009_578A                          ; $5781: $20 $07

    ld   a, $10                                   ; $5783: $3E $10
    ld   [$D552], a                               ; $5785: $EA $52 $D5
    jr   jr_009_57A5                              ; $5788: $18 $1B

jr_009_578A:
    cp   $01                                      ; $578A: $FE $01
    jr   nz, jr_009_5795                          ; $578C: $20 $07

    ld   a, $30                                   ; $578E: $3E $30
    ld   [$D552], a                               ; $5790: $EA $52 $D5
    jr   jr_009_57A5                              ; $5793: $18 $10

jr_009_5795:
    cp   $02                                      ; $5795: $FE $02
    jr   nz, jr_009_57A0                          ; $5797: $20 $07

    ld   a, $50                                   ; $5799: $3E $50
    ld   [$D552], a                               ; $579B: $EA $52 $D5
    jr   jr_009_57A5                              ; $579E: $18 $05

jr_009_57A0:
    ld   a, $70                                   ; $57A0: $3E $70
    ld   [$D552], a                               ; $57A2: $EA $52 $D5

jr_009_57A5:
    ld   a, [$D68E]                               ; $57A5: $FA $8E $D6
    cp   $04                                      ; $57A8: $FE $04
    jr   nc, jr_009_57B3                          ; $57AA: $30 $07

    ld   a, $30                                   ; $57AC: $3E $30
    ld   [$D553], a                               ; $57AE: $EA $53 $D5
    jr   jr_009_57C3                              ; $57B1: $18 $10

jr_009_57B3:
    cp   $08                                      ; $57B3: $FE $08
    jr   nc, jr_009_57BE                          ; $57B5: $30 $07

    ld   a, $50                                   ; $57B7: $3E $50
    ld   [$D553], a                               ; $57B9: $EA $53 $D5
    jr   jr_009_57C3                              ; $57BC: $18 $05

jr_009_57BE:
    ld   a, $70                                   ; $57BE: $3E $70
    ld   [$D553], a                               ; $57C0: $EA $53 $D5

jr_009_57C3:
    ld   a, [$D77D]                               ; $57C3: $FA $7D $D7
    and  a                                        ; $57C6: $A7
    jr   z, jr_009_57D8                           ; $57C7: $28 $0F

    ld   a, [$D559]                               ; $57C9: $FA $59 $D5
    and  $03                                      ; $57CC: $E6 $03
    ret  nz                                       ; $57CE: $C0

    ld   a, [$D558]                               ; $57CF: $FA $58 $D5
    xor  $01                                      ; $57D2: $EE $01
    ld   [$D558], a                               ; $57D4: $EA $58 $D5
    ret                                           ; $57D7: $C9


jr_009_57D8:
    ld   a, [$D559]                               ; $57D8: $FA $59 $D5
    and  $07                                      ; $57DB: $E6 $07
    ret  nz                                       ; $57DD: $C0

    ld   a, [$D558]                               ; $57DE: $FA $58 $D5
    xor  $01                                      ; $57E1: $EE $01
    ld   [$D558], a                               ; $57E3: $EA $58 $D5
    ret                                           ; $57E6: $C9


Jump_009_57E7:
    call Call_009_58B2                            ; $57E7: $CD $B2 $58
    call Call_009_54FE                            ; $57EA: $CD $FE $54
    ret                                           ; $57ED: $C9


Jump_009_57EE:
    ld   a, [$D760]                               ; $57EE: $FA $60 $D7
    ld   [$D552], a                               ; $57F1: $EA $52 $D5
    ld   a, [$D761]                               ; $57F4: $FA $61 $D7
    ld   [$D553], a                               ; $57F7: $EA $53 $D5
    ld   a, [$D559]                               ; $57FA: $FA $59 $D5
    and  $07                                      ; $57FD: $E6 $07
    ret  nz                                       ; $57FF: $C0

    ld   a, [$D558]                               ; $5800: $FA $58 $D5
    xor  $01                                      ; $5803: $EE $01
    ld   [$D558], a                               ; $5805: $EA $58 $D5
    ret                                           ; $5808: $C9


Jump_009_5809:
    call Call_009_58B2                            ; $5809: $CD $B2 $58
    call Call_009_54FE                            ; $580C: $CD $FE $54
    ld   a, $38                                   ; $580F: $3E $38
    ld   [$D552], a                               ; $5811: $EA $52 $D5
    ld   a, $60                                   ; $5814: $3E $60
    ld   [$D553], a                               ; $5816: $EA $53 $D5
    ret                                           ; $5819: $C9


Jump_009_581A:
    ld   a, [$D559]                               ; $581A: $FA $59 $D5
    cp   $30                                      ; $581D: $FE $30
    ret  nz                                       ; $581F: $C0

    call Call_009_586C                            ; $5820: $CD $6C $58
    ret                                           ; $5823: $C9


Jump_009_5824:
    call Call_009_58B2                            ; $5824: $CD $B2 $58
    call Call_009_54FE                            ; $5827: $CD $FE $54
    ret                                           ; $582A: $C9


Jump_009_582B:
    ld   a, [$D662]                               ; $582B: $FA $62 $D6
    cp   $03                                      ; $582E: $FE $03
    jr   z, jr_009_5847                           ; $5830: $28 $15

    ld   a, [$D762]                               ; $5832: $FA $62 $D7
    cp   $07                                      ; $5835: $FE $07
    jr   nz, jr_009_5850                          ; $5837: $20 $17

    ld   a, [$D760]                               ; $5839: $FA $60 $D7
    cp   $88                                      ; $583C: $FE $88
    jr   nz, jr_009_5850                          ; $583E: $20 $10

    ld   a, [$D761]                               ; $5840: $FA $61 $D7
    cp   $80                                      ; $5843: $FE $80
    jr   nz, jr_009_5850                          ; $5845: $20 $09

jr_009_5847:
    ld   a, [$D550]                               ; $5847: $FA $50 $D5
    and  $7F                                      ; $584A: $E6 $7F
    ld   [$D550], a                               ; $584C: $EA $50 $D5
    ret                                           ; $584F: $C9


jr_009_5850:
    ld   a, [$D762]                               ; $5850: $FA $62 $D7
    rlca                                          ; $5853: $07
    rlca                                          ; $5854: $07
    rlca                                          ; $5855: $07
    ld   b, a                                     ; $5856: $47
    ld   a, $30                                   ; $5857: $3E $30
    add  b                                        ; $5859: $80
    ld   [$D552], a                               ; $585A: $EA $52 $D5
    ld   a, [$D559]                               ; $585D: $FA $59 $D5
    and  $07                                      ; $5860: $E6 $07
    ret  nz                                       ; $5862: $C0

    ld   a, [$D550]                               ; $5863: $FA $50 $D5
    xor  $80                                      ; $5866: $EE $80
    ld   [$D550], a                               ; $5868: $EA $50 $D5
    ret                                           ; $586B: $C9


Call_009_586C:
    xor  a                                        ; $586C: $AF
    ld   [$D550], a                               ; $586D: $EA $50 $D5
    ld   [$D551], a                               ; $5870: $EA $51 $D5
    ld   [$D552], a                               ; $5873: $EA $52 $D5
    ld   [$D553], a                               ; $5876: $EA $53 $D5
    ld   [$D554], a                               ; $5879: $EA $54 $D5
    ld   [$D555], a                               ; $587C: $EA $55 $D5
    ld   [$D556], a                               ; $587F: $EA $56 $D5
    ld   [$D557], a                               ; $5882: $EA $57 $D5
    ld   [$D558], a                               ; $5885: $EA $58 $D5
    ld   [$D559], a                               ; $5888: $EA $59 $D5
    ld   [$D55A], a                               ; $588B: $EA $5A $D5
    ld   [$D55B], a                               ; $588E: $EA $5B $D5
    ld   [$D55C], a                               ; $5891: $EA $5C $D5
    ld   [$D55D], a                               ; $5894: $EA $5D $D5
    ld   [$D55E], a                               ; $5897: $EA $5E $D5
    ld   [$D55F], a                               ; $589A: $EA $5F $D5
    ld   a, [$D662]                               ; $589D: $FA $62 $D6
    dec  a                                        ; $58A0: $3D
    ld   [$D662], a                               ; $58A1: $EA $62 $D6
    ld   a, [$D666]                               ; $58A4: $FA $66 $D6
    xor  $FF                                      ; $58A7: $EE $FF
    ld   b, a                                     ; $58A9: $47
    ld   a, [$D664]                               ; $58AA: $FA $64 $D6
    and  b                                        ; $58AD: $A0
    ld   [$D664], a                               ; $58AE: $EA $64 $D6
    ret                                           ; $58B1: $C9


Call_009_58B2:
    ld   a, [$D550]                               ; $58B2: $FA $50 $D5
    or   $80                                      ; $58B5: $F6 $80
    ld   [$D550], a                               ; $58B7: $EA $50 $D5
    ret                                           ; $58BA: $C9


Jump_009_58BB:
    call Call_009_58B2                            ; $58BB: $CD $B2 $58
    call Call_009_54FE                            ; $58BE: $CD $FE $54
    call Call_009_531D                            ; $58C1: $CD $1D $53
    ret                                           ; $58C4: $C9


Jump_009_58C5:
    call Call_009_53AD                            ; $58C5: $CD $AD $53
    call Call_009_531D                            ; $58C8: $CD $1D $53
    ret                                           ; $58CB: $C9


Jump_009_58CC:
    call Call_009_53B6                            ; $58CC: $CD $B6 $53
    call Call_009_54FE                            ; $58CF: $CD $FE $54
    xor  a                                        ; $58D2: $AF
    ld   [$D559], a                               ; $58D3: $EA $59 $D5
    ld   [$D55A], a                               ; $58D6: $EA $5A $D5
    ret                                           ; $58D9: $C9


Jump_009_58DA:
    call Call_009_53E3                            ; $58DA: $CD $E3 $53
    ld   a, $04                                   ; $58DD: $3E $04
    ld   [$D55D], a                               ; $58DF: $EA $5D $D5
    ret                                           ; $58E2: $C9


Jump_009_58E3:
    call Call_009_54E4                            ; $58E3: $CD $E4 $54
    ret                                           ; $58E6: $C9


Jump_009_58E7:
    call Call_009_5407                            ; $58E7: $CD $07 $54
    ret                                           ; $58EA: $C9


Jump_009_58EB:
    call Call_009_5424                            ; $58EB: $CD $24 $54
    ret                                           ; $58EE: $C9


Jump_009_58EF:
    call Call_009_5449                            ; $58EF: $CD $49 $54
    ret                                           ; $58F2: $C9


Jump_009_58F3:
    ret                                           ; $58F3: $C9


Jump_009_58F4:
    call Call_009_58B2                            ; $58F4: $CD $B2 $58
    call Call_009_54FE                            ; $58F7: $CD $FE $54
    call Call_009_531D                            ; $58FA: $CD $1D $53
    ret                                           ; $58FD: $C9


Jump_009_58FE:
    call Call_009_53AD                            ; $58FE: $CD $AD $53
    call Call_009_531D                            ; $5901: $CD $1D $53
    ret                                           ; $5904: $C9


Jump_009_5905:
    call Call_009_53B6                            ; $5905: $CD $B6 $53
    call Call_009_54FE                            ; $5908: $CD $FE $54
    xor  a                                        ; $590B: $AF
    ld   [$D559], a                               ; $590C: $EA $59 $D5
    ld   [$D55A], a                               ; $590F: $EA $5A $D5
    ret                                           ; $5912: $C9


Jump_009_5913:
    call Call_009_53E3                            ; $5913: $CD $E3 $53
    ld   a, $00                                   ; $5916: $3E $00
    ld   [$D55D], a                               ; $5918: $EA $5D $D5
    ret                                           ; $591B: $C9


Jump_009_591C:
    call Call_009_54E4                            ; $591C: $CD $E4 $54
    ret                                           ; $591F: $C9


Jump_009_5920:
    call Call_009_5407                            ; $5920: $CD $07 $54
    ret                                           ; $5923: $C9


Jump_009_5924:
    call Call_009_5424                            ; $5924: $CD $24 $54
    ret                                           ; $5927: $C9


Jump_009_5928:
    call Call_009_5449                            ; $5928: $CD $49 $54
    ret                                           ; $592B: $C9


Jump_009_592C:
    call Call_009_54FE                            ; $592C: $CD $FE $54
    ret                                           ; $592F: $C9


Jump_009_5930:
    ret                                           ; $5930: $C9


Jump_009_5931:
    call Call_009_58B2                            ; $5931: $CD $B2 $58
    call Call_009_54FE                            ; $5934: $CD $FE $54
    call Call_009_531D                            ; $5937: $CD $1D $53
    ret                                           ; $593A: $C9


Jump_009_593B:
    call Call_009_53AD                            ; $593B: $CD $AD $53
    call Call_009_531D                            ; $593E: $CD $1D $53
    ret                                           ; $5941: $C9


Jump_009_5942:
    call Call_009_53B6                            ; $5942: $CD $B6 $53
    call Call_009_54FE                            ; $5945: $CD $FE $54
    xor  a                                        ; $5948: $AF
    ld   [$D559], a                               ; $5949: $EA $59 $D5
    ld   [$D55A], a                               ; $594C: $EA $5A $D5
    ret                                           ; $594F: $C9


Jump_009_5950:
    call Call_009_53E3                            ; $5950: $CD $E3 $53
    ld   a, $FC                                   ; $5953: $3E $FC
    ld   [$D55D], a                               ; $5955: $EA $5D $D5
    ret                                           ; $5958: $C9


Jump_009_5959:
    call Call_009_54E4                            ; $5959: $CD $E4 $54
    ret                                           ; $595C: $C9


Jump_009_595D:
    call Call_009_5407                            ; $595D: $CD $07 $54
    ret                                           ; $5960: $C9


Jump_009_5961:
    call Call_009_5424                            ; $5961: $CD $24 $54
    ret                                           ; $5964: $C9


Jump_009_5965:
    call Call_009_5449                            ; $5965: $CD $49 $54
    ret                                           ; $5968: $C9


Jump_009_5969:
    ld   a, $13                                   ; $5969: $3E $13
    ld   [$D501], a                               ; $596B: $EA $01 $D5
    call Call_009_54FE                            ; $596E: $CD $FE $54
    ret                                           ; $5971: $C9


Jump_009_5972:
    ret                                           ; $5972: $C9


Jump_009_5973:
    call Call_009_58B2                            ; $5973: $CD $B2 $58
    call Call_009_54FE                            ; $5976: $CD $FE $54
    ret                                           ; $5979: $C9


Jump_009_597A:
    call Call_009_5506                            ; $597A: $CD $06 $55
    ret                                           ; $597D: $C9


Jump_009_597E:
    call Call_009_58B2                            ; $597E: $CD $B2 $58
    call Call_009_54FE                            ; $5981: $CD $FE $54
    ret                                           ; $5984: $C9


Jump_009_5985:
    call Call_009_5506                            ; $5985: $CD $06 $55
    ret                                           ; $5988: $C9


Jump_009_5989:
    call Call_009_58B2                            ; $5989: $CD $B2 $58
    call Call_009_54FE                            ; $598C: $CD $FE $54
    ret                                           ; $598F: $C9


Jump_009_5990:
    call Call_009_5506                            ; $5990: $CD $06 $55
    ret                                           ; $5993: $C9


Jump_009_5994:
    call Call_009_58B2                            ; $5994: $CD $B2 $58
    call Call_009_53A5                            ; $5997: $CD $A5 $53
    call Call_009_54FE                            ; $599A: $CD $FE $54
    ret                                           ; $599D: $C9


Jump_009_599E:
    call Call_009_53E3                            ; $599E: $CD $E3 $53
    ret                                           ; $59A1: $C9


Jump_009_59A2:
    call Call_009_54E4                            ; $59A2: $CD $E4 $54
    ret                                           ; $59A5: $C9


Jump_009_59A6:
    call Call_009_5407                            ; $59A6: $CD $07 $54
    ret                                           ; $59A9: $C9


Jump_009_59AA:
    call Call_009_5424                            ; $59AA: $CD $24 $54
    ret                                           ; $59AD: $C9


Jump_009_59AE:
    call Call_009_5468                            ; $59AE: $CD $68 $54
    ret                                           ; $59B1: $C9


Jump_009_59B2:
    ret                                           ; $59B2: $C9


Jump_009_59B3:
    call Call_009_58B2                            ; $59B3: $CD $B2 $58
    call Call_009_53A5                            ; $59B6: $CD $A5 $53
    call Call_009_54FE                            ; $59B9: $CD $FE $54
    ret                                           ; $59BC: $C9


Jump_009_59BD:
    call Call_009_53E3                            ; $59BD: $CD $E3 $53
    ret                                           ; $59C0: $C9


Jump_009_59C1:
    call Call_009_54E4                            ; $59C1: $CD $E4 $54
    ret                                           ; $59C4: $C9


Jump_009_59C5:
    call Call_009_5407                            ; $59C5: $CD $07 $54
    ret                                           ; $59C8: $C9


Jump_009_59C9:
    call Call_009_5424                            ; $59C9: $CD $24 $54
    ret                                           ; $59CC: $C9


Jump_009_59CD:
    call Call_009_5468                            ; $59CD: $CD $68 $54
    ret                                           ; $59D0: $C9


Jump_009_59D1:
    ret                                           ; $59D1: $C9


Jump_009_59D2:
    call Call_009_58B2                            ; $59D2: $CD $B2 $58
    call Call_009_53A5                            ; $59D5: $CD $A5 $53
    call Call_009_54FE                            ; $59D8: $CD $FE $54
    ret                                           ; $59DB: $C9


Jump_009_59DC:
    call Call_009_53E3                            ; $59DC: $CD $E3 $53
    ret                                           ; $59DF: $C9


Jump_009_59E0:
    call Call_009_54E4                            ; $59E0: $CD $E4 $54
    ret                                           ; $59E3: $C9


Jump_009_59E4:
    call Call_009_5407                            ; $59E4: $CD $07 $54
    ret                                           ; $59E7: $C9


Jump_009_59E8:
    call Call_009_5424                            ; $59E8: $CD $24 $54
    ret                                           ; $59EB: $C9


Jump_009_59EC:
    call Call_009_5468                            ; $59EC: $CD $68 $54
    ret                                           ; $59EF: $C9


Jump_009_59F0:
    ld   a, [$D501]                               ; $59F0: $FA $01 $D5
    inc  a                                        ; $59F3: $3C
    ld   [$D501], a                               ; $59F4: $EA $01 $D5
    ret                                           ; $59F7: $C9


Jump_009_59F8:
    call Call_009_54FE                            ; $59F8: $CD $FE $54
    call Call_009_58B2                            ; $59FB: $CD $B2 $58
    call Call_009_554E                            ; $59FE: $CD $4E $55
    ret                                           ; $5A01: $C9


Jump_009_5A02:
    call Call_009_554E                            ; $5A02: $CD $4E $55
    ret                                           ; $5A05: $C9


Jump_009_5A06:
    ret                                           ; $5A06: $C9


Jump_009_5A07:
    call Call_009_54FE                            ; $5A07: $CD $FE $54
    call Call_009_58B2                            ; $5A0A: $CD $B2 $58
    call Call_009_554E                            ; $5A0D: $CD $4E $55
    ret                                           ; $5A10: $C9


Jump_009_5A11:
    call Call_009_554E                            ; $5A11: $CD $4E $55
    ret                                           ; $5A14: $C9


Jump_009_5A15:
    ret                                           ; $5A15: $C9


Jump_009_5A16:
    call Call_009_54FE                            ; $5A16: $CD $FE $54
    call Call_009_58B2                            ; $5A19: $CD $B2 $58
    call Call_009_554E                            ; $5A1C: $CD $4E $55
    ret                                           ; $5A1F: $C9


Jump_009_5A20:
    call Call_009_554E                            ; $5A20: $CD $4E $55
    ret                                           ; $5A23: $C9


Jump_009_5A24:
    ret                                           ; $5A24: $C9


Jump_009_5A25:
    call Call_009_54FE                            ; $5A25: $CD $FE $54
    call Call_009_58B2                            ; $5A28: $CD $B2 $58
    ret                                           ; $5A2B: $C9


Jump_009_5A2C:
    ld   a, [$D559]                               ; $5A2C: $FA $59 $D5
    cp   $30                                      ; $5A2F: $FE $30
    jr   z, jr_009_5A3F                           ; $5A31: $28 $0C

    and  $0F                                      ; $5A33: $E6 $0F
    ret  nz                                       ; $5A35: $C0

    ld   a, [$D558]                               ; $5A36: $FA $58 $D5
    xor  $01                                      ; $5A39: $EE $01
    ld   [$D558], a                               ; $5A3B: $EA $58 $D5
    ret                                           ; $5A3E: $C9


jr_009_5A3F:
    call Call_009_54FE                            ; $5A3F: $CD $FE $54
    ret                                           ; $5A42: $C9


Jump_009_5A43:
    call Call_009_586C                            ; $5A43: $CD $6C $58
    ret                                           ; $5A46: $C9


Jump_009_5A47:
    ret                                           ; $5A47: $C9


Jump_009_5A48:
    call Call_009_54FE                            ; $5A48: $CD $FE $54
    call Call_009_58B2                            ; $5A4B: $CD $B2 $58
    ret                                           ; $5A4E: $C9


Jump_009_5A4F:
    ld   a, [$CF61]                               ; $5A4F: $FA $61 $CF
    rlca                                          ; $5A52: $07
    rlca                                          ; $5A53: $07
    rlca                                          ; $5A54: $07
    or   $40                                      ; $5A55: $F6 $40
    ld   [$D552], a                               ; $5A57: $EA $52 $D5
    ld   a, [$D559]                               ; $5A5A: $FA $59 $D5
    and  $0F                                      ; $5A5D: $E6 $0F
    ret  nz                                       ; $5A5F: $C0

    ld   a, [$CF60]                               ; $5A60: $FA $60 $CF
    dec  a                                        ; $5A63: $3D
    ld   b, $00                                   ; $5A64: $06 $00
    ld   c, a                                     ; $5A66: $4F
    ld   hl, $D6F0                                ; $5A67: $21 $F0 $D6
    add  hl, bc                                   ; $5A6A: $09
    ld   a, [hl+]                                 ; $5A6B: $2A
    add  [hl]                                     ; $5A6C: $86
    ld   d, a                                     ; $5A6D: $57
    ld   a, [$CF61]                               ; $5A6E: $FA $61 $CF
    sub  d                                        ; $5A71: $92
    jr   c, jr_009_5A7A                           ; $5A72: $38 $06

    xor  a                                        ; $5A74: $AF
    ld   [$D558], a                               ; $5A75: $EA $58 $D5
    jr   jr_009_5A7F                              ; $5A78: $18 $05

jr_009_5A7A:
    ld   a, $01                                   ; $5A7A: $3E $01
    ld   [$D558], a                               ; $5A7C: $EA $58 $D5

jr_009_5A7F:
    ld   a, [$D550]                               ; $5A7F: $FA $50 $D5
    xor  $80                                      ; $5A82: $EE $80
    ld   [$D550], a                               ; $5A84: $EA $50 $D5
    ret                                           ; $5A87: $C9


Jump_009_5A88:
    ret                                           ; $5A88: $C9


Jump_009_5A89:
    call Call_009_5AAC                            ; $5A89: $CD $AC $5A
    call Call_009_54FE                            ; $5A8C: $CD $FE $54
    call Call_009_58B2                            ; $5A8F: $CD $B2 $58
    ret                                           ; $5A92: $C9


Jump_009_5A93:
    ldh  a, [$FF81]                               ; $5A93: $F0 $81
    and  a                                        ; $5A95: $A7
    jr   z, jr_009_5A9C                           ; $5A96: $28 $04

    call Call_009_5AAC                            ; $5A98: $CD $AC $5A
    ret                                           ; $5A9B: $C9


jr_009_5A9C:
    ld   a, [$D559]                               ; $5A9C: $FA $59 $D5
    and  $0F                                      ; $5A9F: $E6 $0F
    ret  nz                                       ; $5AA1: $C0

    ld   a, [$D558]                               ; $5AA2: $FA $58 $D5
    xor  $01                                      ; $5AA5: $EE $01
    ld   [$D558], a                               ; $5AA7: $EA $58 $D5
    ret                                           ; $5AAA: $C9


Jump_009_5AAB:
    ret                                           ; $5AAB: $C9


Call_009_5AAC:
    ld   a, [$CF50]                               ; $5AAC: $FA $50 $CF
    and  a                                        ; $5AAF: $A7
    jr   nz, jr_009_5ABC                          ; $5AB0: $20 $0A

    ld   a, $1B                                   ; $5AB2: $3E $1B
    ld   [$D552], a                               ; $5AB4: $EA $52 $D5
    xor  a                                        ; $5AB7: $AF
    ld   [$D558], a                               ; $5AB8: $EA $58 $D5
    ret                                           ; $5ABB: $C9


jr_009_5ABC:
    cp   $01                                      ; $5ABC: $FE $01
    jr   nz, jr_009_5ACB                          ; $5ABE: $20 $0B

    ld   a, $43                                   ; $5AC0: $3E $43
    ld   [$D552], a                               ; $5AC2: $EA $52 $D5
    ld   a, $02                                   ; $5AC5: $3E $02
    ld   [$D558], a                               ; $5AC7: $EA $58 $D5
    ret                                           ; $5ACA: $C9


jr_009_5ACB:
    ld   a, $73                                   ; $5ACB: $3E $73
    ld   [$D552], a                               ; $5ACD: $EA $52 $D5
    xor  a                                        ; $5AD0: $AF
    ld   [$D558], a                               ; $5AD1: $EA $58 $D5
    ret                                           ; $5AD4: $C9


Jump_009_5AD5:
    call Call_009_54FE                            ; $5AD5: $CD $FE $54
    call Call_009_58B2                            ; $5AD8: $CD $B2 $58
    ret                                           ; $5ADB: $C9


Jump_009_5ADC:
    ld   a, $38                                   ; $5ADC: $3E $38
    ld   [$D553], a                               ; $5ADE: $EA $53 $D5
    call Call_009_5365                            ; $5AE1: $CD $65 $53
    ret                                           ; $5AE4: $C9


Jump_009_5AE5:
    ret                                           ; $5AE5: $C9


Jump_009_5AE6:
    call Call_009_54FE                            ; $5AE6: $CD $FE $54
    call Call_009_58B2                            ; $5AE9: $CD $B2 $58
    ret                                           ; $5AEC: $C9


Jump_009_5AED:
    ld   a, $38                                   ; $5AED: $3E $38
    ld   [$D553], a                               ; $5AEF: $EA $53 $D5
    call Call_009_5365                            ; $5AF2: $CD $65 $53
    ret                                           ; $5AF5: $C9


Jump_009_5AF6:
    ret                                           ; $5AF6: $C9


Jump_009_5AF7:
    call Call_009_54FE                            ; $5AF7: $CD $FE $54
    call Call_009_58B2                            ; $5AFA: $CD $B2 $58
    ret                                           ; $5AFD: $C9


Jump_009_5AFE:
    ld   a, $38                                   ; $5AFE: $3E $38
    ld   [$D553], a                               ; $5B00: $EA $53 $D5
    call Call_009_5365                            ; $5B03: $CD $65 $53
    ret                                           ; $5B06: $C9


Jump_009_5B07:
    ret                                           ; $5B07: $C9


Jump_009_5B08:
    call Call_009_54FE                            ; $5B08: $CD $FE $54
    call Call_009_58B2                            ; $5B0B: $CD $B2 $58
    ret                                           ; $5B0E: $C9


Jump_009_5B0F:
    ld   a, $38                                   ; $5B0F: $3E $38
    ld   [$D553], a                               ; $5B11: $EA $53 $D5
    call Call_009_5365                            ; $5B14: $CD $65 $53
    ret                                           ; $5B17: $C9


Jump_009_5B18:
    ret                                           ; $5B18: $C9


Jump_009_5B19:
    call Call_009_54FE                            ; $5B19: $CD $FE $54
    call Call_009_58B2                            ; $5B1C: $CD $B2 $58
    ret                                           ; $5B1F: $C9


Jump_009_5B20:
    ld   a, $38                                   ; $5B20: $3E $38
    ld   [$D553], a                               ; $5B22: $EA $53 $D5
    call Call_009_5365                            ; $5B25: $CD $65 $53
    ret                                           ; $5B28: $C9


Jump_009_5B29:
    ret                                           ; $5B29: $C9


Jump_009_5B2A:
    call Call_009_54FE                            ; $5B2A: $CD $FE $54
    call Call_009_58B2                            ; $5B2D: $CD $B2 $58
    ret                                           ; $5B30: $C9


Jump_009_5B31:
    ld   a, $38                                   ; $5B31: $3E $38
    ld   [$D553], a                               ; $5B33: $EA $53 $D5
    call Call_009_5365                            ; $5B36: $CD $65 $53
    ret                                           ; $5B39: $C9


Jump_009_5B3A:
    ret                                           ; $5B3A: $C9


Jump_009_5B3B:
    call Call_009_54FE                            ; $5B3B: $CD $FE $54
    call Call_009_58B2                            ; $5B3E: $CD $B2 $58
    ret                                           ; $5B41: $C9


Jump_009_5B42:
    ld   a, $38                                   ; $5B42: $3E $38
    ld   [$D553], a                               ; $5B44: $EA $53 $D5
    call Call_009_5365                            ; $5B47: $CD $65 $53
    ret                                           ; $5B4A: $C9


Jump_009_5B4B:
    ret                                           ; $5B4B: $C9


Jump_009_5B4C:
    call Call_009_54FE                            ; $5B4C: $CD $FE $54
    call Call_009_58B2                            ; $5B4F: $CD $B2 $58
    ret                                           ; $5B52: $C9


Jump_009_5B53:
    ld   a, $38                                   ; $5B53: $3E $38
    ld   [$D553], a                               ; $5B55: $EA $53 $D5
    call Call_009_5365                            ; $5B58: $CD $65 $53
    ret                                           ; $5B5B: $C9


Jump_009_5B5C:
    ret                                           ; $5B5C: $C9


Jump_009_5B5D:
    call Call_009_54FE                            ; $5B5D: $CD $FE $54
    call Call_009_58B2                            ; $5B60: $CD $B2 $58
    ret                                           ; $5B63: $C9


Jump_009_5B64:
    ld   a, $38                                   ; $5B64: $3E $38
    ld   [$D553], a                               ; $5B66: $EA $53 $D5
    call Call_009_5365                            ; $5B69: $CD $65 $53
    ret                                           ; $5B6C: $C9


Jump_009_5B6D:
    ret                                           ; $5B6D: $C9


Jump_009_5B6E:
    call Call_009_54FE                            ; $5B6E: $CD $FE $54
    call Call_009_58B2                            ; $5B71: $CD $B2 $58
    ret                                           ; $5B74: $C9


Jump_009_5B75:
    ret                                           ; $5B75: $C9


Jump_009_5B76:
    call Call_009_54FE                            ; $5B76: $CD $FE $54
    call Call_009_58B2                            ; $5B79: $CD $B2 $58
    ret                                           ; $5B7C: $C9


Jump_009_5B7D:
    ld   a, [$CF42]                               ; $5B7D: $FA $42 $CF
    rlca                                          ; $5B80: $07
    rlca                                          ; $5B81: $07
    rlca                                          ; $5B82: $07
    add  $30                                      ; $5B83: $C6 $30
    ld   [$D552], a                               ; $5B85: $EA $52 $D5
    ld   a, [$D559]                               ; $5B88: $FA $59 $D5
    and  $0F                                      ; $5B8B: $E6 $0F
    ret  nz                                       ; $5B8D: $C0

    ld   a, [$CF41]                               ; $5B8E: $FA $41 $CF
    dec  a                                        ; $5B91: $3D
    ld   b, $00                                   ; $5B92: $06 $00
    ld   c, a                                     ; $5B94: $4F
    ld   hl, $D6E8                                ; $5B95: $21 $E8 $D6
    add  hl, bc                                   ; $5B98: $09
    ld   a, [hl+]                                 ; $5B99: $2A
    add  [hl]                                     ; $5B9A: $86
    ld   d, a                                     ; $5B9B: $57
    ld   a, [$CF42]                               ; $5B9C: $FA $42 $CF
    sub  d                                        ; $5B9F: $92
    jr   c, jr_009_5BA8                           ; $5BA0: $38 $06

    xor  a                                        ; $5BA2: $AF
    ld   [$D558], a                               ; $5BA3: $EA $58 $D5
    jr   jr_009_5BAD                              ; $5BA6: $18 $05

jr_009_5BA8:
    ld   a, $01                                   ; $5BA8: $3E $01
    ld   [$D558], a                               ; $5BAA: $EA $58 $D5

jr_009_5BAD:
    ld   a, [$D550]                               ; $5BAD: $FA $50 $D5
    xor  $80                                      ; $5BB0: $EE $80
    ld   [$D550], a                               ; $5BB2: $EA $50 $D5
    ret                                           ; $5BB5: $C9


Jump_009_5BB6:
    ret                                           ; $5BB6: $C9

; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_5BB7, "gfx/rle/text_09_5BB7.bin", $01D8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_5D8F, "gfx/rle/text_09_5D8F.bin", $00B8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_5E47, "gfx/rle/text_09_5E47.bin", $00E0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_5F27, "gfx/rle/text_09_5F27.bin", $0198, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_60BF, "gfx/rle/text_09_60BF.bin", $00E8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_61A7, "gfx/rle/text_09_61A7.bin", $00A0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6247, "gfx/rle/text_09_6247.bin", $0038, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_627F, "gfx/rle/text_09_627F.bin", $00A0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_631F, "gfx/rle/text_09_631F.bin", $00E0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_63FF, "gfx/rle/text_09_63FF.bin", $00B8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_64B7, "gfx/rle/text_09_64B7.bin", $01C8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_667F, "gfx/rle/text_09_667F.bin", $00F8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6777, "gfx/rle/text_09_6777.bin", $00A0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6817, "gfx/rle/text_09_6817.bin", $01E8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_69FF, "gfx/rle/text_09_69FF.bin", $0148, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6B47, "gfx/rle/text_09_6B47.bin", $00E0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6C27, "gfx/rle/text_09_6C27.bin", $00E0, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6D07, "gfx/rle/text_09_6D07.bin", $00E8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6DEF, "gfx/rle/text_09_6DEF.bin", $00C8, $09


; Pre-rendered 1bpp text, from text/dialogue.txt
    asset Text_09_6EB7, "gfx/rle/text_09_6EB7.bin", $01B8, $09

; $F91 bytes of free space start at $706F.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

