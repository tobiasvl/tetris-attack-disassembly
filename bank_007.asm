; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $007", ROMX[$4000], BANK[$7]

Call_007_4000:
Jump_007_4000:
    ld   a, $FF                                   ; $4000: $3E $FF
    ldh  [rNR51], a                               ; $4002: $E0 $25
    ld   a, $03                                   ; $4004: $3E $03
    ld   [$D355], a                               ; $4006: $EA $55 $D3
    xor  a                                        ; $4009: $AF
    ld   [$D369], a                               ; $400A: $EA $69 $D3

Call_007_400D:
    xor  a                                        ; $400D: $AF
    ld   [$D371], a                               ; $400E: $EA $71 $D3
    ld   [$D379], a                               ; $4011: $EA $79 $D3
    ld   [$D35D], a                               ; $4014: $EA $5D $D3
    ld   [$D35E], a                               ; $4017: $EA $5E $D3
    ld   [$D38C], a                               ; $401A: $EA $8C $D3
    ld   [$D38D], a                               ; $401D: $EA $8D $D3
    xor  a                                        ; $4020: $AF
    ld   [$D31F], a                               ; $4021: $EA $1F $D3
    xor  a                                        ; $4024: $AF
    ldh  [rNR10], a                               ; $4025: $E0 $10
    ld   a, $08                                   ; $4027: $3E $08
    ldh  [rNR12], a                               ; $4029: $E0 $12
    ld   a, $80                                   ; $402B: $3E $80
    ldh  [rNR14], a                               ; $402D: $E0 $14
    ld   a, $08                                   ; $402F: $3E $08
    ldh  [rNR22], a                               ; $4031: $E0 $17
    ld   a, $80                                   ; $4033: $3E $80
    ldh  [rNR24], a                               ; $4035: $E0 $19
    xor  a                                        ; $4037: $AF
    ld   [$D32F], a                               ; $4038: $EA $2F $D3
    xor  a                                        ; $403B: $AF
    ldh  [rNR30], a                               ; $403C: $E0 $1A
    ldh  [rNR31], a                               ; $403E: $E0 $1B
    ld   [$D33F], a                               ; $4040: $EA $3F $D3
    ld   a, $80                                   ; $4043: $3E $80
    ldh  [rNR34], a                               ; $4045: $E0 $1E
    xor  a                                        ; $4047: $AF
    ld   [$D34F], a                               ; $4048: $EA $4F $D3
    ld   a, $08                                   ; $404B: $3E $08
    ldh  [rNR42], a                               ; $404D: $E0 $21
    ld   a, $80                                   ; $404F: $3E $80
    ldh  [rNR44], a                               ; $4051: $E0 $23
    ret                                           ; $4053: $C9


Call_007_4054:
    xor  a                                        ; $4054: $AF
    ldh  [rNR10], a                               ; $4055: $E0 $10
    ld   a, $08                                   ; $4057: $3E $08
    ldh  [rNR12], a                               ; $4059: $E0 $12
    ld   a, $80                                   ; $405B: $3E $80
    ldh  [rNR14], a                               ; $405D: $E0 $14
    ld   a, $08                                   ; $405F: $3E $08
    ldh  [rNR22], a                               ; $4061: $E0 $17
    ld   a, $80                                   ; $4063: $3E $80
    ldh  [rNR24], a                               ; $4065: $E0 $19
    xor  a                                        ; $4067: $AF
    ldh  [rNR30], a                               ; $4068: $E0 $1A
    ld   a, $08                                   ; $406A: $3E $08
    ldh  [rNR42], a                               ; $406C: $E0 $21
    ld   a, $80                                   ; $406E: $3E $80
    ldh  [rNR44], a                               ; $4070: $E0 $23
    ret                                           ; $4072: $C9


Call_007_4073:
    sla  a                                        ; $4073: $CB $27
    ld   d, $00                                   ; $4075: $16 $00
    ld   e, a                                     ; $4077: $5F
    pop  hl                                       ; $4078: $E1
    add  hl, de                                   ; $4079: $19
    ld   a, [hl+]                                 ; $407A: $2A
    ld   h, [hl]                                  ; $407B: $66
    ld   l, a                                     ; $407C: $6F
    jp   hl                                       ; $407D: $E9


Jump_007_407E:
    ret                                           ; $407E: $C9


Call_007_407F:
jr_007_407F:
    ld   a, [hl+]                                 ; $407F: $2A
    ldh  [c], a                                   ; $4080: $E2
    inc  c                                        ; $4081: $0C
    dec  b                                        ; $4082: $05
    jr   nz, jr_007_407F                          ; $4083: $20 $FA

    ret                                           ; $4085: $C9


Call_007_4086:
jr_007_4086:
    ld   [hl+], a                                 ; $4086: $22
    dec  b                                        ; $4087: $05
    jr   nz, jr_007_4086                          ; $4088: $20 $FC

    ret                                           ; $408A: $C9


Call_007_408B:
    ld   a, h                                     ; $408B: $7C
    ld   [$D3B9], a                               ; $408C: $EA $B9 $D3
    ld   a, l                                     ; $408F: $7D
    ld   [$D3BA], a                               ; $4090: $EA $BA $D3
    ret                                           ; $4093: $C9


Call_007_4094:
    ld   a, b                                     ; $4094: $78
    ld   [$D3BB], a                               ; $4095: $EA $BB $D3
    ld   a, c                                     ; $4098: $79
    ld   [$D3BC], a                               ; $4099: $EA $BC $D3
    ret                                           ; $409C: $C9


Call_007_409D:
    ld   a, d                                     ; $409D: $7A
    ld   [$D3BF], a                               ; $409E: $EA $BF $D3
    ld   a, e                                     ; $40A1: $7B
    ld   [$D3C0], a                               ; $40A2: $EA $C0 $D3
    ret                                           ; $40A5: $C9


Call_007_40A6:
    ld   a, d                                     ; $40A6: $7A
    ld   [$D3DF], a                               ; $40A7: $EA $DF $D3
    ld   a, e                                     ; $40AA: $7B
    ld   [$D3E0], a                               ; $40AB: $EA $E0 $D3
    ret                                           ; $40AE: $C9


    ld   c, $30                                   ; $40AF: $0E $30
    ld   hl, $D400                                ; $40B1: $21 $00 $D4

jr_007_40B4:
    ld   a, [hl+]                                 ; $40B4: $2A
    ldh  [c], a                                   ; $40B5: $E2
    inc  c                                        ; $40B6: $0C
    ld   a, c                                     ; $40B7: $79
    cp   $40                                      ; $40B8: $FE $40
    jr   nz, jr_007_40B4                          ; $40BA: $20 $F8

    ret                                           ; $40BC: $C9


Call_007_40BD:
    ld   a, [$D31F]                               ; $40BD: $FA $1F $D3
    res  7, a                                     ; $40C0: $CB $BF
    ld   [$D31F], a                               ; $40C2: $EA $1F $D3
    ret                                           ; $40C5: $C9


Call_007_40C6:
    ld   a, [$D31F]                               ; $40C6: $FA $1F $D3
    set  7, a                                     ; $40C9: $CB $FF
    ld   [$D31F], a                               ; $40CB: $EA $1F $D3
    ld   a, $00                                   ; $40CE: $3E $00
    ldh  [rNR12], a                               ; $40D0: $E0 $12
    ld   a, $80                                   ; $40D2: $3E $80
    ldh  [rNR14], a                               ; $40D4: $E0 $14
    ret                                           ; $40D6: $C9


Call_007_40D7:
    ld   a, [$D32F]                               ; $40D7: $FA $2F $D3
    res  7, a                                     ; $40DA: $CB $BF
    ld   [$D32F], a                               ; $40DC: $EA $2F $D3
    ret                                           ; $40DF: $C9


Call_007_40E0:
    ld   a, [$D32F]                               ; $40E0: $FA $2F $D3
    set  7, a                                     ; $40E3: $CB $FF
    ld   [$D32F], a                               ; $40E5: $EA $2F $D3
    xor  a                                        ; $40E8: $AF
    ldh  [rNR22], a                               ; $40E9: $E0 $17
    ld   a, $80                                   ; $40EB: $3E $80
    ldh  [rNR24], a                               ; $40ED: $E0 $19
    ret                                           ; $40EF: $C9


Call_007_40F0:
    ld   a, [$D33F]                               ; $40F0: $FA $3F $D3
    res  7, a                                     ; $40F3: $CB $BF
    ld   [$D33F], a                               ; $40F5: $EA $3F $D3
    ret                                           ; $40F8: $C9


Call_007_40F9:
    ld   a, [$D33F]                               ; $40F9: $FA $3F $D3
    set  7, a                                     ; $40FC: $CB $FF
    ld   [$D33F], a                               ; $40FE: $EA $3F $D3
    xor  a                                        ; $4101: $AF
    ldh  [rNR30], a                               ; $4102: $E0 $1A
    ldh  [rNR32], a                               ; $4104: $E0 $1C
    ret                                           ; $4106: $C9


Call_007_4107:
    ld   a, [$D34F]                               ; $4107: $FA $4F $D3
    res  7, a                                     ; $410A: $CB $BF
    ld   [$D34F], a                               ; $410C: $EA $4F $D3
    ret                                           ; $410F: $C9


Call_007_4110:
    ld   a, [$D34F]                               ; $4110: $FA $4F $D3
    set  7, a                                     ; $4113: $CB $FF
    ld   [$D34F], a                               ; $4115: $EA $4F $D3
    xor  a                                        ; $4118: $AF
    ldh  [rNR42], a                               ; $4119: $E0 $21
    ld   a, $80                                   ; $411B: $3E $80
    ldh  [rNR44], a                               ; $411D: $E0 $23
    ret                                           ; $411F: $C9


Data_007_4120:
    rst  $38                                      ; $4120: $FF
    nop                                           ; $4121: $00
    nop                                           ; $4122: $00

    DB   $00, $03

    ld   [bc], a                                  ; $4125: $02

    DB   $02, $02, $02, $02, $02, $02, $02, $02, $02

    ld   [bc], a                                  ; $412F: $02

    DB   $02, $02, $02, $02, $02, $02, $02, $02, $02

    ld   [bc], a                                  ; $4139: $02

    DB   $02, $02, $02, $02, $02, $02, $02, $02, $02

    ld   [bc], a                                  ; $4143: $02

    DB   $02, $02, $02

    ld   [bc], a                                  ; $4147: $02
    ld   [bc], a                                  ; $4148: $02
    ld   [bc], a                                  ; $4149: $02
    ld   [bc], a                                  ; $414A: $02
    ld   [bc], a                                  ; $414B: $02
    ld   [bc], a                                  ; $414C: $02

    DB   $01, $01, $01, $01, $01, $01, $01, $01, $01, $01

    DB   $01                                      ; $4157: $01
    DB   $01                                      ; $4158: $01

    DB   $04

    inc  bc                                       ; $415A: $03

    DB   $00, $00, $04, $00, $00, $01

    DB   $01                                      ; $4161: $01

    DB   $01, $01, $02

    nop                                           ; $4165: $00
    nop                                           ; $4166: $00
    nop                                           ; $4167: $00

    DB   $00, $00, $00, $00

    nop                                           ; $416C: $00

    DB   $00

    nop                                           ; $416E: $00
    nop                                           ; $416F: $00

    DB   $00

    rst  $38                                      ; $4171: $FF
    rst  $38                                      ; $4172: $FF
    rst  $38                                      ; $4173: $FF
    rst  $38                                      ; $4174: $FF
    rst  $38                                      ; $4175: $FF
    rst  $38                                      ; $4176: $FF
    rst  $38                                      ; $4177: $FF

Call_007_4178:
    ld   a, [$D360]                               ; $4178: $FA $60 $D3
    cp   $00                                      ; $417B: $FE $00
    jr   nz, jr_007_4187                          ; $417D: $20 $08

Jump_007_417F:
    ld   a, [$D361]                               ; $417F: $FA $61 $D3
    and  a                                        ; $4182: $A7
    jp   nz, Jump_007_4DEF                        ; $4183: $C2 $EF $4D

    ret                                           ; $4186: $C9


jr_007_4187:
    ld   hl, Data_007_4120                        ; $4187: $21 $20 $41
    ld   b, $00                                   ; $418A: $06 $00
    ld   c, a                                     ; $418C: $4F
    add  hl, bc                                   ; $418D: $09
    ld   a, [$D3E3]                               ; $418E: $FA $E3 $D3
    cp   [hl]                                     ; $4191: $BE
    jp   c, Jump_007_4DEF                         ; $4192: $DA $EF $4D

    ld   a, c                                     ; $4195: $79
    ld   [$D361], a                               ; $4196: $EA $61 $D3
    push af                                       ; $4199: $F5
    ld   a, [$D3FE]                               ; $419A: $FA $FE $D3
    cp   $00                                      ; $419D: $FE $00
    jr   nz, jr_007_41AF                          ; $419F: $20 $0E

    ld   a, $01                                   ; $41A1: $3E $01
    ld   b, $04                                   ; $41A3: $06 $04
    ld   hl, $D3A6                                ; $41A5: $21 $A6 $D3
    call Call_007_4086                            ; $41A8: $CD $86 $40
    xor  a                                        ; $41AB: $AF
    ld   [$D3FE], a                               ; $41AC: $EA $FE $D3

jr_007_41AF:
    pop  af                                       ; $41AF: $F1
    call Call_007_4073                            ; $41B0: $CD $73 $40

    dw   Jump_007_407E                            ; $41B3
    dw   Jump_007_4255                            ; $41B5
    dw   Jump_007_42A9                            ; $41B7

    dw   Jump_007_42FD                            ; $41B9
    dw   Jump_007_4351                            ; $41BB

    dw   Jump_007_4367                            ; $41BD

    dw   Jump_007_4381                            ; $41BF
    dw   Jump_007_439B                            ; $41C1
    dw   Jump_007_43B5                            ; $41C3
    dw   Jump_007_43D0                            ; $41C5
    dw   Jump_007_43EA                            ; $41C7
    dw   Jump_007_4404                            ; $41C9
    dw   Jump_007_441E                            ; $41CB
    dw   Jump_007_4438                            ; $41CD
    dw   Jump_007_4452                            ; $41CF

    dw   Jump_007_446C                            ; $41D1

    dw   Jump_007_4486                            ; $41D3
    dw   Jump_007_44A0                            ; $41D5
    dw   Jump_007_44BA                            ; $41D7
    dw   Jump_007_44D4                            ; $41D9
    dw   Jump_007_44EE                            ; $41DB
    dw   Jump_007_4508                            ; $41DD
    dw   Jump_007_4522                            ; $41DF
    dw   Jump_007_453C                            ; $41E1
    dw   Jump_007_4556                            ; $41E3

    dw   Jump_007_4570                            ; $41E5

    dw   Jump_007_4592                            ; $41E7
    dw   Jump_007_45B6                            ; $41E9
    dw   Jump_007_45DA                            ; $41EB
    dw   Jump_007_45FE                            ; $41ED
    dw   Jump_007_4622                            ; $41EF
    dw   Jump_007_4646                            ; $41F1
    dw   Jump_007_466A                            ; $41F3
    dw   Jump_007_468E                            ; $41F5
    dw   Jump_007_46B2                            ; $41F7

    dw   Jump_007_46D6                            ; $41F9

    dw   Jump_007_470A                            ; $41FB
    dw   Jump_007_473E                            ; $41FD
    dw   Jump_007_4772                            ; $41FF

    dw   Jump_007_47A6                            ; $4201
    dw   Jump_007_47DA                            ; $4203

    dw   Jump_007_480E                            ; $4205
    dw   Jump_007_4842                            ; $4207
    dw   Jump_007_4876                            ; $4209
    dw   Jump_007_48AA                            ; $420B

    dw   Jump_007_48DE                            ; $420D
    dw   Jump_007_4A17                            ; $420F
    dw   Jump_007_49B5                            ; $4211
    dw   Jump_007_49D9                            ; $4213
    dw   Jump_007_498B                            ; $4215
    dw   Jump_007_49F4                            ; $4217
    dw   Jump_007_494F                            ; $4219
    dw   Jump_007_4A4A                            ; $421B
    dw   Jump_007_491B                            ; $421D
    dw   Jump_007_4ADD                            ; $421F

    dw   Jump_007_4AA0                            ; $4221
    dw   Jump_007_4A6D                            ; $4223

    dw   Jump_007_4AF7                            ; $4225

    dw   Jump_007_4B11                            ; $4227

    dw   Jump_007_4B30                            ; $4229
    dw   Jump_007_4B4D                            ; $422B
    dw   Jump_007_4B6A                            ; $422D
    dw   Jump_007_4B84                            ; $422F
    dw   Jump_007_4BCA                            ; $4231
    dw   Jump_007_4BE2                            ; $4233

    dw   Jump_007_4BFD                            ; $4235

    dw   Jump_007_4C19                            ; $4237
    dw   Jump_007_4C35                            ; $4239
    dw   Jump_007_4C51                            ; $423B

    dw   Jump_007_4C75                            ; $423D
    dw   Jump_007_4C91                            ; $423F
    dw   Jump_007_4C91                            ; $4241

    dw   Jump_007_4CA6                            ; $4243
    dw   Jump_007_4CBB                            ; $4245
    dw   Jump_007_4CD0                            ; $4247
    dw   Jump_007_4CE5                            ; $4249

    dw   Jump_007_4CFA                            ; $424B

    dw   Jump_007_4D15                            ; $424D

    dw   Jump_007_4D2D                            ; $424F
    dw   Jump_007_4D4E                            ; $4251

    dw   Jump_007_4D76                            ; $4253

Jump_007_4255:
    call Call_007_4054                            ; $4255: $CD $54 $40
    call Call_007_40C6                            ; $4258: $CD $C6 $40
    call Call_007_40E0                            ; $425B: $CD $E0 $40
    call Call_007_40F9                            ; $425E: $CD $F9 $40
    call Call_007_4110                            ; $4261: $CD $10 $41
    ld   hl, Data_007_4FDB                        ; $4264: $21 $DB $4F
    call Call_007_408B                            ; $4267: $CD $8B $40
    ld   bc, Data_007_4FC2                        ; $426A: $01 $C2 $4F
    call Call_007_4094                            ; $426D: $CD $94 $40
    ld   de, Data_007_5017                        ; $4270: $11 $17 $50
    call Call_007_409D                            ; $4273: $CD $9D $40
    ld   hl, Data_007_4FF9                        ; $4276: $21 $F9 $4F
    ld   a, h                                     ; $4279: $7C
    ld   [$D3BD], a                               ; $427A: $EA $BD $D3
    ld   a, l                                     ; $427D: $7D
    ld   [$D3BE], a                               ; $427E: $EA $BE $D3
    ld   hl, Data_007_6743                        ; $4281: $21 $43 $67
    ld   a, h                                     ; $4284: $7C
    ld   [$D3C1], a                               ; $4285: $EA $C1 $D3
    ld   a, l                                     ; $4288: $7D
    ld   [$D3C2], a                               ; $4289: $EA $C2 $D3
    ld   a, $10                                   ; $428C: $3E $10
    ld   [$D3AE], a                               ; $428E: $EA $AE $D3
    xor  a                                        ; $4291: $AF
    ld   [$D3E3], a                               ; $4292: $EA $E3 $D3
    ld   [$D370], a                               ; $4295: $EA $70 $D3
    ld   [$D378], a                               ; $4298: $EA $78 $D3
    ld   [$D371], a                               ; $429B: $EA $71 $D3
    ld   [$D379], a                               ; $429E: $EA $79 $D3
    ld   a, $0F                                   ; $42A1: $3E $0F
    ld   [$D3FB], a                               ; $42A3: $EA $FB $D3
    jp   Jump_007_417F                            ; $42A6: $C3 $7F $41


Jump_007_42A9:
    call Call_007_4054                            ; $42A9: $CD $54 $40
    call Call_007_40C6                            ; $42AC: $CD $C6 $40
    call Call_007_40E0                            ; $42AF: $CD $E0 $40
    call Call_007_40F9                            ; $42B2: $CD $F9 $40
    call Call_007_4110                            ; $42B5: $CD $10 $41
    ld   hl, Data_007_5054                        ; $42B8: $21 $54 $50
    call Call_007_408B                            ; $42BB: $CD $8B $40
    ld   bc, Data_007_501D                        ; $42BE: $01 $1D $50
    call Call_007_4094                            ; $42C1: $CD $94 $40
    ld   de, Data_007_50D8                        ; $42C4: $11 $D8 $50
    call Call_007_409D                            ; $42C7: $CD $9D $40
    ld   hl, Data_007_5096                        ; $42CA: $21 $96 $50
    ld   a, h                                     ; $42CD: $7C
    ld   [$D3BD], a                               ; $42CE: $EA $BD $D3
    ld   a, l                                     ; $42D1: $7D
    ld   [$D3BE], a                               ; $42D2: $EA $BE $D3
    ld   hl, Data_007_6743                        ; $42D5: $21 $43 $67
    ld   a, h                                     ; $42D8: $7C
    ld   [$D3C1], a                               ; $42D9: $EA $C1 $D3
    ld   a, l                                     ; $42DC: $7D
    ld   [$D3C2], a                               ; $42DD: $EA $C2 $D3
    ld   a, $10                                   ; $42E0: $3E $10
    ld   [$D3AE], a                               ; $42E2: $EA $AE $D3
    xor  a                                        ; $42E5: $AF
    ld   [$D3E3], a                               ; $42E6: $EA $E3 $D3
    ld   [$D370], a                               ; $42E9: $EA $70 $D3
    ld   [$D378], a                               ; $42EC: $EA $78 $D3
    ld   [$D371], a                               ; $42EF: $EA $71 $D3
    ld   [$D379], a                               ; $42F2: $EA $79 $D3
    ld   a, $0F                                   ; $42F5: $3E $0F
    ld   [$D3FB], a                               ; $42F7: $EA $FB $D3
    jp   Jump_007_417F                            ; $42FA: $C3 $7F $41


Jump_007_42FD:
    call Call_007_4054                            ; $42FD: $CD $54 $40
    call Call_007_40C6                            ; $4300: $CD $C6 $40
    call Call_007_40E0                            ; $4303: $CD $E0 $40
    call Call_007_40F9                            ; $4306: $CD $F9 $40
    call Call_007_4110                            ; $4309: $CD $10 $41
    ld   hl, Data_007_5133                        ; $430C: $21 $33 $51
    call Call_007_408B                            ; $430F: $CD $8B $40
    ld   bc, Data_007_50DE                        ; $4312: $01 $DE $50
    call Call_007_4094                            ; $4315: $CD $94 $40
    ld   de, Data_007_51FF                        ; $4318: $11 $FF $51
    call Call_007_409D                            ; $431B: $CD $9D $40
    ld   hl, Data_007_5199                        ; $431E: $21 $99 $51
    ld   a, h                                     ; $4321: $7C
    ld   [$D3BD], a                               ; $4322: $EA $BD $D3
    ld   a, l                                     ; $4325: $7D
    ld   [$D3BE], a                               ; $4326: $EA $BE $D3
    ld   hl, Data_007_6743                        ; $4329: $21 $43 $67
    ld   a, h                                     ; $432C: $7C
    ld   [$D3C1], a                               ; $432D: $EA $C1 $D3
    ld   a, l                                     ; $4330: $7D
    ld   [$D3C2], a                               ; $4331: $EA $C2 $D3
    ld   a, $10                                   ; $4334: $3E $10
    ld   [$D3AE], a                               ; $4336: $EA $AE $D3
    xor  a                                        ; $4339: $AF
    ld   [$D3E3], a                               ; $433A: $EA $E3 $D3
    ld   [$D370], a                               ; $433D: $EA $70 $D3
    ld   [$D378], a                               ; $4340: $EA $78 $D3
    ld   [$D371], a                               ; $4343: $EA $71 $D3
    ld   [$D379], a                               ; $4346: $EA $79 $D3
    ld   a, $0F                                   ; $4349: $3E $0F
    ld   [$D3FB], a                               ; $434B: $EA $FB $D3
    jp   Jump_007_417F                            ; $434E: $C3 $7F $41


Jump_007_4351:
    call Call_007_40E0                            ; $4351: $CD $E0 $40
    ld   bc, Data_007_5229                        ; $4354: $01 $29 $52
    call Call_007_4094                            ; $4357: $CD $94 $40
    ld   a, $03                                   ; $435A: $3E $03
    ld   [$D3E3], a                               ; $435C: $EA $E3 $D3
    ld   a, $04                                   ; $435F: $3E $04
    ld   [$D3FB], a                               ; $4361: $EA $FB $D3
    jp   Jump_007_417F                            ; $4364: $C3 $7F $41


Jump_007_4367:
    call Call_007_40C6                            ; $4367: $CD $C6 $40
    ld   hl, Data_007_5402                        ; $436A: $21 $02 $54
    call Call_007_408B                            ; $436D: $CD $8B $40
    xor  a                                        ; $4370: $AF
    ld   [$D3AE], a                               ; $4371: $EA $AE $D3
    ld   a, $08                                   ; $4374: $3E $08
    ld   [$D3FB], a                               ; $4376: $EA $FB $D3
    ld   a, $02                                   ; $4379: $3E $02
    ld   [$D3E3], a                               ; $437B: $EA $E3 $D3
    jp   Jump_007_417F                            ; $437E: $C3 $7F $41


Jump_007_4381:
    call Call_007_40C6                            ; $4381: $CD $C6 $40
    ld   hl, Data_007_53F0                        ; $4384: $21 $F0 $53
    call Call_007_408B                            ; $4387: $CD $8B $40
    xor  a                                        ; $438A: $AF
    ld   [$D3AE], a                               ; $438B: $EA $AE $D3
    ld   a, $08                                   ; $438E: $3E $08
    ld   [$D3FB], a                               ; $4390: $EA $FB $D3
    ld   a, $02                                   ; $4393: $3E $02
    ld   [$D3E3], a                               ; $4395: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4398: $C3 $7F $41


Jump_007_439B:
    call Call_007_40C6                            ; $439B: $CD $C6 $40
    ld   hl, Data_007_5414                        ; $439E: $21 $14 $54
    call Call_007_408B                            ; $43A1: $CD $8B $40
    xor  a                                        ; $43A4: $AF
    ld   [$D3AE], a                               ; $43A5: $EA $AE $D3
    ld   a, $08                                   ; $43A8: $3E $08
    ld   [$D3FB], a                               ; $43AA: $EA $FB $D3
    ld   a, $02                                   ; $43AD: $3E $02
    ld   [$D3E3], a                               ; $43AF: $EA $E3 $D3
    jp   Jump_007_417F                            ; $43B2: $C3 $7F $41


Jump_007_43B5:
    call Call_007_40C6                            ; $43B5: $CD $C6 $40
    ld   hl, Data_007_5426                        ; $43B8: $21 $26 $54
    call Call_007_408B                            ; $43BB: $CD $8B $40
    xor  a                                        ; $43BE: $AF
    ld   [$D3AE], a                               ; $43BF: $EA $AE $D3
    ld   a, $08                                   ; $43C2: $3E $08
    ld   [$D3FB], a                               ; $43C4: $EA $FB $D3
    ld   a, $02                                   ; $43C7: $3E $02
    ld   [$D3E3], a                               ; $43C9: $EA $E3 $D3
    jp   Jump_007_417F                            ; $43CC: $C3 $7F $41


    ret                                           ; $43CF: $C9


Jump_007_43D0:
    call Call_007_40C6                            ; $43D0: $CD $C6 $40
    ld   hl, Data_007_5438                        ; $43D3: $21 $38 $54
    call Call_007_408B                            ; $43D6: $CD $8B $40
    xor  a                                        ; $43D9: $AF
    ld   [$D3AE], a                               ; $43DA: $EA $AE $D3
    ld   a, $08                                   ; $43DD: $3E $08
    ld   [$D3FB], a                               ; $43DF: $EA $FB $D3
    ld   a, $02                                   ; $43E2: $3E $02
    ld   [$D3E3], a                               ; $43E4: $EA $E3 $D3
    jp   Jump_007_417F                            ; $43E7: $C3 $7F $41


Jump_007_43EA:
    call Call_007_40C6                            ; $43EA: $CD $C6 $40
    ld   hl, Data_007_545C                        ; $43ED: $21 $5C $54
    call Call_007_408B                            ; $43F0: $CD $8B $40
    xor  a                                        ; $43F3: $AF
    ld   [$D3AE], a                               ; $43F4: $EA $AE $D3
    ld   a, $08                                   ; $43F7: $3E $08
    ld   [$D3FB], a                               ; $43F9: $EA $FB $D3
    ld   a, $02                                   ; $43FC: $3E $02
    ld   [$D3E3], a                               ; $43FE: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4401: $C3 $7F $41


Jump_007_4404:
    call Call_007_40C6                            ; $4404: $CD $C6 $40
    ld   hl, Data_007_5480                        ; $4407: $21 $80 $54
    call Call_007_408B                            ; $440A: $CD $8B $40
    xor  a                                        ; $440D: $AF
    ld   [$D3AE], a                               ; $440E: $EA $AE $D3
    ld   a, $08                                   ; $4411: $3E $08
    ld   [$D3FB], a                               ; $4413: $EA $FB $D3
    ld   a, $02                                   ; $4416: $3E $02
    ld   [$D3E3], a                               ; $4418: $EA $E3 $D3
    jp   Jump_007_417F                            ; $441B: $C3 $7F $41


Jump_007_441E:
    call Call_007_40C6                            ; $441E: $CD $C6 $40
    ld   hl, Data_007_54A4                        ; $4421: $21 $A4 $54
    call Call_007_408B                            ; $4424: $CD $8B $40
    xor  a                                        ; $4427: $AF
    ld   [$D3AE], a                               ; $4428: $EA $AE $D3
    ld   a, $08                                   ; $442B: $3E $08
    ld   [$D3FB], a                               ; $442D: $EA $FB $D3
    ld   a, $02                                   ; $4430: $3E $02
    ld   [$D3E3], a                               ; $4432: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4435: $C3 $7F $41


Jump_007_4438:
    call Call_007_40C6                            ; $4438: $CD $C6 $40
    ld   hl, Data_007_54C8                        ; $443B: $21 $C8 $54
    call Call_007_408B                            ; $443E: $CD $8B $40
    xor  a                                        ; $4441: $AF
    ld   [$D3AE], a                               ; $4442: $EA $AE $D3
    ld   a, $08                                   ; $4445: $3E $08
    ld   [$D3FB], a                               ; $4447: $EA $FB $D3
    ld   a, $02                                   ; $444A: $3E $02
    ld   [$D3E3], a                               ; $444C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $444F: $C3 $7F $41


Jump_007_4452:
    call Call_007_40C6                            ; $4452: $CD $C6 $40
    ld   hl, Data_007_54EC                        ; $4455: $21 $EC $54
    call Call_007_408B                            ; $4458: $CD $8B $40
    xor  a                                        ; $445B: $AF
    ld   [$D3AE], a                               ; $445C: $EA $AE $D3
    ld   a, $08                                   ; $445F: $3E $08
    ld   [$D3FB], a                               ; $4461: $EA $FB $D3
    ld   a, $02                                   ; $4464: $3E $02
    ld   [$D3E3], a                               ; $4466: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4469: $C3 $7F $41


Jump_007_446C:
    call Call_007_40C6                            ; $446C: $CD $C6 $40
    ld   hl, Data_007_5510                        ; $446F: $21 $10 $55
    call Call_007_408B                            ; $4472: $CD $8B $40
    xor  a                                        ; $4475: $AF
    ld   [$D3AE], a                               ; $4476: $EA $AE $D3
    ld   a, $08                                   ; $4479: $3E $08
    ld   [$D3FB], a                               ; $447B: $EA $FB $D3
    ld   a, $02                                   ; $447E: $3E $02
    ld   [$D3E3], a                               ; $4480: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4483: $C3 $7F $41


Jump_007_4486:
    call Call_007_40C6                            ; $4486: $CD $C6 $40
    ld   hl, Data_007_5534                        ; $4489: $21 $34 $55
    call Call_007_408B                            ; $448C: $CD $8B $40
    xor  a                                        ; $448F: $AF
    ld   [$D3AE], a                               ; $4490: $EA $AE $D3
    ld   a, $08                                   ; $4493: $3E $08
    ld   [$D3FB], a                               ; $4495: $EA $FB $D3
    ld   a, $02                                   ; $4498: $3E $02
    ld   [$D3E3], a                               ; $449A: $EA $E3 $D3
    jp   Jump_007_417F                            ; $449D: $C3 $7F $41


Jump_007_44A0:
    call Call_007_40C6                            ; $44A0: $CD $C6 $40
    ld   hl, Data_007_5558                        ; $44A3: $21 $58 $55
    call Call_007_408B                            ; $44A6: $CD $8B $40
    xor  a                                        ; $44A9: $AF
    ld   [$D3AE], a                               ; $44AA: $EA $AE $D3
    ld   a, $08                                   ; $44AD: $3E $08
    ld   [$D3FB], a                               ; $44AF: $EA $FB $D3
    ld   a, $02                                   ; $44B2: $3E $02
    ld   [$D3E3], a                               ; $44B4: $EA $E3 $D3
    jp   Jump_007_417F                            ; $44B7: $C3 $7F $41


Jump_007_44BA:
    call Call_007_40C6                            ; $44BA: $CD $C6 $40
    ld   hl, Data_007_557C                        ; $44BD: $21 $7C $55
    call Call_007_408B                            ; $44C0: $CD $8B $40
    xor  a                                        ; $44C3: $AF
    ld   [$D3AE], a                               ; $44C4: $EA $AE $D3
    ld   a, $08                                   ; $44C7: $3E $08
    ld   [$D3FB], a                               ; $44C9: $EA $FB $D3
    ld   a, $02                                   ; $44CC: $3E $02
    ld   [$D3E3], a                               ; $44CE: $EA $E3 $D3
    jp   Jump_007_417F                            ; $44D1: $C3 $7F $41


Jump_007_44D4:
    call Call_007_40C6                            ; $44D4: $CD $C6 $40
    ld   hl, Data_007_55A0                        ; $44D7: $21 $A0 $55
    call Call_007_408B                            ; $44DA: $CD $8B $40
    xor  a                                        ; $44DD: $AF
    ld   [$D3AE], a                               ; $44DE: $EA $AE $D3
    ld   a, $08                                   ; $44E1: $3E $08
    ld   [$D3FB], a                               ; $44E3: $EA $FB $D3
    ld   a, $02                                   ; $44E6: $3E $02
    ld   [$D3E3], a                               ; $44E8: $EA $E3 $D3
    jp   Jump_007_417F                            ; $44EB: $C3 $7F $41


Jump_007_44EE:
    call Call_007_40C6                            ; $44EE: $CD $C6 $40
    ld   hl, Data_007_55C4                        ; $44F1: $21 $C4 $55
    call Call_007_408B                            ; $44F4: $CD $8B $40
    xor  a                                        ; $44F7: $AF
    ld   [$D3AE], a                               ; $44F8: $EA $AE $D3
    ld   a, $08                                   ; $44FB: $3E $08
    ld   [$D3FB], a                               ; $44FD: $EA $FB $D3
    ld   a, $02                                   ; $4500: $3E $02
    ld   [$D3E3], a                               ; $4502: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4505: $C3 $7F $41


Jump_007_4508:
    call Call_007_40C6                            ; $4508: $CD $C6 $40
    ld   hl, Data_007_55E8                        ; $450B: $21 $E8 $55
    call Call_007_408B                            ; $450E: $CD $8B $40
    xor  a                                        ; $4511: $AF
    ld   [$D3AE], a                               ; $4512: $EA $AE $D3
    ld   a, $08                                   ; $4515: $3E $08
    ld   [$D3FB], a                               ; $4517: $EA $FB $D3
    ld   a, $02                                   ; $451A: $3E $02
    ld   [$D3E3], a                               ; $451C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $451F: $C3 $7F $41


Jump_007_4522:
    call Call_007_40C6                            ; $4522: $CD $C6 $40
    ld   hl, Data_007_560C                        ; $4525: $21 $0C $56
    call Call_007_408B                            ; $4528: $CD $8B $40
    xor  a                                        ; $452B: $AF
    ld   [$D3AE], a                               ; $452C: $EA $AE $D3
    ld   a, $08                                   ; $452F: $3E $08
    ld   [$D3FB], a                               ; $4531: $EA $FB $D3
    ld   a, $02                                   ; $4534: $3E $02
    ld   [$D3E3], a                               ; $4536: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4539: $C3 $7F $41


Jump_007_453C:
    call Call_007_40C6                            ; $453C: $CD $C6 $40
    ld   hl, Data_007_5630                        ; $453F: $21 $30 $56
    call Call_007_408B                            ; $4542: $CD $8B $40
    xor  a                                        ; $4545: $AF
    ld   [$D3AE], a                               ; $4546: $EA $AE $D3
    ld   a, $08                                   ; $4549: $3E $08
    ld   [$D3FB], a                               ; $454B: $EA $FB $D3
    ld   a, $02                                   ; $454E: $3E $02
    ld   [$D3E3], a                               ; $4550: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4553: $C3 $7F $41


Jump_007_4556:
    call Call_007_40C6                            ; $4556: $CD $C6 $40
    ld   hl, Data_007_5654                        ; $4559: $21 $54 $56
    call Call_007_408B                            ; $455C: $CD $8B $40
    xor  a                                        ; $455F: $AF
    ld   [$D3AE], a                               ; $4560: $EA $AE $D3
    ld   a, $08                                   ; $4563: $3E $08
    ld   [$D3FB], a                               ; $4565: $EA $FB $D3
    ld   a, $02                                   ; $4568: $3E $02
    ld   [$D3E3], a                               ; $456A: $EA $E3 $D3
    jp   Jump_007_417F                            ; $456D: $C3 $7F $41


Jump_007_4570:
    call Call_007_40C6                            ; $4570: $CD $C6 $40
    call Call_007_4110                            ; $4573: $CD $10 $41
    ld   hl, Data_007_5678                        ; $4576: $21 $78 $56
    call Call_007_408B                            ; $4579: $CD $8B $40
    ld   de, Data_007_569C                        ; $457C: $11 $9C $56
    call Call_007_409D                            ; $457F: $CD $9D $40
    ld   a, $10                                   ; $4582: $3E $10
    ld   [$D3AE], a                               ; $4584: $EA $AE $D3
    ld   a, $09                                   ; $4587: $3E $09
    ld   [$D3FB], a                               ; $4589: $EA $FB $D3
    ld   [$D3E3], a                               ; $458C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $458F: $C3 $7F $41


Jump_007_4592:
    call Call_007_40C6                            ; $4592: $CD $C6 $40
    call Call_007_4110                            ; $4595: $CD $10 $41
    ld   hl, Data_007_56CC                        ; $4598: $21 $CC $56
    call Call_007_408B                            ; $459B: $CD $8B $40
    ld   de, Data_007_569C                        ; $459E: $11 $9C $56
    call Call_007_409D                            ; $45A1: $CD $9D $40
    ld   a, $10                                   ; $45A4: $3E $10
    ld   [$D3AE], a                               ; $45A6: $EA $AE $D3
    ld   a, $09                                   ; $45A9: $3E $09
    ld   [$D3FB], a                               ; $45AB: $EA $FB $D3
    ld   a, $02                                   ; $45AE: $3E $02
    ld   [$D3E3], a                               ; $45B0: $EA $E3 $D3
    jp   Jump_007_417F                            ; $45B3: $C3 $7F $41


Jump_007_45B6:
    call Call_007_40C6                            ; $45B6: $CD $C6 $40
    call Call_007_4110                            ; $45B9: $CD $10 $41
    ld   hl, Data_007_56F0                        ; $45BC: $21 $F0 $56
    call Call_007_408B                            ; $45BF: $CD $8B $40
    ld   de, Data_007_569C                        ; $45C2: $11 $9C $56
    call Call_007_409D                            ; $45C5: $CD $9D $40
    ld   a, $10                                   ; $45C8: $3E $10
    ld   [$D3AE], a                               ; $45CA: $EA $AE $D3
    ld   a, $09                                   ; $45CD: $3E $09
    ld   [$D3FB], a                               ; $45CF: $EA $FB $D3
    ld   a, $02                                   ; $45D2: $3E $02
    ld   [$D3E3], a                               ; $45D4: $EA $E3 $D3
    jp   Jump_007_417F                            ; $45D7: $C3 $7F $41


Jump_007_45DA:
    call Call_007_40C6                            ; $45DA: $CD $C6 $40
    call Call_007_4110                            ; $45DD: $CD $10 $41
    ld   hl, Data_007_5714                        ; $45E0: $21 $14 $57
    call Call_007_408B                            ; $45E3: $CD $8B $40
    ld   de, Data_007_569C                        ; $45E6: $11 $9C $56
    call Call_007_409D                            ; $45E9: $CD $9D $40
    ld   a, $10                                   ; $45EC: $3E $10
    ld   [$D3AE], a                               ; $45EE: $EA $AE $D3
    ld   a, $09                                   ; $45F1: $3E $09
    ld   [$D3FB], a                               ; $45F3: $EA $FB $D3
    ld   a, $02                                   ; $45F6: $3E $02
    ld   [$D3E3], a                               ; $45F8: $EA $E3 $D3
    jp   Jump_007_417F                            ; $45FB: $C3 $7F $41


Jump_007_45FE:
    call Call_007_40C6                            ; $45FE: $CD $C6 $40
    call Call_007_4110                            ; $4601: $CD $10 $41
    ld   hl, Data_007_5738                        ; $4604: $21 $38 $57
    call Call_007_408B                            ; $4607: $CD $8B $40
    ld   de, Data_007_569C                        ; $460A: $11 $9C $56
    call Call_007_409D                            ; $460D: $CD $9D $40
    ld   a, $10                                   ; $4610: $3E $10
    ld   [$D3AE], a                               ; $4612: $EA $AE $D3
    ld   a, $09                                   ; $4615: $3E $09
    ld   [$D3FB], a                               ; $4617: $EA $FB $D3
    ld   a, $02                                   ; $461A: $3E $02
    ld   [$D3E3], a                               ; $461C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $461F: $C3 $7F $41


Jump_007_4622:
    call Call_007_40C6                            ; $4622: $CD $C6 $40
    call Call_007_4110                            ; $4625: $CD $10 $41
    ld   hl, Data_007_575C                        ; $4628: $21 $5C $57
    call Call_007_408B                            ; $462B: $CD $8B $40
    ld   de, Data_007_569C                        ; $462E: $11 $9C $56
    call Call_007_409D                            ; $4631: $CD $9D $40
    ld   a, $10                                   ; $4634: $3E $10
    ld   [$D3AE], a                               ; $4636: $EA $AE $D3
    ld   a, $09                                   ; $4639: $3E $09
    ld   [$D3FB], a                               ; $463B: $EA $FB $D3
    ld   a, $02                                   ; $463E: $3E $02
    ld   [$D3E3], a                               ; $4640: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4643: $C3 $7F $41


Jump_007_4646:
    call Call_007_40C6                            ; $4646: $CD $C6 $40
    call Call_007_4110                            ; $4649: $CD $10 $41
    ld   hl, Data_007_5780                        ; $464C: $21 $80 $57
    call Call_007_408B                            ; $464F: $CD $8B $40
    ld   de, Data_007_56B1                        ; $4652: $11 $B1 $56
    call Call_007_409D                            ; $4655: $CD $9D $40
    ld   a, $10                                   ; $4658: $3E $10
    ld   [$D3AE], a                               ; $465A: $EA $AE $D3
    ld   a, $09                                   ; $465D: $3E $09
    ld   [$D3FB], a                               ; $465F: $EA $FB $D3
    ld   a, $02                                   ; $4662: $3E $02
    ld   [$D3E3], a                               ; $4664: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4667: $C3 $7F $41


Jump_007_466A:
    call Call_007_40C6                            ; $466A: $CD $C6 $40
    call Call_007_4110                            ; $466D: $CD $10 $41
    ld   hl, Data_007_57B0                        ; $4670: $21 $B0 $57
    call Call_007_408B                            ; $4673: $CD $8B $40
    ld   de, Data_007_56B1                        ; $4676: $11 $B1 $56
    call Call_007_409D                            ; $4679: $CD $9D $40
    ld   a, $10                                   ; $467C: $3E $10
    ld   [$D3AE], a                               ; $467E: $EA $AE $D3
    ld   a, $09                                   ; $4681: $3E $09
    ld   [$D3FB], a                               ; $4683: $EA $FB $D3
    ld   a, $02                                   ; $4686: $3E $02
    ld   [$D3E3], a                               ; $4688: $EA $E3 $D3
    jp   Jump_007_417F                            ; $468B: $C3 $7F $41


Jump_007_468E:
    call Call_007_40C6                            ; $468E: $CD $C6 $40
    call Call_007_4110                            ; $4691: $CD $10 $41
    ld   hl, Data_007_57E0                        ; $4694: $21 $E0 $57
    call Call_007_408B                            ; $4697: $CD $8B $40
    ld   de, Data_007_56B1                        ; $469A: $11 $B1 $56
    call Call_007_409D                            ; $469D: $CD $9D $40
    ld   a, $10                                   ; $46A0: $3E $10
    ld   [$D3AE], a                               ; $46A2: $EA $AE $D3
    ld   a, $09                                   ; $46A5: $3E $09
    ld   [$D3FB], a                               ; $46A7: $EA $FB $D3
    ld   a, $02                                   ; $46AA: $3E $02
    ld   [$D3E3], a                               ; $46AC: $EA $E3 $D3
    jp   Jump_007_417F                            ; $46AF: $C3 $7F $41


Jump_007_46B2:
    call Call_007_40C6                            ; $46B2: $CD $C6 $40
    call Call_007_4110                            ; $46B5: $CD $10 $41
    ld   hl, Data_007_5810                        ; $46B8: $21 $10 $58
    call Call_007_408B                            ; $46BB: $CD $8B $40
    ld   de, Data_007_56B1                        ; $46BE: $11 $B1 $56
    call Call_007_409D                            ; $46C1: $CD $9D $40
    ld   a, $10                                   ; $46C4: $3E $10
    ld   [$D3AE], a                               ; $46C6: $EA $AE $D3
    ld   a, $09                                   ; $46C9: $3E $09
    ld   [$D3FB], a                               ; $46CB: $EA $FB $D3
    ld   a, $02                                   ; $46CE: $3E $02
    ld   [$D3E3], a                               ; $46D0: $EA $E3 $D3
    jp   Jump_007_417F                            ; $46D3: $C3 $7F $41


Jump_007_46D6:
    call Call_007_40C6                            ; $46D6: $CD $C6 $40
    call Call_007_40F9                            ; $46D9: $CD $F9 $40
    ld   hl, Data_007_5864                        ; $46DC: $21 $64 $58
    ld   a, h                                     ; $46DF: $7C
    ld   [$D3BD], a                               ; $46E0: $EA $BD $D3
    ld   a, l                                     ; $46E3: $7D
    ld   [$D3BE], a                               ; $46E4: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $46E7: $21 $83 $67
    ld   a, h                                     ; $46EA: $7C
    ld   [$D3C1], a                               ; $46EB: $EA $C1 $D3
    ld   a, l                                     ; $46EE: $7D
    ld   [$D3C2], a                               ; $46EF: $EA $C2 $D3
    ld   hl, Data_007_5840                        ; $46F2: $21 $40 $58
    call Call_007_408B                            ; $46F5: $CD $8B $40
    ld   a, $00                                   ; $46F8: $3E $00
    ld   [$D3AE], a                               ; $46FA: $EA $AE $D3
    ld   a, $0A                                   ; $46FD: $3E $0A
    ld   [$D3FB], a                               ; $46FF: $EA $FB $D3
    ld   a, $02                                   ; $4702: $3E $02
    ld   [$D3E3], a                               ; $4704: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4707: $C3 $7F $41


Jump_007_470A:
    call Call_007_40C6                            ; $470A: $CD $C6 $40
    call Call_007_40F9                            ; $470D: $CD $F9 $40
    ld   hl, Data_007_58AC                        ; $4710: $21 $AC $58
    ld   a, h                                     ; $4713: $7C
    ld   [$D3BD], a                               ; $4714: $EA $BD $D3
    ld   a, l                                     ; $4717: $7D
    ld   [$D3BE], a                               ; $4718: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $471B: $21 $83 $67
    ld   a, h                                     ; $471E: $7C
    ld   [$D3C1], a                               ; $471F: $EA $C1 $D3
    ld   a, l                                     ; $4722: $7D
    ld   [$D3C2], a                               ; $4723: $EA $C2 $D3
    ld   hl, Data_007_5888                        ; $4726: $21 $88 $58
    call Call_007_408B                            ; $4729: $CD $8B $40
    ld   a, $00                                   ; $472C: $3E $00
    ld   [$D3AE], a                               ; $472E: $EA $AE $D3
    ld   a, $0A                                   ; $4731: $3E $0A
    ld   [$D3FB], a                               ; $4733: $EA $FB $D3
    ld   a, $02                                   ; $4736: $3E $02
    ld   [$D3E3], a                               ; $4738: $EA $E3 $D3
    jp   Jump_007_417F                            ; $473B: $C3 $7F $41


Jump_007_473E:
    call Call_007_40C6                            ; $473E: $CD $C6 $40
    call Call_007_40F9                            ; $4741: $CD $F9 $40
    ld   hl, Data_007_58F4                        ; $4744: $21 $F4 $58
    ld   a, h                                     ; $4747: $7C
    ld   [$D3BD], a                               ; $4748: $EA $BD $D3
    ld   a, l                                     ; $474B: $7D
    ld   [$D3BE], a                               ; $474C: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $474F: $21 $83 $67
    ld   a, h                                     ; $4752: $7C
    ld   [$D3C1], a                               ; $4753: $EA $C1 $D3
    ld   a, l                                     ; $4756: $7D
    ld   [$D3C2], a                               ; $4757: $EA $C2 $D3
    ld   hl, Data_007_58D0                        ; $475A: $21 $D0 $58
    call Call_007_408B                            ; $475D: $CD $8B $40
    ld   a, $00                                   ; $4760: $3E $00
    ld   [$D3AE], a                               ; $4762: $EA $AE $D3
    ld   a, $0A                                   ; $4765: $3E $0A
    ld   [$D3FB], a                               ; $4767: $EA $FB $D3
    ld   a, $02                                   ; $476A: $3E $02
    ld   [$D3E3], a                               ; $476C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $476F: $C3 $7F $41


Jump_007_4772:
    call Call_007_40C6                            ; $4772: $CD $C6 $40
    call Call_007_40F9                            ; $4775: $CD $F9 $40
    ld   hl, Data_007_593C                        ; $4778: $21 $3C $59
    ld   a, h                                     ; $477B: $7C
    ld   [$D3BD], a                               ; $477C: $EA $BD $D3
    ld   a, l                                     ; $477F: $7D
    ld   [$D3BE], a                               ; $4780: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $4783: $21 $83 $67
    ld   a, h                                     ; $4786: $7C
    ld   [$D3C1], a                               ; $4787: $EA $C1 $D3
    ld   a, l                                     ; $478A: $7D
    ld   [$D3C2], a                               ; $478B: $EA $C2 $D3
    ld   hl, Data_007_5918                        ; $478E: $21 $18 $59
    call Call_007_408B                            ; $4791: $CD $8B $40
    ld   a, $00                                   ; $4794: $3E $00
    ld   [$D3AE], a                               ; $4796: $EA $AE $D3
    ld   a, $0A                                   ; $4799: $3E $0A
    ld   [$D3FB], a                               ; $479B: $EA $FB $D3
    ld   a, $02                                   ; $479E: $3E $02
    ld   [$D3E3], a                               ; $47A0: $EA $E3 $D3
    jp   Jump_007_417F                            ; $47A3: $C3 $7F $41


Jump_007_47A6:
    call Call_007_40C6                            ; $47A6: $CD $C6 $40
    call Call_007_40F9                            ; $47A9: $CD $F9 $40
    ld   hl, Data_007_5984                        ; $47AC: $21 $84 $59
    ld   a, h                                     ; $47AF: $7C
    ld   [$D3BD], a                               ; $47B0: $EA $BD $D3
    ld   a, l                                     ; $47B3: $7D
    ld   [$D3BE], a                               ; $47B4: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $47B7: $21 $83 $67
    ld   a, h                                     ; $47BA: $7C
    ld   [$D3C1], a                               ; $47BB: $EA $C1 $D3
    ld   a, l                                     ; $47BE: $7D
    ld   [$D3C2], a                               ; $47BF: $EA $C2 $D3
    ld   hl, Data_007_5960                        ; $47C2: $21 $60 $59
    call Call_007_408B                            ; $47C5: $CD $8B $40
    ld   a, $00                                   ; $47C8: $3E $00
    ld   [$D3AE], a                               ; $47CA: $EA $AE $D3
    ld   a, $0A                                   ; $47CD: $3E $0A
    ld   [$D3FB], a                               ; $47CF: $EA $FB $D3
    ld   a, $02                                   ; $47D2: $3E $02
    ld   [$D3E3], a                               ; $47D4: $EA $E3 $D3
    jp   Jump_007_417F                            ; $47D7: $C3 $7F $41


Jump_007_47DA:
    call Call_007_40C6                            ; $47DA: $CD $C6 $40
    call Call_007_40F9                            ; $47DD: $CD $F9 $40
    ld   hl, Data_007_59CC                        ; $47E0: $21 $CC $59
    ld   a, h                                     ; $47E3: $7C
    ld   [$D3BD], a                               ; $47E4: $EA $BD $D3
    ld   a, l                                     ; $47E7: $7D
    ld   [$D3BE], a                               ; $47E8: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $47EB: $21 $83 $67
    ld   a, h                                     ; $47EE: $7C
    ld   [$D3C1], a                               ; $47EF: $EA $C1 $D3
    ld   a, l                                     ; $47F2: $7D
    ld   [$D3C2], a                               ; $47F3: $EA $C2 $D3
    ld   hl, Data_007_59A8                        ; $47F6: $21 $A8 $59
    call Call_007_408B                            ; $47F9: $CD $8B $40
    ld   a, $00                                   ; $47FC: $3E $00
    ld   [$D3AE], a                               ; $47FE: $EA $AE $D3
    ld   a, $0A                                   ; $4801: $3E $0A
    ld   [$D3FB], a                               ; $4803: $EA $FB $D3
    ld   a, $02                                   ; $4806: $3E $02
    ld   [$D3E3], a                               ; $4808: $EA $E3 $D3
    jp   Jump_007_417F                            ; $480B: $C3 $7F $41


Jump_007_480E:
    call Call_007_40C6                            ; $480E: $CD $C6 $40
    call Call_007_40F9                            ; $4811: $CD $F9 $40
    ld   hl, Data_007_5A20                        ; $4814: $21 $20 $5A
    ld   a, h                                     ; $4817: $7C
    ld   [$D3BD], a                               ; $4818: $EA $BD $D3
    ld   a, l                                     ; $481B: $7D
    ld   [$D3BE], a                               ; $481C: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $481F: $21 $83 $67
    ld   a, h                                     ; $4822: $7C
    ld   [$D3C1], a                               ; $4823: $EA $C1 $D3
    ld   a, l                                     ; $4826: $7D
    ld   [$D3C2], a                               ; $4827: $EA $C2 $D3
    ld   hl, Data_007_59F0                        ; $482A: $21 $F0 $59
    call Call_007_408B                            ; $482D: $CD $8B $40
    ld   a, $00                                   ; $4830: $3E $00
    ld   [$D3AE], a                               ; $4832: $EA $AE $D3
    ld   a, $0A                                   ; $4835: $3E $0A
    ld   [$D3FB], a                               ; $4837: $EA $FB $D3
    ld   a, $02                                   ; $483A: $3E $02
    ld   [$D3E3], a                               ; $483C: $EA $E3 $D3
    jp   Jump_007_417F                            ; $483F: $C3 $7F $41


Jump_007_4842:
    call Call_007_40C6                            ; $4842: $CD $C6 $40
    call Call_007_40F9                            ; $4845: $CD $F9 $40
    ld   hl, Data_007_5A80                        ; $4848: $21 $80 $5A
    ld   a, h                                     ; $484B: $7C
    ld   [$D3BD], a                               ; $484C: $EA $BD $D3
    ld   a, l                                     ; $484F: $7D
    ld   [$D3BE], a                               ; $4850: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $4853: $21 $83 $67
    ld   a, h                                     ; $4856: $7C
    ld   [$D3C1], a                               ; $4857: $EA $C1 $D3
    ld   a, l                                     ; $485A: $7D
    ld   [$D3C2], a                               ; $485B: $EA $C2 $D3
    ld   hl, Data_007_5A50                        ; $485E: $21 $50 $5A
    call Call_007_408B                            ; $4861: $CD $8B $40
    ld   a, $00                                   ; $4864: $3E $00
    ld   [$D3AE], a                               ; $4866: $EA $AE $D3
    ld   a, $0A                                   ; $4869: $3E $0A
    ld   [$D3FB], a                               ; $486B: $EA $FB $D3
    ld   a, $02                                   ; $486E: $3E $02
    ld   [$D3E3], a                               ; $4870: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4873: $C3 $7F $41


Jump_007_4876:
    call Call_007_40C6                            ; $4876: $CD $C6 $40
    call Call_007_40F9                            ; $4879: $CD $F9 $40
    ld   hl, Data_007_5AEC                        ; $487C: $21 $EC $5A
    ld   a, h                                     ; $487F: $7C
    ld   [$D3BD], a                               ; $4880: $EA $BD $D3
    ld   a, l                                     ; $4883: $7D
    ld   [$D3BE], a                               ; $4884: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $4887: $21 $83 $67
    ld   a, h                                     ; $488A: $7C
    ld   [$D3C1], a                               ; $488B: $EA $C1 $D3
    ld   a, l                                     ; $488E: $7D
    ld   [$D3C2], a                               ; $488F: $EA $C2 $D3
    ld   hl, Data_007_5AB0                        ; $4892: $21 $B0 $5A
    call Call_007_408B                            ; $4895: $CD $8B $40
    ld   a, $00                                   ; $4898: $3E $00
    ld   [$D3AE], a                               ; $489A: $EA $AE $D3
    ld   a, $0A                                   ; $489D: $3E $0A
    ld   [$D3FB], a                               ; $489F: $EA $FB $D3
    ld   a, $02                                   ; $48A2: $3E $02
    ld   [$D3E3], a                               ; $48A4: $EA $E3 $D3
    jp   Jump_007_417F                            ; $48A7: $C3 $7F $41


Jump_007_48AA:
    call Call_007_40C6                            ; $48AA: $CD $C6 $40
    call Call_007_40F9                            ; $48AD: $CD $F9 $40
    ld   hl, Data_007_5B64                        ; $48B0: $21 $64 $5B
    ld   a, h                                     ; $48B3: $7C
    ld   [$D3BD], a                               ; $48B4: $EA $BD $D3
    ld   a, l                                     ; $48B7: $7D
    ld   [$D3BE], a                               ; $48B8: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $48BB: $21 $83 $67
    ld   a, h                                     ; $48BE: $7C
    ld   [$D3C1], a                               ; $48BF: $EA $C1 $D3
    ld   a, l                                     ; $48C2: $7D
    ld   [$D3C2], a                               ; $48C3: $EA $C2 $D3
    ld   hl, Data_007_5B28                        ; $48C6: $21 $28 $5B
    call Call_007_408B                            ; $48C9: $CD $8B $40
    ld   a, $00                                   ; $48CC: $3E $00
    ld   [$D3AE], a                               ; $48CE: $EA $AE $D3
    ld   a, $0A                                   ; $48D1: $3E $0A
    ld   [$D3FB], a                               ; $48D3: $EA $FB $D3
    ld   a, $02                                   ; $48D6: $3E $02
    ld   [$D3E3], a                               ; $48D8: $EA $E3 $D3
    jp   Jump_007_417F                            ; $48DB: $C3 $7F $41


Jump_007_48DE:
    call Call_007_40C6                            ; $48DE: $CD $C6 $40
    call Call_007_40F9                            ; $48E1: $CD $F9 $40
    call Call_007_4110                            ; $48E4: $CD $10 $41
    ld   hl, Data_007_5BA0                        ; $48E7: $21 $A0 $5B
    call Call_007_408B                            ; $48EA: $CD $8B $40
    ld   de, Data_007_5C4E                        ; $48ED: $11 $4E $5C
    call Call_007_409D                            ; $48F0: $CD $9D $40
    ld   hl, Data_007_5BE2                        ; $48F3: $21 $E2 $5B
    ld   a, h                                     ; $48F6: $7C
    ld   [$D3BD], a                               ; $48F7: $EA $BD $D3
    ld   a, l                                     ; $48FA: $7D
    ld   [$D3BE], a                               ; $48FB: $EA $BE $D3
    ld   hl, Data_007_6743                        ; $48FE: $21 $43 $67
    ld   a, h                                     ; $4901: $7C
    ld   [$D3C1], a                               ; $4902: $EA $C1 $D3
    ld   a, l                                     ; $4905: $7D
    ld   [$D3C2], a                               ; $4906: $EA $C2 $D3
    ld   a, $10                                   ; $4909: $3E $10
    ld   [$D3AE], a                               ; $490B: $EA $AE $D3
    ld   a, $0B                                   ; $490E: $3E $0B
    ld   [$D3FB], a                               ; $4910: $EA $FB $D3
    ld   a, $01                                   ; $4913: $3E $01
    ld   [$D3E3], a                               ; $4915: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4918: $C3 $7F $41


Jump_007_491B:
    call Call_007_40C6                            ; $491B: $CD $C6 $40
    call Call_007_40F9                            ; $491E: $CD $F9 $40
    ld   hl, Data_007_5C84                        ; $4921: $21 $84 $5C
    call Call_007_408B                            ; $4924: $CD $8B $40
    ld   hl, Data_007_5CA2                        ; $4927: $21 $A2 $5C
    ld   a, h                                     ; $492A: $7C
    ld   [$D3BD], a                               ; $492B: $EA $BD $D3
    ld   a, l                                     ; $492E: $7D
    ld   [$D3BE], a                               ; $492F: $EA $BE $D3
    ld   hl, Data_007_6743                        ; $4932: $21 $43 $67
    ld   a, h                                     ; $4935: $7C
    ld   [$D3C1], a                               ; $4936: $EA $C1 $D3
    ld   a, l                                     ; $4939: $7D
    ld   [$D3C2], a                               ; $493A: $EA $C2 $D3
    xor  a                                        ; $493D: $AF
    ld   [$D3AE], a                               ; $493E: $EA $AE $D3
    ld   a, $0A                                   ; $4941: $3E $0A
    ld   [$D3FB], a                               ; $4943: $EA $FB $D3
    ld   a, $02                                   ; $4946: $3E $02
    ld   [$D3E3], a                               ; $4948: $EA $E3 $D3
    jp   Jump_007_417F                            ; $494B: $C3 $7F $41


    ret                                           ; $494E: $C9


Jump_007_494F:
    call Call_007_40C6                            ; $494F: $CD $C6 $40
    call Call_007_40E0                            ; $4952: $CD $E0 $40
    call Call_007_40F9                            ; $4955: $CD $F9 $40
    ld   hl, Data_007_5CC0                        ; $4958: $21 $C0 $5C
    call Call_007_408B                            ; $495B: $CD $8B $40
    ld   bc, Data_007_5D14                        ; $495E: $01 $14 $5D
    call Call_007_4094                            ; $4961: $CD $94 $40
    ld   hl, Data_007_5D5A                        ; $4964: $21 $5A $5D
    ld   a, h                                     ; $4967: $7C
    ld   [$D3BD], a                               ; $4968: $EA $BD $D3
    ld   a, l                                     ; $496B: $7D
    ld   [$D3BE], a                               ; $496C: $EA $BE $D3
    ld   hl, Data_007_5DAE                        ; $496F: $21 $AE $5D
    ld   a, h                                     ; $4972: $7C
    ld   [$D3C1], a                               ; $4973: $EA $C1 $D3
    ld   a, l                                     ; $4976: $7D
    ld   [$D3C2], a                               ; $4977: $EA $C2 $D3
    xor  a                                        ; $497A: $AF
    ld   [$D3AE], a                               ; $497B: $EA $AE $D3
    ld   a, $0E                                   ; $497E: $3E $0E
    ld   [$D3FB], a                               ; $4980: $EA $FB $D3
    ld   a, $01                                   ; $4983: $3E $01
    ld   [$D3E3], a                               ; $4985: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4988: $C3 $7F $41


Jump_007_498B:
    call Call_007_40F9                            ; $498B: $CD $F9 $40
    ld   hl, Data_007_5DDE                        ; $498E: $21 $DE $5D
    ld   a, h                                     ; $4991: $7C
    ld   [$D3BD], a                               ; $4992: $EA $BD $D3
    ld   a, l                                     ; $4995: $7D
    ld   [$D3BE], a                               ; $4996: $EA $BE $D3
    ld   hl, Data_007_5DFC                        ; $4999: $21 $FC $5D
    ld   a, h                                     ; $499C: $7C
    ld   [$D3C1], a                               ; $499D: $EA $C1 $D3
    ld   a, l                                     ; $49A0: $7D
    ld   [$D3C2], a                               ; $49A1: $EA $C2 $D3
    xor  a                                        ; $49A4: $AF
    ld   [$D3AE], a                               ; $49A5: $EA $AE $D3
    ld   a, $02                                   ; $49A8: $3E $02
    ld   [$D3FB], a                               ; $49AA: $EA $FB $D3
    ld   a, $01                                   ; $49AD: $3E $01
    ld   [$D3E3], a                               ; $49AF: $EA $E3 $D3
    jp   Jump_007_417F                            ; $49B2: $C3 $7F $41


Jump_007_49B5:
    call Call_007_40C6                            ; $49B5: $CD $C6 $40
    call Call_007_4110                            ; $49B8: $CD $10 $41
    ld   hl, Data_007_5E3C                        ; $49BB: $21 $3C $5E
    call Call_007_408B                            ; $49BE: $CD $8B $40
    ld   de, Data_007_5E54                        ; $49C1: $11 $54 $5E
    call Call_007_409D                            ; $49C4: $CD $9D $40
    ld   a, $10                                   ; $49C7: $3E $10
    ld   [$D3AE], a                               ; $49C9: $EA $AE $D3
    ld   a, $09                                   ; $49CC: $3E $09
    ld   [$D3FB], a                               ; $49CE: $EA $FB $D3
    ld   a, $01                                   ; $49D1: $3E $01
    ld   [$D3E3], a                               ; $49D3: $EA $E3 $D3
    jp   Jump_007_417F                            ; $49D6: $C3 $7F $41


Jump_007_49D9:
    call Call_007_40C6                            ; $49D9: $CD $C6 $40
    ld   hl, Data_007_5E72                        ; $49DC: $21 $72 $5E
    call Call_007_408B                            ; $49DF: $CD $8B $40
    xor  a                                        ; $49E2: $AF
    ld   [$D3AE], a                               ; $49E3: $EA $AE $D3
    ld   a, $08                                   ; $49E6: $3E $08
    ld   [$D3FB], a                               ; $49E8: $EA $FB $D3
    ld   a, $01                                   ; $49EB: $3E $01
    ld   [$D3E3], a                               ; $49ED: $EA $E3 $D3
    jp   Jump_007_417F                            ; $49F0: $C3 $7F $41


    ret                                           ; $49F3: $C9


Jump_007_49F4:
    call Call_007_40C6                            ; $49F4: $CD $C6 $40
    call Call_007_40E0                            ; $49F7: $CD $E0 $40
    ld   hl, Data_007_5EC0                        ; $49FA: $21 $C0 $5E
    call Call_007_408B                            ; $49FD: $CD $8B $40
    ld   bc, Data_007_5F2C                        ; $4A00: $01 $2C $5F
    call Call_007_4094                            ; $4A03: $CD $94 $40
    xor  a                                        ; $4A06: $AF
    ld   [$D3AE], a                               ; $4A07: $EA $AE $D3
    ld   a, $0C                                   ; $4A0A: $3E $0C
    ld   [$D3FB], a                               ; $4A0C: $EA $FB $D3
    ld   a, $01                                   ; $4A0F: $3E $01
    ld   [$D3E3], a                               ; $4A11: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4A14: $C3 $7F $41


Jump_007_4A17:
    call Call_007_40C6                            ; $4A17: $CD $C6 $40
    call Call_007_40F9                            ; $4A1A: $CD $F9 $40
    ld   hl, Data_007_5F86                        ; $4A1D: $21 $86 $5F
    call Call_007_408B                            ; $4A20: $CD $8B $40
    ld   hl, Data_007_5FA4                        ; $4A23: $21 $A4 $5F
    ld   a, h                                     ; $4A26: $7C
    ld   [$D3BD], a                               ; $4A27: $EA $BD $D3
    ld   a, l                                     ; $4A2A: $7D
    ld   [$D3BE], a                               ; $4A2B: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $4A2E: $21 $83 $67
    ld   a, h                                     ; $4A31: $7C
    ld   [$D3C1], a                               ; $4A32: $EA $C1 $D3
    ld   a, l                                     ; $4A35: $7D
    ld   [$D3C2], a                               ; $4A36: $EA $C2 $D3
    xor  a                                        ; $4A39: $AF
    ld   [$D3AE], a                               ; $4A3A: $EA $AE $D3
    ld   a, $0A                                   ; $4A3D: $3E $0A
    ld   [$D3FB], a                               ; $4A3F: $EA $FB $D3
    ld   a, $01                                   ; $4A42: $3E $01
    ld   [$D3E3], a                               ; $4A44: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4A47: $C3 $7F $41


Jump_007_4A4A:
    call Call_007_40C6                            ; $4A4A: $CD $C6 $40
    call Call_007_40E0                            ; $4A4D: $CD $E0 $40
    ld   hl, Data_007_5FCE                        ; $4A50: $21 $CE $5F
    call Call_007_408B                            ; $4A53: $CD $8B $40
    ld   bc, Data_007_6046                        ; $4A56: $01 $46 $60
    call Call_007_4094                            ; $4A59: $CD $94 $40
    xor  a                                        ; $4A5C: $AF
    ld   [$D3AE], a                               ; $4A5D: $EA $AE $D3
    ld   a, $0C                                   ; $4A60: $3E $0C
    ld   [$D3FB], a                               ; $4A62: $EA $FB $D3
    ld   a, $01                                   ; $4A65: $3E $01
    ld   [$D3E3], a                               ; $4A67: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4A6A: $C3 $7F $41


Jump_007_4A6D:
    call Call_007_40C6                            ; $4A6D: $CD $C6 $40
    call Call_007_40F9                            ; $4A70: $CD $F9 $40
    ld   hl, Data_007_60AA                        ; $4A73: $21 $AA $60
    call Call_007_408B                            ; $4A76: $CD $8B $40
    ld   hl, Data_007_6104                        ; $4A79: $21 $04 $61
    ld   a, h                                     ; $4A7C: $7C
    ld   [$D3BD], a                               ; $4A7D: $EA $BD $D3
    ld   a, l                                     ; $4A80: $7D
    ld   [$D3BE], a                               ; $4A81: $EA $BE $D3
    ld   hl, Data_007_6783                        ; $4A84: $21 $83 $67
    ld   a, h                                     ; $4A87: $7C
    ld   [$D3C1], a                               ; $4A88: $EA $C1 $D3
    ld   a, l                                     ; $4A8B: $7D
    ld   [$D3C2], a                               ; $4A8C: $EA $C2 $D3
    xor  a                                        ; $4A8F: $AF
    ld   [$D3AE], a                               ; $4A90: $EA $AE $D3
    ld   a, $0A                                   ; $4A93: $3E $0A
    ld   [$D3FB], a                               ; $4A95: $EA $FB $D3
    ld   a, $01                                   ; $4A98: $3E $01
    ld   [$D3E3], a                               ; $4A9A: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4A9D: $C3 $7F $41


Jump_007_4AA0:
    call Call_007_40C6                            ; $4AA0: $CD $C6 $40
    call Call_007_40F9                            ; $4AA3: $CD $F9 $40
    call Call_007_4110                            ; $4AA6: $CD $10 $41
    ld   hl, Data_007_6158                        ; $4AA9: $21 $58 $61
    call Call_007_408B                            ; $4AAC: $CD $8B $40
    ld   de, Data_007_61DC                        ; $4AAF: $11 $DC $61
    call Call_007_409D                            ; $4AB2: $CD $9D $40
    ld   hl, Data_007_61B8                        ; $4AB5: $21 $B8 $61
    ld   a, h                                     ; $4AB8: $7C
    ld   [$D3BD], a                               ; $4AB9: $EA $BD $D3
    ld   a, l                                     ; $4ABC: $7D
    ld   [$D3BE], a                               ; $4ABD: $EA $BE $D3
    ld   hl, Data_007_61F7                        ; $4AC0: $21 $F7 $61
    ld   a, h                                     ; $4AC3: $7C
    ld   [$D3C1], a                               ; $4AC4: $EA $C1 $D3
    ld   a, l                                     ; $4AC7: $7D
    ld   [$D3C2], a                               ; $4AC8: $EA $C2 $D3
    ld   a, $10                                   ; $4ACB: $3E $10
    ld   [$D3AE], a                               ; $4ACD: $EA $AE $D3
    ld   a, $0B                                   ; $4AD0: $3E $0B
    ld   [$D3FB], a                               ; $4AD2: $EA $FB $D3
    ld   a, $01                                   ; $4AD5: $3E $01
    ld   [$D3E3], a                               ; $4AD7: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4ADA: $C3 $7F $41


Jump_007_4ADD:
    call Call_007_40C6                            ; $4ADD: $CD $C6 $40
    ld   hl, Data_007_6207                        ; $4AE0: $21 $07 $62
    call Call_007_408B                            ; $4AE3: $CD $8B $40
    xor  a                                        ; $4AE6: $AF
    ld   [$D3AE], a                               ; $4AE7: $EA $AE $D3
    ld   a, $08                                   ; $4AEA: $3E $08
    ld   [$D3FB], a                               ; $4AEC: $EA $FB $D3
    ld   a, $01                                   ; $4AEF: $3E $01
    ld   [$D3E3], a                               ; $4AF1: $EA $E3 $D3
    jp   Jump_007_417F                            ; $4AF4: $C3 $7F $41


Jump_007_4AF7:
    call Call_007_40C6                            ; $4AF7: $CD $C6 $40
    ld   hl, Data_007_5205                        ; $4AFA: $21 $05 $52
    call Call_007_408B                            ; $4AFD: $CD $8B $40
    xor  a                                        ; $4B00: $AF
    ld   [$D3AE], a                               ; $4B01: $EA $AE $D3
    ld   a, $04                                   ; $4B04: $3E $04
    ld   [$D3E3], a                               ; $4B06: $EA $E3 $D3
    ld   a, $08                                   ; $4B09: $3E $08
    ld   [$D3FB], a                               ; $4B0B: $EA $FB $D3
    jp   Jump_007_417F                            ; $4B0E: $C3 $7F $41


Jump_007_4B11:
    call Call_007_40C6                            ; $4B11: $CD $C6 $40
    ld   hl, Data_007_5252                        ; $4B14: $21 $52 $52
    ld   a, h                                     ; $4B17: $7C
    ld   [$D3B9], a                               ; $4B18: $EA $B9 $D3
    ld   a, l                                     ; $4B1B: $7D
    ld   [$D3BA], a                               ; $4B1C: $EA $BA $D3
    xor  a                                        ; $4B1F: $AF
    ld   [$D3AE], a                               ; $4B20: $EA $AE $D3
    ld   a, $03                                   ; $4B23: $3E $03
    ld   [$D3E3], a                               ; $4B25: $EA $E3 $D3
    ld   a, $08                                   ; $4B28: $3E $08
    ld   [$D3FB], a                               ; $4B2A: $EA $FB $D3
    jp   Jump_007_417F                            ; $4B2D: $C3 $7F $41


Jump_007_4B30:
    call Call_007_40C6                            ; $4B30: $CD $C6 $40
    ld   hl, Data_007_525E                        ; $4B33: $21 $5E $52
    ld   a, h                                     ; $4B36: $7C
    ld   [$D3B9], a                               ; $4B37: $EA $B9 $D3
    ld   a, l                                     ; $4B3A: $7D
    ld   [$D3BA], a                               ; $4B3B: $EA $BA $D3
    xor  a                                        ; $4B3E: $AF
    ld   [$D3E3], a                               ; $4B3F: $EA $E3 $D3
    ld   [$D3AE], a                               ; $4B42: $EA $AE $D3
    ld   a, $08                                   ; $4B45: $3E $08
    ld   [$D3FB], a                               ; $4B47: $EA $FB $D3
    jp   Jump_007_417F                            ; $4B4A: $C3 $7F $41


Jump_007_4B4D:
    call Call_007_40C6                            ; $4B4D: $CD $C6 $40
    ld   hl, Data_007_52E8                        ; $4B50: $21 $E8 $52
    ld   a, h                                     ; $4B53: $7C
    ld   [$D3B9], a                               ; $4B54: $EA $B9 $D3
    ld   a, l                                     ; $4B57: $7D
    ld   [$D3BA], a                               ; $4B58: $EA $BA $D3
    xor  a                                        ; $4B5B: $AF
    ld   [$D3AE], a                               ; $4B5C: $EA $AE $D3
    ld   [$D3E3], a                               ; $4B5F: $EA $E3 $D3
    ld   a, $08                                   ; $4B62: $3E $08
    ld   [$D3FB], a                               ; $4B64: $EA $FB $D3
    jp   Jump_007_417F                            ; $4B67: $C3 $7F $41


Jump_007_4B6A:
    call Call_007_40C6                            ; $4B6A: $CD $C6 $40
    ld   hl, Data_007_6225                        ; $4B6D: $21 $25 $62
    call Call_007_408B                            ; $4B70: $CD $8B $40
    xor  a                                        ; $4B73: $AF
    ld   [$D3AE], a                               ; $4B74: $EA $AE $D3
    ld   a, $04                                   ; $4B77: $3E $04
    ld   [$D3E3], a                               ; $4B79: $EA $E3 $D3
    ld   a, $08                                   ; $4B7C: $3E $08
    ld   [$D3FB], a                               ; $4B7E: $EA $FB $D3
    jp   Jump_007_417F                            ; $4B81: $C3 $7F $41


Jump_007_4B84:
    call Call_007_4054                            ; $4B84: $CD $54 $40
    call Call_007_40C6                            ; $4B87: $CD $C6 $40
    call Call_007_40E0                            ; $4B8A: $CD $E0 $40
    call Call_007_40F9                            ; $4B8D: $CD $F9 $40
    call Call_007_4110                            ; $4B90: $CD $10 $41
    ld   hl, Data_007_6231                        ; $4B93: $21 $31 $62
    call Call_007_408B                            ; $4B96: $CD $8B $40
    ld   bc, Data_007_6243                        ; $4B99: $01 $43 $62
    call Call_007_4094                            ; $4B9C: $CD $94 $40
    ld   de, Data_007_6259                        ; $4B9F: $11 $59 $62
    call Call_007_409D                            ; $4BA2: $CD $9D $40
    ld   hl, Data_007_624D                        ; $4BA5: $21 $4D $62
    ld   a, h                                     ; $4BA8: $7C
    ld   [$D3BD], a                               ; $4BA9: $EA $BD $D3
    ld   a, l                                     ; $4BAC: $7D
    ld   [$D3BE], a                               ; $4BAD: $EA $BE $D3
    ld   hl, Data_007_6723                        ; $4BB0: $21 $23 $67
    ld   a, h                                     ; $4BB3: $7C
    ld   [$D3C1], a                               ; $4BB4: $EA $C1 $D3
    ld   a, l                                     ; $4BB7: $7D
    ld   [$D3C2], a                               ; $4BB8: $EA $C2 $D3
    xor  a                                        ; $4BBB: $AF
    ld   [$D3AE], a                               ; $4BBC: $EA $AE $D3
    ld   [$D3E3], a                               ; $4BBF: $EA $E3 $D3
    ld   a, $0F                                   ; $4BC2: $3E $0F
    ld   [$D3FB], a                               ; $4BC4: $EA $FB $D3
    jp   Jump_007_417F                            ; $4BC7: $C3 $7F $41


Jump_007_4BCA:
    call Call_007_40C6                            ; $4BCA: $CD $C6 $40
    ld   hl, Data_007_625F                        ; $4BCD: $21 $5F $62
    call Call_007_408B                            ; $4BD0: $CD $8B $40
    xor  a                                        ; $4BD3: $AF
    ld   [$D3AE], a                               ; $4BD4: $EA $AE $D3
    ld   [$D3E3], a                               ; $4BD7: $EA $E3 $D3
    ld   a, $08                                   ; $4BDA: $3E $08
    ld   [$D3FB], a                               ; $4BDC: $EA $FB $D3
    jp   Jump_007_417F                            ; $4BDF: $C3 $7F $41


Jump_007_4BE2:
    call Call_007_4110                            ; $4BE2: $CD $10 $41
    ld   de, Data_007_524C                        ; $4BE5: $11 $4C $52
    call Call_007_409D                            ; $4BE8: $CD $9D $40
    ld   a, $10                                   ; $4BEB: $3E $10
    ld   [$D3AE], a                               ; $4BED: $EA $AE $D3
    ld   a, $04                                   ; $4BF0: $3E $04
    ld   [$D3E3], a                               ; $4BF2: $EA $E3 $D3
    ld   a, $01                                   ; $4BF5: $3E $01
    ld   [$D3FB], a                               ; $4BF7: $EA $FB $D3
    jp   Jump_007_417F                            ; $4BFA: $C3 $7F $41


Jump_007_4BFD:
    call Call_007_4110                            ; $4BFD: $CD $10 $41
    ld   de, Data_007_53BA                        ; $4C00: $11 $BA $53
    call Call_007_409D                            ; $4C03: $CD $9D $40
    ld   a, $10                                   ; $4C06: $3E $10
    ld   [$D3AE], a                               ; $4C08: $EA $AE $D3
    ld   a, $01                                   ; $4C0B: $3E $01
    ld   [$D3E3], a                               ; $4C0D: $EA $E3 $D3
    ld   a, $01                                   ; $4C10: $3E $01
    ld   [$D3FB], a                               ; $4C12: $EA $FB $D3
    jp   Jump_007_417F                            ; $4C15: $C3 $7F $41


    ret                                           ; $4C18: $C9


Jump_007_4C19:
    call Call_007_4110                            ; $4C19: $CD $10 $41
    ld   de, Data_007_53C6                        ; $4C1C: $11 $C6 $53
    call Call_007_409D                            ; $4C1F: $CD $9D $40
    ld   a, $10                                   ; $4C22: $3E $10
    ld   [$D3AE], a                               ; $4C24: $EA $AE $D3
    ld   a, $01                                   ; $4C27: $3E $01
    ld   [$D3E3], a                               ; $4C29: $EA $E3 $D3
    ld   a, $01                                   ; $4C2C: $3E $01
    ld   [$D3FB], a                               ; $4C2E: $EA $FB $D3
    jp   Jump_007_417F                            ; $4C31: $C3 $7F $41


    ret                                           ; $4C34: $C9


Jump_007_4C35:
    call Call_007_4110                            ; $4C35: $CD $10 $41
    ld   de, Data_007_53D5                        ; $4C38: $11 $D5 $53
    call Call_007_409D                            ; $4C3B: $CD $9D $40
    ld   a, $10                                   ; $4C3E: $3E $10
    ld   [$D3AE], a                               ; $4C40: $EA $AE $D3
    ld   a, $01                                   ; $4C43: $3E $01
    ld   [$D3E3], a                               ; $4C45: $EA $E3 $D3
    ld   a, $01                                   ; $4C48: $3E $01
    ld   [$D3FB], a                               ; $4C4A: $EA $FB $D3
    jp   Jump_007_417F                            ; $4C4D: $C3 $7F $41


    ret                                           ; $4C50: $C9


Jump_007_4C51:
    call Call_007_40C6                            ; $4C51: $CD $C6 $40
    call Call_007_40E0                            ; $4C54: $CD $E0 $40
    ld   hl, Data_007_6271                        ; $4C57: $21 $71 $62
    call Call_007_408B                            ; $4C5A: $CD $8B $40
    ld   bc, Data_007_6295                        ; $4C5D: $01 $95 $62
    call Call_007_4094                            ; $4C60: $CD $94 $40
    ld   a, $00                                   ; $4C63: $3E $00
    ld   [$D3AE], a                               ; $4C65: $EA $AE $D3
    ld   a, $02                                   ; $4C68: $3E $02
    ld   [$D3E3], a                               ; $4C6A: $EA $E3 $D3
    ld   a, $0C                                   ; $4C6D: $3E $0C
    ld   [$D3FB], a                               ; $4C6F: $EA $FB $D3
    jp   Jump_007_417F                            ; $4C72: $C3 $7F $41


Jump_007_4C75:
    call Call_007_40C6                            ; $4C75: $CD $C6 $40
    ld   hl, Data_007_62B8                        ; $4C78: $21 $B8 $62
    call Call_007_408B                            ; $4C7B: $CD $8B $40
    ld   a, $00                                   ; $4C7E: $3E $00
    ld   [$D3E3], a                               ; $4C80: $EA $E3 $D3
    ld   a, $08                                   ; $4C83: $3E $08
    ld   [$D3FB], a                               ; $4C85: $EA $FB $D3
    ld   a, $00                                   ; $4C88: $3E $00
    ld   [$D3AE], a                               ; $4C8A: $EA $AE $D3
    jp   Jump_007_417F                            ; $4C8D: $C3 $7F $41


    ret                                           ; $4C90: $C9


Jump_007_4C91:
    call Call_007_4110                            ; $4C91: $CD $10 $41
    ld   de, Data_007_6306                        ; $4C94: $11 $06 $63
    call Call_007_409D                            ; $4C97: $CD $9D $40
    xor  a                                        ; $4C9A: $AF
    ld   [$D3E3], a                               ; $4C9B: $EA $E3 $D3
    ld   a, $01                                   ; $4C9E: $3E $01
    ld   [$D3FB], a                               ; $4CA0: $EA $FB $D3
    jp   Jump_007_417F                            ; $4CA3: $C3 $7F $41


Jump_007_4CA6:
    call Call_007_40C6                            ; $4CA6: $CD $C6 $40
    ld   hl, Data_007_63B1                        ; $4CA9: $21 $B1 $63
    call Call_007_408B                            ; $4CAC: $CD $8B $40
    xor  a                                        ; $4CAF: $AF
    ld   [$D3E3], a                               ; $4CB0: $EA $E3 $D3
    ld   a, $08                                   ; $4CB3: $3E $08
    ld   [$D3FB], a                               ; $4CB5: $EA $FB $D3
    jp   Jump_007_417F                            ; $4CB8: $C3 $7F $41


Jump_007_4CBB:
    call Call_007_40C6                            ; $4CBB: $CD $C6 $40
    ld   hl, Data_007_6411                        ; $4CBE: $21 $11 $64
    call Call_007_408B                            ; $4CC1: $CD $8B $40
    xor  a                                        ; $4CC4: $AF
    ld   [$D3E3], a                               ; $4CC5: $EA $E3 $D3
    ld   a, $08                                   ; $4CC8: $3E $08
    ld   [$D3FB], a                               ; $4CCA: $EA $FB $D3
    jp   Jump_007_417F                            ; $4CCD: $C3 $7F $41


Jump_007_4CD0:
    call Call_007_4110                            ; $4CD0: $CD $10 $41
    ld   de, Data_007_646B                        ; $4CD3: $11 $6B $64
    call Call_007_409D                            ; $4CD6: $CD $9D $40
    xor  a                                        ; $4CD9: $AF
    ld   [$D3E3], a                               ; $4CDA: $EA $E3 $D3
    ld   a, $01                                   ; $4CDD: $3E $01
    ld   [$D3FB], a                               ; $4CDF: $EA $FB $D3
    jp   Jump_007_417F                            ; $4CE2: $C3 $7F $41


Jump_007_4CE5:
    call Call_007_40C6                            ; $4CE5: $CD $C6 $40
    ld   hl, Data_007_6498                        ; $4CE8: $21 $98 $64
    call Call_007_408B                            ; $4CEB: $CD $8B $40
    xor  a                                        ; $4CEE: $AF
    ld   [$D3E3], a                               ; $4CEF: $EA $E3 $D3
    ld   a, $08                                   ; $4CF2: $3E $08
    ld   [$D3FB], a                               ; $4CF4: $EA $FB $D3
    jp   Jump_007_417F                            ; $4CF7: $C3 $7F $41


Jump_007_4CFA:
    call Call_007_40C6                            ; $4CFA: $CD $C6 $40
    ld   hl, Data_007_65CA                        ; $4CFD: $21 $CA $65
    call Call_007_408B                            ; $4D00: $CD $8B $40
    ld   bc, Data_007_661E                        ; $4D03: $01 $1E $66
    call Call_007_4094                            ; $4D06: $CD $94 $40
    xor  a                                        ; $4D09: $AF
    ld   [$D3E3], a                               ; $4D0A: $EA $E3 $D3
    ld   a, $0C                                   ; $4D0D: $3E $0C
    ld   [$D3FB], a                               ; $4D0F: $EA $FB $D3
    jp   Jump_007_417F                            ; $4D12: $C3 $7F $41


Jump_007_4D15:
    call Call_007_40C6                            ; $4D15: $CD $C6 $40
    ld   hl, Data_007_6669                        ; $4D18: $21 $69 $66
    call Call_007_408B                            ; $4D1B: $CD $8B $40
    xor  a                                        ; $4D1E: $AF
    ld   [$D3AE], a                               ; $4D1F: $EA $AE $D3
    ld   [$D3E3], a                               ; $4D22: $EA $E3 $D3
    ld   a, $08                                   ; $4D25: $3E $08
    ld   [$D3FB], a                               ; $4D27: $EA $FB $D3
    jp   Jump_007_417F                            ; $4D2A: $C3 $7F $41


Jump_007_4D2D:
    call Call_007_40C6                            ; $4D2D: $CD $C6 $40
    call Call_007_40E0                            ; $4D30: $CD $E0 $40
    ld   hl, Data_007_6699                        ; $4D33: $21 $99 $66
    call Call_007_408B                            ; $4D36: $CD $8B $40
    ld   bc, Data_007_66DB                        ; $4D39: $01 $DB $66
    call Call_007_4094                            ; $4D3C: $CD $94 $40
    xor  a                                        ; $4D3F: $AF
    ld   [$D3AE], a                               ; $4D40: $EA $AE $D3
    ld   [$D3E3], a                               ; $4D43: $EA $E3 $D3
    ld   a, $0C                                   ; $4D46: $3E $0C
    ld   [$D3FB], a                               ; $4D48: $EA $FB $D3
    jp   Jump_007_417F                            ; $4D4B: $C3 $7F $41


Jump_007_4D4E:
    call Call_007_40F9                            ; $4D4E: $CD $F9 $40
    ld   hl, Data_007_6717                        ; $4D51: $21 $17 $67
    ld   a, h                                     ; $4D54: $7C
    ld   [$D3BD], a                               ; $4D55: $EA $BD $D3
    ld   a, l                                     ; $4D58: $7D
    ld   [$D3BE], a                               ; $4D59: $EA $BE $D3
    ld   hl, Data_007_6723                        ; $4D5C: $21 $23 $67
    ld   a, h                                     ; $4D5F: $7C
    ld   [$D3C1], a                               ; $4D60: $EA $C1 $D3
    ld   a, l                                     ; $4D63: $7D
    ld   [$D3C2], a                               ; $4D64: $EA $C2 $D3
    xor  a                                        ; $4D67: $AF
    ld   [$D3AE], a                               ; $4D68: $EA $AE $D3
    ld   [$D3E3], a                               ; $4D6B: $EA $E3 $D3
    ld   a, $02                                   ; $4D6E: $3E $02
    ld   [$D3FB], a                               ; $4D70: $EA $FB $D3
    jp   Jump_007_417F                            ; $4D73: $C3 $7F $41


Jump_007_4D76:
    call Call_007_40C6                            ; $4D76: $CD $C6 $40
    ld   hl, Data_007_6231                        ; $4D79: $21 $31 $62
    call Call_007_408B                            ; $4D7C: $CD $8B $40
    xor  a                                        ; $4D7F: $AF
    ld   [$D3AE], a                               ; $4D80: $EA $AE $D3
    ld   [$D3E3], a                               ; $4D83: $EA $E3 $D3
    ld   a, $08                                   ; $4D86: $3E $08
    ld   [$D3FB], a                               ; $4D88: $EA $FB $D3
    jp   Jump_007_417F                            ; $4D8B: $C3 $7F $41


Call_007_4D8E:
    ld   a, [$D370]                               ; $4D8E: $FA $70 $D3
    cp   $01                                      ; $4D91: $FE $01
    jp   nz, Jump_007_4DAD                        ; $4D93: $C2 $AD $4D

    ld   [$D371], a                               ; $4D96: $EA $71 $D3
    ld   a, $01                                   ; $4D99: $3E $01
    ld   hl, $D3CD                                ; $4D9B: $21 $CD $D3
    ld   [hl], a                                  ; $4D9E: $77
    call Call_007_4110                            ; $4D9F: $CD $10 $41
    ld   de, Data_007_6300                        ; $4DA2: $11 $00 $63
    call Call_007_40A6                            ; $4DA5: $CD $A6 $40
    ld   a, $04                                   ; $4DA8: $3E $04
    ld   [$D3E3], a                               ; $4DAA: $EA $E3 $D3

Jump_007_4DAD:
    ld   a, [$D371]                               ; $4DAD: $FA $71 $D3
    and  a                                        ; $4DB0: $A7
    ret  z                                        ; $4DB1: $C8

    ld   hl, $D3CD                                ; $4DB2: $21 $CD $D3
    dec  [hl]                                     ; $4DB5: $35
    jr   nz, jr_007_4DEE                          ; $4DB6: $20 $36

    ld   a, [$D3DF]                               ; $4DB8: $FA $DF $D3
    ld   h, a                                     ; $4DBB: $67
    ld   a, [$D3E0]                               ; $4DBC: $FA $E0 $D3
    ld   l, a                                     ; $4DBF: $6F
    xor  a                                        ; $4DC0: $AF
    ldh  [rNR41], a                               ; $4DC1: $E0 $20
    ld   c, $21                                   ; $4DC3: $0E $21
    ld   b, $02                                   ; $4DC5: $06 $02
    call Call_007_407F                            ; $4DC7: $CD $7F $40
    ld   a, $80                                   ; $4DCA: $3E $80
    ldh  [rNR44], a                               ; $4DCC: $E0 $23
    ld   a, [hl]                                  ; $4DCE: $7E
    cp   $FF                                      ; $4DCF: $FE $FF
    jp   nz, Jump_007_4DE0                        ; $4DD1: $C2 $E0 $4D

    xor  a                                        ; $4DD4: $AF
    ld   [$D371], a                               ; $4DD5: $EA $71 $D3
    ld   a, $FF                                   ; $4DD8: $3E $FF
    ld   [$D3E3], a                               ; $4DDA: $EA $E3 $D3
    jp   Jump_007_4DEE                            ; $4DDD: $C3 $EE $4D


Jump_007_4DE0:
    ld   [$D3CD], a                               ; $4DE0: $EA $CD $D3
    inc  hl                                       ; $4DE3: $23
    ld   a, h                                     ; $4DE4: $7C
    ld   [$D3DF], a                               ; $4DE5: $EA $DF $D3
    ld   a, l                                     ; $4DE8: $7D
    ld   [$D3E0], a                               ; $4DE9: $EA $E0 $D3
    jr   jr_007_4DEE                              ; $4DEC: $18 $00

Jump_007_4DEE:
jr_007_4DEE:
    ret                                           ; $4DEE: $C9


Jump_007_4DEF:
    ld   a, [$D3FE]                               ; $4DEF: $FA $FE $D3
    and  a                                        ; $4DF2: $A7
    jr   z, jr_007_4E17                           ; $4DF3: $28 $22

    ld   a, [$D3FB]                               ; $4DF5: $FA $FB $D3
    ld   c, a                                     ; $4DF8: $4F
    ld   a, $01                                   ; $4DF9: $3E $01
    bit  3, c                                     ; $4DFB: $CB $59
    jr   z, jr_007_4E02                           ; $4DFD: $28 $03

    ld   [$D3A6], a                               ; $4DFF: $EA $A6 $D3

jr_007_4E02:
    bit  2, c                                     ; $4E02: $CB $51
    jr   z, jr_007_4E09                           ; $4E04: $28 $03

    ld   [$D3A7], a                               ; $4E06: $EA $A7 $D3

jr_007_4E09:
    bit  1, c                                     ; $4E09: $CB $49
    jr   z, jr_007_4E10                           ; $4E0B: $28 $03

    ld   [$D3A8], a                               ; $4E0D: $EA $A8 $D3

jr_007_4E10:
    bit  0, c                                     ; $4E10: $CB $41
    jr   z, jr_007_4E17                           ; $4E12: $28 $03

    ld   [$D3A9], a                               ; $4E14: $EA $A9 $D3

jr_007_4E17:
    ld   a, [$D3FB]                               ; $4E17: $FA $FB $D3
    ld   hl, $D3FE                                ; $4E1A: $21 $FE $D3
    or   [hl]                                     ; $4E1D: $B6
    ret  z                                        ; $4E1E: $C8

    ld   [$D3FE], a                               ; $4E1F: $EA $FE $D3
    bit  0, a                                     ; $4E22: $CB $47
    jr   z, jr_007_4E2B                           ; $4E24: $28 $05

    ld   a, $10                                   ; $4E26: $3E $10
    ld   [$D3AE], a                               ; $4E28: $EA $AE $D3

jr_007_4E2B:
    ld   a, [$D3FE]                               ; $4E2B: $FA $FE $D3
    bit  3, a                                     ; $4E2E: $CB $5F
    jr   z, jr_007_4E87                           ; $4E30: $28 $55

    ld   hl, $D3A6                                ; $4E32: $21 $A6 $D3
    dec  [hl]                                     ; $4E35: $35
    jr   nz, jr_007_4E87                          ; $4E36: $20 $4F

    ld   a, [$D3B9]                               ; $4E38: $FA $B9 $D3
    ld   h, a                                     ; $4E3B: $67
    ld   a, [$D3BA]                               ; $4E3C: $FA $BA $D3
    ld   l, a                                     ; $4E3F: $6F
    ld   a, [$D3AE]                               ; $4E40: $FA $AE $D3
    bit  0, a                                     ; $4E43: $CB $47
    jr   nz, jr_007_4E7B                          ; $4E45: $20 $34

    ld   c, $10                                   ; $4E47: $0E $10
    ld   b, $05                                   ; $4E49: $06 $05
    call Call_007_407F                            ; $4E4B: $CD $7F $40

jr_007_4E4E:
    ld   a, [hl]                                  ; $4E4E: $7E
    cp   $FF                                      ; $4E4F: $FE $FF
    jp   nz, Jump_007_4E6D                        ; $4E51: $C2 $6D $4E

    ld   a, [$D3FE]                               ; $4E54: $FA $FE $D3
    res  3, a                                     ; $4E57: $CB $9F
    ld   [$D3FE], a                               ; $4E59: $EA $FE $D3
    xor  a                                        ; $4E5C: $AF
    ldh  [rNR10], a                               ; $4E5D: $E0 $10
    ld   a, [$D3F1]                               ; $4E5F: $FA $F1 $D3
    cp   $01                                      ; $4E62: $FE $01
    jp   z, Jump_007_4E87                         ; $4E64: $CA $87 $4E

    call Call_007_40BD                            ; $4E67: $CD $BD $40
    jp   Jump_007_4E87                            ; $4E6A: $C3 $87 $4E


Jump_007_4E6D:
    ld   [$D3A6], a                               ; $4E6D: $EA $A6 $D3
    inc  hl                                       ; $4E70: $23
    ld   a, h                                     ; $4E71: $7C
    ld   [$D3B9], a                               ; $4E72: $EA $B9 $D3
    ld   a, l                                     ; $4E75: $7D
    ld   [$D3BA], a                               ; $4E76: $EA $BA $D3
    jr   jr_007_4E87                              ; $4E79: $18 $0C

jr_007_4E7B:
    xor  a                                        ; $4E7B: $AF
    ldh  [rNR10], a                               ; $4E7C: $E0 $10
    ld   c, $11                                   ; $4E7E: $0E $11
    ld   b, $04                                   ; $4E80: $06 $04
    call Call_007_407F                            ; $4E82: $CD $7F $40
    jr   jr_007_4E4E                              ; $4E85: $18 $C7

Jump_007_4E87:
jr_007_4E87:
    ld   a, [$D3FE]                               ; $4E87: $FA $FE $D3
    bit  2, a                                     ; $4E8A: $CB $57
    jr   z, jr_007_4ECD                           ; $4E8C: $28 $3F

    ld   hl, $D3A7                                ; $4E8E: $21 $A7 $D3
    dec  [hl]                                     ; $4E91: $35
    jr   nz, jr_007_4ECD                          ; $4E92: $20 $39

    ld   a, [$D3BB]                               ; $4E94: $FA $BB $D3
    ld   h, a                                     ; $4E97: $67
    ld   a, [$D3BC]                               ; $4E98: $FA $BC $D3
    ld   l, a                                     ; $4E9B: $6F
    ld   c, $16                                   ; $4E9C: $0E $16
    ld   b, $04                                   ; $4E9E: $06 $04
    call Call_007_407F                            ; $4EA0: $CD $7F $40
    ld   a, [hl]                                  ; $4EA3: $7E
    cp   $FF                                      ; $4EA4: $FE $FF
    jp   nz, Jump_007_4EBF                        ; $4EA6: $C2 $BF $4E

    ld   a, [$D3FE]                               ; $4EA9: $FA $FE $D3
    res  2, a                                     ; $4EAC: $CB $97
    ld   [$D3FE], a                               ; $4EAE: $EA $FE $D3
    ld   a, [$D3F1]                               ; $4EB1: $FA $F1 $D3
    cp   $01                                      ; $4EB4: $FE $01
    jp   z, Jump_007_4ECD                         ; $4EB6: $CA $CD $4E

    call Call_007_40D7                            ; $4EB9: $CD $D7 $40
    jp   Jump_007_4ECD                            ; $4EBC: $C3 $CD $4E


Jump_007_4EBF:
    ld   [$D3A7], a                               ; $4EBF: $EA $A7 $D3
    inc  hl                                       ; $4EC2: $23
    ld   a, h                                     ; $4EC3: $7C
    ld   [$D3BB], a                               ; $4EC4: $EA $BB $D3
    ld   a, l                                     ; $4EC7: $7D
    ld   [$D3BC], a                               ; $4EC8: $EA $BC $D3
    jr   jr_007_4ECD                              ; $4ECB: $18 $00

Jump_007_4ECD:
jr_007_4ECD:
    ld   a, [$D3FE]                               ; $4ECD: $FA $FE $D3
    bit  1, a                                     ; $4ED0: $CB $4F
    jp   z, Jump_007_4F4E                         ; $4ED2: $CA $4E $4F

    ld   hl, $D3A8                                ; $4ED5: $21 $A8 $D3
    dec  [hl]                                     ; $4ED8: $35
    jp   nz, Jump_007_4F4E                        ; $4ED9: $C2 $4E $4F

    ld   a, [$D3BD]                               ; $4EDC: $FA $BD $D3
    ld   h, a                                     ; $4EDF: $67
    ld   a, [$D3BE]                               ; $4EE0: $FA $BE $D3
    ld   l, a                                     ; $4EE3: $6F
    ld   a, [hl+]                                 ; $4EE4: $2A
    push hl                                       ; $4EE5: $E5
    cp   $FF                                      ; $4EE6: $FE $FF
    jr   z, jr_007_4F2E                           ; $4EE8: $28 $44

jr_007_4EEA:
    pop  hl                                       ; $4EEA: $E1
    ld   a, $80                                   ; $4EEB: $3E $80
    ldh  [rNR30], a                               ; $4EED: $E0 $1A
    ld   c, $1B                                   ; $4EEF: $0E $1B
    ld   b, $04                                   ; $4EF1: $06 $04
    call Call_007_407F                            ; $4EF3: $CD $7F $40
    ld   a, [hl]                                  ; $4EF6: $7E
    cp   $FF                                      ; $4EF7: $FE $FF
    jr   nz, jr_007_4F20                          ; $4EF9: $20 $25

    ld   a, [$D3FE]                               ; $4EFB: $FA $FE $D3
    res  1, a                                     ; $4EFE: $CB $8F
    ld   [$D3FE], a                               ; $4F00: $EA $FE $D3
    ld   a, [$D3F1]                               ; $4F03: $FA $F1 $D3
    cp   $01                                      ; $4F06: $FE $01
    jp   z, Jump_007_4F0E                         ; $4F08: $CA $0E $4F

    call Call_007_40F0                            ; $4F0B: $CD $F0 $40

Jump_007_4F0E:
    ld   a, $00                                   ; $4F0E: $3E $00
    ldh  [rNR30], a                               ; $4F10: $E0 $1A
    ldh  [rNR31], a                               ; $4F12: $E0 $1B
    ld   hl, $D400                                ; $4F14: $21 $00 $D4
    ld   c, $30                                   ; $4F17: $0E $30
    ld   b, $10                                   ; $4F19: $06 $10
    call Call_007_407F                            ; $4F1B: $CD $7F $40
    jr   jr_007_4F4E                              ; $4F1E: $18 $2E

jr_007_4F20:
    ld   [$D3A8], a                               ; $4F20: $EA $A8 $D3
    inc  hl                                       ; $4F23: $23
    ld   a, h                                     ; $4F24: $7C
    ld   [$D3BD], a                               ; $4F25: $EA $BD $D3
    ld   a, l                                     ; $4F28: $7D
    ld   [$D3BE], a                               ; $4F29: $EA $BE $D3
    jr   jr_007_4F4E                              ; $4F2C: $18 $20

jr_007_4F2E:
    ld   a, $00                                   ; $4F2E: $3E $00
    ldh  [rNR30], a                               ; $4F30: $E0 $1A
    xor  a                                        ; $4F32: $AF
    ldh  [rNR31], a                               ; $4F33: $E0 $1B
    ld   a, [$D3C1]                               ; $4F35: $FA $C1 $D3
    ld   h, a                                     ; $4F38: $67
    ld   a, [$D3C2]                               ; $4F39: $FA $C2 $D3
    ld   l, a                                     ; $4F3C: $6F
    ld   c, $30                                   ; $4F3D: $0E $30
    ld   b, $10                                   ; $4F3F: $06 $10
    call Call_007_407F                            ; $4F41: $CD $7F $40
    ld   a, h                                     ; $4F44: $7C
    ld   [$D3C1], a                               ; $4F45: $EA $C1 $D3
    ld   a, l                                     ; $4F48: $7D
    ld   [$D3C2], a                               ; $4F49: $EA $C2 $D3
    jr   jr_007_4EEA                              ; $4F4C: $18 $9C

Jump_007_4F4E:
jr_007_4F4E:
    ld   a, [$D3FE]                               ; $4F4E: $FA $FE $D3
    bit  0, a                                     ; $4F51: $CB $47
    jr   z, jr_007_4FAB                           ; $4F53: $28 $56

    ld   hl, $D3A9                                ; $4F55: $21 $A9 $D3
    dec  [hl]                                     ; $4F58: $35
    jr   nz, jr_007_4FAB                          ; $4F59: $20 $50

    ld   a, [$D3BF]                               ; $4F5B: $FA $BF $D3
    ld   h, a                                     ; $4F5E: $67
    ld   a, [$D3C0]                               ; $4F5F: $FA $C0 $D3
    ld   l, a                                     ; $4F62: $6F
    ld   a, [$D3AE]                               ; $4F63: $FA $AE $D3
    bit  4, a                                     ; $4F66: $CB $67
    jr   nz, jr_007_4F9B                          ; $4F68: $20 $31

    ld   c, $20                                   ; $4F6A: $0E $20
    ld   b, $04                                   ; $4F6C: $06 $04
    call Call_007_407F                            ; $4F6E: $CD $7F $40

jr_007_4F71:
    ld   a, [hl]                                  ; $4F71: $7E
    cp   $FF                                      ; $4F72: $FE $FF
    jp   nz, Jump_007_4F8D                        ; $4F74: $C2 $8D $4F

    ld   a, [$D3FE]                               ; $4F77: $FA $FE $D3
    res  0, a                                     ; $4F7A: $CB $87
    ld   [$D3FE], a                               ; $4F7C: $EA $FE $D3
    ld   a, [$D3F1]                               ; $4F7F: $FA $F1 $D3
    cp   $01                                      ; $4F82: $FE $01
    jp   z, Jump_007_4FAB                         ; $4F84: $CA $AB $4F

    call Call_007_4107                            ; $4F87: $CD $07 $41
    jp   Jump_007_4FAB                            ; $4F8A: $C3 $AB $4F


Jump_007_4F8D:
    ld   [$D3A9], a                               ; $4F8D: $EA $A9 $D3
    inc  hl                                       ; $4F90: $23
    ld   a, h                                     ; $4F91: $7C
    ld   [$D3BF], a                               ; $4F92: $EA $BF $D3
    ld   a, l                                     ; $4F95: $7D
    ld   [$D3C0], a                               ; $4F96: $EA $C0 $D3
    jr   jr_007_4FAB                              ; $4F99: $18 $10

jr_007_4F9B:
    xor  a                                        ; $4F9B: $AF
    ldh  [rNR41], a                               ; $4F9C: $E0 $20
    ld   c, $21                                   ; $4F9E: $0E $21
    ld   b, $02                                   ; $4FA0: $06 $02
    call Call_007_407F                            ; $4FA2: $CD $7F $40
    ld   a, $80                                   ; $4FA5: $3E $80
    ldh  [rNR44], a                               ; $4FA7: $E0 $23
    jr   jr_007_4F71                              ; $4FA9: $18 $C6

Jump_007_4FAB:
jr_007_4FAB:
    ld   hl, $D3FE                                ; $4FAB: $21 $FE $D3
    ld   a, [hl]                                  ; $4FAE: $7E
    cp   $00                                      ; $4FAF: $FE $00
    ret  nz                                       ; $4FB1: $C0

    xor  a                                        ; $4FB2: $AF
    ld   [$D361], a                               ; $4FB3: $EA $61 $D3
    ld   [$D3AE], a                               ; $4FB6: $EA $AE $D3
    ld   [$D3FB], a                               ; $4FB9: $EA $FB $D3
    ld   a, $FF                                   ; $4FBC: $3E $FF
    ld   [$D3E3], a                               ; $4FBE: $EA $E3 $D3
    ret                                           ; $4FC1: $C9


Data_007_4FC2:
    add  b                                        ; $4FC2: $80
    pop  af                                       ; $4FC3: $F1
    ld   [hl], d                                  ; $4FC4: $72
    add  [hl]                                     ; $4FC5: $86
    rlca                                          ; $4FC6: $07
    add  b                                        ; $4FC7: $80
    pop  af                                       ; $4FC8: $F1
    or   d                                        ; $4FC9: $B2
    add  [hl]                                     ; $4FCA: $86
    rlca                                          ; $4FCB: $07
    add  b                                        ; $4FCC: $80
    pop  af                                       ; $4FCD: $F1
    ld   b, $87                                   ; $4FCE: $06 $87
    rlca                                          ; $4FD0: $07
    add  b                                        ; $4FD1: $80
    push af                                       ; $4FD2: $F5

jr_007_4FD3:
    add  hl, sp                                   ; $4FD3: $39
    add  a                                        ; $4FD4: $87
    inc  h                                        ; $4FD5: $24
    add  b                                        ; $4FD6: $80
    ld   [$8739], sp                              ; $4FD7: $08 $39 $87
    rst  $38                                      ; $4FDA: $FF

Data_007_4FDB:
    nop                                           ; $4FDB: $00
    nop                                           ; $4FDC: $00
    pop  af                                       ; $4FDD: $F1
    ld   a, [bc]                                  ; $4FDE: $0A
    add  [hl]                                     ; $4FDF: $86
    rlca                                          ; $4FE0: $07
    nop                                           ; $4FE1: $00
    nop                                           ; $4FE2: $00
    pop  af                                       ; $4FE3: $F1
    ld   [hl], d                                  ; $4FE4: $72
    add  [hl]                                     ; $4FE5: $86
    rlca                                          ; $4FE6: $07
    nop                                           ; $4FE7: $00
    nop                                           ; $4FE8: $00
    pop  af                                       ; $4FE9: $F1
    or   d                                        ; $4FEA: $B2
    add  [hl]                                     ; $4FEB: $86
    rlca                                          ; $4FEC: $07
    nop                                           ; $4FED: $00
    nop                                           ; $4FEE: $00
    push af                                       ; $4FEF: $F5
    rst  $30                                      ; $4FF0: $F7
    add  [hl]                                     ; $4FF1: $86
    inc  h                                        ; $4FF2: $24
    nop                                           ; $4FF3: $00
    nop                                           ; $4FF4: $00
    ld   [$8706], sp                              ; $4FF5: $08 $06 $87
    rst  $38                                      ; $4FF8: $FF

Data_007_4FF9:
    rst  $38                                      ; $4FF9: $FF
    nop                                           ; $4FFA: $00
    jr   nz, @+$65                                ; $4FFB: $20 $63

    add  l                                        ; $4FFD: $85
    rlca                                          ; $4FFE: $07
    nop                                           ; $4FFF: $00
    nop                                           ; $5000: $00
    DB   $20, $0A                                 ; $5001: data, not code

    add  [hl]                                     ; $5003: $86
    rlca                                          ; $5004: $07
    nop                                           ; $5005: $00
    nop                                           ; $5006: $00
    DB   $20, $72                                 ; $5007: data, not code

    add  [hl]                                     ; $5009: $86
    rlca                                          ; $500A: $07
    nop                                           ; $500B: $00
    nop                                           ; $500C: $00

jr_007_500D:
    DB   $20, $C4                                 ; $500D: data, not code

    add  [hl]                                     ; $500F: $86
    inc  h                                        ; $5010: $24
    xor  $00                                      ; $5011: $EE $00
    nop                                           ; $5013: $00
    ld   a, [bc]                                  ; $5014: $0A
    add  [hl]                                     ; $5015: $86
    rst  $38                                      ; $5016: $FF

Data_007_5017:
    nop                                           ; $5017: $00
    nop                                           ; $5018: $00
    add  hl, sp                                   ; $5019: $39
    ld   [$FF00], sp                              ; $501A: $08 $00 $FF

Data_007_501D:
    add  b                                        ; $501D: $80
    pop  af                                       ; $501E: $F1
    ld   [hl], d                                  ; $501F: $72
    add  [hl]                                     ; $5020: $86
    ld   b, $80                                   ; $5021: $06 $80
    pop  af                                       ; $5023: $F1
    or   d                                        ; $5024: $B2
    add  [hl]                                     ; $5025: $86
    ld   b, $80                                   ; $5026: $06 $80
    pop  af                                       ; $5028: $F1
    ld   b, $87                                   ; $5029: $06 $87
    ld   b, $80                                   ; $502B: $06 $80
    pop  af                                       ; $502D: $F1
    or   d                                        ; $502E: $B2
    add  [hl]                                     ; $502F: $86
    ld   b, $80                                   ; $5030: $06 $80
    pop  af                                       ; $5032: $F1
    ld   b, $87                                   ; $5033: $06 $87
    ld   b, $80                                   ; $5035: $06 $80
    pop  af                                       ; $5037: $F1
    add  hl, sp                                   ; $5038: $39
    add  a                                        ; $5039: $87
    ld   b, $80                                   ; $503A: $06 $80
    pop  af                                       ; $503C: $F1
    dec  l                                        ; $503D: $2D
    add  a                                        ; $503E: $87
    ld   b, $80                                   ; $503F: $06 $80
    pop  af                                       ; $5041: $F1
    ld   b, $87                                   ; $5042: $06 $87
    ld   b, $80                                   ; $5044: $06 $80
    pop  af                                       ; $5046: $F1
    dec  l                                        ; $5047: $2D
    add  a                                        ; $5048: $87
    ld   b, $80                                   ; $5049: $06 $80
    push af                                       ; $504B: $F5
    ld   e, c                                     ; $504C: $59
    add  a                                        ; $504D: $87
    inc  h                                        ; $504E: $24
    add  b                                        ; $504F: $80
    ld   [$8739], sp                              ; $5050: $08 $39 $87
    rst  $38                                      ; $5053: $FF

Data_007_5054:
    nop                                           ; $5054: $00
    nop                                           ; $5055: $00
    pop  af                                       ; $5056: $F1
    ld   a, [bc]                                  ; $5057: $0A
    add  [hl]                                     ; $5058: $86
    ld   b, $00                                   ; $5059: $06 $00
    nop                                           ; $505B: $00
    pop  af                                       ; $505C: $F1
    ld   [hl], d                                  ; $505D: $72
    add  [hl]                                     ; $505E: $86
    ld   b, $00                                   ; $505F: $06 $00
    nop                                           ; $5061: $00
    pop  af                                       ; $5062: $F1
    or   d                                        ; $5063: $B2
    add  [hl]                                     ; $5064: $86
    ld   b, $00                                   ; $5065: $06 $00
    nop                                           ; $5067: $00
    pop  af                                       ; $5068: $F1
    ld   [hl], d                                  ; $5069: $72

jr_007_506A:
    add  [hl]                                     ; $506A: $86
    ld   b, $00                                   ; $506B: $06 $00
    nop                                           ; $506D: $00
    pop  af                                       ; $506E: $F1
    or   d                                        ; $506F: $B2
    add  [hl]                                     ; $5070: $86
    ld   b, $00                                   ; $5071: $06 $00
    nop                                           ; $5073: $00
    pop  af                                       ; $5074: $F1
    ld   b, $87                                   ; $5075: $06 $87
    ld   b, $00                                   ; $5077: $06 $00
    nop                                           ; $5079: $00
    pop  af                                       ; $507A: $F1

jr_007_507B:
    ld   b, $87                                   ; $507B: $06 $87
    ld   b, $00                                   ; $507D: $06 $00
    nop                                           ; $507F: $00
    pop  af                                       ; $5080: $F1
    DB   $C4, $86, $06                            ; $5081: data, not code
    nop                                           ; $5084: $00
    nop                                           ; $5085: $00
    pop  af                                       ; $5086: $F1
    ld   b, $87                                   ; $5087: $06 $87
    ld   b, $00                                   ; $5089: $06 $00
    nop                                           ; $508B: $00
    push af                                       ; $508C: $F5
    add  hl, sp                                   ; $508D: $39

jr_007_508E:
    add  a                                        ; $508E: $87
    inc  h                                        ; $508F: $24
    nop                                           ; $5090: $00
    nop                                           ; $5091: $00
    ld   [$8706], sp                              ; $5092: $08 $06 $87
    rst  $38                                      ; $5095: $FF

Data_007_5096:
    rst  $38                                      ; $5096: $FF
    nop                                           ; $5097: $00
    jr   nz, @+$65                                ; $5098: $20 $63

    add  l                                        ; $509A: $85
    ld   b, $00                                   ; $509B: $06 $00
    nop                                           ; $509D: $00
    DB   $20, $0A                                 ; $509E: data, not code

    add  [hl]                                     ; $50A0: $86
    ld   b, $00                                   ; $50A1: $06 $00
    nop                                           ; $50A3: $00
    jr   nz, @+$74                                ; $50A4: $20 $72

    add  [hl]                                     ; $50A6: $86
    ld   b, $00                                   ; $50A7: $06 $00
    nop                                           ; $50A9: $00

jr_007_50AA:
    DB   $20, $0A                                 ; $50AA: data, not code

    add  [hl]                                     ; $50AC: $86
    ld   b, $00                                   ; $50AD: $06 $00
    nop                                           ; $50AF: $00
    jr   nz, @+$74                                ; $50B0: $20 $72

    add  [hl]                                     ; $50B2: $86
    ld   b, $00                                   ; $50B3: $06 $00
    nop                                           ; $50B5: $00

jr_007_50B6:
    DB   $20, $B2                                 ; $50B6: data, not code

    add  [hl]                                     ; $50B8: $86
    ld   b, $00                                   ; $50B9: $06 $00
    nop                                           ; $50BB: $00
    jr   nz, @-$3A                                ; $50BC: $20 $C4

    add  [hl]                                     ; $50BE: $86
    ld   b, $00                                   ; $50BF: $06 $00
    nop                                           ; $50C1: $00
    jr   nz, @+$5D                                ; $50C2: $20 $5B

    add  [hl]                                     ; $50C4: $86
    ld   b, $00                                   ; $50C5: $06 $00
    nop                                           ; $50C7: $00
    DB   $20, $C4                                 ; $50C8: data, not code

    add  [hl]                                     ; $50CA: $86
    ld   b, $00                                   ; $50CB: $06 $00
    nop                                           ; $50CD: $00
    DB   $20, $06                                 ; $50CE: data, not code

    add  a                                        ; $50D0: $87
    inc  h                                        ; $50D1: $24
    xor  $00                                      ; $50D2: $EE $00
    nop                                           ; $50D4: $00
    ld   a, [bc]                                  ; $50D5: $0A

jr_007_50D6:
    add  [hl]                                     ; $50D6: $86
    rst  $38                                      ; $50D7: $FF

Data_007_50D8:
    nop                                           ; $50D8: $00
    nop                                           ; $50D9: $00
    ld   e, d                                     ; $50DA: $5A
    ld   [$FF00], sp                              ; $50DB: $08 $00 $FF

Data_007_50DE:
    DB   $80, $F1, $72, $86, $06, $80, $F1, $B2, $86, $06, $80, $F1, $06, $87, $06, $80
    DB   $F1, $B2, $86, $06, $80, $F1, $06, $87, $06, $80, $F1, $39, $87, $06, $80, $F1
    DB   $06, $87, $06, $80, $F1, $39, $87, $06, $80, $F1, $59, $87, $06, $80, $F1, $39
    DB   $87, $06, $80, $F1, $59, $87, $06, $80, $F1, $83, $87, $06, $80, $F1, $7B, $87
    DB   $06, $80, $F1, $59, $87, $06, $80, $F1, $7B, $87, $06, $80, $F5, $90, $87, $24
    DB   $80, $08, $90, $87, $FF

Data_007_5133:
    DB   $00, $00, $F1, $0A, $86, $06, $00, $00, $F1, $72, $86
    DB   $06, $00, $00, $F1, $B2, $86, $06, $00, $00, $F1, $72, $86, $06, $00, $00, $F1
    DB   $B2, $86, $06, $00, $00, $F1, $06, $87, $06, $00, $00, $F1, $B2, $86, $06, $00
    DB   $00, $F1, $06, $87, $06, $00, $00, $F1, $39, $87, $06, $00, $00, $F1, $06, $87
    DB   $06, $00, $00, $F1, $39, $87, $06, $00, $00, $F1, $59, $87, $06, $00, $00, $F1
    DB   $59, $87, $06, $00, $00, $F1, $21, $87, $06, $00, $00, $F1, $59, $87, $06, $00
    DB   $00, $F5, $7B, $87, $24, $00, $00, $08, $7B, $87, $FF

Data_007_5199:
    DB   $FF, $00, $20, $63, $85
    DB   $06, $00, $00, $20, $0A, $86, $06, $00, $00, $20, $72, $86, $06, $00, $00, $20
    DB   $0A, $86, $06, $00, $00, $20, $72, $86, $06, $00, $00, $20, $B2, $86, $06, $00
    DB   $00, $20, $72, $86, $06, $00, $00, $20, $B2, $86, $06, $00, $00, $20, $06, $87
    DB   $06, $00, $00, $20, $B2, $86, $06, $00, $00, $20, $06, $87, $06, $00, $00, $20
    DB   $39, $87, $06, $00, $00, $20, $21, $87, $06, $00, $00, $20, $F7, $86, $06, $00
    DB   $00, $20, $21, $87, $06, $00, $00, $20, $59, $87, $24, $EE, $00, $00, $59, $87
    DB   $FF

Data_007_51FF:
    DB   $08, $00, $7E, $08, $00, $FF

Data_007_5205:
    DB   $00, $C0, $A0, $9D, $87, $01, $00, $C0, $50
    DB   $B6, $87, $01, $00, $C0, $A0, $9D, $87, $01, $00, $C0, $50, $B6, $87, $01, $00
    DB   $C0, $A1, $7B, $87, $04, $00, $00, $08, $72, $86, $FF

Data_007_5229:
    DB   $80, $F0, $89, $86, $04
    DB   $80, $F0, $06, $87, $04, $80, $F0, $44, $87, $04, $80, $40, $89, $86, $04, $80
    DB   $30, $06, $87, $04, $80, $20, $44, $87, $04, $00, $08, $72, $86, $FF

Data_007_524C:
    DB   $F1, $5A
    DB   $01, $08, $5A, $FF

Data_007_5252:
    dec  de                                       ; $5252: $1B
    add  b                                        ; $5253: $80
    call nc, $8706                                ; $5254: $D4 $06 $87
    ld   [$8000], sp                              ; $5257: $08 $00 $80
    ld   [$87C1], sp                              ; $525A: $08 $C1 $87
    rst  $38                                      ; $525D: $FF

Data_007_525E:
    DB   $1A, $80, $F0, $AC, $87, $04, $1A, $80, $F0, $C1, $87, $04, $1A, $80, $F0, $D1
    DB   $87, $04, $1A, $80, $F0, $DF, $87, $04, $17, $80, $F0, $B6, $87, $04, $17, $80
    DB   $F0, $AC, $87, $04, $17, $80, $F0, $A2, $87, $04, $17, $80, $F0, $9D, $87, $04
    DB   $17, $80, $F0, $90, $87, $04, $17, $80, $F0, $83, $87, $04, $17, $80, $F0, $7B
    DB   $87, $04, $17, $80, $F0, $6B, $87, $04, $17, $80, $F0, $59, $87, $04, $17, $80
    DB   $F0, $4F, $87, $04, $17, $80, $F0, $39, $87, $04, $17, $80, $F0, $2D, $87, $04
    DB   $17, $80, $F0, $14, $87, $04, $17, $80, $F0, $F7, $86, $04, $17, $80, $F0, $E7
    DB   $86, $04, $17, $80, $F0, $C4, $86, $04, $17, $80, $F0, $B5, $86, $04, $17, $80
    DB   $F0, $CE, $85, $04, $00, $80, $08, $27, $86, $FF

Data_007_52E8:
    DB   $1F, $80, $8F, $AC, $87, $01
    DB   $17, $80, $8F, $39, $87, $01, $00, $80, $10, $83, $87, $01, $1F, $80, $8F, $B6
    DB   $87, $01, $17, $80, $8F, $4A, $87, $01, $00, $80, $10, $83, $87, $01, $1F, $80
    DB   $8F, $BE, $87, $01, $17, $80, $8F, $59, $87, $01, $00, $80, $10, $83, $87, $01
    DB   $1F, $80, $8F, $C4, $87, $01, $17, $80, $8F, $6B, $87, $01, $00, $80, $10, $83
    DB   $87, $01, $1F, $80, $8F, $CB, $87, $01, $17, $80, $8F, $7B, $87, $01, $00, $80
    DB   $10, $83, $87, $01, $1F, $80, $8F, $D1, $87, $01, $17, $80, $8F, $8A, $87, $01
    DB   $1F, $80, $8F, $AC, $87, $01, $17, $80, $8F, $39, $87, $01, $00, $80, $10, $83
    DB   $87, $01, $1F, $80, $8F, $B6, $87, $01, $17, $80, $8F, $4A, $87, $01, $00, $80
    DB   $10, $83, $87, $01, $1F, $80, $8F, $BE, $87, $01, $17, $80, $8F, $59, $87, $01
    DB   $00, $80, $10, $83, $87, $01, $1F, $80, $8F, $C4, $87, $01, $17, $80, $8F, $6B
    DB   $87, $01, $00, $80, $10, $83, $87, $01, $1F, $80, $8F, $CB, $87, $01, $17, $80
    DB   $8F, $7B, $87, $01, $00, $80, $10, $83, $87, $01, $1F, $80, $8F, $D1, $87, $01
    DB   $17, $80, $8F, $8A, $87, $01, $00, $80, $08, $DF, $87, $FF

Data_007_53BA:
    ldh  a, [c]                                   ; $53BA: $F2
    ld   d, h                                     ; $53BB: $54
    dec  b                                        ; $53BC: $05
    nop                                           ; $53BD: $00
    nop                                           ; $53BE: $00
    ld   bc, $5482                                ; $53BF: $01 $82 $54
    inc  bc                                       ; $53C2: $03
    nop                                           ; $53C3: $00
    nop                                           ; $53C4: $00
    rst  $38                                      ; $53C5: $FF

Data_007_53C6:
    DB   $F3, $55, $05, $00, $55, $01, $F3, $55, $05, $82, $55, $03, $00, $00, $FF

Data_007_53D5:
    DB   $F3
    DB   $56, $05, $00, $56, $01, $F3, $56, $05, $00, $56, $01, $F3, $56, $05, $00, $56
    DB   $01, $F3, $56, $05, $82, $55, $03, $00, $00, $FF

Data_007_53F0:
    DB   $1F, $8F, $4F, $42, $C6, $01
    DB   $17, $8F, $F1, $21, $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_5402:
    rra                                           ; $5402: $1F
    adc  a                                        ; $5403: $8F
    ld   c, a                                     ; $5404: $4F
    ld   a, [bc]                                  ; $5405: $0A
    add  $01                                      ; $5406: $C6 $01
    rla                                           ; $5408: $17
    adc  a                                        ; $5409: $8F
    pop  af                                       ; $540A: $F1
    ld   b, $C7                                   ; $540B: $06 $C7
    ld   [bc], a                                  ; $540D: $02
    nop                                           ; $540E: $00
    nop                                           ; $540F: $00
    ld   [$8F00], sp                              ; $5410: $08 $00 $8F
    rst  $38                                      ; $5413: $FF

Data_007_5414:
    DB   $1F, $8F, $4F, $72, $86, $01, $17, $8F, $F1, $39, $87, $02, $00, $00, $08, $00
    DB   $8F, $FF

Data_007_5426:
    DB   $1F, $8F, $4F, $9E, $86, $01, $17, $8F, $F1, $4F, $87, $02, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_5438:
    DB   $1F, $8F, $4F, $C4, $86, $01, $17, $8F, $F1, $62, $87, $02
    DB   $00, $00, $08, $00, $8F, $01, $1F, $8F, $3B, $0A, $C6, $01, $17, $8F, $B1, $06
    DB   $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_545C:
    DB   $1F, $8F, $4F, $E7, $86, $01, $17, $8F
    DB   $F1, $73, $87, $02, $00, $00, $08, $00, $8F, $01, $1F, $8F, $3B, $42, $C6, $01
    DB   $17, $8F, $B1, $21, $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_5480:
    DB   $1F, $8F, $4F, $06
    DB   $C7, $01, $17, $8F, $F1, $83, $C7, $02, $00, $00, $08, $00, $8F, $01, $1F, $8F
    DB   $3B, $72, $C6, $01, $17, $8F, $B1, $39, $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_54A4:
    DB   $1F, $8F, $4F, $21, $C7, $01, $17, $8F, $F1, $90, $C7, $02, $00, $00, $08, $00
    DB   $8F, $01, $1F, $8F, $3B, $9E, $C6, $01, $17, $8F, $B1, $4F, $C7, $02, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_54C8:
    DB   $1F, $8F, $4F, $39, $C7, $01, $17, $8F, $F1, $9D, $C7, $02
    DB   $00, $00, $08, $00, $8F, $01, $1F, $8F, $3B, $C4, $C6, $01, $17, $8F, $B1, $62
    DB   $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_54EC:
    DB   $1F, $8F, $4F, $4F, $C7, $01, $17, $8F
    DB   $F1, $A7, $C7, $02, $00, $00, $08, $00, $8F, $01, $1F, $8F, $3B, $E7, $C6, $01
    DB   $17, $8F, $B1, $73, $C7, $02, $00, $00, $08, $00, $8F, $FF

Data_007_5510:
    nop                                           ; $5510: $00
    adc  a                                        ; $5511: $8F
    ldh  a, [$FF2D]                               ; $5512: $F0 $2D
    rst  $00                                      ; $5514: $C7
    ld   bc, $0000                                ; $5515: $01 $00 $00
    ld   [$8F00], sp                              ; $5518: $08 $00 $8F
    dec  b                                        ; $551B: $05
    nop                                           ; $551C: $00
    adc  a                                        ; $551D: $8F
    ldh  a, [$FF97]                               ; $551E: $F0 $97
    rst  $00                                      ; $5520: $C7
    ld   bc, $0000                                ; $5521: $01 $00 $00
    ld   [$8F00], sp                              ; $5524: $08 $00 $8F
    dec  b                                        ; $5527: $05
    nop                                           ; $5528: $00
    adc  a                                        ; $5529: $8F
    ldh  a, [$FF2D]                               ; $552A: $F0 $2D
    rst  $00                                      ; $552C: $C7
    ld   bc, $0000                                ; $552D: $01 $00 $00
    ld   [$8F00], sp                              ; $5530: $08 $00 $8F
    rst  $38                                      ; $5533: $FF

Data_007_5534:
    DB   $00, $8F, $F0, $44, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $A2
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $44, $C7, $01, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_5558:
    DB   $00, $8F, $F0, $59, $C7, $01, $00, $00, $08, $00, $8F, $05
    DB   $00, $8F, $F0, $AC, $C7, $01, $00, $00, $08, $00, $8F, $05

    nop                                           ; $5570: $00
    adc  a                                        ; $5571: $8F
    ldh  a, [$FF59]                               ; $5572: $F0 $59
    rst  $00                                      ; $5574: $C7
    ld   bc, $0000                                ; $5575: $01 $00 $00
    ld   [$8F00], sp                              ; $5578: $08 $00 $8F
    rst  $38                                      ; $557B: $FF

Data_007_557C:
    DB   $00, $8F, $F0, $62, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $B1
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $62, $C7, $01, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_55A0:
    DB   $00, $8F, $F0, $73, $C7, $01, $00, $00, $08, $00, $8F, $05
    DB   $00, $8F, $F0, $BA, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $73
    DB   $C7, $01, $00, $00, $08, $00, $8F, $FF

Data_007_55C4:
    DB   $00, $8F, $F0, $83, $C7, $01, $00, $00
    DB   $08, $00, $8F, $05, $00, $8F, $F0, $C1, $C7, $01, $00, $00, $08, $00, $8F, $05
    DB   $00, $8F, $F0, $83, $C7, $01, $00, $00, $08, $00, $8F, $FF

Data_007_55E8:
    DB   $00, $8F, $F0, $90
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $C8, $C7, $01, $00, $00
    DB   $08, $00, $8F, $05, $00, $8F, $F0, $90, $C7, $01, $00, $00, $08, $00, $8F, $FF

Data_007_560C:
    DB   $00, $8F, $F0, $97, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $CB
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05

    nop                                           ; $5624: $00
    adc  a                                        ; $5625: $8F
    ldh  a, [$FF97]                               ; $5626: $F0 $97
    rst  $00                                      ; $5628: $C7
    ld   bc, $0000                                ; $5629: $01 $00 $00
    ld   [$8F00], sp                              ; $562C: $08 $00 $8F
    rst  $38                                      ; $562F: $FF

Data_007_5630:
    DB   $00, $8F, $F0, $A2, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $D1
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05

    nop                                           ; $5648: $00
    adc  a                                        ; $5649: $8F
    ldh  a, [$FFA2]                               ; $564A: $F0 $A2
    rst  $00                                      ; $564C: $C7
    ld   bc, $0000                                ; $564D: $01 $00 $00
    ld   [$8F00], sp                              ; $5650: $08 $00 $8F
    rst  $38                                      ; $5653: $FF

Data_007_5654:
    DB   $00, $8F, $F0, $AC, $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $D6
    DB   $C7, $01, $00, $00, $08, $00, $8F, $05, $00, $8F, $F0, $AC, $C7, $01, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_5678:
    nop                                           ; $5678: $00
    add  b                                        ; $5679: $80
    ldh  a, [$FFE5]                               ; $567A: $F0 $E5
    add  h                                        ; $567C: $84
    inc  bc                                       ; $567D: $03
    nop                                           ; $567E: $00
    nop                                           ; $567F: $00
    ld   [$8F00], sp                              ; $5680: $08 $00 $8F
    inc  b                                        ; $5683: $04
    nop                                           ; $5684: $00
    add  b                                        ; $5685: $80
    ldh  a, [$FFE5]                               ; $5686: $F0 $E5
    add  h                                        ; $5688: $84
    inc  bc                                       ; $5689: $03
    nop                                           ; $568A: $00
    nop                                           ; $568B: $00
    ld   [$8F00], sp                              ; $568C: $08 $00 $8F
    inc  b                                        ; $568F: $04
    nop                                           ; $5690: $00
    add  b                                        ; $5691: $80
    ldh  a, [$FFE5]                               ; $5692: $F0 $E5
    add  h                                        ; $5694: $84
    inc  bc                                       ; $5695: $03
    nop                                           ; $5696: $00
    nop                                           ; $5697: $00
    ld   [$8F00], sp                              ; $5698: $08 $00 $8F
    rst  $38                                      ; $569B: $FF

Data_007_569C:
    DB   $91, $3D, $02, $08, $8F, $05, $91, $3D, $02, $08, $8F, $05, $91, $3D, $02, $08
    DB   $8F, $05, $08, $8F, $FF

Data_007_56B1:
    DB   $91, $3D, $02, $08, $8F, $03, $91, $3D, $02, $08, $8F
    DB   $03, $91, $3D, $02, $08, $8F, $03, $91, $3D, $02, $08, $8F, $03, $08, $8F, $FF

Data_007_56CC:
    DB   $00, $80, $F0, $3B, $85, $03, $00, $00, $08, $00, $8F, $04, $00, $80, $F0, $3B
    DB   $85, $03

    nop                                           ; $56DE: $00
    nop                                           ; $56DF: $00
    ld   [$8F00], sp                              ; $56E0: $08 $00 $8F
    inc  b                                        ; $56E3: $04
    nop                                           ; $56E4: $00
    add  b                                        ; $56E5: $80
    ldh  a, [$FF3B]                               ; $56E6: $F0 $3B
    add  l                                        ; $56E8: $85
    inc  bc                                       ; $56E9: $03
    nop                                           ; $56EA: $00
    nop                                           ; $56EB: $00
    ld   [$8F00], sp                              ; $56EC: $08 $00 $8F
    rst  $38                                      ; $56EF: $FF

Data_007_56F0:
    DB   $00, $80, $F0, $89, $85, $03, $00, $00, $08, $00, $8F, $04, $00, $80, $F0, $89
    DB   $85, $03

    nop                                           ; $5702: $00
    nop                                           ; $5703: $00
    ld   [$8F00], sp                              ; $5704: $08 $00 $8F
    inc  b                                        ; $5707: $04
    nop                                           ; $5708: $00
    add  b                                        ; $5709: $80
    ldh  a, [$FF89]                               ; $570A: $F0 $89
    add  l                                        ; $570C: $85
    inc  bc                                       ; $570D: $03
    nop                                           ; $570E: $00
    nop                                           ; $570F: $00
    ld   [$8F00], sp                              ; $5710: $08 $00 $8F
    rst  $38                                      ; $5713: $FF

Data_007_5714:
    DB   $00, $80, $F0, $AC, $85, $03, $00, $00, $08, $00, $8F, $04, $00, $80, $F0, $AC
    DB   $85, $03

    nop                                           ; $5726: $00
    nop                                           ; $5727: $00
    ld   [$8F00], sp                              ; $5728: $08 $00 $8F
    inc  b                                        ; $572B: $04
    nop                                           ; $572C: $00
    add  b                                        ; $572D: $80
    ldh  a, [$FFAC]                               ; $572E: $F0 $AC
    add  l                                        ; $5730: $85
    inc  bc                                       ; $5731: $03
    nop                                           ; $5732: $00
    nop                                           ; $5733: $00
    ld   [$8F00], sp                              ; $5734: $08 $00 $8F
    rst  $38                                      ; $5737: $FF

Data_007_5738:
    DB   $00, $80, $F0, $ED, $85, $03, $00, $00, $08, $00, $8F, $04, $00, $80, $F0, $ED
    DB   $85, $03, $00, $00, $08, $00, $8F, $04, $00, $80, $F0, $ED, $85, $03, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_575C:
    DB   $00, $80, $F0, $27, $86, $03, $00, $00, $08, $00, $8F, $04
    DB   $00, $80, $F0, $27, $86, $03

    nop                                           ; $576E: $00
    nop                                           ; $576F: $00
    ld   [$8F00], sp                              ; $5770: $08 $00 $8F
    inc  b                                        ; $5773: $04
    nop                                           ; $5774: $00
    add  b                                        ; $5775: $80
    ldh  a, [$FF27]                               ; $5776: $F0 $27
    add  [hl]                                     ; $5778: $86
    inc  bc                                       ; $5779: $03
    nop                                           ; $577A: $00
    nop                                           ; $577B: $00
    ld   [$8F00], sp                              ; $577C: $08 $00 $8F
    rst  $38                                      ; $577F: $FF

Data_007_5780:
    DB   $00, $80, $F0, $5B, $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $5B
    DB   $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $5B, $86, $02, $00, $00
    DB   $08, $00, $8F, $03, $00, $80, $F0, $5B, $86, $02, $00, $00, $08, $00, $8F, $FF

Data_007_57B0:
    DB   $00, $80, $F0, $72, $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $72
    DB   $86, $02, $00, $00, $08, $00, $8F, $03

    nop                                           ; $57C8: $00
    add  b                                        ; $57C9: $80
    ldh  a, [$FF72]                               ; $57CA: $F0 $72
    add  [hl]                                     ; $57CC: $86
    ld   [bc], a                                  ; $57CD: $02
    nop                                           ; $57CE: $00
    nop                                           ; $57CF: $00
    ld   [$8F00], sp                              ; $57D0: $08 $00 $8F
    inc  bc                                       ; $57D3: $03
    nop                                           ; $57D4: $00
    add  b                                        ; $57D5: $80
    ldh  a, [$FF72]                               ; $57D6: $F0 $72
    add  [hl]                                     ; $57D8: $86
    ld   [bc], a                                  ; $57D9: $02
    nop                                           ; $57DA: $00
    nop                                           ; $57DB: $00
    ld   [$8F00], sp                              ; $57DC: $08 $00 $8F
    rst  $38                                      ; $57DF: $FF

Data_007_57E0:
    DB   $00, $80, $F0, $9E, $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $9E
    DB   $86, $02, $00, $00, $08, $00, $8F, $03

    nop                                           ; $57F8: $00
    add  b                                        ; $57F9: $80
    ldh  a, [$FF9E]                               ; $57FA: $F0 $9E
    add  [hl]                                     ; $57FC: $86
    ld   [bc], a                                  ; $57FD: $02
    nop                                           ; $57FE: $00
    nop                                           ; $57FF: $00
    ld   [$8F00], sp                              ; $5800: $08 $00 $8F
    inc  bc                                       ; $5803: $03
    nop                                           ; $5804: $00
    add  b                                        ; $5805: $80
    ldh  a, [$FF9E]                               ; $5806: $F0 $9E
    add  [hl]                                     ; $5808: $86
    ld   [bc], a                                  ; $5809: $02
    nop                                           ; $580A: $00
    nop                                           ; $580B: $00
    ld   [$8F00], sp                              ; $580C: $08 $00 $8F
    rst  $38                                      ; $580F: $FF

Data_007_5810:
    DB   $00, $80, $F0, $C4, $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $C4
    DB   $86, $02, $00, $00, $08, $00, $8F, $03, $00, $80, $F0, $C4, $86, $02, $00, $00
    DB   $08, $00, $8F, $03, $00, $80, $F0, $C4, $86, $02, $00, $00, $08, $00, $8F, $FF

Data_007_5840:
    nop                                           ; $5840: $00
    ret  nz                                       ; $5841: $C0

    and  c                                        ; $5842: $A1
    adc  d                                        ; $5843: $8A
    add  a                                        ; $5844: $87
    inc  bc                                       ; $5845: $03
    nop                                           ; $5846: $00
    nop                                           ; $5847: $00
    ld   [$8F00], sp                              ; $5848: $08 $00 $8F

jr_007_584B:
    inc  b                                        ; $584B: $04
    nop                                           ; $584C: $00
    ret  nz                                       ; $584D: $C0

    and  c                                        ; $584E: $A1
    adc  d                                        ; $584F: $8A
    add  a                                        ; $5850: $87
    inc  bc                                       ; $5851: $03
    nop                                           ; $5852: $00
    nop                                           ; $5853: $00
    ld   [$8F00], sp                              ; $5854: $08 $00 $8F
    inc  b                                        ; $5857: $04
    nop                                           ; $5858: $00
    ret  nz                                       ; $5859: $C0

    and  c                                        ; $585A: $A1
    adc  d                                        ; $585B: $8A
    add  a                                        ; $585C: $87
    inc  bc                                       ; $585D: $03
    nop                                           ; $585E: $00
    nop                                           ; $585F: $00
    ld   [$8F00], sp                              ; $5860: $08 $00 $8F
    rst  $38                                      ; $5863: $FF

Data_007_5864:
    rst  $38                                      ; $5864: $FF
    nop                                           ; $5865: $00
    DB   $20, $16                                 ; $5866: data, not code

    add  h                                        ; $5868: $84
    inc  bc                                       ; $5869: $03
    nop                                           ; $586A: $00
    nop                                           ; $586B: $00
    nop                                           ; $586C: $00
    nop                                           ; $586D: $00
    adc  a                                        ; $586E: $8F
    inc  b                                        ; $586F: $04
    nop                                           ; $5870: $00
    nop                                           ; $5871: $00
    jr   nz, @+$18                                ; $5872: $20 $16

    add  h                                        ; $5874: $84
    inc  bc                                       ; $5875: $03
    nop                                           ; $5876: $00
    nop                                           ; $5877: $00
    nop                                           ; $5878: $00
    nop                                           ; $5879: $00
    adc  a                                        ; $587A: $8F
    inc  b                                        ; $587B: $04
    nop                                           ; $587C: $00
    nop                                           ; $587D: $00

jr_007_587E:
    jr   nz, @+$18                                ; $587E: $20 $16

    add  h                                        ; $5880: $84
    inc  bc                                       ; $5881: $03
    xor  $00                                      ; $5882: $EE $00
    nop                                           ; $5884: $00
    nop                                           ; $5885: $00
    adc  a                                        ; $5886: $8F
    rst  $38                                      ; $5887: $FF

Data_007_5888:
    DB   $00, $C0, $A1, $97, $87, $03, $00, $00, $08, $00, $8F, $04, $00, $C0, $A1, $97
    DB   $87, $03

    nop                                           ; $589A: $00
    nop                                           ; $589B: $00
    ld   [$8F00], sp                              ; $589C: $08 $00 $8F
    inc  b                                        ; $589F: $04
    nop                                           ; $58A0: $00
    ret  nz                                       ; $58A1: $C0

    and  c                                        ; $58A2: $A1
    sub  a                                        ; $58A3: $97
    add  a                                        ; $58A4: $87
    inc  bc                                       ; $58A5: $03
    nop                                           ; $58A6: $00
    nop                                           ; $58A7: $00
    ld   [$8F00], sp                              ; $58A8: $08 $00 $8F
    rst  $38                                      ; $58AB: $FF

Data_007_58AC:
    DB   $FF, $00, $20, $83, $84, $03, $00, $00, $00, $00, $8F, $04, $00, $00, $20, $83
    DB   $84, $03

    nop                                           ; $58BE: $00
    nop                                           ; $58BF: $00
    nop                                           ; $58C0: $00
    nop                                           ; $58C1: $00
    adc  a                                        ; $58C2: $8F
    inc  b                                        ; $58C3: $04
    nop                                           ; $58C4: $00
    nop                                           ; $58C5: $00
    DB   $20, $83                                 ; $58C6: data, not code

    add  h                                        ; $58C8: $84
    inc  bc                                       ; $58C9: $03
    xor  $00                                      ; $58CA: $EE $00
    nop                                           ; $58CC: $00
    nop                                           ; $58CD: $00
    adc  a                                        ; $58CE: $8F
    rst  $38                                      ; $58CF: $FF

Data_007_58D0:
    DB   $00, $C0, $A1, $A2, $87, $03, $00, $00, $08, $00, $8F, $04, $00, $C0, $A1, $A2
    DB   $87, $03

    nop                                           ; $58E2: $00
    nop                                           ; $58E3: $00
    ld   [$8F00], sp                              ; $58E4: $08 $00 $8F
    inc  b                                        ; $58E7: $04
    nop                                           ; $58E8: $00
    ret  nz                                       ; $58E9: $C0

    and  c                                        ; $58EA: $A1
    and  d                                        ; $58EB: $A2
    add  a                                        ; $58EC: $87
    inc  bc                                       ; $58ED: $03
    nop                                           ; $58EE: $00
    nop                                           ; $58EF: $00
    ld   [$8F00], sp                              ; $58F0: $08 $00 $8F
    rst  $38                                      ; $58F3: $FF

Data_007_58F4:
    DB   $FF, $00, $20, $E5, $84, $03, $00, $00, $00, $00, $8F, $04, $00, $00, $20, $E5
    DB   $84, $03

    nop                                           ; $5906: $00
    nop                                           ; $5907: $00
    nop                                           ; $5908: $00
    nop                                           ; $5909: $00
    adc  a                                        ; $590A: $8F
    inc  b                                        ; $590B: $04
    nop                                           ; $590C: $00
    nop                                           ; $590D: $00
    jr   nz, @-$19                                ; $590E: $20 $E5

    add  h                                        ; $5910: $84
    inc  bc                                       ; $5911: $03
    xor  $00                                      ; $5912: $EE $00
    nop                                           ; $5914: $00
    nop                                           ; $5915: $00
    adc  a                                        ; $5916: $8F
    rst  $38                                      ; $5917: $FF

Data_007_5918:
    DB   $00, $C0, $A1, $A7, $87, $03, $00, $00, $08, $00, $8F, $04, $00, $C0, $A1, $A7
    DB   $87, $03, $00, $00, $08, $00, $8F, $04, $00, $C0, $A1, $A7, $87, $03, $00, $00
    DB   $08, $00, $8F, $FF

Data_007_593C:
    DB   $FF, $00, $20, $11, $85, $03, $00, $00, $00, $00, $8F, $04
    DB   $00, $00, $20, $11, $85, $03, $00, $00, $00, $00, $8F, $04, $00, $00, $20, $11
    DB   $85, $03, $EE, $00, $00, $00, $8F, $FF

Data_007_5960:
    nop                                           ; $5960: $00
    ret  nz                                       ; $5961: $C0

    and  c                                        ; $5962: $A1
    or   c                                        ; $5963: $B1
    add  a                                        ; $5964: $87
    inc  bc                                       ; $5965: $03
    nop                                           ; $5966: $00
    nop                                           ; $5967: $00
    ld   [$8F00], sp                              ; $5968: $08 $00 $8F
    inc  b                                        ; $596B: $04
    nop                                           ; $596C: $00
    ret  nz                                       ; $596D: $C0

    and  c                                        ; $596E: $A1
    or   c                                        ; $596F: $B1
    add  a                                        ; $5970: $87
    inc  bc                                       ; $5971: $03
    nop                                           ; $5972: $00
    nop                                           ; $5973: $00
    ld   [$8F00], sp                              ; $5974: $08 $00 $8F
    inc  b                                        ; $5977: $04
    nop                                           ; $5978: $00
    ret  nz                                       ; $5979: $C0

    and  c                                        ; $597A: $A1
    or   c                                        ; $597B: $B1

jr_007_597C:
    add  a                                        ; $597C: $87
    inc  bc                                       ; $597D: $03
    nop                                           ; $597E: $00
    nop                                           ; $597F: $00
    ld   [$8F00], sp                              ; $5980: $08 $00 $8F
    rst  $38                                      ; $5983: $FF

Data_007_5984:
    rst  $38                                      ; $5984: $FF
    nop                                           ; $5985: $00
    jr   nz, @+$65                                ; $5986: $20 $63

jr_007_5988:
    add  l                                        ; $5988: $85
    inc  bc                                       ; $5989: $03
    nop                                           ; $598A: $00
    nop                                           ; $598B: $00
    nop                                           ; $598C: $00
    nop                                           ; $598D: $00
    adc  a                                        ; $598E: $8F
    inc  b                                        ; $598F: $04
    nop                                           ; $5990: $00
    nop                                           ; $5991: $00
    DB   $20, $63                                 ; $5992: data, not code

jr_007_5994:
    add  l                                        ; $5994: $85
    inc  bc                                       ; $5995: $03
    nop                                           ; $5996: $00
    nop                                           ; $5997: $00
    nop                                           ; $5998: $00
    nop                                           ; $5999: $00
    adc  a                                        ; $599A: $8F
    inc  b                                        ; $599B: $04
    nop                                           ; $599C: $00
    nop                                           ; $599D: $00
    DB   $20, $63                                 ; $599E: data, not code

    add  l                                        ; $59A0: $85
    inc  bc                                       ; $59A1: $03
    xor  $00                                      ; $59A2: $EE $00
    nop                                           ; $59A4: $00
    nop                                           ; $59A5: $00
    adc  a                                        ; $59A6: $8F
    rst  $38                                      ; $59A7: $FF

Data_007_59A8:
    nop                                           ; $59A8: $00
    ret  nz                                       ; $59A9: $C0

    and  c                                        ; $59AA: $A1
    cp   d                                        ; $59AB: $BA
    add  a                                        ; $59AC: $87
    inc  bc                                       ; $59AD: $03
    nop                                           ; $59AE: $00
    nop                                           ; $59AF: $00
    ld   [$8F00], sp                              ; $59B0: $08 $00 $8F
    inc  b                                        ; $59B3: $04
    nop                                           ; $59B4: $00
    ret  nz                                       ; $59B5: $C0

    and  c                                        ; $59B6: $A1
    cp   d                                        ; $59B7: $BA
    add  a                                        ; $59B8: $87
    inc  bc                                       ; $59B9: $03
    nop                                           ; $59BA: $00
    nop                                           ; $59BB: $00
    ld   [$8F00], sp                              ; $59BC: $08 $00 $8F
    inc  b                                        ; $59BF: $04
    nop                                           ; $59C0: $00
    ret  nz                                       ; $59C1: $C0

    and  c                                        ; $59C2: $A1
    cp   d                                        ; $59C3: $BA
    add  a                                        ; $59C4: $87
    inc  bc                                       ; $59C5: $03
    nop                                           ; $59C6: $00
    nop                                           ; $59C7: $00
    ld   [$8F00], sp                              ; $59C8: $08 $00 $8F
    rst  $38                                      ; $59CB: $FF

Data_007_59CC:
    rst  $38                                      ; $59CC: $FF
    nop                                           ; $59CD: $00
    DB   $20, $AC                                 ; $59CE: data, not code

    add  l                                        ; $59D0: $85
    inc  bc                                       ; $59D1: $03
    nop                                           ; $59D2: $00
    nop                                           ; $59D3: $00
    nop                                           ; $59D4: $00
    nop                                           ; $59D5: $00
    adc  a                                        ; $59D6: $8F
    inc  b                                        ; $59D7: $04
    nop                                           ; $59D8: $00
    nop                                           ; $59D9: $00
    DB   $20, $AC                                 ; $59DA: data, not code

    add  l                                        ; $59DC: $85
    inc  bc                                       ; $59DD: $03
    nop                                           ; $59DE: $00
    nop                                           ; $59DF: $00
    nop                                           ; $59E0: $00
    nop                                           ; $59E1: $00
    adc  a                                        ; $59E2: $8F
    inc  b                                        ; $59E3: $04
    nop                                           ; $59E4: $00
    nop                                           ; $59E5: $00
    DB   $20, $AC                                 ; $59E6: data, not code

    add  l                                        ; $59E8: $85
    inc  bc                                       ; $59E9: $03
    xor  $00                                      ; $59EA: $EE $00
    nop                                           ; $59EC: $00
    nop                                           ; $59ED: $00
    adc  a                                        ; $59EE: $8F
    rst  $38                                      ; $59EF: $FF

Data_007_59F0:
    nop                                           ; $59F0: $00
    ret  nz                                       ; $59F1: $C0

    and  c                                        ; $59F2: $A1
    pop  bc                                       ; $59F3: $C1
    add  a                                        ; $59F4: $87
    inc  bc                                       ; $59F5: $03
    nop                                           ; $59F6: $00

jr_007_59F7:
    nop                                           ; $59F7: $00
    ld   [$8F00], sp                              ; $59F8: $08 $00 $8F
    inc  b                                        ; $59FB: $04
    nop                                           ; $59FC: $00
    ret  nz                                       ; $59FD: $C0

    and  c                                        ; $59FE: $A1
    pop  bc                                       ; $59FF: $C1
    add  a                                        ; $5A00: $87
    inc  bc                                       ; $5A01: $03
    nop                                           ; $5A02: $00

jr_007_5A03:
    nop                                           ; $5A03: $00
    ld   [$8F00], sp                              ; $5A04: $08 $00 $8F
    inc  b                                        ; $5A07: $04
    nop                                           ; $5A08: $00
    ret  nz                                       ; $5A09: $C0

    and  c                                        ; $5A0A: $A1
    pop  bc                                       ; $5A0B: $C1
    add  a                                        ; $5A0C: $87
    inc  bc                                       ; $5A0D: $03
    nop                                           ; $5A0E: $00
    nop                                           ; $5A0F: $00
    ld   [$8F00], sp                              ; $5A10: $08 $00 $8F
    inc  b                                        ; $5A13: $04
    nop                                           ; $5A14: $00
    ret  nz                                       ; $5A15: $C0

    and  c                                        ; $5A16: $A1
    pop  bc                                       ; $5A17: $C1
    add  a                                        ; $5A18: $87
    inc  bc                                       ; $5A19: $03
    nop                                           ; $5A1A: $00
    nop                                           ; $5A1B: $00
    nop                                           ; $5A1C: $00

jr_007_5A1D:
    nop                                           ; $5A1D: $00
    adc  a                                        ; $5A1E: $8F
    rst  $38                                      ; $5A1F: $FF

Data_007_5A20:
    rst  $38                                      ; $5A20: $FF
    nop                                           ; $5A21: $00
    jr   nz, @-$11                                ; $5A22: $20 $ED

    add  l                                        ; $5A24: $85
    inc  bc                                       ; $5A25: $03
    nop                                           ; $5A26: $00
    nop                                           ; $5A27: $00
    nop                                           ; $5A28: $00

jr_007_5A29:
    nop                                           ; $5A29: $00
    adc  a                                        ; $5A2A: $8F
    inc  b                                        ; $5A2B: $04
    nop                                           ; $5A2C: $00
    nop                                           ; $5A2D: $00
    DB   $20, $ED                                 ; $5A2E: data, not code

    add  l                                        ; $5A30: $85
    inc  bc                                       ; $5A31: $03
    nop                                           ; $5A32: $00
    nop                                           ; $5A33: $00
    nop                                           ; $5A34: $00

jr_007_5A35:
    nop                                           ; $5A35: $00
    adc  a                                        ; $5A36: $8F
    inc  b                                        ; $5A37: $04
    nop                                           ; $5A38: $00
    nop                                           ; $5A39: $00
    DB   $20, $ED                                 ; $5A3A: data, not code

    add  l                                        ; $5A3C: $85
    inc  bc                                       ; $5A3D: $03
    nop                                           ; $5A3E: $00
    nop                                           ; $5A3F: $00
    nop                                           ; $5A40: $00
    nop                                           ; $5A41: $00
    adc  a                                        ; $5A42: $8F
    inc  b                                        ; $5A43: $04
    nop                                           ; $5A44: $00
    nop                                           ; $5A45: $00
    DB   $20, $ED                                 ; $5A46: data, not code

    add  l                                        ; $5A48: $85
    inc  bc                                       ; $5A49: $03
    xor  $00                                      ; $5A4A: $EE $00
    nop                                           ; $5A4C: $00
    nop                                           ; $5A4D: $00
    adc  a                                        ; $5A4E: $8F
    rst  $38                                      ; $5A4F: $FF

Data_007_5A50:
    nop                                           ; $5A50: $00
    ret  nz                                       ; $5A51: $C0

    and  c                                        ; $5A52: $A1
    DB   $C4, $87, $03                            ; $5A53: data, not code
    nop                                           ; $5A56: $00
    nop                                           ; $5A57: $00
    ld   [$8F00], sp                              ; $5A58: $08 $00 $8F
    inc  b                                        ; $5A5B: $04
    nop                                           ; $5A5C: $00
    ret  nz                                       ; $5A5D: $C0

    and  c                                        ; $5A5E: $A1
    DB   $C4, $87, $03                            ; $5A5F: data, not code
    nop                                           ; $5A62: $00
    nop                                           ; $5A63: $00
    ld   [$8F00], sp                              ; $5A64: $08 $00 $8F
    inc  b                                        ; $5A67: $04
    nop                                           ; $5A68: $00
    ret  nz                                       ; $5A69: $C0

    and  c                                        ; $5A6A: $A1
    DB   $C4, $87, $03                            ; $5A6B: data, not code
    nop                                           ; $5A6E: $00
    nop                                           ; $5A6F: $00
    ld   [$8F00], sp                              ; $5A70: $08 $00 $8F
    inc  b                                        ; $5A73: $04
    nop                                           ; $5A74: $00
    ret  nz                                       ; $5A75: $C0

    and  c                                        ; $5A76: $A1
    DB   $C4, $87, $03                            ; $5A77: data, not code
    nop                                           ; $5A7A: $00
    nop                                           ; $5A7B: $00
    ld   [$8F00], sp                              ; $5A7C: $08 $00 $8F
    rst  $38                                      ; $5A7F: $FF

Data_007_5A80:
    rst  $38                                      ; $5A80: $FF
    nop                                           ; $5A81: $00
    DB   $20, $0A                                 ; $5A82: data, not code

    add  [hl]                                     ; $5A84: $86
    inc  bc                                       ; $5A85: $03
    nop                                           ; $5A86: $00
    nop                                           ; $5A87: $00
    nop                                           ; $5A88: $00
    nop                                           ; $5A89: $00
    adc  a                                        ; $5A8A: $8F
    inc  b                                        ; $5A8B: $04
    nop                                           ; $5A8C: $00
    nop                                           ; $5A8D: $00

jr_007_5A8E:
    DB   $20, $0A                                 ; $5A8E: data, not code

    add  [hl]                                     ; $5A90: $86
    inc  bc                                       ; $5A91: $03
    nop                                           ; $5A92: $00
    nop                                           ; $5A93: $00
    nop                                           ; $5A94: $00
    nop                                           ; $5A95: $00
    adc  a                                        ; $5A96: $8F
    inc  b                                        ; $5A97: $04
    nop                                           ; $5A98: $00
    nop                                           ; $5A99: $00

jr_007_5A9A:
    DB   $20, $0A                                 ; $5A9A: data, not code

    add  [hl]                                     ; $5A9C: $86
    inc  bc                                       ; $5A9D: $03
    nop                                           ; $5A9E: $00
    nop                                           ; $5A9F: $00
    nop                                           ; $5AA0: $00
    nop                                           ; $5AA1: $00
    adc  a                                        ; $5AA2: $8F
    inc  b                                        ; $5AA3: $04
    nop                                           ; $5AA4: $00
    nop                                           ; $5AA5: $00

jr_007_5AA6:
    DB   $20, $0A                                 ; $5AA6: data, not code

    add  [hl]                                     ; $5AA8: $86
    inc  bc                                       ; $5AA9: $03
    xor  $00                                      ; $5AAA: $EE $00
    nop                                           ; $5AAC: $00
    nop                                           ; $5AAD: $00
    adc  a                                        ; $5AAE: $8F
    rst  $38                                      ; $5AAF: $FF

Data_007_5AB0:
    nop                                           ; $5AB0: $00
    ret  nz                                       ; $5AB1: $C0

jr_007_5AB2:
    and  c                                        ; $5AB2: $A1
    res  0, a                                     ; $5AB3: $CB $87
    inc  bc                                       ; $5AB5: $03
    nop                                           ; $5AB6: $00
    nop                                           ; $5AB7: $00
    ld   [$8F00], sp                              ; $5AB8: $08 $00 $8F
    inc  b                                        ; $5ABB: $04
    nop                                           ; $5ABC: $00
    ret  nz                                       ; $5ABD: $C0

    and  c                                        ; $5ABE: $A1
    res  0, a                                     ; $5ABF: $CB $87
    inc  bc                                       ; $5AC1: $03
    nop                                           ; $5AC2: $00
    nop                                           ; $5AC3: $00
    ld   [$8F00], sp                              ; $5AC4: $08 $00 $8F
    inc  b                                        ; $5AC7: $04
    nop                                           ; $5AC8: $00
    ret  nz                                       ; $5AC9: $C0

    and  c                                        ; $5ACA: $A1
    res  0, a                                     ; $5ACB: $CB $87
    inc  bc                                       ; $5ACD: $03
    nop                                           ; $5ACE: $00
    nop                                           ; $5ACF: $00
    ld   [$8F00], sp                              ; $5AD0: $08 $00 $8F
    inc  b                                        ; $5AD3: $04
    nop                                           ; $5AD4: $00
    ret  nz                                       ; $5AD5: $C0

    and  c                                        ; $5AD6: $A1
    res  0, a                                     ; $5AD7: $CB $87
    inc  bc                                       ; $5AD9: $03
    nop                                           ; $5ADA: $00
    nop                                           ; $5ADB: $00
    ld   [$8F00], sp                              ; $5ADC: $08 $00 $8F
    inc  b                                        ; $5ADF: $04
    nop                                           ; $5AE0: $00
    ret  nz                                       ; $5AE1: $C0

    and  c                                        ; $5AE2: $A1
    res  0, a                                     ; $5AE3: $CB $87
    ld   bc, $0000                                ; $5AE5: $01 $00 $00
    ld   [$8F00], sp                              ; $5AE8: $08 $00 $8F
    rst  $38                                      ; $5AEB: $FF

Data_007_5AEC:
    rst  $38                                      ; $5AEC: $FF
    nop                                           ; $5AED: $00
    jr   nz, @+$44                                ; $5AEE: $20 $42

    add  [hl]                                     ; $5AF0: $86
    inc  bc                                       ; $5AF1: $03
    nop                                           ; $5AF2: $00
    nop                                           ; $5AF3: $00
    nop                                           ; $5AF4: $00
    nop                                           ; $5AF5: $00
    adc  a                                        ; $5AF6: $8F
    inc  b                                        ; $5AF7: $04
    nop                                           ; $5AF8: $00
    nop                                           ; $5AF9: $00
    jr   nz, @+$44                                ; $5AFA: $20 $42

    add  [hl]                                     ; $5AFC: $86
    inc  bc                                       ; $5AFD: $03
    nop                                           ; $5AFE: $00
    nop                                           ; $5AFF: $00
    nop                                           ; $5B00: $00
    nop                                           ; $5B01: $00
    adc  a                                        ; $5B02: $8F
    inc  b                                        ; $5B03: $04
    nop                                           ; $5B04: $00
    nop                                           ; $5B05: $00
    jr   nz, @+$44                                ; $5B06: $20 $42

    add  [hl]                                     ; $5B08: $86
    inc  bc                                       ; $5B09: $03
    nop                                           ; $5B0A: $00
    nop                                           ; $5B0B: $00
    nop                                           ; $5B0C: $00
    nop                                           ; $5B0D: $00
    adc  a                                        ; $5B0E: $8F
    inc  b                                        ; $5B0F: $04
    nop                                           ; $5B10: $00
    nop                                           ; $5B11: $00
    jr   nz, @+$44                                ; $5B12: $20 $42

    add  [hl]                                     ; $5B14: $86
    inc  bc                                       ; $5B15: $03
    nop                                           ; $5B16: $00
    nop                                           ; $5B17: $00
    nop                                           ; $5B18: $00
    nop                                           ; $5B19: $00
    adc  a                                        ; $5B1A: $8F
    inc  b                                        ; $5B1B: $04
    nop                                           ; $5B1C: $00
    nop                                           ; $5B1D: $00
    jr   nz, @+$44                                ; $5B1E: $20 $42

    add  [hl]                                     ; $5B20: $86
    inc  bc                                       ; $5B21: $03
    xor  $00                                      ; $5B22: $EE $00
    nop                                           ; $5B24: $00
    nop                                           ; $5B25: $00
    adc  a                                        ; $5B26: $8F
    rst  $38                                      ; $5B27: $FF

Data_007_5B28:
    nop                                           ; $5B28: $00
    ret  nz                                       ; $5B29: $C0

    and  c                                        ; $5B2A: $A1
    pop  de                                       ; $5B2B: $D1
    add  a                                        ; $5B2C: $87
    inc  bc                                       ; $5B2D: $03
    nop                                           ; $5B2E: $00
    nop                                           ; $5B2F: $00
    ld   [$8F00], sp                              ; $5B30: $08 $00 $8F
    inc  b                                        ; $5B33: $04
    nop                                           ; $5B34: $00
    ret  nz                                       ; $5B35: $C0

    and  c                                        ; $5B36: $A1
    pop  de                                       ; $5B37: $D1
    add  a                                        ; $5B38: $87
    inc  bc                                       ; $5B39: $03
    nop                                           ; $5B3A: $00
    nop                                           ; $5B3B: $00
    ld   [$8F00], sp                              ; $5B3C: $08 $00 $8F
    inc  b                                        ; $5B3F: $04
    nop                                           ; $5B40: $00
    ret  nz                                       ; $5B41: $C0

    and  c                                        ; $5B42: $A1
    pop  de                                       ; $5B43: $D1
    add  a                                        ; $5B44: $87
    inc  bc                                       ; $5B45: $03
    nop                                           ; $5B46: $00
    nop                                           ; $5B47: $00
    ld   [$8F00], sp                              ; $5B48: $08 $00 $8F
    inc  b                                        ; $5B4B: $04
    nop                                           ; $5B4C: $00
    ret  nz                                       ; $5B4D: $C0

    and  c                                        ; $5B4E: $A1
    pop  de                                       ; $5B4F: $D1
    add  a                                        ; $5B50: $87
    inc  bc                                       ; $5B51: $03
    nop                                           ; $5B52: $00
    nop                                           ; $5B53: $00
    ld   [$8F00], sp                              ; $5B54: $08 $00 $8F
    inc  b                                        ; $5B57: $04
    nop                                           ; $5B58: $00
    ret  nz                                       ; $5B59: $C0

    and  c                                        ; $5B5A: $A1
    pop  de                                       ; $5B5B: $D1
    add  a                                        ; $5B5C: $87
    inc  bc                                       ; $5B5D: $03
    nop                                           ; $5B5E: $00
    nop                                           ; $5B5F: $00
    ld   [$8F00], sp                              ; $5B60: $08 $00 $8F
    rst  $38                                      ; $5B63: $FF

Data_007_5B64:
    rst  $38                                      ; $5B64: $FF
    nop                                           ; $5B65: $00
    jr   nz, @+$74                                ; $5B66: $20 $72

    add  [hl]                                     ; $5B68: $86
    inc  bc                                       ; $5B69: $03
    nop                                           ; $5B6A: $00
    nop                                           ; $5B6B: $00
    nop                                           ; $5B6C: $00
    nop                                           ; $5B6D: $00
    adc  a                                        ; $5B6E: $8F
    inc  b                                        ; $5B6F: $04
    nop                                           ; $5B70: $00
    nop                                           ; $5B71: $00
    jr   nz, @+$74                                ; $5B72: $20 $72

    add  [hl]                                     ; $5B74: $86
    inc  bc                                       ; $5B75: $03
    nop                                           ; $5B76: $00
    nop                                           ; $5B77: $00
    nop                                           ; $5B78: $00
    nop                                           ; $5B79: $00
    adc  a                                        ; $5B7A: $8F
    inc  b                                        ; $5B7B: $04
    nop                                           ; $5B7C: $00
    nop                                           ; $5B7D: $00
    jr   nz, @+$74                                ; $5B7E: $20 $72

    add  [hl]                                     ; $5B80: $86
    inc  bc                                       ; $5B81: $03
    nop                                           ; $5B82: $00
    nop                                           ; $5B83: $00
    nop                                           ; $5B84: $00
    nop                                           ; $5B85: $00
    adc  a                                        ; $5B86: $8F
    inc  b                                        ; $5B87: $04
    nop                                           ; $5B88: $00
    nop                                           ; $5B89: $00
    jr   nz, @+$74                                ; $5B8A: $20 $72

    add  [hl]                                     ; $5B8C: $86
    inc  bc                                       ; $5B8D: $03
    nop                                           ; $5B8E: $00
    nop                                           ; $5B8F: $00
    nop                                           ; $5B90: $00
    nop                                           ; $5B91: $00
    adc  a                                        ; $5B92: $8F
    inc  b                                        ; $5B93: $04
    nop                                           ; $5B94: $00
    nop                                           ; $5B95: $00
    jr   nz, @+$74                                ; $5B96: $20 $72

    add  [hl]                                     ; $5B98: $86
    inc  bc                                       ; $5B99: $03
    xor  $00                                      ; $5B9A: $EE $00
    nop                                           ; $5B9C: $00
    nop                                           ; $5B9D: $00
    adc  a                                        ; $5B9E: $8F
    rst  $38                                      ; $5B9F: $FF

Data_007_5BA0:
    DB   $17, $00, $F0, $44, $87, $07, $00, $00, $08, $00, $8F, $09, $00, $00, $F0, $62
    DB   $87, $01, $00, $00, $E0, $5F, $87, $01, $00, $00, $D0, $5C, $87, $01, $00, $00
    DB   $C0, $59, $87, $01, $00, $00, $B0, $56, $87, $01, $00, $00, $A0, $53, $87, $01
    DB   $00, $00, $90, $50, $87, $01, $00, $00, $80, $4D, $87, $01, $00, $00, $08, $00
    DB   $8F, $FF

Data_007_5BE2:
    DB   $FF, $00, $20, $72, $86, $01, $00, $00, $20, $72, $86, $01, $00, $00
    DB   $20, $7A, $86, $01, $00, $00, $20, $82, $86, $01, $00, $00, $20, $8A, $86, $01
    DB   $00, $00, $40, $92, $86, $01, $00, $00, $60, $9A, $86, $01, $00, $00, $00, $00
    DB   $8F, $09, $00, $00, $20, $B2, $86, $01, $00, $00, $20, $B0, $86, $01, $00, $00
    DB   $20, $AE, $86, $01, $00, $00, $20, $AC, $86, $01, $00, $00, $20, $AA, $86, $01
    DB   $00, $00, $20, $A8, $86, $01, $00, $00, $20, $A6, $86, $01, $00, $00, $20, $A4
    DB   $86, $01, $00, $00, $40, $A2, $86, $01, $EE, $00, $00, $00, $8F, $FF

Data_007_5C4E:
    DB   $71, $51
    DB   $07, $08, $00, $09, $71, $51, $09, $08, $51, $FF

    nop                                           ; $5C5A: $00
    nop                                           ; $5C5B: $00
    ldh  a, [rLY]                                 ; $5C5C: $F0 $44
    add  a                                        ; $5C5E: $87
    ld   bc, $0000                                ; $5C5F: $01 $00 $00
    ldh  a, [$FF73]                               ; $5C62: $F0 $73
    add  a                                        ; $5C64: $87
    ld   bc, $0000                                ; $5C65: $01 $00 $00
    ldh  a, [rLY]                                 ; $5C68: $F0 $44
    add  a                                        ; $5C6A: $87
    ld   bc, $0000                                ; $5C6B: $01 $00 $00
    ldh  a, [$FF73]                               ; $5C6E: $F0 $73
    add  a                                        ; $5C70: $87
    ld   bc, $0000                                ; $5C71: $01 $00 $00
    ldh  a, [rLY]                                 ; $5C74: $F0 $44
    add  a                                        ; $5C76: $87
    ld   bc, $0000                                ; $5C77: $01 $00 $00
    ldh  a, [$FF73]                               ; $5C7A: $F0 $73
    add  a                                        ; $5C7C: $87
    ld   bc, $0000                                ; $5C7D: $01 $00 $00
    ld   [$8F00], sp                              ; $5C80: $08 $00 $8F
    rst  $38                                      ; $5C83: $FF

Data_007_5C84:
    DB   $F7, $29, $F4, $58, $C3, $04, $F7, $29, $F4, $DA, $C3, $04, $F7, $29, $F4, $16
    DB   $C4, $04, $F7, $29, $F4, $4E, $C4, $04, $00, $00, $08, $00, $8F, $FF

Data_007_5CA2:
    DB   $FF, $EC
    DB   $20, $E5, $C4, $04, $00, $EC, $20, $3B, $C5, $04, $00, $EC, $20, $63, $C5, $04
    DB   $00, $F0, $20, $AC, $C5, $04, $EE, $00, $00, $00, $8F, $FF

Data_007_5CC0:
    DB   $00, $B9, $6F, $C4
    DB   $86, $01, $00, $B9, $8F, $D6, $86, $01, $00, $B9, $AF, $E7, $86, $01, $00, $B9
    DB   $FF, $F7, $86, $01, $00, $B9, $FF, $E7, $86, $02, $00, $B9, $FF, $D6, $86, $02
    DB   $00, $B9, $FF, $C4, $86, $02, $00, $B9, $DF, $B2, $86, $01, $00, $B9, $CF, $9E
    DB   $86, $01, $00, $B9, $BF, $89, $86, $01, $00, $B9, $AF, $72, $86, $01, $00, $B9
    DB   $8F, $5B, $86, $01, $00, $B9, $5F, $42, $86, $01, $00, $00, $08, $27, $86, $FF

Data_007_5D14:
    DB   $79, $6F, $CE, $85, $01, $79, $8F, $ED, $85, $01, $79, $AF, $0B, $86, $01, $79
    DB   $FF, $27, $86, $01, $79, $FF, $0B, $86, $02, $79, $FF, $ED, $85, $02, $79, $FF
    DB   $CE, $85, $02, $79, $DF, $AC, $85, $01, $79, $CF, $88, $85, $01, $79, $BF, $63
    DB   $85, $01, $B9, $AF, $3B, $85, $01, $B9, $8F, $11, $85, $01, $B9, $5F, $E5, $84
    DB   $01, $00, $08, $B5, $84, $FF

Data_007_5D5A:
    DB   $FF, $35, $60, $62, $87, $01, $00, $35, $60, $6B
    DB   $87, $01, $00, $35, $40, $73, $87, $01, $00, $35, $20, $7B, $87, $01, $00, $35
    DB   $20, $73, $87, $02, $00, $35, $20, $6B, $87, $02, $00, $35, $20, $62, $87, $02
    DB   $00, $35, $40, $59, $87, $02, $00, $35, $40, $4F, $87, $02, $00, $35, $60, $44
    DB   $87, $02, $00, $35, $60, $39, $87, $02, $00, $35, $60, $2D, $87, $01, $00, $35
    DB   $60, $21, $87, $01, $00, $00, $00, $14, $C7, $FF

Data_007_5DAE:
    DB   $22, $44, $99, $FF, $FF, $99
    DB   $66, $55, $66, $88, $AA, $88, $66, $55, $44, $22

    ld   sp, $FA8F                                ; $5DBE: $31 $8F $FA
    ld   l, c                                     ; $5DC1: $69
    ld   [hl], a                                  ; $5DC2: $77
    adc  b                                        ; $5DC3: $88
    halt                                          ; $5DC4: $76
    ld   b, c                                     ; $5DC5: $41
    adc  a                                        ; $5DC6: $8F
    ld   a, [$7769]                               ; $5DC7: $FA $69 $77
    adc  b                                        ; $5DCA: $88
    halt                                          ; $5DCB: $76
    ld   b, e                                     ; $5DCC: $43
    ld   de, $9F24                                ; $5DCD: $11 $24 $9F
    ld   sp, hl                                   ; $5DD0: $F9
    ld   h, l                                     ; $5DD1: $65
    ld   l, b                                     ; $5DD2: $68
    xor  d                                        ; $5DD3: $AA
    add  [hl]                                     ; $5DD4: $86
    ld   h, a                                     ; $5DD5: $67
    adc  d                                        ; $5DD6: $8A
    xor  d                                        ; $5DD7: $AA
    ld   a, c                                     ; $5DD8: $79
    sbc  c                                        ; $5DD9: $99
    add  a                                        ; $5DDA: $87
    halt                                          ; $5DDB: $76
    ld   d, h                                     ; $5DDC: $54
    DB   $01                                      ; $5DDD: $01

Data_007_5DDE:
    DB   $FF, $F7, $20, $83, $84, $05, $FF, $F7, $20, $AC, $85, $05, $FF, $F7, $20, $83
    DB   $84, $05, $FF, $F7, $20, $AC, $85, $05, $EE, $00, $00, $00, $8F, $FF

Data_007_5DFC:
    DB   $80, $62
    DB   $81, $62, $93, $51, $86, $20, $34, $07, $15, $29, $36, $02, $29, $45, $88, $00
    DB   $77, $11, $66, $22, $55, $33, $44, $44, $33, $55, $22, $66, $11, $77, $80, $62
    DB   $81, $62, $93, $51, $86, $20, $34, $07, $15, $29, $36, $02, $29, $45, $88, $00
    DB   $77, $11, $66, $22, $55, $33, $44, $44, $33, $55, $22, $66, $11, $77

Data_007_5E3C:
    DB   $17, $00
    DB   $F0, $16, $84, $04, $00, $00, $08, $00, $8F, $07, $17, $00, $F0, $16, $84, $04
    DB   $00, $00, $08, $00, $8F, $FF

Data_007_5E54:
    DB   $B0, $54, $01, $D0, $53, $01, $F0, $52, $01, $B0
    DB   $54, $01, $00, $54, $07, $B0, $54, $01, $D0, $53, $01, $F0, $52, $01, $B0, $54
    DB   $01, $00, $54, $FF

Data_007_5E72:
    DB   $00, $80, $80, $21, $87, $02, $00, $00, $08, $00, $8F, $01
    DB   $00, $00, $F0, $62, $87, $01, $00, $00, $F0, $64, $87, $01, $00, $00, $F0, $66
    DB   $87, $01, $00, $00, $F0, $64, $87, $01, $00, $40, $F0, $62, $87, $01, $00, $40
    DB   $C0, $5A, $87, $01, $00, $40, $90, $52, $87, $01, $00, $80, $60, $42, $87, $01
    DB   $00, $80, $30, $32, $87, $01, $00, $80, $10, $21, $87, $01, $00, $00, $08, $00
    DB   $8F, $FF

Data_007_5EC0:
    DB   $00, $80, $F0, $3B, $85, $02, $00, $80, $F0, $50, $85, $02, $00, $80
    DB   $F0, $63, $85, $02, $00, $80, $F0, $76, $85, $02, $00, $80, $F0, $89, $85, $02
    DB   $00, $80, $F0, $9A, $85, $02, $00, $80, $F0, $AC, $85, $02, $00, $80, $F0, $BD
    DB   $85, $02, $00, $80, $F0, $CE, $85, $02, $00, $80, $F0, $DD, $85, $02, $00, $80
    DB   $F0, $ED, $85, $02, $00, $80, $F0, $FA, $85, $02, $00, $80, $F0, $0A, $86, $02
    DB   $00, $80, $F0, $FA, $85, $02, $00, $80, $A0, $ED, $85, $01, $00, $80, $F0, $DD
    DB   $85, $01, $00, $80, $F0, $CE, $85, $01, $00, $00, $08, $00, $8F, $FF

Data_007_5F2C:
    DB   $80, $F0
    DB   $26, $85, $02, $80, $F0, $3B, $85, $02, $80, $F0, $50, $85, $02, $80, $F0, $63
    DB   $85, $02, $80, $F0, $76, $85, $02, $80, $F0, $89, $85, $02, $80, $F0, $9A, $85
    DB   $02, $80, $F0, $AC, $85, $02, $80, $F0, $BD, $85, $02, $80, $F0, $CE, $85, $02
    DB   $80, $F0, $DD, $85, $02, $80, $F0, $ED, $85, $02, $80, $F0, $FA, $85, $02, $80
    DB   $F0, $0A, $86, $02, $80, $F0, $FA, $85, $01, $80, $F0, $ED, $85, $01, $80, $A0
    DB   $DD, $85, $01, $00, $00, $08, $8F, $FF

Data_007_5F86:
    DB   $00, $00, $08, $00, $8F, $04, $00, $80
    DB   $40, $AC, $85, $02, $27, $80, $C0, $0A, $86, $08, $2F, $80, $A0, $0A, $86, $08
    DB   $00, $00, $08, $00, $8F, $FF

Data_007_5FA4:
    DB   $FF, $00, $20, $2C, $80, $01, $00, $00, $20, $C6
    DB   $82, $01, $00, $00, $20, $2C, $80, $01, $00, $00, $20, $C6, $82, $01, $00, $00
    DB   $20, $2C, $80, $01, $00, $00, $20, $C6, $82, $01, $EE, $00, $00, $00, $8F, $FF

Data_007_5FCE:
    DB   $00, $00, $60, $44, $87, $01, $00, $00, $80, $7B, $87, $01, $00, $00, $B0, $79
    DB   $87, $01, $00, $00, $B0, $77, $87, $01, $00, $00, $B0, $75, $87, $01, $00, $00
    DB   $B0, $75, $87, $01, $00, $00, $B0, $73, $87, $01, $00, $00, $B0, $71, $87, $01
    DB   $00, $00, $B0, $6F, $87, $01, $00, $00, $B0, $6D, $87, $01, $00, $00, $B0, $6B
    DB   $87, $01, $00, $00, $B0, $69, $87, $01, $00, $00, $B0, $67, $87, $01, $00, $00
    DB   $B0, $65, $87, $01, $00, $00, $90, $63, $87, $01, $00, $00, $70, $5B, $87, $01
    DB   $00, $00, $50, $53, $87, $01, $00, $00, $30, $4B, $87, $01, $00, $00, $10, $43
    DB   $87, $01, $00, $00, $08, $00, $8F, $FF

Data_007_6046:
    DB   $40, $80, $2D, $87, $01, $40, $C0, $6B
    DB   $87, $01, $40, $F0, $69, $87, $01, $40, $F0, $67, $87, $01, $40, $F0, $65, $87
    DB   $01, $40, $F0, $63, $87, $01, $40, $F0, $61, $87, $01, $40, $F0, $5F, $87, $01
    DB   $40, $F0, $5D, $87, $01, $40, $F0, $5B, $87, $01, $40, $F0, $58, $87, $01, $40
    DB   $F0, $55, $87, $01, $40, $D0, $52, $87, $01, $40, $B0, $4E, $87, $01, $40, $90
    DB   $4B, $87, $01, $40, $70, $43, $87, $01, $40, $50, $3B, $87, $01, $40, $30, $33
    DB   $87, $01, $40, $10, $2B, $87, $01, $00, $08, $00, $8F, $FF

Data_007_60AA:
    rla                                           ; $60AA: $17
    nop                                           ; $60AB: $00
    ld   h, b                                     ; $60AC: $60
    rst  $30                                      ; $60AD: $F7
    add  [hl]                                     ; $60AE: $86
    ld   [bc], a                                  ; $60AF: $02
    nop                                           ; $60B0: $00
    nop                                           ; $60B1: $00
    ld   h, b                                     ; $60B2: $60
    ld   b, h                                     ; $60B3: $44
    add  a                                        ; $60B4: $87
    inc  bc                                       ; $60B5: $03
    nop                                           ; $60B6: $00
    nop                                           ; $60B7: $00
    ld   h, b                                     ; $60B8: $60
    ld   b, d                                     ; $60B9: $42
    add  a                                        ; $60BA: $87
    inc  bc                                       ; $60BB: $03
    nop                                           ; $60BC: $00
    nop                                           ; $60BD: $00
    ld   h, b                                     ; $60BE: $60
    add  hl, sp                                   ; $60BF: $39
    add  a                                        ; $60C0: $87
    inc  bc                                       ; $60C1: $03
    nop                                           ; $60C2: $00
    nop                                           ; $60C3: $00
    ld   h, b                                     ; $60C4: $60
    inc  sp                                       ; $60C5: $33
    add  a                                        ; $60C6: $87
    inc  bc                                       ; $60C7: $03
    nop                                           ; $60C8: $00
    nop                                           ; $60C9: $00
    ld   h, b                                     ; $60CA: $60
    dec  l                                        ; $60CB: $2D
    add  a                                        ; $60CC: $87
    inc  bc                                       ; $60CD: $03
    nop                                           ; $60CE: $00
    nop                                           ; $60CF: $00
    ld   h, b                                     ; $60D0: $60
    daa                                           ; $60D1: $27
    add  a                                        ; $60D2: $87
    inc  bc                                       ; $60D3: $03
    nop                                           ; $60D4: $00
    nop                                           ; $60D5: $00
    ld   h, b                                     ; $60D6: $60
    ld   hl, $0387                                ; $60D7: $21 $87 $03
    nop                                           ; $60DA: $00
    nop                                           ; $60DB: $00
    ld   h, b                                     ; $60DC: $60
    ld   a, [de]                                  ; $60DD: $1A
    add  a                                        ; $60DE: $87
    ld   [bc], a                                  ; $60DF: $02
    nop                                           ; $60E0: $00
    nop                                           ; $60E1: $00
    ld   d, b                                     ; $60E2: $50
    inc  d                                        ; $60E3: $14
    add  a                                        ; $60E4: $87
    ld   [bc], a                                  ; $60E5: $02
    nop                                           ; $60E6: $00
    nop                                           ; $60E7: $00
    ld   b, b                                     ; $60E8: $40
    dec  c                                        ; $60E9: $0D
    add  a                                        ; $60EA: $87
    ld   [bc], a                                  ; $60EB: $02
    nop                                           ; $60EC: $00
    nop                                           ; $60ED: $00
    DB   $30, $06                                 ; $60EE: data, not code

    add  a                                        ; $60F0: $87
    ld   [bc], a                                  ; $60F1: $02
    nop                                           ; $60F2: $00
    nop                                           ; $60F3: $00
    DB   $20, $00                                 ; $60F4: data, not code

jr_007_60F6:
    add  a                                        ; $60F6: $87
    ld   bc, $0000                                ; $60F7: $01 $00 $00
    DB   $10                                      ; $60FA: $10
    rst  $30                                      ; $60FB: $F7
    add  [hl]                                     ; $60FC: $86
    ld   bc, $0000                                ; $60FD: $01 $00 $00
    ld   [$8F00], sp                              ; $6100: $08 $00 $8F
    rst  $38                                      ; $6103: $FF

Data_007_6104:
    rst  $38                                      ; $6104: $FF
    nop                                           ; $6105: $00
    jr   nz, @-$75                                ; $6106: $20 $89

    add  [hl]                                     ; $6108: $86
    inc  bc                                       ; $6109: $03
    nop                                           ; $610A: $00
    nop                                           ; $610B: $00
    DB   $20, $70                                 ; $610C: data, not code

    add  [hl]                                     ; $610E: $86
    inc  bc                                       ; $610F: $03
    nop                                           ; $6110: $00
    nop                                           ; $6111: $00
    DB   $20, $72                                 ; $6112: data, not code

    add  [hl]                                     ; $6114: $86
    inc  bc                                       ; $6115: $03
    nop                                           ; $6116: $00
    nop                                           ; $6117: $00
    DB   $20, $68                                 ; $6118: data, not code

    add  [hl]                                     ; $611A: $86
    inc  bc                                       ; $611B: $03
    nop                                           ; $611C: $00
    nop                                           ; $611D: $00
    DB   $20, $5B                                 ; $611E: data, not code

    add  [hl]                                     ; $6120: $86
    inc  bc                                       ; $6121: $03
    nop                                           ; $6122: $00
    nop                                           ; $6123: $00
    jr   nz, @+$52                                ; $6124: $20 $50

    add  [hl]                                     ; $6126: $86
    inc  bc                                       ; $6127: $03
    nop                                           ; $6128: $00
    nop                                           ; $6129: $00
    DB   $20, $42                                 ; $612A: data, not code

    add  [hl]                                     ; $612C: $86
    inc  bc                                       ; $612D: $03
    nop                                           ; $612E: $00
    nop                                           ; $612F: $00
    DB   $20, $35                                 ; $6130: data, not code

    add  [hl]                                     ; $6132: $86
    ld   [bc], a                                  ; $6133: $02
    nop                                           ; $6134: $00
    nop                                           ; $6135: $00
    jr   nz, @+$29                                ; $6136: $20 $27

    add  [hl]                                     ; $6138: $86
    ld   [bc], a                                  ; $6139: $02
    nop                                           ; $613A: $00
    nop                                           ; $613B: $00
    DB   $20, $1C                                 ; $613C: data, not code

    add  a                                        ; $613E: $87
    ld   [bc], a                                  ; $613F: $02
    nop                                           ; $6140: $00
    nop                                           ; $6141: $00
    DB   $20, $0A                                 ; $6142: data, not code

    add  [hl]                                     ; $6144: $86
    ld   [bc], a                                  ; $6145: $02
    nop                                           ; $6146: $00
    nop                                           ; $6147: $00
    ld   b, b                                     ; $6148: $40
    ei                                            ; $6149: $FB
    add  l                                        ; $614A: $85
    ld   bc, $0000                                ; $614B: $01 $00 $00

jr_007_614E:
    ld   h, b                                     ; $614E: $60
    DB   $ED                                      ; $614F: $ED
    add  l                                        ; $6150: $85
    ld   bc, $00EE                                ; $6151: $01 $EE $00
    nop                                           ; $6154: $00
    nop                                           ; $6155: $00
    adc  a                                        ; $6156: $8F
    rst  $38                                      ; $6157: $FF

Data_007_6158:
    nop                                           ; $6158: $00
    ld   b, b                                     ; $6159: $40

jr_007_615A:
    DB   $20, $10                                 ; $615A: data, not code

    add  a                                        ; $615C: $87

jr_007_615D:
    ld   bc, $4000                                ; $615D: $01 $00 $40
    ld   b, b                                     ; $6160: $40
    inc  de                                       ; $6161: $13
    add  a                                        ; $6162: $87
    ld   bc, $4000                                ; $6163: $01 $00 $40
    ld   h, b                                     ; $6166: $60

jr_007_6167:
    dec  d                                        ; $6167: $15
    add  a                                        ; $6168: $87
    ld   bc, $4000                                ; $6169: $01 $00 $40

jr_007_616C:
    add  b                                        ; $616C: $80
    rla                                           ; $616D: $17

jr_007_616E:
    add  a                                        ; $616E: $87
    ld   bc, $4000                                ; $616F: $01 $00 $40
    and  b                                        ; $6172: $A0
    add  hl, de                                   ; $6173: $19
    add  a                                        ; $6174: $87
    ld   bc, $4000                                ; $6175: $01 $00 $40
    ret  nz                                       ; $6178: $C0

    dec  de                                       ; $6179: $1B
    add  a                                        ; $617A: $87

jr_007_617B:
    ld   bc, $0000                                ; $617B: $01 $00 $00

jr_007_617E:
    ld   [$8F00], sp                              ; $617E: $08 $00 $8F
    inc  bc                                       ; $6181: $03

jr_007_6182:
    nop                                           ; $6182: $00
    ret  nz                                       ; $6183: $C0

    ld   h, b                                     ; $6184: $60
    DB   $10                                      ; $6185: $10

jr_007_6186:
    add  a                                        ; $6186: $87
    ld   b, $00                                   ; $6187: $06 $00
    nop                                           ; $6189: $00
    ld   [$8F00], sp                              ; $618A: $08 $00 $8F
    inc  c                                        ; $618D: $0C
    nop                                           ; $618E: $00
    add  b                                        ; $618F: $80
    ld   h, b                                     ; $6190: $60
    add  [hl]                                     ; $6191: $86
    add  l                                        ; $6192: $85
    ld   bc, $8000                                ; $6193: $01 $00 $80
    ld   [hl], b                                  ; $6196: $70
    sub  [hl]                                     ; $6197: $96
    add  l                                        ; $6198: $85
    ld   bc, $8000                                ; $6199: $01 $00 $80
    add  b                                        ; $619C: $80
    and  [hl]                                     ; $619D: $A6
    add  l                                        ; $619E: $85
    ld   bc, $8000                                ; $619F: $01 $00 $80
    sub  b                                        ; $61A2: $90
    or   [hl]                                     ; $61A3: $B6
    add  l                                        ; $61A4: $85
    ld   bc, $8000                                ; $61A5: $01 $00 $80
    and  b                                        ; $61A8: $A0
    add  $85                                      ; $61A9: $C6 $85
    ld   bc, $8000                                ; $61AB: $01 $00 $80
    and  b                                        ; $61AE: $A0
    sub  $85                                      ; $61AF: $D6 $85
    ld   bc, $0000                                ; $61B1: $01 $00 $00
    ld   [$8F00], sp                              ; $61B4: $08 $00 $8F
    rst  $38                                      ; $61B7: $FF

Data_007_61B8:
    rst  $38                                      ; $61B8: $FF
    nop                                           ; $61B9: $00
    nop                                           ; $61BA: $00
    nop                                           ; $61BB: $00
    adc  a                                        ; $61BC: $8F
    add  hl, bc                                   ; $61BD: $09
    nop                                           ; $61BE: $00
    nop                                           ; $61BF: $00
    jr   nz, @+$16                                ; $61C0: $20 $14

    add  a                                        ; $61C2: $87
    ld   b, $00                                   ; $61C3: $06 $00
    nop                                           ; $61C5: $00
    nop                                           ; $61C6: $00
    nop                                           ; $61C7: $00
    adc  a                                        ; $61C8: $8F
    inc  c                                        ; $61C9: $0C
    nop                                           ; $61CA: $00
    nop                                           ; $61CB: $00
    nop                                           ; $61CC: $00
    nop                                           ; $61CD: $00
    adc  a                                        ; $61CE: $8F
    add  hl, bc                                   ; $61CF: $09
    nop                                           ; $61D0: $00
    nop                                           ; $61D1: $00
    DB   $20, $89                                 ; $61D2: data, not code

    add  l                                        ; $61D4: $85
    ld   b, $EE                                   ; $61D5: $06 $EE
    nop                                           ; $61D7: $00
    nop                                           ; $61D8: $00
    nop                                           ; $61D9: $00
    adc  a                                        ; $61DA: $8F
    rst  $38                                      ; $61DB: $FF

Data_007_61DC:
    ld   [$095D], sp                              ; $61DC: $08 $5D $09
    add  c                                        ; $61DF: $81
    ld   e, l                                     ; $61E0: $5D
    ld   bc, $5D00                                ; $61E1: $01 $00 $5D
    inc  b                                        ; $61E4: $04
    add  hl, bc                                   ; $61E5: $09
    ld   [hl-], a                                 ; $61E6: $32
    ld   [$5D08], sp                              ; $61E7: $08 $08 $5D
    dec  c                                        ; $61EA: $0D
    add  c                                        ; $61EB: $81
    ld   e, l                                     ; $61EC: $5D
    ld   bc, $5D08                                ; $61ED: $01 $08 $5D
    inc  b                                        ; $61F0: $04
    add  hl, bc                                   ; $61F1: $09
    ld   [hl-], a                                 ; $61F2: $32
    ld   [$5D00], sp                              ; $61F3: $08 $00 $5D
    rst  $38                                      ; $61F6: $FF

Data_007_61F7:
    add  b                                        ; $61F7: $80
    ld   h, d                                     ; $61F8: $62
    add  c                                        ; $61F9: $81
    ld   h, d                                     ; $61FA: $62
    sub  e                                        ; $61FB: $93
    ld   d, c                                     ; $61FC: $51
    add  [hl]                                     ; $61FD: $86
    jr   nz, @+$36                                ; $61FE: $20 $34

    rlca                                          ; $6200: $07
    dec  d                                        ; $6201: $15
    add  hl, hl                                   ; $6202: $29
    ld   [hl], $02                                ; $6203: $36 $02
    add  hl, hl                                   ; $6205: $29
    ld   b, l                                     ; $6206: $45

Data_007_6207:
    DB   $24, $00, $F0, $62, $87, $08, $24, $00, $F0, $6B, $87, $08, $24, $00, $F0, $62
    DB   $87, $08, $24, $00, $F0, $59, $87, $08, $00, $00, $08, $00, $8F, $FF

Data_007_6225:
    DB   $00, $80
    DB   $A0, $9D, $87, $01, $00, $00, $00, $00, $8F, $FF

Data_007_6231:
    DB   $00, $40, $60, $62, $87, $02
    DB   $00, $40, $A0, $6B, $87, $04, $00, $00, $08, $00, $8F, $FF

Data_007_6243:
    DB   $00, $08, $00, $8F
    DB   $06, $00, $08, $00, $8F, $FF

Data_007_624D:
    DB   $FF, $00, $00, $00, $8F, $06, $00, $00, $00, $00
    DB   $8F, $FF

Data_007_6259:
    DB   $08, $00, $06, $08, $00, $FF

Data_007_625F:
    DB   $00, $40, $60, $B1, $87, $01, $00, $40
    DB   $E5, $B6, $87, $20, $00, $00, $08, $00, $8F, $FF

Data_007_6271:
    DB   $00, $80, $F1, $73, $87, $02
    DB   $00, $80, $F1, $8A, $87, $02, $00, $80, $F1, $A7, $87, $02, $00, $80, $F1, $90
    DB   $87, $02, $00, $80, $F1, $C4, $87, $02, $00, $00, $08, $90, $87, $FF

Data_007_6295:
    DB   $00, $08
    DB   $90, $87, $07, $80, $71, $73, $87, $02, $80, $71, $8A, $87, $02, $80, $71, $A7
    DB   $87, $02, $80, $71, $90, $87, $02, $80, $71, $C4, $87, $02, $00, $08, $90, $87
    DB   $FF

Data_007_62B8:
    nop                                           ; $62B8: $00
    add  b                                        ; $62B9: $80
    ldh  a, [rNR21]                               ; $62BA: $F0 $16
    add  h                                        ; $62BC: $84
    ld   bc, $8000                                ; $62BD: $01 $00 $80
    ldh  [$FFF0], a                               ; $62C0: $E0 $F0
    add  e                                        ; $62C2: $83
    ld   bc, $8000                                ; $62C3: $01 $00 $80
    ret  nc                                       ; $62C6: $D0

    DB   $DA, $83, $01                            ; $62C7: data, not code

    nop                                           ; $62CA: $00
    add  b                                        ; $62CB: $80
    ret  nz                                       ; $62CC: $C0

    cp   e                                        ; $62CD: $BB
    add  e                                        ; $62CE: $83
    ld   bc, $8000                                ; $62CF: $01 $00 $80
    or   b                                        ; $62D2: $B0
    sbc  e                                        ; $62D3: $9B
    add  e                                        ; $62D4: $83
    ld   bc, $8000                                ; $62D5: $01 $00 $80
    and  b                                        ; $62D8: $A0
    ld   a, e                                     ; $62D9: $7B
    add  e                                        ; $62DA: $83
    ld   bc, $8000                                ; $62DB: $01 $00 $80
    sub  b                                        ; $62DE: $90
    ld   d, [hl]                                  ; $62DF: $56
    add  e                                        ; $62E0: $83
    ld   bc, $8000                                ; $62E1: $01 $00 $80
    add  b                                        ; $62E4: $80
    ld   [hl], $83                                ; $62E5: $36 $83
    ld   bc, $8000                                ; $62E7: $01 $00 $80
    ld   [hl], b                                  ; $62EA: $70
    ld   [de], a                                  ; $62EB: $12
    add  e                                        ; $62EC: $83
    ld   bc, $8000                                ; $62ED: $01 $00 $80
    ld   h, b                                     ; $62F0: $60
    ldh  a, [$FF83]                               ; $62F1: $F0 $83
    ld   bc, $8000                                ; $62F3: $01 $00 $80
    ld   d, d                                     ; $62F6: $52
    add  $82                                      ; $62F7: $C6 $82
    inc  bc                                       ; $62F9: $03
    nop                                           ; $62FA: $00
    nop                                           ; $62FB: $00
    ld   [$8F00], sp                              ; $62FC: $08 $00 $8F
    rst  $38                                      ; $62FF: $FF

Data_007_6300:
    ldh  a, [$FF6D]                               ; $6300: $F0 $6D
    cp   $08                                      ; $6302: $FE $08
    ld   d, c                                     ; $6304: $51
    rst  $38                                      ; $6305: $FF

Data_007_6306:
    ldh  a, [$FF67]                               ; $6306: $F0 $67
    ld   b, $F0                                   ; $6308: $06 $F0
    ld   h, [hl]                                  ; $630A: $66
    ld   b, $F0                                   ; $630B: $06 $F0
    ld   h, l                                     ; $630D: $65
    ld   b, $F0                                   ; $630E: $06 $F0
    ld   h, h                                     ; $6310: $64
    ld   b, $F0                                   ; $6311: $06 $F0
    ld   h, e                                     ; $6313: $63
    ld   b, $F0                                   ; $6314: $06 $F0
    ld   h, d                                     ; $6316: $62
    ld   b, $F0                                   ; $6317: $06 $F0
    ld   h, c                                     ; $6319: $61
    ld   b, $F0                                   ; $631A: $06 $F0
    ld   h, b                                     ; $631C: $60
    ld   b, $F0                                   ; $631D: $06 $F0
    ld   d, a                                     ; $631F: $57
    dec  b                                        ; $6320: $05
    ldh  a, [rRP]                                 ; $6321: $F0 $56
    dec  b                                        ; $6323: $05
    ldh  a, [rHDMA5]                              ; $6324: $F0 $55
    dec  b                                        ; $6326: $05
    ldh  a, [rHDMA4]                              ; $6327: $F0 $54
    dec  b                                        ; $6329: $05
    ldh  a, [rHDMA3]                              ; $632A: $F0 $53
    dec  b                                        ; $632C: $05
    ldh  a, [rHDMA2]                              ; $632D: $F0 $52
    dec  b                                        ; $632F: $05
    ldh  a, [rHDMA1]                              ; $6330: $F0 $51
    dec  b                                        ; $6332: $05
    ldh  a, [$FF50]                               ; $6333: $F0 $50
    dec  b                                        ; $6335: $05
    ldh  a, [rBGP]                                ; $6336: $F0 $47
    inc  b                                        ; $6338: $04
    ldh  a, [rDMA]                                ; $6339: $F0 $46
    inc  b                                        ; $633B: $04
    ldh  a, [rLYC]                                ; $633C: $F0 $45
    inc  b                                        ; $633E: $04
    ldh  a, [rLY]                                 ; $633F: $F0 $44
    inc  b                                        ; $6341: $04
    ldh  a, [rSCX]                                ; $6342: $F0 $43
    inc  b                                        ; $6344: $04
    ldh  a, [rSCY]                                ; $6345: $F0 $42
    inc  b                                        ; $6347: $04
    ldh  a, [rSTAT]                               ; $6348: $F0 $41
    inc  b                                        ; $634A: $04
    ldh  a, [rLCDC]                               ; $634B: $F0 $40
    inc  b                                        ; $634D: $04
    ret  nc                                       ; $634E: $D0

    scf                                           ; $634F: $37
    ld   [$35D0], sp                              ; $6350: $08 $D0 $35
    ld   [$33D0], sp                              ; $6353: $08 $D0 $33
    ld   [$31D0], sp                              ; $6356: $08 $D0 $31
    ld   [$27C0], sp                              ; $6359: $08 $C0 $27
    rlca                                          ; $635C: $07
    ret  nz                                       ; $635D: $C0

    dec  h                                        ; $635E: $25
    rlca                                          ; $635F: $07
    ret  nz                                       ; $6360: $C0

    inc  hl                                       ; $6361: $23
    rlca                                          ; $6362: $07
    ret  nz                                       ; $6363: $C0

    ld   hl, $7007                                ; $6364: $21 $07 $70
    rla                                           ; $6367: $17
    rlca                                          ; $6368: $07
    ld   [hl], b                                  ; $6369: $70
    dec  d                                        ; $636A: $15
    rlca                                          ; $636B: $07
    ld   [hl], b                                  ; $636C: $70
    inc  de                                       ; $636D: $13
    rlca                                          ; $636E: $07
    ld   [hl], b                                  ; $636F: $70
    DB   $10                                      ; $6370: $10
    rlca                                          ; $6371: $07
    ld   d, b                                     ; $6372: $50
    rla                                           ; $6373: $17
    rlca                                          ; $6374: $07
    ld   d, b                                     ; $6375: $50
    dec  d                                        ; $6376: $15
    rlca                                          ; $6377: $07
    ld   d, b                                     ; $6378: $50
    inc  de                                       ; $6379: $13
    rlca                                          ; $637A: $07
    ld   d, b                                     ; $637B: $50
    DB   $10                                      ; $637C: $10
    rlca                                          ; $637D: $07
    ld   b, b                                     ; $637E: $40
    rla                                           ; $637F: $17
    rlca                                          ; $6380: $07
    ld   b, b                                     ; $6381: $40
    dec  d                                        ; $6382: $15
    rlca                                          ; $6383: $07
    ld   b, b                                     ; $6384: $40
    inc  de                                       ; $6385: $13
    rlca                                          ; $6386: $07
    ld   b, b                                     ; $6387: $40
    DB   $10                                      ; $6388: $10
    rlca                                          ; $6389: $07
    jr   nc, jr_007_63A3                          ; $638A: $30 $17

    rlca                                          ; $638C: $07
    jr   nc, jr_007_63A4                          ; $638D: $30 $15

    rlca                                          ; $638F: $07
    jr   nc, jr_007_63A5                          ; $6390: $30 $13

    rlca                                          ; $6392: $07
    jr   nc, jr_007_63A5                          ; $6393: $30 $10

    rlca                                          ; $6395: $07
    jr   nz, @+$19                                ; $6396: $20 $17

    rlca                                          ; $6398: $07
    jr   nz, @+$17                                ; $6399: $20 $15

    rlca                                          ; $639B: $07
    jr   nz, @+$15                                ; $639C: $20 $13

    rlca                                          ; $639E: $07
    jr   nz, @+$12                                ; $639F: $20 $10

    rlca                                          ; $63A1: $07
    DB   $10                                      ; $63A2: $10

jr_007_63A3:
    rla                                           ; $63A3: $17

jr_007_63A4:
    rlca                                          ; $63A4: $07

jr_007_63A5:
    DB   $10                                      ; $63A5: $10
    dec  d                                        ; $63A6: $15
    rlca                                          ; $63A7: $07
    DB   $10                                      ; $63A8: $10
    inc  de                                       ; $63A9: $13
    rlca                                          ; $63AA: $07
    DB   $10                                      ; $63AB: $10
    DB   $10                                      ; $63AC: $10
    rlca                                          ; $63AD: $07
    ld   [$FF25], sp                              ; $63AE: $08 $25 $FF

Data_007_63B1:
    DB   $1F, $80, $29, $C4, $87, $01, $17, $80, $92, $8A, $87, $01, $00, $80, $08, $9D
    DB   $87, $02, $1F, $80, $29, $DF, $87, $01, $17, $80, $92, $BE, $87, $01, $00, $80
    DB   $08, $9D, $87, $02, $1F, $80, $29, $C4, $87, $01, $17, $80, $92, $8A, $87, $01
    DB   $00, $80, $08, $9D, $87, $02, $1F, $80, $29, $DF, $87, $01, $17, $80, $92, $BE
    DB   $87, $01

    nop                                           ; $63F3: $00
    add  b                                        ; $63F4: $80
    ld   [$879D], sp                              ; $63F5: $08 $9D $87
    ld   [bc], a                                  ; $63F8: $02
    rra                                           ; $63F9: $1F
    add  b                                        ; $63FA: $80
    add  hl, hl                                   ; $63FB: $29
    adc  $87                                      ; $63FC: $CE $87
    ld   bc, $8017                                ; $63FE: $01 $17 $80
    sub  d                                        ; $6401: $92
    sbc  l                                        ; $6402: $9D
    add  a                                        ; $6403: $87
    ld   bc, $8000                                ; $6404: $01 $00 $80
    ld   [$879D], sp                              ; $6407: $08 $9D $87
    ld   [bc], a                                  ; $640A: $02
    nop                                           ; $640B: $00
    add  b                                        ; $640C: $80
    ld   [$87DF], sp                              ; $640D: $08 $DF $87
    rst  $38                                      ; $6410: $FF

Data_007_6411:
    DB   $00, $80, $A0, $F7, $86, $01, $00, $80, $A0, $06, $87, $01, $00, $80, $A0, $14
    DB   $87, $01, $00, $80, $A0, $21, $87, $01, $00, $80, $A0, $2D, $87, $01, $00, $80
    DB   $A0, $39, $87, $01, $00, $80, $A0, $44, $87, $01, $00, $80, $90, $4F, $87, $01
    DB   $00, $80, $80, $59, $87, $01, $00, $80, $70, $62, $87, $01, $00, $80, $60, $6B
    DB   $87, $01, $00, $80, $50, $73, $87, $01, $00, $80, $40, $7B, $87, $01, $00, $80
    DB   $30, $83, $87, $01, $00, $80, $08, $7B, $87, $FF

Data_007_646B:
    DB   $F0, $66, $20, $F0, $65, $06
    DB   $F0, $55, $06, $F0, $54, $06, $F0, $45, $06, $E0, $44, $05, $D0, $33, $05, $C0
    DB   $32, $05, $B0, $22, $05, $A0, $21, $04, $80, $11, $04, $60, $10, $04, $40, $01
    DB   $04, $21, $00, $04, $08, $00, $FF

Data_007_6498:
    DB   $00, $80, $39, $BE, $87, $07, $00, $80, $92
    DB   $BE, $87, $07, $00, $80, $39, $BE, $87, $07, $00, $80, $92, $BE, $87, $07, $00
    DB   $80, $39, $BE, $87, $07, $00, $80, $92, $BE, $87, $07, $00, $80, $39, $BE, $87
    DB   $07, $00, $80, $92, $BE, $87, $07, $00, $80, $39, $BE, $87, $07, $00, $80, $92
    DB   $BE, $87, $07, $00, $80, $2A, $BE, $87, $07, $00, $80, $72, $BE, $87, $07, $00
    DB   $80, $2A, $BE, $87, $07, $00, $80, $72, $BE, $87, $07, $00, $80, $2A, $BE, $87
    DB   $07, $00, $80, $72, $BE, $87, $07, $00, $80, $2A, $BE, $87, $07, $00, $80, $72
    DB   $BE, $87, $07, $00, $80, $2A, $BE, $87, $07, $00, $80, $72, $BE, $87, $07, $00
    DB   $80, $1D, $BE, $87, $07, $00, $80, $52, $BE, $87, $07, $00, $80, $1D, $BE, $87
    DB   $07, $00, $80, $52, $BE, $87, $07, $00, $80, $1D, $BE, $87, $07, $00, $80, $52
    DB   $BE, $87, $07, $00, $80, $1D, $BE, $87, $07, $00, $80, $52, $BE, $87, $07, $00
    DB   $80, $1D, $BE, $87, $07, $00, $80, $52, $BE, $87, $07, $00, $80, $1E, $BE, $87
    DB   $07, $00, $80, $32, $BE, $87, $07, $00, $80, $1E, $BE, $87, $07, $00, $80, $32
    DB   $BE, $87, $07, $00, $80, $1E, $BE, $87, $07, $00, $80, $32, $BE, $87, $07, $00
    DB   $80, $1E, $BE, $87, $07, $00, $80, $32, $BE, $87, $07, $00, $80, $1E, $BE, $87
    DB   $07, $00, $80, $32, $BE, $87, $07, $00, $80, $1F, $BE, $87, $07, $00, $80, $22
    DB   $BE, $87, $07, $00, $80, $1F, $BE, $87, $07, $00, $80, $22, $BE, $87, $07, $00
    DB   $80, $1F, $BE, $87, $07, $00, $80, $22, $BE, $87, $07, $00, $80, $1F, $BE, $87
    DB   $07, $00, $80, $22, $BE, $87, $07, $00, $80, $1F, $BE, $87, $07, $00, $80, $22
    DB   $BE, $87, $07, $00, $80, $08, $BE, $87, $FF

Data_007_65CA:
    nop                                           ; $65CA: $00
    add  b                                        ; $65CB: $80
    pop  af                                       ; $65CC: $F1
    ld   d, $84                                   ; $65CD: $16 $84
    ld   a, [bc]                                  ; $65CF: $0A
    nop                                           ; $65D0: $00
    add  b                                        ; $65D1: $80
    pop  af                                       ; $65D2: $F1
    push hl                                       ; $65D3: $E5
    add  h                                        ; $65D4: $84
    rlca                                          ; $65D5: $07
    nop                                           ; $65D6: $00
    add  b                                        ; $65D7: $80
    pop  af                                       ; $65D8: $F1
    ld   h, e                                     ; $65D9: $63
    add  l                                        ; $65DA: $85
    rlca                                          ; $65DB: $07
    nop                                           ; $65DC: $00
    add  b                                        ; $65DD: $80
    pop  af                                       ; $65DE: $F1
    ld   a, [bc]                                  ; $65DF: $0A
    add  [hl]                                     ; $65E0: $86
    rlca                                          ; $65E1: $07
    nop                                           ; $65E2: $00
    add  b                                        ; $65E3: $80
    pop  af                                       ; $65E4: $F1
    push hl                                       ; $65E5: $E5
    add  h                                        ; $65E6: $84
    rlca                                          ; $65E7: $07
    nop                                           ; $65E8: $00
    add  b                                        ; $65E9: $80
    pop  af                                       ; $65EA: $F1
    ld   h, e                                     ; $65EB: $63
    add  l                                        ; $65EC: $85
    rlca                                          ; $65ED: $07
    nop                                           ; $65EE: $00
    add  b                                        ; $65EF: $80
    pop  af                                       ; $65F0: $F1
    ld   a, [bc]                                  ; $65F1: $0A
    add  [hl]                                     ; $65F2: $86
    add  hl, bc                                   ; $65F3: $09
    nop                                           ; $65F4: $00
    add  b                                        ; $65F5: $80
    pop  af                                       ; $65F6: $F1
    ld   [hl], d                                  ; $65F7: $72
    add  [hl]                                     ; $65F8: $86
    add  hl, bc                                   ; $65F9: $09
    nop                                           ; $65FA: $00
    add  b                                        ; $65FB: $80
    pop  af                                       ; $65FC: $F1
    ld   h, e                                     ; $65FD: $63
    add  l                                        ; $65FE: $85
    ld   a, [bc]                                  ; $65FF: $0A
    nop                                           ; $6600: $00
    add  b                                        ; $6601: $80
    pop  af                                       ; $6602: $F1
    ld   a, [bc]                                  ; $6603: $0A
    add  [hl]                                     ; $6604: $86
    ld   a, [bc]                                  ; $6605: $0A
    nop                                           ; $6606: $00
    add  b                                        ; $6607: $80
    pop  af                                       ; $6608: $F1
    ld   [hl], d                                  ; $6609: $72
    add  [hl]                                     ; $660A: $86
    inc  c                                        ; $660B: $0C
    nop                                           ; $660C: $00
    add  b                                        ; $660D: $80
    pop  af                                       ; $660E: $F1
    or   d                                        ; $660F: $B2
    add  [hl]                                     ; $6610: $86
    inc  c                                        ; $6611: $0C
    nop                                           ; $6612: $00
    add  b                                        ; $6613: $80
    pop  af                                       ; $6614: $F1
    ld   b, $87                                   ; $6615: $06 $87
    stop                                          ; $6617: $10 $00
    add  b                                        ; $6619: $80
    ld   [$8706], sp                              ; $661A: $08 $06 $87
    rst  $38                                      ; $661D: $FF

Data_007_661E:
    add  b                                        ; $661E: $80
    ld   [$8416], sp                              ; $661F: $08 $16 $84
    dec  c                                        ; $6622: $0D
    add  b                                        ; $6623: $80
    ld   h, d                                     ; $6624: $62
    ld   d, $84                                   ; $6625: $16 $84
    ld   a, [bc]                                  ; $6627: $0A
    add  b                                        ; $6628: $80
    ld   h, d                                     ; $6629: $62
    push hl                                       ; $662A: $E5
    add  h                                        ; $662B: $84
    rlca                                          ; $662C: $07
    add  b                                        ; $662D: $80
    ld   h, d                                     ; $662E: $62
    ld   h, e                                     ; $662F: $63
    add  l                                        ; $6630: $85
    rlca                                          ; $6631: $07
    add  b                                        ; $6632: $80
    ld   h, d                                     ; $6633: $62
    ld   a, [bc]                                  ; $6634: $0A
    add  [hl]                                     ; $6635: $86
    rlca                                          ; $6636: $07
    add  b                                        ; $6637: $80
    ld   h, d                                     ; $6638: $62
    push hl                                       ; $6639: $E5
    add  h                                        ; $663A: $84
    rlca                                          ; $663B: $07
    add  b                                        ; $663C: $80
    ld   h, d                                     ; $663D: $62
    ld   h, e                                     ; $663E: $63
    add  l                                        ; $663F: $85
    rlca                                          ; $6640: $07
    add  b                                        ; $6641: $80
    ld   h, d                                     ; $6642: $62
    ld   a, [bc]                                  ; $6643: $0A
    add  [hl]                                     ; $6644: $86
    add  hl, bc                                   ; $6645: $09
    add  b                                        ; $6646: $80
    ld   h, d                                     ; $6647: $62
    ld   [hl], d                                  ; $6648: $72
    add  [hl]                                     ; $6649: $86
    add  hl, bc                                   ; $664A: $09
    add  b                                        ; $664B: $80
    ld   h, d                                     ; $664C: $62
    ld   h, e                                     ; $664D: $63
    add  l                                        ; $664E: $85
    ld   a, [bc]                                  ; $664F: $0A
    add  b                                        ; $6650: $80
    ld   h, d                                     ; $6651: $62
    ld   a, [bc]                                  ; $6652: $0A
    add  [hl]                                     ; $6653: $86
    ld   a, [bc]                                  ; $6654: $0A
    add  b                                        ; $6655: $80
    ld   h, d                                     ; $6656: $62
    ld   [hl], d                                  ; $6657: $72
    add  [hl]                                     ; $6658: $86
    inc  c                                        ; $6659: $0C
    add  b                                        ; $665A: $80
    ld   h, d                                     ; $665B: $62
    or   d                                        ; $665C: $B2
    add  [hl]                                     ; $665D: $86
    inc  c                                        ; $665E: $0C
    add  b                                        ; $665F: $80
    ld   h, d                                     ; $6660: $62
    ld   b, $87                                   ; $6661: $06 $87
    DB   $10                                      ; $6663: $10
    add  b                                        ; $6664: $80
    ld   [$8706], sp                              ; $6665: $08 $06 $87
    rst  $38                                      ; $6668: $FF

Data_007_6669:
    DB   $00, $80, $D4, $F7, $86, $04, $00, $80, $D4, $6B, $87, $04, $00, $80, $D4, $2D
    DB   $87, $04, $00, $80, $D4, $73, $87, $04, $00, $80, $D4, $A2, $87, $04, $00, $80
    DB   $D4, $C4, $87, $04, $00, $80, $34, $C4, $87, $04, $00, $00, $08, $00, $8F, $FF

Data_007_6699:
    nop                                           ; $6699: $00
    add  b                                        ; $669A: $80
    jr   nz, @+$23                                ; $669B: $20 $21

    add  a                                        ; $669D: $87
    ld   bc, $8000                                ; $669E: $01 $00 $80
    DB   $30, $39                                 ; $66A1: data, not code

    add  a                                        ; $66A3: $87
    ld   bc, $8000                                ; $66A4: $01 $00 $80
    ld   b, b                                     ; $66A7: $40
    ld   c, a                                     ; $66A8: $4F
    add  a                                        ; $66A9: $87
    ld   bc, $8000                                ; $66AA: $01 $00 $80
    ld   d, b                                     ; $66AD: $50
    ld   h, d                                     ; $66AE: $62
    add  a                                        ; $66AF: $87
    ld   bc, $8000                                ; $66B0: $01 $00 $80
    ld   h, b                                     ; $66B3: $60
    ld   [hl], e                                  ; $66B4: $73
    add  a                                        ; $66B5: $87
    ld   bc, $8000                                ; $66B6: $01 $00 $80
    ld   [hl], b                                  ; $66B9: $70
    ld   a, e                                     ; $66BA: $7B
    add  a                                        ; $66BB: $87
    ld   bc, $8000                                ; $66BC: $01 $00 $80
    add  b                                        ; $66BF: $80
    adc  d                                        ; $66C0: $8A
    add  a                                        ; $66C1: $87
    ld   bc, $8000                                ; $66C2: $01 $00 $80
    sub  b                                        ; $66C5: $90
    dec  l                                        ; $66C6: $2D
    add  a                                        ; $66C7: $87
    ld   bc, $8000                                ; $66C8: $01 $00 $80
    and  b                                        ; $66CB: $A0
    and  d                                        ; $66CC: $A2
    add  a                                        ; $66CD: $87
    ld   bc, $8000                                ; $66CE: $01 $00 $80
    or   e                                        ; $66D1: $B3
    xor  h                                        ; $66D2: $AC
    add  a                                        ; $66D3: $87
    inc  bc                                       ; $66D4: $03
    nop                                           ; $66D5: $00
    nop                                           ; $66D6: $00
    ld   [$8F00], sp                              ; $66D7: $08 $00 $8F
    rst  $38                                      ; $66DA: $FF

Data_007_66DB:
    nop                                           ; $66DB: $00

jr_007_66DC:
    ld   [$8F00], sp                              ; $66DC: $08 $00 $8F
    inc  b                                        ; $66DF: $04
    add  b                                        ; $66E0: $80
    jr   nz, @+$23                                ; $66E1: $20 $21

    add  a                                        ; $66E3: $87
    ld   bc, $2080                                ; $66E4: $01 $80 $20
    add  hl, sp                                   ; $66E7: $39
    add  a                                        ; $66E8: $87
    ld   bc, $2080                                ; $66E9: $01 $80 $20
    ld   c, a                                     ; $66EC: $4F
    add  a                                        ; $66ED: $87
    ld   bc, $2080                                ; $66EE: $01 $80 $20
    ld   h, d                                     ; $66F1: $62
    add  a                                        ; $66F2: $87
    ld   bc, $2080                                ; $66F3: $01 $80 $20
    ld   [hl], e                                  ; $66F6: $73
    add  a                                        ; $66F7: $87
    ld   bc, $2080                                ; $66F8: $01 $80 $20
    ld   a, e                                     ; $66FB: $7B
    add  a                                        ; $66FC: $87
    ld   bc, $3080                                ; $66FD: $01 $80 $30
    adc  d                                        ; $6700: $8A
    add  a                                        ; $6701: $87
    ld   bc, $3080                                ; $6702: $01 $80 $30
    sub  a                                        ; $6705: $97
    add  a                                        ; $6706: $87
    ld   bc, $3080                                ; $6707: $01 $80 $30
    and  d                                        ; $670A: $A2
    add  a                                        ; $670B: $87
    ld   bc, $3480                                ; $670C: $01 $80 $34
    xor  h                                        ; $670F: $AC
    add  a                                        ; $6710: $87
    inc  bc                                       ; $6711: $03
    nop                                           ; $6712: $00
    ld   [$8F00], sp                              ; $6713: $08 $00 $8F
    rst  $38                                      ; $6716: $FF

Data_007_6717:
    rst  $38                                      ; $6717: $FF
    nop                                           ; $6718: $00
    nop                                           ; $6719: $00
    nop                                           ; $671A: $00
    adc  a                                        ; $671B: $8F
    ld   [bc], a                                  ; $671C: $02
    nop                                           ; $671D: $00
    nop                                           ; $671E: $00
    nop                                           ; $671F: $00
    nop                                           ; $6720: $00
    adc  a                                        ; $6721: $8F
    rst  $38                                      ; $6722: $FF

Data_007_6723:
    DB   $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

    nop                                           ; $6733: $00
    nop                                           ; $6734: $00
    nop                                           ; $6735: $00
    nop                                           ; $6736: $00
    nop                                           ; $6737: $00
    nop                                           ; $6738: $00
    nop                                           ; $6739: $00
    nop                                           ; $673A: $00
    rst  $38                                      ; $673B: $FF
    rst  $38                                      ; $673C: $FF
    rst  $38                                      ; $673D: $FF
    rst  $38                                      ; $673E: $FF
    rst  $38                                      ; $673F: $FF
    rst  $38                                      ; $6740: $FF
    rst  $38                                      ; $6741: $FF
    rst  $38                                      ; $6742: $FF

Data_007_6743:
    DB   $00, $11, $22, $33, $44, $55, $66, $77, $88, $99, $AA, $BB, $CC, $DD, $EE, $FF

    ld   bc, $4523                                ; $6753: $01 $23 $45
    ld   h, a                                     ; $6756: $67
    adc  c                                        ; $6757: $89
    xor  e                                        ; $6758: $AB
    call $FEEF                                    ; $6759: $CD $EF $FE
    call c, $98BA                                 ; $675C: $DC $BA $98
    halt                                          ; $675F: $76
    ld   d, h                                     ; $6760: $54
    ld   [hl-], a                                 ; $6761: $32
    DB   $10                                      ; $6762: $10
    ld   bc, $4523                                ; $6763: $01 $23 $45
    ld   h, a                                     ; $6766: $67
    adc  c                                        ; $6767: $89
    xor  e                                        ; $6768: $AB
    call Call_000_00EF                            ; $6769: $CD $EF $00
    nop                                           ; $676C: $00
    nop                                           ; $676D: $00
    nop                                           ; $676E: $00
    nop                                           ; $676F: $00
    nop                                           ; $6770: $00
    nop                                           ; $6771: $00
    nop                                           ; $6772: $00
    ld   a, [bc]                                  ; $6773: $0A
    jr   c, @-$5F                                 ; $6774: $38 $9F

    and  $49                                      ; $6776: $E6 $49
    cpl                                           ; $6778: $2F
    adc  $27                                      ; $6779: $CE $27
    ld   h, e                                     ; $677B: $63
    rra                                           ; $677C: $1F
    ld   d, $4E                                   ; $677D: $16 $4E
    or   l                                        ; $677F: $B5
    jp   z, $735D                                 ; $6780: $CA $5D $73

Data_007_6783:
    DB   $80, $62, $81, $62, $93, $51, $86, $20, $34, $07, $15, $29, $36, $02, $29, $45

    adc  b                                        ; $6793: $88
    nop                                           ; $6794: $00
    ld   [hl], a                                  ; $6795: $77
    ld   de, $2266                                ; $6796: $11 $66 $22
    ld   d, l                                     ; $6799: $55
    inc  sp                                       ; $679A: $33
    ld   b, h                                     ; $679B: $44
    ld   b, h                                     ; $679C: $44
    inc  sp                                       ; $679D: $33
    ld   d, l                                     ; $679E: $55
    ld   [hl+], a                                 ; $679F: $22
    ld   h, [hl]                                  ; $67A0: $66
    ld   de, $3E77                                ; $67A1: $11 $77 $3E
    ld   bc, $8DEA                                ; $67A4: $01 $EA $8D
    DB   $D3                                      ; $67A7: $D3
    ret                                           ; $67A8: $C9


Call_007_67A9:
    ld   a, [$D38D]                               ; $67A9: $FA $8D $D3
    and  a                                        ; $67AC: $A7
    ret  z                                        ; $67AD: $C8

    ld   c, a                                     ; $67AE: $4F
    cp   $01                                      ; $67AF: $FE $01
    jr   z, jr_007_67B5                           ; $67B1: $28 $02

    jr   jr_007_67C2                              ; $67B3: $18 $0D

jr_007_67B5:
    xor  a                                        ; $67B5: $AF
    ldh  [rNR30], a                               ; $67B6: $E0 $1A
    ld   hl, $D33F                                ; $67B8: $21 $3F $D3
    set  7, [hl]                                  ; $67BB: $CB $FE
    ld   hl, $D34F                                ; $67BD: $21 $4F $D3
    set  7, [hl]                                  ; $67C0: $CB $FE

jr_007_67C2:
    ld   hl, $D38C                                ; $67C2: $21 $8C $D3
    inc  [hl]                                     ; $67C5: $34
    ld   a, [hl]                                  ; $67C6: $7E
    cp   $04                                      ; $67C7: $FE $04
    ret  nz                                       ; $67C9: $C0

    ld   [hl], $00                                ; $67CA: $36 $00
    ld   hl, $D38D                                ; $67CC: $21 $8D $D3
    inc  [hl]                                     ; $67CF: $34
    ld   b, $00                                   ; $67D0: $06 $00
    ld   hl, Data_007_67F7                        ; $67D2: $21 $F7 $67
    add  hl, bc                                   ; $67D5: $09
    ld   a, [hl]                                  ; $67D6: $7E
    and  a                                        ; $67D7: $A7
    jr   z, jr_007_67E6                           ; $67D8: $28 $0C

    ld   [$D316], a                               ; $67DA: $EA $16 $D3
    ld   bc, $0010                                ; $67DD: $01 $10 $00
    add  hl, bc                                   ; $67E0: $09
    ld   a, [hl]                                  ; $67E1: $7E
    ld   [$D326], a                               ; $67E2: $EA $26 $D3
    ret                                           ; $67E5: $C9


jr_007_67E6:
    ld   [$D369], a                               ; $67E6: $EA $69 $D3
    ld   [$D38D], a                               ; $67E9: $EA $8D $D3
    ld   [$D38C], a                               ; $67EC: $EA $8C $D3
    ld   a, $1C                                   ; $67EF: $3E $1C
    ld   [$D368], a                               ; $67F1: $EA $68 $D3
    jp   Jump_007_4000                            ; $67F4: $C3 $00 $40


Data_007_67F7:
    ld   d, h                                     ; $67F7: $54

    DB   $54, $54, $44, $44, $44, $34, $34, $34, $24, $24, $24, $14, $14, $14, $00

    ld   d, h                                     ; $6807: $54

    DB   $54, $54, $44, $44, $44, $34, $34, $34, $24, $24, $24, $14, $14, $14

SongTable_07::
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_7031
    dw   Song_07_72FA
    dw   Song_07_7347
    dw   Song_07_7372
    dw   Song_07_7C22
    dw   Song_07_7E88
    dw   Song_07_7EDA
    dw   Song_07_7031
    db   $C5

    ld   c, $10                                   ; $685D: $0E $10
    ld   b, $05                                   ; $685F: $06 $05
    jr   jr_007_6876                              ; $6861: $18 $13

    push bc                                       ; $6863: $C5
    ld   c, $16                                   ; $6864: $0E $16
    ld   b, $04                                   ; $6866: $06 $04
    jr   jr_007_6876                              ; $6868: $18 $0C

    push bc                                       ; $686A: $C5
    ld   c, $1A                                   ; $686B: $0E $1A
    ld   b, $05                                   ; $686D: $06 $05
    jr   jr_007_6876                              ; $686F: $18 $05

    push bc                                       ; $6871: $C5
    ld   c, $20                                   ; $6872: $0E $20
    ld   b, $04                                   ; $6874: $06 $04

jr_007_6876:
    ld   a, [hl+]                                 ; $6876: $2A
    ldh  [c], a                                   ; $6877: $E2
    inc  c                                        ; $6878: $0C
    dec  b                                        ; $6879: $05
    jr   nz, jr_007_6876                          ; $687A: $20 $FA

    pop  bc                                       ; $687C: $C1
    ret                                           ; $687D: $C9


    inc  e                                        ; $687E: $1C
    ld   [$D351], a                               ; $687F: $EA $51 $D3

Call_007_6882:
    inc  e                                        ; $6882: $1C
    dec  a                                        ; $6883: $3D
    sla  a                                        ; $6884: $CB $27
    ld   c, a                                     ; $6886: $4F
    ld   b, $00                                   ; $6887: $06 $00
    add  hl, bc                                   ; $6889: $09
    ld   c, [hl]                                  ; $688A: $4E
    inc  hl                                       ; $688B: $23
    ld   b, [hl]                                  ; $688C: $46
    ld   l, c                                     ; $688D: $69
    ld   h, b                                     ; $688E: $60
    ld   a, h                                     ; $688F: $7C
    ret                                           ; $6890: $C9


Call_007_6891:
    push bc                                       ; $6891: $C5
    ld   c, $30                                   ; $6892: $0E $30

jr_007_6894:
    ld   a, [hl+]                                 ; $6894: $2A
    ldh  [c], a                                   ; $6895: $E2
    inc  c                                        ; $6896: $0C
    ld   a, c                                     ; $6897: $79
    cp   $40                                      ; $6898: $FE $40
    jr   nz, jr_007_6894                          ; $689A: $20 $F8

    ld   bc, $D400                                ; $689C: $01 $00 $D4
    ld   l, e                                     ; $689F: $6B
    ld   h, d                                     ; $68A0: $62

jr_007_68A1:
    ld   a, [hl+]                                 ; $68A1: $2A
    ld   [bc], a                                  ; $68A2: $02
    inc  c                                        ; $68A3: $0C
    ld   a, c                                     ; $68A4: $79
    cp   $10                                      ; $68A5: $FE $10
    jr   nz, jr_007_68A1                          ; $68A7: $20 $F8

    pop  bc                                       ; $68A9: $C1
    ret                                           ; $68AA: $C9


    ld   hl, $D310                                ; $68AB: $21 $10 $D3
    ld   de, $D390                                ; $68AE: $11 $90 $D3

jr_007_68B1:
    ld   a, [hl+]                                 ; $68B1: $2A
    ld   [de], a                                  ; $68B2: $12
    inc  e                                        ; $68B3: $1C
    ld   a, e                                     ; $68B4: $7B
    cp   $4A                                      ; $68B5: $FE $4A
    jr   nz, jr_007_68B1                          ; $68B7: $20 $F8

    ld   a, $05                                   ; $68B9: $3E $05
    ld   [$D39F], a                               ; $68BB: $EA $9F $D3
    ret                                           ; $68BE: $C9


    ld   de, $D310                                ; $68BF: $11 $10 $D3
    ld   hl, $D390                                ; $68C2: $21 $90 $D3

jr_007_68C5:
    ld   a, [hl+]                                 ; $68C5: $2A
    ld   [de], a                                  ; $68C6: $12
    inc  e                                        ; $68C7: $1C
    ld   a, l                                     ; $68C8: $7D
    cp   $4A                                      ; $68C9: $FE $4A
    jr   nz, jr_007_68C5                          ; $68CB: $20 $F8

    ld   a, [$D39F]                               ; $68CD: $FA $9F $D3
    ld   [$D369], a                               ; $68D0: $EA $69 $D3
    ret                                           ; $68D3: $C9


jr_007_68D4:
    jp   Jump_007_4000                            ; $68D4: $C3 $00 $40


Call_007_68D7:
    ld   hl, $D368                                ; $68D7: $21 $68 $D3
    ld   a, [hl+]                                 ; $68DA: $2A
    cp   $FF                                      ; $68DB: $FE $FF
    jr   z, jr_007_68D4                           ; $68DD: $28 $F5

    cp   $24                                      ; $68DF: $FE $24
    ret  nc                                       ; $68E1: $D0

    ld   [hl], a                                  ; $68E2: $77
    ld   b, a                                     ; $68E3: $47
    ld   hl, SongTable_07                         ; $68E4: $21 $16 $68
    and  $3F                                      ; $68E7: $E6 $3F
    call Call_007_6882                            ; $68E9: $CD $82 $68
    call Call_007_6931                            ; $68EC: $CD $31 $69
    jp   Jump_007_68F2                            ; $68EF: $C3 $F2 $68


Jump_007_68F2:
    ld   a, [$D369]                               ; $68F2: $FA $69 $D3
    ld   hl, Data_007_6994                        ; $68F5: $21 $94 $69

jr_007_68F8:
    dec  a                                        ; $68F8: $3D
    jr   z, jr_007_6903                           ; $68F9: $28 $08

    inc  hl                                       ; $68FB: $23
    inc  hl                                       ; $68FC: $23
    inc  hl                                       ; $68FD: $23
    inc  hl                                       ; $68FE: $23
    inc  hl                                       ; $68FF: $23
    inc  hl                                       ; $6900: $23
    jr   jr_007_68F8                              ; $6901: $18 $F5

jr_007_6903:
    ld   bc, $D355                                ; $6903: $01 $55 $D3
    ld   a, [hl+]                                 ; $6906: $2A
    ld   [bc], a                                  ; $6907: $02
    inc  c                                        ; $6908: $0C
    xor  a                                        ; $6909: $AF
    ld   [bc], a                                  ; $690A: $02
    inc  c                                        ; $690B: $0C
    ld   a, [hl+]                                 ; $690C: $2A
    ld   [bc], a                                  ; $690D: $02
    inc  c                                        ; $690E: $0C
    xor  a                                        ; $690F: $AF
    ld   [bc], a                                  ; $6910: $02
    inc  c                                        ; $6911: $0C
    ld   a, [hl+]                                 ; $6912: $2A
    ld   [bc], a                                  ; $6913: $02
    ldh  [rNR51], a                               ; $6914: $E0 $25
    inc  c                                        ; $6916: $0C
    ld   a, [hl+]                                 ; $6917: $2A
    ld   [bc], a                                  ; $6918: $02
    inc  c                                        ; $6919: $0C
    ld   a, [hl+]                                 ; $691A: $2A
    ld   [bc], a                                  ; $691B: $02
    inc  c                                        ; $691C: $0C
    ld   a, [hl+]                                 ; $691D: $2A
    ld   [bc], a                                  ; $691E: $02
    ret                                           ; $691F: $C9


Call_007_6920:
    ld   a, [hl+]                                 ; $6920: $2A
    ld   c, a                                     ; $6921: $4F
    ld   a, [hl]                                  ; $6922: $7E
    ld   b, a                                     ; $6923: $47
    ld   a, [bc]                                  ; $6924: $0A
    ld   [de], a                                  ; $6925: $12
    inc  e                                        ; $6926: $1C
    inc  bc                                       ; $6927: $03
    ld   a, [bc]                                  ; $6928: $0A
    ld   [de], a                                  ; $6929: $12
    ret                                           ; $692A: $C9


Call_007_692B:
    ld   a, [hl+]                                 ; $692B: $2A
    ld   [de], a                                  ; $692C: $12
    inc  e                                        ; $692D: $1C
    ld   a, [hl+]                                 ; $692E: $2A
    ld   [de], a                                  ; $692F: $12
    ret                                           ; $6930: $C9


Call_007_6931:
    call Call_007_400D                            ; $6931: $CD $0D $40
    ld   de, $D300                                ; $6934: $11 $00 $D3
    ld   b, $00                                   ; $6937: $06 $00
    ld   a, [hl+]                                 ; $6939: $2A
    ld   [de], a                                  ; $693A: $12
    inc  e                                        ; $693B: $1C
    call Call_007_692B                            ; $693C: $CD $2B $69
    ld   de, $D310                                ; $693F: $11 $10 $D3
    call Call_007_692B                            ; $6942: $CD $2B $69
    ld   de, $D320                                ; $6945: $11 $20 $D3
    call Call_007_692B                            ; $6948: $CD $2B $69
    ld   de, $D330                                ; $694B: $11 $30 $D3
    call Call_007_692B                            ; $694E: $CD $2B $69
    ld   de, $D340                                ; $6951: $11 $40 $D3
    call Call_007_692B                            ; $6954: $CD $2B $69
    ld   hl, $D310                                ; $6957: $21 $10 $D3
    ld   de, $D314                                ; $695A: $11 $14 $D3
    call Call_007_6920                            ; $695D: $CD $20 $69
    ld   hl, $D320                                ; $6960: $21 $20 $D3
    ld   de, $D324                                ; $6963: $11 $24 $D3
    call Call_007_6920                            ; $6966: $CD $20 $69
    ld   hl, $D330                                ; $6969: $21 $30 $D3
    ld   de, $D334                                ; $696C: $11 $34 $D3
    call Call_007_6920                            ; $696F: $CD $20 $69
    ld   hl, $D340                                ; $6972: $21 $40 $D3
    ld   de, $D344                                ; $6975: $11 $44 $D3
    call Call_007_6920                            ; $6978: $CD $20 $69
    ld   bc, $0410                                ; $697B: $01 $10 $04
    ld   hl, $D312                                ; $697E: $21 $12 $D3

jr_007_6981:
    ld   [hl], $01                                ; $6981: $36 $01
    ld   a, c                                     ; $6983: $79
    add  l                                        ; $6984: $85
    ld   l, a                                     ; $6985: $6F
    dec  b                                        ; $6986: $05
    jr   nz, jr_007_6981                          ; $6987: $20 $F8

    xor  a                                        ; $6989: $AF
    ld   [$D31E], a                               ; $698A: $EA $1E $D3
    ld   [$D32E], a                               ; $698D: $EA $2E $D3
    ld   [$D33E], a                               ; $6990: $EA $3E $D3
    ret                                           ; $6993: $C9


Data_007_6994:
    ld   bc, $FF00                                ; $6994: $01 $00 $FF
    ld   d, [hl]                                  ; $6997: $56
    nop                                           ; $6998: $00
    nop                                           ; $6999: $00
    ld   bc, $FFFF                                ; $699A: $01 $FF $FF
    DB   $EB                                      ; $699D: $EB
    nop                                           ; $699E: $00
    nop                                           ; $699F: $00
    ld   bc, $FFFF                                ; $69A0: $01 $FF $FF
    or   a                                        ; $69A3: $B7
    nop                                           ; $69A4: $00
    nop                                           ; $69A5: $00
    ld   bc, $FFFF                                ; $69A6: $01 $FF $FF
    DB   $ED                                      ; $69A9: $ED
    nop                                           ; $69AA: $00
    nop                                           ; $69AB: $00
    ld   bc, $FFFF                                ; $69AC: $01 $FF $FF
    rst  $38                                      ; $69AF: $FF
    nop                                           ; $69B0: $00
    nop                                           ; $69B1: $00
    ld   bc, $FFFF                                ; $69B2: $01 $FF $FF
    cp   [hl]                                     ; $69B5: $BE
    nop                                           ; $69B6: $00
    nop                                           ; $69B7: $00
    ld   bc, $FFFF                                ; $69B8: $01 $FF $FF
    rst  $30                                      ; $69BB: $F7
    nop                                           ; $69BC: $00
    nop                                           ; $69BD: $00
    ld   bc, $FFFF                                ; $69BE: $01 $FF $FF
    rst  $20                                      ; $69C1: $E7
    nop                                           ; $69C2: $00
    nop                                           ; $69C3: $00
    ld   bc, $FFFF                                ; $69C4: $01 $FF $FF
    rst  $20                                      ; $69C7: $E7
    nop                                           ; $69C8: $00
    nop                                           ; $69C9: $00
    ld   bc, $FF00                                ; $69CA: $01 $00 $FF
    ld   d, [hl]                                  ; $69CD: $56
    nop                                           ; $69CE: $00
    nop                                           ; $69CF: $00
    ld   bc, $FFFF                                ; $69D0: $01 $FF $FF
    DB   $EB                                      ; $69D3: $EB
    nop                                           ; $69D4: $00
    nop                                           ; $69D5: $00
    ld   bc, $FFFF                                ; $69D6: $01 $FF $FF
    or   a                                        ; $69D9: $B7
    nop                                           ; $69DA: $00
    nop                                           ; $69DB: $00
    ld   bc, $FFFF                                ; $69DC: $01 $FF $FF
    DB   $ED                                      ; $69DF: $ED
    nop                                           ; $69E0: $00
    nop                                           ; $69E1: $00
    ld   bc, $FFFF                                ; $69E2: $01 $FF $FF
    rst  $38                                      ; $69E5: $FF
    nop                                           ; $69E6: $00
    nop                                           ; $69E7: $00
    ld   bc, $FFFF                                ; $69E8: $01 $FF $FF
    cp   [hl]                                     ; $69EB: $BE
    nop                                           ; $69EC: $00
    nop                                           ; $69ED: $00
    ld   bc, $FFFF                                ; $69EE: $01 $FF $FF
    rst  $30                                      ; $69F1: $F7
    nop                                           ; $69F2: $00
    nop                                           ; $69F3: $00
    ld   bc, $FFFF                                ; $69F4: $01 $FF $FF
    rst  $20                                      ; $69F7: $E7
    nop                                           ; $69F8: $00
    nop                                           ; $69F9: $00
    ld   bc, $FF00                                ; $69FA: $01 $00 $FF
    ld   d, [hl]                                  ; $69FD: $56
    nop                                           ; $69FE: $00
    nop                                           ; $69FF: $00
    ld   bc, $FFFF                                ; $6A00: $01 $FF $FF
    DB   $EB                                      ; $6A03: $EB
    nop                                           ; $6A04: $00
    nop                                           ; $6A05: $00
    ld   bc, $FFFF                                ; $6A06: $01 $FF $FF
    or   a                                        ; $6A09: $B7
    nop                                           ; $6A0A: $00
    nop                                           ; $6A0B: $00
    ld   bc, $FFFF                                ; $6A0C: $01 $FF $FF
    DB   $ED                                      ; $6A0F: $ED
    nop                                           ; $6A10: $00
    nop                                           ; $6A11: $00
    ld   bc, $FFFF                                ; $6A12: $01 $FF $FF
    rst  $38                                      ; $6A15: $FF
    nop                                           ; $6A16: $00
    nop                                           ; $6A17: $00
    ld   bc, $FFFF                                ; $6A18: $01 $FF $FF
    cp   [hl]                                     ; $6A1B: $BE
    nop                                           ; $6A1C: $00
    nop                                           ; $6A1D: $00
    ld   bc, $FFFF                                ; $6A1E: $01 $FF $FF
    rst  $30                                      ; $6A21: $F7
    nop                                           ; $6A22: $00
    nop                                           ; $6A23: $00
    ld   bc, $FFFF                                ; $6A24: $01 $FF $FF
    rst  $30                                      ; $6A27: $F7
    nop                                           ; $6A28: $00
    nop                                           ; $6A29: $00
    ld   bc, $FFFF                                ; $6A2A: $01 $FF $FF
    rst  $30                                      ; $6A2D: $F7
    nop                                           ; $6A2E: $00
    nop                                           ; $6A2F: $00
    ld   bc, $FFFF                                ; $6A30: $01 $FF $FF
    rst  $30                                      ; $6A33: $F7
    nop                                           ; $6A34: $00
    nop                                           ; $6A35: $00
    ld   bc, $FFFF                                ; $6A36: $01 $FF $FF
    rst  $30                                      ; $6A39: $F7
    nop                                           ; $6A3A: $00
    nop                                           ; $6A3B: $00

    DB   $01, $FF, $FF, $F7, $00, $00, $01, $FF, $FF, $F7, $00, $00

    ld   bc, $FFFF                                ; $6A48: $01 $FF $FF
    rst  $30                                      ; $6A4B: $F7
    nop                                           ; $6A4C: $00
    nop                                           ; $6A4D: $00
    ld   bc, $FFFF                                ; $6A4E: $01 $FF $FF
    rst  $30                                      ; $6A51: $F7
    nop                                           ; $6A52: $00
    nop                                           ; $6A53: $00
    ld   bc, $FFFF                                ; $6A54: $01 $FF $FF
    rst  $30                                      ; $6A57: $F7
    nop                                           ; $6A58: $00
    nop                                           ; $6A59: $00

    DB   $01, $FF, $FF, $F7, $00, $00

    ld   bc, $FFFF                                ; $6A60: $01 $FF $FF
    rst  $30                                      ; $6A63: $F7
    nop                                           ; $6A64: $00
    nop                                           ; $6A65: $00

Call_007_6A66:
    ld   hl, $D355                                ; $6A66: $21 $55 $D3
    ld   a, [hl+]                                 ; $6A69: $2A
    cp   $01                                      ; $6A6A: $FE $01
    ret  z                                        ; $6A6C: $C8

    inc  [hl]                                     ; $6A6D: $34
    ld   a, [hl+]                                 ; $6A6E: $2A
    cp   [hl]                                     ; $6A6F: $BE
    ret  nz                                       ; $6A70: $C0

    dec  l                                        ; $6A71: $2D
    ld   [hl], $00                                ; $6A72: $36 $00
    inc  l                                        ; $6A74: $2C
    inc  l                                        ; $6A75: $2C
    inc  [hl]                                     ; $6A76: $34
    ld   a, [hl+]                                 ; $6A77: $2A
    and  $03                                      ; $6A78: $E6 $03
    ld   c, l                                     ; $6A7A: $4D
    ld   b, h                                     ; $6A7B: $44
    and  a                                        ; $6A7C: $A7
    jr   z, jr_007_6A8A                           ; $6A7D: $28 $0B

    inc  c                                        ; $6A7F: $0C
    cp   $01                                      ; $6A80: $FE $01
    jr   z, jr_007_6A8A                           ; $6A82: $28 $06

    inc  c                                        ; $6A84: $0C
    cp   $02                                      ; $6A85: $FE $02
    jr   z, jr_007_6A8A                           ; $6A87: $28 $01

    inc  c                                        ; $6A89: $0C

jr_007_6A8A:
    ld   a, [bc]                                  ; $6A8A: $0A
    ldh  [rNR51], a                               ; $6A8B: $E0 $25
    ret                                           ; $6A8D: $C9


jr_007_6A8E:
    push hl                                       ; $6A8E: $E5
    xor  a                                        ; $6A8F: $AF
    ldh  [rNR30], a                               ; $6A90: $E0 $1A
    ld   l, e                                     ; $6A92: $6B
    ld   h, d                                     ; $6A93: $62
    call Call_007_6891                            ; $6A94: $CD $91 $68
    pop  hl                                       ; $6A97: $E1
    jr   jr_007_6ACA                              ; $6A98: $18 $30

Jump_007_6A9A:
    call Call_007_6AD0                            ; $6A9A: $CD $D0 $6A
    call Call_007_6AE5                            ; $6A9D: $CD $E5 $6A
    ld   e, a                                     ; $6AA0: $5F
    call Call_007_6AD0                            ; $6AA1: $CD $D0 $6A
    call Call_007_6AE5                            ; $6AA4: $CD $E5 $6A
    ld   d, a                                     ; $6AA7: $57
    call Call_007_6AD0                            ; $6AA8: $CD $D0 $6A
    call Call_007_6AE5                            ; $6AAB: $CD $E5 $6A
    ld   c, a                                     ; $6AAE: $4F
    ld   a, [$D38D]                               ; $6AAF: $FA $8D $D3
    and  a                                        ; $6AB2: $A7
    jr   nz, jr_007_6AC0                          ; $6AB3: $20 $0B

    inc  l                                        ; $6AB5: $2C
    inc  l                                        ; $6AB6: $2C
    ld   [hl], e                                  ; $6AB7: $73
    inc  l                                        ; $6AB8: $2C
    ld   [hl], d                                  ; $6AB9: $72
    inc  l                                        ; $6ABA: $2C
    ld   [hl], c                                  ; $6ABB: $71
    dec  l                                        ; $6ABC: $2D
    dec  l                                        ; $6ABD: $2D
    dec  l                                        ; $6ABE: $2D
    dec  l                                        ; $6ABF: $2D

jr_007_6AC0:
    push hl                                       ; $6AC0: $E5
    ld   hl, $D350                                ; $6AC1: $21 $50 $D3
    ld   a, [hl]                                  ; $6AC4: $7E
    pop  hl                                       ; $6AC5: $E1
    cp   $03                                      ; $6AC6: $FE $03
    jr   z, jr_007_6A8E                           ; $6AC8: $28 $C4

jr_007_6ACA:
    call Call_007_6AD0                            ; $6ACA: $CD $D0 $6A
    jp   Jump_007_6BE2                            ; $6ACD: $C3 $E2 $6B


Call_007_6AD0:
    push de                                       ; $6AD0: $D5
    ld   a, [hl+]                                 ; $6AD1: $2A
    ld   e, a                                     ; $6AD2: $5F
    ld   a, [hl-]                                 ; $6AD3: $3A
    ld   d, a                                     ; $6AD4: $57
    inc  de                                       ; $6AD5: $13

jr_007_6AD6:
    ld   a, e                                     ; $6AD6: $7B
    ld   [hl+], a                                 ; $6AD7: $22
    ld   a, d                                     ; $6AD8: $7A
    ld   [hl-], a                                 ; $6AD9: $32
    pop  de                                       ; $6ADA: $D1
    ret                                           ; $6ADB: $C9


Call_007_6ADC:
    push de                                       ; $6ADC: $D5
    ld   a, [hl+]                                 ; $6ADD: $2A
    ld   e, a                                     ; $6ADE: $5F
    ld   a, [hl-]                                 ; $6ADF: $3A
    ld   d, a                                     ; $6AE0: $57
    inc  de                                       ; $6AE1: $13
    inc  de                                       ; $6AE2: $13
    jr   jr_007_6AD6                              ; $6AE3: $18 $F1

Call_007_6AE5:
    ld   a, [hl+]                                 ; $6AE5: $2A
    ld   c, a                                     ; $6AE6: $4F
    ld   a, [hl-]                                 ; $6AE7: $3A
    ld   b, a                                     ; $6AE8: $47
    ld   a, [bc]                                  ; $6AE9: $0A
    ld   b, a                                     ; $6AEA: $47
    ret                                           ; $6AEB: $C9


jr_007_6AEC:
    pop  hl                                       ; $6AEC: $E1
    jr   jr_007_6B20                              ; $6AED: $18 $31

Jump_007_6AEF:
    ld   a, [$D350]                               ; $6AEF: $FA $50 $D3
    cp   $03                                      ; $6AF2: $FE $03
    jr   nz, jr_007_6B06                          ; $6AF4: $20 $10

    ld   a, [$D338]                               ; $6AF6: $FA $38 $D3
    bit  7, a                                     ; $6AF9: $CB $7F
    jr   z, jr_007_6B06                           ; $6AFB: $28 $09

    ld   a, [hl]                                  ; $6AFD: $7E
    cp   $06                                      ; $6AFE: $FE $06
    jr   nz, jr_007_6B06                          ; $6B00: $20 $04

    ld   a, $40                                   ; $6B02: $3E $40
    ldh  [rNR32], a                               ; $6B04: $E0 $1C

jr_007_6B06:
    push hl                                       ; $6B06: $E5
    ld   a, l                                     ; $6B07: $7D
    add  $09                                      ; $6B08: $C6 $09
    ld   l, a                                     ; $6B0A: $6F
    ld   a, [hl]                                  ; $6B0B: $7E
    and  a                                        ; $6B0C: $A7
    jr   nz, jr_007_6AEC                          ; $6B0D: $20 $DD

    ld   a, l                                     ; $6B0F: $7D
    add  $04                                      ; $6B10: $C6 $04
    ld   l, a                                     ; $6B12: $6F
    bit  7, [hl]                                  ; $6B13: $CB $7E
    jr   nz, jr_007_6AEC                          ; $6B15: $20 $D5

    pop  hl                                       ; $6B17: $E1
    call Call_007_6D3F                            ; $6B18: $CD $3F $6D
    push hl                                       ; $6B1B: $E5
    call Call_007_6E48                            ; $6B1C: $CD $48 $6E
    pop  hl                                       ; $6B1F: $E1

Jump_007_6B20:
jr_007_6B20:
    dec  l                                        ; $6B20: $2D
    dec  l                                        ; $6B21: $2D
    jp   Jump_007_6D18                            ; $6B22: $C3 $18 $6D


Jump_007_6B25:
    dec  l                                        ; $6B25: $2D
    dec  l                                        ; $6B26: $2D
    dec  l                                        ; $6B27: $2D
    dec  l                                        ; $6B28: $2D
    call Call_007_6ADC                            ; $6B29: $CD $DC $6A

jr_007_6B2C:
    ld   a, l                                     ; $6B2C: $7D
    add  $04                                      ; $6B2D: $C6 $04
    ld   e, a                                     ; $6B2F: $5F
    ld   d, h                                     ; $6B30: $54
    call Call_007_6920                            ; $6B31: $CD $20 $69
    cp   $00                                      ; $6B34: $FE $00
    jr   z, jr_007_6B57                           ; $6B36: $28 $1F

    cp   $FF                                      ; $6B38: $FE $FF
    jr   z, jr_007_6B40                           ; $6B3A: $28 $04

    inc  l                                        ; $6B3C: $2C
    jp   Jump_007_6BE0                            ; $6B3D: $C3 $E0 $6B


jr_007_6B40:
    dec  l                                        ; $6B40: $2D
    push hl                                       ; $6B41: $E5
    call Call_007_6ADC                            ; $6B42: $CD $DC $6A
    call Call_007_6AE5                            ; $6B45: $CD $E5 $6A
    ld   e, a                                     ; $6B48: $5F
    call Call_007_6AD0                            ; $6B49: $CD $D0 $6A
    call Call_007_6AE5                            ; $6B4C: $CD $E5 $6A
    ld   d, a                                     ; $6B4F: $57
    pop  hl                                       ; $6B50: $E1
    ld   a, e                                     ; $6B51: $7B
    ld   [hl+], a                                 ; $6B52: $22
    ld   a, d                                     ; $6B53: $7A
    ld   [hl-], a                                 ; $6B54: $32
    jr   jr_007_6B2C                              ; $6B55: $18 $D5

jr_007_6B57:
    ld   hl, $D369                                ; $6B57: $21 $69 $D3
    ld   [hl], $00                                ; $6B5A: $36 $00
    call Call_007_4000                            ; $6B5C: $CD $00 $40
    ret                                           ; $6B5F: $C9


Jump_007_6B60:
    call Call_007_6AD0                            ; $6B60: $CD $D0 $6A
    call Call_007_6AE5                            ; $6B63: $CD $E5 $6A
    ld   [$D301], a                               ; $6B66: $EA $01 $D3
    call Call_007_6AD0                            ; $6B69: $CD $D0 $6A
    call Call_007_6AE5                            ; $6B6C: $CD $E5 $6A
    ld   [$D302], a                               ; $6B6F: $EA $02 $D3
    jr   jr_007_6B7D                              ; $6B72: $18 $09

Jump_007_6B74:
    call Call_007_6AD0                            ; $6B74: $CD $D0 $6A
    call Call_007_6AE5                            ; $6B77: $CD $E5 $6A
    ld   [$D300], a                               ; $6B7A: $EA $00 $D3

jr_007_6B7D:
    call Call_007_6AD0                            ; $6B7D: $CD $D0 $6A
    jr   jr_007_6BE2                              ; $6B80: $18 $60

Jump_007_6B82:
    call Call_007_6AD0                            ; $6B82: $CD $D0 $6A
    call Call_007_6AE5                            ; $6B85: $CD $E5 $6A
    push hl                                       ; $6B88: $E5
    ld   a, l                                     ; $6B89: $7D
    add  $0B                                      ; $6B8A: $C6 $0B
    ld   l, a                                     ; $6B8C: $6F
    ld   c, [hl]                                  ; $6B8D: $4E
    ld   a, b                                     ; $6B8E: $78
    or   c                                        ; $6B8F: $B1
    ld   [hl], a                                  ; $6B90: $77
    ld   b, h                                     ; $6B91: $44
    ld   c, l                                     ; $6B92: $4D
    dec  c                                        ; $6B93: $0D
    dec  c                                        ; $6B94: $0D
    pop  hl                                       ; $6B95: $E1
    ld   a, [hl+]                                 ; $6B96: $2A
    ld   e, a                                     ; $6B97: $5F
    ld   a, [hl-]                                 ; $6B98: $3A
    ld   d, a                                     ; $6B99: $57
    inc  de                                       ; $6B9A: $13
    ld   a, e                                     ; $6B9B: $7B
    ld   [hl+], a                                 ; $6B9C: $22
    ld   a, d                                     ; $6B9D: $7A
    ld   [hl-], a                                 ; $6B9E: $32
    ld   a, d                                     ; $6B9F: $7A
    ld   [bc], a                                  ; $6BA0: $02
    dec  c                                        ; $6BA1: $0D
    ld   a, e                                     ; $6BA2: $7B
    ld   [bc], a                                  ; $6BA3: $02
    jr   jr_007_6BE2                              ; $6BA4: $18 $3C

Jump_007_6BA6:
    push hl                                       ; $6BA6: $E5
    ld   a, l                                     ; $6BA7: $7D
    add  $0B                                      ; $6BA8: $C6 $0B
    ld   l, a                                     ; $6BAA: $6F
    ld   a, [hl]                                  ; $6BAB: $7E
    dec  [hl]                                     ; $6BAC: $35
    ld   a, [hl]                                  ; $6BAD: $7E
    and  $7F                                      ; $6BAE: $E6 $7F
    jr   z, jr_007_6BBF                           ; $6BB0: $28 $0D

    ld   b, h                                     ; $6BB2: $44
    ld   c, l                                     ; $6BB3: $4D
    dec  c                                        ; $6BB4: $0D
    dec  c                                        ; $6BB5: $0D
    dec  c                                        ; $6BB6: $0D
    pop  hl                                       ; $6BB7: $E1
    ld   a, [bc]                                  ; $6BB8: $0A
    ld   [hl+], a                                 ; $6BB9: $22
    inc  c                                        ; $6BBA: $0C
    ld   a, [bc]                                  ; $6BBB: $0A
    ld   [hl-], a                                 ; $6BBC: $32
    jr   jr_007_6BE2                              ; $6BBD: $18 $23

jr_007_6BBF:
    pop  hl                                       ; $6BBF: $E1
    jr   jr_007_6B7D                              ; $6BC0: $18 $BB

Call_007_6BC2:
    ld   hl, $D369                                ; $6BC2: $21 $69 $D3
    ld   a, [hl]                                  ; $6BC5: $7E
    and  a                                        ; $6BC6: $A7
    ret  z                                        ; $6BC7: $C8

    call Call_007_6A66                            ; $6BC8: $CD $66 $6A
    call Call_007_67A9                            ; $6BCB: $CD $A9 $67
    ld   a, $01                                   ; $6BCE: $3E $01
    ld   [$D350], a                               ; $6BD0: $EA $50 $D3
    ld   hl, $D310                                ; $6BD3: $21 $10 $D3

Jump_007_6BD6:
    inc  l                                        ; $6BD6: $2C
    ld   a, [hl+]                                 ; $6BD7: $2A
    and  a                                        ; $6BD8: $A7
    jp   z, Jump_007_6B20                         ; $6BD9: $CA $20 $6B

    dec  [hl]                                     ; $6BDC: $35
    jp   nz, Jump_007_6AEF                        ; $6BDD: $C2 $EF $6A

Jump_007_6BE0:
    inc  l                                        ; $6BE0: $2C
    inc  l                                        ; $6BE1: $2C

Jump_007_6BE2:
jr_007_6BE2:
    call Call_007_6AE5                            ; $6BE2: $CD $E5 $6A
    cp   $00                                      ; $6BE5: $FE $00
    jp   z, Jump_007_6B25                         ; $6BE7: $CA $25 $6B

    cp   $9D                                      ; $6BEA: $FE $9D
    jp   z, Jump_007_6A9A                         ; $6BEC: $CA $9A $6A

    cp   $9E                                      ; $6BEF: $FE $9E
    jp   z, Jump_007_6B60                         ; $6BF1: $CA $60 $6B

    cp   $9F                                      ; $6BF4: $FE $9F
    jp   z, Jump_007_6B74                         ; $6BF6: $CA $74 $6B

    cp   $9B                                      ; $6BF9: $FE $9B
    jp   z, Jump_007_6B82                         ; $6BFB: $CA $82 $6B

    cp   $9C                                      ; $6BFE: $FE $9C
    jp   z, Jump_007_6BA6                         ; $6C00: $CA $A6 $6B

    and  $F0                                      ; $6C03: $E6 $F0
    cp   $A0                                      ; $6C05: $FE $A0
    jr   nz, jr_007_6C56                          ; $6C07: $20 $4D

    ld   a, b                                     ; $6C09: $78
    and  $0F                                      ; $6C0A: $E6 $0F
    ld   c, a                                     ; $6C0C: $4F
    ld   b, $00                                   ; $6C0D: $06 $00
    push hl                                       ; $6C0F: $E5
    ld   de, $D301                                ; $6C10: $11 $01 $D3
    ld   a, [de]                                  ; $6C13: $1A
    ld   l, a                                     ; $6C14: $6F
    inc  e                                        ; $6C15: $1C
    ld   a, [de]                                  ; $6C16: $1A
    ld   h, a                                     ; $6C17: $67
    add  hl, bc                                   ; $6C18: $09
    ld   a, [hl]                                  ; $6C19: $7E
    pop  hl                                       ; $6C1A: $E1
    push hl                                       ; $6C1B: $E5
    ld   d, a                                     ; $6C1C: $57
    inc  l                                        ; $6C1D: $2C
    inc  l                                        ; $6C1E: $2C
    inc  l                                        ; $6C1F: $2C
    ld   a, [hl]                                  ; $6C20: $7E
    and  $F0                                      ; $6C21: $E6 $F0
    jr   nz, jr_007_6C28                          ; $6C23: $20 $03

    ld   a, d                                     ; $6C25: $7A
    jr   jr_007_6C4D                              ; $6C26: $18 $25

jr_007_6C28:
    ld   e, a                                     ; $6C28: $5F
    ld   a, d                                     ; $6C29: $7A
    push af                                       ; $6C2A: $F5
    srl  a                                        ; $6C2B: $CB $3F
    sla  e                                        ; $6C2D: $CB $23
    jr   c, jr_007_6C39                           ; $6C2F: $38 $08

    ld   d, a                                     ; $6C31: $57
    srl  a                                        ; $6C32: $CB $3F
    sla  e                                        ; $6C34: $CB $23
    jr   c, jr_007_6C39                           ; $6C36: $38 $01

    add  d                                        ; $6C38: $82

jr_007_6C39:
    ld   c, a                                     ; $6C39: $4F
    and  a                                        ; $6C3A: $A7
    jr   nz, jr_007_6C3F                          ; $6C3B: $20 $02

    ld   c, $02                                   ; $6C3D: $0E $02

jr_007_6C3F:
    ld   de, $D350                                ; $6C3F: $11 $50 $D3
    ld   a, [de]                                  ; $6C42: $1A
    dec  a                                        ; $6C43: $3D
    ld   e, a                                     ; $6C44: $5F
    ld   d, $00                                   ; $6C45: $16 $00
    ld   hl, $D307                                ; $6C47: $21 $07 $D3
    add  hl, de                                   ; $6C4A: $19
    ld   [hl], c                                  ; $6C4B: $71
    pop  af                                       ; $6C4C: $F1

jr_007_6C4D:
    pop  hl                                       ; $6C4D: $E1
    dec  l                                        ; $6C4E: $2D
    ld   [hl+], a                                 ; $6C4F: $22
    call Call_007_6AD0                            ; $6C50: $CD $D0 $6A
    call Call_007_6AE5                            ; $6C53: $CD $E5 $6A

jr_007_6C56:
    ld   c, b                                     ; $6C56: $48
    ld   b, $00                                   ; $6C57: $06 $00
    call Call_007_6AD0                            ; $6C59: $CD $D0 $6A
    ld   a, [$D350]                               ; $6C5C: $FA $50 $D3
    cp   $04                                      ; $6C5F: $FE $04
    jp   z, Jump_007_6C98                         ; $6C61: $CA $98 $6C

    push hl                                       ; $6C64: $E5
    ld   a, l                                     ; $6C65: $7D
    add  $05                                      ; $6C66: $C6 $05
    ld   l, a                                     ; $6C68: $6F
    ld   e, l                                     ; $6C69: $5D
    ld   d, h                                     ; $6C6A: $54
    inc  l                                        ; $6C6B: $2C
    inc  l                                        ; $6C6C: $2C
    ld   a, c                                     ; $6C6D: $79
    cp   $01                                      ; $6C6E: $FE $01
    jr   z, jr_007_6C93                           ; $6C70: $28 $21

    ld   [hl], $00                                ; $6C72: $36 $00
    ld   a, [$D300]                               ; $6C74: $FA $00 $D3
    and  a                                        ; $6C77: $A7
    jr   z, jr_007_6C86                           ; $6C78: $28 $0C

    ld   l, a                                     ; $6C7A: $6F
    ld   h, $00                                   ; $6C7B: $26 $00
    bit  7, l                                     ; $6C7D: $CB $7D
    jr   z, jr_007_6C83                           ; $6C7F: $28 $02

    ld   h, $FF                                   ; $6C81: $26 $FF

jr_007_6C83:
    add  hl, bc                                   ; $6C83: $09
    ld   b, h                                     ; $6C84: $44
    ld   c, l                                     ; $6C85: $4D

jr_007_6C86:
    ld   hl, Data_007_6E99                        ; $6C86: $21 $99 $6E
    add  hl, bc                                   ; $6C89: $09
    ld   a, [hl+]                                 ; $6C8A: $2A
    ld   [de], a                                  ; $6C8B: $12
    inc  e                                        ; $6C8C: $1C
    ld   a, [hl]                                  ; $6C8D: $7E
    ld   [de], a                                  ; $6C8E: $12
    pop  hl                                       ; $6C8F: $E1
    jp   Jump_007_6CB1                            ; $6C90: $C3 $B1 $6C


jr_007_6C93:
    ld   [hl], $01                                ; $6C93: $36 $01
    pop  hl                                       ; $6C95: $E1
    jr   jr_007_6CB1                              ; $6C96: $18 $19

Jump_007_6C98:
    push hl                                       ; $6C98: $E5
    ld   de, $D346                                ; $6C99: $11 $46 $D3
    ld   hl, Data_007_6F2B                        ; $6C9C: $21 $2B $6F
    add  hl, bc                                   ; $6C9F: $09

jr_007_6CA0:
    ld   a, [hl+]                                 ; $6CA0: $2A
    ld   [de], a                                  ; $6CA1: $12
    inc  e                                        ; $6CA2: $1C
    ld   a, e                                     ; $6CA3: $7B
    cp   $4B                                      ; $6CA4: $FE $4B
    jr   nz, jr_007_6CA0                          ; $6CA6: $20 $F8

    ld   c, $20                                   ; $6CA8: $0E $20
    ld   hl, $D344                                ; $6CAA: $21 $44 $D3
    ld   b, $00                                   ; $6CAD: $06 $00
    jr   jr_007_6CEA                              ; $6CAF: $18 $39

Jump_007_6CB1:
jr_007_6CB1:
    push hl                                       ; $6CB1: $E5
    ld   b, $00                                   ; $6CB2: $06 $00
    ld   a, [$D350]                               ; $6CB4: $FA $50 $D3
    cp   $01                                      ; $6CB7: $FE $01
    jr   z, jr_007_6CDC                           ; $6CB9: $28 $21

    cp   $02                                      ; $6CBB: $FE $02
    jr   z, jr_007_6CD8                           ; $6CBD: $28 $19

    ld   c, $1A                                   ; $6CBF: $0E $1A
    ld   a, [$D33F]                               ; $6CC1: $FA $3F $D3
    bit  7, a                                     ; $6CC4: $CB $7F
    jr   nz, jr_007_6CCD                          ; $6CC6: $20 $05

    xor  a                                        ; $6CC8: $AF
    ldh  [c], a                                   ; $6CC9: $E2
    ld   a, $80                                   ; $6CCA: $3E $80
    ldh  [c], a                                   ; $6CCC: $E2

jr_007_6CCD:
    inc  c                                        ; $6CCD: $0C
    inc  l                                        ; $6CCE: $2C
    inc  l                                        ; $6CCF: $2C
    inc  l                                        ; $6CD0: $2C
    inc  l                                        ; $6CD1: $2C
    ld   a, [hl+]                                 ; $6CD2: $2A
    ld   e, a                                     ; $6CD3: $5F
    ld   d, $00                                   ; $6CD4: $16 $00
    jr   jr_007_6CF1                              ; $6CD6: $18 $19

jr_007_6CD8:
    ld   c, $16                                   ; $6CD8: $0E $16
    jr   jr_007_6CEA                              ; $6CDA: $18 $0E

jr_007_6CDC:
    ld   c, $10                                   ; $6CDC: $0E $10
    jr   jr_007_6CE7                              ; $6CDE: $18 $07

    ld   b, $33                                   ; $6CE0: $06 $33
    ld   a, $1D                                   ; $6CE2: $3E $1D
    ldh  [c], a                                   ; $6CE4: $E2
    jr   jr_007_6CE9                              ; $6CE5: $18 $02

jr_007_6CE7:
    ld   a, $00                                   ; $6CE7: $3E $00

jr_007_6CE9:
    inc  c                                        ; $6CE9: $0C

jr_007_6CEA:
    inc  l                                        ; $6CEA: $2C
    inc  l                                        ; $6CEB: $2C
    ld   a, [hl+]                                 ; $6CEC: $2A
    ld   e, a                                     ; $6CED: $5F
    inc  l                                        ; $6CEE: $2C
    ld   a, [hl+]                                 ; $6CEF: $2A
    ld   d, a                                     ; $6CF0: $57

jr_007_6CF1:
    push hl                                       ; $6CF1: $E5
    inc  l                                        ; $6CF2: $2C
    inc  l                                        ; $6CF3: $2C
    ld   a, [hl+]                                 ; $6CF4: $2A
    and  a                                        ; $6CF5: $A7
    jr   z, jr_007_6CFA                           ; $6CF6: $28 $02

    ld   e, $08                                   ; $6CF8: $1E $08

jr_007_6CFA:
    inc  l                                        ; $6CFA: $2C
    inc  l                                        ; $6CFB: $2C
    ld   [hl], $00                                ; $6CFC: $36 $00
    inc  l                                        ; $6CFE: $2C
    ld   a, [hl]                                  ; $6CFF: $7E
    pop  hl                                       ; $6D00: $E1
    bit  7, a                                     ; $6D01: $CB $7F
    jr   nz, jr_007_6D13                          ; $6D03: $20 $0E

    ld   a, d                                     ; $6D05: $7A
    or   b                                        ; $6D06: $B0
    ldh  [c], a                                   ; $6D07: $E2
    inc  c                                        ; $6D08: $0C
    ld   a, e                                     ; $6D09: $7B
    ldh  [c], a                                   ; $6D0A: $E2
    inc  c                                        ; $6D0B: $0C
    ld   a, [hl+]                                 ; $6D0C: $2A
    ldh  [c], a                                   ; $6D0D: $E2
    inc  c                                        ; $6D0E: $0C
    ld   a, [hl]                                  ; $6D0F: $7E
    or   $80                                      ; $6D10: $F6 $80
    ldh  [c], a                                   ; $6D12: $E2

jr_007_6D13:
    pop  hl                                       ; $6D13: $E1
    dec  l                                        ; $6D14: $2D
    ld   a, [hl-]                                 ; $6D15: $3A
    ld   [hl-], a                                 ; $6D16: $32
    dec  l                                        ; $6D17: $2D

Jump_007_6D18:
    ld   de, $D350                                ; $6D18: $11 $50 $D3
    ld   a, [de]                                  ; $6D1B: $1A
    cp   $04                                      ; $6D1C: $FE $04
    jr   z, jr_007_6D29                           ; $6D1E: $28 $09

    inc  a                                        ; $6D20: $3C
    ld   [de], a                                  ; $6D21: $12
    ld   a, $10                                   ; $6D22: $3E $10
    add  l                                        ; $6D24: $85
    ld   l, a                                     ; $6D25: $6F
    jp   Jump_007_6BD6                            ; $6D26: $C3 $D6 $6B


jr_007_6D29:
    ld   hl, $D31E                                ; $6D29: $21 $1E $D3
    inc  [hl]                                     ; $6D2C: $34
    ld   hl, $D32E                                ; $6D2D: $21 $2E $D3
    inc  [hl]                                     ; $6D30: $34
    ld   hl, $D33E                                ; $6D31: $21 $3E $D3
    inc  [hl]                                     ; $6D34: $34
    ret                                           ; $6D35: $C9


Call_007_6D36:
    ld   a, b                                     ; $6D36: $78
    srl  a                                        ; $6D37: $CB $3F
    ld   l, a                                     ; $6D39: $6F
    ld   h, $00                                   ; $6D3A: $26 $00
    add  hl, de                                   ; $6D3C: $19
    ld   e, [hl]                                  ; $6D3D: $5E
    ret                                           ; $6D3E: $C9


Call_007_6D3F:
    push hl                                       ; $6D3F: $E5
    ld   a, l                                     ; $6D40: $7D
    add  $06                                      ; $6D41: $C6 $06
    ld   l, a                                     ; $6D43: $6F
    ld   a, [hl]                                  ; $6D44: $7E
    and  $0F                                      ; $6D45: $E6 $0F
    jr   z, jr_007_6D61                           ; $6D47: $28 $18

    ld   [$D351], a                               ; $6D49: $EA $51 $D3
    ld   a, [$D350]                               ; $6D4C: $FA $50 $D3
    ld   c, $13                                   ; $6D4F: $0E $13
    cp   $01                                      ; $6D51: $FE $01
    jr   z, jr_007_6D63                           ; $6D53: $28 $0E

    ld   c, $18                                   ; $6D55: $0E $18
    cp   $02                                      ; $6D57: $FE $02
    jr   z, jr_007_6D63                           ; $6D59: $28 $08

    ld   c, $1D                                   ; $6D5B: $0E $1D
    cp   $03                                      ; $6D5D: $FE $03
    jr   z, jr_007_6D63                           ; $6D5F: $28 $02

jr_007_6D61:
    pop  hl                                       ; $6D61: $E1
    ret                                           ; $6D62: $C9


jr_007_6D63:
    inc  l                                        ; $6D63: $2C
    ld   a, [hl+]                                 ; $6D64: $2A
    ld   e, a                                     ; $6D65: $5F
    ld   a, [hl]                                  ; $6D66: $7E
    ld   d, a                                     ; $6D67: $57
    push de                                       ; $6D68: $D5
    ld   a, l                                     ; $6D69: $7D
    add  $04                                      ; $6D6A: $C6 $04
    ld   l, a                                     ; $6D6C: $6F
    ld   b, [hl]                                  ; $6D6D: $46
    ld   a, [$D351]                               ; $6D6E: $FA $51 $D3
    cp   $01                                      ; $6D71: $FE $01
    jr   z, jr_007_6D7E                           ; $6D73: $28 $09

    cp   $03                                      ; $6D75: $FE $03
    jr   z, jr_007_6D79                           ; $6D77: $28 $00

jr_007_6D79:
    ld   hl, $FFFF                                ; $6D79: $21 $FF $FF
    jr   jr_007_6D9A                              ; $6D7C: $18 $1C

jr_007_6D7E:
    ld   de, Data_007_6DA3                        ; $6D7E: $11 $A3 $6D
    call Call_007_6D36                            ; $6D81: $CD $36 $6D
    bit  0, b                                     ; $6D84: $CB $40
    jr   nz, jr_007_6D8A                          ; $6D86: $20 $02

    swap e                                        ; $6D88: $CB $33

jr_007_6D8A:
    ld   a, e                                     ; $6D8A: $7B
    and  $0F                                      ; $6D8B: $E6 $0F
    bit  3, a                                     ; $6D8D: $CB $5F
    jr   z, jr_007_6D97                           ; $6D8F: $28 $06

    ld   h, $FF                                   ; $6D91: $26 $FF
    or   $F0                                      ; $6D93: $F6 $F0
    jr   jr_007_6D99                              ; $6D95: $18 $02

jr_007_6D97:
    ld   h, $00                                   ; $6D97: $26 $00

jr_007_6D99:
    ld   l, a                                     ; $6D99: $6F

jr_007_6D9A:
    pop  de                                       ; $6D9A: $D1
    add  hl, de                                   ; $6D9B: $19
    ld   a, l                                     ; $6D9C: $7D
    ldh  [c], a                                   ; $6D9D: $E2
    inc  c                                        ; $6D9E: $0C
    ld   a, h                                     ; $6D9F: $7C
    ldh  [c], a                                   ; $6DA0: $E2
    jr   jr_007_6D61                              ; $6DA1: $18 $BE

Data_007_6DA3:
    DB   $00, $00, $00, $00, $00, $00, $10, $00, $0F, $00, $00, $11, $00, $0F, $F0, $01
    DB   $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12
    DB   $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10
    DB   $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF
    DB   $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF
    DB   $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01, $12, $10, $FF, $EF, $01

    ld   [de], a                                  ; $6E03: $12
    DB   $10                                      ; $6E04: $10
    rst  $38                                      ; $6E05: $FF
    rst  $28                                      ; $6E06: $EF
    ld   bc, $1012                                ; $6E07: $01 $12 $10
    rst  $38                                      ; $6E0A: $FF
    rst  $28                                      ; $6E0B: $EF
    ld   bc, $1012                                ; $6E0C: $01 $12 $10
    rst  $38                                      ; $6E0F: $FF
    rst  $28                                      ; $6E10: $EF
    ld   bc, $1012                                ; $6E11: $01 $12 $10
    rst  $38                                      ; $6E14: $FF
    rst  $28                                      ; $6E15: $EF
    ld   bc, $1012                                ; $6E16: $01 $12 $10
    rst  $38                                      ; $6E19: $FF
    rst  $28                                      ; $6E1A: $EF
    ld   bc, $1012                                ; $6E1B: $01 $12 $10
    rst  $38                                      ; $6E1E: $FF
    rst  $28                                      ; $6E1F: $EF
    ld   bc, $1012                                ; $6E20: $01 $12 $10
    rst  $38                                      ; $6E23: $FF
    rst  $28                                      ; $6E24: $EF
    ld   bc, $1012                                ; $6E25: $01 $12 $10
    rst  $38                                      ; $6E28: $FF
    rst  $28                                      ; $6E29: $EF
    nop                                           ; $6E2A: $00
    nop                                           ; $6E2B: $00
    nop                                           ; $6E2C: $00
    nop                                           ; $6E2D: $00
    nop                                           ; $6E2E: $00
    nop                                           ; $6E2F: $00
    nop                                           ; $6E30: $00
    nop                                           ; $6E31: $00
    nop                                           ; $6E32: $00
    nop                                           ; $6E33: $00
    nop                                           ; $6E34: $00
    nop                                           ; $6E35: $00
    nop                                           ; $6E36: $00
    nop                                           ; $6E37: $00
    nop                                           ; $6E38: $00
    nop                                           ; $6E39: $00
    nop                                           ; $6E3A: $00
    nop                                           ; $6E3B: $00
    nop                                           ; $6E3C: $00
    nop                                           ; $6E3D: $00
    nop                                           ; $6E3E: $00
    nop                                           ; $6E3F: $00
    nop                                           ; $6E40: $00
    nop                                           ; $6E41: $00
    nop                                           ; $6E42: $00
    nop                                           ; $6E43: $00
    nop                                           ; $6E44: $00
    nop                                           ; $6E45: $00
    nop                                           ; $6E46: $00
    nop                                           ; $6E47: $00

Call_007_6E48:
    ld   a, [$D31B]                               ; $6E48: $FA $1B $D3
    and  a                                        ; $6E4B: $A7
    jr   nz, jr_007_6E68                          ; $6E4C: $20 $1A

    ld   a, [$D317]                               ; $6E4E: $FA $17 $D3
    and  a                                        ; $6E51: $A7
    jr   z, jr_007_6E68                           ; $6E52: $28 $14

    and  $0F                                      ; $6E54: $E6 $0F
    ld   b, a                                     ; $6E56: $47
    ld   hl, $D307                                ; $6E57: $21 $07 $D3
    ld   a, [$D31E]                               ; $6E5A: $FA $1E $D3
    cp   [hl]                                     ; $6E5D: $BE
    jr   nz, jr_007_6E68                          ; $6E5E: $20 $08

    ld   c, $12                                   ; $6E60: $0E $12
    ld   de, $D31A                                ; $6E62: $11 $1A $D3
    call Call_007_6E86                            ; $6E65: $CD $86 $6E

jr_007_6E68:
    ld   a, [$D32B]                               ; $6E68: $FA $2B $D3
    and  a                                        ; $6E6B: $A7
    ret  nz                                       ; $6E6C: $C0

    ld   a, [$D327]                               ; $6E6D: $FA $27 $D3
    and  a                                        ; $6E70: $A7
    ret  z                                        ; $6E71: $C8

    and  $0F                                      ; $6E72: $E6 $0F
    ld   b, a                                     ; $6E74: $47
    ld   hl, $D308                                ; $6E75: $21 $08 $D3
    ld   a, [$D32E]                               ; $6E78: $FA $2E $D3
    cp   [hl]                                     ; $6E7B: $BE
    ret  nz                                       ; $6E7C: $C0

    ld   c, $17                                   ; $6E7D: $0E $17
    ld   de, $D32A                                ; $6E7F: $11 $2A $D3
    call Call_007_6E86                            ; $6E82: $CD $86 $6E
    ret                                           ; $6E85: $C9


Call_007_6E86:
    push bc                                       ; $6E86: $C5
    dec  b                                        ; $6E87: $05
    ld   c, b                                     ; $6E88: $48
    ld   b, $00                                   ; $6E89: $06 $00
    ld   hl, Data_007_702A                        ; $6E8B: $21 $2A $70
    add  hl, bc                                   ; $6E8E: $09
    ld   a, [hl]                                  ; $6E8F: $7E
    pop  bc                                       ; $6E90: $C1
    ldh  [c], a                                   ; $6E91: $E2
    inc  c                                        ; $6E92: $0C
    inc  c                                        ; $6E93: $0C
    ld   a, [de]                                  ; $6E94: $1A
    or   $80                                      ; $6E95: $F6 $80
    ldh  [c], a                                   ; $6E97: $E2
    ret                                           ; $6E98: $C9


Data_007_6E99:
    nop                                           ; $6E99: $00
    rrca                                          ; $6E9A: $0F
    inc  l                                        ; $6E9B: $2C
    nop                                           ; $6E9C: $00
    sbc  h                                        ; $6E9D: $9C
    nop                                           ; $6E9E: $00
    ld   b, $01                                   ; $6E9F: $06 $01
    ld   l, e                                     ; $6EA1: $6B
    ld   bc, $01C9                                ; $6EA2: $01 $C9 $01
    inc  hl                                       ; $6EA5: $23
    ld   [bc], a                                  ; $6EA6: $02
    ld   [hl], a                                  ; $6EA7: $77
    ld   [bc], a                                  ; $6EA8: $02
    add  $02                                      ; $6EA9: $C6 $02
    ld   [de], a                                  ; $6EAB: $12
    inc  bc                                       ; $6EAC: $03
    ld   d, [hl]                                  ; $6EAD: $56
    inc  bc                                       ; $6EAE: $03
    sbc  e                                        ; $6EAF: $9B
    inc  bc                                       ; $6EB0: $03
    DB   $DA                                      ; $6EB1: $DA
    inc  bc                                       ; $6EB2: $03

    DB   $16, $04

    ld   c, [hl]                                  ; $6EB5: $4E
    inc  b                                        ; $6EB6: $04
    add  e                                        ; $6EB7: $83
    inc  b                                        ; $6EB8: $04
    or   l                                        ; $6EB9: $B5
    inc  b                                        ; $6EBA: $04
    push hl                                       ; $6EBB: $E5
    inc  b                                        ; $6EBC: $04
    ld   de, $3B05                                ; $6EBD: $11 $05 $3B
    dec  b                                        ; $6EC0: $05

    DB   $63, $05

    adc  c                                        ; $6EC3: $89
    dec  b                                        ; $6EC4: $05

    DB   $AC, $05, $CE, $05, $ED, $05, $0A, $06, $27, $06

    ld   b, d                                     ; $6ECF: $42
    ld   b, $5B                                   ; $6ED0: $06 $5B
    DB   $06                                      ; $6ED2: $06

    DB   $72, $06, $89, $06

    sbc  [hl]                                     ; $6ED7: $9E
    DB   $06                                      ; $6ED8: $06

    DB   $B2, $06

    DB   $C4                                      ; $6EDB: $C4
    DB   $06                                      ; $6EDC: $06

    DB   $D6, $06, $E7, $06

    rst  $30                                      ; $6EE1: $F7
    DB   $06                                      ; $6EE2: $06

    DB   $06, $07, $14, $07

    ld   hl, $2D07                                ; $6EE7: $21 $07 $2D
    rlca                                          ; $6EEA: $07
    add  hl, sp                                   ; $6EEB: $39
    rlca                                          ; $6EEC: $07
    ld   b, h                                     ; $6EED: $44
    rlca                                          ; $6EEE: $07
    ld   c, a                                     ; $6EEF: $4F
    rlca                                          ; $6EF0: $07
    ld   e, c                                     ; $6EF1: $59
    rlca                                          ; $6EF2: $07
    ld   h, d                                     ; $6EF3: $62
    rlca                                          ; $6EF4: $07
    ld   l, e                                     ; $6EF5: $6B
    rlca                                          ; $6EF6: $07
    ld   [hl], e                                  ; $6EF7: $73
    rlca                                          ; $6EF8: $07
    ld   a, e                                     ; $6EF9: $7B
    rlca                                          ; $6EFA: $07
    add  e                                        ; $6EFB: $83
    rlca                                          ; $6EFC: $07
    adc  d                                        ; $6EFD: $8A
    rlca                                          ; $6EFE: $07
    sub  b                                        ; $6EFF: $90
    rlca                                          ; $6F00: $07
    sub  a                                        ; $6F01: $97
    rlca                                          ; $6F02: $07
    sbc  l                                        ; $6F03: $9D
    rlca                                          ; $6F04: $07
    and  d                                        ; $6F05: $A2
    rlca                                          ; $6F06: $07
    and  a                                        ; $6F07: $A7
    rlca                                          ; $6F08: $07
    xor  h                                        ; $6F09: $AC
    rlca                                          ; $6F0A: $07
    or   c                                        ; $6F0B: $B1
    rlca                                          ; $6F0C: $07
    or   [hl]                                     ; $6F0D: $B6
    rlca                                          ; $6F0E: $07
    cp   d                                        ; $6F0F: $BA
    rlca                                          ; $6F10: $07
    cp   [hl]                                     ; $6F11: $BE
    rlca                                          ; $6F12: $07
    pop  bc                                       ; $6F13: $C1
    rlca                                          ; $6F14: $07
    call nz, $C807                                ; $6F15: $C4 $07 $C8
    rlca                                          ; $6F18: $07
    rlc  a                                        ; $6F19: $CB $07
    adc  $07                                      ; $6F1B: $CE $07
    pop  de                                       ; $6F1D: $D1
    rlca                                          ; $6F1E: $07
    call nc, $D607                                ; $6F1F: $D4 $07 $D6
    rlca                                          ; $6F22: $07
    reti                                          ; $6F23: $D9


    rlca                                          ; $6F24: $07
    DB   $DB                                      ; $6F25: $DB
    rlca                                          ; $6F26: $07
    DB   $DD                                      ; $6F27: $DD
    rlca                                          ; $6F28: $07
    rst  $18                                      ; $6F29: $DF
    rlca                                          ; $6F2A: $07

Data_007_6F2B:
    nop                                           ; $6F2B: $00

    DB   $00, $00, $00, $00, $C0

    ld   [hl], c                                  ; $6F31: $71
    nop                                           ; $6F32: $00
    ld   a, [hl-]                                 ; $6F33: $3A
    nop                                           ; $6F34: $00
    ret  nz                                       ; $6F35: $C0

    or   c                                        ; $6F36: $B1
    nop                                           ; $6F37: $00
    add  hl, hl                                   ; $6F38: $29
    ld   bc, $A2C0                                ; $6F39: $01 $C0 $A2
    nop                                           ; $6F3C: $00
    nop                                           ; $6F3D: $00
    inc  b                                        ; $6F3E: $04
    ret  nz                                       ; $6F3F: $C0

    and  c                                        ; $6F40: $A1
    nop                                           ; $6F41: $00
    DB   $F4                                      ; $6F42: $F4
    ld   e, [hl]                                  ; $6F43: $5E
    ret  nz                                       ; $6F44: $C0

    ld   [hl], c                                  ; $6F45: $71
    nop                                           ; $6F46: $00
    nop                                           ; $6F47: $00
    ccf                                           ; $6F48: $3F
    ret  nz                                       ; $6F49: $C0

    dec  de                                       ; $6F4A: $1B
    nop                                           ; $6F4B: $00
    nop                                           ; $6F4C: $00
    inc  de                                       ; $6F4D: $13
    add  b                                        ; $6F4E: $80
    pop  bc                                       ; $6F4F: $C1
    nop                                           ; $6F50: $00
    add  hl, hl                                   ; $6F51: $29
    inc  b                                        ; $6F52: $04
    ret  nz                                       ; $6F53: $C0

    add  c                                        ; $6F54: $81
    nop                                           ; $6F55: $00
    ld   a, [hl-]                                 ; $6F56: $3A
    nop                                           ; $6F57: $00
    ret  nz                                       ; $6F58: $C0

    pop  bc                                       ; $6F59: $C1
    nop                                           ; $6F5A: $00
    DB   $F4                                      ; $6F5B: $F4
    ld   e, [hl]                                  ; $6F5C: $5E
    ret  nz                                       ; $6F5D: $C0

    sub  c                                        ; $6F5E: $91
    nop                                           ; $6F5F: $00
    nop                                           ; $6F60: $00
    ccf                                           ; $6F61: $3F
    ret  nz                                       ; $6F62: $C0

    inc  hl                                       ; $6F63: $23
    inc  sp                                       ; $6F64: $33
    ld   b, l                                     ; $6F65: $45
    ld   h, a                                     ; $6F66: $67
    adc  c                                        ; $6F67: $89
    xor  e                                        ; $6F68: $AB
    call $FEEF                                    ; $6F69: $CD $EF $FE
    call c, $98BA                                 ; $6F6C: $DC $BA $98
    adc  d                                        ; $6F6F: $8A
    xor  b                                        ; $6F70: $A8
    ld   [hl-], a                                 ; $6F71: $32
    DB   $10                                      ; $6F72: $10
    ld   bc, $4523                                ; $6F73: $01 $23 $45
    ld   h, a                                     ; $6F76: $67
    adc  c                                        ; $6F77: $89
    xor  e                                        ; $6F78: $AB
    call $FEEF                                    ; $6F79: $CD $EF $FE
    call c, $98BA                                 ; $6F7C: $DC $BA $98
    halt                                          ; $6F7F: $76
    ld   d, h                                     ; $6F80: $54
    ld   [hl-], a                                 ; $6F81: $32
    DB   $10                                      ; $6F82: $10
    ld   [hl], a                                  ; $6F83: $77
    inc  hl                                       ; $6F84: $23
    ld   d, [hl]                                  ; $6F85: $56
    ld   a, b                                     ; $6F86: $78
    sbc  c                                        ; $6F87: $99
    sbc  b                                        ; $6F88: $98
    halt                                          ; $6F89: $76
    ld   h, a                                     ; $6F8A: $67
    sbc  d                                        ; $6F8B: $9A
    rst  $18                                      ; $6F8C: $DF
    cp   $C9                                      ; $6F8D: $FE $C9
    add  l                                        ; $6F8F: $85
    ld   [hl], a                                  ; $6F90: $77
    ld   [hl], a                                  ; $6F91: $77
    ld   [hl], a                                  ; $6F92: $77
    ld   de, $5623                                ; $6F93: $11 $23 $56
    ld   a, b                                     ; $6F96: $78
    sbc  c                                        ; $6F97: $99
    sbc  b                                        ; $6F98: $98
    halt                                          ; $6F99: $76
    ld   h, a                                     ; $6F9A: $67
    sbc  d                                        ; $6F9B: $9A
    rst  $18                                      ; $6F9C: $DF
    cp   $C9                                      ; $6F9D: $FE $C9
    add  l                                        ; $6F9F: $85
    ld   b, d                                     ; $6FA0: $42
    ld   de, $1131                                ; $6FA1: $11 $31 $11
    ld   [de], a                                  ; $6FA4: $12
    ld   [hl+], a                                 ; $6FA5: $22
    inc  sp                                       ; $6FA6: $33
    inc  [hl]                                     ; $6FA7: $34
    ld   b, h                                     ; $6FA8: $44
    ld   d, l                                     ; $6FA9: $55
    ld   d, l                                     ; $6FAA: $55
    ld   h, [hl]                                  ; $6FAB: $66
    ld   h, [hl]                                  ; $6FAC: $66
    ld   h, [hl]                                  ; $6FAD: $66
    ld   h, [hl]                                  ; $6FAE: $66
    ld   h, [hl]                                  ; $6FAF: $66
    ld   de, $3222                                ; $6FB0: $11 $22 $32
    add  a                                        ; $6FB3: $87
    ld   h, [hl]                                  ; $6FB4: $66
    ld   h, l                                     ; $6FB5: $65
    ld   d, l                                     ; $6FB6: $55
    ld   d, h                                     ; $6FB7: $54
    ld   b, h                                     ; $6FB8: $44
    ld   b, e                                     ; $6FB9: $43
    ld   [hl-], a                                 ; $6FBA: $32
    ld   [hl+], a                                 ; $6FBB: $22
    ld   de, $6611                                ; $6FBC: $11 $11 $66
    ld   h, c                                     ; $6FBF: $61
    ld   de, $6666                                ; $6FC0: $11 $66 $66
    nop                                           ; $6FC3: $00
    db   $01, $02, $04, $08, $10, $03, $06, $0C, $01, $02, $04, $08, $10, $20, $06, $0C
    db   $18, $02, $03, $06, $0C, $18, $30, $09, $12, $24, $04, $08
SongLengths_07_6FE0:
    db   $02, $04, $08, $10, $20, $40, $0C, $18, $30, $05, $03, $01, $03, $05, $0A, $14
    db   $28, $50, $0F, $1E, $3C
SongLengths_07_6FF5:
    db   $03, $06, $0C, $18, $30, $60, $12, $24, $48, $12, $2A, $02, $C0, $A8, $00, $00
    db   $03, $07, $0E, $1C, $38, $70, $15, $2A, $54, $09, $12, $02, $01, $0A, $05, $04
    db   $08, $10, $20, $40, $80, $18, $30, $60, $18, $38
SongLengths_07_701F:
    db   $04, $09, $12, $24, $48, $90, $1B, $36, $6C, $0C, $18
Data_007_702A:
    db   $52, $31, $21, $00, $00, $00, $00
Song_07_7031:
    db   $00
    dw   SongLengths_07_6FF5
    dw   SongOrder_07_7042
    dw   SongOrder_07_703C
    dw   SongOrder_07_7048
    dw   SongOrder_07_704E
SongOrder_07_703C:
    dw   SongPattern_07_7054
    db   $FF, $FF
    dw   SongOrder_07_703C
SongOrder_07_7042:
    dw   SongPattern_07_7113
    db   $FF, $FF
    dw   SongOrder_07_7042
SongOrder_07_7048:
    dw   SongPattern_07_71A8
    db   $FF, $FF
    dw   SongOrder_07_7048
SongOrder_07_704E:
    dw   SongPattern_07_72F4
    db   $FF, $FF
    dw   SongOrder_07_704E
SongPattern_07_7054:
    db   $9D, $90, $00, $81, $A5, $3C, $A8, $3C, $A2, $01, $A1, $38, $3A, $A5, $3C, $A8
    db   $3C, $A3, $01, $A5, $3C, $A8, $3C, $A2, $01, $A1, $38, $3A, $A5, $3C, $A8, $3C
    db   $A2, $01, $A1, $3E, $3C, $A5, $3E, $A4, $42, $A7, $46, $A1, $46, $48, $A5, $46
    db   $A8, $3C, $A2, $01, $A1, $46, $44, $A5, $46, $A4, $48, $A7, $4C, $A1, $46, $48
    db   $A5, $46, $A8, $38, $A2, $01, $A1, $50, $4E, $A5, $50, $A4, $54, $A7, $56, $A1
    db   $56, $54, $A5, $56, $A8, $3E, $A3, $01, $A4, $50, $A3, $4C, $48, $A4, $46, $42
    db   $A7, $46, $A1, $44, $46, $A7, $48, $A1, $46, $48, $A7, $4C, $A1, $4A, $4C, $A7
    db   $4E, $A1, $3E, $3C, $A5, $3E, $A4, $42, $A7, $46, $A1, $46, $48, $A5, $46, $A8
    db   $3C, $A2, $01, $A1, $46, $44, $A5, $46, $A4, $48, $A7, $4C, $A1, $46, $48, $A5
    db   $46, $A8, $38, $A2, $01, $A1, $50, $4E, $A5, $50, $A4, $54, $A7, $56, $A1, $56
    db   $54, $A5, $56, $A3, $01, $56, $54, $52, $A4, $50, $A3, $4C, $48, $A4, $46, $42
    db   $A5, $4C, $A8, $4C, $A3, $01, $A4, $50, $A3, $4C, $48, $A4, $46, $42, $00
SongPattern_07_7113:
    db   $9D, $C1, $00, $80, $9B, $02, $A2, $26, $34, $2A, $34, $26, $34, $2A, $34, $26
    db   $34, $2A, $34, $26, $34, $2A, $34, $28, $36, $2E, $36, $28, $36, $2E, $36, $28
    db   $36, $2E, $36, $28, $36, $2E, $36, $9C, $9D, $90, $00, $81, $A5, $2E, $A4, $3C
    db   $3E, $A5, $3C, $A8, $2E, $A3, $01, $A5, $3A, $3A, $38, $A8, $2A, $A3, $01, $A5
    db   $42, $A4, $42, $4E, $A5, $4C, $A8, $32, $A3, $01, $A4, $48, $A3, $38, $3E, $A5
    db   $36, $A2, $36, $40, $36, $2E, $34, $3E, $34, $2C, $38, $46, $38, $30, $3E, $48
    db   $3E, $30, $A5, $2E, $A4, $3C, $3E, $A5, $3C, $A8, $2E, $A3, $01, $A5, $3A, $3A
    db   $38, $A8, $2A, $A3, $01, $A5, $42, $A4, $42, $4E, $A5, $4C, $4A, $A4, $48, $A3
    db   $30, $38, $A5, $36, $A3, $3A, $34, $A8, $42, $A3, $40, $42, $46, $A4, $48, $A3
    db   $38, $3E, $A5, $36, $00
SongPattern_07_71A8:
    db   $9D
    dw   SongWave_07_7F21
    db   $20, $A2, $20, $A1, $38, $01, $01, $01, $38, $01, $9B, $13, $A2, $20, $A1, $38
    db   $01, $01, $01, $38, $01, $9C, $9B, $04, $A2, $1E, $A1, $36, $01, $01, $01, $36
    db   $01, $9C, $9B, $04, $A2, $1C, $A1, $34, $01, $01, $01, $34, $01, $9C, $9B, $04
    db   $A2, $1A, $A1, $32, $01, $01, $01, $32, $01, $9C, $9B, $04, $A2, $18, $A1, $30
    db   $01, $01, $01, $30, $01, $9C, $9B, $02, $A2, $16, $A1, $2E, $01, $01, $01, $2E
    db   $01, $9C, $9B, $02, $A2, $14, $A1, $2C, $01, $01, $01, $2C, $01, $9C, $9B, $02
    db   $A2, $12, $A1, $2A, $01, $01, $01, $2A, $01, $9C, $A2, $18, $A1, $30, $01, $01
    db   $01, $30, $01, $A2, $22, $A1, $3A, $01, $01, $01, $3A, $01, $A2, $42, $A1, $42
    db   $01, $01, $01, $42, $01, $A2, $40, $A1, $40, $01, $01, $01, $40, $01, $A2, $3E
    db   $A1, $3E, $01, $01, $01, $3E, $01, $A2, $42, $A1, $42, $01, $01, $01, $42, $01
    db   $9B, $04, $A2, $20, $A1, $38, $01, $01, $01, $38, $01, $9C, $9B, $04, $A2, $1E
    db   $A1, $36, $01, $01, $01, $36, $01, $9C, $9B, $04, $A2, $1C, $A1, $34, $01, $01
    db   $01, $34, $01, $9C, $9B, $04, $A2, $1A, $A1, $32, $01, $01, $01, $32, $01, $9C
    db   $9B, $04, $A2, $18, $A1, $30, $01, $01, $01, $30, $01, $9C, $9B, $02, $A2, $16
    db   $A1, $2E, $01, $01, $01, $2E, $01, $9C, $9B, $02, $A2, $14, $A1, $2C, $01, $01
    db   $01, $2C, $01, $9C, $9B, $02, $A2, $12, $A1, $2A, $01, $01, $01, $2A, $01, $9C
    db   $A2, $18, $A1, $30, $01, $01, $01, $30, $01, $A2, $22, $A1, $3A, $01, $01, $01
    db   $3A, $01, $9B, $02, $A2, $16, $A1, $2E, $01, $01, $01, $2E, $01, $9C, $9B, $02
    db   $A2, $20, $A1, $38, $01, $01, $01, $38, $01, $9C, $9B, $02, $A2, $12, $A1, $2A
    db   $01, $01, $01, $2A, $01, $9C, $A2, $18, $A1, $30, $01, $01, $01, $30, $01, $A2
    db   $22, $A1, $3A, $01, $01, $01, $3A, $01, $00
SongPattern_07_72F4:
    db   $A2, $2E, $01, $33, $01, $00
Song_07_72FA:
    db   $00
    dw   SongLengths_07_6FF5
    dw   SongOrder_07_730B
    dw   SongOrder_07_7305
    dw   SongOrder_07_7311
    db   $00, $00
SongOrder_07_7305:
    dw   SongPattern_07_7317
    db   $FF, $FF
    dw   SongOrder_07_7305
SongOrder_07_730B:
    dw   SongPattern_07_733A
    db   $FF, $FF
    dw   SongOrder_07_730B
SongOrder_07_7311:
    dw   SongPattern_07_7324
    db   $FF, $FF
    dw   SongOrder_07_7311
SongPattern_07_7317:
    db   $9D, $1F, $00, $81, $A5, $3A, $3C, $40, $4A, $AC, $44, $40, $00
SongPattern_07_7324:
    db   $9D
    dw   SongWave_07_7F21
    db   $61, $A1, $1A, $01, $1A, $01, $28, $01, $32, $01, $01, $01, $32, $01, $28, $01
    db   $40, $01, $00
SongPattern_07_733A:
IF DEF(V11)
    db   $9D, $40, $00, $81, $A5, $28, $2C, $30   ; v1.1 $733A
    db   $2E, $AC, $3C, $30, $00                  ; v1.1 $7342
ELSE
    db   $9D, $30, $00, $81, $A5, $28, $2C, $30, $2E, $AC, $3C, $30, $00
ENDC
Song_07_7347:
    db   $00
    dw   SongLengths_07_6FF5
    dw   SongOrder_07_7358
    dw   SongOrder_07_7352
    db   $00, $00, $00, $00
SongOrder_07_7352:
    dw   SongPattern_07_735E
    db   $FF, $FF
    dw   SongOrder_07_7352
SongOrder_07_7358:
    dw   SongPattern_07_7368
    db   $FF, $FF
    dw   SongOrder_07_7358
SongPattern_07_735E:
    db   $9D, $1D, $00, $81, $A5, $46, $4C, $46, $40, $00
SongPattern_07_7368:
    db   $9D, $1D, $00, $81, $A5, $3A, $40, $3A, $34, $00
Song_07_7372:
    db   $00
    dw   SongLengths_07_6FF5
    dw   SongOrder_07_738F
    dw   SongOrder_07_737D
    dw   SongOrder_07_73A1
    dw   SongOrder_07_73B3
SongOrder_07_737D:
    dw   SongPattern_07_73C5
    dw   SongPattern_07_74BB
    dw   SongPattern_07_752E
    dw   SongPattern_07_74BB
    dw   SongPattern_07_75A3
    dw   SongPattern_07_7613
SongOrder_07_7389:
    dw   SongPattern_07_743C
    db   $FF, $FF
    dw   SongOrder_07_7389
SongOrder_07_738F:
    dw   SongPattern_07_76E7
    dw   SongPattern_07_7792
    dw   SongPattern_07_7820
    dw   SongPattern_07_7792
    dw   SongPattern_07_7820
    dw   SongPattern_07_78A6
SongOrder_07_739B:
    dw   SongPattern_07_773F
    db   $FF, $FF
    dw   SongOrder_07_739B
SongOrder_07_73A1:
    dw   SongPattern_07_7A28
    dw   SongPattern_07_7A56
    dw   SongPattern_07_7A88
    dw   SongPattern_07_7A56
    dw   SongPattern_07_7A88
    dw   SongPattern_07_7AED
SongOrder_07_73AD:
    dw   SongPattern_07_7A3F
    db   $FF, $FF
    dw   SongOrder_07_73AD
SongOrder_07_73B3:
    dw   SongPattern_07_7BD4
    dw   SongPattern_07_7BE7
    dw   SongPattern_07_7BFA
    dw   SongPattern_07_7BE7
    dw   SongPattern_07_7BFA
    dw   SongPattern_07_7C0D
SongOrder_07_73BF:
    dw   SongPattern_07_7BD4
    db   $FF, $FF
    dw   SongOrder_07_73BF
SongPattern_07_73C5:
    db   $9D, $71, $83, $80, $A2, $62, $66, $78, $62, $66, $70, $62, $66, $78, $62, $66
    db   $70, $7A, $78, $70, $66, $9B, $02, $60, $66, $74, $60, $66, $6E, $9C, $70, $6E
    db   $66, $60, $9B, $02, $62, $66, $78, $62, $66, $70, $9C, $7A, $78, $70, $66, $60
    db   $66, $74, $60, $66, $6E, $60, $66, $70, $6E, $66, $60, $58, $56, $4E, $48, $9D
    db   $81, $83, $80, $9B, $02, $4A, $4E, $60, $4A, $4E, $58, $9C, $62, $60, $58, $4E
    db   $9B, $02, $48, $4E, $5C, $48, $4E, $56, $9C, $58, $56, $4E, $48, $9B, $02, $4A
    db   $4E, $60, $4A, $4E, $58, $9C, $62, $60, $58, $4E, $48, $4E, $5C, $48, $4E, $56
    db   $58, $5C, $A3, $66, $A8, $01, $00
SongPattern_07_743C:
    db   $9D, $71, $83, $80, $A2, $62, $66, $78, $62, $66, $70, $62, $66, $78, $62, $66
    db   $70, $7A, $78, $70, $66, $9B, $02, $60, $66, $74, $60, $66, $6E, $9C, $70, $6E
    db   $66, $60, $9B, $02, $62, $66, $78, $62, $66, $70, $9C, $7A, $78, $70, $66, $60
    db   $66, $74, $60, $66, $6E, $60, $66, $70, $6E, $66, $60, $58, $56, $4E, $48, $9D
    db   $81, $83, $80, $A2, $4A, $4E, $60, $4A, $4E, $58, $4A, $4E, $60, $4A, $4E, $58
    db   $62, $60, $58, $4E, $9B, $02, $48, $4E, $5C, $48, $4E, $56, $9C, $58, $56, $4E
    db   $48, $9B, $02, $4A, $4E, $60, $4A, $4E, $58, $9C, $62, $60, $58, $4E, $48, $4E
    db   $5C, $48, $4E, $56, $48, $4E, $56, $58, $5C, $66, $6E, $70, $74, $7E, $00
SongPattern_07_74BB:
    db   $9D, $92, $00, $80, $A2, $32, $36, $48, $32, $36, $40, $32, $36, $48, $32, $36
    db   $40, $4A, $48, $40, $36, $9B, $02, $30, $3E, $4E, $30, $3E, $40, $9C, $4E, $48
    db   $40, $36, $9B, $02, $2C, $32, $48, $2C, $32, $40, $9C, $4A, $48, $40, $36, $22
    db   $30, $3E, $40, $4E, $44, $48, $56, $58, $56, $4E, $44, $40, $3E, $36, $2C, $9B
    db   $02, $32, $36, $48, $32, $36, $40, $9C, $4A, $48, $40, $36, $9B, $02, $30, $3E
    db   $4E, $30, $3E, $40, $9C, $4E, $48, $40, $36, $9B, $02, $2C, $32, $48, $2C, $32
    db   $40, $9C, $4A, $48, $40, $36, $28, $36, $44, $48, $4E, $44, $48, $56, $A3, $58
    db   $A8, $01, $00
SongPattern_07_752E:
    db   $9D, $70, $00, $81, $A4, $48, $A2, $48, $44, $40, $3E, $A4, $40, $A3, $01, $3A
    db   $A4, $48, $A2, $48, $44, $40, $3E, $A4, $40, $A3, $01, $3A, $A4, $48, $A2, $48
    db   $44, $40, $3E, $A4, $40, $A3, $01, $40, $A5, $46, $A2, $40, $3A, $3E, $40, $3E
    db   $01, $01, $01, $9D, $70, $00, $81, $A2, $58, $52, $56, $58, $A3, $5A, $5C, $A2
    db   $56, $4E, $52, $56, $A3, $52, $01, $A2, $58, $52, $56, $58, $A3, $5C, $A2, $60
    db   $62, $A8, $66, $A3, $01, $A2, $58, $52, $56, $58, $A4, $56, $A2, $56, $4E, $52
    db   $56, $A3, $52, $01, $A5, $46, $A2, $40, $3A, $40, $48, $44, $9D, $84, $00, $81
    db   $A2, $58, $58, $56, $00
SongPattern_07_75A3:
    db   $9D, $70, $00, $81, $A4, $48, $A2, $48, $44, $40, $3E, $A4, $40, $A3, $01, $3A
    db   $A4, $48, $A2, $48, $44, $40, $3E, $A4, $40, $A3, $01, $3A, $A4, $48, $A2, $48
    db   $44, $40, $3E, $A4, $40, $A3, $01, $40, $A5, $46, $A2, $40, $3A, $3E, $40, $3E
    db   $01, $01, $01, $9D, $70, $00, $81, $A2, $58, $52, $56, $58, $A3, $5A, $5C, $A2
    db   $56, $4E, $52, $56, $A3, $52, $01, $A2, $58, $52, $56, $58, $A3, $5C, $A2, $60
    db   $62, $A8, $66, $A3, $01, $A2, $58, $52, $56, $58, $A4, $56, $A2, $56, $4E, $52
    db   $56, $A3, $52, $01, $A5, $46, $A2, $40, $3A, $40, $48, $44, $01, $01, $01, $00
SongPattern_07_7613:
    db   $9D, $A0, $00, $81, $A4, $48, $A3, $44, $48, $A4, $44, $3E, $A4, $40, $A3, $3E
    db   $40, $A4, $3E, $A7, $30, $A2, $01, $A4, $3A, $A3, $36, $3A, $A4, $36, $36, $A4
    db   $3A, $3A, $3A, $36, $A4, $48, $A3, $44, $48, $A4, $44, $3E, $A4, $40, $A3, $3E
    db   $40, $A4, $3E, $A7, $30, $A2, $01, $A3, $3A, $36, $32, $36, $3A, $36, $32, $2C
    db   $A5, $38, $A4, $32, $A3, $2C, $01, $9D, $B0, $00, $81, $A4, $48, $A3, $44, $48
    db   $A4, $44, $3E, $A4, $40, $A3, $3E, $40, $A4, $3E, $A7, $30, $A2, $01, $A4, $3A
    db   $A3, $36, $3A, $A4, $36, $36, $A4, $3A, $3A, $38, $38, $9D, $C0, $00, $81, $A4
    db   $70, $A3, $6E, $6A, $A4, $6E, $70, $A4, $74, $A3, $70, $6E, $A4, $70, $A7, $78
    db   $A2, $01, $A4, $78, $A3, $70, $74, $A4, $78, $A3, $70, $74, $A5, $78, $A8, $78
    db   $A3, $01, $9D, $F0, $00, $81, $A4, $76, $A3, $74, $76, $A4, $74, $6C, $A4, $70
    db   $A3, $6C, $70, $A4, $6C, $5E, $A4, $68, $A3, $66, $68, $A4, $66, $5E, $A3, $62
    db   $5E, $5C, $5E, $A8, $5C, $A3, $01, $A4, $70, $A3, $6E, $70, $A4, $6E, $66, $A4
    db   $6A, $A3, $66, $6A, $A4, $66, $A7, $58, $A2, $01, $A3, $62, $60, $5C, $60, $62
    db   $60, $5C, $56, $00
SongPattern_07_76E7:
    db   $9D, $62, $00, $80, $A2, $44, $44, $01, $44, $44, $01, $44, $44, $01, $44, $44
    db   $01, $44, $44, $01, $44, $9B, $05, $3A, $3A, $01, $9C, $3A, $9B, $05, $44, $44
    db   $01, $9C, $44, $9B, $05, $40, $40, $01, $9C, $40, $9D, $62, $00, $80, $9B, $05
    db   $2C, $2C, $01, $9C, $2C, $9B, $05, $22, $22, $01, $9C, $22, $9B, $05, $2C, $2C
    db   $01, $9C, $2C, $9B, $02, $28, $28, $01, $9C, $30, $36, $A3, $3E, $9D, $64, $00
    db   $80, $01, $A2, $01, $58, $58, $56, $00
SongPattern_07_773F:
    db   $9D, $62, $00, $80, $A2, $44, $44, $01, $44, $44, $01, $44, $44, $01, $44, $44
    db   $01, $44, $44, $01, $44, $9B, $05, $3A, $3A, $01, $9C, $3A, $9B, $05, $44, $44
    db   $01, $9C, $44, $9B, $05, $3A, $3A, $01, $9C, $3A, $2C, $2C, $01, $9B, $04, $2C
    db   $2C, $01, $9C, $2C, $9B, $05, $22, $22, $01, $9C, $22, $9B, $05, $2C, $2C, $01
    db   $9C, $2C, $9B, $02, $22, $22, $01, $9C, $22, $22, $44, $48, $4E, $56, $5C, $60
    db   $66, $6E, $00
SongPattern_07_7792:
    db   $9D, $80, $00, $81, $A7, $58, $A2, $5C, $01, $01, $A8, $58, $9D, $94, $00, $81
    db   $A2, $01, $58, $58, $56, $9D, $80, $00, $81, $A7, $58, $A2, $66, $01, $01, $A8
    db   $58, $9D, $94, $00, $81, $A2, $01, $58, $58, $56, $9D, $80, $00, $81, $A7, $58
    db   $A2, $5C, $01, $01, $A5, $58, $A2, $01, $A1, $58, $5C, $A7, $60, $A2, $62, $01
    db   $01, $A8, $66, $9D, $94, $00, $81, $A2, $01, $58, $58, $56, $9D, $80, $00, $81
    db   $A7, $58, $A2, $5C, $01, $01, $A8, $58, $9D, $94, $00, $81, $A2, $01, $58, $58
    db   $56, $9D, $80, $00, $81, $A7, $58, $A2, $66, $01, $01, $A8, $58, $9D, $94, $00
    db   $81, $A2, $01, $58, $58, $56, $9D, $80, $00, $81, $A7, $58, $A2, $5C, $01, $01
    db   $A8, $60, $A2, $62, $60, $5C, $56, $A5, $58, $A8, $01, $A3, $01, $00
SongPattern_07_7820:
    db   $9D, $A3, $00, $80, $A2, $2C, $32, $3A, $40, $1E, $32, $3A, $3E, $28, $30, $36
    db   $3E, $22, $30, $3A, $40, $1A, $28, $3A, $40, $1A, $44, $38, $3E, $28, $30, $36
    db   $3E, $22, $30, $3A, $40, $2C, $32, $3A, $40, $1E, $32, $3A, $3E, $28, $30, $36
    db   $3E, $28, $3E, $36, $30, $1A, $28, $36, $38, $40, $38, $32, $28, $14, $28, $32
    db   $3A, $1E, $2C, $32, $3A, $14, $32, $3A, $40, $1E, $32, $3A, $3E, $10, $30, $36
    db   $3E, $0A, $30, $3A, $40, $1A, $28, $3A, $40, $1A, $2C, $38, $3E, $10, $30, $36
    db   $3E, $0A, $30, $3A, $40, $14, $32, $3A, $40, $1E, $32, $3A, $3E, $10, $30, $36
    db   $3E, $28, $3E, $36, $30, $1A, $28, $36, $38, $40, $38, $32, $28, $14, $28, $32
    db   $3A, $1E, $2C, $32, $3E, $00
SongPattern_07_78A6:
    db   $9D, $A3, $00, $80, $A2, $10, $1E, $2C, $30, $36, $30, $28, $1E, $18, $26, $2C
    db   $36, $3E, $36, $2C, $26, $1A, $28, $32, $3A, $40, $3A, $32, $28, $18, $2C, $36
    db   $3E, $22, $28, $36, $3E, $14, $22, $28, $32, $40, $32, $28, $22, $18, $28, $2C
    db   $36, $3E, $36, $2C, $28, $1C, $28, $30, $3A, $22, $28, $30, $34, $1E, $28, $32
    db   $3A, $3E, $36, $32, $2C, $10, $1E, $2C, $30, $36, $30, $28, $1E, $18, $26, $2C
    db   $36, $3E, $36, $2C, $26, $1A, $28, $32, $3A, $40, $3A, $32, $28, $18, $2C, $36
    db   $3E, $22, $28, $36, $3E, $14, $22, $28, $32, $40, $32, $28, $22, $1E, $28, $32
    db   $3A, $3E, $36, $32, $2C, $0C, $1A, $28, $2E, $38, $2E, $28, $20, $06, $14, $22
    db   $28, $32, $2C, $26, $1E, $10, $1E, $2C, $30, $36, $30, $28, $1E, $18, $26, $2C
    db   $36, $3E, $36, $2C, $26, $1A, $28, $32, $3A, $40, $3A, $32, $28, $18, $2C, $36
    db   $3E, $22, $28, $36, $3E, $14, $22, $28, $32, $40, $32, $28, $22, $18, $28, $2C
    db   $36, $3E, $36, $2C, $28, $1C, $28, $30, $3A, $22, $28, $30, $34, $1A, $28, $2C
    db   $38, $18, $26, $2C, $38, $9D, $B3, $00, $80, $22, $28, $30, $3A, $40, $3A, $30
    db   $28, $22, $2C, $32, $3A, $44, $3A, $32, $2C, $20, $2C, $32, $3E, $44, $3E, $38
    db   $32, $1E, $28, $30, $36, $40, $36, $30, $28, $1C, $28, $30, $3A, $40, $3A, $30
    db   $28, $22, $2C, $34, $40, $48, $40, $34, $2C, $18, $26, $2C, $34, $3A, $34, $2C
    db   $26, $18, $26, $2C, $30, $3E, $40, $44, $48, $9D, $C3, $00, $80, $10, $1E, $2C
    db   $2E, $3C, $2E, $2C, $1E, $0C, $1E, $2C, $36, $3C, $36, $2C, $1E, $08, $16, $28
    db   $2E, $38, $2E, $28, $16, $06, $1E, $24, $2E, $36, $2E, $24, $1E, $02, $1A, $28
    db   $32, $38, $32, $28, $20, $06, $1E, $24, $2E, $36, $2E, $24, $1E, $10, $28, $32
    db   $3A, $46, $3A, $32, $28, $06, $2C, $32, $3A, $44, $3E, $32, $36, $9D, $B3, $00
    db   $80, $10, $1E, $2C, $30, $36, $30, $28, $1E, $18, $26, $2C, $36, $3E, $36, $2C
    db   $26, $1A, $28, $32, $3A, $40, $3A, $32, $28, $18, $2C, $36, $3E, $22, $28, $36
    db   $3E, $14, $22, $28, $32, $40, $32, $28, $22, $1E, $28, $32, $3A, $3E, $36, $32
    db   $2C, $00
SongPattern_07_7A28:
    db   $9D
    dw   SongWave_07_7F51
    db   $21, $A5, $01, $01, $01, $01, $01, $01, $01, $01, $A5, $01, $01, $01, $01, $01
    db   $01, $01, $01, $00
SongPattern_07_7A3F:
    db   $9D
    dw   SongWave_07_7F51
    db   $61, $A8, $01, $A5, $01, $01, $01, $01, $01, $01, $A5, $01, $01, $01, $01, $01
    db   $01, $01, $01, $00
SongPattern_07_7A56:
    db   $9D
    dw   SongWave_07_7F51
    db   $41, $A5, $6A, $6A, $66, $66, $62, $62, $A7, $66, $A2, $6A, $01, $01, $A8, $6E
    db   $A4, $01, $A5, $6A, $6A, $66, $66, $A7, $62, $A2, $62, $01, $01, $A8, $66, $A2
    db   $6A, $66, $62, $5C, $A5, $60, $A8, $01, $9D
    dw   SongWave_07_7F41
    db   $41, $A3, $58, $00
SongPattern_07_7A88:
    db   $9D
    dw   SongWave_07_7F41
    db   $41, $A4, $66, $A2, $66, $62, $60, $5C, $A4, $60, $A3, $01, $58, $A4, $66, $A2
    db   $66, $62, $60, $5C, $A4, $60, $A3, $01, $58, $A4, $66, $A2, $66, $62, $60, $5C
    db   $A4, $60, $A3, $01, $58, $A4, $6C, $A2, $6C, $68, $66, $62, $A4, $66, $A3, $01
    db   $A3, $58, $A4, $66, $A2, $66, $62, $60, $5C, $A4, $60, $A3, $01, $58, $A4, $66
    db   $A2, $66, $62, $60, $5C, $A4, $60, $A3, $01, $58, $A4, $66, $A2, $66, $62, $60
    db   $5C, $A4, $60, $A3, $01, $58, $A4, $6C, $A2, $6C, $68, $66, $62, $A8, $66, $A3
    db   $01, $00
SongPattern_07_7AED:
    db   $9D
    dw   SongWave_07_7F41
    db   $21, $A4, $70, $A3, $6E, $70, $A4, $6E, $66, $A4, $6A, $A3, $66, $6A, $A4, $66
    db   $A7, $58, $A2, $01, $A4, $62, $A3, $60, $62, $A4, $60, $58, $A3, $5C, $58, $56
    db   $58, $A8, $5C, $A3, $01, $A4, $70, $A3, $6E, $70, $A4, $6E, $66, $A4, $6A, $A3
    db   $66, $6A, $A4, $66, $A7, $58, $A2, $01, $A3, $62, $60, $5C, $60, $62, $60, $5C
    db   $56, $A5, $58, $A8, $58, $A3, $01, $A4, $70, $A3, $6E, $70, $A4, $6E, $66, $A4
    db   $6A, $A3, $66, $6A, $A4, $66, $A7, $58, $A2, $01, $A4, $62, $A3, $60, $62, $A4
    db   $60, $58, $A3, $60, $5C, $5A, $5C, $A4, $70, $A7, $6E, $A2, $01, $9D
    dw   SongWave_07_7F41
    db   $41, $A4, $60, $A3, $5C, $58, $A4, $5C, $A3, $5C, $60, $A4, $62, $A3, $60, $5C
    db   $A4, $60, $A7, $66, $A2, $01, $A3, $01, $60, $A4, $6A, $A2, $6A, $01, $A3, $64
    db   $A4, $6A, $A2, $6A, $01, $A3, $5C, $64, $6A, $A8, $68, $A3, $01, $A4, $7E, $A3
    db   $7A, $7E, $A4, $7A, $74, $A4, $76, $A3, $74, $76, $A4, $74, $66, $A4, $70, $A3
    db   $6C, $70, $A4, $6C, $6C, $A5, $6A, $9D
    dw   SongWave_07_7F51
    db   $21, $A3, $70, $6E, $6A, $6E, $9D
    dw   SongWave_07_7F41
    db   $41, $A4, $78, $A3, $74, $78, $A4, $74, $6E, $A4, $70, $A3, $6E, $70, $A4, $6E
    db   $A3, $60, $01, $A3, $6A, $66, $62, $66, $6A, $66, $62, $5C, $A5, $70, $A3, $01
    db   $00
SongPattern_07_7BD4:
    db   $A5, $01, $01, $01, $01, $01, $01, $01, $01, $A5, $01, $01, $01, $01, $01, $01
    db   $01, $01, $00
SongPattern_07_7BE7:
    db   $A5, $01, $01, $01, $01, $01, $01, $01, $01, $A5, $01, $01, $01, $01, $01, $01
    db   $01, $01, $00
SongPattern_07_7BFA:
    db   $A5, $01, $01, $01, $01, $01, $01, $01, $01, $A5, $01, $01, $01, $01, $01, $01
    db   $01, $01, $00
SongPattern_07_7C0D:
    db   $9B, $17, $A2, $2E, $29, $29, $29, $33, $29, $29, $29, $2E, $29, $0B, $29, $33
    db   $29, $29, $2E, $9C, $00
Song_07_7C22:
    db   $00
    dw   SongLengths_07_6FF5
    dw   SongOrder_07_7C35
    dw   SongOrder_07_7C2D
    dw   SongOrder_07_7C3D
    dw   SongOrder_07_7C45
SongOrder_07_7C2D:
    dw   SongPattern_07_7C4D
SongOrder_07_7C2F:
    dw   SongPattern_07_7C62
    db   $FF, $FF
    dw   SongOrder_07_7C2F
SongOrder_07_7C35:
    dw   SongPattern_07_7CE5
SongOrder_07_7C37:
    dw   SongPattern_07_7D0E
    db   $FF, $FF
    dw   SongOrder_07_7C37
SongOrder_07_7C3D:
    dw   SongPattern_07_7DB2
SongOrder_07_7C3F:
    dw   SongPattern_07_7DCA
    db   $FF, $FF
    dw   SongOrder_07_7C3F
SongOrder_07_7C45:
    dw   SongPattern_07_7E4D
SongOrder_07_7C47:
    dw   SongPattern_07_7E76
    db   $FF, $FF
    dw   SongOrder_07_7C47
SongPattern_07_7C4D:
    db   $9D, $60, $00, $81, $A5, $56, $54, $48, $AC, $46, $9D, $A1, $00, $80, $9B, $10
    db   $A1, $2E, $38, $9C, $00
SongPattern_07_7C62:
    db   $9D, $73, $00, $80, $9B, $0E, $A1, $2E, $38, $9C, $9B, $02, $2E, $3C, $9C, $9B
    db   $10, $2E, $3E, $9C, $9B, $20, $2E, $3C, $9C, $9B, $08, $2A, $3A, $9C, $9B, $08
    db   $2C, $3A, $9C, $9B, $08, $2E, $3A, $9C, $9B, $08, $30, $3A, $9C, $9B, $04, $2A
    db   $38, $9C, $9B, $0C, $2A, $32, $9C, $9B, $10, $32, $38, $9C, $9B, $08, $36, $3E
    db   $9C, $9B, $08, $34, $3C, $9C, $9B, $08, $36, $3E, $9C, $9B, $08, $34, $3C, $9C
    db   $9B, $06, $34, $46, $9C, $9B, $02, $34, $42, $9C, $9B, $18, $34, $3E, $9C, $9B
    db   $08, $38, $42, $9C, $9B, $08, $32, $42, $9C, $9B, $08, $38, $4A, $9C, $9B, $04
    db   $32, $42, $9C, $9B, $04, $38, $42, $9C, $9B, $10, $30, $42, $9C, $9B, $10, $2E
    db   $42, $9C, $00
SongPattern_07_7CE5:
    db   $9D, $E1, $00, $40, $A1, $20, $01, $01, $20, $01, $01, $20, $01, $01, $01, $20
    db   $01, $20, $01, $01, $01, $9B, $06, $20, $01, $01, $20, $01, $01, $20, $01, $01
    db   $01, $20, $01, $20, $01, $01, $01, $9C, $00
SongPattern_07_7D0E:
    db   $9D, $E1, $00, $40, $20, $01, $01, $20, $01, $01, $20, $01, $01, $01, $20, $01
    db   $20, $01, $01, $01, $9B, $03, $20, $01, $01, $20, $01, $01, $20, $01, $01, $01
    db   $20, $01, $20, $01, $01, $01, $9C, $9B, $04, $1E, $01, $01, $1E, $01, $01, $1E
    db   $01, $01, $01, $1E, $01, $1E, $01, $01, $01, $9C, $9B, $04, $1C, $01, $01, $1C
    db   $01, $01, $1C, $01, $01, $01, $1C, $01, $1C, $01, $01, $01, $9C, $9B, $08, $2A
    db   $01, $01, $2A, $01, $01, $2A, $01, $01, $01, $2A, $01, $2A, $01, $01, $01, $9C
    db   $9B, $09, $26, $01, $01, $26, $01, $01, $26, $01, $01, $01, $26, $01, $26, $01
    db   $01, $01, $9C, $24, $01, $01, $24, $01, $01, $24, $01, $01, $01, $24, $01, $20
    db   $01, $01, $01, $1E, $01, $01, $1E, $01, $01, $1E, $01, $01, $01, $1E, $01, $1E
    db   $01, $01, $01, $1E, $01, $01, $1E, $01, $01, $1E, $01, $01, $01, $1E, $01, $1E
    db   $01, $01, $01, $00
SongPattern_07_7DB2:
    db   $9D
    dw   SongWave_07_7F51
    db   $21, $A5, $76, $72, $6C, $AC, $6E, $A5, $01, $A8, $01, $9D
    dw   SongWave_07_7F41
    db   $41, $A2, $01, $A1, $56, $54, $00
SongPattern_07_7DCA:
    db   $9D
    dw   SongWave_07_7F41
    db   $41, $A5, $56, $A8, $56, $A3, $5A, $A5, $5E, $A8, $5E, $A2, $01, $A1, $5E, $60
    db   $A5, $5E, $A8, $5E, $A3, $60, $A5, $5E, $A8, $5E, $A3, $60, $A5, $64, $68, $72
    db   $A8, $64, $A2, $01, $A1, $68, $64, $A4, $62, $68, $A1, $7A, $72, $68, $62, $72
    db   $68, $62, $5A, $68, $62, $5A, $50, $62, $5A, $50, $4A, $A5, $5A, $A8, $5A, $A3
    db   $5E, $A5, $60, $A8, $60, $A2, $01, $A1, $5A, $5E, $9B, $04, $A2, $60, $A1, $5A
    db   $5E, $9C, $A4, $60, $A3, $64, $60, $A8, $64, $A3, $60, $A8, $5E, $A2, $01, $A1
    db   $5C, $5E, $A4, $60, $5E, $A3, $60, $5E, $5A, $5E, $A5, $62, $68, $72, $A4, $68
    db   $62, $A5, $66, $A4, $66, $6E, $A5, $6C, $A8, $5E, $A2, $01, $A1, $56, $54, $00
SongPattern_07_7E4D:
    db   $A5, $01, $01, $01, $01, $01, $A1, $33, $29, $29, $2E, $29, $29, $33, $29, $29
    db   $29, $2E, $29, $33, $29, $29, $29, $A1, $33, $29, $29, $2E, $29, $29, $33, $29
    db   $29, $29, $2E, $29, $33, $29, $29, $29, $00
SongPattern_07_7E76:
    db   $A1, $33, $29, $29, $2E, $29, $29, $1A, $29, $29, $29, $2E, $29, $33, $29, $29
    db   $29, $00
Song_07_7E88:
    db   $00
    dw   SongLengths_07_6FE0
    dw   SongOrder_07_7E93
    dw   SongOrder_07_7E9B
    dw   SongOrder_07_7EA1
    dw   SongOrder_07_7EA7
SongOrder_07_7E93:
    dw   SongPattern_07_7EAD
SongOrder_07_7E95:
    dw   SongPattern_07_7ECE
    db   $FF, $FF
    dw   SongOrder_07_7E95
SongOrder_07_7E9B:
    dw   SongPattern_07_7ED1
    db   $FF, $FF
    dw   SongOrder_07_7E9B
SongOrder_07_7EA1:
    dw   SongPattern_07_7ED4
    db   $FF, $FF
    dw   SongOrder_07_7EA1
SongOrder_07_7EA7:
    dw   SongPattern_07_7ED7
    db   $FF, $FF
    dw   SongOrder_07_7EA7
SongPattern_07_7EAD:
    db   $9D, $40, $00, $40, $9B, $03, $A0, $5A, $9D, $A0, $00, $40, $A1, $5C, $01, $A3
    db   $01, $A4, $01, $9D, $40, $00, $40, $9C, $A0, $72, $9D, $E5, $00, $40, $A4, $74
    db   $00
SongPattern_07_7ECE:
    db   $A0, $01, $00
SongPattern_07_7ED1:
    db   $A0, $01, $00
SongPattern_07_7ED4:
    db   $A0, $01, $00
SongPattern_07_7ED7:
    db   $A0, $01, $00
Song_07_7EDA:
    db   $00
    dw   SongLengths_07_701F
    dw   SongOrder_07_7EE5
    dw   SongOrder_07_7EEB
    dw   SongOrder_07_7EF1
    dw   SongOrder_07_7EF7
SongOrder_07_7EE5:
    dw   SongPattern_07_7EFD
    db   $FF, $FF
    dw   SongOrder_07_7EE5
SongOrder_07_7EEB:
    dw   SongPattern_07_7F07
    db   $FF, $FF
    dw   SongOrder_07_7EEB
SongOrder_07_7EF1:
    dw   SongPattern_07_7F11
    db   $FF, $FF
    dw   SongOrder_07_7EF1
SongOrder_07_7EF7:
    dw   SongPattern_07_7F1B
    db   $FF, $FF
    dw   SongOrder_07_7EF7
SongPattern_07_7EFD:
    db   $9D, $08, $00, $00, $A5, $01, $01, $01, $01, $00
SongPattern_07_7F07:
    db   $9D, $08, $00, $00, $A5, $01, $01, $01, $01, $00
SongPattern_07_7F11:
    db   $9D
    dw   SongWave_07_7F61
    db   $00, $A5, $01, $01, $01, $01, $00
SongPattern_07_7F1B:
    db   $A5, $01, $01, $01, $01, $00
SongWave_07_7F21:
    db   $00, $11, $22, $33, $44, $55, $66, $77, $88, $99, $AA, $BB, $CC, $DD, $EE, $FF
    db   $9A, $BC, $DE, $00, $00, $00, $00, $00, $00, $00, $00, $00, $12, $34, $56, $78
SongWave_07_7F41:
    db   $00, $00, $00, $00, $00, $00, $00, $00, $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF
SongWave_07_7F51:
    db   $01, $23, $45, $67, $89, $AB, $CD, $EF, $FE, $DC, $BA, $98, $76, $54, $32, $10
SongWave_07_7F61:
    db   $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00


; $8F bytes of free space start at $7F71.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

