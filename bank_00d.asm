; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $00d", ROMX[$4000], BANK[$d]

    ld   a, [$D777]                               ; $4000: $FA $77 $D7
    and  a                                        ; $4003: $A7
    jr   z, jr_00D_403F                           ; $4004: $28 $39

    ld   a, [$D772]                               ; $4006: $FA $72 $D7
    ld   h, a                                     ; $4009: $67
    ld   a, [$D773]                               ; $400A: $FA $73 $D7
    ld   l, a                                     ; $400D: $6F
    xor  a                                        ; $400E: $AF
    ld   [hl+], a                                 ; $400F: $22
    ld   [hl+], a                                 ; $4010: $22
    ld   [hl+], a                                 ; $4011: $22
    ld   [hl+], a                                 ; $4012: $22
    ld   [hl+], a                                 ; $4013: $22
    ld   [hl+], a                                 ; $4014: $22
    ld   [hl+], a                                 ; $4015: $22
    ld   [hl+], a                                 ; $4016: $22
    ld   [hl+], a                                 ; $4017: $22
    ld   [hl+], a                                 ; $4018: $22
    ld   [hl+], a                                 ; $4019: $22
    ld   [hl+], a                                 ; $401A: $22
    ld   [hl+], a                                 ; $401B: $22
    ld   [hl+], a                                 ; $401C: $22
    ld   [hl+], a                                 ; $401D: $22
    ld   [hl+], a                                 ; $401E: $22
    ld   a, h                                     ; $401F: $7C
    cp   $89                                      ; $4020: $FE $89
    jr   nz, jr_00D_4036                          ; $4022: $20 $12

    ld   a, l                                     ; $4024: $7D
    cp   $80                                      ; $4025: $FE $80
    jr   nz, jr_00D_4036                          ; $4027: $20 $0D

    ld   a, $88                                   ; $4029: $3E $88
    ld   [$D772], a                               ; $402B: $EA $72 $D7
    xor  a                                        ; $402E: $AF
    ld   [$D773], a                               ; $402F: $EA $73 $D7
    ld   [$D777], a                               ; $4032: $EA $77 $D7
    ret                                           ; $4035: $C9


jr_00D_4036:
    ld   a, h                                     ; $4036: $7C
    ld   [$D772], a                               ; $4037: $EA $72 $D7
    ld   a, l                                     ; $403A: $7D
    ld   [$D773], a                               ; $403B: $EA $73 $D7
    ret                                           ; $403E: $C9


jr_00D_403F:
    ld   a, [$D776]                               ; $403F: $FA $76 $D7
    and  a                                        ; $4042: $A7
    jr   z, jr_00D_4060                           ; $4043: $28 $1B

    cp   $01                                      ; $4045: $FE $01
    jr   nz, jr_00D_4053                          ; $4047: $20 $0A

    ld   a, [$D70A]                               ; $4049: $FA $0A $D7
    and  $0F                                      ; $404C: $E6 $0F
    ret  nz                                       ; $404E: $C0

    call Call_00D_413C                            ; $404F: $CD $3C $41
    ret                                           ; $4052: $C9


jr_00D_4053:
    xor  a                                        ; $4053: $AF
    ld   [$D776], a                               ; $4054: $EA $76 $D7
    ld   a, $01                                   ; $4057: $3E $01
    ld   [$D777], a                               ; $4059: $EA $77 $D7
    call Call_00D_4183                            ; $405C: $CD $83 $41
    ret                                           ; $405F: $C9


jr_00D_4060:
    ld   a, [$D775]                               ; $4060: $FA $75 $D7
    bit  4, a                                     ; $4063: $CB $67
    jr   nz, jr_00D_406F                          ; $4065: $20 $08

    cp   $04                                      ; $4067: $FE $04
    jr   nz, jr_00D_4071                          ; $4069: $20 $06

    xor  a                                        ; $406B: $AF
    ld   [$D775], a                               ; $406C: $EA $75 $D7

jr_00D_406F:
    jr   jr_00D_4076                              ; $406F: $18 $05

jr_00D_4071:
    inc  a                                        ; $4071: $3C
    ld   [$D775], a                               ; $4072: $EA $75 $D7
    ret                                           ; $4075: $C9


jr_00D_4076:
    ld   a, [$D772]                               ; $4076: $FA $72 $D7
    ld   d, a                                     ; $4079: $57
    ld   a, [$D773]                               ; $407A: $FA $73 $D7
    ld   e, a                                     ; $407D: $5F
    ld   a, [$D770]                               ; $407E: $FA $70 $D7
    ld   h, a                                     ; $4081: $67
    ld   a, [$D771]                               ; $4082: $FA $71 $D7
    ld   l, a                                     ; $4085: $6F
    ld   a, [hl+]                                 ; $4086: $2A
    cp   $FF                                      ; $4087: $FE $FF
    jr   z, jr_00D_40B4                           ; $4089: $28 $29

    ld   [de], a                                  ; $408B: $12
    inc  de                                       ; $408C: $13
    ld   [de], a                                  ; $408D: $12
    inc  de                                       ; $408E: $13
    ld   a, [hl+]                                 ; $408F: $2A
    ld   [de], a                                  ; $4090: $12
    inc  de                                       ; $4091: $13
    ld   [de], a                                  ; $4092: $12
    inc  de                                       ; $4093: $13
    ld   a, [hl+]                                 ; $4094: $2A
    ld   [de], a                                  ; $4095: $12
    inc  de                                       ; $4096: $13
    ld   [de], a                                  ; $4097: $12
    inc  de                                       ; $4098: $13
    ld   a, [hl+]                                 ; $4099: $2A
    ld   [de], a                                  ; $409A: $12
    inc  de                                       ; $409B: $13
    ld   [de], a                                  ; $409C: $12
    inc  de                                       ; $409D: $13
    ld   a, [hl+]                                 ; $409E: $2A
    ld   [de], a                                  ; $409F: $12
    inc  de                                       ; $40A0: $13
    ld   [de], a                                  ; $40A1: $12
    inc  de                                       ; $40A2: $13
    ld   a, [hl+]                                 ; $40A3: $2A
    ld   [de], a                                  ; $40A4: $12
    inc  de                                       ; $40A5: $13
    ld   [de], a                                  ; $40A6: $12
    inc  de                                       ; $40A7: $13
    ld   a, [hl+]                                 ; $40A8: $2A
    ld   [de], a                                  ; $40A9: $12
    inc  de                                       ; $40AA: $13
    ld   [de], a                                  ; $40AB: $12
    inc  de                                       ; $40AC: $13
    ld   a, [hl+]                                 ; $40AD: $2A
    ld   [de], a                                  ; $40AE: $12
    inc  de                                       ; $40AF: $13
    ld   [de], a                                  ; $40B0: $12
    inc  de                                       ; $40B1: $13
    jr   jr_00D_4126                              ; $40B2: $18 $72

jr_00D_40B4:
    ld   a, [hl+]                                 ; $40B4: $2A
    cp   $FF                                      ; $40B5: $FE $FF
    jr   z, jr_00D_40D0                           ; $40B7: $28 $17

    ld   bc, $0006                                ; $40B9: $01 $06 $00
    add  hl, bc                                   ; $40BC: $09
    ld   a, h                                     ; $40BD: $7C
    ld   [$D770], a                               ; $40BE: $EA $70 $D7
    ld   a, l                                     ; $40C1: $7D
    ld   [$D771], a                               ; $40C2: $EA $71 $D7
    ld   a, $88                                   ; $40C5: $3E $88
    ld   [$D772], a                               ; $40C7: $EA $72 $D7
    ld   a, $C0                                   ; $40CA: $3E $C0
    ld   [$D773], a                               ; $40CC: $EA $73 $D7
    ret                                           ; $40CF: $C9


jr_00D_40D0:
    ld   a, [hl+]                                 ; $40D0: $2A
    cp   $FF                                      ; $40D1: $FE $FF
    jr   z, jr_00D_40F4                           ; $40D3: $28 $1F

    ld   bc, $0005                                ; $40D5: $01 $05 $00
    add  hl, bc                                   ; $40D8: $09
    ld   a, h                                     ; $40D9: $7C
    ld   [$D770], a                               ; $40DA: $EA $70 $D7
    ld   a, l                                     ; $40DD: $7D
    ld   [$D771], a                               ; $40DE: $EA $71 $D7
    ld   a, $88                                   ; $40E1: $3E $88
    ld   [$D772], a                               ; $40E3: $EA $72 $D7
    ld   a, $00                                   ; $40E6: $3E $00
    ld   [$D773], a                               ; $40E8: $EA $73 $D7
    ld   [$D775], a                               ; $40EB: $EA $75 $D7
    ld   a, $01                                   ; $40EE: $3E $01
    ld   [$D776], a                               ; $40F0: $EA $76 $D7
    ret                                           ; $40F3: $C9


jr_00D_40F4:
    ld   a, [$D70B]                               ; $40F4: $FA $0B $D7
    inc  a                                        ; $40F7: $3C
    ld   [$D70B], a                               ; $40F8: $EA $0B $D7
    xor  a                                        ; $40FB: $AF
    ld   [$D774], a                               ; $40FC: $EA $74 $D7
    ld   [$D770], a                               ; $40FF: $EA $70 $D7
    ld   [$D771], a                               ; $4102: $EA $71 $D7
    ld   [$D772], a                               ; $4105: $EA $72 $D7
    ld   [$D773], a                               ; $4108: $EA $73 $D7
    ld   a, [$D540]                               ; $410B: $FA $40 $D5
    dec  a                                        ; $410E: $3D
    jr   nz, jr_00D_4115                          ; $410F: $20 $04

    ld   [$D540], a                               ; $4111: $EA $40 $D5
    ret                                           ; $4114: $C9


jr_00D_4115:
    ld   [$D540], a                               ; $4115: $EA $40 $D5
    ld   b, a                                     ; $4118: $47
    ld   hl, $D541                                ; $4119: $21 $41 $D5
    ld   de, $D542                                ; $411C: $11 $42 $D5

jr_00D_411F:
    ld   a, [de]                                  ; $411F: $1A
    ld   [hl+], a                                 ; $4120: $22
    dec  b                                        ; $4121: $05
    ret  z                                        ; $4122: $C8

    inc  de                                       ; $4123: $13
    jr   jr_00D_411F                              ; $4124: $18 $F9

jr_00D_4126:
    ld   a, h                                     ; $4126: $7C
    ld   [$D770], a                               ; $4127: $EA $70 $D7
    ld   a, l                                     ; $412A: $7D
    ld   [$D771], a                               ; $412B: $EA $71 $D7
    ld   a, d                                     ; $412E: $7A
    ld   [$D772], a                               ; $412F: $EA $72 $D7
    ld   a, e                                     ; $4132: $7B
    ld   [$D773], a                               ; $4133: $EA $73 $D7
    ld   a, $3D                                   ; $4136: $3E $3D
    ld   [$D360], a                               ; $4138: $EA $60 $D3
    ret                                           ; $413B: $C9


Call_00D_413C:
    ld   a, [$D70A]                               ; $413C: $FA $0A $D7
    bit  4, a                                     ; $413F: $CB $67
    jr   z, jr_00D_4163                           ; $4141: $28 $20

    ld   a, [$D70B]                               ; $4143: $FA $0B $D7
    cp   $0A                                      ; $4146: $FE $0A
    jr   nz, jr_00D_4151                          ; $4148: $20 $07

    ld   de, $9971                                ; $414A: $11 $71 $99
    ld   a, $A0                                   ; $414D: $3E $A0
    ld   [de], a                                  ; $414F: $12
    ret                                           ; $4150: $C9


jr_00D_4151:
    cp   $22                                      ; $4151: $FE $22
    jr   nz, jr_00D_415C                          ; $4153: $20 $07

    ld   de, $9891                                ; $4155: $11 $91 $98
    ld   a, $A0                                   ; $4158: $3E $A0
    ld   [de], a                                  ; $415A: $12
    ret                                           ; $415B: $C9


jr_00D_415C:
    ld   de, $98B1                                ; $415C: $11 $B1 $98
    ld   a, $A0                                   ; $415F: $3E $A0
    ld   [de], a                                  ; $4161: $12
    ret                                           ; $4162: $C9


jr_00D_4163:
    ld   a, [$D70B]                               ; $4163: $FA $0B $D7
    cp   $0A                                      ; $4166: $FE $0A
    jr   nz, jr_00D_4171                          ; $4168: $20 $07

    ld   de, $9971                                ; $416A: $11 $71 $99
    ld   a, $A1                                   ; $416D: $3E $A1
    ld   [de], a                                  ; $416F: $12
    ret                                           ; $4170: $C9


jr_00D_4171:
    cp   $22                                      ; $4171: $FE $22
    jr   nz, jr_00D_417C                          ; $4173: $20 $07

    ld   de, $9891                                ; $4175: $11 $91 $98
    ld   a, $A1                                   ; $4178: $3E $A1
    ld   [de], a                                  ; $417A: $12
    ret                                           ; $417B: $C9


jr_00D_417C:
    ld   de, $98B1                                ; $417C: $11 $B1 $98
    ld   a, $A1                                   ; $417F: $3E $A1
    ld   [de], a                                  ; $4181: $12
    ret                                           ; $4182: $C9


Call_00D_4183:
    ld   a, [$D70B]                               ; $4183: $FA $0B $D7
    cp   $0A                                      ; $4186: $FE $0A
    jr   nz, jr_00D_4191                          ; $4188: $20 $07

    ld   de, $9971                                ; $418A: $11 $71 $99
    ld   a, $A0                                   ; $418D: $3E $A0
    ld   [de], a                                  ; $418F: $12
    ret                                           ; $4190: $C9


jr_00D_4191:
    cp   $22                                      ; $4191: $FE $22
    jr   nz, jr_00D_419C                          ; $4193: $20 $07

    ld   de, $9891                                ; $4195: $11 $91 $98
    ld   a, $A0                                   ; $4198: $3E $A0
    ld   [de], a                                  ; $419A: $12
    ret                                           ; $419B: $C9


jr_00D_419C:
    ld   de, $98B1                                ; $419C: $11 $B1 $98
    ld   a, $A0                                   ; $419F: $3E $A0
    ld   [de], a                                  ; $41A1: $12
    ret                                           ; $41A2: $C9

; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_41A3::
    INCBIN "gfx/text/text_0D_41A3.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_4553::
    INCBIN "gfx/text/text_0D_4553.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_484B::
    INCBIN "gfx/text/text_0D_484B.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_4BEB::
    INCBIN "gfx/text/text_0D_4BEB.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_4EFB::
    INCBIN "gfx/text/text_0D_4EFB.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_5593::
    INCBIN "gfx/text/text_0D_5593.bin"


; 1bpp text: 8-byte tile records; $FF,x = newline, $FF,$FF,x = new page, $FF,$FF,$FF = end
Text_0D_58EB::
    INCBIN "gfx/text/text_0D_58EB.bin"

    nop                                           ; $5C3B: $00
    nop                                           ; $5C3C: $00
    nop                                           ; $5C3D: $00
    nop                                           ; $5C3E: $00
    nop                                           ; $5C3F: $00
    nop                                           ; $5C40: $00
    nop                                           ; $5C41: $00
    nop                                           ; $5C42: $00
    nop                                           ; $5C43: $00
    nop                                           ; $5C44: $00
    nop                                           ; $5C45: $00
    nop                                           ; $5C46: $00

jr_00D_5C47:
    nop                                           ; $5C47: $00
    nop                                           ; $5C48: $00
    nop                                           ; $5C49: $00
    nop                                           ; $5C4A: $00

; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_0D_5C4B::
    INCBIN "gfx/rle/gfx_0D_5C4B.rle"
    end_asset_slot Gfx_0D_5C4B, $01C9

; $21EC bytes of free space start at $5E14.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

