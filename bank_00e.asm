; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00e", ROMX[$4000], BANK[$e]

    ld   a, [$D76D]                               ; $4000: $FA $6D $D7
    and  a                                        ; $4003: $A7
    jr   z, jr_00E_4018                           ; $4004: $28 $12

    cp   $01                                      ; $4006: $FE $01
    jr   nz, jr_00E_400E                          ; $4008: $20 $04

    call Call_00E_417A                            ; $400A: $CD $7A $41
    ret                                           ; $400D: $C9


jr_00E_400E:
    call Call_00E_4196                            ; $400E: $CD $96 $41
    ld   de, $9CD1                                ; $4011: $11 $D1 $9C
    ld   a, $79                                   ; $4014: $3E $79
    ld   [de], a                                  ; $4016: $12
    ret                                           ; $4017: $C9


jr_00E_4018:
    ld   a, [$D777]                               ; $4018: $FA $77 $D7
    and  a                                        ; $401B: $A7
    jr   z, jr_00E_4052                           ; $401C: $28 $34

    ld   a, [$D772]                               ; $401E: $FA $72 $D7
    ld   h, a                                     ; $4021: $67
    ld   a, [$D773]                               ; $4022: $FA $73 $D7
    ld   l, a                                     ; $4025: $6F
    xor  a                                        ; $4026: $AF
    ld   [hl+], a                                 ; $4027: $22
    ld   [hl+], a                                 ; $4028: $22
    ld   [hl+], a                                 ; $4029: $22
    ld   [hl+], a                                 ; $402A: $22
    ld   [hl+], a                                 ; $402B: $22
    ld   [hl+], a                                 ; $402C: $22
    ld   [hl+], a                                 ; $402D: $22
    ld   [hl+], a                                 ; $402E: $22
    ld   [hl+], a                                 ; $402F: $22
    ld   [hl+], a                                 ; $4030: $22
    ld   [hl+], a                                 ; $4031: $22
    ld   [hl+], a                                 ; $4032: $22
    ld   [hl+], a                                 ; $4033: $22
    ld   [hl+], a                                 ; $4034: $22
    ld   [hl+], a                                 ; $4035: $22
    ld   [hl+], a                                 ; $4036: $22
    ld   a, h                                     ; $4037: $7C
    cp   $97                                      ; $4038: $FE $97
    jr   nz, jr_00E_4049                          ; $403A: $20 $0D

    ld   a, $95                                   ; $403C: $3E $95
    ld   [$D772], a                               ; $403E: $EA $72 $D7
    xor  a                                        ; $4041: $AF
    ld   [$D773], a                               ; $4042: $EA $73 $D7
    ld   [$D777], a                               ; $4045: $EA $77 $D7
    ret                                           ; $4048: $C9


jr_00E_4049:
    ld   a, h                                     ; $4049: $7C
    ld   [$D772], a                               ; $404A: $EA $72 $D7
    ld   a, l                                     ; $404D: $7D
    ld   [$D773], a                               ; $404E: $EA $73 $D7
    ret                                           ; $4051: $C9


jr_00E_4052:
    ld   a, [$D776]                               ; $4052: $FA $76 $D7
    and  a                                        ; $4055: $A7
    jr   z, jr_00E_4073                           ; $4056: $28 $1B

    cp   $01                                      ; $4058: $FE $01
    jr   nz, jr_00E_4066                          ; $405A: $20 $0A

    ld   a, [$D70E]                               ; $405C: $FA $0E $D7
    and  $0F                                      ; $405F: $E6 $0F
    ret  nz                                       ; $4061: $C0

    call Call_00E_417A                            ; $4062: $CD $7A $41
    ret                                           ; $4065: $C9


jr_00E_4066:
    xor  a                                        ; $4066: $AF
    ld   [$D776], a                               ; $4067: $EA $76 $D7
    ld   a, $01                                   ; $406A: $3E $01
    ld   [$D777], a                               ; $406C: $EA $77 $D7
    call Call_00E_418F                            ; $406F: $CD $8F $41
    ret                                           ; $4072: $C9


jr_00E_4073:
    ld   a, [$D775]                               ; $4073: $FA $75 $D7
    bit  4, a                                     ; $4076: $CB $67
    jr   nz, jr_00E_4082                          ; $4078: $20 $08

    cp   $04                                      ; $407A: $FE $04
    jr   nz, jr_00E_4084                          ; $407C: $20 $06

    xor  a                                        ; $407E: $AF
    ld   [$D775], a                               ; $407F: $EA $75 $D7

jr_00E_4082:
    jr   jr_00E_4089                              ; $4082: $18 $05

jr_00E_4084:
    inc  a                                        ; $4084: $3C
    ld   [$D775], a                               ; $4085: $EA $75 $D7
    ret                                           ; $4088: $C9


jr_00E_4089:
    ld   a, [$D772]                               ; $4089: $FA $72 $D7
    ld   d, a                                     ; $408C: $57
    ld   a, [$D773]                               ; $408D: $FA $73 $D7
    ld   e, a                                     ; $4090: $5F
    ld   a, [$D770]                               ; $4091: $FA $70 $D7
    ld   h, a                                     ; $4094: $67
    ld   a, [$D771]                               ; $4095: $FA $71 $D7
    ld   l, a                                     ; $4098: $6F
    ld   a, [hl+]                                 ; $4099: $2A
    cp   $FF                                      ; $409A: $FE $FF
    jr   z, jr_00E_40C8                           ; $409C: $28 $2A

    ld   [de], a                                  ; $409E: $12
    inc  de                                       ; $409F: $13
    ld   [de], a                                  ; $40A0: $12
    inc  de                                       ; $40A1: $13
    ld   a, [hl+]                                 ; $40A2: $2A
    ld   [de], a                                  ; $40A3: $12
    inc  de                                       ; $40A4: $13
    ld   [de], a                                  ; $40A5: $12
    inc  de                                       ; $40A6: $13
    ld   a, [hl+]                                 ; $40A7: $2A
    ld   [de], a                                  ; $40A8: $12
    inc  de                                       ; $40A9: $13
    ld   [de], a                                  ; $40AA: $12
    inc  de                                       ; $40AB: $13
    ld   a, [hl+]                                 ; $40AC: $2A
    ld   [de], a                                  ; $40AD: $12
    inc  de                                       ; $40AE: $13
    ld   [de], a                                  ; $40AF: $12
    inc  de                                       ; $40B0: $13
    ld   a, [hl+]                                 ; $40B1: $2A
    ld   [de], a                                  ; $40B2: $12
    inc  de                                       ; $40B3: $13
    ld   [de], a                                  ; $40B4: $12
    inc  de                                       ; $40B5: $13
    ld   a, [hl+]                                 ; $40B6: $2A
    ld   [de], a                                  ; $40B7: $12
    inc  de                                       ; $40B8: $13
    ld   [de], a                                  ; $40B9: $12
    inc  de                                       ; $40BA: $13
    ld   a, [hl+]                                 ; $40BB: $2A
    ld   [de], a                                  ; $40BC: $12
    inc  de                                       ; $40BD: $13
    ld   [de], a                                  ; $40BE: $12
    inc  de                                       ; $40BF: $13
    ld   a, [hl+]                                 ; $40C0: $2A
    ld   [de], a                                  ; $40C1: $12
    inc  de                                       ; $40C2: $13
    ld   [de], a                                  ; $40C3: $12
    inc  de                                       ; $40C4: $13
    jp   Jump_00E_4164                            ; $40C5: $C3 $64 $41


jr_00E_40C8:
    ld   a, [hl+]                                 ; $40C8: $2A
    cp   $FF                                      ; $40C9: $FE $FF
    jr   z, jr_00E_40FD                           ; $40CB: $28 $30

    ld   bc, $0006                                ; $40CD: $01 $06 $00
    add  hl, bc                                   ; $40D0: $09
    ld   a, h                                     ; $40D1: $7C
    ld   [$D770], a                               ; $40D2: $EA $70 $D7
    ld   a, l                                     ; $40D5: $7D
    ld   [$D771], a                               ; $40D6: $EA $71 $D7
    ld   a, [$D76C]                               ; $40D9: $FA $6C $D7
    and  a                                        ; $40DC: $A7
    jr   nz, jr_00E_40EE                          ; $40DD: $20 $0F

    inc  a                                        ; $40DF: $3C
    ld   [$D76C], a                               ; $40E0: $EA $6C $D7
    ld   a, $95                                   ; $40E3: $3E $95
    ld   [$D772], a                               ; $40E5: $EA $72 $D7
    ld   a, $B0                                   ; $40E8: $3E $B0
    ld   [$D773], a                               ; $40EA: $EA $73 $D7
    ret                                           ; $40ED: $C9


jr_00E_40EE:
    xor  a                                        ; $40EE: $AF
    ld   [$D76C], a                               ; $40EF: $EA $6C $D7
    ld   a, $96                                   ; $40F2: $3E $96
    ld   [$D772], a                               ; $40F4: $EA $72 $D7
    ld   a, $50                                   ; $40F7: $3E $50
    ld   [$D773], a                               ; $40F9: $EA $73 $D7
    ret                                           ; $40FC: $C9


jr_00E_40FD:
    ld   a, [hl+]                                 ; $40FD: $2A
    cp   $FF                                      ; $40FE: $FE $FF
    jr   z, jr_00E_4123                           ; $4100: $28 $21

    ld   bc, $0005                                ; $4102: $01 $05 $00
    add  hl, bc                                   ; $4105: $09
    ld   a, h                                     ; $4106: $7C
    ld   [$D770], a                               ; $4107: $EA $70 $D7
    ld   a, l                                     ; $410A: $7D
    ld   [$D771], a                               ; $410B: $EA $71 $D7
    ld   a, $95                                   ; $410E: $3E $95
    ld   [$D772], a                               ; $4110: $EA $72 $D7
    xor  a                                        ; $4113: $AF
    ld   [$D773], a                               ; $4114: $EA $73 $D7
    ld   [$D775], a                               ; $4117: $EA $75 $D7
    ld   [$D76C], a                               ; $411A: $EA $6C $D7
    ld   a, $01                                   ; $411D: $3E $01
    ld   [$D776], a                               ; $411F: $EA $76 $D7
    ret                                           ; $4122: $C9


jr_00E_4123:
    ld   a, $01                                   ; $4123: $3E $01
    ld   [$D76D], a                               ; $4125: $EA $6D $D7
    ld   a, $95                                   ; $4128: $3E $95
    ld   [$D772], a                               ; $412A: $EA $72 $D7
    xor  a                                        ; $412D: $AF
    ld   [$D773], a                               ; $412E: $EA $73 $D7
    ret                                           ; $4131: $C9


    ld   a, [$D767]                               ; $4132: $FA $67 $D7
    inc  a                                        ; $4135: $3C
    ld   [$D767], a                               ; $4136: $EA $67 $D7
    xor  a                                        ; $4139: $AF
    ld   [$D774], a                               ; $413A: $EA $74 $D7
    ld   [$D770], a                               ; $413D: $EA $70 $D7
    ld   [$D771], a                               ; $4140: $EA $71 $D7
    ld   [$D772], a                               ; $4143: $EA $72 $D7
    ld   [$D773], a                               ; $4146: $EA $73 $D7
    ld   a, [$D540]                               ; $4149: $FA $40 $D5
    dec  a                                        ; $414C: $3D
    jr   nz, jr_00E_4153                          ; $414D: $20 $04

    ld   [$D540], a                               ; $414F: $EA $40 $D5
    ret                                           ; $4152: $C9


jr_00E_4153:
    ld   [$D540], a                               ; $4153: $EA $40 $D5
    ld   b, a                                     ; $4156: $47
    ld   hl, $D541                                ; $4157: $21 $41 $D5
    ld   de, $D542                                ; $415A: $11 $42 $D5

jr_00E_415D:
    ld   a, [de]                                  ; $415D: $1A
    ld   [hl+], a                                 ; $415E: $22
    dec  b                                        ; $415F: $05
    ret  z                                        ; $4160: $C8

    inc  de                                       ; $4161: $13
    jr   jr_00E_415D                              ; $4162: $18 $F9

Jump_00E_4164:
    ld   a, h                                     ; $4164: $7C
    ld   [$D770], a                               ; $4165: $EA $70 $D7
    ld   a, l                                     ; $4168: $7D
    ld   [$D771], a                               ; $4169: $EA $71 $D7
    ld   a, d                                     ; $416C: $7A
    ld   [$D772], a                               ; $416D: $EA $72 $D7
    ld   a, e                                     ; $4170: $7B
    ld   [$D773], a                               ; $4171: $EA $73 $D7
    ld   a, $3D                                   ; $4174: $3E $3D
    ld   [$D360], a                               ; $4176: $EA $60 $D3
    ret                                           ; $4179: $C9


Call_00E_417A:
    ld   a, [$D70E]                               ; $417A: $FA $0E $D7
    bit  4, a                                     ; $417D: $CB $67
    jr   z, jr_00E_4188                           ; $417F: $28 $07

    ld   de, $9CD1                                ; $4181: $11 $D1 $9C
    ld   a, $79                                   ; $4184: $3E $79
    ld   [de], a                                  ; $4186: $12
    ret                                           ; $4187: $C9


jr_00E_4188:
    ld   de, $9CD1                                ; $4188: $11 $D1 $9C
    ld   a, $05                                   ; $418B: $3E $05
    ld   [de], a                                  ; $418D: $12
    ret                                           ; $418E: $C9


Call_00E_418F:
    ld   de, $9CD1                                ; $418F: $11 $D1 $9C
    ld   a, $79                                   ; $4192: $3E $79
    ld   [de], a                                  ; $4194: $12
    ret                                           ; $4195: $C9


Call_00E_4196:
    ld   a, [$D772]                               ; $4196: $FA $72 $D7
    ld   h, a                                     ; $4199: $67
    ld   a, [$D773]                               ; $419A: $FA $73 $D7
    ld   l, a                                     ; $419D: $6F
    xor  a                                        ; $419E: $AF
    ld   [hl+], a                                 ; $419F: $22
    ld   [hl+], a                                 ; $41A0: $22
    ld   [hl+], a                                 ; $41A1: $22
    ld   [hl+], a                                 ; $41A2: $22
    ld   [hl+], a                                 ; $41A3: $22
    ld   [hl+], a                                 ; $41A4: $22
    ld   [hl+], a                                 ; $41A5: $22
    ld   [hl+], a                                 ; $41A6: $22
    ld   [hl+], a                                 ; $41A7: $22
    ld   [hl+], a                                 ; $41A8: $22
    ld   [hl+], a                                 ; $41A9: $22
    ld   [hl+], a                                 ; $41AA: $22
    ld   [hl+], a                                 ; $41AB: $22
    ld   [hl+], a                                 ; $41AC: $22
    ld   [hl+], a                                 ; $41AD: $22
    ld   [hl+], a                                 ; $41AE: $22
    ld   a, h                                     ; $41AF: $7C
    cp   $97                                      ; $41B0: $FE $97
    jr   nz, jr_00E_41F5                          ; $41B2: $20 $41

    ld   a, $95                                   ; $41B4: $3E $95
    ld   [$D772], a                               ; $41B6: $EA $72 $D7
    xor  a                                        ; $41B9: $AF
    ld   [$D773], a                               ; $41BA: $EA $73 $D7
    ld   [$D777], a                               ; $41BD: $EA $77 $D7
    ld   a, [$D767]                               ; $41C0: $FA $67 $D7
    inc  a                                        ; $41C3: $3C
    ld   [$D767], a                               ; $41C4: $EA $67 $D7
    xor  a                                        ; $41C7: $AF
    ld   [$D774], a                               ; $41C8: $EA $74 $D7
    ld   [$D770], a                               ; $41CB: $EA $70 $D7
    ld   [$D771], a                               ; $41CE: $EA $71 $D7
    ld   [$D772], a                               ; $41D1: $EA $72 $D7
    ld   [$D773], a                               ; $41D4: $EA $73 $D7
    ld   [$D76D], a                               ; $41D7: $EA $6D $D7
    ld   a, [$D540]                               ; $41DA: $FA $40 $D5
    dec  a                                        ; $41DD: $3D
    jr   nz, jr_00E_41E4                          ; $41DE: $20 $04

    ld   [$D540], a                               ; $41E0: $EA $40 $D5
    ret                                           ; $41E3: $C9


jr_00E_41E4:
    ld   [$D540], a                               ; $41E4: $EA $40 $D5
    ld   b, a                                     ; $41E7: $47
    ld   hl, $D541                                ; $41E8: $21 $41 $D5
    ld   de, $D542                                ; $41EB: $11 $42 $D5

jr_00E_41EE:
    ld   a, [de]                                  ; $41EE: $1A
    ld   [hl+], a                                 ; $41EF: $22
    dec  b                                        ; $41F0: $05
    ret  z                                        ; $41F1: $C8

    inc  de                                       ; $41F2: $13
    jr   jr_00E_41EE                              ; $41F3: $18 $F9

jr_00E_41F5:
    ld   a, h                                     ; $41F5: $7C
    ld   [$D772], a                               ; $41F6: $EA $72 $D7
    ld   a, l                                     ; $41F9: $7D
    ld   [$D773], a                               ; $41FA: $EA $73 $D7
    ret                                           ; $41FD: $C9

; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_41FE::
    INCBIN "gfx/text/text_0E_41FE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_44F6::
    INCBIN "gfx/text/text_0E_44F6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_484E::
    INCBIN "gfx/text/text_0E_484E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_4AA6::
    INCBIN "gfx/text/text_0E_4AA6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_4DA6::
    INCBIN "gfx/text/text_0E_4DA6.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_4FDE::
    INCBIN "gfx/text/text_0E_4FDE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_503E::
    INCBIN "gfx/text/text_0E_503E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_538E::
    INCBIN "gfx/text/text_0E_538E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_53CE::
    INCBIN "gfx/text/text_0E_53CE.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_5426::
    INCBIN "gfx/text/text_0E_5426.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_575E::
    INCBIN "gfx/text/text_0E_575E.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0E_57DE::
    INCBIN "gfx/text/text_0E_57DE.bin"

; $2732 bytes of free space start at $58CE.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

