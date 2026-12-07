; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $010", ROMX[$4000], BANK[$10]

    DB   $88, $D8, $CC, $CD, $0E, $0F, $DA, $DD, $DB, $18, $FF, $81, $D9, $05, $DF, $82
    DB   $00, $DC, $18, $FF, $84, $D8, $ED, $0E, $0F, $03, $DF, $81, $DB, $18, $FF, $83
    DB   $D9, $DE, $CF, $03, $DF, $82, $00, $DC, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6
    DB   $D5, $D6, $D7, $7F, $FF, $19, $FF, $88, $D0, $D1, $D2, $D1, $D2, $D1, $D2, $D3
    DB   $18, $FF, $88, $D8, $DF, $CF, $DF, $DA, $DD, $DF, $DB, $18, $FF, $88, $D9, $13
    DB   $DF, $00, $14, $00, $00, $DC, $18, $FF, $88, $D8, $DF, $DF, $DE, $CF, $DF, $DF
    DB   $DB, $18, $FF, $88, $D9, $ED, $F0, $F1, $DF, $DF, $00, $DC, $18, $FF, $81, $D8
    DB   $06, $DF, $81, $DB, $18, $FF, $88, $D9, $FC, $FD, $FE, $0B, $0C, $0D, $DC, $18
    DB   $FF, $88, $D8, $E0, $DF, $DF, $F2, $F3, $F4, $DB, $18, $FF, $88, $D9, $DA, $DD
    DB   $DF, $DF, $DE, $DF, $DC, $12, $FF, $00

    adc  b                                        ; $4098: $88
    rst  $10                                      ; $4099: $D7
    call z, Call_000_0ECE                         ; $409A: $CC $CE $0E
    rrca                                          ; $409D: $0F
    rst  $38                                      ; $409E: $FF
    call c, $18D9                                 ; $409F: $DC $D9 $18
    rst  $38                                      ; $40A2: $FF
    add  d                                        ; $40A3: $82
    ret  c                                        ; $40A4: $D8

    DB   $DD                                      ; $40A5: $DD
    inc  b                                        ; $40A6: $04
    rst  $38                                      ; $40A7: $FF
    add  d                                        ; $40A8: $82
    nop                                           ; $40A9: $00
    jp   c, $FF18                                 ; $40AA: $DA $18 $FF

    add  h                                        ; $40AD: $84
    rst  $10                                      ; $40AE: $D7
    DB   $ED                                      ; $40AF: $ED
    ld   c, $0F                                   ; $40B0: $0E $0F
    inc  bc                                       ; $40B2: $03
    rst  $38                                      ; $40B3: $FF
    add  c                                        ; $40B4: $81
    reti                                          ; $40B5: $D9


    jr   @+$01                                    ; $40B6: $18 $FF

    adc  b                                        ; $40B8: $88
    ret  c                                        ; $40B9: $D8

    rst  $18                                      ; $40BA: $DF
    ldh  [rIE], a                                 ; $40BB: $E0 $FF
    rst  $18                                      ; $40BD: $DF
    ldh  [rP1], a                                 ; $40BE: $E0 $00
    jp   c, $FF18                                 ; $40C0: $DA $18 $FF

    adc  b                                        ; $40C3: $88
    DB   $D3                                      ; $40C4: $D3
    call nc, $D4D5                                ; $40C5: $D4 $D5 $D4
    push de                                       ; $40C8: $D5
    call nc, $D6D5                                ; $40C9: $D4 $D5 $D6
    ld   a, a                                     ; $40CC: $7F
    rst  $38                                      ; $40CD: $FF
    add  hl, de                                   ; $40CE: $19
    rst  $38                                      ; $40CF: $FF
    adc  b                                        ; $40D0: $88
    rst  $08                                      ; $40D1: $CF
    ret  nc                                       ; $40D2: $D0

    pop  de                                       ; $40D3: $D1
    ret  nc                                       ; $40D4: $D0

    pop  de                                       ; $40D5: $D1
    ret  nc                                       ; $40D6: $D0

    pop  de                                       ; $40D7: $D1
    DB   $E3                                      ; $40D8: $E3
    jr   @+$01                                    ; $40D9: $18 $FF

    adc  b                                        ; $40DB: $88
    rst  $10                                      ; $40DC: $D7
    rst  $38                                      ; $40DD: $FF
    pop  hl                                       ; $40DE: $E1
    ldh  [c], a                                   ; $40DF: $E2
    pop  hl                                       ; $40E0: $E1
    ldh  [c], a                                   ; $40E1: $E2
    rst  $38                                      ; $40E2: $FF
    reti                                          ; $40E3: $D9


    jr   @+$01                                    ; $40E4: $18 $FF

    adc  b                                        ; $40E6: $88
    ret  c                                        ; $40E7: $D8

    inc  de                                       ; $40E8: $13
    rst  $38                                      ; $40E9: $FF
    nop                                           ; $40EA: $00
    inc  d                                        ; $40EB: $14
    nop                                           ; $40EC: $00
    nop                                           ; $40ED: $00
    jp   c, $FF18                                 ; $40EE: $DA $18 $FF

    add  c                                        ; $40F1: $81
    rst  $10                                      ; $40F2: $D7
    ld   b, $FF                                   ; $40F3: $06 $FF
    add  c                                        ; $40F5: $81
    reti                                          ; $40F6: $D9


    jr   @+$01                                    ; $40F7: $18 $FF

    adc  b                                        ; $40F9: $88
    ret  c                                        ; $40FA: $D8

    DB   $ED                                      ; $40FB: $ED
    ldh  a, [$FFF1]                               ; $40FC: $F0 $F1
    rst  $38                                      ; $40FE: $FF
    rst  $38                                      ; $40FF: $FF
    nop                                           ; $4100: $00
    jp   c, $FF18                                 ; $4101: $DA $18 $FF

    add  d                                        ; $4104: $82
    rst  $10                                      ; $4105: $D7
    sbc  $04                                      ; $4106: $DE $04
    rst  $38                                      ; $4108: $FF
    add  d                                        ; $4109: $82
    call c, $18D9                                 ; $410A: $DC $D9 $18
    rst  $38                                      ; $410D: $FF
    adc  b                                        ; $410E: $88
    ret  c                                        ; $410F: $D8

    DB   $FC                                      ; $4110: $FC
    DB   $FD                                      ; $4111: $FD
    cp   $0B                                      ; $4112: $FE $0B
    inc  c                                        ; $4114: $0C
    dec  c                                        ; $4115: $0D
    jp   c, $FF18                                 ; $4116: $DA $18 $FF

    adc  b                                        ; $4119: $88
    rst  $10                                      ; $411A: $D7
    DB   $DD                                      ; $411B: $DD
    rst  $38                                      ; $411C: $FF
    rst  $38                                      ; $411D: $FF
    ldh  a, [c]                                   ; $411E: $F2
    di                                            ; $411F: $F3
    DB   $F4                                      ; $4120: $F4
    reti                                          ; $4121: $D9


    jr   @+$01                                    ; $4122: $18 $FF

    add  d                                        ; $4124: $82
    ret  c                                        ; $4125: $D8

    sbc  $04                                      ; $4126: $DE $04
    rst  $38                                      ; $4128: $FF
    add  d                                        ; $4129: $82
    call c, $12DA                                 ; $412A: $DC $DA $12
    rst  $38                                      ; $412D: $FF
    nop                                           ; $412E: $00
    adc  b                                        ; $412F: $88
    jp   c, $CDCC                                 ; $4130: $DA $CC $CD

    ld   c, $0F                                   ; $4133: $0E $0F
    rst  $18                                      ; $4135: $DF
    rst  $18                                      ; $4136: $DF
    DB   $DD                                      ; $4137: $DD
    jr   @+$01                                    ; $4138: $18 $FF

    add  c                                        ; $413A: $81
    ret  c                                        ; $413B: $D8

    dec  b                                        ; $413C: $05
    rst  $18                                      ; $413D: $DF
    add  d                                        ; $413E: $82
    nop                                           ; $413F: $00
    DB   $DB                                      ; $4140: $DB
    jr   @+$01                                    ; $4141: $18 $FF

    add  h                                        ; $4143: $84
    reti                                          ; $4144: $D9


    DB   $ED                                      ; $4145: $ED
    ld   c, $0F                                   ; $4146: $0E $0F
    inc  bc                                       ; $4148: $03
    rst  $18                                      ; $4149: $DF
    add  c                                        ; $414A: $81
    call c, $FF18                                 ; $414B: $DC $18 $FF
    add  c                                        ; $414E: $81
    jp   c, $DF05                                 ; $414F: $DA $05 $DF

    add  d                                        ; $4152: $82
    nop                                           ; $4153: $00
    DB   $DD                                      ; $4154: $DD
    jr   @+$01                                    ; $4155: $18 $FF

    adc  b                                        ; $4157: $88
    call nc, $D6D5                                ; $4158: $D4 $D5 $D6
    push de                                       ; $415B: $D5
    sub  $D5                                      ; $415C: $D6 $D5
    sub  $D7                                      ; $415E: $D6 $D7
    ld   a, a                                     ; $4160: $7F
    rst  $38                                      ; $4161: $FF
    add  hl, de                                   ; $4162: $19
    rst  $38                                      ; $4163: $FF
    adc  b                                        ; $4164: $88
    ret  nc                                       ; $4165: $D0

    pop  de                                       ; $4166: $D1
    jp   nc, $D2D1                                ; $4167: $D2 $D1 $D2

    pop  de                                       ; $416A: $D1
    jp   nc, $18D3                                ; $416B: $D2 $D3 $18

    rst  $38                                      ; $416E: $FF
    add  e                                        ; $416F: $83
    ret  c                                        ; $4170: $D8

    rst  $18                                      ; $4171: $DF
    rst  $08                                      ; $4172: $CF
    inc  b                                        ; $4173: $04
    rst  $18                                      ; $4174: $DF
    add  c                                        ; $4175: $81
    DB   $DB                                      ; $4176: $DB
    jr   @+$01                                    ; $4177: $18 $FF

    adc  b                                        ; $4179: $88
    reti                                          ; $417A: $D9


    inc  de                                       ; $417B: $13
    rst  $18                                      ; $417C: $DF
    nop                                           ; $417D: $00
    inc  d                                        ; $417E: $14
    nop                                           ; $417F: $00
    nop                                           ; $4180: $00
    call c, $FF18                                 ; $4181: $DC $18 $FF
    add  h                                        ; $4184: $84
    jp   c, $DFDF                                 ; $4185: $DA $DF $DF

    sbc  $03                                      ; $4188: $DE $03
    rst  $18                                      ; $418A: $DF
    add  c                                        ; $418B: $81
    DB   $DD                                      ; $418C: $DD
    jr   @+$01                                    ; $418D: $18 $FF

    adc  b                                        ; $418F: $88
    ret  c                                        ; $4190: $D8

    DB   $ED                                      ; $4191: $ED
    ldh  a, [$FFF1]                               ; $4192: $F0 $F1
    rst  $18                                      ; $4194: $DF
    rst  $18                                      ; $4195: $DF
    nop                                           ; $4196: $00
    DB   $DB                                      ; $4197: $DB
    jr   @+$01                                    ; $4198: $18 $FF

    add  c                                        ; $419A: $81
    reti                                          ; $419B: $D9


    ld   b, $DF                                   ; $419C: $06 $DF
    add  c                                        ; $419E: $81
    call c, $FF18                                 ; $419F: $DC $18 $FF
    adc  b                                        ; $41A2: $88
    jp   c, $FDFC                                 ; $41A3: $DA $FC $FD

    cp   $0B                                      ; $41A6: $FE $0B
    inc  c                                        ; $41A8: $0C
    dec  c                                        ; $41A9: $0D
    DB   $DD                                      ; $41AA: $DD
    jr   @+$01                                    ; $41AB: $18 $FF

    adc  b                                        ; $41AD: $88
    ret  c                                        ; $41AE: $D8

    ldh  [$FFE1], a                               ; $41AF: $E0 $E1
    rst  $18                                      ; $41B1: $DF
    ldh  a, [c]                                   ; $41B2: $F2
    di                                            ; $41B3: $F3
    DB   $F4                                      ; $41B4: $F4
    DB   $DB                                      ; $41B5: $DB
    jr   @+$01                                    ; $41B6: $18 $FF

    adc  b                                        ; $41B8: $88
    reti                                          ; $41B9: $D9


    ldh  [c], a                                   ; $41BA: $E2
    DB   $E3                                      ; $41BB: $E3
    rst  $18                                      ; $41BC: $DF
    rst  $18                                      ; $41BD: $DF
    sbc  $DF                                      ; $41BE: $DE $DF
    call c, $FF12                                 ; $41C0: $DC $12 $FF
    nop                                           ; $41C3: $00

    DB   $88, $D9, $CC, $CE, $0E, $0F, $DA, $DB, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF
    DB   $E0, $DF, $00, $E1, $18, $FF, $88, $D4, $ED, $0E, $0F, $D6, $D5, $D6, $D7, $18
    DB   $FF, $88, $D9, $DA, $DB, $DA, $DB, $DA, $00, $DC, $18, $FF, $88, $E3, $E4, $E5
    DB   $E4, $E5, $E4, $E5, $E6, $7F, $FF, $19, $FF, $88, $CF, $D0, $D1, $D0, $D1, $D0
    DB   $D1, $D3, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6, $D7, $18, $FF, $88
    DB   $D9, $13, $DB, $00, $14, $00, $00, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF, $E0
    DB   $DF, $E0, $E1, $18, $FF, $88, $D4, $ED, $F0, $F1, $D5, $D6, $00, $D7, $18, $FF
    DB   $88, $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $18, $FF, $88, $DE, $FC, $FD, $FE
    DB   $0B, $0C, $0D, $E1, $18, $FF, $88, $D4, $D5, $D6, $D5, $F2, $F3, $F4, $D7, $18
    DB   $FF, $88, $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $12, $FF, $00

    adc  b                                        ; $4261: $88
    reti                                          ; $4262: $D9


    call z, Call_000_0ECE                         ; $4263: $CC $CE $0E
    rrca                                          ; $4266: $0F
    jp   c, $DCDB                                 ; $4267: $DA $DB $DC

    jr   @+$01                                    ; $426A: $18 $FF

    adc  b                                        ; $426C: $88
    sbc  $DF                                      ; $426D: $DE $DF
    ldh  [$FFDF], a                               ; $426F: $E0 $DF
    ldh  [$FFDF], a                               ; $4271: $E0 $DF
    nop                                           ; $4273: $00
    pop  hl                                       ; $4274: $E1
    jr   @+$01                                    ; $4275: $18 $FF

    adc  b                                        ; $4277: $88
    call nc, $0EED                                ; $4278: $D4 $ED $0E
    rrca                                          ; $427B: $0F
    sub  $D5                                      ; $427C: $D6 $D5
    sub  $D7                                      ; $427E: $D6 $D7
    jr   @+$01                                    ; $4280: $18 $FF

    adc  b                                        ; $4282: $88
    reti                                          ; $4283: $D9


    jp   c, $DADB                                 ; $4284: $DA $DB $DA

    DB   $DB                                      ; $4287: $DB
    jp   c, $DC00                                 ; $4288: $DA $00 $DC

    jr   @+$01                                    ; $428B: $18 $FF

    adc  b                                        ; $428D: $88
    DB   $E3                                      ; $428E: $E3
    DB   $E4                                      ; $428F: $E4
    push hl                                       ; $4290: $E5
    DB   $E4                                      ; $4291: $E4
    push hl                                       ; $4292: $E5
    DB   $E4                                      ; $4293: $E4
    push hl                                       ; $4294: $E5
    and  $7F                                      ; $4295: $E6 $7F
    rst  $38                                      ; $4297: $FF
    add  hl, de                                   ; $4298: $19
    rst  $38                                      ; $4299: $FF
    adc  b                                        ; $429A: $88
    rst  $08                                      ; $429B: $CF
    ret  nc                                       ; $429C: $D0

    pop  de                                       ; $429D: $D1
    jp   nc, $D1D0                                ; $429E: $D2 $D0 $D1

    jp   nc, $18D3                                ; $42A1: $D2 $D3 $18

    rst  $38                                      ; $42A4: $FF
    adc  b                                        ; $42A5: $88
    call nc, $D6D5                                ; $42A6: $D4 $D5 $D6
    push de                                       ; $42A9: $D5
    sub  $D5                                      ; $42AA: $D6 $D5
    sub  $D7                                      ; $42AC: $D6 $D7
    jr   @+$01                                    ; $42AE: $18 $FF

    adc  b                                        ; $42B0: $88
    reti                                          ; $42B1: $D9


    inc  de                                       ; $42B2: $13
    DB   $DB                                      ; $42B3: $DB
    nop                                           ; $42B4: $00
    inc  d                                        ; $42B5: $14
    nop                                           ; $42B6: $00
    nop                                           ; $42B7: $00
    call c, $FF18                                 ; $42B8: $DC $18 $FF
    adc  b                                        ; $42BB: $88
    sbc  $DF                                      ; $42BC: $DE $DF
    ldh  [$FFDF], a                               ; $42BE: $E0 $DF
    ldh  [$FFDF], a                               ; $42C0: $E0 $DF
    ldh  [$FFE1], a                               ; $42C2: $E0 $E1
    jr   @+$01                                    ; $42C4: $18 $FF

    adc  b                                        ; $42C6: $88
    call nc, $F0ED                                ; $42C7: $D4 $ED $F0
    pop  af                                       ; $42CA: $F1
    push de                                       ; $42CB: $D5
    sub  $00                                      ; $42CC: $D6 $00
    rst  $10                                      ; $42CE: $D7
    jr   @+$01                                    ; $42CF: $18 $FF

    adc  b                                        ; $42D1: $88
    reti                                          ; $42D2: $D9


    jp   c, $DADB                                 ; $42D3: $DA $DB $DA

    DB   $DB                                      ; $42D6: $DB
    jp   c, $DCDB                                 ; $42D7: $DA $DB $DC

    jr   @+$01                                    ; $42DA: $18 $FF

    adc  b                                        ; $42DC: $88
    sbc  $FC                                      ; $42DD: $DE $FC
    DB   $FD                                      ; $42DF: $FD
    cp   $0B                                      ; $42E0: $FE $0B
    inc  c                                        ; $42E2: $0C
    dec  c                                        ; $42E3: $0D
    pop  hl                                       ; $42E4: $E1
    jr   @+$01                                    ; $42E5: $18 $FF

    adc  b                                        ; $42E7: $88
    call nc, $D6D5                                ; $42E8: $D4 $D5 $D6
    push de                                       ; $42EB: $D5
    ldh  a, [c]                                   ; $42EC: $F2
    di                                            ; $42ED: $F3
    DB   $F4                                      ; $42EE: $F4
    rst  $10                                      ; $42EF: $D7
    jr   @+$01                                    ; $42F0: $18 $FF

    adc  b                                        ; $42F2: $88
    reti                                          ; $42F3: $D9


    jp   c, $DADB                                 ; $42F4: $DA $DB $DA

    DB   $DB                                      ; $42F7: $DB
    jp   c, $DCDB                                 ; $42F8: $DA $DB $DC

    ld   [de], a                                  ; $42FB: $12
    rst  $38                                      ; $42FC: $FF
    nop                                           ; $42FD: $00

; RLE, unpacks to $023A bytes -> $9C00
Tilemap_10_42FE::
    INCBIN "gfx/rle/tilemap_10_42FE.rle"
    end_asset_slot Tilemap_10_42FE, $0097


    DB   $88, $D8, $DA, $DD, $DF, $DF, $E0, $DF, $DB, $18, $FF, $84, $D9, $ED, $EE, $EF
    DB   $03, $DF, $81, $DC, $18, $FF, $88, $D8, $DF, $01, $10, $00, $01, $DF, $DB, $18
    DB   $FF, $88, $D9, $DE, $CF, $DF, $DA, $DD, $DF, $DC, $18, $FF, $88, $D4, $D5, $D6
    DB   $D5, $D6, $D5, $D6, $D7, $7F, $FF, $19, $FF, $88, $D0, $D1, $D2, $D1, $D2, $D1
    DB   $D2, $D3, $18, $FF, $81, $D8, $03, $DF, $84, $CF, $DA, $DD, $DB, $18, $FF, $88
    DB   $D9, $15, $16, $17, $18, $18, $19, $DC, $18, $FF, $88, $D8, $DF, $DF, $1E, $FF
    DB   $FF, $1F, $DB, $18, $FF, $88, $D9, $DA, $DD, $1E, $FF, $FF, $1F, $DC, $18, $FF
    DB   $88, $D8, $DF, $DF, $1A, $1B, $1C, $1D, $DB, $18, $FF, $84, $D9, $13, $DE, $CF
    DB   $03, $DF, $81, $DC, $18, $FF, $88, $D8, $DF, $DF, $00, $14, $00, $00, $DB, $18
    DB   $FF, $88, $D9, $DF, $DA, $DD, $DF, $CF, $DF, $DC, $12, $FF, $00, $81, $D7, $05
    DB   $FF, $82, $DC, $D9, $18, $FF, $88, $D8, $ED, $EE, $EF, $FF, $FF, $DB, $DA, $18
    DB   $FF, $88, $D7, $DD, $02, $10, $00, $01, $DC, $D9, $18, $FF, $88, $D8, $DE, $DF
    DB   $E0, $FF, $DF, $E0, $DA, $18, $FF, $88, $D3, $D4, $D5, $D4, $D5, $D4, $D5, $D6
    DB   $7F, $FF, $19, $FF, $88, $CF, $D0, $D1, $D0, $D1, $D0, $D1, $E3, $18, $FF, $88
    DB   $D7, $FF, $E1, $E2, $E1, $E2, $FF, $D9, $18, $FF, $88, $D8, $15, $16, $17, $18
    DB   $18, $19, $DA, $18, $FF, $88, $D7, $DE, $FF, $1E, $FF, $FF, $1F, $D9, $18, $FF
    DB   $88, $D8, $DD, $FF, $1E, $FF, $FF, $1F, $DA, $18, $FF, $88, $D7, $DE, $FF, $1A
    DB   $1B, $1C, $1D, $D9, $18, $FF, $82, $D8, $13, $04, $FF, $82, $DB, $DA, $18, $FF
    DB   $88, $D7, $DE, $FF, $00, $14, $00, $00, $D9, $18, $FF, $82, $D8, $DD, $04, $FF
    DB   $82, $DB, $DA, $12, $FF, $00, $81, $DA, $04, $DF, $83, $DE, $DF, $DD, $18, $FF
    DB   $84, $D8, $ED, $EE, $EF, $03, $DF, $81, $DB, $18, $FF, $88, $D9, $DF, $03, $10
    DB   $00, $01, $DF, $DC, $18, $FF, $83, $DA, $DF, $CF, $04, $DF, $81, $DD, $18, $FF
    DB   $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6, $D7, $7F, $FF, $19, $FF, $88, $D0, $D1
    DB   $D2, $D1, $D2, $D1, $D2, $D3, $18, $FF, $81, $D8, $03, $DF, $84, $CF, $DF, $DF
    DB   $DB, $18, $FF, $88, $D9, $15, $16, $17, $18, $18, $19, $DC, $18, $FF, $88, $DA
    DB   $DF, $DF, $1E, $FF, $FF, $1F, $DD, $18, $FF, $88, $D8, $E0, $E1, $1E, $FF, $FF
    DB   $1F, $DB, $18, $FF, $88, $D9, $E2, $E3, $1A, $1B, $1C, $1D, $DC, $18, $FF, $83
    DB   $DA, $13, $DE, $04, $DF, $81, $DD, $18, $FF, $88, $D8, $DF, $DF, $00, $14, $00
    DB   $00, $DB, $18, $FF, $81, $D9, $04, $DF, $83, $CF, $DF, $DC, $12, $FF, $00

    adc  b                                        ; $4564: $88
    rst  $08                                      ; $4565: $CF
    pop  de                                       ; $4566: $D1
    rst  $38                                      ; $4567: $FF
    rst  $38                                      ; $4568: $FF
    DB   $DD                                      ; $4569: $DD
    rst  $38                                      ; $456A: $FF
    push de                                       ; $456B: $D5
    DB   $D3                                      ; $456C: $D3
    jr   @+$01                                    ; $456D: $18 $FF

    adc  b                                        ; $456F: $88
    ret  nc                                       ; $4570: $D0

    DB   $ED                                      ; $4571: $ED
    xor  $EF                                      ; $4572: $EE $EF
    rst  $38                                      ; $4574: $FF
    rst  $38                                      ; $4575: $FF
    sub  $D4                                      ; $4576: $D6 $D4
    jr   @+$01                                    ; $4578: $18 $FF

    adc  b                                        ; $457A: $88
    rst  $08                                      ; $457B: $CF
    pop  de                                       ; $457C: $D1
    ld   bc, $0010                                ; $457D: $01 $10 $00
    ld   bc, $D3D5                                ; $4580: $01 $D5 $D3
    jr   @+$01                                    ; $4583: $18 $FF

    adc  b                                        ; $4585: $88
    ret  nc                                       ; $4586: $D0

    jp   nc, $DDFF                                ; $4587: $D2 $FF $DD

    rst  $38                                      ; $458A: $FF
    DB   $DD                                      ; $458B: $DD
    sub  $D4                                      ; $458C: $D6 $D4
    jr   @+$01                                    ; $458E: $18 $FF

    adc  b                                        ; $4590: $88
    ret  c                                        ; $4591: $D8

    sbc  $DF                                      ; $4592: $DE $DF
    sbc  $DF                                      ; $4594: $DE $DF
    sbc  $DF                                      ; $4596: $DE $DF
    reti                                          ; $4598: $D9


    ld   a, a                                     ; $4599: $7F
    rst  $38                                      ; $459A: $FF
    add  hl, de                                   ; $459B: $19
    rst  $38                                      ; $459C: $FF
    adc  b                                        ; $459D: $88
    rst  $10                                      ; $459E: $D7
    DB   $DB                                      ; $459F: $DB
    call c, $DCDB                                 ; $45A0: $DC $DB $DC
    DB   $DB                                      ; $45A3: $DB
    call c, Call_000_18DA                         ; $45A4: $DC $DA $18
    rst  $38                                      ; $45A7: $FF
    adc  b                                        ; $45A8: $88
    ret  nc                                       ; $45A9: $D0

    jp   nc, $FFDD                                ; $45AA: $D2 $DD $FF

    DB   $DD                                      ; $45AD: $DD
    rst  $38                                      ; $45AE: $FF
    sub  $D4                                      ; $45AF: $D6 $D4
    jr   @+$01                                    ; $45B1: $18 $FF

    adc  b                                        ; $45B3: $88
    rst  $08                                      ; $45B4: $CF
    dec  d                                        ; $45B5: $15
    ld   d, $17                                   ; $45B6: $16 $17
    jr   jr_010_45D2                              ; $45B8: $18 $18

    add  hl, de                                   ; $45BA: $19
    DB   $D3                                      ; $45BB: $D3
    jr   @+$01                                    ; $45BC: $18 $FF

    adc  b                                        ; $45BE: $88
    ret  nc                                       ; $45BF: $D0

    jp   nc, Jump_000_1EFF                        ; $45C0: $D2 $FF $1E

    rst  $38                                      ; $45C3: $FF
    rst  $38                                      ; $45C4: $FF
    rra                                           ; $45C5: $1F
    call nc, $FF18                                ; $45C6: $D4 $18 $FF
    adc  b                                        ; $45C9: $88
    rst  $08                                      ; $45CA: $CF
    pop  de                                       ; $45CB: $D1
    rst  $38                                      ; $45CC: $FF
    ld   e, $FF                                   ; $45CD: $1E $FF
    rst  $38                                      ; $45CF: $FF
    rra                                           ; $45D0: $1F
    DB   $D3                                      ; $45D1: $D3

jr_010_45D2:
    jr   @+$01                                    ; $45D2: $18 $FF

    adc  b                                        ; $45D4: $88
    ret  nc                                       ; $45D5: $D0

    jp   nc, Jump_000_1AFF                        ; $45D6: $D2 $FF $1A

    dec  de                                       ; $45D9: $1B
    inc  e                                        ; $45DA: $1C
    dec  e                                        ; $45DB: $1D
    call nc, $FF18                                ; $45DC: $D4 $18 $FF
    adc  b                                        ; $45DF: $88
    rst  $08                                      ; $45E0: $CF
    inc  de                                       ; $45E1: $13
    rst  $38                                      ; $45E2: $FF
    DB   $DD                                      ; $45E3: $DD
    rst  $38                                      ; $45E4: $FF
    rst  $38                                      ; $45E5: $FF
    DB   $DD                                      ; $45E6: $DD
    DB   $D3                                      ; $45E7: $D3
    jr   @+$01                                    ; $45E8: $18 $FF

    adc  b                                        ; $45EA: $88
    ret  nc                                       ; $45EB: $D0

    rst  $38                                      ; $45EC: $FF
    rst  $38                                      ; $45ED: $FF
    nop                                           ; $45EE: $00
    inc  d                                        ; $45EF: $14
    nop                                           ; $45F0: $00
    nop                                           ; $45F1: $00
    call nc, $FF18                                ; $45F2: $D4 $18 $FF
    adc  b                                        ; $45F5: $88
    rst  $08                                      ; $45F6: $CF
    rst  $38                                      ; $45F7: $FF
    DB   $DD                                      ; $45F8: $DD
    rst  $38                                      ; $45F9: $FF
    DB   $DD                                      ; $45FA: $DD
    rst  $38                                      ; $45FB: $FF
    DB   $DD                                      ; $45FC: $DD
    DB   $D3                                      ; $45FD: $D3
    ld   [de], a                                  ; $45FE: $12
    rst  $38                                      ; $45FF: $FF
    nop                                           ; $4600: $00
    adc  b                                        ; $4601: $88
    reti                                          ; $4602: $D9


    jp   c, $DADB                                 ; $4603: $DA $DB $DA

    DB   $DB                                      ; $4606: $DB
    jp   c, $DCDB                                 ; $4607: $DA $DB $DC

    jr   @+$01                                    ; $460A: $18 $FF

    adc  b                                        ; $460C: $88
    sbc  $ED                                      ; $460D: $DE $ED
    xor  $EF                                      ; $460F: $EE $EF
    ldh  [$FFDF], a                               ; $4611: $E0 $DF
    ldh  [$FFE1], a                               ; $4613: $E0 $E1
    jr   @+$01                                    ; $4615: $18 $FF

    adc  b                                        ; $4617: $88
    call nc, $04D5                                ; $4618: $D4 $D5 $04
    stop                                          ; $461B: $10 $00
    ld   bc, $D7D6                                ; $461D: $01 $D6 $D7
    jr   @+$01                                    ; $4620: $18 $FF

    adc  b                                        ; $4622: $88
    reti                                          ; $4623: $D9


    jp   c, $DADB                                 ; $4624: $DA $DB $DA

    DB   $DB                                      ; $4627: $DB
    jp   c, $DCDB                                 ; $4628: $DA $DB $DC

    jr   @+$01                                    ; $462B: $18 $FF

    adc  b                                        ; $462D: $88
    DB   $E3                                      ; $462E: $E3
    DB   $E4                                      ; $462F: $E4
    push hl                                       ; $4630: $E5
    DB   $E4                                      ; $4631: $E4
    push hl                                       ; $4632: $E5
    DB   $E4                                      ; $4633: $E4
    push hl                                       ; $4634: $E5
    and  $7F                                      ; $4635: $E6 $7F
    rst  $38                                      ; $4637: $FF
    add  hl, de                                   ; $4638: $19
    rst  $38                                      ; $4639: $FF
    adc  b                                        ; $463A: $88
    rst  $08                                      ; $463B: $CF
    ret  nc                                       ; $463C: $D0

    pop  de                                       ; $463D: $D1
    ret  nc                                       ; $463E: $D0

    pop  de                                       ; $463F: $D1
    ret  nc                                       ; $4640: $D0

    pop  de                                       ; $4641: $D1
    DB   $D3                                      ; $4642: $D3
    jr   @+$01                                    ; $4643: $18 $FF

    adc  b                                        ; $4645: $88
    call nc, $D6D5                                ; $4646: $D4 $D5 $D6
    push de                                       ; $4649: $D5
    sub  $D5                                      ; $464A: $D6 $D5
    sub  $D7                                      ; $464C: $D6 $D7
    jr   @+$01                                    ; $464E: $18 $FF

    adc  b                                        ; $4650: $88
    reti                                          ; $4651: $D9


    dec  d                                        ; $4652: $15
    ld   d, $17                                   ; $4653: $16 $17
    jr   jr_010_466F                              ; $4655: $18 $18

    add  hl, de                                   ; $4657: $19
    call c, $FF18                                 ; $4658: $DC $18 $FF
    adc  b                                        ; $465B: $88
    sbc  $DF                                      ; $465C: $DE $DF
    ldh  [rNR34], a                               ; $465E: $E0 $1E
    rst  $38                                      ; $4660: $FF
    rst  $38                                      ; $4661: $FF
    rra                                           ; $4662: $1F
    pop  hl                                       ; $4663: $E1
    jr   @+$01                                    ; $4664: $18 $FF

    adc  b                                        ; $4666: $88
    call nc, $D6D5                                ; $4667: $D4 $D5 $D6
    ld   e, $FF                                   ; $466A: $1E $FF
    rst  $38                                      ; $466C: $FF
    rra                                           ; $466D: $1F
    rst  $10                                      ; $466E: $D7

jr_010_466F:
    jr   @+$01                                    ; $466F: $18 $FF

    adc  b                                        ; $4671: $88
    reti                                          ; $4672: $D9


    jp   c, Jump_000_1ADB                         ; $4673: $DA $DB $1A

    dec  de                                       ; $4676: $1B
    inc  e                                        ; $4677: $1C
    dec  e                                        ; $4678: $1D
    call c, $FF18                                 ; $4679: $DC $18 $FF
    adc  b                                        ; $467C: $88
    sbc  $13                                      ; $467D: $DE $13
    ldh  [$FFDF], a                               ; $467F: $E0 $DF
    ldh  [$FFDF], a                               ; $4681: $E0 $DF
    ldh  [$FFE1], a                               ; $4683: $E0 $E1
    jr   @+$01                                    ; $4685: $18 $FF

    adc  b                                        ; $4687: $88
    call nc, $D6DA                                ; $4688: $D4 $DA $D6
    nop                                           ; $468B: $00
    inc  d                                        ; $468C: $14
    nop                                           ; $468D: $00
    nop                                           ; $468E: $00
    rst  $10                                      ; $468F: $D7
    jr   @+$01                                    ; $4690: $18 $FF

    adc  b                                        ; $4692: $88
    reti                                          ; $4693: $D9


    jp   c, $DADB                                 ; $4694: $DA $DB $DA

    DB   $DB                                      ; $4697: $DB
    jp   c, $DCDB                                 ; $4698: $DA $DB $DC

    ld   [de], a                                  ; $469B: $12
    rst  $38                                      ; $469C: $FF
    nop                                           ; $469D: $00
    adc  b                                        ; $469E: $88
    reti                                          ; $469F: $D9


    jp   c, $DADB                                 ; $46A0: $DA $DB $DA

    DB   $DB                                      ; $46A3: $DB
    jp   c, $DCDB                                 ; $46A4: $DA $DB $DC

    jr   @+$01                                    ; $46A7: $18 $FF

    adc  b                                        ; $46A9: $88
    sbc  $ED                                      ; $46AA: $DE $ED
    xor  $EF                                      ; $46AC: $EE $EF
    ldh  [$FFDF], a                               ; $46AE: $E0 $DF
    ldh  [$FFE1], a                               ; $46B0: $E0 $E1
    jr   @+$01                                    ; $46B2: $18 $FF

    adc  b                                        ; $46B4: $88
    call nc, Call_000_05D5                        ; $46B5: $D4 $D5 $05
    stop                                          ; $46B8: $10 $00
    ld   bc, $D7D6                                ; $46BA: $01 $D6 $D7
    jr   @+$01                                    ; $46BD: $18 $FF

    adc  b                                        ; $46BF: $88
    reti                                          ; $46C0: $D9


    jp   c, $DADB                                 ; $46C1: $DA $DB $DA

    DB   $DB                                      ; $46C4: $DB
    jp   c, $DCDB                                 ; $46C5: $DA $DB $DC

    jr   @+$01                                    ; $46C8: $18 $FF

    adc  b                                        ; $46CA: $88
    DB   $E3                                      ; $46CB: $E3
    DB   $E4                                      ; $46CC: $E4
    push hl                                       ; $46CD: $E5
    DB   $E4                                      ; $46CE: $E4
    push hl                                       ; $46CF: $E5
    DB   $E4                                      ; $46D0: $E4
    push hl                                       ; $46D1: $E5
    and  $7F                                      ; $46D2: $E6 $7F
    rst  $38                                      ; $46D4: $FF
    add  hl, de                                   ; $46D5: $19
    rst  $38                                      ; $46D6: $FF
    adc  b                                        ; $46D7: $88
    rst  $08                                      ; $46D8: $CF
    ret  nc                                       ; $46D9: $D0

    pop  de                                       ; $46DA: $D1
    jp   nc, $D1D0                                ; $46DB: $D2 $D0 $D1

    jp   nc, $18D3                                ; $46DE: $D2 $D3 $18

    rst  $38                                      ; $46E1: $FF
    adc  b                                        ; $46E2: $88
    call nc, $D6D5                                ; $46E3: $D4 $D5 $D6
    push de                                       ; $46E6: $D5
    sub  $D5                                      ; $46E7: $D6 $D5
    sub  $D7                                      ; $46E9: $D6 $D7
    jr   @+$01                                    ; $46EB: $18 $FF

    adc  b                                        ; $46ED: $88
    reti                                          ; $46EE: $D9


    dec  d                                        ; $46EF: $15
    ld   d, $17                                   ; $46F0: $16 $17
    jr   jr_010_470C                              ; $46F2: $18 $18

    add  hl, de                                   ; $46F4: $19
    call c, $FF18                                 ; $46F5: $DC $18 $FF
    adc  b                                        ; $46F8: $88
    sbc  $DF                                      ; $46F9: $DE $DF
    ldh  [rNR34], a                               ; $46FB: $E0 $1E
    rst  $38                                      ; $46FD: $FF
    rst  $38                                      ; $46FE: $FF
    rra                                           ; $46FF: $1F
    pop  hl                                       ; $4700: $E1
    jr   @+$01                                    ; $4701: $18 $FF

    adc  b                                        ; $4703: $88
    call nc, $D6D5                                ; $4704: $D4 $D5 $D6
    ld   e, $FF                                   ; $4707: $1E $FF
    rst  $38                                      ; $4709: $FF
    rra                                           ; $470A: $1F
    rst  $10                                      ; $470B: $D7

jr_010_470C:
    jr   @+$01                                    ; $470C: $18 $FF

    adc  b                                        ; $470E: $88
    reti                                          ; $470F: $D9


    jp   c, Jump_000_1ADB                         ; $4710: $DA $DB $1A

    dec  de                                       ; $4713: $1B
    inc  e                                        ; $4714: $1C
    dec  e                                        ; $4715: $1D
    call c, $FF18                                 ; $4716: $DC $18 $FF
    adc  b                                        ; $4719: $88
    sbc  $13                                      ; $471A: $DE $13
    ldh  [$FFDF], a                               ; $471C: $E0 $DF
    ldh  [$FFDF], a                               ; $471E: $E0 $DF
    ldh  [$FFE1], a                               ; $4720: $E0 $E1
    jr   @+$01                                    ; $4722: $18 $FF

    adc  b                                        ; $4724: $88
    call nc, $D6D5                                ; $4725: $D4 $D5 $D6
    nop                                           ; $4728: $00
    inc  d                                        ; $4729: $14
    nop                                           ; $472A: $00
    nop                                           ; $472B: $00
    rst  $10                                      ; $472C: $D7
    jr   @+$01                                    ; $472D: $18 $FF

    adc  b                                        ; $472F: $88
    reti                                          ; $4730: $D9


    jp   c, $DADB                                 ; $4731: $DA $DB $DA

    DB   $DB                                      ; $4734: $DB
    jp   c, $DCDB                                 ; $4735: $DA $DB $DC

    ld   [de], a                                  ; $4738: $12
    rst  $38                                      ; $4739: $FF
    nop                                           ; $473A: $00
    adc  b                                        ; $473B: $88
    reti                                          ; $473C: $D9


    jp   c, $DADB                                 ; $473D: $DA $DB $DA

    DB   $DB                                      ; $4740: $DB
    jp   c, $DCDB                                 ; $4741: $DA $DB $DC

    jr   @+$01                                    ; $4744: $18 $FF

    adc  b                                        ; $4746: $88
    sbc  $ED                                      ; $4747: $DE $ED
    xor  $EF                                      ; $4749: $EE $EF
    ldh  [$FFDF], a                               ; $474B: $E0 $DF
    ldh  [$FFE1], a                               ; $474D: $E0 $E1
    jr   @+$01                                    ; $474F: $18 $FF

    adc  b                                        ; $4751: $88
    call nc, Call_000_02D5                        ; $4752: $D4 $D5 $02
    stop                                          ; $4755: $10 $00
    ld   bc, $D7D6                                ; $4757: $01 $D6 $D7
    jr   @+$01                                    ; $475A: $18 $FF

    adc  b                                        ; $475C: $88
    reti                                          ; $475D: $D9


    jp   c, $DADB                                 ; $475E: $DA $DB $DA

    DB   $DB                                      ; $4761: $DB
    jp   c, $DCDB                                 ; $4762: $DA $DB $DC

    jr   @+$01                                    ; $4765: $18 $FF

    adc  b                                        ; $4767: $88
    DB   $E3                                      ; $4768: $E3
    DB   $E4                                      ; $4769: $E4
    push hl                                       ; $476A: $E5
    DB   $E4                                      ; $476B: $E4
    push hl                                       ; $476C: $E5
    DB   $E4                                      ; $476D: $E4
    push hl                                       ; $476E: $E5
    and  $7F                                      ; $476F: $E6 $7F
    rst  $38                                      ; $4771: $FF
    add  hl, de                                   ; $4772: $19
    rst  $38                                      ; $4773: $FF
    adc  b                                        ; $4774: $88
    rst  $08                                      ; $4775: $CF
    ret  nc                                       ; $4776: $D0

    pop  de                                       ; $4777: $D1
    jp   nc, $D1D0                                ; $4778: $D2 $D0 $D1

    jp   nc, $18D3                                ; $477B: $D2 $D3 $18

    rst  $38                                      ; $477E: $FF
    adc  b                                        ; $477F: $88
    call nc, $D6D5                                ; $4780: $D4 $D5 $D6
    push de                                       ; $4783: $D5
    sub  $D5                                      ; $4784: $D6 $D5
    sub  $D7                                      ; $4786: $D6 $D7
    jr   @+$01                                    ; $4788: $18 $FF

    adc  b                                        ; $478A: $88
    reti                                          ; $478B: $D9


    dec  d                                        ; $478C: $15
    ld   d, $17                                   ; $478D: $16 $17
    jr   jr_010_47A9                              ; $478F: $18 $18

    add  hl, de                                   ; $4791: $19
    call c, $FF18                                 ; $4792: $DC $18 $FF
    adc  b                                        ; $4795: $88
    sbc  $DF                                      ; $4796: $DE $DF
    ldh  [rNR34], a                               ; $4798: $E0 $1E
    rst  $38                                      ; $479A: $FF
    rst  $38                                      ; $479B: $FF
    rra                                           ; $479C: $1F
    pop  hl                                       ; $479D: $E1
    jr   @+$01                                    ; $479E: $18 $FF

    adc  b                                        ; $47A0: $88
    call nc, $D6D5                                ; $47A1: $D4 $D5 $D6
    ld   e, $FF                                   ; $47A4: $1E $FF
    rst  $38                                      ; $47A6: $FF
    rra                                           ; $47A7: $1F
    rst  $10                                      ; $47A8: $D7

jr_010_47A9:
    jr   @+$01                                    ; $47A9: $18 $FF

    adc  b                                        ; $47AB: $88
    reti                                          ; $47AC: $D9


    jp   c, Jump_000_1ADB                         ; $47AD: $DA $DB $1A

    dec  de                                       ; $47B0: $1B
    inc  e                                        ; $47B1: $1C
    dec  e                                        ; $47B2: $1D
    call c, $FF18                                 ; $47B3: $DC $18 $FF
    adc  b                                        ; $47B6: $88
    sbc  $13                                      ; $47B7: $DE $13
    ldh  [$FFDF], a                               ; $47B9: $E0 $DF
    ldh  [$FFDF], a                               ; $47BB: $E0 $DF
    ldh  [$FFE1], a                               ; $47BD: $E0 $E1
    jr   @+$01                                    ; $47BF: $18 $FF

    adc  b                                        ; $47C1: $88
    call nc, $D6DA                                ; $47C2: $D4 $DA $D6
    nop                                           ; $47C5: $00
    inc  d                                        ; $47C6: $14
    nop                                           ; $47C7: $00
    nop                                           ; $47C8: $00
    rst  $10                                      ; $47C9: $D7
    jr   @+$01                                    ; $47CA: $18 $FF

    adc  b                                        ; $47CC: $88
    reti                                          ; $47CD: $D9


    jp   c, $DADB                                 ; $47CE: $DA $DB $DA

    DB   $DB                                      ; $47D1: $DB
    jp   c, $DCDB                                 ; $47D2: $DA $DB $DC

    ld   [de], a                                  ; $47D5: $12
    rst  $38                                      ; $47D6: $FF
    nop                                           ; $47D7: $00
    add  c                                        ; $47D8: $81
    DB   $D3                                      ; $47D9: $D3
    inc  b                                        ; $47DA: $04
    rst  $38                                      ; $47DB: $FF
    add  e                                        ; $47DC: $83
    DB   $E4                                      ; $47DD: $E4
    rst  $38                                      ; $47DE: $FF
    sub  $18                                      ; $47DF: $D6 $18
    rst  $38                                      ; $47E1: $FF
    adc  b                                        ; $47E2: $88
    rst  $10                                      ; $47E3: $D7
    DB   $ED                                      ; $47E4: $ED
    xor  $EF                                      ; $47E5: $EE $EF
    rst  $38                                      ; $47E7: $FF
    rst  $38                                      ; $47E8: $FF
    DB   $E3                                      ; $47E9: $E3
    jp   c, $FF18                                 ; $47EA: $DA $18 $FF

    adc  b                                        ; $47ED: $88
    DB   $D3                                      ; $47EE: $D3
    rst  $38                                      ; $47EF: $FF
    ld   b, $10                                   ; $47F0: $06 $10
    nop                                           ; $47F2: $00
    ld   bc, $D6FF                                ; $47F3: $01 $FF $D6
    jr   @+$01                                    ; $47F6: $18 $FF

    add  e                                        ; $47F8: $83
    rst  $10                                      ; $47F9: $D7
    rst  $38                                      ; $47FA: $FF
    DB   $E3                                      ; $47FB: $E3
    inc  b                                        ; $47FC: $04
    rst  $38                                      ; $47FD: $FF
    add  c                                        ; $47FE: $81
    jp   c, $FF18                                 ; $47FF: $DA $18 $FF

    adc  b                                        ; $4802: $88
    DB   $DD                                      ; $4803: $DD
    sbc  $DF                                      ; $4804: $DE $DF
    sbc  $DF                                      ; $4806: $DE $DF
    sbc  $DF                                      ; $4808: $DE $DF
    ldh  [$FF7F], a                               ; $480A: $E0 $7F
    rst  $38                                      ; $480C: $FF
    add  hl, de                                   ; $480D: $19
    rst  $38                                      ; $480E: $FF
    adc  b                                        ; $480F: $88
    rst  $08                                      ; $4810: $CF
    ret  nc                                       ; $4811: $D0

    pop  de                                       ; $4812: $D1
    ret  nc                                       ; $4813: $D0

    pop  de                                       ; $4814: $D1
    ret  nc                                       ; $4815: $D0

    pop  de                                       ; $4816: $D1
    jp   nc, $FF18                                ; $4817: $D2 $18 $FF

    adc  b                                        ; $481A: $88
    DB   $D3                                      ; $481B: $D3
    call nc, $D4D5                                ; $481C: $D4 $D5 $D4
    push de                                       ; $481F: $D5
    call nc, $D6D5                                ; $4820: $D4 $D5 $D6
    jr   @+$01                                    ; $4823: $18 $FF

    adc  b                                        ; $4825: $88
    rst  $10                                      ; $4826: $D7
    dec  d                                        ; $4827: $15
    ld   d, $17                                   ; $4828: $16 $17
    jr   @+$1A                                    ; $482A: $18 $18

    add  hl, de                                   ; $482C: $19
    jp   c, $FF18                                 ; $482D: $DA $18 $FF

    adc  b                                        ; $4830: $88
    DB   $D3                                      ; $4831: $D3
    rst  $38                                      ; $4832: $FF
    rst  $38                                      ; $4833: $FF
    ld   e, $FF                                   ; $4834: $1E $FF
    rst  $38                                      ; $4836: $FF
    rra                                           ; $4837: $1F
    sub  $18                                      ; $4838: $D6 $18
    rst  $38                                      ; $483A: $FF
    adc  b                                        ; $483B: $88
    rst  $10                                      ; $483C: $D7
    DB   $E4                                      ; $483D: $E4
    rst  $38                                      ; $483E: $FF
    ld   e, $FF                                   ; $483F: $1E $FF
    rst  $38                                      ; $4841: $FF
    rra                                           ; $4842: $1F
    jp   c, $FF18                                 ; $4843: $DA $18 $FF

    adc  b                                        ; $4846: $88
    DB   $D3                                      ; $4847: $D3

Call_010_4848:
    rst  $38                                      ; $4848: $FF
    rst  $38                                      ; $4849: $FF
    ld   a, [de]                                  ; $484A: $1A
    dec  de                                       ; $484B: $1B
    inc  e                                        ; $484C: $1C
    dec  e                                        ; $484D: $1D
    sub  $18                                      ; $484E: $D6 $18
    rst  $38                                      ; $4850: $FF
    add  d                                        ; $4851: $82
    rst  $10                                      ; $4852: $D7
    inc  de                                       ; $4853: $13
    inc  bc                                       ; $4854: $03
    rst  $38                                      ; $4855: $FF
    add  e                                        ; $4856: $83
    DB   $E4                                      ; $4857: $E4
    rst  $38                                      ; $4858: $FF
    jp   c, $FF18                                 ; $4859: $DA $18 $FF

    adc  b                                        ; $485C: $88
    DB   $D3                                      ; $485D: $D3
    rst  $38                                      ; $485E: $FF
    rst  $38                                      ; $485F: $FF
    nop                                           ; $4860: $00
    inc  d                                        ; $4861: $14
    nop                                           ; $4862: $00
    nop                                           ; $4863: $00
    sub  $18                                      ; $4864: $D6 $18
    rst  $38                                      ; $4866: $FF
    add  h                                        ; $4867: $84
    rst  $10                                      ; $4868: $D7
    rst  $38                                      ; $4869: $FF
    rst  $38                                      ; $486A: $FF
    DB   $E3                                      ; $486B: $E3
    inc  bc                                       ; $486C: $03
    rst  $38                                      ; $486D: $FF
    add  c                                        ; $486E: $81
    jp   c, $FF12                                 ; $486F: $DA $12 $FF

    nop                                           ; $4872: $00
    add  c                                        ; $4873: $81
    push de                                       ; $4874: $D5
    ld   b, $D6                                   ; $4875: $06 $D6
    add  c                                        ; $4877: $81
    rst  $10                                      ; $4878: $D7
    jr   @+$01                                    ; $4879: $18 $FF

    add  h                                        ; $487B: $84
    jp   nc, $EEED                                ; $487C: $D2 $ED $EE

    rst  $28                                      ; $487F: $EF
    inc  bc                                       ; $4880: $03
    DB   $D3                                      ; $4881: $D3
    add  c                                        ; $4882: $81
    call nc, $FF18                                ; $4883: $D4 $18 $FF
    adc  b                                        ; $4886: $88
    push de                                       ; $4887: $D5
    sub  $03                                      ; $4888: $D6 $03
    stop                                          ; $488A: $10 $00
    ld   bc, $D7D6                                ; $488C: $01 $D6 $D7
    jr   @+$01                                    ; $488F: $18 $FF

    add  c                                        ; $4891: $81
    jp   nc, $D306                                ; $4892: $D2 $06 $D3

    add  c                                        ; $4895: $81
    call nc, $FF18                                ; $4896: $D4 $18 $FF
    add  c                                        ; $4899: $81
    ret  c                                        ; $489A: $D8

    ld   b, $D9                                   ; $489B: $06 $D9
    add  c                                        ; $489D: $81
    jp   c, $FF7F                                 ; $489E: $DA $7F $FF

    add  hl, de                                   ; $48A1: $19
    rst  $38                                      ; $48A2: $FF
    add  c                                        ; $48A3: $81
    rst  $08                                      ; $48A4: $CF
    ld   b, $D0                                   ; $48A5: $06 $D0
    add  c                                        ; $48A7: $81
    pop  de                                       ; $48A8: $D1
    jr   @+$01                                    ; $48A9: $18 $FF

    add  c                                        ; $48AB: $81
    jp   nc, $D306                                ; $48AC: $D2 $06 $D3

    add  c                                        ; $48AF: $81
    call nc, $FF18                                ; $48B0: $D4 $18 $FF
    adc  b                                        ; $48B3: $88
    push de                                       ; $48B4: $D5
    dec  d                                        ; $48B5: $15
    ld   d, $17                                   ; $48B6: $16 $17
    jr   jr_010_48D2                              ; $48B8: $18 $18

    add  hl, de                                   ; $48BA: $19
    rst  $10                                      ; $48BB: $D7
    jr   @+$01                                    ; $48BC: $18 $FF

    adc  b                                        ; $48BE: $88
    jp   nc, $D3D3                                ; $48BF: $D2 $D3 $D3

    ld   e, $FF                                   ; $48C2: $1E $FF
    rst  $38                                      ; $48C4: $FF
    rra                                           ; $48C5: $1F
    call nc, $FF18                                ; $48C6: $D4 $18 $FF
    adc  b                                        ; $48C9: $88
    push de                                       ; $48CA: $D5
    sub  $D6                                      ; $48CB: $D6 $D6
    ld   e, $FF                                   ; $48CD: $1E $FF
    rst  $38                                      ; $48CF: $FF
    rra                                           ; $48D0: $1F
    rst  $10                                      ; $48D1: $D7

jr_010_48D2:
    jr   @+$01                                    ; $48D2: $18 $FF

    adc  b                                        ; $48D4: $88
    jp   nc, $D3D3                                ; $48D5: $D2 $D3 $D3

    ld   a, [de]                                  ; $48D8: $1A
    dec  de                                       ; $48D9: $1B
    inc  e                                        ; $48DA: $1C
    dec  e                                        ; $48DB: $1D
    call nc, $FF18                                ; $48DC: $D4 $18 $FF
    add  d                                        ; $48DF: $82
    push de                                       ; $48E0: $D5
    inc  de                                       ; $48E1: $13
    dec  b                                        ; $48E2: $05
    sub  $81                                      ; $48E3: $D6 $81
    rst  $10                                      ; $48E5: $D7
    jr   @+$01                                    ; $48E6: $18 $FF

    adc  b                                        ; $48E8: $88
    jp   nc, $D3D3                                ; $48E9: $D2 $D3 $D3

    nop                                           ; $48EC: $00
    inc  d                                        ; $48ED: $14
    nop                                           ; $48EE: $00
    nop                                           ; $48EF: $00
    call nc, $FF18                                ; $48F0: $D4 $18 $FF
    add  c                                        ; $48F3: $81
    push de                                       ; $48F4: $D5
    ld   b, $D6                                   ; $48F5: $06 $D6
    add  c                                        ; $48F7: $81
    rst  $10                                      ; $48F8: $D7
    ld   [de], a                                  ; $48F9: $12
    rst  $38                                      ; $48FA: $FF
    nop                                           ; $48FB: $00
    adc  b                                        ; $48FC: $88
    rst  $08                                      ; $48FD: $CF
    DB   $DD                                      ; $48FE: $DD
    sbc  $DD                                      ; $48FF: $DE $DD
    sbc  $DD                                      ; $4901: $DE $DD
    sbc  $D1                                      ; $4903: $DE $D1
    jr   @+$01                                    ; $4905: $18 $FF

    adc  b                                        ; $4907: $88
    ret  nc                                       ; $4908: $D0

    DB   $ED                                      ; $4909: $ED
    xor  $EF                                      ; $490A: $EE $EF
    call c, $DCDB                                 ; $490C: $DC $DB $DC
    jp   nc, $FF18                                ; $490F: $D2 $18 $FF

    adc  b                                        ; $4912: $88
    rst  $08                                      ; $4913: $CF
    call c, Call_000_1004                         ; $4914: $DC $04 $10
    nop                                           ; $4917: $00
    ld   bc, $D1DE                                ; $4918: $01 $DE $D1
    jr   @+$01                                    ; $491B: $18 $FF

    adc  b                                        ; $491D: $88
    ret  nc                                       ; $491E: $D0

    DB   $DB                                      ; $491F: $DB
    call c, $DCDB                                 ; $4920: $DC $DB $DC
    DB   $DB                                      ; $4923: $DB
    call c, Call_000_18D2                         ; $4924: $DC $D2 $18
    rst  $38                                      ; $4927: $FF
    adc  b                                        ; $4928: $88
    rst  $10                                      ; $4929: $D7
    DB   $D3                                      ; $492A: $D3
    call nc, $D4D3                                ; $492B: $D4 $D3 $D4
    DB   $D3                                      ; $492E: $D3
    call nc, $7FD8                                ; $492F: $D4 $D8 $7F
    rst  $38                                      ; $4932: $FF
    add  hl, de                                   ; $4933: $19
    rst  $38                                      ; $4934: $FF
    adc  b                                        ; $4935: $88
    push de                                       ; $4936: $D5
    call nc, $D4D3                                ; $4937: $D4 $D3 $D4
    DB   $D3                                      ; $493A: $D3
    call nc, $D6D3                                ; $493B: $D4 $D3 $D6
    jr   @+$01                                    ; $493E: $18 $FF

    adc  b                                        ; $4940: $88
    rst  $08                                      ; $4941: $CF
    DB   $DD                                      ; $4942: $DD
    sbc  $DD                                      ; $4943: $DE $DD
    sbc  $DD                                      ; $4945: $DE $DD
    sbc  $D1                                      ; $4947: $DE $D1
    jr   @+$01                                    ; $4949: $18 $FF

    adc  b                                        ; $494B: $88
    ret  nc                                       ; $494C: $D0

    dec  d                                        ; $494D: $15
    ld   d, $17                                   ; $494E: $16 $17
    jr   @+$1A                                    ; $4950: $18 $18

    add  hl, de                                   ; $4952: $19
    jp   nc, $FF18                                ; $4953: $D2 $18 $FF

    adc  b                                        ; $4956: $88
    rst  $08                                      ; $4957: $CF
    DB   $DD                                      ; $4958: $DD
    sbc  $1E                                      ; $4959: $DE $1E
    rst  $38                                      ; $495B: $FF
    rst  $38                                      ; $495C: $FF
    rra                                           ; $495D: $1F
    pop  de                                       ; $495E: $D1
    jr   @+$01                                    ; $495F: $18 $FF

    adc  b                                        ; $4961: $88
    ret  nc                                       ; $4962: $D0

    DB   $DB                                      ; $4963: $DB
    call c, $FF1E                                 ; $4964: $DC $1E $FF
    rst  $38                                      ; $4967: $FF
    rra                                           ; $4968: $1F
    jp   nc, $FF18                                ; $4969: $D2 $18 $FF

    adc  b                                        ; $496C: $88
    rst  $08                                      ; $496D: $CF
    DB   $DD                                      ; $496E: $DD
    sbc  $1A                                      ; $496F: $DE $1A
    dec  de                                       ; $4971: $1B
    inc  e                                        ; $4972: $1C
    dec  e                                        ; $4973: $1D
    pop  de                                       ; $4974: $D1
    jr   @+$01                                    ; $4975: $18 $FF

    adc  b                                        ; $4977: $88
    ret  nc                                       ; $4978: $D0

    inc  de                                       ; $4979: $13
    call c, $DCDB                                 ; $497A: $DC $DB $DC
    DB   $DB                                      ; $497D: $DB
    call c, Call_000_18D2                         ; $497E: $DC $D2 $18
    rst  $38                                      ; $4981: $FF
    adc  b                                        ; $4982: $88
    rst  $08                                      ; $4983: $CF
    DB   $DD                                      ; $4984: $DD
    sbc  $00                                      ; $4985: $DE $00
    inc  d                                        ; $4987: $14
    nop                                           ; $4988: $00
    nop                                           ; $4989: $00
    pop  de                                       ; $498A: $D1
    jr   @+$01                                    ; $498B: $18 $FF

    adc  b                                        ; $498D: $88
    ret  nc                                       ; $498E: $D0

    DB   $DB                                      ; $498F: $DB
    call c, $DCDB                                 ; $4990: $DC $DB $DC
    DB   $DB                                      ; $4993: $DB
    call c, Call_000_12D2                         ; $4994: $DC $D2 $12
    rst  $38                                      ; $4997: $FF
    nop                                           ; $4998: $00
    adc  b                                        ; $4999: $88
    call nc, $DDDF                                ; $499A: $D4 $DF $DD
    rst  $18                                      ; $499D: $DF
    DB   $DB                                      ; $499E: $DB
    call c, $D5DD                                 ; $499F: $DC $DD $D5
    jr   @+$01                                    ; $49A2: $18 $FF

    adc  b                                        ; $49A4: $88
    call nc, $EEED                                ; $49A5: $D4 $ED $EE
    rst  $28                                      ; $49A8: $EF
    rst  $18                                      ; $49A9: $DF
    rst  $18                                      ; $49AA: $DF
    rst  $10                                      ; $49AB: $D7
    push de                                       ; $49AC: $D5
    jr   @+$01                                    ; $49AD: $18 $FF

    adc  b                                        ; $49AF: $88
    call nc, Call_000_05DF                        ; $49B0: $D4 $DF $05
    stop                                          ; $49B3: $10 $00
    ld   bc, $D5DF                                ; $49B5: $01 $DF $D5
    jr   @+$01                                    ; $49B8: $18 $FF

    adc  b                                        ; $49BA: $88
    call nc, $D7D6                                ; $49BB: $D4 $D6 $D7
    rst  $18                                      ; $49BE: $DF
    ret  c                                        ; $49BF: $D8

    rst  $18                                      ; $49C0: $DF
    reti                                          ; $49C1: $D9


    push de                                       ; $49C2: $D5
    jr   @+$01                                    ; $49C3: $18 $FF

    add  c                                        ; $49C5: $81
    DB   $D3                                      ; $49C6: $D3
    ld   b, $D0                                   ; $49C7: $06 $D0
    add  c                                        ; $49C9: $81
    jp   nc, $FF7F                                ; $49CA: $D2 $7F $FF

    add  hl, de                                   ; $49CD: $19
    rst  $38                                      ; $49CE: $FF
    add  c                                        ; $49CF: $81
    rst  $08                                      ; $49D0: $CF
    ld   b, $D0                                   ; $49D1: $06 $D0
    add  c                                        ; $49D3: $81
    pop  de                                       ; $49D4: $D1
    jr   @+$01                                    ; $49D5: $18 $FF

    adc  b                                        ; $49D7: $88
    call nc, $DFD7                                ; $49D8: $D4 $D7 $DF
    DB   $DD                                      ; $49DB: $DD
    rst  $18                                      ; $49DC: $DF
    jp   c, $D5D9                                 ; $49DD: $DA $D9 $D5

    jr   @+$01                                    ; $49E0: $18 $FF

    adc  b                                        ; $49E2: $88
    call nc, Call_000_1615                        ; $49E3: $D4 $15 $16
    rla                                           ; $49E6: $17
    jr   jr_010_4A01                              ; $49E7: $18 $18

    add  hl, de                                   ; $49E9: $19
    push de                                       ; $49EA: $D5
    jr   @+$01                                    ; $49EB: $18 $FF

    adc  b                                        ; $49ED: $88
    call nc, $DFDF                                ; $49EE: $D4 $DF $DF
    ld   e, $FF                                   ; $49F1: $1E $FF
    rst  $38                                      ; $49F3: $FF
    rra                                           ; $49F4: $1F
    push de                                       ; $49F5: $D5
    jr   @+$01                                    ; $49F6: $18 $FF

    adc  b                                        ; $49F8: $88
    call nc, $D7D9                                ; $49F9: $D4 $D9 $D7
    ld   e, $FF                                   ; $49FC: $1E $FF
    rst  $38                                      ; $49FE: $FF
    rra                                           ; $49FF: $1F
    push de                                       ; $4A00: $D5

jr_010_4A01:
    jr   @+$01                                    ; $4A01: $18 $FF

    adc  b                                        ; $4A03: $88
    call nc, $DFDF                                ; $4A04: $D4 $DF $DF
    ld   a, [de]                                  ; $4A07: $1A
    dec  de                                       ; $4A08: $1B
    inc  e                                        ; $4A09: $1C
    dec  e                                        ; $4A0A: $1D
    push de                                       ; $4A0B: $D5
    jr   @+$01                                    ; $4A0C: $18 $FF

    add  d                                        ; $4A0E: $82
    call nc, $0313                                ; $4A0F: $D4 $13 $03
    rst  $18                                      ; $4A12: $DF
    add  e                                        ; $4A13: $83
    DB   $DD                                      ; $4A14: $DD
    rst  $18                                      ; $4A15: $DF
    push de                                       ; $4A16: $D5
    jr   @+$01                                    ; $4A17: $18 $FF

    adc  b                                        ; $4A19: $88
    call nc, $DFDF                                ; $4A1A: $D4 $DF $DF
    nop                                           ; $4A1D: $00
    inc  d                                        ; $4A1E: $14
    nop                                           ; $4A1F: $00
    nop                                           ; $4A20: $00
    push de                                       ; $4A21: $D5
    jr   @+$01                                    ; $4A22: $18 $FF

    adc  b                                        ; $4A24: $88
    call nc, $D7D6                                ; $4A25: $D4 $D6 $D7
    rst  $18                                      ; $4A28: $DF
    DB   $DD                                      ; $4A29: $DD
    rst  $18                                      ; $4A2A: $DF
    reti                                          ; $4A2B: $D9


    push de                                       ; $4A2C: $D5
    ld   [de], a                                  ; $4A2D: $12
    rst  $38                                      ; $4A2E: $FF
    nop                                           ; $4A2F: $00
    adc  b                                        ; $4A30: $88
    ret  nc                                       ; $4A31: $D0

    pop  de                                       ; $4A32: $D1
    jp   nc, $D2D1                                ; $4A33: $D2 $D1 $D2

    DB   $D3                                      ; $4A36: $D3
    call nc, $18D5                                ; $4A37: $D4 $D5 $18
    rst  $38                                      ; $4A3A: $FF
    adc  b                                        ; $4A3B: $88
    rst  $08                                      ; $4A3C: $CF
    DB   $ED                                      ; $4A3D: $ED
    xor  $EF                                      ; $4A3E: $EE $EF
    pop  de                                       ; $4A40: $D1
    jp   nc, $D4D3                                ; $4A41: $D2 $D3 $D4

    jr   @+$01                                    ; $4A44: $18 $FF

    adc  b                                        ; $4A46: $88
    ret  nc                                       ; $4A47: $D0

    pop  de                                       ; $4A48: $D1
    ld   b, $10                                   ; $4A49: $06 $10
    nop                                           ; $4A4B: $00
    ld   bc, $D5D4                                ; $4A4C: $01 $D4 $D5
    jr   @+$01                                    ; $4A4F: $18 $FF

    adc  b                                        ; $4A51: $88
    rst  $08                                      ; $4A52: $CF
    ret  nc                                       ; $4A53: $D0

    pop  de                                       ; $4A54: $D1
    jp   nc, $D2D1                                ; $4A55: $D2 $D1 $D2

    DB   $D3                                      ; $4A58: $D3
    call nc, $FF18                                ; $4A59: $D4 $18 $FF
    adc  b                                        ; $4A5C: $88
    ret  nc                                       ; $4A5D: $D0

    DB   $DB                                      ; $4A5E: $DB
    rst  $38                                      ; $4A5F: $FF
    DB   $D3                                      ; $4A60: $D3
    call nc, $DAFF                                ; $4A61: $D4 $FF $DA
    rst  $10                                      ; $4A64: $D7
    ld   a, a                                     ; $4A65: $7F
    rst  $38                                      ; $4A66: $FF
    add  hl, de                                   ; $4A67: $19
    rst  $38                                      ; $4A68: $FF
    adc  b                                        ; $4A69: $88
    ret  nc                                       ; $4A6A: $D0

    ret  c                                        ; $4A6B: $D8

    rst  $38                                      ; $4A6C: $FF
    DB   $D3                                      ; $4A6D: $D3
    call nc, $D9FF                                ; $4A6E: $D4 $FF $D9
    rst  $10                                      ; $4A71: $D7
    jr   @+$01                                    ; $4A72: $18 $FF

    adc  b                                        ; $4A74: $88
    rst  $08                                      ; $4A75: $CF
    ret  nc                                       ; $4A76: $D0

    pop  de                                       ; $4A77: $D1
    jp   nc, $D2D1                                ; $4A78: $D2 $D1 $D2

    DB   $D3                                      ; $4A7B: $D3
    call nc, $FF18                                ; $4A7C: $D4 $18 $FF
    adc  b                                        ; $4A7F: $88
    ret  nc                                       ; $4A80: $D0

    dec  d                                        ; $4A81: $15
    ld   d, $17                                   ; $4A82: $16 $17
    jr   jr_010_4A9E                              ; $4A84: $18 $18

    add  hl, de                                   ; $4A86: $19
    push de                                       ; $4A87: $D5
    jr   @+$01                                    ; $4A88: $18 $FF

    adc  b                                        ; $4A8A: $88
    rst  $08                                      ; $4A8B: $CF
    ret  nc                                       ; $4A8C: $D0

    pop  de                                       ; $4A8D: $D1
    ld   e, $FF                                   ; $4A8E: $1E $FF
    rst  $38                                      ; $4A90: $FF
    rra                                           ; $4A91: $1F
    call nc, $FF18                                ; $4A92: $D4 $18 $FF
    adc  b                                        ; $4A95: $88
    ret  nc                                       ; $4A96: $D0

    pop  de                                       ; $4A97: $D1
    jp   nc, $FF1E                                ; $4A98: $D2 $1E $FF

    rst  $38                                      ; $4A9B: $FF
    rra                                           ; $4A9C: $1F
    push de                                       ; $4A9D: $D5

jr_010_4A9E:
    jr   @+$01                                    ; $4A9E: $18 $FF

    adc  b                                        ; $4AA0: $88
    rst  $08                                      ; $4AA1: $CF
    ret  nc                                       ; $4AA2: $D0

    pop  de                                       ; $4AA3: $D1
    ld   a, [de]                                  ; $4AA4: $1A
    dec  de                                       ; $4AA5: $1B
    inc  e                                        ; $4AA6: $1C
    dec  e                                        ; $4AA7: $1D
    call nc, $FF18                                ; $4AA8: $D4 $18 $FF
    adc  b                                        ; $4AAB: $88
    ret  nc                                       ; $4AAC: $D0

    inc  de                                       ; $4AAD: $13
    jp   nc, $D2D1                                ; $4AAE: $D2 $D1 $D2

    DB   $D3                                      ; $4AB1: $D3
    call nc, $18D5                                ; $4AB2: $D4 $D5 $18
    rst  $38                                      ; $4AB5: $FF
    adc  b                                        ; $4AB6: $88
    rst  $08                                      ; $4AB7: $CF
    ret  nc                                       ; $4AB8: $D0

    pop  de                                       ; $4AB9: $D1
    nop                                           ; $4ABA: $00
    inc  d                                        ; $4ABB: $14
    nop                                           ; $4ABC: $00
    nop                                           ; $4ABD: $00
    call nc, $FF18                                ; $4ABE: $D4 $18 $FF
    adc  b                                        ; $4AC1: $88
    ret  nc                                       ; $4AC2: $D0

    pop  de                                       ; $4AC3: $D1
    jp   nc, $D2D1                                ; $4AC4: $D2 $D1 $D2

    DB   $D3                                      ; $4AC7: $D3
    call nc, Call_000_12D5                        ; $4AC8: $D4 $D5 $12
    rst  $38                                      ; $4ACB: $FF
    nop                                           ; $4ACC: $00
    adc  b                                        ; $4ACD: $88
    ret  c                                        ; $4ACE: $D8

    rst  $18                                      ; $4ACF: $DF
    rst  $08                                      ; $4AD0: $CF
    rst  $18                                      ; $4AD1: $DF
    rst  $18                                      ; $4AD2: $DF
    ldh  [$FFDF], a                               ; $4AD3: $E0 $DF
    DB   $DB                                      ; $4AD5: $DB
    jr   @+$01                                    ; $4AD6: $18 $FF

    add  h                                        ; $4AD8: $84
    reti                                          ; $4AD9: $D9


    add  sp, -$17                                 ; $4ADA: $E8 $E9
    ld   [$DF03], a                               ; $4ADC: $EA $03 $DF
    add  c                                        ; $4ADF: $81
    call c, $FF18                                 ; $4AE0: $DC $18 $FF
    adc  b                                        ; $4AE3: $88
    ret  c                                        ; $4AE4: $D8

    rst  $18                                      ; $4AE5: $DF
    rst  $18                                      ; $4AE6: $DF
    sbc  $12                                      ; $4AE7: $DE $12
    ld   [de], a                                  ; $4AE9: $12
    rst  $18                                      ; $4AEA: $DF
    DB   $DB                                      ; $4AEB: $DB
    jr   @+$01                                    ; $4AEC: $18 $FF

    add  h                                        ; $4AEE: $84
    reti                                          ; $4AEF: $D9


    dec  bc                                       ; $4AF0: $0B
    inc  c                                        ; $4AF1: $0C
    dec  c                                        ; $4AF2: $0D
    inc  bc                                       ; $4AF3: $03
    rst  $18                                      ; $4AF4: $DF
    add  c                                        ; $4AF5: $81
    call c, $FF18                                 ; $4AF6: $DC $18 $FF
    adc  b                                        ; $4AF9: $88
    call nc, $D6D5                                ; $4AFA: $D4 $D5 $D6
    push de                                       ; $4AFD: $D5
    sub  $D5                                      ; $4AFE: $D6 $D5
    sub  $D7                                      ; $4B00: $D6 $D7
    ld   a, a                                     ; $4B02: $7F
    rst  $38                                      ; $4B03: $FF
    add  hl, de                                   ; $4B04: $19
    rst  $38                                      ; $4B05: $FF
    adc  b                                        ; $4B06: $88
    ret  nc                                       ; $4B07: $D0

    DB   $D3                                      ; $4B08: $D3
    rst  $38                                      ; $4B09: $FF
    ret  nc                                       ; $4B0A: $D0

    pop  de                                       ; $4B0B: $D1
    jp   nc, $D3D1                                ; $4B0C: $D2 $D1 $D3

    jr   @+$01                                    ; $4B0F: $18 $FF

    adc  b                                        ; $4B11: $88
    ret  c                                        ; $4B12: $D8

    DB   $DB                                      ; $4B13: $DB
    rst  $38                                      ; $4B14: $FF
    add  sp, -$17                                 ; $4B15: $E8 $E9
    ld   [$DBDF], a                               ; $4B17: $EA $DF $DB
    jr   @+$01                                    ; $4B1A: $18 $FF

    adc  b                                        ; $4B1C: $88
    reti                                          ; $4B1D: $D9


    call c, $D9FF                                 ; $4B1E: $DC $FF $D9
    jp   c, Jump_000_1212                         ; $4B21: $DA $12 $12

    call c, $FF18                                 ; $4B24: $DC $18 $FF
    adc  b                                        ; $4B27: $88
    ret  c                                        ; $4B28: $D8

    DB   $DB                                      ; $4B29: $DB
    rst  $38                                      ; $4B2A: $FF
    dec  bc                                       ; $4B2B: $0B
    inc  c                                        ; $4B2C: $0C
    dec  c                                        ; $4B2D: $0D
    rst  $18                                      ; $4B2E: $DF
    DB   $DB                                      ; $4B2F: $DB
    jr   @+$01                                    ; $4B30: $18 $FF

    add  d                                        ; $4B32: $82
    reti                                          ; $4B33: $D9


    call c, $FF04                                 ; $4B34: $DC $04 $FF
    add  d                                        ; $4B37: $82
    reti                                          ; $4B38: $D9


    call c, $FF18                                 ; $4B39: $DC $18 $FF
    add  d                                        ; $4B3C: $82
    ret  c                                        ; $4B3D: $D8

    DB   $DB                                      ; $4B3E: $DB
    inc  b                                        ; $4B3F: $04
    rst  $38                                      ; $4B40: $FF
    add  d                                        ; $4B41: $82
    ret  c                                        ; $4B42: $D8

    DB   $DB                                      ; $4B43: $DB
    jr   @+$01                                    ; $4B44: $18 $FF

    add  d                                        ; $4B46: $82
    reti                                          ; $4B47: $D9


    call c, $FF04                                 ; $4B48: $DC $04 $FF
    add  d                                        ; $4B4B: $82
    reti                                          ; $4B4C: $D9


    call c, $FF18                                 ; $4B4D: $DC $18 $FF
    add  d                                        ; $4B50: $82
    ret  c                                        ; $4B51: $D8

    DB   $DB                                      ; $4B52: $DB
    inc  b                                        ; $4B53: $04
    rst  $38                                      ; $4B54: $FF
    add  d                                        ; $4B55: $82
    ret  c                                        ; $4B56: $D8

    DB   $DB                                      ; $4B57: $DB
    jr   @+$01                                    ; $4B58: $18 $FF

    adc  b                                        ; $4B5A: $88
    reti                                          ; $4B5B: $D9


    call c, $D0FF                                 ; $4B5C: $DC $FF $D0
    pop  de                                       ; $4B5F: $D1
    jp   nc, $DCD1                                ; $4B60: $D2 $D1 $DC

    ld   [de], a                                  ; $4B63: $12
    rst  $38                                      ; $4B64: $FF
    nop                                           ; $4B65: $00
    add  d                                        ; $4B66: $82
    rst  $10                                      ; $4B67: $D7
    DB   $DD                                      ; $4B68: $DD
    inc  b                                        ; $4B69: $04
    rst  $38                                      ; $4B6A: $FF
    add  d                                        ; $4B6B: $82
    DB   $DB                                      ; $4B6C: $DB
    reti                                          ; $4B6D: $D9


    jr   @+$01                                    ; $4B6E: $18 $FF

    adc  b                                        ; $4B70: $88
    ret  c                                        ; $4B71: $D8

    add  sp, -$17                                 ; $4B72: $E8 $E9
    ld   [$FFFF], a                               ; $4B74: $EA $FF $FF
    DB   $DB                                      ; $4B77: $DB
    jp   c, $FF18                                 ; $4B78: $DA $18 $FF

    add  c                                        ; $4B7B: $81
    rst  $10                                      ; $4B7C: $D7
    inc  bc                                       ; $4B7D: $03
    rst  $38                                      ; $4B7E: $FF
    add  h                                        ; $4B7F: $84
    ld   [de], a                                  ; $4B80: $12
    ld   [de], a                                  ; $4B81: $12
    call c, $18D9                                 ; $4B82: $DC $D9 $18
    rst  $38                                      ; $4B85: $FF
    add  h                                        ; $4B86: $84
    ret  c                                        ; $4B87: $D8

    dec  bc                                       ; $4B88: $0B
    inc  c                                        ; $4B89: $0C
    dec  c                                        ; $4B8A: $0D
    inc  bc                                       ; $4B8B: $03
    rst  $38                                      ; $4B8C: $FF
    add  c                                        ; $4B8D: $81
    jp   c, $FF18                                 ; $4B8E: $DA $18 $FF

    adc  b                                        ; $4B91: $88
    DB   $D3                                      ; $4B92: $D3
    call nc, $D4D5                                ; $4B93: $D4 $D5 $D4
    push de                                       ; $4B96: $D5
    call nc, $D6D5                                ; $4B97: $D4 $D5 $D6
    ld   a, a                                     ; $4B9A: $7F
    rst  $38                                      ; $4B9B: $FF
    add  hl, de                                   ; $4B9C: $19
    rst  $38                                      ; $4B9D: $FF
    adc  b                                        ; $4B9E: $88
    rst  $08                                      ; $4B9F: $CF
    DB   $E3                                      ; $4BA0: $E3
    rst  $38                                      ; $4BA1: $FF
    rst  $08                                      ; $4BA2: $CF
    ret  nc                                       ; $4BA3: $D0

    pop  de                                       ; $4BA4: $D1
    ret  nc                                       ; $4BA5: $D0

    jp   nc, $FF18                                ; $4BA6: $D2 $18 $FF

    adc  b                                        ; $4BA9: $88
    rst  $10                                      ; $4BAA: $D7
    reti                                          ; $4BAB: $D9


    rst  $38                                      ; $4BAC: $FF
    add  sp, -$17                                 ; $4BAD: $E8 $E9
    ld   [$D9FF], a                               ; $4BAF: $EA $FF $D9
    jr   @+$01                                    ; $4BB2: $18 $FF

    adc  b                                        ; $4BB4: $88
    ret  c                                        ; $4BB5: $D8

    jp   c, $D8FF                                 ; $4BB6: $DA $FF $D8

    rst  $38                                      ; $4BB9: $FF
    ld   [de], a                                  ; $4BBA: $12
    ld   [de], a                                  ; $4BBB: $12
    jp   c, $FF18                                 ; $4BBC: $DA $18 $FF

    adc  b                                        ; $4BBF: $88
    rst  $10                                      ; $4BC0: $D7
    reti                                          ; $4BC1: $D9


    rst  $38                                      ; $4BC2: $FF
    dec  bc                                       ; $4BC3: $0B
    inc  c                                        ; $4BC4: $0C
    dec  c                                        ; $4BC5: $0D
    rst  $38                                      ; $4BC6: $FF
    reti                                          ; $4BC7: $D9


    jr   @+$01                                    ; $4BC8: $18 $FF

    add  d                                        ; $4BCA: $82
    ret  c                                        ; $4BCB: $D8

    jp   c, $FF04                                 ; $4BCC: $DA $04 $FF

    add  d                                        ; $4BCF: $82
    rst  $10                                      ; $4BD0: $D7
    jp   c, $FF18                                 ; $4BD1: $DA $18 $FF

    add  d                                        ; $4BD4: $82
    rst  $10                                      ; $4BD5: $D7
    reti                                          ; $4BD6: $D9


    inc  b                                        ; $4BD7: $04
    rst  $38                                      ; $4BD8: $FF
    add  d                                        ; $4BD9: $82
    ret  c                                        ; $4BDA: $D8

    reti                                          ; $4BDB: $D9


    jr   @+$01                                    ; $4BDC: $18 $FF

    add  d                                        ; $4BDE: $82
    ret  c                                        ; $4BDF: $D8

    jp   c, $FF04                                 ; $4BE0: $DA $04 $FF

    add  d                                        ; $4BE3: $82
    rst  $10                                      ; $4BE4: $D7
    jp   c, $FF18                                 ; $4BE5: $DA $18 $FF

    add  d                                        ; $4BE8: $82
    rst  $10                                      ; $4BE9: $D7
    reti                                          ; $4BEA: $D9


    inc  b                                        ; $4BEB: $04
    rst  $38                                      ; $4BEC: $FF
    add  d                                        ; $4BED: $82
    ret  c                                        ; $4BEE: $D8

    reti                                          ; $4BEF: $D9


    jr   @+$01                                    ; $4BF0: $18 $FF

    adc  b                                        ; $4BF2: $88
    ret  c                                        ; $4BF3: $D8

    jp   c, $CFFF                                 ; $4BF4: $DA $FF $CF

    ret  nc                                       ; $4BF7: $D0

    pop  de                                       ; $4BF8: $D1
    DB   $E4                                      ; $4BF9: $E4
    jp   c, $FF12                                 ; $4BFA: $DA $12 $FF

    nop                                           ; $4BFD: $00
    add  e                                        ; $4BFE: $83
    jp   c, $CFDF                                 ; $4BFF: $DA $DF $CF

    inc  b                                        ; $4C02: $04
    rst  $18                                      ; $4C03: $DF
    add  c                                        ; $4C04: $81
    DB   $DD                                      ; $4C05: $DD
    jr   @+$01                                    ; $4C06: $18 $FF

    add  h                                        ; $4C08: $84
    ret  c                                        ; $4C09: $D8

    add  sp, -$17                                 ; $4C0A: $E8 $E9
    ld   [$DF03], a                               ; $4C0C: $EA $03 $DF
    add  c                                        ; $4C0F: $81
    DB   $DB                                      ; $4C10: $DB
    jr   @+$01                                    ; $4C11: $18 $FF

    adc  b                                        ; $4C13: $88
    reti                                          ; $4C14: $D9


    rst  $18                                      ; $4C15: $DF
    rst  $18                                      ; $4C16: $DF
    sbc  $12                                      ; $4C17: $DE $12
    ld   [de], a                                  ; $4C19: $12
    rst  $18                                      ; $4C1A: $DF
    call c, $FF18                                 ; $4C1B: $DC $18 $FF
    add  h                                        ; $4C1E: $84
    jp   c, $0C0B                                 ; $4C1F: $DA $0B $0C

    dec  c                                        ; $4C22: $0D
    inc  bc                                       ; $4C23: $03
    rst  $18                                      ; $4C24: $DF
    add  c                                        ; $4C25: $81
    DB   $DD                                      ; $4C26: $DD
    jr   @+$01                                    ; $4C27: $18 $FF

    adc  b                                        ; $4C29: $88
    call nc, $D6D5                                ; $4C2A: $D4 $D5 $D6
    push de                                       ; $4C2D: $D5
    sub  $D5                                      ; $4C2E: $D6 $D5
    sub  $D7                                      ; $4C30: $D6 $D7
    ld   a, a                                     ; $4C32: $7F
    rst  $38                                      ; $4C33: $FF
    add  hl, de                                   ; $4C34: $19
    rst  $38                                      ; $4C35: $FF
    adc  b                                        ; $4C36: $88
    ret  nc                                       ; $4C37: $D0

    DB   $D3                                      ; $4C38: $D3
    rst  $38                                      ; $4C39: $FF
    ret  nc                                       ; $4C3A: $D0

    pop  de                                       ; $4C3B: $D1
    jp   nc, $D3D1                                ; $4C3C: $D2 $D1 $D3

    jr   @+$01                                    ; $4C3F: $18 $FF

    adc  b                                        ; $4C41: $88
    ret  c                                        ; $4C42: $D8

    DB   $DB                                      ; $4C43: $DB
    rst  $38                                      ; $4C44: $FF
    add  sp, -$17                                 ; $4C45: $E8 $E9
    ld   [$DBDF], a                               ; $4C47: $EA $DF $DB
    jr   @+$01                                    ; $4C4A: $18 $FF

    adc  b                                        ; $4C4C: $88
    reti                                          ; $4C4D: $D9


    call c, $D9FF                                 ; $4C4E: $DC $FF $D9
    rst  $18                                      ; $4C51: $DF
    ld   [de], a                                  ; $4C52: $12
    ld   [de], a                                  ; $4C53: $12
    call c, $FF18                                 ; $4C54: $DC $18 $FF
    adc  b                                        ; $4C57: $88
    jp   c, $FFDD                                 ; $4C58: $DA $DD $FF

    dec  bc                                       ; $4C5B: $0B
    inc  c                                        ; $4C5C: $0C
    dec  c                                        ; $4C5D: $0D
    push de                                       ; $4C5E: $D5
    rst  $10                                      ; $4C5F: $D7
    jr   @+$01                                    ; $4C60: $18 $FF

    add  d                                        ; $4C62: $82
    ret  c                                        ; $4C63: $D8

    DB   $DB                                      ; $4C64: $DB
    inc  b                                        ; $4C65: $04
    rst  $38                                      ; $4C66: $FF
    add  d                                        ; $4C67: $82
    ret  nc                                       ; $4C68: $D0

    DB   $D3                                      ; $4C69: $D3
    jr   @+$01                                    ; $4C6A: $18 $FF

    add  d                                        ; $4C6C: $82
    reti                                          ; $4C6D: $D9


    call c, $FF04                                 ; $4C6E: $DC $04 $FF
    add  d                                        ; $4C71: $82
    reti                                          ; $4C72: $D9


    call c, $FF18                                 ; $4C73: $DC $18 $FF
    add  d                                        ; $4C76: $82
    jp   c, Jump_000_04DD                         ; $4C77: $DA $DD $04

    rst  $38                                      ; $4C7A: $FF
    add  d                                        ; $4C7B: $82
    jp   c, Jump_000_18DD                         ; $4C7C: $DA $DD $18

    rst  $38                                      ; $4C7F: $FF
    add  d                                        ; $4C80: $82
    ret  c                                        ; $4C81: $D8

    DB   $DB                                      ; $4C82: $DB
    inc  b                                        ; $4C83: $04
    rst  $38                                      ; $4C84: $FF
    add  d                                        ; $4C85: $82
    call nc, Call_000_18D7                        ; $4C86: $D4 $D7 $18
    rst  $38                                      ; $4C89: $FF
    adc  b                                        ; $4C8A: $88
    reti                                          ; $4C8B: $D9


    call c, $D0FF                                 ; $4C8C: $DC $FF $D0
    pop  de                                       ; $4C8F: $D1
    jp   nc, $D3D1                                ; $4C90: $D2 $D1 $D3

    ld   [de], a                                  ; $4C93: $12
    rst  $38                                      ; $4C94: $FF
    nop                                           ; $4C95: $00
    adc  b                                        ; $4C96: $88
    rst  $08                                      ; $4C97: $CF
    pop  de                                       ; $4C98: $D1
    rst  $38                                      ; $4C99: $FF
    rst  $38                                      ; $4C9A: $FF
    DB   $DD                                      ; $4C9B: $DD
    rst  $38                                      ; $4C9C: $FF
    push de                                       ; $4C9D: $D5
    DB   $D3                                      ; $4C9E: $D3
    jr   @+$01                                    ; $4C9F: $18 $FF

    adc  b                                        ; $4CA1: $88
    ret  nc                                       ; $4CA2: $D0

    add  sp, -$17                                 ; $4CA3: $E8 $E9
    ld   [$FFFF], a                               ; $4CA5: $EA $FF $FF
    sub  $D4                                      ; $4CA8: $D6 $D4
    jr   @+$01                                    ; $4CAA: $18 $FF

    adc  b                                        ; $4CAC: $88
    rst  $08                                      ; $4CAD: $CF
    rst  $38                                      ; $4CAE: $FF
    DB   $DD                                      ; $4CAF: $DD
    rst  $38                                      ; $4CB0: $FF
    ld   [de], a                                  ; $4CB1: $12
    ld   [de], a                                  ; $4CB2: $12
    push de                                       ; $4CB3: $D5
    DB   $D3                                      ; $4CB4: $D3
    jr   @+$01                                    ; $4CB5: $18 $FF

    adc  b                                        ; $4CB7: $88
    ret  nc                                       ; $4CB8: $D0

    dec  bc                                       ; $4CB9: $0B
    inc  c                                        ; $4CBA: $0C
    dec  c                                        ; $4CBB: $0D
    rst  $38                                      ; $4CBC: $FF
    DB   $DD                                      ; $4CBD: $DD
    sub  $D4                                      ; $4CBE: $D6 $D4
    jr   @+$01                                    ; $4CC0: $18 $FF

    adc  b                                        ; $4CC2: $88
    ret  c                                        ; $4CC3: $D8

    sbc  $DF                                      ; $4CC4: $DE $DF
    sbc  $DF                                      ; $4CC6: $DE $DF
    sbc  $DF                                      ; $4CC8: $DE $DF
    reti                                          ; $4CCA: $D9


    ld   a, a                                     ; $4CCB: $7F
    rst  $38                                      ; $4CCC: $FF
    add  hl, de                                   ; $4CCD: $19
    rst  $38                                      ; $4CCE: $FF
    adc  b                                        ; $4CCF: $88
    rst  $10                                      ; $4CD0: $D7
    pop  de                                       ; $4CD1: $D1
    rst  $38                                      ; $4CD2: $FF
    rst  $10                                      ; $4CD3: $D7
    call c, $DCDB                                 ; $4CD4: $DC $DB $DC
    jp   c, $FF18                                 ; $4CD7: $DA $18 $FF

    adc  b                                        ; $4CDA: $88
    ret  nc                                       ; $4CDB: $D0

    jp   nc, $E8FF                                ; $4CDC: $D2 $FF $E8

    jp   hl                                       ; $4CDF: $E9


    ld   [$D4D6], a                               ; $4CE0: $EA $D6 $D4
    jr   @+$01                                    ; $4CE3: $18 $FF

    adc  b                                        ; $4CE5: $88
    rst  $08                                      ; $4CE6: $CF
    pop  de                                       ; $4CE7: $D1
    rst  $38                                      ; $4CE8: $FF
    rst  $08                                      ; $4CE9: $CF
    DB   $DD                                      ; $4CEA: $DD
    ld   [de], a                                  ; $4CEB: $12
    ld   [de], a                                  ; $4CEC: $12
    DB   $D3                                      ; $4CED: $D3
    jr   @+$01                                    ; $4CEE: $18 $FF

    adc  b                                        ; $4CF0: $88
    ret  nc                                       ; $4CF1: $D0

    jp   nc, Jump_000_0BFF                        ; $4CF2: $D2 $FF $0B

    inc  c                                        ; $4CF5: $0C
    dec  c                                        ; $4CF6: $0D
    sub  $D4                                      ; $4CF7: $D6 $D4
    jr   @+$01                                    ; $4CF9: $18 $FF

    add  d                                        ; $4CFB: $82
    rst  $08                                      ; $4CFC: $CF
    pop  de                                       ; $4CFD: $D1
    inc  b                                        ; $4CFE: $04
    rst  $38                                      ; $4CFF: $FF
    add  d                                        ; $4D00: $82
    ldh  [$FFD3], a                               ; $4D01: $E0 $D3
    jr   @+$01                                    ; $4D03: $18 $FF

    add  d                                        ; $4D05: $82
    ret  nc                                       ; $4D06: $D0

    jp   nc, $FF04                                ; $4D07: $D2 $04 $FF

    add  d                                        ; $4D0A: $82
    pop  hl                                       ; $4D0B: $E1
    call nc, $FF18                                ; $4D0C: $D4 $18 $FF
    add  d                                        ; $4D0F: $82
    rst  $08                                      ; $4D10: $CF
    pop  de                                       ; $4D11: $D1
    inc  b                                        ; $4D12: $04
    rst  $38                                      ; $4D13: $FF
    add  d                                        ; $4D14: $82
    ldh  [$FFD3], a                               ; $4D15: $E0 $D3
    jr   @+$01                                    ; $4D17: $18 $FF

    add  d                                        ; $4D19: $82
    ret  nc                                       ; $4D1A: $D0

    jp   nc, $FF04                                ; $4D1B: $D2 $04 $FF

    add  d                                        ; $4D1E: $82
    pop  hl                                       ; $4D1F: $E1
    call nc, $FF18                                ; $4D20: $D4 $18 $FF
    adc  b                                        ; $4D23: $88
    rst  $08                                      ; $4D24: $CF
    pop  de                                       ; $4D25: $D1
    rst  $38                                      ; $4D26: $FF
    rst  $10                                      ; $4D27: $D7
    call c, $E5DB                                 ; $4D28: $DC $DB $E5
    DB   $D3                                      ; $4D2B: $D3
    ld   [de], a                                  ; $4D2C: $12
    rst  $38                                      ; $4D2D: $FF
    nop                                           ; $4D2E: $00
    adc  b                                        ; $4D2F: $88
    reti                                          ; $4D30: $D9


    jp   c, $DADB                                 ; $4D31: $DA $DB $DA

    DB   $DB                                      ; $4D34: $DB
    jp   c, $DCDB                                 ; $4D35: $DA $DB $DC

    jr   @+$01                                    ; $4D38: $18 $FF

    adc  b                                        ; $4D3A: $88
    sbc  $E8                                      ; $4D3B: $DE $E8
    jp   hl                                       ; $4D3D: $E9


    ld   [$DFE0], a                               ; $4D3E: $EA $E0 $DF
    ldh  [$FFE1], a                               ; $4D41: $E0 $E1
    jr   @+$01                                    ; $4D43: $18 $FF

    adc  b                                        ; $4D45: $88
    call nc, $D6D5                                ; $4D46: $D4 $D5 $D6
    push de                                       ; $4D49: $D5
    ld   [de], a                                  ; $4D4A: $12
    ld   [de], a                                  ; $4D4B: $12
    sub  $D7                                      ; $4D4C: $D6 $D7
    jr   @+$01                                    ; $4D4E: $18 $FF

    adc  b                                        ; $4D50: $88
    reti                                          ; $4D51: $D9


    dec  bc                                       ; $4D52: $0B
    inc  c                                        ; $4D53: $0C
    dec  c                                        ; $4D54: $0D
    DB   $DB                                      ; $4D55: $DB
    jp   c, $DCDB                                 ; $4D56: $DA $DB $DC

    jr   @+$01                                    ; $4D59: $18 $FF

    adc  b                                        ; $4D5B: $88
    DB   $E3                                      ; $4D5C: $E3
    DB   $E4                                      ; $4D5D: $E4
    push hl                                       ; $4D5E: $E5
    DB   $E4                                      ; $4D5F: $E4
    push hl                                       ; $4D60: $E5
    DB   $E4                                      ; $4D61: $E4
    push hl                                       ; $4D62: $E5
    and  $7F                                      ; $4D63: $E6 $7F
    rst  $38                                      ; $4D65: $FF
    add  hl, de                                   ; $4D66: $19
    rst  $38                                      ; $4D67: $FF
    adc  b                                        ; $4D68: $88
    rst  $08                                      ; $4D69: $CF
    DB   $D3                                      ; $4D6A: $D3
    rst  $38                                      ; $4D6B: $FF
    rst  $08                                      ; $4D6C: $CF
    pop  de                                       ; $4D6D: $D1
    ret  nc                                       ; $4D6E: $D0

    pop  de                                       ; $4D6F: $D1
    DB   $D3                                      ; $4D70: $D3
    jr   @+$01                                    ; $4D71: $18 $FF

    adc  b                                        ; $4D73: $88
    call nc, $FFD7                                ; $4D74: $D4 $D7 $FF
    add  sp, -$17                                 ; $4D77: $E8 $E9
    ld   [$D7D6], a                               ; $4D79: $EA $D6 $D7
    jr   @+$01                                    ; $4D7C: $18 $FF

    adc  b                                        ; $4D7E: $88
    reti                                          ; $4D7F: $D9


    call c, $D9FF                                 ; $4D80: $DC $FF $D9
    jp   c, Jump_000_1212                         ; $4D83: $DA $12 $12

    call c, $FF18                                 ; $4D86: $DC $18 $FF
    adc  b                                        ; $4D89: $88
    sbc  $E1                                      ; $4D8A: $DE $E1
    rst  $38                                      ; $4D8C: $FF
    dec  bc                                       ; $4D8D: $0B
    inc  c                                        ; $4D8E: $0C
    dec  c                                        ; $4D8F: $0D
    rst  $20                                      ; $4D90: $E7
    pop  hl                                       ; $4D91: $E1
    jr   @+$01                                    ; $4D92: $18 $FF

    add  d                                        ; $4D94: $82
    call nc, Call_000_04D7                        ; $4D95: $D4 $D7 $04
    rst  $38                                      ; $4D98: $FF
    add  d                                        ; $4D99: $82
    call nc, Call_000_18D7                        ; $4D9A: $D4 $D7 $18
    rst  $38                                      ; $4D9D: $FF
    add  d                                        ; $4D9E: $82
    reti                                          ; $4D9F: $D9


    call c, $FF04                                 ; $4DA0: $DC $04 $FF
    add  d                                        ; $4DA3: $82
    reti                                          ; $4DA4: $D9


    call c, $FF18                                 ; $4DA5: $DC $18 $FF
    add  d                                        ; $4DA8: $82
    sbc  $E1                                      ; $4DA9: $DE $E1
    inc  b                                        ; $4DAB: $04
    rst  $38                                      ; $4DAC: $FF
    add  d                                        ; $4DAD: $82
    sbc  $E1                                      ; $4DAE: $DE $E1
    jr   @+$01                                    ; $4DB0: $18 $FF

    add  d                                        ; $4DB2: $82
    call nc, Call_000_04D7                        ; $4DB3: $D4 $D7 $04
    rst  $38                                      ; $4DB6: $FF
    add  d                                        ; $4DB7: $82
    call nc, Call_000_18D7                        ; $4DB8: $D4 $D7 $18
    rst  $38                                      ; $4DBB: $FF
    adc  b                                        ; $4DBC: $88
    reti                                          ; $4DBD: $D9


    call c, $CFFF                                 ; $4DBE: $DC $FF $CF
    ret  nc                                       ; $4DC1: $D0

    ret  nc                                       ; $4DC2: $D0

    ret  c                                        ; $4DC3: $D8

    call c, $FF12                                 ; $4DC4: $DC $12 $FF
    nop                                           ; $4DC7: $00
    adc  b                                        ; $4DC8: $88
    reti                                          ; $4DC9: $D9


    jp   c, $DADB                                 ; $4DCA: $DA $DB $DA

    DB   $DB                                      ; $4DCD: $DB
    jp   c, $DCDB                                 ; $4DCE: $DA $DB $DC

    jr   @+$01                                    ; $4DD1: $18 $FF

    adc  b                                        ; $4DD3: $88
    sbc  $E8                                      ; $4DD4: $DE $E8
    jp   hl                                       ; $4DD6: $E9


    ld   [$DFE0], a                               ; $4DD7: $EA $E0 $DF
    ldh  [$FFE1], a                               ; $4DDA: $E0 $E1
    jr   @+$01                                    ; $4DDC: $18 $FF

    adc  b                                        ; $4DDE: $88
    call nc, $D6D5                                ; $4DDF: $D4 $D5 $D6
    push de                                       ; $4DE2: $D5
    ld   [de], a                                  ; $4DE3: $12
    ld   [de], a                                  ; $4DE4: $12
    sub  $D7                                      ; $4DE5: $D6 $D7
    jr   @+$01                                    ; $4DE7: $18 $FF

    adc  b                                        ; $4DE9: $88
    reti                                          ; $4DEA: $D9


    dec  bc                                       ; $4DEB: $0B
    inc  c                                        ; $4DEC: $0C
    dec  c                                        ; $4DED: $0D
    DB   $DB                                      ; $4DEE: $DB
    jp   c, $DCDB                                 ; $4DEF: $DA $DB $DC

    jr   @+$01                                    ; $4DF2: $18 $FF

    adc  b                                        ; $4DF4: $88
    DB   $E3                                      ; $4DF5: $E3
    DB   $E4                                      ; $4DF6: $E4
    push hl                                       ; $4DF7: $E5
    DB   $E4                                      ; $4DF8: $E4
    push hl                                       ; $4DF9: $E5
    DB   $E4                                      ; $4DFA: $E4
    push hl                                       ; $4DFB: $E5
    and  $7F                                      ; $4DFC: $E6 $7F
    rst  $38                                      ; $4DFE: $FF
    add  hl, de                                   ; $4DFF: $19
    rst  $38                                      ; $4E00: $FF
    adc  b                                        ; $4E01: $88
    rst  $08                                      ; $4E02: $CF
    DB   $D3                                      ; $4E03: $D3
    rst  $38                                      ; $4E04: $FF
    rst  $08                                      ; $4E05: $CF
    jp   nc, $D2D1                                ; $4E06: $D2 $D1 $D2

    DB   $D3                                      ; $4E09: $D3
    jr   @+$01                                    ; $4E0A: $18 $FF

    adc  b                                        ; $4E0C: $88
    call nc, $FFD7                                ; $4E0D: $D4 $D7 $FF
    add  sp, -$17                                 ; $4E10: $E8 $E9
    ld   [$D7D6], a                               ; $4E12: $EA $D6 $D7
    jr   @+$01                                    ; $4E15: $18 $FF

    adc  b                                        ; $4E17: $88
    reti                                          ; $4E18: $D9


    call c, $D9FF                                 ; $4E19: $DC $FF $D9
    jp   c, Jump_000_1212                         ; $4E1C: $DA $12 $12

    call c, $FF18                                 ; $4E1F: $DC $18 $FF
    adc  b                                        ; $4E22: $88
    sbc  $E1                                      ; $4E23: $DE $E1
    rst  $38                                      ; $4E25: $FF
    dec  bc                                       ; $4E26: $0B
    inc  c                                        ; $4E27: $0C
    dec  c                                        ; $4E28: $0D
    ldh  [$FFE1], a                               ; $4E29: $E0 $E1
    jr   @+$01                                    ; $4E2B: $18 $FF

    add  d                                        ; $4E2D: $82
    call nc, Call_000_04D7                        ; $4E2E: $D4 $D7 $04
    rst  $38                                      ; $4E31: $FF
    add  d                                        ; $4E32: $82
    call nc, Call_000_18D7                        ; $4E33: $D4 $D7 $18
    rst  $38                                      ; $4E36: $FF
    add  d                                        ; $4E37: $82
    reti                                          ; $4E38: $D9


    call c, $FF04                                 ; $4E39: $DC $04 $FF
    add  d                                        ; $4E3C: $82
    reti                                          ; $4E3D: $D9


    call c, $FF18                                 ; $4E3E: $DC $18 $FF
    add  d                                        ; $4E41: $82
    sbc  $E1                                      ; $4E42: $DE $E1
    inc  b                                        ; $4E44: $04
    rst  $38                                      ; $4E45: $FF
    add  d                                        ; $4E46: $82
    sbc  $E1                                      ; $4E47: $DE $E1
    jr   @+$01                                    ; $4E49: $18 $FF

    add  d                                        ; $4E4B: $82
    call nc, Call_000_04D7                        ; $4E4C: $D4 $D7 $04
    rst  $38                                      ; $4E4F: $FF
    add  d                                        ; $4E50: $82
    call nc, Call_000_18D7                        ; $4E51: $D4 $D7 $18
    rst  $38                                      ; $4E54: $FF
    adc  b                                        ; $4E55: $88
    reti                                          ; $4E56: $D9


    call c, $CFFF                                 ; $4E57: $DC $FF $CF
    jp   nc, $D8D0                                ; $4E5A: $D2 $D0 $D8

    call c, $FF12                                 ; $4E5D: $DC $12 $FF
    nop                                           ; $4E60: $00
    adc  b                                        ; $4E61: $88
    reti                                          ; $4E62: $D9


    jp   c, $DADB                                 ; $4E63: $DA $DB $DA

    DB   $DB                                      ; $4E66: $DB
    jp   c, $DCDB                                 ; $4E67: $DA $DB $DC

    jr   @+$01                                    ; $4E6A: $18 $FF

    adc  b                                        ; $4E6C: $88
    sbc  $E8                                      ; $4E6D: $DE $E8
    jp   hl                                       ; $4E6F: $E9


    ld   [$DFE0], a                               ; $4E70: $EA $E0 $DF
    ldh  [$FFE1], a                               ; $4E73: $E0 $E1
    jr   @+$01                                    ; $4E75: $18 $FF

    adc  b                                        ; $4E77: $88
    call nc, $D6D5                                ; $4E78: $D4 $D5 $D6
    push de                                       ; $4E7B: $D5
    ld   [de], a                                  ; $4E7C: $12
    ld   [de], a                                  ; $4E7D: $12
    sub  $D7                                      ; $4E7E: $D6 $D7
    jr   @+$01                                    ; $4E80: $18 $FF

    adc  b                                        ; $4E82: $88
    reti                                          ; $4E83: $D9


    dec  bc                                       ; $4E84: $0B
    inc  c                                        ; $4E85: $0C
    dec  c                                        ; $4E86: $0D
    DB   $DB                                      ; $4E87: $DB
    jp   c, $DCDB                                 ; $4E88: $DA $DB $DC

    jr   @+$01                                    ; $4E8B: $18 $FF

    adc  b                                        ; $4E8D: $88
    DB   $E3                                      ; $4E8E: $E3
    DB   $E4                                      ; $4E8F: $E4
    push hl                                       ; $4E90: $E5
    DB   $E4                                      ; $4E91: $E4
    push hl                                       ; $4E92: $E5
    DB   $E4                                      ; $4E93: $E4
    push hl                                       ; $4E94: $E5
    and  $7F                                      ; $4E95: $E6 $7F
    rst  $38                                      ; $4E97: $FF
    add  hl, de                                   ; $4E98: $19
    rst  $38                                      ; $4E99: $FF
    adc  b                                        ; $4E9A: $88
    rst  $08                                      ; $4E9B: $CF
    DB   $D3                                      ; $4E9C: $D3
    rst  $38                                      ; $4E9D: $FF
    rst  $08                                      ; $4E9E: $CF
    jp   nc, $D2D1                                ; $4E9F: $D2 $D1 $D2

    DB   $D3                                      ; $4EA2: $D3
    jr   @+$01                                    ; $4EA3: $18 $FF

    adc  b                                        ; $4EA5: $88
    call nc, $FFD7                                ; $4EA6: $D4 $D7 $FF
    add  sp, -$17                                 ; $4EA9: $E8 $E9
    ld   [$D7D6], a                               ; $4EAB: $EA $D6 $D7
    jr   @+$01                                    ; $4EAE: $18 $FF

    adc  b                                        ; $4EB0: $88
    reti                                          ; $4EB1: $D9


    call c, $D9FF                                 ; $4EB2: $DC $FF $D9
    jp   c, Jump_000_1212                         ; $4EB5: $DA $12 $12

    call c, $FF18                                 ; $4EB8: $DC $18 $FF
    adc  b                                        ; $4EBB: $88
    sbc  $E1                                      ; $4EBC: $DE $E1
    rst  $38                                      ; $4EBE: $FF
    dec  bc                                       ; $4EBF: $0B
    inc  c                                        ; $4EC0: $0C
    dec  c                                        ; $4EC1: $0D
    ldh  [$FFE1], a                               ; $4EC2: $E0 $E1
    jr   @+$01                                    ; $4EC4: $18 $FF

    add  d                                        ; $4EC6: $82
    call nc, Call_000_04D7                        ; $4EC7: $D4 $D7 $04
    rst  $38                                      ; $4ECA: $FF
    add  d                                        ; $4ECB: $82
    call nc, Call_000_18D7                        ; $4ECC: $D4 $D7 $18
    rst  $38                                      ; $4ECF: $FF
    add  d                                        ; $4ED0: $82
    reti                                          ; $4ED1: $D9


    call c, $FF04                                 ; $4ED2: $DC $04 $FF
    add  d                                        ; $4ED5: $82
    reti                                          ; $4ED6: $D9


    call c, $FF18                                 ; $4ED7: $DC $18 $FF
    add  d                                        ; $4EDA: $82
    sbc  $E1                                      ; $4EDB: $DE $E1
    inc  b                                        ; $4EDD: $04
    rst  $38                                      ; $4EDE: $FF
    add  d                                        ; $4EDF: $82
    sbc  $E1                                      ; $4EE0: $DE $E1
    jr   @+$01                                    ; $4EE2: $18 $FF

    add  d                                        ; $4EE4: $82
    call nc, Call_000_04D7                        ; $4EE5: $D4 $D7 $04
    rst  $38                                      ; $4EE8: $FF
    add  d                                        ; $4EE9: $82
    call nc, Call_000_18D7                        ; $4EEA: $D4 $D7 $18
    rst  $38                                      ; $4EED: $FF
    adc  b                                        ; $4EEE: $88
    reti                                          ; $4EEF: $D9


    call c, $CFFF                                 ; $4EF0: $DC $FF $CF
    jp   nc, $D8D0                                ; $4EF3: $D2 $D0 $D8

    call c, $FF12                                 ; $4EF6: $DC $12 $FF
    nop                                           ; $4EF9: $00
    add  e                                        ; $4EFA: $83
    DB   $D3                                      ; $4EFB: $D3
    rst  $38                                      ; $4EFC: $FF
    DB   $E4                                      ; $4EFD: $E4
    inc  b                                        ; $4EFE: $04
    rst  $38                                      ; $4EFF: $FF
    add  c                                        ; $4F00: $81
    sub  $18                                      ; $4F01: $D6 $18
    rst  $38                                      ; $4F03: $FF
    adc  b                                        ; $4F04: $88
    rst  $10                                      ; $4F05: $D7
    add  sp, -$17                                 ; $4F06: $E8 $E9
    ld   [$E3FF], a                               ; $4F08: $EA $FF $E3
    rst  $38                                      ; $4F0B: $FF
    jp   c, $FF18                                 ; $4F0C: $DA $18 $FF

    add  c                                        ; $4F0F: $81
    DB   $D3                                      ; $4F10: $D3
    inc  bc                                       ; $4F11: $03
    rst  $38                                      ; $4F12: $FF
    add  h                                        ; $4F13: $84
    ld   [de], a                                  ; $4F14: $12
    ld   [de], a                                  ; $4F15: $12
    rst  $38                                      ; $4F16: $FF
    sub  $18                                      ; $4F17: $D6 $18
    rst  $38                                      ; $4F19: $FF
    add  h                                        ; $4F1A: $84
    rst  $10                                      ; $4F1B: $D7
    dec  bc                                       ; $4F1C: $0B
    inc  c                                        ; $4F1D: $0C
    dec  c                                        ; $4F1E: $0D
    inc  bc                                       ; $4F1F: $03
    rst  $38                                      ; $4F20: $FF
    add  c                                        ; $4F21: $81
    jp   c, $FF18                                 ; $4F22: $DA $18 $FF

    adc  b                                        ; $4F25: $88
    DB   $DD                                      ; $4F26: $DD
    sbc  $DF                                      ; $4F27: $DE $DF
    sbc  $DF                                      ; $4F29: $DE $DF
    sbc  $DF                                      ; $4F2B: $DE $DF
    ldh  [$FF7F], a                               ; $4F2D: $E0 $7F
    rst  $38                                      ; $4F2F: $FF
    add  hl, de                                   ; $4F30: $19
    rst  $38                                      ; $4F31: $FF
    adc  b                                        ; $4F32: $88
    rst  $08                                      ; $4F33: $CF
    ret  c                                        ; $4F34: $D8

    rst  $38                                      ; $4F35: $FF
    rst  $08                                      ; $4F36: $CF
    ret  nc                                       ; $4F37: $D0

    pop  de                                       ; $4F38: $D1
    pop  de                                       ; $4F39: $D1
    jp   nc, $FF18                                ; $4F3A: $D2 $18 $FF

    adc  b                                        ; $4F3D: $88
    DB   $D3                                      ; $4F3E: $D3
    pop  hl                                       ; $4F3F: $E1
    rst  $38                                      ; $4F40: $FF
    add  sp, -$17                                 ; $4F41: $E8 $E9
    ld   [$D6FF], a                               ; $4F43: $EA $FF $D6
    jr   @+$01                                    ; $4F46: $18 $FF

    adc  b                                        ; $4F48: $88
    rst  $10                                      ; $4F49: $D7
    ret  c                                        ; $4F4A: $D8

    rst  $38                                      ; $4F4B: $FF
    rst  $10                                      ; $4F4C: $D7
    rst  $38                                      ; $4F4D: $FF
    ld   [de], a                                  ; $4F4E: $12
    ld   [de], a                                  ; $4F4F: $12
    jp   c, $FF18                                 ; $4F50: $DA $18 $FF

    adc  b                                        ; $4F53: $88
    DB   $D3                                      ; $4F54: $D3
    pop  hl                                       ; $4F55: $E1
    rst  $38                                      ; $4F56: $FF
    dec  bc                                       ; $4F57: $0B
    inc  c                                        ; $4F58: $0C
    dec  c                                        ; $4F59: $0D
    rst  $38                                      ; $4F5A: $FF
    sub  $18                                      ; $4F5B: $D6 $18
    rst  $38                                      ; $4F5D: $FF
    add  d                                        ; $4F5E: $82
    rst  $10                                      ; $4F5F: $D7
    ret  c                                        ; $4F60: $D8

    inc  b                                        ; $4F61: $04
    rst  $38                                      ; $4F62: $FF
    add  d                                        ; $4F63: $82
    push hl                                       ; $4F64: $E5
    jp   c, $FF18                                 ; $4F65: $DA $18 $FF

    add  d                                        ; $4F68: $82
    DB   $D3                                      ; $4F69: $D3
    pop  hl                                       ; $4F6A: $E1
    inc  b                                        ; $4F6B: $04
    rst  $38                                      ; $4F6C: $FF
    add  d                                        ; $4F6D: $82
    ldh  [c], a                                   ; $4F6E: $E2
    sub  $18                                      ; $4F6F: $D6 $18
    rst  $38                                      ; $4F71: $FF
    add  d                                        ; $4F72: $82
    rst  $10                                      ; $4F73: $D7
    ret  c                                        ; $4F74: $D8

    inc  b                                        ; $4F75: $04
    rst  $38                                      ; $4F76: $FF
    add  d                                        ; $4F77: $82
    push hl                                       ; $4F78: $E5
    jp   c, $FF18                                 ; $4F79: $DA $18 $FF

    add  d                                        ; $4F7C: $82
    DB   $D3                                      ; $4F7D: $D3
    pop  hl                                       ; $4F7E: $E1
    inc  b                                        ; $4F7F: $04
    rst  $38                                      ; $4F80: $FF
    add  d                                        ; $4F81: $82
    ldh  [c], a                                   ; $4F82: $E2
    sub  $18                                      ; $4F83: $D6 $18
    rst  $38                                      ; $4F85: $FF
    adc  b                                        ; $4F86: $88
    rst  $10                                      ; $4F87: $D7
    ret  c                                        ; $4F88: $D8

    rst  $38                                      ; $4F89: $FF
    rst  $08                                      ; $4F8A: $CF
    ret  nc                                       ; $4F8B: $D0

    pop  de                                       ; $4F8C: $D1
    pop  de                                       ; $4F8D: $D1
    jp   c, $FF12                                 ; $4F8E: $DA $12 $FF

    nop                                           ; $4F91: $00
    add  c                                        ; $4F92: $81
    push de                                       ; $4F93: $D5
    ld   b, $D6                                   ; $4F94: $06 $D6
    add  c                                        ; $4F96: $81
    rst  $10                                      ; $4F97: $D7
    jr   @+$01                                    ; $4F98: $18 $FF

    add  h                                        ; $4F9A: $84
    jp   nc, $E9E8                                ; $4F9B: $D2 $E8 $E9

    ld   [$D303], a                               ; $4F9E: $EA $03 $D3
    add  c                                        ; $4FA1: $81
    call nc, $FF18                                ; $4FA2: $D4 $18 $FF
    add  c                                        ; $4FA5: $81
    push de                                       ; $4FA6: $D5
    inc  bc                                       ; $4FA7: $03
    sub  $84                                      ; $4FA8: $D6 $84
    ld   [de], a                                  ; $4FAA: $12
    ld   [de], a                                  ; $4FAB: $12
    sub  $D7                                      ; $4FAC: $D6 $D7
    jr   @+$01                                    ; $4FAE: $18 $FF

    add  h                                        ; $4FB0: $84
    jp   nc, $0C0B                                ; $4FB1: $D2 $0B $0C

    dec  c                                        ; $4FB4: $0D
    inc  bc                                       ; $4FB5: $03
    DB   $D3                                      ; $4FB6: $D3
    add  c                                        ; $4FB7: $81
    call nc, $FF18                                ; $4FB8: $D4 $18 $FF
    add  c                                        ; $4FBB: $81
    ret  c                                        ; $4FBC: $D8

    ld   b, $D9                                   ; $4FBD: $06 $D9
    add  c                                        ; $4FBF: $81
    jp   c, $FF7F                                 ; $4FC0: $DA $7F $FF

    add  hl, de                                   ; $4FC3: $19
    rst  $38                                      ; $4FC4: $FF
    add  h                                        ; $4FC5: $84
    rst  $08                                      ; $4FC6: $CF
    pop  de                                       ; $4FC7: $D1
    rst  $38                                      ; $4FC8: $FF
    rst  $08                                      ; $4FC9: $CF
    inc  bc                                       ; $4FCA: $03
    ret  nc                                       ; $4FCB: $D0

    add  c                                        ; $4FCC: $81
    pop  de                                       ; $4FCD: $D1
    jr   @+$01                                    ; $4FCE: $18 $FF

    adc  b                                        ; $4FD0: $88
    jp   nc, $FFD4                                ; $4FD1: $D2 $D4 $FF

    add  sp, -$17                                 ; $4FD4: $E8 $E9
    ld   [$D4D3], a                               ; $4FD6: $EA $D3 $D4
    jr   @+$01                                    ; $4FD9: $18 $FF

    adc  b                                        ; $4FDB: $88
    push de                                       ; $4FDC: $D5
    rst  $10                                      ; $4FDD: $D7
    rst  $38                                      ; $4FDE: $FF
    push de                                       ; $4FDF: $D5
    sub  $12                                      ; $4FE0: $D6 $12
    ld   [de], a                                  ; $4FE2: $12
    rst  $10                                      ; $4FE3: $D7
    jr   @+$01                                    ; $4FE4: $18 $FF

    adc  b                                        ; $4FE6: $88
    jp   nc, $FFD4                                ; $4FE7: $D2 $D4 $FF

    dec  bc                                       ; $4FEA: $0B
    inc  c                                        ; $4FEB: $0C
    dec  c                                        ; $4FEC: $0D
    DB   $DD                                      ; $4FED: $DD
    call nc, $FF18                                ; $4FEE: $D4 $18 $FF
    add  d                                        ; $4FF1: $82
    push de                                       ; $4FF2: $D5
    rst  $10                                      ; $4FF3: $D7
    inc  b                                        ; $4FF4: $04
    rst  $38                                      ; $4FF5: $FF
    add  d                                        ; $4FF6: $82
    push de                                       ; $4FF7: $D5
    rst  $10                                      ; $4FF8: $D7
    jr   @+$01                                    ; $4FF9: $18 $FF

    add  d                                        ; $4FFB: $82
    jp   nc, $04D4                                ; $4FFC: $D2 $D4 $04

    rst  $38                                      ; $4FFF: $FF
    add  d                                        ; $5000: $82
    jp   nc, Jump_000_18D4                        ; $5001: $D2 $D4 $18

    rst  $38                                      ; $5004: $FF
    add  d                                        ; $5005: $82
    push de                                       ; $5006: $D5
    rst  $10                                      ; $5007: $D7
    inc  b                                        ; $5008: $04
    rst  $38                                      ; $5009: $FF
    add  d                                        ; $500A: $82
    push de                                       ; $500B: $D5
    rst  $10                                      ; $500C: $D7
    jr   @+$01                                    ; $500D: $18 $FF

    add  d                                        ; $500F: $82
    jp   nc, $04D4                                ; $5010: $D2 $D4 $04

    rst  $38                                      ; $5013: $FF
    add  d                                        ; $5014: $82
    jp   nc, Jump_000_18D4                        ; $5015: $D2 $D4 $18

    rst  $38                                      ; $5018: $FF
    adc  b                                        ; $5019: $88
    push de                                       ; $501A: $D5
    rst  $10                                      ; $501B: $D7
    rst  $38                                      ; $501C: $FF
    rst  $08                                      ; $501D: $CF
    ret  nc                                       ; $501E: $D0

    ret  nc                                       ; $501F: $D0

    sbc  $D7                                      ; $5020: $DE $D7
    ld   [de], a                                  ; $5022: $12
    rst  $38                                      ; $5023: $FF
    nop                                           ; $5024: $00
    adc  b                                        ; $5025: $88
    rst  $08                                      ; $5026: $CF
    DB   $DD                                      ; $5027: $DD
    sbc  $DD                                      ; $5028: $DE $DD
    sbc  $DD                                      ; $502A: $DE $DD
    sbc  $D1                                      ; $502C: $DE $D1
    jr   @+$01                                    ; $502E: $18 $FF

    adc  b                                        ; $5030: $88
    ret  nc                                       ; $5031: $D0

    add  sp, -$17                                 ; $5032: $E8 $E9
    ld   [$DBDC], a                               ; $5034: $EA $DC $DB
    call c, Call_000_18D2                         ; $5037: $DC $D2 $18
    rst  $38                                      ; $503A: $FF
    adc  b                                        ; $503B: $88
    rst  $08                                      ; $503C: $CF
    DB   $DD                                      ; $503D: $DD
    sbc  $DD                                      ; $503E: $DE $DD
    ld   [de], a                                  ; $5040: $12
    ld   [de], a                                  ; $5041: $12
    sbc  $D1                                      ; $5042: $DE $D1
    jr   @+$01                                    ; $5044: $18 $FF

    adc  b                                        ; $5046: $88
    ret  nc                                       ; $5047: $D0

    dec  bc                                       ; $5048: $0B
    inc  c                                        ; $5049: $0C
    dec  c                                        ; $504A: $0D
    call c, $DCDB                                 ; $504B: $DC $DB $DC
    jp   nc, $FF18                                ; $504E: $D2 $18 $FF

    adc  b                                        ; $5051: $88
    rst  $10                                      ; $5052: $D7
    DB   $D3                                      ; $5053: $D3
    call nc, $D4D3                                ; $5054: $D4 $D3 $D4
    DB   $D3                                      ; $5057: $D3
    call nc, $7FD8                                ; $5058: $D4 $D8 $7F
    rst  $38                                      ; $505B: $FF
    add  hl, de                                   ; $505C: $19
    rst  $38                                      ; $505D: $FF
    adc  b                                        ; $505E: $88
    push de                                       ; $505F: $D5
    sub  $FF                                      ; $5060: $D6 $FF
    push de                                       ; $5062: $D5
    DB   $D3                                      ; $5063: $D3
    call nc, $D6D3                                ; $5064: $D4 $D3 $D6
    jr   @+$01                                    ; $5067: $18 $FF

    adc  b                                        ; $5069: $88
    rst  $08                                      ; $506A: $CF
    pop  de                                       ; $506B: $D1
    rst  $38                                      ; $506C: $FF
    add  sp, -$17                                 ; $506D: $E8 $E9
    ld   [$D1DE], a                               ; $506F: $EA $DE $D1
    jr   @+$01                                    ; $5072: $18 $FF

    adc  b                                        ; $5074: $88
    ret  nc                                       ; $5075: $D0

    jp   nc, $D0FF                                ; $5076: $D2 $FF $D0

    DB   $DB                                      ; $5079: $DB
    ld   [de], a                                  ; $507A: $12
    ld   [de], a                                  ; $507B: $12
    jp   nc, $FF18                                ; $507C: $D2 $18 $FF

    adc  b                                        ; $507F: $88
    rst  $08                                      ; $5080: $CF
    pop  de                                       ; $5081: $D1
    rst  $38                                      ; $5082: $FF
    dec  bc                                       ; $5083: $0B
    inc  c                                        ; $5084: $0C
    dec  c                                        ; $5085: $0D
    rst  $08                                      ; $5086: $CF
    pop  de                                       ; $5087: $D1
    jr   @+$01                                    ; $5088: $18 $FF

    add  d                                        ; $508A: $82
    ret  nc                                       ; $508B: $D0

    jp   nc, $FF04                                ; $508C: $D2 $04 $FF

    add  d                                        ; $508F: $82
    ret  nc                                       ; $5090: $D0

    jp   nc, $FF18                                ; $5091: $D2 $18 $FF

    add  d                                        ; $5094: $82
    rst  $08                                      ; $5095: $CF
    pop  de                                       ; $5096: $D1
    inc  b                                        ; $5097: $04
    rst  $38                                      ; $5098: $FF
    add  d                                        ; $5099: $82
    rst  $08                                      ; $509A: $CF
    pop  de                                       ; $509B: $D1
    jr   @+$01                                    ; $509C: $18 $FF

    add  d                                        ; $509E: $82
    ret  nc                                       ; $509F: $D0

    jp   nc, $FF04                                ; $50A0: $D2 $04 $FF

    add  d                                        ; $50A3: $82
    ret  nc                                       ; $50A4: $D0

    jp   nc, $FF18                                ; $50A5: $D2 $18 $FF

    add  d                                        ; $50A8: $82
    rst  $08                                      ; $50A9: $CF
    pop  de                                       ; $50AA: $D1
    inc  b                                        ; $50AB: $04
    rst  $38                                      ; $50AC: $FF
    add  d                                        ; $50AD: $82
    rst  $08                                      ; $50AE: $CF
    pop  de                                       ; $50AF: $D1
    jr   @+$01                                    ; $50B0: $18 $FF

    adc  b                                        ; $50B2: $88
    ret  nc                                       ; $50B3: $D0

    jp   nc, $D5FF                                ; $50B4: $D2 $FF $D5

    DB   $D3                                      ; $50B7: $D3
    call nc, $D2D9                                ; $50B8: $D4 $D9 $D2
    ld   [de], a                                  ; $50BB: $12
    rst  $38                                      ; $50BC: $FF
    nop                                           ; $50BD: $00
    adc  b                                        ; $50BE: $88
    call nc, $D7D6                                ; $50BF: $D4 $D6 $D7
    rst  $18                                      ; $50C2: $DF
    DB   $DD                                      ; $50C3: $DD
    rst  $18                                      ; $50C4: $DF
    reti                                          ; $50C5: $D9


    push de                                       ; $50C6: $D5
    jr   @+$01                                    ; $50C7: $18 $FF

    adc  b                                        ; $50C9: $88
    call nc, $E9E8                                ; $50CA: $D4 $E8 $E9
    ld   [$D7DF], a                               ; $50CD: $EA $DF $D7
    DB   $DD                                      ; $50D0: $DD
    push de                                       ; $50D1: $D5
    jr   @+$01                                    ; $50D2: $18 $FF

    adc  b                                        ; $50D4: $88
    call nc, $DDDA                                ; $50D5: $D4 $DA $DD
    sbc  $12                                      ; $50D8: $DE $12
    ld   [de], a                                  ; $50DA: $12
    rst  $18                                      ; $50DB: $DF
    push de                                       ; $50DC: $D5
    jr   @+$01                                    ; $50DD: $18 $FF

    adc  b                                        ; $50DF: $88
    call nc, $0C0B                                ; $50E0: $D4 $0B $0C
    dec  c                                        ; $50E3: $0D
    ret  c                                        ; $50E4: $D8

    sub  $D7                                      ; $50E5: $D6 $D7
    push de                                       ; $50E7: $D5
    jr   @+$01                                    ; $50E8: $18 $FF

    add  c                                        ; $50EA: $81
    DB   $D3                                      ; $50EB: $D3
    ld   b, $D0                                   ; $50EC: $06 $D0
    add  c                                        ; $50EE: $81
    jp   nc, $FF7F                                ; $50EF: $D2 $7F $FF

    add  hl, de                                   ; $50F2: $19
    rst  $38                                      ; $50F3: $FF
    add  h                                        ; $50F4: $84
    rst  $08                                      ; $50F5: $CF
    ldh  [$FFDF], a                               ; $50F6: $E0 $DF
    ldh  [c], a                                   ; $50F8: $E2
    inc  bc                                       ; $50F9: $03
    ret  nc                                       ; $50FA: $D0

    add  c                                        ; $50FB: $81
    pop  de                                       ; $50FC: $D1
    jr   @+$01                                    ; $50FD: $18 $FF

    adc  b                                        ; $50FF: $88
    call nc, $FFE1                                ; $5100: $D4 $E1 $FF
    add  sp, -$17                                 ; $5103: $E8 $E9
    ld   [$D5DF], a                               ; $5105: $EA $DF $D5
    jr   @+$01                                    ; $5108: $18 $FF

    adc  b                                        ; $510A: $88
    call nc, $FFE1                                ; $510B: $D4 $E1 $FF
    DB   $E4                                      ; $510E: $E4
    jp   c, Jump_000_1212                         ; $510F: $DA $12 $12

    push de                                       ; $5112: $D5
    jr   @+$01                                    ; $5113: $18 $FF

    adc  b                                        ; $5115: $88
    call nc, $FFE1                                ; $5116: $D4 $E1 $FF
    dec  bc                                       ; $5119: $0B
    inc  c                                        ; $511A: $0C
    dec  c                                        ; $511B: $0D
    DB   $E3                                      ; $511C: $E3
    push de                                       ; $511D: $D5
    jr   @+$01                                    ; $511E: $18 $FF

    add  d                                        ; $5120: $82
    call nc, Call_000_04E1                        ; $5121: $D4 $E1 $04
    rst  $38                                      ; $5124: $FF
    add  d                                        ; $5125: $82
    call nc, $18D5                                ; $5126: $D4 $D5 $18
    rst  $38                                      ; $5129: $FF
    add  d                                        ; $512A: $82
    call nc, Call_000_04E1                        ; $512B: $D4 $E1 $04
    rst  $38                                      ; $512E: $FF
    add  d                                        ; $512F: $82
    call nc, $18D5                                ; $5130: $D4 $D5 $18
    rst  $38                                      ; $5133: $FF
    add  d                                        ; $5134: $82
    call nc, Call_000_04E1                        ; $5135: $D4 $E1 $04
    rst  $38                                      ; $5138: $FF
    add  d                                        ; $5139: $82
    call nc, $18D5                                ; $513A: $D4 $D5 $18
    rst  $38                                      ; $513D: $FF
    add  d                                        ; $513E: $82
    call nc, Call_000_04E1                        ; $513F: $D4 $E1 $04
    rst  $38                                      ; $5142: $FF
    add  d                                        ; $5143: $82
    call nc, $18D5                                ; $5144: $D4 $D5 $18
    rst  $38                                      ; $5147: $FF
    adc  b                                        ; $5148: $88
    call nc, $FFE1                                ; $5149: $D4 $E1 $FF
    rst  $08                                      ; $514C: $CF
    ret  nc                                       ; $514D: $D0

    ret  nc                                       ; $514E: $D0

    jp   nc, Jump_000_12D5                        ; $514F: $D2 $D5 $12

    rst  $38                                      ; $5152: $FF
    nop                                           ; $5153: $00
    adc  b                                        ; $5154: $88
    ret  nc                                       ; $5155: $D0

    pop  de                                       ; $5156: $D1
    jp   nc, $D2D1                                ; $5157: $D2 $D1 $D2

    DB   $D3                                      ; $515A: $D3
    call nc, $18D5                                ; $515B: $D4 $D5 $18
    rst  $38                                      ; $515E: $FF
    adc  b                                        ; $515F: $88
    rst  $08                                      ; $5160: $CF
    add  sp, -$17                                 ; $5161: $E8 $E9
    ld   [$D2D1], a                               ; $5163: $EA $D1 $D2
    DB   $D3                                      ; $5166: $D3
    call nc, $FF18                                ; $5167: $D4 $18 $FF
    adc  b                                        ; $516A: $88
    ret  nc                                       ; $516B: $D0

    pop  de                                       ; $516C: $D1
    jp   nc, $12D1                                ; $516D: $D2 $D1 $12

    ld   [de], a                                  ; $5170: $12
    call nc, $18D5                                ; $5171: $D4 $D5 $18
    rst  $38                                      ; $5174: $FF
    adc  b                                        ; $5175: $88
    rst  $08                                      ; $5176: $CF
    dec  bc                                       ; $5177: $0B
    inc  c                                        ; $5178: $0C
    dec  c                                        ; $5179: $0D
    pop  de                                       ; $517A: $D1
    jp   nc, $D4D3                                ; $517B: $D2 $D3 $D4

    jr   @+$01                                    ; $517E: $18 $FF

    adc  b                                        ; $5180: $88
    ret  nc                                       ; $5181: $D0

    DB   $DB                                      ; $5182: $DB
    rst  $38                                      ; $5183: $FF
    DB   $D3                                      ; $5184: $D3
    call nc, $DAFF                                ; $5185: $D4 $FF $DA
    rst  $10                                      ; $5188: $D7
    ld   a, a                                     ; $5189: $7F
    rst  $38                                      ; $518A: $FF
    add  hl, de                                   ; $518B: $19
    rst  $38                                      ; $518C: $FF
    adc  b                                        ; $518D: $88
    ret  nc                                       ; $518E: $D0

    ret  c                                        ; $518F: $D8

    rst  $38                                      ; $5190: $FF
    DB   $D3                                      ; $5191: $D3
    call nc, $D9FF                                ; $5192: $D4 $FF $D9
    rst  $10                                      ; $5195: $D7
    jr   @+$01                                    ; $5196: $18 $FF

    adc  b                                        ; $5198: $88
    rst  $08                                      ; $5199: $CF
    ldh  [c], a                                   ; $519A: $E2
    rst  $38                                      ; $519B: $FF
    add  sp, -$17                                 ; $519C: $E8 $E9
    ld   [$D4D3], a                               ; $519E: $EA $D3 $D4
    jr   @+$01                                    ; $51A1: $18 $FF

    adc  b                                        ; $51A3: $88
    ret  nc                                       ; $51A4: $D0

    DB   $E3                                      ; $51A5: $E3
    rst  $38                                      ; $51A6: $FF
    pop  de                                       ; $51A7: $D1
    jp   nc, Jump_000_1212                        ; $51A8: $D2 $12 $12

    push de                                       ; $51AB: $D5
    jr   @+$01                                    ; $51AC: $18 $FF

    adc  b                                        ; $51AE: $88
    rst  $08                                      ; $51AF: $CF
    ldh  [c], a                                   ; $51B0: $E2
    rst  $38                                      ; $51B1: $FF
    dec  bc                                       ; $51B2: $0B
    inc  c                                        ; $51B3: $0C
    dec  c                                        ; $51B4: $0D
    DB   $D3                                      ; $51B5: $D3
    call nc, $FF18                                ; $51B6: $D4 $18 $FF
    add  d                                        ; $51B9: $82
    ret  nc                                       ; $51BA: $D0

    DB   $E3                                      ; $51BB: $E3
    inc  b                                        ; $51BC: $04
    rst  $38                                      ; $51BD: $FF
    add  d                                        ; $51BE: $82
    DB   $E4                                      ; $51BF: $E4
    push de                                       ; $51C0: $D5
    jr   @+$01                                    ; $51C1: $18 $FF

    add  d                                        ; $51C3: $82
    rst  $08                                      ; $51C4: $CF
    ldh  [c], a                                   ; $51C5: $E2
    inc  b                                        ; $51C6: $04
    rst  $38                                      ; $51C7: $FF
    add  d                                        ; $51C8: $82
    DB   $D3                                      ; $51C9: $D3
    call nc, $FF18                                ; $51CA: $D4 $18 $FF
    add  d                                        ; $51CD: $82
    ret  nc                                       ; $51CE: $D0

    DB   $E3                                      ; $51CF: $E3
    inc  b                                        ; $51D0: $04
    rst  $38                                      ; $51D1: $FF
    add  d                                        ; $51D2: $82
    DB   $E4                                      ; $51D3: $E4
    push de                                       ; $51D4: $D5
    jr   @+$01                                    ; $51D5: $18 $FF

    add  d                                        ; $51D7: $82
    rst  $08                                      ; $51D8: $CF
    ldh  [c], a                                   ; $51D9: $E2
    inc  b                                        ; $51DA: $04
    rst  $38                                      ; $51DB: $FF
    add  d                                        ; $51DC: $82
    DB   $D3                                      ; $51DD: $D3
    call nc, $FF18                                ; $51DE: $D4 $18 $FF
    adc  b                                        ; $51E1: $88
    ret  nc                                       ; $51E2: $D0

    DB   $E3                                      ; $51E3: $E3
    rst  $38                                      ; $51E4: $FF
    pop  de                                       ; $51E5: $D1
    jp   nc, $D4D3                                ; $51E6: $D2 $D3 $D4

    push de                                       ; $51E9: $D5
    ld   [de], a                                  ; $51EA: $12
    rst  $38                                      ; $51EB: $FF
    nop                                           ; $51EC: $00

    DB   $84, $D8, $ED, $EE, $EF, $03, $DF, $81, $DB, $18, $FF, $88, $D9, $DF, $CF, $DF
    DB   $01, $10, $01, $DC, $18, $FF, $84, $D8, $ED, $0E, $0F, $03, $DF, $81, $DB, $18
    DB   $FF, $81, $D9, $05, $DF, $82, $00, $DC, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6
    DB   $D5, $D6, $D7, $7F, $FF, $19, $FF, $88, $D0, $D1, $D2, $D1, $D2, $D1, $D2, $D3
    DB   $18, $FF, $81, $D8, $04, $DF, $83, $DE, $CF, $DB, $18, $FF, $88, $D9, $13, $DF
    DB   $00, $14, $00, $00, $DC, $18, $FF, $84, $D8, $DF, $DA, $DD, $03, $DF, $81, $DB
    DB   $18, $FF, $88, $D9, $ED, $F0, $F1, $DF, $DF, $01, $DC, $18, $FF, $81, $D8, $06
    DB   $DF, $81, $DB, $18, $FF, $88, $D9, $0B, $0C, $0D, $DF, $DF, $01, $DC, $18, $FF
    DB   $88, $D8, $DF, $DF, $DE, $CF, $DF, $DF, $DB, $18, $FF, $88, $D9, $DF, $CF, $DF
    DB   $DF, $DA, $DD, $DC, $12, $FF, $00, $88, $D7, $ED, $EE, $EF, $FF, $FF, $DC, $D9
    DB   $18, $FF, $88, $D8, $DD, $FF, $FF, $02, $10, $01, $DA, $18, $FF, $84, $D7, $ED
    DB   $0E, $0F, $03, $FF, $81, $D9, $18, $FF, $88, $D8, $DF, $E0, $FF, $DF, $E0, $00
    DB   $DA, $18, $FF, $88, $D3, $D4, $D5, $D4, $D5, $D4, $D5, $D6, $7F, $FF, $19, $FF
    DB   $88, $CF, $D0, $D1, $D0, $D1, $D0, $D1, $E3, $18, $FF, $88, $D7, $FF, $E1, $E2
    DB   $E1, $E2, $FF, $D9, $18, $FF, $88, $D8, $13, $FF, $00, $14, $00, $00, $DA, $18
    DB   $FF, $81, $D7, $06, $FF, $81, $D9, $18, $FF, $88, $D8, $ED, $F0, $F1, $FF, $FF
    DB   $00, $DA, $18, $FF, $82, $D7, $DE, $04, $FF, $82, $DC, $D9, $18, $FF, $88, $D8
    DB   $0B, $0C, $0D, $FF, $FF, $02, $DA, $18, $FF, $82, $D7, $DD, $04, $FF, $82, $DB
    DB   $D9, $18, $FF, $82, $D8, $DE, $04, $FF, $82, $DC, $DA, $12, $FF, $00, $84, $DA
    DB   $ED, $EE, $EF, $03, $DF, $81, $DD, $18, $FF, $88, $D8, $DF, $CF, $DF, $03, $10
    DB   $01, $DB, $18, $FF, $84, $D9, $ED, $0E, $0F, $03, $DF, $81, $DC, $18, $FF, $81
    DB   $DA, $05, $DF, $82, $00, $DD, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6
    DB   $D7, $7F, $FF, $19, $FF, $88, $D0, $D1, $D2, $D1, $D2, $D1, $D2, $D3, $18, $FF
    DB   $81, $D8, $04, $DF, $83, $DE, $DF, $DB, $18, $FF, $88, $D9, $13, $DF, $00, $14
    DB   $00, $00, $DC, $18, $FF, $81, $DA, $06, $DF, $81, $DD, $18, $FF, $88, $D8, $ED
    DB   $F0, $F1, $DF, $DF, $01, $DB, $18, $FF, $81, $D9, $06, $DF, $81, $DC, $18, $FF
    DB   $88, $DA, $0B, $0C, $0D, $DF, $DF, $03, $DD, $18, $FF, $81, $D8, $03, $DF, $84
    DB   $E4, $E5, $DF, $DB, $18, $FF, $88, $D9, $DF, $CF, $DF, $E6, $E7, $DF, $DC, $12
    DB   $FF, $00, $88, $D9, $ED, $EE, $EF, $DB, $DA, $DB, $DC, $18, $FF, $88, $DE, $DF
    DB   $E0, $DF, $04, $10, $01, $E1, $18, $FF, $88, $D4, $ED, $0E, $0F, $D6, $D5, $D6
    DB   $D7, $18, $FF, $88, $D9, $DA, $DB, $DA, $DB, $DA, $00, $DC, $18, $FF, $88, $E3
    DB   $E4, $E5, $E4, $E5, $E4, $E5, $E6, $7F, $FF, $19, $FF, $88, $CF, $D0, $D1, $D0
    DB   $D1, $D0, $D1, $D3, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6, $D7, $18
    DB   $FF, $88, $D9, $13, $DB, $00, $14, $00, $00, $DC, $18, $FF, $88, $DE, $DF, $E0
    DB   $DF, $E0, $DF, $E0, $E1, $18, $FF, $88, $D4, $ED, $F0, $F1, $D5, $D6, $00, $D7
    DB   $18, $FF, $88, $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $18, $FF, $88, $DE, $0B
    DB   $0C, $0D, $E0, $DF, $04, $E1, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6
    DB   $D7, $18, $FF, $88, $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $12, $FF, $00, $88
    DB   $D9, $ED, $EE, $EF, $DB, $DA, $DB, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF, $05
    DB   $10, $01, $E1, $18, $FF, $88, $D4, $ED, $0E, $0F, $D6, $D5, $D6, $D7, $18, $FF
    DB   $88, $D9, $DA, $DB, $DA, $DB, $DA, $00, $DC, $18, $FF, $88, $E3, $E4, $E5, $E4
    DB   $E5, $E4, $E5, $E6, $7F, $FF, $19, $FF, $88, $CF, $D0, $D1, $D2, $D0, $D1, $D2
    DB   $D3, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6, $D7, $18, $FF, $88, $D9
    DB   $13, $DB, $00, $14, $00, $00, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF, $E0, $DF
    DB   $E0, $E1, $18, $FF, $88, $D4, $ED, $F0, $F1, $D5, $D6, $00, $D7, $18, $FF, $88
    DB   $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $18, $FF, $88, $DE, $0B, $0C, $0D, $E0
    DB   $DF, $05, $E1, $18, $FF, $88, $D4, $D5, $D6, $D5, $D6, $D5, $D6, $D7, $18, $FF
    DB   $88, $D9, $DA, $DB, $DA, $DB, $DA, $DB, $DC, $12, $FF, $00, $84, $D3, $ED, $EE
    DB   $EF, $03, $FF, $81, $D6, $18, $FF, $81, $D7, $03, $FF, $84, $06, $10, $01, $DA
    DB   $18, $FF, $88, $D3, $ED, $0E, $0F, $FF, $E3, $FF, $D6, $18, $FF, $81, $D7, $05
    DB   $FF, $82, $00, $DA, $18, $FF, $88, $DD, $DE, $DF, $DE, $DF, $DE, $DF, $E0, $7F
    DB   $FF, $19, $FF, $88, $CF, $D0, $D1, $D0, $D1, $D0, $D1, $D2, $18, $FF, $88, $D3
    DB   $D4, $D5, $D4, $D5, $D4, $D5, $D6, $18, $FF, $88, $D7, $13, $FF, $00, $14, $00
    DB   $00, $DA, $18, $FF, $81, $D3, $04, $FF, $83, $E3, $FF, $D6, $18, $FF, $88, $D7
    DB   $ED, $F0, $F1, $FF, $FF, $01, $DA, $18, $FF, $81, $D3, $03, $FF, $84, $E4, $FF
    DB   $FF, $D6, $18, $FF, $88, $D7, $0B, $0C, $0D, $FF, $FF, $06, $DA, $18, $FF, $83
    DB   $D3, $FF, $E3, $04, $FF, $81, $D6, $18, $FF, $81, $D7, $04, $FF, $83, $E3, $FF
    DB   $DA, $12, $FF, $00, $88, $D0, $0B, $DC, $DD, $ED, $EE, $EF, $D5, $18, $FF, $88
    DB   $CF, $D0, $D1, $D2, $D1, $D2, $D3, $D4, $18, $FF, $88, $D0, $ED, $DE, $DF, $D2
    DB   $D3, $D4, $D5, $18, $FF, $88, $CF, $D0, $D1, $D2, $D1, $D2, $00, $D4, $18, $FF
    DB   $88, $D0, $DB, $FF, $D3, $D4, $FF, $DA, $D7, $7F, $FF, $19, $FF, $88, $D0, $D8
    DB   $FF, $D3, $D4, $FF, $D9, $D7, $18, $FF, $88, $CF, $E0, $D1, $00, $E1, $00, $00
    DB   $D4, $18, $FF, $88, $15, $16, $D2, $D1, $D2, $D3, $D4, $D5, $18, $FF, $81, $17
    DB   $06, $10, $81, $17, $18, $FF, $82, $D0, $E3, $04, $FF, $82, $E4, $D5, $18, $FF
    DB   $82, $CF, $E2, $04, $FF, $82, $D3, $D4, $18, $FF, $82, $D0, $E3, $04, $FF, $82
    DB   $E4, $D5, $18, $FF, $82, $CF, $E2, $04, $FF, $82, $D3, $D4, $18, $FF, $88, $D0
    DB   $D1, $D2, $D1, $D2, $D3, $D4, $D5, $12, $FF, $00

    adc  b                                        ; $5617: $88
    ret  c                                        ; $5618: $D8

    DB   $ED                                      ; $5619: $ED
    xor  $EF                                      ; $561A: $EE $EF
    rst  $18                                      ; $561C: $DF
    nop                                           ; $561D: $00
    rst  $18                                      ; $561E: $DF
    DB   $DB                                      ; $561F: $DB
    jr   @+$01                                    ; $5620: $18 $FF

    adc  b                                        ; $5622: $88
    reti                                          ; $5623: $D9


    rst  $18                                      ; $5624: $DF
    rst  $08                                      ; $5625: $CF
    rst  $18                                      ; $5626: $DF
    DB   $DD                                      ; $5627: $DD
    rst  $18                                      ; $5628: $DF
    rst  $18                                      ; $5629: $DF
    call c, $FF18                                 ; $562A: $DC $18 $FF
    adc  b                                        ; $562D: $88
    ret  c                                        ; $562E: $D8

    DB   $FC                                      ; $562F: $FC
    DB   $FD                                      ; $5630: $FD
    cp   $0B                                      ; $5631: $FE $0B
    inc  c                                        ; $5633: $0C
    dec  c                                        ; $5634: $0D
    DB   $DB                                      ; $5635: $DB
    jr   @+$01                                    ; $5636: $18 $FF

    add  c                                        ; $5638: $81
    reti                                          ; $5639: $D9


    inc  bc                                       ; $563A: $03
    rst  $18                                      ; $563B: $DF
    add  h                                        ; $563C: $84
    ldh  a, [c]                                   ; $563D: $F2
    di                                            ; $563E: $F3
    DB   $F4                                      ; $563F: $F4
    call c, $FF18                                 ; $5640: $DC $18 $FF
    adc  b                                        ; $5643: $88
    call nc, $D6D5                                ; $5644: $D4 $D5 $D6
    push de                                       ; $5647: $D5
    sub  $D5                                      ; $5648: $D6 $D5
    sub  $D7                                      ; $564A: $D6 $D7
    ld   a, a                                     ; $564C: $7F
    rst  $38                                      ; $564D: $FF
    add  hl, de                                   ; $564E: $19
    rst  $38                                      ; $564F: $FF
    adc  b                                        ; $5650: $88
    dec  d                                        ; $5651: $15
    ld   d, $D2                                   ; $5652: $16 $D2
    pop  de                                       ; $5654: $D1
    jp   nc, $D2D1                                ; $5655: $D2 $D1 $D2

    DB   $D3                                      ; $5658: $D3
    jr   @+$01                                    ; $5659: $18 $FF

    add  c                                        ; $565B: $81
    rla                                           ; $565C: $17
    ld   b, $10                                   ; $565D: $06 $10
    add  c                                        ; $565F: $81
    rla                                           ; $5660: $17
    jr   @+$01                                    ; $5661: $18 $FF

    add  d                                        ; $5663: $82
    ld   c, $0F                                   ; $5664: $0E $0F
    dec  b                                        ; $5666: $05
    rst  $18                                      ; $5667: $DF
    add  c                                        ; $5668: $81
    call c, $FF18                                 ; $5669: $DC $18 $FF
    add  c                                        ; $566C: $81
    rla                                           ; $566D: $17
    ld   b, $10                                   ; $566E: $06 $10
    add  c                                        ; $5670: $81
    rla                                           ; $5671: $17
    jr   @+$01                                    ; $5672: $18 $FF

    add  d                                        ; $5674: $82
    reti                                          ; $5675: $D9


    call c, $FF04                                 ; $5676: $DC $04 $FF
    add  d                                        ; $5679: $82
    reti                                          ; $567A: $D9


    call c, $FF18                                 ; $567B: $DC $18 $FF
    add  d                                        ; $567E: $82
    ret  c                                        ; $567F: $D8

    DB   $DB                                      ; $5680: $DB
    inc  b                                        ; $5681: $04
    rst  $38                                      ; $5682: $FF
    add  d                                        ; $5683: $82
    ret  c                                        ; $5684: $D8

    DB   $DB                                      ; $5685: $DB
    jr   @+$01                                    ; $5686: $18 $FF

    add  d                                        ; $5688: $82
    reti                                          ; $5689: $D9


    call c, $FF04                                 ; $568A: $DC $04 $FF
    add  d                                        ; $568D: $82
    reti                                          ; $568E: $D9


    call c, $FF18                                 ; $568F: $DC $18 $FF
    add  d                                        ; $5692: $82
    ret  c                                        ; $5693: $D8

    DB   $DB                                      ; $5694: $DB
    inc  b                                        ; $5695: $04
    rst  $38                                      ; $5696: $FF
    add  d                                        ; $5697: $82
    ret  c                                        ; $5698: $D8

    DB   $DB                                      ; $5699: $DB
    jr   @+$01                                    ; $569A: $18 $FF

    adc  b                                        ; $569C: $88
    reti                                          ; $569D: $D9


    pop  de                                       ; $569E: $D1
    jp   nc, $D2D1                                ; $569F: $D2 $D1 $D2

    pop  de                                       ; $56A2: $D1
    jp   nc, $12DC                                ; $56A3: $D2 $DC $12

    rst  $38                                      ; $56A6: $FF
    nop                                           ; $56A7: $00

    DB   $88, $D7, $ED, $EE, $EF, $FF, $01, $DC, $D9, $18, $FF, $81, $D8, $05, $FF, $82
    DB   $DB, $DA, $18, $FF, $88, $D7, $FC, $FD, $FE, $0B, $0C, $0D, $D9, $18, $FF, $88
    DB   $D8, $DE, $DF, $E0, $F2, $F3, $F4, $DA, $18, $FF, $88, $D3, $D4, $D5, $D4, $D5
    DB   $D4, $D5, $D6, $7F, $FF, $19, $FF, $88, $15, $16, $D1, $D0, $D1, $D0, $D1, $E3
    DB   $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $88, $0E, $0F, $DF, $E0, $DF
    DB   $FF, $DC, $D9, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82, $D8, $DA
    DB   $04, $FF, $82, $D8, $DA, $18, $FF, $82, $D7, $D9, $04, $FF, $82, $D7, $D9, $18
    DB   $FF, $82, $D8, $DA, $04, $FF, $82, $D8, $DA, $18, $FF, $82, $D7, $D9, $04, $FF
    DB   $82, $D7, $D9, $18, $FF, $88, $D8, $E5, $D1, $D0, $D1, $D0, $E4, $DA, $12, $FF
    DB   $00, $88, $DA, $ED, $EE, $EF, $DF, $02, $DF, $DD, $18, $FF, $83, $D8, $DF, $CF
    DB   $04, $DF, $81, $DB, $18, $FF, $88, $D9, $FC, $FD, $FE, $0B, $0C, $0D, $DC, $18
    DB   $FF, $81, $DA, $03, $DF, $84, $F2, $F3, $F4, $DD, $18, $FF, $88, $D4, $D5, $D6
    DB   $D5, $D6, $D5, $D6, $D7, $7F, $FF, $19, $FF, $88, $15, $16, $D2, $D1, $D2, $D1
    DB   $D2, $D3, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82, $0E, $0F, $03
    DB   $DF, $83, $DE, $DF, $DC, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82
    DB   $D0, $D3, $04, $FF, $82, $D0, $D3, $18, $FF, $82, $D9, $DC, $04, $FF, $82, $D9
    DB   $DC, $18, $FF, $82, $DA, $DD, $04, $FF, $82, $DA, $DD, $18, $FF, $82, $D4, $D7
    DB   $04, $FF, $82, $D4, $D7, $18, $FF, $88, $D0, $D1, $D2, $D1, $D2, $D1, $D2, $D3
    DB   $12, $FF, $00, $88, $CF, $ED, $EE, $EF, $FF, $03, $D5, $D3, $18, $FF, $88, $D0
    DB   $D2, $FF, $FF, $DD, $FF, $D6, $D4, $18, $FF, $88, $CF, $FC, $FD, $FE, $0B, $0C
    DB   $0D, $D3, $18, $FF, $88, $D0, $D2, $DD, $FF, $F2, $F3, $F4, $D4, $18, $FF, $88
    DB   $D8, $DE, $DF, $DE, $DF, $DE, $DF, $D9, $7F, $FF, $19, $FF, $88, $15, $16, $DC
    DB   $DB, $DC, $DB, $DC, $DA, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $88
    DB   $0E, $0F, $FF, $DD, $FF, $FF, $DD, $D3, $18, $FF, $81, $17, $06, $10, $81, $17
    DB   $18, $FF, $82, $CF, $E2, $04, $FF, $82, $E0, $D3, $18, $FF, $82, $D0, $E3, $04
    DB   $FF, $82, $E1, $D4, $18, $FF, $82, $CF, $E2, $04, $FF, $82, $E0, $D3, $18, $FF
    DB   $82, $D0, $E3, $04, $FF, $82, $E1, $D4, $18, $FF, $88, $CF, $E4, $DC, $DB, $DC
    DB   $DB, $E5, $D3, $12, $FF, $00, $88, $D9, $ED, $EE, $EF, $DA, $04, $DB, $DC, $18
    DB   $FF, $88, $DE, $DF, $E0, $DF, $E0, $DF, $E0, $E1, $18, $FF, $88, $D4, $FC, $FD
    DB   $FE, $0B, $0C, $0D, $D7, $18, $FF, $88, $D9, $DA, $DB, $DA, $F2, $F3, $F4, $DC
    DB   $18, $FF, $88, $E3, $E4, $E5, $E4, $E5, $E4, $E5, $E6, $7F, $FF, $19, $FF, $88
    DB   $15, $16, $D1, $D0, $D1, $D0, $D1, $D3, $18, $FF, $81, $17, $06, $10, $81, $17
    DB   $18, $FF, $88, $0E, $0F, $DB, $DA, $DB, $DA, $DB, $DC, $18, $FF, $81, $17, $06
    DB   $10, $81, $17, $18, $FF, $82, $D4, $D7, $04, $FF, $82, $D4, $D7, $18, $FF, $82
    DB   $D9, $DC, $04, $FF, $82, $D9, $DC, $18, $FF, $82, $DE, $E1, $04, $FF, $82, $DE
    DB   $E1, $18, $FF, $82, $D4, $D7, $04, $FF, $82, $D4, $D7, $18, $FF, $88, $D9, $D2
    DB   $D1, $D0, $D1, $D0, $D8, $DC, $12, $FF, $00, $88, $D9, $ED, $EE, $EF, $DB, $05
    DB   $DB, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF, $E0, $DF, $E0, $E1, $18, $FF, $88
    DB   $D4, $FC, $FD, $FE, $0B, $0C, $0D, $D7, $18, $FF, $88, $D9, $DA, $DB, $DA, $F2
    DB   $F3, $F4, $DC, $18, $FF, $88, $E3, $E4, $E5, $E4, $E5, $E4, $E5, $E6, $7F, $FF
    DB   $19, $FF, $88, $15, $16, $D2, $D1, $D2, $D1, $D2, $D3, $18, $FF, $81, $17, $06
    DB   $10, $81, $17, $18, $FF, $88, $0E, $0F, $DB, $DA, $DB, $DA, $DB, $DC, $18, $FF
    DB   $81, $17, $06, $10, $81, $17, $18, $FF, $82, $D4, $D7, $04, $FF, $82, $D4, $D7
    DB   $18, $FF, $82, $D9, $DC, $04, $FF, $82, $D9, $DC, $18, $FF, $82, $DE, $E1, $04
    DB   $FF, $82, $DE, $E1, $18, $FF, $82, $D4, $D7, $04, $FF, $82, $D4, $D7, $18, $FF
    DB   $88, $D9, $DC, $D2, $D1, $D2, $D1, $D8, $DC, $12, $FF, $00, $88, $D9, $ED, $EE
    DB   $EF, $DB, $06, $DB, $DC, $18, $FF, $88, $DE, $DF, $E0, $DF, $E0, $DF, $E0, $E1
    DB   $18, $FF, $88, $D4, $FC, $FD, $FE, $0B, $0C, $0D, $D7, $18, $FF, $88, $D9, $DA
    DB   $DB, $DA, $F2, $F3, $F4, $DC, $18, $FF, $88, $E3, $E4, $E5, $E4, $E5, $E4, $E5
    DB   $E6, $7F, $FF, $19, $FF, $88, $15, $16, $D2, $D1, $D2, $D1, $D2, $D3, $18, $FF
    DB   $81, $17, $06, $10, $81, $17, $18, $FF, $88, $0E, $0F, $DB, $DA, $DB, $DA, $DB
    DB   $DC, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82, $D4, $D7, $04, $FF
    DB   $82, $D4, $D7, $18, $FF, $82, $D9, $DC, $04, $FF, $82, $D9, $DC, $18, $FF, $82
    DB   $DE, $E1, $04, $FF, $82, $DE, $E1, $18, $FF, $82, $D4, $D7, $04, $FF, $82, $D4
    DB   $D7, $18, $FF, $88, $CF, $D2, $D2, $D1, $D2, $D1, $D2, $D3, $12, $FF, $00, $88
    DB   $D3, $ED, $EE, $EF, $FF, $07, $FF, $D6, $18, $FF, $81, $D7, $03, $FF, $84, $E4
    DB   $FF, $FF, $DA, $18, $FF, $88, $D3, $FC, $FD, $FE, $0B, $0C, $0D, $D6, $18, $FF
    DB   $81, $D7, $03, $FF, $84, $F2, $F3, $F4, $DA, $18, $FF, $88, $DD, $DE, $DF, $DE
    DB   $DF, $DE, $DF, $E0, $7F, $FF, $19, $FF, $88, $15, $16, $D1, $D0, $D1, $D0, $D1
    DB   $D2, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $84, $0E, $0F, $FF, $E3
    DB   $03, $FF, $81, $DA, $18, $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82, $D7
    DB   $D8, $04, $FF, $82, $E5, $DA, $18, $FF, $82, $D3, $E1, $04, $FF, $82, $E2, $D6
    DB   $18, $FF, $82, $D7, $D8, $04, $FF, $82, $E5, $DA, $18, $FF, $82, $D3, $E1, $04
    DB   $FF, $82, $E2, $D6, $18, $FF, $88, $D7, $D0, $D1, $D0, $D1, $D0, $D1, $DA, $12
    DB   $FF, $00, $88, $D5, $ED, $EE, $EF, $D6, $08, $D6, $D7, $18, $FF, $81, $D2, $06
    DB   $D3, $81, $D4, $18, $FF, $88, $D5, $FC, $FD, $FE, $0B, $0C, $0D, $D7, $18, $FF
    DB   $81, $D2, $03, $D3, $84, $F2, $F3, $F4, $D4, $18, $FF, $81, $D8, $06, $D9, $81
    DB   $DA, $7F, $FF, $19, $FF, $82, $15, $16, $05, $D0, $81, $D1, $18, $FF, $81, $17
    DB   $06, $10, $81, $17, $18, $FF, $82, $0E, $0F, $05, $D6, $81, $D7, $18, $FF, $81
    DB   $17, $06, $10, $81, $17, $18, $FF, $82, $D5, $D7, $04, $FF, $82, $D5, $D7, $18
    DB   $FF, $82, $D2, $D4, $04, $FF, $82, $D2, $D4, $18, $FF, $82, $D5, $D7, $04, $FF
    DB   $82, $D5, $D7, $18, $FF, $82, $D2, $D4, $04, $FF, $82, $D2, $D4, $18, $FF, $82
    DB   $D5, $DF, $04, $D0, $82, $DE, $D7, $12, $FF, $00, $88, $CF, $ED, $EE, $EF, $DE
    DB   $09, $DE, $D1, $18, $FF, $88, $D0, $DB, $DC, $DB, $DC, $DB, $DC, $D2, $18, $FF
    DB   $88, $CF, $FC, $FD, $FE, $0B, $0C, $0D, $D1, $18, $FF, $88, $D0, $DB, $DC, $DB
    DB   $F2, $F3, $F4, $D2, $18, $FF, $88, $D7, $D3, $D4, $D3, $D4, $D3, $D4, $D8, $7F
    DB   $FF, $19, $FF, $88, $15, $16, $D3, $D4, $D3, $D4, $D3, $D6, $18, $FF, $81, $17
    DB   $06, $10, $81, $17, $18, $FF, $88, $0E, $0F, $DD, $DE, $DD, $DE, $DD, $D2, $18
    DB   $FF, $81, $17, $06, $10, $81, $17, $18, $FF, $82, $CF, $D2, $04, $FF, $82, $CF
    DB   $D2, $18, $FF, $82, $D0, $D1, $04, $FF, $82, $D0, $D1, $18, $FF, $82, $CF, $D2
    DB   $04, $FF, $82, $CF, $D2, $18, $FF, $82, $D0, $D1, $04, $FF, $82, $D0, $D1, $18
    DB   $FF, $88, $CF, $DA, $D3, $D4, $D3, $D4, $D9, $D2, $12, $FF, $00

    adc  b                                        ; $5BC5: $88
    call nc, $EEED                                ; $5BC6: $D4 $ED $EE
    rst  $28                                      ; $5BC9: $EF
    ld   bc, $DD00                                ; $5BCA: $01 $00 $DD
    push de                                       ; $5BCD: $D5
    jr   @+$01                                    ; $5BCE: $18 $FF

    adc  b                                        ; $5BD0: $88
    call nc, $DBDA                                ; $5BD1: $D4 $DA $DB
    rst  $18                                      ; $5BD4: $DF
    rst  $18                                      ; $5BD5: $DF
    sub  $D7                                      ; $5BD6: $D6 $D7
    push de                                       ; $5BD8: $D5
    jr   @+$01                                    ; $5BD9: $18 $FF

    adc  b                                        ; $5BDB: $88
    call nc, $FDFC                                ; $5BDC: $D4 $FC $FD
    cp   $0B                                      ; $5BDF: $FE $0B
    inc  c                                        ; $5BE1: $0C
    dec  c                                        ; $5BE2: $0D
    push de                                       ; $5BE3: $D5
    jr   @+$01                                    ; $5BE4: $18 $FF

    adc  b                                        ; $5BE6: $88
    call nc, $DAD7                                ; $5BE7: $D4 $D7 $DA
    sbc  $F2                                      ; $5BEA: $DE $F2
    di                                            ; $5BEC: $F3
    DB   $F4                                      ; $5BED: $F4
    push de                                       ; $5BEE: $D5
    jr   @+$01                                    ; $5BEF: $18 $FF

    add  c                                        ; $5BF1: $81
    DB   $D3                                      ; $5BF2: $D3
    ld   b, $D0                                   ; $5BF3: $06 $D0
    add  c                                        ; $5BF5: $81
    jp   nc, $FF7F                                ; $5BF6: $D2 $7F $FF

    add  hl, de                                   ; $5BF9: $19
    rst  $38                                      ; $5BFA: $FF
    add  d                                        ; $5BFB: $82
    dec  d                                        ; $5BFC: $15
    ld   d, $05                                   ; $5BFD: $16 $05
    ret  nc                                       ; $5BFF: $D0

    add  c                                        ; $5C00: $81
    pop  de                                       ; $5C01: $D1
    jr   @+$01                                    ; $5C02: $18 $FF

    add  c                                        ; $5C04: $81
    rla                                           ; $5C05: $17
    ld   b, $10                                   ; $5C06: $06 $10
    add  c                                        ; $5C08: $81
    rla                                           ; $5C09: $17
    jr   @+$01                                    ; $5C0A: $18 $FF

    adc  b                                        ; $5C0C: $88
    ld   c, $0F                                   ; $5C0D: $0E $0F
    DB   $DD                                      ; $5C0F: $DD
    rst  $18                                      ; $5C10: $DF
    sub  $D7                                      ; $5C11: $D6 $D7
    sbc  $D5                                      ; $5C13: $DE $D5
    jr   @+$01                                    ; $5C15: $18 $FF

    add  c                                        ; $5C17: $81
    rla                                           ; $5C18: $17
    ld   b, $10                                   ; $5C19: $06 $10
    add  c                                        ; $5C1B: $81
    rla                                           ; $5C1C: $17
    jr   @+$01                                    ; $5C1D: $18 $FF

    add  d                                        ; $5C1F: $82
    call nc, $04D5                                ; $5C20: $D4 $D5 $04
    rst  $38                                      ; $5C23: $FF
    add  d                                        ; $5C24: $82
    call nc, $18D5                                ; $5C25: $D4 $D5 $18
    rst  $38                                      ; $5C28: $FF
    add  d                                        ; $5C29: $82
    call nc, $04D5                                ; $5C2A: $D4 $D5 $04
    rst  $38                                      ; $5C2D: $FF
    add  d                                        ; $5C2E: $82
    call nc, $18D5                                ; $5C2F: $D4 $D5 $18
    rst  $38                                      ; $5C32: $FF
    add  d                                        ; $5C33: $82
    call nc, $04D5                                ; $5C34: $D4 $D5 $04
    rst  $38                                      ; $5C37: $FF
    add  d                                        ; $5C38: $82
    call nc, $18D5                                ; $5C39: $D4 $D5 $18
    rst  $38                                      ; $5C3C: $FF
    add  d                                        ; $5C3D: $82
    call nc, $04D5                                ; $5C3E: $D4 $D5 $04
    rst  $38                                      ; $5C41: $FF
    add  d                                        ; $5C42: $82
    call nc, $18D5                                ; $5C43: $D4 $D5 $18
    rst  $38                                      ; $5C46: $FF
    add  d                                        ; $5C47: $82
    call nc, Call_000_04D3                        ; $5C48: $D4 $D3 $04
    ret  nc                                       ; $5C4B: $D0

    add  d                                        ; $5C4C: $82
    jp   nc, Jump_000_12D5                        ; $5C4D: $D2 $D5 $12

    rst  $38                                      ; $5C50: $FF
    nop                                           ; $5C51: $00
    adc  b                                        ; $5C52: $88
    ret  nc                                       ; $5C53: $D0

    DB   $ED                                      ; $5C54: $ED
    xor  $EF                                      ; $5C55: $EE $EF
    ld   bc, $D401                                ; $5C57: $01 $01 $D4
    push de                                       ; $5C5A: $D5
    jr   @+$01                                    ; $5C5B: $18 $FF

    adc  b                                        ; $5C5D: $88
    rst  $08                                      ; $5C5E: $CF
    ret  nc                                       ; $5C5F: $D0

    pop  de                                       ; $5C60: $D1
    jp   nc, $D2D1                                ; $5C61: $D2 $D1 $D2

    DB   $D3                                      ; $5C64: $D3
    call nc, $FF18                                ; $5C65: $D4 $18 $FF
    adc  b                                        ; $5C68: $88
    ret  nc                                       ; $5C69: $D0

    DB   $FC                                      ; $5C6A: $FC
    DB   $FD                                      ; $5C6B: $FD
    cp   $0B                                      ; $5C6C: $FE $0B
    inc  c                                        ; $5C6E: $0C
    dec  c                                        ; $5C6F: $0D
    push de                                       ; $5C70: $D5
    jr   @+$01                                    ; $5C71: $18 $FF

    adc  b                                        ; $5C73: $88
    rst  $08                                      ; $5C74: $CF
    ret  nc                                       ; $5C75: $D0

    pop  de                                       ; $5C76: $D1
    jp   nc, $F3F2                                ; $5C77: $D2 $F2 $F3

    DB   $F4                                      ; $5C7A: $F4
    call nc, $FF18                                ; $5C7B: $D4 $18 $FF
    adc  b                                        ; $5C7E: $88
    ret  nc                                       ; $5C7F: $D0

    DB   $DB                                      ; $5C80: $DB
    rst  $38                                      ; $5C81: $FF
    DB   $D3                                      ; $5C82: $D3
    call nc, $DAFF                                ; $5C83: $D4 $FF $DA
    rst  $10                                      ; $5C86: $D7
    ld   a, a                                     ; $5C87: $7F
    rst  $38                                      ; $5C88: $FF
    add  hl, de                                   ; $5C89: $19
    rst  $38                                      ; $5C8A: $FF
    adc  b                                        ; $5C8B: $88
    dec  d                                        ; $5C8C: $15
    ld   d, $FF                                   ; $5C8D: $16 $FF
    DB   $D3                                      ; $5C8F: $D3
    call nc, $D9FF                                ; $5C90: $D4 $FF $D9
    rst  $10                                      ; $5C93: $D7
    jr   @+$01                                    ; $5C94: $18 $FF

    add  c                                        ; $5C96: $81
    rla                                           ; $5C97: $17
    ld   b, $10                                   ; $5C98: $06 $10
    add  c                                        ; $5C9A: $81
    rla                                           ; $5C9B: $17
    jr   @+$01                                    ; $5C9C: $18 $FF

    adc  b                                        ; $5C9E: $88
    ld   c, $0F                                   ; $5C9F: $0E $0F
    jp   nc, $D2D1                                ; $5CA1: $D2 $D1 $D2

    DB   $D3                                      ; $5CA4: $D3
    call nc, $18D5                                ; $5CA5: $D4 $D5 $18
    rst  $38                                      ; $5CA8: $FF
    add  c                                        ; $5CA9: $81
    rla                                           ; $5CAA: $17
    ld   b, $10                                   ; $5CAB: $06 $10
    add  c                                        ; $5CAD: $81
    rla                                           ; $5CAE: $17
    jr   @+$01                                    ; $5CAF: $18 $FF

    add  d                                        ; $5CB1: $82
    ret  nc                                       ; $5CB2: $D0

    DB   $E3                                      ; $5CB3: $E3
    inc  b                                        ; $5CB4: $04
    rst  $38                                      ; $5CB5: $FF
    add  d                                        ; $5CB6: $82
    DB   $E4                                      ; $5CB7: $E4
    push de                                       ; $5CB8: $D5
    jr   @+$01                                    ; $5CB9: $18 $FF

    add  d                                        ; $5CBB: $82
    rst  $08                                      ; $5CBC: $CF
    ldh  [c], a                                   ; $5CBD: $E2
    inc  b                                        ; $5CBE: $04
    rst  $38                                      ; $5CBF: $FF
    add  d                                        ; $5CC0: $82
    DB   $D3                                      ; $5CC1: $D3
    call nc, $FF18                                ; $5CC2: $D4 $18 $FF
    add  d                                        ; $5CC5: $82
    ret  nc                                       ; $5CC6: $D0

    DB   $E3                                      ; $5CC7: $E3
    inc  b                                        ; $5CC8: $04
    rst  $38                                      ; $5CC9: $FF
    add  d                                        ; $5CCA: $82
    DB   $E4                                      ; $5CCB: $E4
    push de                                       ; $5CCC: $D5
    jr   @+$01                                    ; $5CCD: $18 $FF

    add  d                                        ; $5CCF: $82
    rst  $08                                      ; $5CD0: $CF
    ldh  [c], a                                   ; $5CD1: $E2
    inc  b                                        ; $5CD2: $04
    rst  $38                                      ; $5CD3: $FF
    add  d                                        ; $5CD4: $82
    DB   $D3                                      ; $5CD5: $D3
    call nc, $FF18                                ; $5CD6: $D4 $18 $FF
    adc  b                                        ; $5CD9: $88
    ret  nc                                       ; $5CDA: $D0

    pop  de                                       ; $5CDB: $D1
    jp   nc, $D2D1                                ; $5CDC: $D2 $D1 $D2

    DB   $D3                                      ; $5CDF: $D3
    call nc, Call_000_12D5                        ; $5CE0: $D4 $D5 $12
    rst  $38                                      ; $5CE3: $FF
    nop                                           ; $5CE4: $00
    ccf                                           ; $5CE5: $3F
    ccf                                           ; $5CE6: $3F
    ld   b, b                                     ; $5CE7: $40
    ld   b, b                                     ; $5CE8: $40
    add  e                                        ; $5CE9: $83
    add  b                                        ; $5CEA: $80
    add  e                                        ; $5CEB: $83
    add  b                                        ; $5CEC: $80
    add  b                                        ; $5CED: $80
    add  b                                        ; $5CEE: $80
    and  b                                        ; $5CEF: $A0
    add  b                                        ; $5CF0: $80
    or   b                                        ; $5CF1: $B0
    add  b                                        ; $5CF2: $80
    or   b                                        ; $5CF3: $B0
    add  b                                        ; $5CF4: $80
    ld   hl, sp-$08                               ; $5CF5: $F8 $F8
    inc  b                                        ; $5CF7: $04
    inc  b                                        ; $5CF8: $04
    ldh  [c], a                                   ; $5CF9: $E2
    ld   [bc], a                                  ; $5CFA: $02
    ldh  [c], a                                   ; $5CFB: $E2
    ld   [bc], a                                  ; $5CFC: $02
    jp   nz, $0202                                ; $5CFD: $C2 $02 $02

    ld   [bc], a                                  ; $5D00: $02
    ld   [bc], a                                  ; $5D01: $02
    ld   [bc], a                                  ; $5D02: $02
    ld   [bc], a                                  ; $5D03: $02
    ld   [bc], a                                  ; $5D04: $02
    and  b                                        ; $5D05: $A0
    add  b                                        ; $5D06: $80
    add  b                                        ; $5D07: $80
    add  b                                        ; $5D08: $80
    add  a                                        ; $5D09: $87
    add  b                                        ; $5D0A: $80
    adc  a                                        ; $5D0B: $8F
    add  b                                        ; $5D0C: $80
    adc  a                                        ; $5D0D: $8F
    add  b                                        ; $5D0E: $80
    ld   b, b                                     ; $5D0F: $40
    ld   b, b                                     ; $5D10: $40
    ccf                                           ; $5D11: $3F
    ccf                                           ; $5D12: $3F
    nop                                           ; $5D13: $00
    nop                                           ; $5D14: $00
    ld   [bc], a                                  ; $5D15: $02
    ld   [bc], a                                  ; $5D16: $02
    ld   [bc], a                                  ; $5D17: $02
    ld   [bc], a                                  ; $5D18: $02
    ldh  a, [c]                                   ; $5D19: $F2
    ld   [bc], a                                  ; $5D1A: $02
    ld   a, [$F202]                               ; $5D1B: $FA $02 $F2
    ld   [bc], a                                  ; $5D1E: $02
    inc  b                                        ; $5D1F: $04
    inc  b                                        ; $5D20: $04
    ld   hl, sp-$08                               ; $5D21: $F8 $F8
    nop                                           ; $5D23: $00
    nop                                           ; $5D24: $00
    rst  $38                                      ; $5D25: $FF
    rst  $38                                      ; $5D26: $FF
    nop                                           ; $5D27: $00
    nop                                           ; $5D28: $00
    DB   $FC                                      ; $5D29: $FC
    nop                                           ; $5D2A: $00
    DB   $FC                                      ; $5D2B: $FC
    nop                                           ; $5D2C: $00
    ldh  a, [rP1]                                 ; $5D2D: $F0 $00
    nop                                           ; $5D2F: $00
    nop                                           ; $5D30: $00
    ld   bc, $0300                                ; $5D31: $01 $00 $03
    nop                                           ; $5D34: $00
    rst  $38                                      ; $5D35: $FF
    rst  $38                                      ; $5D36: $FF
    nop                                           ; $5D37: $00
    nop                                           ; $5D38: $00
    rrca                                          ; $5D39: $0F
    nop                                           ; $5D3A: $00
    rrca                                          ; $5D3B: $0F
    nop                                           ; $5D3C: $00
    inc  bc                                       ; $5D3D: $03
    nop                                           ; $5D3E: $00
    nop                                           ; $5D3F: $00
    nop                                           ; $5D40: $00
    ret  nz                                       ; $5D41: $C0

    nop                                           ; $5D42: $00
    ldh  [rP1], a                                 ; $5D43: $E0 $00
    inc  bc                                       ; $5D45: $03
    nop                                           ; $5D46: $00
    ld   bc, $E000                                ; $5D47: $01 $00 $E0
    nop                                           ; $5D4A: $00
    ldh  a, [rP1]                                 ; $5D4B: $F0 $00
    ld   hl, sp+$00                               ; $5D4D: $F8 $00
    nop                                           ; $5D4F: $00
    nop                                           ; $5D50: $00
    rst  $38                                      ; $5D51: $FF
    rst  $38                                      ; $5D52: $FF
    nop                                           ; $5D53: $00
    nop                                           ; $5D54: $00
    ldh  [rP1], a                                 ; $5D55: $E0 $00
    ret  nz                                       ; $5D57: $C0

    nop                                           ; $5D58: $00
    ld   bc, $0700                                ; $5D59: $01 $00 $07
    nop                                           ; $5D5C: $00
    rrca                                          ; $5D5D: $0F
    nop                                           ; $5D5E: $00
    nop                                           ; $5D5F: $00
    nop                                           ; $5D60: $00
    rst  $38                                      ; $5D61: $FF
    rst  $38                                      ; $5D62: $FF
    nop                                           ; $5D63: $00
    nop                                           ; $5D64: $00
    or   b                                        ; $5D65: $B0
    add  b                                        ; $5D66: $80
    and  b                                        ; $5D67: $A0
    add  b                                        ; $5D68: $80
    add  e                                        ; $5D69: $83
    add  b                                        ; $5D6A: $80
    add  a                                        ; $5D6B: $87
    add  b                                        ; $5D6C: $80
    add  a                                        ; $5D6D: $87
    add  b                                        ; $5D6E: $80
    add  e                                        ; $5D6F: $83
    add  b                                        ; $5D70: $80
    and  b                                        ; $5D71: $A0
    add  b                                        ; $5D72: $80
    or   b                                        ; $5D73: $B0
    add  b                                        ; $5D74: $80
    inc  bc                                       ; $5D75: $03
    nop                                           ; $5D76: $00
    ld   bc, $C000                                ; $5D77: $01 $00 $C0
    nop                                           ; $5D7A: $00
    ldh  [rP1], a                                 ; $5D7B: $E0 $00
    ldh  [rP1], a                                 ; $5D7D: $E0 $00
    ret  nz                                       ; $5D7F: $C0

    nop                                           ; $5D80: $00
    ld   bc, $0300                                ; $5D81: $01 $00 $03
    nop                                           ; $5D84: $00
    ldh  [rP1], a                                 ; $5D85: $E0 $00
    ret  nz                                       ; $5D87: $C0

    nop                                           ; $5D88: $00
    ld   bc, $0300                                ; $5D89: $01 $00 $03
    nop                                           ; $5D8C: $00
    inc  bc                                       ; $5D8D: $03
    nop                                           ; $5D8E: $00
    ld   bc, $C000                                ; $5D8F: $01 $00 $C0
    nop                                           ; $5D92: $00
    ldh  [rP1], a                                 ; $5D93: $E0 $00
    ld   [bc], a                                  ; $5D95: $02
    ld   [bc], a                                  ; $5D96: $02
    ld   [bc], a                                  ; $5D97: $02
    ld   [bc], a                                  ; $5D98: $02
    ldh  [c], a                                   ; $5D99: $E2
    ld   [bc], a                                  ; $5D9A: $02
    ldh  a, [c]                                   ; $5D9B: $F2
    ld   [bc], a                                  ; $5D9C: $02
    ldh  a, [c]                                   ; $5D9D: $F2
    ld   [bc], a                                  ; $5D9E: $02
    ldh  [c], a                                   ; $5D9F: $E2
    ld   [bc], a                                  ; $5DA0: $02
    ld   [bc], a                                  ; $5DA1: $02
    ld   [bc], a                                  ; $5DA2: $02
    ld   [bc], a                                  ; $5DA3: $02
    ld   [bc], a                                  ; $5DA4: $02

    INCBIN "gfx/image_010_5da5.2bpp"

    INCBIN "gfx/image_010_63a5.2bpp"

    ccf                                           ; $6465: $3F
    ccf                                           ; $6466: $3F
    ld   b, b                                     ; $6467: $40
    ld   b, b                                     ; $6468: $40
    add  e                                        ; $6469: $83
    adc  h                                        ; $646A: $8C
    add  e                                        ; $646B: $83
    adc  h                                        ; $646C: $8C
    or   b                                        ; $646D: $B0
    add  e                                        ; $646E: $83
    or   b                                        ; $646F: $B0
    add  e                                        ; $6470: $83

jr_010_6471:
    add  e                                        ; $6471: $83
    adc  h                                        ; $6472: $8C
    add  e                                        ; $6473: $83
    adc  h                                        ; $6474: $8C
    ld   hl, sp-$08                               ; $6475: $F8 $F8
    inc  b                                        ; $6477: $04
    inc  b                                        ; $6478: $04
    jp   nz, $C20A                                ; $6479: $C2 $0A $C2

    ld   a, [bc]                                  ; $647C: $0A
    ld   [hl-], a                                 ; $647D: $32

jr_010_647E:
    jp   nz, $C232                                ; $647E: $C2 $32 $C2

    jp   nz, $C20A                                ; $6481: $C2 $0A $C2

    ld   a, [bc]                                  ; $6484: $0A
    or   b                                        ; $6485: $B0
    add  e                                        ; $6486: $83
    or   b                                        ; $6487: $B0
    add  e                                        ; $6488: $83
    add  e                                        ; $6489: $83
    adc  h                                        ; $648A: $8C
    add  e                                        ; $648B: $83
    adc  h                                        ; $648C: $8C
    or   b                                        ; $648D: $B0
    add  e                                        ; $648E: $83
    ld   b, b                                     ; $648F: $40
    ld   b, b                                     ; $6490: $40

jr_010_6491:
    ccf                                           ; $6491: $3F
    ccf                                           ; $6492: $3F
    nop                                           ; $6493: $00
    nop                                           ; $6494: $00
    ld   [hl-], a                                 ; $6495: $32
    jp   nz, $C232                                ; $6496: $C2 $32 $C2

    jp   nz, $C20A                                ; $6499: $C2 $0A $C2

    ld   a, [bc]                                  ; $649C: $0A
    ld   [hl-], a                                 ; $649D: $32
    jp   nz, Jump_000_0404                        ; $649E: $C2 $04 $04

    ld   hl, sp-$08                               ; $64A1: $F8 $F8
    nop                                           ; $64A3: $00
    nop                                           ; $64A4: $00
    rst  $38                                      ; $64A5: $FF
    rst  $38                                      ; $64A6: $FF
    nop                                           ; $64A7: $00
    nop                                           ; $64A8: $00
    inc  c                                        ; $64A9: $0C
    jr   nc, jr_010_64B8                          ; $64AA: $30 $0C

    jr   nc, jr_010_6471                          ; $64AC: $30 $C3

    inc  c                                        ; $64AE: $0C
    jp   Jump_000_0C0C                            ; $64AF: $C3 $0C $0C


    jr   nc, jr_010_64C0                          ; $64B2: $30 $0C

    jr   nc, @+$01                                ; $64B4: $30 $FF

    rst  $38                                      ; $64B6: $FF
    nop                                           ; $64B7: $00

jr_010_64B8:
    nop                                           ; $64B8: $00
    jr   nc, jr_010_647E                          ; $64B9: $30 $C3

    jr   nc, @-$3B                                ; $64BB: $30 $C3

    inc  c                                        ; $64BD: $0C
    jr   nc, jr_010_64CC                          ; $64BE: $30 $0C

jr_010_64C0:
    jr   nc, jr_010_64F2                          ; $64C0: $30 $30

    jp   $C330                                    ; $64C2: $C3 $30 $C3


    jp   $C30C                                    ; $64C5: $C3 $0C $C3


    inc  c                                        ; $64C8: $0C
    inc  c                                        ; $64C9: $0C
    jr   nc, jr_010_64D8                          ; $64CA: $30 $0C

jr_010_64CC:
    jr   nc, jr_010_6491                          ; $64CC: $30 $C3

    inc  c                                        ; $64CE: $0C
    nop                                           ; $64CF: $00
    nop                                           ; $64D0: $00
    rst  $38                                      ; $64D1: $FF
    rst  $38                                      ; $64D2: $FF
    nop                                           ; $64D3: $00
    nop                                           ; $64D4: $00
    inc  c                                        ; $64D5: $0C
    jr   nc, jr_010_64E4                          ; $64D6: $30 $0C

jr_010_64D8:
    jr   nc, jr_010_650A                          ; $64D8: $30 $30

    jp   $C330                                    ; $64DA: $C3 $30 $C3


    inc  c                                        ; $64DD: $0C
    jr   nc, jr_010_64E0                          ; $64DE: $30 $00

jr_010_64E0:
    nop                                           ; $64E0: $00
    rst  $38                                      ; $64E1: $FF
    rst  $38                                      ; $64E2: $FF
    nop                                           ; $64E3: $00

jr_010_64E4:
    nop                                           ; $64E4: $00
    or   b                                        ; $64E5: $B0
    add  e                                        ; $64E6: $83
    or   b                                        ; $64E7: $B0
    add  e                                        ; $64E8: $83
    add  e                                        ; $64E9: $83
    adc  h                                        ; $64EA: $8C
    add  e                                        ; $64EB: $83
    adc  h                                        ; $64EC: $8C
    or   b                                        ; $64ED: $B0
    add  e                                        ; $64EE: $83
    or   b                                        ; $64EF: $B0
    add  e                                        ; $64F0: $83
    add  e                                        ; $64F1: $83

jr_010_64F2:
    adc  h                                        ; $64F2: $8C
    add  e                                        ; $64F3: $83
    adc  h                                        ; $64F4: $8C
    jp   $C30C                                    ; $64F5: $C3 $0C $C3


    inc  c                                        ; $64F8: $0C
    inc  c                                        ; $64F9: $0C
    jr   nc, jr_010_6508                          ; $64FA: $30 $0C

    jr   nc, @-$3B                                ; $64FC: $30 $C3

    inc  c                                        ; $64FE: $0C
    jp   Jump_000_0C0C                            ; $64FF: $C3 $0C $0C


    jr   nc, jr_010_6510                          ; $6502: $30 $0C

    jr   nc, jr_010_6512                          ; $6504: $30 $0C

    jr   nc, @+$0E                                ; $6506: $30 $0C

jr_010_6508:
    jr   nc, @+$32                                ; $6508: $30 $30

jr_010_650A:
    jp   $C330                                    ; $650A: $C3 $30 $C3


    inc  c                                        ; $650D: $0C
    jr   nc, jr_010_651C                          ; $650E: $30 $0C

jr_010_6510:
    jr   nc, @+$32                                ; $6510: $30 $30

jr_010_6512:
    jp   $C330                                    ; $6512: $C3 $30 $C3


    ld   [hl-], a                                 ; $6515: $32
    jp   nz, $C232                                ; $6516: $C2 $32 $C2

    jp   nz, $C20A                                ; $6519: $C2 $0A $C2

jr_010_651C:
    ld   a, [bc]                                  ; $651C: $0A
    ld   [hl-], a                                 ; $651D: $32
    jp   nz, $C232                                ; $651E: $C2 $32 $C2

    jp   nz, $C20A                                ; $6521: $C2 $0A $C2

    ld   a, [bc]                                  ; $6524: $0A
    ccf                                           ; $6525: $3F
    ccf                                           ; $6526: $3F
    ld   a, a                                     ; $6527: $7F
    ld   b, b                                     ; $6528: $40
    DB   $E3                                      ; $6529: $E3
    sbc  a                                        ; $652A: $9F
    jp   nz, $C1BF                                ; $652B: $C2 $BF $C1

    cp   [hl]                                     ; $652E: $BE
    ldh  [$FFBF], a                               ; $652F: $E0 $BF
    ldh  [$FFBF], a                               ; $6531: $E0 $BF
    ldh  a, [$FFAF]                               ; $6533: $F0 $AF
    ld   hl, sp-$08                               ; $6535: $F8 $F8
    DB   $FC                                      ; $6537: $FC
    inc  b                                        ; $6538: $04
    xor  $F2                                      ; $6539: $EE $F2
    ld   h, $DA                                   ; $653B: $26 $DA
    ld   b, [hl]                                  ; $653D: $46
    cp   d                                        ; $653E: $BA
    add  [hl]                                     ; $653F: $86
    ld   a, d                                     ; $6540: $7A
    ld   b, $FA                                   ; $6541: $06 $FA
    ld   b, $FA                                   ; $6543: $06 $FA
    ldh  [$FFBF], a                               ; $6545: $E0 $BF
    pop  bc                                       ; $6547: $C1
    cp   a                                        ; $6548: $BF
    add  $BF                                      ; $6549: $C6 $BF
    ret  z                                        ; $654B: $C8

    cp   a                                        ; $654C: $BF
    rst  $28                                      ; $654D: $EF
    sbc  b                                        ; $654E: $98
    ld   a, a                                     ; $654F: $7F
    ld   b, b                                     ; $6550: $40
    ccf                                           ; $6551: $3F
    ccf                                           ; $6552: $3F
    nop                                           ; $6553: $00
    nop                                           ; $6554: $00
    and  $FA                                      ; $6555: $E6 $FA
    ld   b, $FA                                   ; $6557: $06 $FA
    ld   c, $F2                                   ; $6559: $0E $F2
    ld   c, $F2                                   ; $655B: $0E $F2
    or   $0A                                      ; $655D: $F6 $0A
    DB   $FC                                      ; $655F: $FC
    inc  b                                        ; $6560: $04
    ld   hl, sp-$08                               ; $6561: $F8 $F8
    nop                                           ; $6563: $00

jr_010_6564:
    nop                                           ; $6564: $00
    rst  $38                                      ; $6565: $FF
    rst  $38                                      ; $6566: $FF
    rst  $38                                      ; $6567: $FF
    nop                                           ; $6568: $00
    DB   $FC                                      ; $6569: $FC

jr_010_656A:
    rst  $38                                      ; $656A: $FF
    inc  b                                        ; $656B: $04
    ei                                            ; $656C: $FB
    sbc  b                                        ; $656D: $98
    ld   h, a                                     ; $656E: $67
    ld   h, b                                     ; $656F: $60
    sbc  a                                        ; $6570: $9F
    ld   bc, $02FF                                ; $6571: $01 $FF $02
    rst  $38                                      ; $6574: $FF
    rst  $38                                      ; $6575: $FF
    rst  $38                                      ; $6576: $FF
    rst  $38                                      ; $6577: $FF
    nop                                           ; $6578: $00
    rlca                                          ; $6579: $07
    rst  $38                                      ; $657A: $FF
    inc  b                                        ; $657B: $04
    rst  $38                                      ; $657C: $FF
    nop                                           ; $657D: $00
    rst  $38                                      ; $657E: $FF
    ld   bc, $C0FE                                ; $657F: $01 $FE $C0
    rst  $38                                      ; $6582: $FF
    jr   nz, jr_010_6564                          ; $6583: $20 $DF

    ld   bc, $80FE                                ; $6585: $01 $FE $80
    rst  $38                                      ; $6588: $FF
    jr   nz, jr_010_656A                          ; $6589: $20 $DF

    DB   $10                                      ; $658B: $10
    rst  $28                                      ; $658C: $EF
    ld   hl, sp+$07                               ; $658D: $F8 $07
    rst  $38                                      ; $658F: $FF
    nop                                           ; $6590: $00
    rst  $38                                      ; $6591: $FF
    rst  $38                                      ; $6592: $FF
    nop                                           ; $6593: $00
    nop                                           ; $6594: $00
    ret  nz                                       ; $6595: $C0

    ccf                                           ; $6596: $3F
    ld   bc, $02FF                                ; $6597: $01 $FF $02
    rst  $38                                      ; $659A: $FF
    inc  b                                        ; $659B: $04

jr_010_659C:
    rst  $38                                      ; $659C: $FF
    rrca                                          ; $659D: $0F

jr_010_659E:
    ld   hl, sp-$01                               ; $659E: $F8 $FF
    nop                                           ; $65A0: $00
    rst  $38                                      ; $65A1: $FF
    rst  $38                                      ; $65A2: $FF
    nop                                           ; $65A3: $00
    nop                                           ; $65A4: $00
    ldh  a, [$FFAF]                               ; $65A5: $F0 $AF
    ldh  [$FFBF], a                               ; $65A7: $E0 $BF
    pop  bc                                       ; $65A9: $C1
    cp   a                                        ; $65AA: $BF
    jp   nz, $C4BF                                ; $65AB: $C2 $BF $C4

    cp   a                                        ; $65AE: $BF
    jp   $E0BC                                    ; $65AF: $C3 $BC $E0


    cp   a                                        ; $65B2: $BF
    ldh  a, [$FFAF]                               ; $65B3: $F0 $AF
    ld   [bc], a                                  ; $65B5: $02
    rst  $38                                      ; $65B6: $FF
    ld   bc, $C0FE                                ; $65B7: $01 $FE $C0
    rst  $38                                      ; $65BA: $FF
    jr   nz, jr_010_659C                          ; $65BB: $20 $DF

    jr   nz, jr_010_659E                          ; $65BD: $20 $DF

    ret  nz                                       ; $65BF: $C0

    ccf                                           ; $65C0: $3F
    ld   bc, $02FF                                ; $65C1: $01 $FF $02
    rst  $38                                      ; $65C4: $FF
    jr   nz, @-$1F                                ; $65C5: $20 $DF

    ret  nz                                       ; $65C7: $C0

    ccf                                           ; $65C8: $3F
    ld   bc, $02FF                                ; $65C9: $01 $FF $02
    rst  $38                                      ; $65CC: $FF
    ld   [bc], a                                  ; $65CD: $02
    rst  $38                                      ; $65CE: $FF
    nop                                           ; $65CF: $00
    rst  $38                                      ; $65D0: $FF
    ret  nz                                       ; $65D1: $C0

    rst  $38                                      ; $65D2: $FF
    jr   nz, @-$1F                                ; $65D3: $20 $DF

    ld   b, $FA                                   ; $65D5: $06 $FA
    add  $FA                                      ; $65D7: $C6 $FA
    ld   b, $FA                                   ; $65D9: $06 $FA
    ld   d, $EA                                   ; $65DB: $16 $EA
    ld   d, $EA                                   ; $65DD: $16 $EA
    ld   h, $DA                                   ; $65DF: $26 $DA
    add  $3A                                      ; $65E1: $C6 $3A
    ld   b, $FA                                   ; $65E3: $06 $FA

; RLE, unpacks to $0140 bytes -> $9C00
Tilemap_10_65E5::
    INCBIN "gfx/rle/tilemap_10_65E5.rle"
    end_asset_slot Tilemap_10_65E5, $0052


; RLE, bitplanes separated, unpacks to $0530 bytes -> $9000-9530
Gfx_10_6637::
    INCBIN "gfx/rle/gfx_10_6637.rle"
    end_asset_slot Gfx_10_6637, $04C1


    ld   a, [$C0A5]                               ; $6AF8: $FA $A5 $C0
    cp   $01                                      ; $6AFB: $FE $01
    jr   z, jr_010_6B14                           ; $6AFD: $28 $15

    cp   $02                                      ; $6AFF: $FE $02
    jr   z, jr_010_6B19                           ; $6B01: $28 $16

    cp   $04                                      ; $6B03: $FE $04
    jr   z, jr_010_6B1E                           ; $6B05: $28 $17

    cp   $05                                      ; $6B07: $FE $05
    jr   z, jr_010_6B23                           ; $6B09: $28 $18

    cp   $07                                      ; $6B0B: $FE $07
    jr   z, jr_010_6B28                           ; $6B0D: $28 $19

    ld   hl, $4000                                ; $6B0F: $21 $00 $40
    jr   jr_010_6B2B                              ; $6B12: $18 $17

jr_010_6B14:
    ld   hl, $4098                                ; $6B14: $21 $98 $40
    jr   jr_010_6B2B                              ; $6B17: $18 $12

jr_010_6B19:
    ld   hl, $412F                                ; $6B19: $21 $2F $41
    jr   jr_010_6B2B                              ; $6B1C: $18 $0D

jr_010_6B1E:
    ld   hl, $41C4                                ; $6B1E: $21 $C4 $41
    jr   jr_010_6B2B                              ; $6B21: $18 $08

jr_010_6B23:
    ld   hl, $4261                                ; $6B23: $21 $61 $42
    jr   jr_010_6B2B                              ; $6B26: $18 $03

jr_010_6B28:
    ld   hl, Tilemap_10_42FE                      ; $6B28: $21 $FE $42
    ASSERT BANK(Tilemap_10_42FE) == BANK(@), "Tilemap_10_42FE must stay in the same bank as this code"

Jump_010_6B2B:
jr_010_6B2B:
    ld   bc, $9C00                                ; $6B2B: $01 $00 $9C
    jp   DecompressRLE                            ; $6B2E: $C3 $3B $04


    ld   a, [$CF60]                               ; $6B31: $FA $60 $CF
    dec  a                                        ; $6B34: $3D
    rst  $28                                      ; $6B35: $EF

    DB   $44, $6B, $49, $6B, $4E, $6B, $53, $6B, $58, $6B, $5D, $6B, $62, $6B

    ld   hl, $51ED                                ; $6B44: $21 $ED $51
    jr   jr_010_6B2B                              ; $6B47: $18 $E2

    ld   hl, $5284                                ; $6B49: $21 $84 $52
    jr   jr_010_6B2B                              ; $6B4C: $18 $DD

    ld   hl, $531B                                ; $6B4E: $21 $1B $53
    jr   jr_010_6B2B                              ; $6B51: $18 $D8

    ld   hl, $53AF                                ; $6B53: $21 $AF $53
    jr   jr_010_6B2B                              ; $6B56: $18 $D3

    ld   hl, $544C                                ; $6B58: $21 $4C $54
    jr   jr_010_6B2B                              ; $6B5B: $18 $CE

    ld   hl, $54E9                                ; $6B5D: $21 $E9 $54
    jr   jr_010_6B2B                              ; $6B60: $18 $C9

    ld   hl, $5581                                ; $6B62: $21 $81 $55
    jr   jr_010_6B2B                              ; $6B65: $18 $C4

    ld   a, [$C0A5]                               ; $6B67: $FA $A5 $C0
    rst  $28                                      ; $6B6A: $EF

    DB   $83, $6B, $88, $6B, $8D, $6B

    sub  d                                        ; $6B71: $92
    ld   l, e                                     ; $6B72: $6B
    sub  a                                        ; $6B73: $97
    ld   l, e                                     ; $6B74: $6B
    sbc  h                                        ; $6B75: $9C
    ld   l, e                                     ; $6B76: $6B
    and  c                                        ; $6B77: $A1
    ld   l, e                                     ; $6B78: $6B
    and  [hl]                                     ; $6B79: $A6
    ld   l, e                                     ; $6B7A: $6B
    xor  e                                        ; $6B7B: $AB
    ld   l, e                                     ; $6B7C: $6B
    or   c                                        ; $6B7D: $B1
    ld   l, e                                     ; $6B7E: $6B
    or   a                                        ; $6B7F: $B7
    ld   l, e                                     ; $6B80: $6B
    cp   l                                        ; $6B81: $BD
    ld   l, e                                     ; $6B82: $6B

    ld   hl, $4395                                ; $6B83: $21 $95 $43
    jr   jr_010_6B2B                              ; $6B86: $18 $A3

    ld   hl, $4432                                ; $6B88: $21 $32 $44
    jr   jr_010_6B2B                              ; $6B8B: $18 $9E

    ld   hl, $44CB                                ; $6B8D: $21 $CB $44
    jr   jr_010_6B2B                              ; $6B90: $18 $99

    ld   hl, $4564                                ; $6B92: $21 $64 $45
    jr   jr_010_6B2B                              ; $6B95: $18 $94

    ld   hl, $4601                                ; $6B97: $21 $01 $46
    jr   jr_010_6B2B                              ; $6B9A: $18 $8F

    ld   hl, $469E                                ; $6B9C: $21 $9E $46
    jr   jr_010_6B2B                              ; $6B9F: $18 $8A

    ld   hl, $473B                                ; $6BA1: $21 $3B $47
    jr   jr_010_6B2B                              ; $6BA4: $18 $85

    ld   hl, $47D8                                ; $6BA6: $21 $D8 $47
    jr   jr_010_6B2B                              ; $6BA9: $18 $80

    ld   hl, $4873                                ; $6BAB: $21 $73 $48
    jp   Jump_010_6B2B                            ; $6BAE: $C3 $2B $6B


    ld   hl, $48FC                                ; $6BB1: $21 $FC $48
    jp   Jump_010_6B2B                            ; $6BB4: $C3 $2B $6B


    ld   hl, $4999                                ; $6BB7: $21 $99 $49
    jp   Jump_010_6B2B                            ; $6BBA: $C3 $2B $6B


    ld   hl, $4A30                                ; $6BBD: $21 $30 $4A
    jp   Jump_010_6B2B                            ; $6BC0: $C3 $2B $6B


    ld   a, [$C0A5]                               ; $6BC3: $FA $A5 $C0
    rst  $28                                      ; $6BC6: $EF
    rst  $18                                      ; $6BC7: $DF
    ld   l, e                                     ; $6BC8: $6B
    push hl                                       ; $6BC9: $E5
    ld   l, e                                     ; $6BCA: $6B
    DB   $EB                                      ; $6BCB: $EB
    ld   l, e                                     ; $6BCC: $6B
    pop  af                                       ; $6BCD: $F1
    ld   l, e                                     ; $6BCE: $6B
    rst  $30                                      ; $6BCF: $F7
    ld   l, e                                     ; $6BD0: $6B
    DB   $FD                                      ; $6BD1: $FD
    ld   l, e                                     ; $6BD2: $6B
    inc  bc                                       ; $6BD3: $03
    ld   l, h                                     ; $6BD4: $6C
    add  hl, bc                                   ; $6BD5: $09
    ld   l, h                                     ; $6BD6: $6C
    rrca                                          ; $6BD7: $0F
    ld   l, h                                     ; $6BD8: $6C
    dec  d                                        ; $6BD9: $15
    ld   l, h                                     ; $6BDA: $6C
    dec  de                                       ; $6BDB: $1B
    ld   l, h                                     ; $6BDC: $6C
    ld   hl, $216C                                ; $6BDD: $21 $6C $21
    call $C34A                                    ; $6BE0: $CD $4A $C3
    dec  hl                                       ; $6BE3: $2B
    ld   l, e                                     ; $6BE4: $6B
    ld   hl, $4B66                                ; $6BE5: $21 $66 $4B
    jp   Jump_010_6B2B                            ; $6BE8: $C3 $2B $6B


    ld   hl, $4BFE                                ; $6BEB: $21 $FE $4B
    jp   Jump_010_6B2B                            ; $6BEE: $C3 $2B $6B


    ld   hl, $4C96                                ; $6BF1: $21 $96 $4C
    jp   Jump_010_6B2B                            ; $6BF4: $C3 $2B $6B


    ld   hl, $4D2F                                ; $6BF7: $21 $2F $4D
    jp   Jump_010_6B2B                            ; $6BFA: $C3 $2B $6B


    ld   hl, $4DC8                                ; $6BFD: $21 $C8 $4D
    jp   Jump_010_6B2B                            ; $6C00: $C3 $2B $6B


    ld   hl, $4E61                                ; $6C03: $21 $61 $4E
    jp   Jump_010_6B2B                            ; $6C06: $C3 $2B $6B


    ld   hl, $4EFA                                ; $6C09: $21 $FA $4E
    jp   Jump_010_6B2B                            ; $6C0C: $C3 $2B $6B


    ld   hl, $4F92                                ; $6C0F: $21 $92 $4F
    jp   Jump_010_6B2B                            ; $6C12: $C3 $2B $6B


    ld   hl, $5025                                ; $6C15: $21 $25 $50
    jp   Jump_010_6B2B                            ; $6C18: $C3 $2B $6B


    ld   hl, $50BE                                ; $6C1B: $21 $BE $50
    jp   Jump_010_6B2B                            ; $6C1E: $C3 $2B $6B


    ld   hl, $5154                                ; $6C21: $21 $54 $51
    jp   Jump_010_6B2B                            ; $6C24: $C3 $2B $6B


    ld   a, [$C0A6]                               ; $6C27: $FA $A6 $C0
    rst  $28                                      ; $6C2A: $EF

    ld   b, e                                     ; $6C2B: $43
    ld   l, h                                     ; $6C2C: $6C

    DB   $49, $6C, $4F, $6C, $55, $6C, $5B, $6C, $61, $6C, $67, $6C, $6D, $6C, $73, $6C
    DB   $79, $6C

    ld   a, a                                     ; $6C3F: $7F
    ld   l, h                                     ; $6C40: $6C
    add  l                                        ; $6C41: $85
    ld   l, h                                     ; $6C42: $6C
    ld   hl, $5617                                ; $6C43: $21 $17 $56
    jp   Jump_010_6B2B                            ; $6C46: $C3 $2B $6B


    ld   hl, $56A8                                ; $6C49: $21 $A8 $56
    jp   Jump_010_6B2B                            ; $6C4C: $C3 $2B $6B


    ld   hl, $5739                                ; $6C4F: $21 $39 $57
    jp   Jump_010_6B2B                            ; $6C52: $C3 $2B $6B


    ld   hl, $57CB                                ; $6C55: $21 $CB $57
    jp   Jump_010_6B2B                            ; $6C58: $C3 $2B $6B


    ld   hl, $585E                                ; $6C5B: $21 $5E $58
    jp   Jump_010_6B2B                            ; $6C5E: $C3 $2B $6B


    ld   hl, $58F1                                ; $6C61: $21 $F1 $58
    jp   Jump_010_6B2B                            ; $6C64: $C3 $2B $6B


    ld   hl, $5984                                ; $6C67: $21 $84 $59
    jp   Jump_010_6B2B                            ; $6C6A: $C3 $2B $6B


    ld   hl, $5A17                                ; $6C6D: $21 $17 $5A
    jp   Jump_010_6B2B                            ; $6C70: $C3 $2B $6B


    ld   hl, $5AAA                                ; $6C73: $21 $AA $5A
    jp   Jump_010_6B2B                            ; $6C76: $C3 $2B $6B


    ld   hl, $5B32                                ; $6C79: $21 $32 $5B
    jp   Jump_010_6B2B                            ; $6C7C: $C3 $2B $6B


    ld   hl, $5BC5                                ; $6C7F: $21 $C5 $5B
    jp   Jump_010_6B2B                            ; $6C82: $C3 $2B $6B


    ld   hl, $5C52                                ; $6C85: $21 $52 $5C
    jp   Jump_010_6B2B                            ; $6C88: $C3 $2B $6B


    ld   a, [$C0A6]                               ; $6C8B: $FA $A6 $C0
    rst  $28                                      ; $6C8E: $EF

    and  a                                        ; $6C8F: $A7
    ld   l, h                                     ; $6C90: $6C

    DB   $AC, $6C, $B1, $6C, $B6, $6C, $BB, $6C, $C0, $6C, $C5, $6C, $CA, $6C, $CF, $6C
    DB   $D4, $6C

    reti                                          ; $6CA3: $D9


    ld   l, h                                     ; $6CA4: $6C
    sbc  $6C                                      ; $6CA5: $DE $6C
    ld   hl, $5CE5                                ; $6CA7: $21 $E5 $5C
    jr   jr_010_6CE1                              ; $6CAA: $18 $35

    ld   hl, $5DA5                                ; $6CAC: $21 $A5 $5D
    jr   jr_010_6CE1                              ; $6CAF: $18 $30

    ld   hl, $5E65                                ; $6CB1: $21 $65 $5E
    jr   jr_010_6CE1                              ; $6CB4: $18 $2B

    ld   hl, $5F25                                ; $6CB6: $21 $25 $5F
    jr   jr_010_6CE1                              ; $6CB9: $18 $26

    ld   hl, $5FE5                                ; $6CBB: $21 $E5 $5F
    jr   jr_010_6CE1                              ; $6CBE: $18 $21

    ld   hl, $60A5                                ; $6CC0: $21 $A5 $60
    jr   jr_010_6CE1                              ; $6CC3: $18 $1C

    ld   hl, $6165                                ; $6CC5: $21 $65 $61
    jr   jr_010_6CE1                              ; $6CC8: $18 $17

    ld   hl, $6225                                ; $6CCA: $21 $25 $62
    jr   jr_010_6CE1                              ; $6CCD: $18 $12

    ld   hl, $62E5                                ; $6CCF: $21 $E5 $62
    jr   jr_010_6CE1                              ; $6CD2: $18 $0D

    ld   hl, $63A5                                ; $6CD4: $21 $A5 $63
    jr   jr_010_6CE1                              ; $6CD7: $18 $08

    ld   hl, $6465                                ; $6CD9: $21 $65 $64
    jr   jr_010_6CE1                              ; $6CDC: $18 $03

    ld   hl, $6525                                ; $6CDE: $21 $25 $65

jr_010_6CE1:
    ld   de, $8C00                                ; $6CE1: $11 $00 $8C
    ld   c, $C0                                   ; $6CE4: $0E $C0

jr_010_6CE6:
    ld   a, [hl+]                                 ; $6CE6: $2A
    ld   [de], a                                  ; $6CE7: $12
    inc  e                                        ; $6CE8: $1C
    dec  c                                        ; $6CE9: $0D
    jr   nz, jr_010_6CE6                          ; $6CEA: $20 $FA

    ret                                           ; $6CEC: $C9


    call Call_000_03E7                            ; $6CED: $CD $E7 $03
    call Call_000_04EA                            ; $6CF0: $CD $EA $04
    call Call_000_03DC                            ; $6CF3: $CD $DC $03
    call Call_010_6D41                            ; $6CF6: $CD $41 $6D
    ld   hl, $8FF0                                ; $6CF9: $21 $F0 $8F
    xor  a                                        ; $6CFC: $AF
    ld   c, $10                                   ; $6CFD: $0E $10

jr_010_6CFF:
    ld   [hl+], a                                 ; $6CFF: $22
    dec  c                                        ; $6D00: $0D
    jr   nz, jr_010_6CFF                          ; $6D01: $20 $FC

    xor  a                                        ; $6D03: $AF
    ldh  [$FFA1], a                               ; $6D04: $E0 $A1
    ldh  [$FFA2], a                               ; $6D06: $E0 $A2
    ldh  [rSCX], a                                ; $6D08: $E0 $43
    ldh  [$FFA0], a                               ; $6D0A: $E0 $A0
    ld   [$D3FE], a                               ; $6D0C: $EA $FE $D3
    ld   a, $FF                                   ; $6D0F: $3E $FF
    ld   [$D3E3], a                               ; $6D11: $EA $E3 $D3
    ld   [$D368], a                               ; $6D14: $EA $68 $D3
    call Call_000_1500                            ; $6D17: $CD $00 $15
    ld   a, $02                                   ; $6D1A: $3E $02
    ld   [$D368], a                               ; $6D1C: $EA $68 $D3
    ld   a, $E4                                   ; $6D1F: $3E $E4
    ldh  [rOBP0], a                               ; $6D21: $E0 $48
    ldh  [rBGP], a                                ; $6D23: $E0 $47
    ldh  [$FFAB], a                               ; $6D25: $E0 $AB
    ldh  [$FFAD], a                               ; $6D27: $E0 $AD
    ld   a, $D0                                   ; $6D29: $3E $D0
    ldh  [rOBP1], a                               ; $6D2B: $E0 $49
    ldh  [$FFAC], a                               ; $6D2D: $E0 $AC
    ld   a, $1F                                   ; $6D2F: $3E $1F
    ldh  [rWY], a                                 ; $6D31: $E0 $4A
    ld   a, $07                                   ; $6D33: $3E $07
    ldh  [rWX], a                                 ; $6D35: $E0 $4B
    ld   a, $E3                                   ; $6D37: $3E $E3
    ldh  [rLCDC], a                               ; $6D39: $E0 $40
    ld   a, $01                                   ; $6D3B: $3E $01
    ld   [$CFD2], a                               ; $6D3D: $EA $D2 $CF
    ret                                           ; $6D40: $C9


Call_010_6D41:
    ld   hl, Gfx_10_6637                          ; $6D41: $21 $37 $66
    ASSERT BANK(Gfx_10_6637) == BANK(@), "Gfx_10_6637 must stay in the same bank as this code"
    ld   bc, $9000                                ; $6D44: $01 $00 $90
    ld   de, $9530                                ; $6D47: $11 $30 $95
    call DecompressPlanarRLE                      ; $6D4A: $CD $5E $04
    ld   hl, Tilemap_10_65E5                      ; $6D4D: $21 $E5 $65
    ASSERT BANK(Tilemap_10_65E5) == BANK(@), "Tilemap_10_65E5 must stay in the same bank as this code"
    ld   bc, $9C00                                ; $6D50: $01 $00 $9C
    call DecompressRLE                            ; $6D53: $CD $3B $04
    ld   hl, $C1A0                                ; $6D56: $21 $A0 $C1
    ld   a, $50                                   ; $6D59: $3E $50
    ld   c, $0A                                   ; $6D5B: $0E $0A

jr_010_6D5D:
    ld   [hl+], a                                 ; $6D5D: $22
    dec  c                                        ; $6D5E: $0D
    jr   nz, jr_010_6D5D                          ; $6D5F: $20 $FC

    xor  a                                        ; $6D61: $AF
    ld   [$C0A1], a                               ; $6D62: $EA $A1 $C0
    ld   [$C0D2], a                               ; $6D65: $EA $D2 $C0
    ld   [$C0D4], a                               ; $6D68: $EA $D4 $C0
    ld   [$C0DD], a                               ; $6D6B: $EA $DD $C0
    ld   [$C0D3], a                               ; $6D6E: $EA $D3 $C0
    ld   [$C0D0], a                               ; $6D71: $EA $D0 $C0
    ld   [$C0D1], a                               ; $6D74: $EA $D1 $C0
    ret                                           ; $6D77: $C9


    xor  a                                        ; $6D78: $AF
    ld   [$C0D3], a                               ; $6D79: $EA $D3 $C0
    ld   a, [$C0A1]                               ; $6D7C: $FA $A1 $C0
    rst  $28                                      ; $6D7F: $EF
    sub  d                                        ; $6D80: $92
    ld   l, l                                     ; $6D81: $6D
    xor  h                                        ; $6D82: $AC
    ld   l, [hl]                                  ; $6D83: $6E
    sub  d                                        ; $6D84: $92
    ld   l, l                                     ; $6D85: $6D
    xor  h                                        ; $6D86: $AC
    ld   l, [hl]                                  ; $6D87: $6E
    rst  $20                                      ; $6D88: $E7
    ld   l, [hl]                                  ; $6D89: $6E
    xor  h                                        ; $6D8A: $AC
    ld   l, [hl]                                  ; $6D8B: $6E
    ld   h, $6F                                   ; $6D8C: $26 $6F
    ld   h, $6F                                   ; $6D8E: $26 $6F
    call c, $216F                         ; $6D90: $DC $6F $21
    and  [hl]                                     ; $6D93: $A6
    ld   l, [hl]                                  ; $6D94: $6E
    ld   a, [$C0D2]                               ; $6D95: $FA $D2 $C0
    ld   b, $00                                   ; $6D98: $06 $00
    ld   c, a                                     ; $6D9A: $4F
    add  hl, bc                                   ; $6D9B: $09
    ld   a, [hl]                                  ; $6D9C: $7E
    ld   [$C1EF], a                               ; $6D9D: $EA $EF $C1
    ld   a, [$C0DD]                               ; $6DA0: $FA $DD $C0
    inc  a                                        ; $6DA3: $3C
    ld   [$C0DD], a                               ; $6DA4: $EA $DD $C0
    cp   $01                                      ; $6DA7: $FE $01
    jr   z, jr_010_6DE8                           ; $6DA9: $28 $3D

    cp   $20                                      ; $6DAB: $FE $20
    jp   z, Jump_010_6E75                         ; $6DAD: $CA $75 $6E

    cp   $28                                      ; $6DB0: $FE $28
    jp   z, Jump_010_6E7A                         ; $6DB2: $CA $7A $6E

    cp   $30                                      ; $6DB5: $FE $30
    jp   z, Jump_010_6E7F                         ; $6DB7: $CA $7F $6E

    cp   $58                                      ; $6DBA: $FE $58
    jp   z, Jump_010_6E8A                         ; $6DBC: $CA $8A $6E

    cp   $80                                      ; $6DBF: $FE $80
    ret  c                                        ; $6DC1: $D8

    xor  a                                        ; $6DC2: $AF
    ld   [$C0DD], a                               ; $6DC3: $EA $DD $C0
    ld   a, $50                                   ; $6DC6: $3E $50
    ld   hl, $C1A0                                ; $6DC8: $21 $A0 $C1
    ld   [hl+], a                                 ; $6DCB: $22
    ld   [hl+], a                                 ; $6DCC: $22
    ld   [hl+], a                                 ; $6DCD: $22
    ld   [hl+], a                                 ; $6DCE: $22
    ld   [hl+], a                                 ; $6DCF: $22
    ld   [hl+], a                                 ; $6DD0: $22
    ld   [hl], a                                  ; $6DD1: $77
    ld   a, [$C0D2]                               ; $6DD2: $FA $D2 $C0
    inc  a                                        ; $6DD5: $3C
    ld   [$C0D2], a                               ; $6DD6: $EA $D2 $C0
    cp   $06                                      ; $6DD9: $FE $06
    ret  nz                                       ; $6DDB: $C0

    xor  a                                        ; $6DDC: $AF
    ld   [$C0D2], a                               ; $6DDD: $EA $D2 $C0
    ld   a, [$C0A1]                               ; $6DE0: $FA $A1 $C0
    inc  a                                        ; $6DE3: $3C
    ld   [$C0A1], a                               ; $6DE4: $EA $A1 $C0
    ret                                           ; $6DE7: $C9


jr_010_6DE8:
    ld   hl, $C110                                ; $6DE8: $21 $10 $C1
    ld   a, [$C0D4]                               ; $6DEB: $FA $D4 $C0
    ld   b, $00                                   ; $6DEE: $06 $00
    ld   c, a                                     ; $6DF0: $4F
    add  hl, bc                                   ; $6DF1: $09
    ld   b, $0A                                   ; $6DF2: $06 $0A
    ld   a, [$C0A1]                               ; $6DF4: $FA $A1 $C0
    and  a                                        ; $6DF7: $A7
    jr   z, jr_010_6E00                           ; $6DF8: $28 $06

    ld   a, l                                     ; $6DFA: $7D
    add  $10                                      ; $6DFB: $C6 $10
    ld   l, a                                     ; $6DFD: $6F
    ld   b, $0C                                   ; $6DFE: $06 $0C

jr_010_6E00:
    ld   a, [hl+]                                 ; $6E00: $2A
    and  a                                        ; $6E01: $A7
    jr   nz, jr_010_6E1F                          ; $6E02: $20 $1B

    inc  c                                        ; $6E04: $0C
    ld   a, c                                     ; $6E05: $79
    ld   [$C0D4], a                               ; $6E06: $EA $D4 $C0
    cp   b                                        ; $6E09: $B8
    jr   c, jr_010_6E00                           ; $6E0A: $38 $F4

    xor  a                                        ; $6E0C: $AF
    ld   [$C0DD], a                               ; $6E0D: $EA $DD $C0
    ld   [$C0D2], a                               ; $6E10: $EA $D2 $C0
    ld   [$C0D4], a                               ; $6E13: $EA $D4 $C0
    ld   a, [$C0A1]                               ; $6E16: $FA $A1 $C0
    add  $03                                      ; $6E19: $C6 $03
    ld   [$C0A1], a                               ; $6E1B: $EA $A1 $C0
    ret                                           ; $6E1E: $C9


jr_010_6E1F:
    ld   [$C0DC], a                               ; $6E1F: $EA $DC $C0
    ld   a, $01                                   ; $6E22: $3E $01
    ld   [$C0D3], a                               ; $6E24: $EA $D3 $C0
    ld   a, c                                     ; $6E27: $79
    inc  a                                        ; $6E28: $3C
    ld   [$C0D4], a                               ; $6E29: $EA $D4 $C0
    ld   a, [$C0A1]                               ; $6E2C: $FA $A1 $C0
    and  a                                        ; $6E2F: $A7
    jr   nz, jr_010_6E40                          ; $6E30: $20 $0E

    ld   a, [$C0DC]                               ; $6E32: $FA $DC $C0
    ld   [$C0E8], a                               ; $6E35: $EA $E8 $C0
    ld   hl, $C1A0                                ; $6E38: $21 $A0 $C1
    ld   a, $40                                   ; $6E3B: $3E $40
    ld   [hl+], a                                 ; $6E3D: $22
    jr   jr_010_6E49                              ; $6E3E: $18 $09

jr_010_6E40:
    ld   a, [$C0DC]                               ; $6E40: $FA $DC $C0
    ld   [$C0E9], a                               ; $6E43: $EA $E9 $C0
    ld   hl, $C1A1                                ; $6E46: $21 $A1 $C1

jr_010_6E49:
    ld   a, [$C0A1]                               ; $6E49: $FA $A1 $C0
    and  a                                        ; $6E4C: $A7
    jr   z, jr_010_6E62                           ; $6E4D: $28 $13

    ld   a, c                                     ; $6E4F: $79
    cp   $0B                                      ; $6E50: $FE $0B
    jr   nc, jr_010_6E5B                          ; $6E52: $30 $07

    add  $14                                      ; $6E54: $C6 $14
    ld   [hl], a                                  ; $6E56: $77
    ld   [$C0D0], a                               ; $6E57: $EA $D0 $C0
    ret                                           ; $6E5A: $C9


jr_010_6E5B:
    ld   a, $1F                                   ; $6E5B: $3E $1F
    ld   [hl], a                                  ; $6E5D: $77
    ld   [$C0D0], a                               ; $6E5E: $EA $D0 $C0
    ret                                           ; $6E61: $C9


jr_010_6E62:
    ld   a, c                                     ; $6E62: $79
    cp   $09                                      ; $6E63: $FE $09
    jr   nc, jr_010_6E6E                          ; $6E65: $30 $07

    add  $12                                      ; $6E67: $C6 $12
    ld   [hl], a                                  ; $6E69: $77
    ld   [$C0D1], a                               ; $6E6A: $EA $D1 $C0
    ret                                           ; $6E6D: $C9


jr_010_6E6E:
    ld   a, $1F                                   ; $6E6E: $3E $1F
    ld   [hl], a                                  ; $6E70: $77
    ld   [$C0D1], a                               ; $6E71: $EA $D1 $C0
    ret                                           ; $6E74: $C9


Jump_010_6E75:
    ld   hl, $C1A2                                ; $6E75: $21 $A2 $C1
    jr   jr_010_6E82                              ; $6E78: $18 $08

Jump_010_6E7A:
    ld   hl, $C1A3                                ; $6E7A: $21 $A3 $C1
    jr   jr_010_6E82                              ; $6E7D: $18 $03

Jump_010_6E7F:
    ld   hl, $C1A4                                ; $6E7F: $21 $A4 $C1

jr_010_6E82:
    ld   [hl], $0A                                ; $6E82: $36 $0A
    ld   a, $01                                   ; $6E84: $3E $01
    ld   [$C0D3], a                               ; $6E86: $EA $D3 $C0
    ret                                           ; $6E89: $C9


Jump_010_6E8A:
    ld   a, $01                                   ; $6E8A: $3E $01
    ld   [$C0D3], a                               ; $6E8C: $EA $D3 $C0
    ld   hl, $C1A6                                ; $6E8F: $21 $A6 $C1
    ld   c, $00                                   ; $6E92: $0E $00
    ld   a, [$C0DC]                               ; $6E94: $FA $DC $C0

jr_010_6E97:
    cp   $0A                                      ; $6E97: $FE $0A
    jr   c, jr_010_6EA0                           ; $6E99: $38 $05

    sub  $0A                                      ; $6E9B: $D6 $0A
    inc  c                                        ; $6E9D: $0C
    jr   jr_010_6E97                              ; $6E9E: $18 $F7

jr_010_6EA0:
    ld   [hl-], a                                 ; $6EA0: $32
    ld   a, c                                     ; $6EA1: $79
    and  a                                        ; $6EA2: $A7
    ret  z                                        ; $6EA3: $C8

    ld   [hl], a                                  ; $6EA4: $77
    ret                                           ; $6EA5: $C9


    ld   h, d                                     ; $6EA6: $62
    ld   l, e                                     ; $6EA7: $6B
    and  d                                        ; $6EA8: $A2
    xor  e                                        ; $6EA9: $AB
    ldh  [c], a                                   ; $6EAA: $E2
    DB   $EB                                      ; $6EAB: $EB
    ld   a, [$C0DD]                               ; $6EAC: $FA $DD $C0
    inc  a                                        ; $6EAF: $3C
    ld   [$C0DD], a                               ; $6EB0: $EA $DD $C0
    cp   $38                                      ; $6EB3: $FE $38
    jr   z, jr_010_6ED8                           ; $6EB5: $28 $21

    bit  2, a                                     ; $6EB7: $CB $57
    ret  z                                        ; $6EB9: $C8

    ld   hl, $6EA6                                ; $6EBA: $21 $A6 $6E
    ld   a, [$C0D2]                               ; $6EBD: $FA $D2 $C0
    ld   b, $00                                   ; $6EC0: $06 $00
    ld   c, a                                     ; $6EC2: $4F
    add  hl, bc                                   ; $6EC3: $09
    ld   a, [hl]                                  ; $6EC4: $7E
    ld   [$C1EF], a                               ; $6EC5: $EA $EF $C1
    ld   a, $01                                   ; $6EC8: $3E $01
    ld   [$C0D3], a                               ; $6ECA: $EA $D3 $C0
    ld   a, [$C0D2]                               ; $6ECD: $FA $D2 $C0
    cp   $06                                      ; $6ED0: $FE $06
    ret  nc                                       ; $6ED2: $D0

    inc  a                                        ; $6ED3: $3C
    ld   [$C0D2], a                               ; $6ED4: $EA $D2 $C0
    ret                                           ; $6ED7: $C9


jr_010_6ED8:
    xor  a                                        ; $6ED8: $AF
    ld   [$C0D2], a                               ; $6ED9: $EA $D2 $C0
    ld   [$C0DD], a                               ; $6EDC: $EA $DD $C0
    ld   a, [$C0A1]                               ; $6EDF: $FA $A1 $C0
    dec  a                                        ; $6EE2: $3D
    ld   [$C0A1], a                               ; $6EE3: $EA $A1 $C0
    ret                                           ; $6EE6: $C9


    ld   a, [$C0DD]                               ; $6EE7: $FA $DD $C0
    inc  a                                        ; $6EEA: $3C
    ld   [$C0DD], a                               ; $6EEB: $EA $DD $C0

Call_010_6EEE:
    cp   $01                                      ; $6EEE: $FE $01
    jr   z, jr_010_6F19                           ; $6EF0: $28 $27

    cp   $20                                      ; $6EF2: $FE $20
    jp   z, Jump_010_6F19                         ; $6EF4: $CA $19 $6F

    cp   $28                                      ; $6EF7: $FE $28
    jp   z, Jump_010_6F19                         ; $6EF9: $CA $19 $6F

    cp   $30                                      ; $6EFC: $FE $30
    jp   z, Jump_010_6F19                         ; $6EFE: $CA $19 $6F

    cp   $58                                      ; $6F01: $FE $58
    jp   z, Jump_010_6F19                         ; $6F03: $CA $19 $6F

    cp   $80                                      ; $6F06: $FE $80
    ret  c                                        ; $6F08: $D8

    xor  a                                        ; $6F09: $AF
    ld   [$C0D2], a                               ; $6F0A: $EA $D2 $C0
    ld   [$C0DD], a                               ; $6F0D: $EA $DD $C0
    ld   [$C0D4], a                               ; $6F10: $EA $D4 $C0
    ld   a, $06                                   ; $6F13: $3E $06
    ld   [$C0A1], a                               ; $6F15: $EA $A1 $C0
    ret                                           ; $6F18: $C9


Jump_010_6F19:
jr_010_6F19:
    ld   a, $01                                   ; $6F19: $3E $01
    ld   [$C0D3], a                               ; $6F1B: $EA $D3 $C0
    ld   a, [$C0D2]                               ; $6F1E: $FA $D2 $C0
    inc  a                                        ; $6F21: $3C
    ld   [$C0D2], a                               ; $6F22: $EA $D2 $C0
    ret                                           ; $6F25: $C9


    ld   a, [$C0DD]                               ; $6F26: $FA $DD $C0
    inc  a                                        ; $6F29: $3C
    ld   [$C0DD], a                               ; $6F2A: $EA $DD $C0
    cp   $01                                      ; $6F2D: $FE $01
    jr   z, jr_010_6F6B                           ; $6F2F: $28 $3A

    cp   $20                                      ; $6F31: $FE $20
    jp   z, Jump_010_6F9F                         ; $6F33: $CA $9F $6F

    cp   $28                                      ; $6F36: $FE $28
    jp   z, Jump_010_6FA4                         ; $6F38: $CA $A4 $6F

    cp   $30                                      ; $6F3B: $FE $30
    jp   z, Jump_010_6FA9                         ; $6F3D: $CA $A9 $6F

    cp   $58                                      ; $6F40: $FE $58
    jp   z, Jump_010_6FB4                         ; $6F42: $CA $B4 $6F

    cp   $80                                      ; $6F45: $FE $80
    ret  c                                        ; $6F47: $D8

jr_010_6F48:
    ld   a, $50                                   ; $6F48: $3E $50
    ld   hl, $C1A0                                ; $6F4A: $21 $A0 $C1
    ld   [hl+], a                                 ; $6F4D: $22
    ld   [hl+], a                                 ; $6F4E: $22
    ld   [hl+], a                                 ; $6F4F: $22
    ld   [hl+], a                                 ; $6F50: $22
    ld   [hl+], a                                 ; $6F51: $22
    ld   [hl+], a                                 ; $6F52: $22
    ld   [hl], a                                  ; $6F53: $77
    xor  a                                        ; $6F54: $AF
    ld   [$C0D2], a                               ; $6F55: $EA $D2 $C0
    ld   [$C0DD], a                               ; $6F58: $EA $DD $C0
    ld   [$C0D3], a                               ; $6F5B: $EA $D3 $C0
    ld   a, $E3                                   ; $6F5E: $3E $E3
    ld   [$C1EF], a                               ; $6F60: $EA $EF $C1
    ld   a, [$C0A1]                               ; $6F63: $FA $A1 $C0
    inc  a                                        ; $6F66: $3C
    ld   [$C0A1], a                               ; $6F67: $EA $A1 $C0
    ret                                           ; $6F6A: $C9


jr_010_6F6B:
    ld   a, $01                                   ; $6F6B: $3E $01
    ld   [$C0D3], a                               ; $6F6D: $EA $D3 $C0
    ld   a, [$C0A1]                               ; $6F70: $FA $A1 $C0
    cp   $07                                      ; $6F73: $FE $07
    jr   z, jr_010_6F8D                           ; $6F75: $28 $16

    ld   a, [$C0D1]                               ; $6F77: $FA $D1 $C0
    and  a                                        ; $6F7A: $A7
    jr   z, jr_010_6F48                           ; $6F7B: $28 $CB

    ld   a, $A2                                   ; $6F7D: $3E $A2
    ld   [$C1EF], a                               ; $6F7F: $EA $EF $C1
    ld   hl, $C1A0                                ; $6F82: $21 $A0 $C1
    ld   a, $40                                   ; $6F85: $3E $40
    ld   [hl+], a                                 ; $6F87: $22
    ld   a, [$C0D1]                               ; $6F88: $FA $D1 $C0
    ld   [hl], a                                  ; $6F8B: $77
    ret                                           ; $6F8C: $C9


jr_010_6F8D:
    ld   a, [$C0D0]                               ; $6F8D: $FA $D0 $C0
    and  a                                        ; $6F90: $A7
    jr   z, jr_010_6F48                           ; $6F91: $28 $B5

    ld   a, $AB                                   ; $6F93: $3E $AB
    ld   [$C1EF], a                               ; $6F95: $EA $EF $C1
    ld   a, [$C0D0]                               ; $6F98: $FA $D0 $C0
    ld   [$C1A1], a                               ; $6F9B: $EA $A1 $C1
    ret                                           ; $6F9E: $C9


Jump_010_6F9F:
    ld   hl, $C1A2                                ; $6F9F: $21 $A2 $C1
    jr   jr_010_6FAC                              ; $6FA2: $18 $08

Jump_010_6FA4:
    ld   hl, $C1A3                                ; $6FA4: $21 $A3 $C1
    jr   jr_010_6FAC                              ; $6FA7: $18 $03

Jump_010_6FA9:
    ld   hl, $C1A4                                ; $6FA9: $21 $A4 $C1

jr_010_6FAC:
    ld   [hl], $0A                                ; $6FAC: $36 $0A
    ld   a, $01                                   ; $6FAE: $3E $01
    ld   [$C0D3], a                               ; $6FB0: $EA $D3 $C0
    ret                                           ; $6FB3: $C9


Jump_010_6FB4:
    ld   a, $01                                   ; $6FB4: $3E $01
    ld   [$C0D3], a                               ; $6FB6: $EA $D3 $C0
    ld   hl, $C1A6                                ; $6FB9: $21 $A6 $C1
    ld   c, $00                                   ; $6FBC: $0E $00
    ld   a, [$C0A1]                               ; $6FBE: $FA $A1 $C0
    cp   $07                                      ; $6FC1: $FE $07
    jr   z, jr_010_6FCA                           ; $6FC3: $28 $05

    ld   a, [$C0E8]                               ; $6FC5: $FA $E8 $C0
    jr   jr_010_6FCD                              ; $6FC8: $18 $03

jr_010_6FCA:
    ld   a, [$C0E9]                               ; $6FCA: $FA $E9 $C0

jr_010_6FCD:
    cp   $0A                                      ; $6FCD: $FE $0A
    jr   c, jr_010_6FD6                           ; $6FCF: $38 $05

    sub  $0A                                      ; $6FD1: $D6 $0A
    inc  c                                        ; $6FD3: $0C
    jr   jr_010_6FCD                              ; $6FD4: $18 $F7

jr_010_6FD6:
    ld   [hl-], a                                 ; $6FD6: $32
    ld   a, c                                     ; $6FD7: $79
    and  a                                        ; $6FD8: $A7
    ret  z                                        ; $6FD9: $C8

    ld   [hl], a                                  ; $6FDA: $77
    ret                                           ; $6FDB: $C9


    ld   a, [$C0D2]                               ; $6FDC: $FA $D2 $C0
    and  a                                        ; $6FDF: $A7
    jr   nz, jr_010_7006                          ; $6FE0: $20 $24

    ldh  a, [$FFA9]                               ; $6FE2: $F0 $A9
    and  $03                                      ; $6FE4: $E6 $03
    ret  nz                                       ; $6FE6: $C0

    ld   a, $01                                   ; $6FE7: $3E $01
    ld   [$C0D3], a                               ; $6FE9: $EA $D3 $C0
    ld   a, [$C0D4]                               ; $6FEC: $FA $D4 $C0
    ld   hl, $702B                                ; $6FEF: $21 $2B $70
    ld   b, $00                                   ; $6FF2: $06 $00
    ld   c, a                                     ; $6FF4: $4F
    add  hl, bc                                   ; $6FF5: $09
    ld   a, [hl]                                  ; $6FF6: $7E
    ld   [$C1A0], a                               ; $6FF7: $EA $A0 $C1
    ld   a, c                                     ; $6FFA: $79
    inc  a                                        ; $6FFB: $3C
    ld   [$C0D4], a                               ; $6FFC: $EA $D4 $C0
    cp   $0E                                      ; $6FFF: $FE $0E
    ret  c                                        ; $7001: $D8

    ld   [$C0D2], a                               ; $7002: $EA $D2 $C0
    ret                                           ; $7005: $C9


jr_010_7006:
    ld   a, [$C0E0]                               ; $7006: $FA $E0 $C0
    cp   $03                                      ; $7009: $FE $03
    ret  nc                                       ; $700B: $D0

    ldh  a, [$FF81]                               ; $700C: $F0 $81
    and  $07                                      ; $700E: $E6 $07
    ret  z                                        ; $7010: $C8

    ld   a, $10                                   ; $7011: $3E $10
    ld   [$C18B], a                               ; $7013: $EA $8B $C1
    ld   a, $08                                   ; $7016: $3E $08
    ld   [$C0A0], a                               ; $7018: $EA $A0 $C0
    xor  a                                        ; $701B: $AF
    ld   [$C0A1], a                               ; $701C: $EA $A1 $C0
    ld   a, [$C0A0]                               ; $701F: $FA $A0 $C0
    ld   [$CFD1], a                               ; $7022: $EA $D1 $CF
    ld   a, $09                                   ; $7025: $3E $09
    ld   [$C0A0], a                               ; $7027: $EA $A0 $C0
    ret                                           ; $702A: $C9


    inc  l                                        ; $702B: $2C
    dec  l                                        ; $702C: $2D
    ld   l, $2F                                   ; $702D: $2E $2F
    dec  sp                                       ; $702F: $3B
    inc  a                                        ; $7030: $3C
    dec  a                                        ; $7031: $3D
    ld   a, $3F                                   ; $7032: $3E $3F
    ld   c, e                                     ; $7034: $4B
    ld   c, h                                     ; $7035: $4C
    ld   c, l                                     ; $7036: $4D
    ld   c, [hl]                                  ; $7037: $4E
    ld   c, a                                     ; $7038: $4F
    ld   d, b                                     ; $7039: $50
    ld   d, b                                     ; $703A: $50
    ld   a, [$C0A1]                               ; $703B: $FA $A1 $C0
    rst  $28                                      ; $703E: $EF
    ld   d, c                                     ; $703F: $51
    ld   [hl], b                                  ; $7040: $70
    ld   d, c                                     ; $7041: $51
    ld   [hl], b                                  ; $7042: $70
    ld   d, c                                     ; $7043: $51
    ld   [hl], b                                  ; $7044: $70
    ld   d, c                                     ; $7045: $51
    ld   [hl], b                                  ; $7046: $70
    ld   [hl], h                                  ; $7047: $74
    ld   [hl], b                                  ; $7048: $70
    ld   d, c                                     ; $7049: $51
    ld   [hl], b                                  ; $704A: $70
    ld   d, c                                     ; $704B: $51
    ld   [hl], b                                  ; $704C: $70
    ld   d, c                                     ; $704D: $51
    ld   [hl], b                                  ; $704E: $70
    push bc                                       ; $704F: $C5
    ld   [hl], b                                  ; $7050: $70
    ld   a, [$C0D3]                               ; $7051: $FA $D3 $C0
    and  a                                        ; $7054: $A7
    ret  z                                        ; $7055: $C8

    ld   a, [$C1EF]                               ; $7056: $FA $EF $C1
    ld   h, $9C                                   ; $7059: $26 $9C
    ld   l, a                                     ; $705B: $6F
    ld   de, $C1A0                                ; $705C: $11 $A0 $C1
    ld   a, [de]                                  ; $705F: $1A
    ld   [hl+], a                                 ; $7060: $22
    inc  e                                        ; $7061: $1C
    ld   a, [de]                                  ; $7062: $1A
    ld   [hl+], a                                 ; $7063: $22
    inc  e                                        ; $7064: $1C
    ld   a, [de]                                  ; $7065: $1A
    ld   [hl+], a                                 ; $7066: $22
    inc  e                                        ; $7067: $1C
    ld   a, [de]                                  ; $7068: $1A
    ld   [hl+], a                                 ; $7069: $22
    inc  e                                        ; $706A: $1C
    ld   a, [de]                                  ; $706B: $1A
    ld   [hl+], a                                 ; $706C: $22
    inc  e                                        ; $706D: $1C
    ld   a, [de]                                  ; $706E: $1A
    ld   [hl+], a                                 ; $706F: $22
    inc  e                                        ; $7070: $1C
    ld   a, [de]                                  ; $7071: $1A
    ld   [hl], a                                  ; $7072: $77
    ret                                           ; $7073: $C9


    ld   a, [$C0D3]                               ; $7074: $FA $D3 $C0
    and  a                                        ; $7077: $A7
    ret  z                                        ; $7078: $C8

    ld   a, [$C0D2]                               ; $7079: $FA $D2 $C0
    cp   $01                                      ; $707C: $FE $01
    jr   z, jr_010_7091                           ; $707E: $28 $11

    cp   $02                                      ; $7080: $FE $02
    jr   z, jr_010_709E                           ; $7082: $28 $1A

    cp   $03                                      ; $7084: $FE $03
    jr   z, jr_010_70A4                           ; $7086: $28 $1C

    cp   $04                                      ; $7088: $FE $04
    jr   z, jr_010_70AA                           ; $708A: $28 $1E

    cp   $05                                      ; $708C: $FE $05
    jr   z, jr_010_70B0                           ; $708E: $28 $20

    ret                                           ; $7090: $C9


jr_010_7091:
    ld   hl, $9C64                                ; $7091: $21 $64 $9C
    ld   a, $0C                                   ; $7094: $3E $0C
    ld   [hl+], a                                 ; $7096: $22
    inc  a                                        ; $7097: $3C
    ld   [hl+], a                                 ; $7098: $22
    inc  a                                        ; $7099: $3C
    ld   [hl+], a                                 ; $709A: $22
    inc  a                                        ; $709B: $3C
    ld   [hl], a                                  ; $709C: $77
    ret                                           ; $709D: $C9


jr_010_709E:
    ld   a, $0A                                   ; $709E: $3E $0A
    ld   [$9C68], a                               ; $70A0: $EA $68 $9C
    ret                                           ; $70A3: $C9


jr_010_70A4:
    ld   a, $0A                                   ; $70A4: $3E $0A
    ld   [$9C69], a                               ; $70A6: $EA $69 $9C
    ret                                           ; $70A9: $C9


jr_010_70AA:
    ld   a, $0A                                   ; $70AA: $3E $0A
    ld   [$9C6A], a                               ; $70AC: $EA $6A $9C
    ret                                           ; $70AF: $C9


jr_010_70B0:
    ld   hl, $9C6B                                ; $70B0: $21 $6B $9C
    ld   de, $C0E0                                ; $70B3: $11 $E0 $C0
    ld   a, [de]                                  ; $70B6: $1A
    ld   [hl+], a                                 ; $70B7: $22
    inc  e                                        ; $70B8: $1C
    ld   a, [de]                                  ; $70B9: $1A
    ld   [hl+], a                                 ; $70BA: $22
    inc  e                                        ; $70BB: $1C
    ld   a, [de]                                  ; $70BC: $1A
    ld   [hl+], a                                 ; $70BD: $22
    inc  e                                        ; $70BE: $1C
    ld   a, [de]                                  ; $70BF: $1A
    ld   [hl+], a                                 ; $70C0: $22
    inc  e                                        ; $70C1: $1C
    ld   a, [de]                                  ; $70C2: $1A
    ld   [hl], a                                  ; $70C3: $77
    ret                                           ; $70C4: $C9


    ld   a, [$C0D3]                               ; $70C5: $FA $D3 $C0
    and  a                                        ; $70C8: $A7
    ret  z                                        ; $70C9: $C8

    ld   a, [$C1EF]                               ; $70CA: $FA $EF $C1
    ld   h, $9C                                   ; $70CD: $26 $9C
    ld   l, a                                     ; $70CF: $6F
    inc  a                                        ; $70D0: $3C
    ld   [$C1EF], a                               ; $70D1: $EA $EF $C1
    ld   a, [$C1A0]                               ; $70D4: $FA $A0 $C1
    ld   [hl], a                                  ; $70D7: $77
    ret                                           ; $70D8: $C9

; $F27 bytes of free space start at $70D9.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

