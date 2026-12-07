; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $017", ROMX[$4000], BANK[$17]

    nop                                           ; $4000: $00
    nop                                           ; $4001: $00
    nop                                           ; $4002: $00
    nop                                           ; $4003: $00
    nop                                           ; $4004: $00
    nop                                           ; $4005: $00
    nop                                           ; $4006: $00
    nop                                           ; $4007: $00
    nop                                           ; $4008: $00
    nop                                           ; $4009: $00
    nop                                           ; $400A: $00
    nop                                           ; $400B: $00
    nop                                           ; $400C: $00
    nop                                           ; $400D: $00
    nop                                           ; $400E: $00
    nop                                           ; $400F: $00
    nop                                           ; $4010: $00
    nop                                           ; $4011: $00
    nop                                           ; $4012: $00
    nop                                           ; $4013: $00
    nop                                           ; $4014: $00
    nop                                           ; $4015: $00
    nop                                           ; $4016: $00
    nop                                           ; $4017: $00
    nop                                           ; $4018: $00
    nop                                           ; $4019: $00
    nop                                           ; $401A: $00
    nop                                           ; $401B: $00
    nop                                           ; $401C: $00
    nop                                           ; $401D: $00
    nop                                           ; $401E: $00
    nop                                           ; $401F: $00

jr_017_4020:
    nop                                           ; $4020: $00
    rst  $38                                      ; $4021: $FF

jr_017_4022:
    nop                                           ; $4022: $00
    rst  $38                                      ; $4023: $FF
    nop                                           ; $4024: $00
    rst  $38                                      ; $4025: $FF
    nop                                           ; $4026: $00
    rst  $38                                      ; $4027: $FF
    nop                                           ; $4028: $00
    rst  $38                                      ; $4029: $FF
    nop                                           ; $402A: $00
    rst  $38                                      ; $402B: $FF
    nop                                           ; $402C: $00
    rst  $38                                      ; $402D: $FF
    nop                                           ; $402E: $00
    rst  $38                                      ; $402F: $FF
    nop                                           ; $4030: $00
    rst  $38                                      ; $4031: $FF
    nop                                           ; $4032: $00
    rst  $38                                      ; $4033: $FF
    nop                                           ; $4034: $00
    rst  $38                                      ; $4035: $FF
    nop                                           ; $4036: $00
    rst  $38                                      ; $4037: $FF
    nop                                           ; $4038: $00
    rst  $38                                      ; $4039: $FF
    nop                                           ; $403A: $00
    rst  $38                                      ; $403B: $FF
    nop                                           ; $403C: $00
    rst  $38                                      ; $403D: $FF
    nop                                           ; $403E: $00
    rst  $38                                      ; $403F: $FF
    dec  bc                                       ; $4040: $0B
    cp   $17                                      ; $4041: $FE $17
    DB   $FD                                      ; $4043: $FD
    rla                                           ; $4044: $17
    cp   $2F                                      ; $4045: $FE $2F
    ld   hl, sp+$2F                               ; $4047: $F8 $2F
    ld   hl, sp+$2F                               ; $4049: $F8 $2F
    DB   $F4                                      ; $404B: $F4
    cpl                                           ; $404C: $2F
    ld   hl, sp+$27                               ; $404D: $F8 $27
    DB   $FC                                      ; $404F: $FC
    ld   c, $F2                                   ; $4050: $0E $F2
    dec  e                                        ; $4052: $1D
    push hl                                       ; $4053: $E5
    ld   e, $E6                                   ; $4054: $1E $E6
    jr   c, jr_017_4020                           ; $4056: $38 $C8

    jr   c, jr_017_4022                           ; $4058: $38 $C8

    inc  [hl]                                     ; $405A: $34
    call nz, $C838                                ; $405B: $C4 $38 $C8
    inc  a                                        ; $405E: $3C
    call nz, Call_000_00FF                        ; $405F: $C4 $FF $00
    rst  $38                                      ; $4062: $FF
    nop                                           ; $4063: $00
    rst  $38                                      ; $4064: $FF
    nop                                           ; $4065: $00
    rst  $38                                      ; $4066: $FF
    nop                                           ; $4067: $00
    rst  $38                                      ; $4068: $FF
    nop                                           ; $4069: $00
    rst  $38                                      ; $406A: $FF
    nop                                           ; $406B: $00
    rst  $38                                      ; $406C: $FF
    nop                                           ; $406D: $00
    rst  $38                                      ; $406E: $FF
    nop                                           ; $406F: $00
    nop                                           ; $4070: $00
    nop                                           ; $4071: $00
    nop                                           ; $4072: $00
    nop                                           ; $4073: $00
    nop                                           ; $4074: $00
    nop                                           ; $4075: $00
    nop                                           ; $4076: $00
    nop                                           ; $4077: $00
    nop                                           ; $4078: $00
    nop                                           ; $4079: $00
    nop                                           ; $407A: $00
    nop                                           ; $407B: $00
    nop                                           ; $407C: $00
    nop                                           ; $407D: $00
    nop                                           ; $407E: $00
    nop                                           ; $407F: $00
    nop                                           ; $4080: $00
    rst  $38                                      ; $4081: $FF
    nop                                           ; $4082: $00
    rst  $38                                      ; $4083: $FF
    nop                                           ; $4084: $00
    rst  $38                                      ; $4085: $FF
    nop                                           ; $4086: $00
    rst  $38                                      ; $4087: $FF
    nop                                           ; $4088: $00
    rst  $38                                      ; $4089: $FF
    nop                                           ; $408A: $00
    rst  $38                                      ; $408B: $FF
    nop                                           ; $408C: $00
    rst  $38                                      ; $408D: $FF
    nop                                           ; $408E: $00
    rst  $38                                      ; $408F: $FF
    nop                                           ; $4090: $00
    rst  $38                                      ; $4091: $FF
    nop                                           ; $4092: $00
    rst  $38                                      ; $4093: $FF
    nop                                           ; $4094: $00
    rst  $38                                      ; $4095: $FF
    nop                                           ; $4096: $00
    rst  $38                                      ; $4097: $FF
    nop                                           ; $4098: $00
    rst  $38                                      ; $4099: $FF
    nop                                           ; $409A: $00
    rst  $38                                      ; $409B: $FF
    nop                                           ; $409C: $00
    rst  $38                                      ; $409D: $FF
    nop                                           ; $409E: $00
    rst  $38                                      ; $409F: $FF
    rla                                           ; $40A0: $17
    DB   $FD                                      ; $40A1: $FD
    inc  de                                       ; $40A2: $13
    cp   $09                                      ; $40A3: $FE $09
    rst  $38                                      ; $40A5: $FF
    inc  b                                        ; $40A6: $04
    rst  $38                                      ; $40A7: $FF
    ld   [bc], a                                  ; $40A8: $02
    rst  $38                                      ; $40A9: $FF
    dec  b                                        ; $40AA: $05
    rst  $38                                      ; $40AB: $FF
    dec  bc                                       ; $40AC: $0B
    cp   $17                                      ; $40AD: $FE $17
    DB   $FD                                      ; $40AF: $FD
    dec  e                                        ; $40B0: $1D
    push hl                                       ; $40B1: $E5
    ld   e, $E2                                   ; $40B2: $1E $E2
    rrca                                          ; $40B4: $0F
    pop  af                                       ; $40B5: $F1
    rlca                                          ; $40B6: $07
    ld   hl, sp+$03                               ; $40B7: $F8 $03
    DB   $FC                                      ; $40B9: $FC
    rlca                                          ; $40BA: $07
    ld   sp, hl                                   ; $40BB: $F9

jr_017_40BC:
    ld   c, $F2                                   ; $40BC: $0E $F2
    dec  e                                        ; $40BE: $1D
    push hl                                       ; $40BF: $E5
    rst  $38                                      ; $40C0: $FF
    nop                                           ; $40C1: $00
    rst  $38                                      ; $40C2: $FF
    add  b                                        ; $40C3: $80
    rst  $38                                      ; $40C4: $FF
    ret  z                                        ; $40C5: $C8

    rra                                           ; $40C6: $1F
    DB   $F4                                      ; $40C7: $F4
    rlca                                          ; $40C8: $07
    DB   $FC                                      ; $40C9: $FC
    di                                            ; $40CA: $F3
    sbc  [hl]                                     ; $40CB: $9E
    DB   $FD                                      ; $40CC: $FD
    rlca                                          ; $40CD: $07
    cp   $01                                      ; $40CE: $FE $01
    nop                                           ; $40D0: $00
    nop                                           ; $40D1: $00
    add  b                                        ; $40D2: $80
    add  b                                        ; $40D3: $80
    ret  z                                        ; $40D4: $C8

    ret  z                                        ; $40D5: $C8

    DB   $F4                                      ; $40D6: $F4
    inc  d                                        ; $40D7: $14
    DB   $FC                                      ; $40D8: $FC
    inc  b                                        ; $40D9: $04
    sbc  [hl]                                     ; $40DA: $9E
    sub  d                                        ; $40DB: $92
    rlca                                          ; $40DC: $07
    dec  b                                        ; $40DD: $05
    ld   bc, $1700                                ; $40DE: $01 $00 $17
    DB   $FC                                      ; $40E1: $FC
    cpl                                           ; $40E2: $2F
    ld   hl, sp+$2F                               ; $40E3: $F8 $2F
    DB   $FC                                      ; $40E5: $FC
    cpl                                           ; $40E6: $2F
    ld   hl, sp+$2F                               ; $40E7: $F8 $2F
    DB   $FC                                      ; $40E9: $FC
    daa                                           ; $40EA: $27
    ld   a, [$FC27]                               ; $40EB: $FA $27 $FC
    inc  de                                       ; $40EE: $13
    rst  $38                                      ; $40EF: $FF
    inc  e                                        ; $40F0: $1C
    DB   $E4                                      ; $40F1: $E4
    jr   c, jr_017_40BC                           ; $40F2: $38 $C8

    inc  a                                        ; $40F4: $3C
    call z, $C838                                 ; $40F5: $CC $38 $C8
    inc  a                                        ; $40F8: $3C
    call z, $C23A                                 ; $40F9: $CC $3A $C2
    inc  a                                        ; $40FC: $3C
    call nc, $E31F                                ; $40FD: $D4 $1F $E3
    rst  $38                                      ; $4100: $FF
    rst  $38                                      ; $4101: $FF
    rst  $38                                      ; $4102: $FF
    rst  $38                                      ; $4103: $FF
    rst  $38                                      ; $4104: $FF
    rst  $38                                      ; $4105: $FF
    rst  $38                                      ; $4106: $FF
    rst  $38                                      ; $4107: $FF
    rst  $38                                      ; $4108: $FF
    rst  $38                                      ; $4109: $FF
    rst  $38                                      ; $410A: $FF
    rst  $38                                      ; $410B: $FF
    rst  $38                                      ; $410C: $FF
    rst  $38                                      ; $410D: $FF
    rst  $38                                      ; $410E: $FF
    rst  $38                                      ; $410F: $FF
    nop                                           ; $4110: $00
    rst  $38                                      ; $4111: $FF
    nop                                           ; $4112: $00
    rst  $38                                      ; $4113: $FF
    nop                                           ; $4114: $00
    rst  $38                                      ; $4115: $FF
    nop                                           ; $4116: $00
    rst  $38                                      ; $4117: $FF
    nop                                           ; $4118: $00
    rst  $38                                      ; $4119: $FF
    nop                                           ; $411A: $00
    rst  $38                                      ; $411B: $FF
    nop                                           ; $411C: $00
    rst  $38                                      ; $411D: $FF
    nop                                           ; $411E: $00
    rst  $38                                      ; $411F: $FF
    ldh  a, [rIE]                                 ; $4120: $F0 $FF
    ld   [$FFFF], sp                              ; $4122: $08 $FF $FF
    rst  $38                                      ; $4125: $FF
    ld   [bc], a                                  ; $4126: $02
    rst  $38                                      ; $4127: $FF
    rst  $38                                      ; $4128: $FF
    rst  $38                                      ; $4129: $FF
    DB   $FD                                      ; $412A: $FD
    rst  $38                                      ; $412B: $FF
    DB   $FD                                      ; $412C: $FD
    rst  $38                                      ; $412D: $FF
    DB   $FD                                      ; $412E: $FD
    cp   $1F                                      ; $412F: $FE $1F
    add  sp, $0F                                  ; $4131: $E8 $0F
    rst  $30                                      ; $4133: $F7
    rlca                                          ; $4134: $07
    ld   hl, sp+$03                               ; $4135: $F8 $03
    DB   $FC                                      ; $4137: $FC
    inc  bc                                       ; $4138: $03
    DB   $FD                                      ; $4139: $FD
    rlca                                          ; $413A: $07
    ld   sp, hl                                   ; $413B: $F9
    rlca                                          ; $413C: $07
    ld   sp, hl                                   ; $413D: $F9
    ld   b, $F8                                   ; $413E: $06 $F8
    ccf                                           ; $4140: $3F
    or   b                                        ; $4141: $B0
    ccf                                           ; $4142: $3F
    ld   l, b                                     ; $4143: $68
    ld   a, a                                     ; $4144: $7F
    ret  nc                                       ; $4145: $D0

    rst  $38                                      ; $4146: $FF
    and  b                                        ; $4147: $A0
    rst  $38                                      ; $4148: $FF
    add  b                                        ; $4149: $80
    rst  $38                                      ; $414A: $FF
    ld   b, b                                     ; $414B: $40
    rst  $38                                      ; $414C: $FF
    nop                                           ; $414D: $00
    rst  $38                                      ; $414E: $FF
    nop                                           ; $414F: $00
    ldh  a, [rSVBK]                               ; $4150: $F0 $70
    add  sp, -$58                                 ; $4152: $E8 $A8
    ret  nc                                       ; $4154: $D0

    ld   d, b                                     ; $4155: $50
    and  b                                        ; $4156: $A0
    and  b                                        ; $4157: $A0
    add  b                                        ; $4158: $80
    add  b                                        ; $4159: $80
    ld   b, b                                     ; $415A: $40
    ld   b, b                                     ; $415B: $40
    nop                                           ; $415C: $00
    nop                                           ; $415D: $00
    nop                                           ; $415E: $00
    nop                                           ; $415F: $00
    nop                                           ; $4160: $00
    rst  $38                                      ; $4161: $FF
    nop                                           ; $4162: $00
    rst  $38                                      ; $4163: $FF
    nop                                           ; $4164: $00
    rst  $38                                      ; $4165: $FF
    nop                                           ; $4166: $00
    rst  $38                                      ; $4167: $FF
    nop                                           ; $4168: $00
    rst  $38                                      ; $4169: $FF
    ld   d, l                                     ; $416A: $55
    rst  $38                                      ; $416B: $FF
    xor  d                                        ; $416C: $AA
    rst  $38                                      ; $416D: $FF
    ld   d, l                                     ; $416E: $55
    rst  $38                                      ; $416F: $FF
    nop                                           ; $4170: $00
    nop                                           ; $4171: $00
    nop                                           ; $4172: $00
    nop                                           ; $4173: $00
    nop                                           ; $4174: $00
    nop                                           ; $4175: $00
    nop                                           ; $4176: $00
    nop                                           ; $4177: $00
    nop                                           ; $4178: $00
    nop                                           ; $4179: $00
    nop                                           ; $417A: $00
    nop                                           ; $417B: $00
    nop                                           ; $417C: $00
    nop                                           ; $417D: $00
    nop                                           ; $417E: $00
    nop                                           ; $417F: $00
    ld   bc, $00FB                                ; $4180: $01 $FB $00
    ei                                            ; $4183: $FB
    nop                                           ; $4184: $00
    ei                                            ; $4185: $FB
    nop                                           ; $4186: $00
    ei                                            ; $4187: $FB
    nop                                           ; $4188: $00
    DB   $FD                                      ; $4189: $FD
    nop                                           ; $418A: $00
    DB   $FD                                      ; $418B: $FD
    nop                                           ; $418C: $00
    cp   $00                                      ; $418D: $FE $00
    rst  $38                                      ; $418F: $FF
    rlca                                          ; $4190: $07
    dec  b                                        ; $4191: $05
    rlca                                          ; $4192: $07
    inc  b                                        ; $4193: $04
    rlca                                          ; $4194: $07
    ld   b, $07                                   ; $4195: $06 $07
    ld   b, $03                                   ; $4197: $06 $03
    ld   [bc], a                                  ; $4199: $02
    inc  bc                                       ; $419A: $03
    inc  bc                                       ; $419B: $03
    ld   bc, $0001                                ; $419C: $01 $01 $00
    nop                                           ; $419F: $00
    rst  $38                                      ; $41A0: $FF
    add  b                                        ; $41A1: $80
    rst  $38                                      ; $41A2: $FF
    ld   b, b                                     ; $41A3: $40
    rst  $38                                      ; $41A4: $FF
    add  b                                        ; $41A5: $80
    rst  $38                                      ; $41A6: $FF
    and  b                                        ; $41A7: $A0
    ld   a, a                                     ; $41A8: $7F
    ret  nc                                       ; $41A9: $D0

    ccf                                           ; $41AA: $3F
    ret  nz                                       ; $41AB: $C0

    rra                                           ; $41AC: $1F
    push af                                       ; $41AD: $F5
    rlca                                          ; $41AE: $07
    ld   a, [hl]                                  ; $41AF: $7E
    add  b                                        ; $41B0: $80
    add  b                                        ; $41B1: $80
    ld   b, b                                     ; $41B2: $40
    ld   b, b                                     ; $41B3: $40
    add  b                                        ; $41B4: $80
    add  b                                        ; $41B5: $80
    and  b                                        ; $41B6: $A0
    and  b                                        ; $41B7: $A0
    ret  nc                                       ; $41B8: $D0

    ld   d, b                                     ; $41B9: $50
    ret  nz                                       ; $41BA: $C0

    nop                                           ; $41BB: $00
    push af                                       ; $41BC: $F5
    sub  l                                        ; $41BD: $95
    cp   $C6                                      ; $41BE: $FE $C6
    rst  $38                                      ; $41C0: $FF
    nop                                           ; $41C1: $00
    rst  $38                                      ; $41C2: $FF
    nop                                           ; $41C3: $00
    rst  $38                                      ; $41C4: $FF
    nop                                           ; $41C5: $00
    rst  $38                                      ; $41C6: $FF
    nop                                           ; $41C7: $00
    cp   $01                                      ; $41C8: $FE $01
    DB   $FD                                      ; $41CA: $FD
    inc  bc                                       ; $41CB: $03
    ei                                            ; $41CC: $FB
    rlca                                          ; $41CD: $07
    rst  $30                                      ; $41CE: $F7
    xor  a                                        ; $41CF: $AF
    nop                                           ; $41D0: $00
    nop                                           ; $41D1: $00
    nop                                           ; $41D2: $00
    nop                                           ; $41D3: $00
    nop                                           ; $41D4: $00
    nop                                           ; $41D5: $00
    nop                                           ; $41D6: $00
    nop                                           ; $41D7: $00
    ld   bc, $0200                                ; $41D8: $01 $00 $02
    ld   bc, $0304                                ; $41DB: $01 $04 $03
    xor  b                                        ; $41DE: $A8
    and  a                                        ; $41DF: $A7
    rst  $38                                      ; $41E0: $FF
    nop                                           ; $41E1: $00
    rst  $38                                      ; $41E2: $FF
    nop                                           ; $41E3: $00
    rst  $38                                      ; $41E4: $FF
    nop                                           ; $41E5: $00
    rst  $38                                      ; $41E6: $FF
    nop                                           ; $41E7: $00
    nop                                           ; $41E8: $00
    rst  $38                                      ; $41E9: $FF
    rst  $38                                      ; $41EA: $FF
    rst  $38                                      ; $41EB: $FF
    rst  $38                                      ; $41EC: $FF
    rst  $38                                      ; $41ED: $FF
    rst  $38                                      ; $41EE: $FF
    nop                                           ; $41EF: $00
    nop                                           ; $41F0: $00
    nop                                           ; $41F1: $00
    nop                                           ; $41F2: $00
    nop                                           ; $41F3: $00
    nop                                           ; $41F4: $00
    nop                                           ; $41F5: $00
    nop                                           ; $41F6: $00
    nop                                           ; $41F7: $00
    rst  $38                                      ; $41F8: $FF
    nop                                           ; $41F9: $00
    nop                                           ; $41FA: $00
    rst  $38                                      ; $41FB: $FF
    nop                                           ; $41FC: $00
    rst  $38                                      ; $41FD: $FF
    rst  $38                                      ; $41FE: $FF
    rst  $38                                      ; $41FF: $FF
    rst  $38                                      ; $4200: $FF
    rst  $38                                      ; $4201: $FF
    rst  $38                                      ; $4202: $FF

Jump_017_4203:
    rst  $38                                      ; $4203: $FF
    rst  $38                                      ; $4204: $FF
    rst  $38                                      ; $4205: $FF
    rst  $38                                      ; $4206: $FF
    rst  $38                                      ; $4207: $FF
    rst  $38                                      ; $4208: $FF
    rst  $38                                      ; $4209: $FF
    rst  $38                                      ; $420A: $FF
    rst  $38                                      ; $420B: $FF
    rst  $38                                      ; $420C: $FF
    rst  $38                                      ; $420D: $FF
    rst  $38                                      ; $420E: $FF
    rst  $38                                      ; $420F: $FF
    nop                                           ; $4210: $00
    nop                                           ; $4211: $00
    nop                                           ; $4212: $00
    nop                                           ; $4213: $00
    nop                                           ; $4214: $00
    nop                                           ; $4215: $00
    nop                                           ; $4216: $00
    nop                                           ; $4217: $00
    nop                                           ; $4218: $00
    nop                                           ; $4219: $00
    nop                                           ; $421A: $00
    nop                                           ; $421B: $00
    nop                                           ; $421C: $00
    nop                                           ; $421D: $00
    nop                                           ; $421E: $00
    nop                                           ; $421F: $00
    add  c                                        ; $4220: $81
    cp   a                                        ; $4221: $BF
    nop                                           ; $4222: $00
    rst  $08                                      ; $4223: $CF
    ret  nz                                       ; $4224: $C0

    jp   $DC07                                    ; $4225: $C3 $07 $DC


    sbc  a                                        ; $4228: $9F
    or   b                                        ; $4229: $B0
    sbc  a                                        ; $422A: $9F
    xor  b                                        ; $422B: $A8
    sbc  a                                        ; $422C: $9F
    or   b                                        ; $422D: $B0
    adc  a                                        ; $422E: $8F
    cp   b                                        ; $422F: $B8
    ld   a, a                                     ; $4230: $7F
    ld   h, c                                     ; $4231: $61
    ccf                                           ; $4232: $3F
    jr   c, jr_017_4274                           ; $4233: $38 $3F

    ld   a, $3C                                   ; $4235: $3E $3C
    inc  h                                        ; $4237: $24
    ld   [hl], b                                  ; $4238: $70
    ld   d, b                                     ; $4239: $50
    ld   l, b                                     ; $423A: $68
    ld   c, b                                     ; $423B: $48
    ld   [hl], b                                  ; $423C: $70
    ld   d, b                                     ; $423D: $50
    ld   a, b                                     ; $423E: $78
    ld   c, b                                     ; $423F: $48
    rst  $20                                      ; $4240: $E7
    ld   hl, sp+$1F                               ; $4241: $F8 $1F
    ldh  a, [$FF7F]                               ; $4243: $F0 $7F
    ret  nz                                       ; $4245: $C0

    rst  $38                                      ; $4246: $FF
    nop                                           ; $4247: $00
    rst  $38                                      ; $4248: $FF
    nop                                           ; $4249: $00
    rst  $38                                      ; $424A: $FF
    nop                                           ; $424B: $00
    rst  $38                                      ; $424C: $FF
    nop                                           ; $424D: $00
    rst  $38                                      ; $424E: $FF
    nop                                           ; $424F: $00
    ld   hl, sp-$20                               ; $4250: $F8 $E0
    ldh  a, [rNR10]                               ; $4252: $F0 $10
    ret  nz                                       ; $4254: $C0

    ld   b, b                                     ; $4255: $40
    nop                                           ; $4256: $00
    nop                                           ; $4257: $00
    nop                                           ; $4258: $00
    nop                                           ; $4259: $00
    nop                                           ; $425A: $00
    nop                                           ; $425B: $00
    nop                                           ; $425C: $00
    nop                                           ; $425D: $00
    nop                                           ; $425E: $00
    nop                                           ; $425F: $00
    rst  $30                                      ; $4260: $F7
    ld   c, $F7                                   ; $4261: $0E $F7
    ld   c, $F7                                   ; $4263: $0E $F7
    ld   c, $F7                                   ; $4265: $0E $F7
    ld   c, $F7                                   ; $4267: $0E $F7
    ld   c, $F7                                   ; $4269: $0E $F7
    ld   c, $F7                                   ; $426B: $0E $F7
    ld   c, $F7                                   ; $426D: $0E $F7
    ld   c, $09                                   ; $426F: $0E $09
    rlca                                          ; $4271: $07
    add  hl, bc                                   ; $4272: $09
    rlca                                          ; $4273: $07

jr_017_4274:
    add  hl, bc                                   ; $4274: $09
    rlca                                          ; $4275: $07
    add  hl, bc                                   ; $4276: $09
    rlca                                          ; $4277: $07
    add  hl, bc                                   ; $4278: $09
    rlca                                          ; $4279: $07
    add  hl, bc                                   ; $427A: $09
    rlca                                          ; $427B: $07
    add  hl, bc                                   ; $427C: $09
    rlca                                          ; $427D: $07
    add  hl, bc                                   ; $427E: $09
    rlca                                          ; $427F: $07
    nop                                           ; $4280: $00
    nop                                           ; $4281: $00
    nop                                           ; $4282: $00
    nop                                           ; $4283: $00
    nop                                           ; $4284: $00
    nop                                           ; $4285: $00
    nop                                           ; $4286: $00
    nop                                           ; $4287: $00
    nop                                           ; $4288: $00
    nop                                           ; $4289: $00
    nop                                           ; $428A: $00
    nop                                           ; $428B: $00
    nop                                           ; $428C: $00
    nop                                           ; $428D: $00
    nop                                           ; $428E: $00
    nop                                           ; $428F: $00
    rst  $38                                      ; $4290: $FF
    nop                                           ; $4291: $00
    rst  $38                                      ; $4292: $FF
    nop                                           ; $4293: $00
    rst  $38                                      ; $4294: $FF
    nop                                           ; $4295: $00
    rst  $38                                      ; $4296: $FF
    nop                                           ; $4297: $00
    rst  $38                                      ; $4298: $FF
    nop                                           ; $4299: $00
    rst  $38                                      ; $429A: $FF
    nop                                           ; $429B: $00
    rst  $38                                      ; $429C: $FF
    nop                                           ; $429D: $00
    rst  $38                                      ; $429E: $FF
    nop                                           ; $429F: $00
    rrca                                          ; $42A0: $0F
    jr   @-$3B                                    ; $42A1: $18 $C3

    rst  $18                                      ; $42A3: $DF
    nop                                           ; $42A4: $00
    rrca                                          ; $42A5: $0F
    ldh  a, [$FFF7]                               ; $42A6: $F0 $F7
    nop                                           ; $42A8: $00
    nop                                           ; $42A9: $00
    nop                                           ; $42AA: $00
    ld   bc, $0301                                ; $42AB: $01 $01 $03
    ld   bc, $F803                                ; $42AE: $01 $03 $F8
    jr   z, jr_017_42F2                           ; $42B1: $28 $3F

    inc  sp                                       ; $42B3: $33
    rst  $38                                      ; $42B4: $FF
    jr   jr_017_42C6                              ; $42B5: $18 $0F

    ld   c, $FF                                   ; $42B7: $0E $FF
    rlca                                          ; $42B9: $07
    rst  $38                                      ; $42BA: $FF
    ld   [bc], a                                  ; $42BB: $02
    rst  $38                                      ; $42BC: $FF
    dec  b                                        ; $42BD: $05
    rst  $38                                      ; $42BE: $FF
    dec  b                                        ; $42BF: $05
    rst  $38                                      ; $42C0: $FF
    nop                                           ; $42C1: $00
    rst  $38                                      ; $42C2: $FF
    nop                                           ; $42C3: $00
    ld   a, a                                     ; $42C4: $7F
    ret  nz                                       ; $42C5: $C0

jr_017_42C6:
    rra                                           ; $42C6: $1F
    jr   nc, @+$81                                ; $42C7: $30 $7F

    ret  nz                                       ; $42C9: $C0

    rst  $38                                      ; $42CA: $FF
    add  b                                        ; $42CB: $80
    rst  $38                                      ; $42CC: $FF
    nop                                           ; $42CD: $00
    rst  $38                                      ; $42CE: $FF
    nop                                           ; $42CF: $00
    nop                                           ; $42D0: $00
    nop                                           ; $42D1: $00
    nop                                           ; $42D2: $00
    nop                                           ; $42D3: $00
    ret  nz                                       ; $42D4: $C0

    ld   b, b                                     ; $42D5: $40
    ldh  a, [$FFD0]                               ; $42D6: $F0 $D0
    ret  nz                                       ; $42D8: $C0

    ld   b, b                                     ; $42D9: $40
    add  b                                        ; $42DA: $80
    add  b                                        ; $42DB: $80
    nop                                           ; $42DC: $00
    nop                                           ; $42DD: $00
    nop                                           ; $42DE: $00
    nop                                           ; $42DF: $00
    rst  $38                                      ; $42E0: $FF
    nop                                           ; $42E1: $00
    rst  $38                                      ; $42E2: $FF
    nop                                           ; $42E3: $00
    rst  $38                                      ; $42E4: $FF
    nop                                           ; $42E5: $00
    rst  $38                                      ; $42E6: $FF
    nop                                           ; $42E7: $00
    rst  $38                                      ; $42E8: $FF
    nop                                           ; $42E9: $00
    rst  $38                                      ; $42EA: $FF
    nop                                           ; $42EB: $00
    rst  $38                                      ; $42EC: $FF
    nop                                           ; $42ED: $00
    rst  $38                                      ; $42EE: $FF
    nop                                           ; $42EF: $00
    rst  $38                                      ; $42F0: $FF
    nop                                           ; $42F1: $00

jr_017_42F2:
    rst  $38                                      ; $42F2: $FF
    nop                                           ; $42F3: $00
    rst  $38                                      ; $42F4: $FF
    nop                                           ; $42F5: $00
    rst  $38                                      ; $42F6: $FF
    nop                                           ; $42F7: $00
    rst  $38                                      ; $42F8: $FF
    nop                                           ; $42F9: $00
    rst  $38                                      ; $42FA: $FF
    nop                                           ; $42FB: $00
    rst  $38                                      ; $42FC: $FF
    nop                                           ; $42FD: $00
    rst  $38                                      ; $42FE: $FF
    nop                                           ; $42FF: $00
    inc  bc                                       ; $4300: $03
    ld   b, $03                                   ; $4301: $06 $03
    rlca                                          ; $4303: $07
    inc  bc                                       ; $4304: $03
    ld   b, $03                                   ; $4305: $06 $03
    rlca                                          ; $4307: $07
    ld   bc, $0106                                ; $4308: $01 $06 $01
    inc  bc                                       ; $430B: $03
    nop                                           ; $430C: $00
    inc  bc                                       ; $430D: $03
    nop                                           ; $430E: $00
    ld   bc, $0AFE                                ; $430F: $01 $FE $0A
    rst  $38                                      ; $4312: $FF
    dec  bc                                       ; $4313: $0B
    cp   $0A                                      ; $4314: $FE $0A
    rst  $38                                      ; $4316: $FF
    dec  bc                                       ; $4317: $0B
    cp   $0C                                      ; $4318: $FE $0C
    rst  $38                                      ; $431A: $FF
    dec  b                                        ; $431B: $05
    rst  $38                                      ; $431C: $FF
    ld   b, $FF                                   ; $431D: $06 $FF
    inc  bc                                       ; $431F: $03
    rst  $38                                      ; $4320: $FF
    nop                                           ; $4321: $00
    rst  $38                                      ; $4322: $FF
    nop                                           ; $4323: $00
    rst  $38                                      ; $4324: $FF
    nop                                           ; $4325: $00
    rst  $38                                      ; $4326: $FF
    nop                                           ; $4327: $00
    rst  $38                                      ; $4328: $FF
    add  b                                        ; $4329: $80
    rst  $38                                      ; $432A: $FF
    nop                                           ; $432B: $00
    rst  $38                                      ; $432C: $FF
    and  b                                        ; $432D: $A0
    ld   a, a                                     ; $432E: $7F
    ret  nc                                       ; $432F: $D0

    nop                                           ; $4330: $00
    nop                                           ; $4331: $00
    nop                                           ; $4332: $00
    nop                                           ; $4333: $00
    nop                                           ; $4334: $00
    nop                                           ; $4335: $00
    nop                                           ; $4336: $00
    nop                                           ; $4337: $00
    add  b                                        ; $4338: $80
    add  b                                        ; $4339: $80
    nop                                           ; $433A: $00
    nop                                           ; $433B: $00
    and  b                                        ; $433C: $A0
    and  b                                        ; $433D: $A0
    ret  nc                                       ; $433E: $D0

    ld   d, b                                     ; $433F: $50
    rst  $30                                      ; $4340: $F7
    ld   c, $F7                                   ; $4341: $0E $F7
    ld   c, $F7                                   ; $4343: $0E $F7
    ld   e, $F7                                   ; $4345: $1E $F7
    ld   e, $E7                                   ; $4347: $1E $E7
    ld   a, $E7                                   ; $4349: $3E $E7
    ld   a, $C7                                   ; $434B: $3E $C7
    ld   a, [hl]                                  ; $434D: $7E
    add  a                                        ; $434E: $87
    cp   $09                                      ; $434F: $FE $09
    rlca                                          ; $4351: $07
    add  hl, bc                                   ; $4352: $09
    rlca                                          ; $4353: $07
    add  hl, de                                   ; $4354: $19
    rla                                           ; $4355: $17
    add  hl, de                                   ; $4356: $19
    rla                                           ; $4357: $17
    add  hl, sp                                   ; $4358: $39
    daa                                           ; $4359: $27
    add  hl, sp                                   ; $435A: $39
    daa                                           ; $435B: $27
    ld   a, c                                     ; $435C: $79
    ld   b, a                                     ; $435D: $47
    ld   sp, hl                                   ; $435E: $F9
    add  a                                        ; $435F: $87
    rst  $38                                      ; $4360: $FF
    rst  $38                                      ; $4361: $FF
    rst  $38                                      ; $4362: $FF
    rst  $38                                      ; $4363: $FF
    rst  $38                                      ; $4364: $FF
    rst  $38                                      ; $4365: $FF
    rst  $38                                      ; $4366: $FF
    rst  $38                                      ; $4367: $FF
    rst  $38                                      ; $4368: $FF
    rst  $38                                      ; $4369: $FF
    rst  $38                                      ; $436A: $FF
    rst  $38                                      ; $436B: $FF
    rst  $38                                      ; $436C: $FF
    rst  $38                                      ; $436D: $FF
    rst  $38                                      ; $436E: $FF
    rst  $38                                      ; $436F: $FF
    rst  $38                                      ; $4370: $FF
    nop                                           ; $4371: $00
    rst  $38                                      ; $4372: $FF
    nop                                           ; $4373: $00
    rst  $38                                      ; $4374: $FF
    nop                                           ; $4375: $00
    rst  $38                                      ; $4376: $FF
    nop                                           ; $4377: $00
    rst  $38                                      ; $4378: $FF
    nop                                           ; $4379: $00
    rst  $38                                      ; $437A: $FF
    nop                                           ; $437B: $00
    rst  $38                                      ; $437C: $FF
    nop                                           ; $437D: $00
    rst  $38                                      ; $437E: $FF
    nop                                           ; $437F: $00
    cp   $FE                                      ; $4380: $FE $FE
    nop                                           ; $4382: $00
    ld   bc, $FBF9                                ; $4383: $01 $F9 $FB
    inc  bc                                       ; $4386: $03
    ld   b, $F7                                   ; $4387: $06 $F7
    DB   $F4                                      ; $4389: $F4
    rst  $20                                      ; $438A: $E7
    ld   [$ECEF], a                               ; $438B: $EA $EF $EC
    rst  $08                                      ; $438E: $CF
    ret  c                                        ; $438F: $D8

    rst  $38                                      ; $4390: $FF
    ld   bc, $02FF                                ; $4391: $01 $FF $02
    rst  $38                                      ; $4394: $FF
    dec  b                                        ; $4395: $05
    cp   $0A                                      ; $4396: $FE $0A
    DB   $FC                                      ; $4398: $FC
    inc  c                                        ; $4399: $0C
    ld   a, [$FC12]                               ; $439A: $FA $12 $FC
    inc  e                                        ; $439D: $1C
    ld   hl, sp+$28                               ; $439E: $F8 $28
    rlca                                          ; $43A0: $07
    cp   $87                                      ; $43A1: $FE $87
    cp   $C7                                      ; $43A3: $FE $C7
    ld   a, $E7                                   ; $43A5: $3E $E7
    ld   a, $E7                                   ; $43A7: $3E $E7
    ld   e, $F7                                   ; $43A9: $1E $F7
    ld   e, $F7                                   ; $43AB: $1E $F7
    ld   e, $F7                                   ; $43AD: $1E $F7
    ld   c, $F9                                   ; $43AF: $0E $F9
    rlca                                          ; $43B1: $07
    ld   sp, hl                                   ; $43B2: $F9
    add  a                                        ; $43B3: $87
    add  hl, sp                                   ; $43B4: $39
    rlca                                          ; $43B5: $07
    add  hl, sp                                   ; $43B6: $39
    daa                                           ; $43B7: $27
    add  hl, de                                   ; $43B8: $19
    rlca                                          ; $43B9: $07
    add  hl, de                                   ; $43BA: $19
    rla                                           ; $43BB: $17
    add  hl, de                                   ; $43BC: $19
    rla                                           ; $43BD: $17
    add  hl, bc                                   ; $43BE: $09
    rlca                                          ; $43BF: $07
    rst  $38                                      ; $43C0: $FF
    nop                                           ; $43C1: $00
    rst  $38                                      ; $43C2: $FF
    inc  bc                                       ; $43C3: $03
    DB   $FC                                      ; $43C4: $FC
    rrca                                          ; $43C5: $0F
    ldh  [$FF7F], a                               ; $43C6: $E0 $7F
    nop                                           ; $43C8: $00
    rst  $38                                      ; $43C9: $FF
    rst  $38                                      ; $43CA: $FF
    rst  $38                                      ; $43CB: $FF
    rst  $38                                      ; $43CC: $FF
    rst  $38                                      ; $43CD: $FF
    rst  $38                                      ; $43CE: $FF
    nop                                           ; $43CF: $00
    nop                                           ; $43D0: $00
    nop                                           ; $43D1: $00
    inc  bc                                       ; $43D2: $03
    inc  bc                                       ; $43D3: $03
    rrca                                          ; $43D4: $0F
    inc  c                                        ; $43D5: $0C
    ld   a, a                                     ; $43D6: $7F
    ld   h, b                                     ; $43D7: $60
    rst  $38                                      ; $43D8: $FF
    nop                                           ; $43D9: $00
    nop                                           ; $43DA: $00
    rst  $38                                      ; $43DB: $FF
    nop                                           ; $43DC: $00
    rst  $38                                      ; $43DD: $FF
    rst  $38                                      ; $43DE: $FF
    rst  $38                                      ; $43DF: $FF
    rst  $08                                      ; $43E0: $CF
    ret  nc                                       ; $43E1: $D0

    rst  $08                                      ; $43E2: $CF
    ret  c                                        ; $43E3: $D8

    rst  $08                                      ; $43E4: $CF
    ret  c                                        ; $43E5: $D8

    rst  $08                                      ; $43E6: $CF
    ret  c                                        ; $43E7: $D8

    rst  $00                                      ; $43E8: $C7
    call c, $DEC7                                 ; $43E9: $DC $C7 $DE
    DB   $E3                                      ; $43EC: $E3
    DB   $ED                                      ; $43ED: $ED
    DB   $E3                                      ; $43EE: $E3
    rst  $28                                      ; $43EF: $EF
    ldh  a, [rNR41]                               ; $43F0: $F0 $20
    ld   hl, sp+$28                               ; $43F2: $F8 $28
    ld   hl, sp+$28                               ; $43F4: $F8 $28
    ld   hl, sp+$28                               ; $43F6: $F8 $28
    DB   $FC                                      ; $43F8: $FC
    inc  h                                        ; $43F9: $24
    cp   $36                                      ; $43FA: $FE $36
    DB   $FD                                      ; $43FC: $FD
    ld   de, $1BFF                                ; $43FD: $11 $FF $1B
    rst  $30                                      ; $4400: $F7
    ld   c, $F7                                   ; $4401: $0E $F7
    ld   c, $F7                                   ; $4403: $0E $F7
    ld   c, $F7                                   ; $4405: $0E $F7
    ld   c, $F7                                   ; $4407: $0E $F7
    ld   c, $F7                                   ; $4409: $0E $F7
    ld   e, $F7                                   ; $440B: $1E $F7
    ld   e, $E7                                   ; $440D: $1E $E7
    ld   a, $09                                   ; $440F: $3E $09
    rlca                                          ; $4411: $07
    add  hl, bc                                   ; $4412: $09
    rlca                                          ; $4413: $07
    add  hl, bc                                   ; $4414: $09
    rlca                                          ; $4415: $07
    add  hl, bc                                   ; $4416: $09
    rlca                                          ; $4417: $07
    add  hl, bc                                   ; $4418: $09
    rlca                                          ; $4419: $07
    add  hl, de                                   ; $441A: $19
    rla                                           ; $441B: $17
    add  hl, de                                   ; $441C: $19
    rla                                           ; $441D: $17
    add  hl, sp                                   ; $441E: $39
    daa                                           ; $441F: $27
    pop  af                                       ; $4420: $F1
    rlca                                          ; $4421: $07
    ld   hl, sp+$03                               ; $4422: $F8 $03
    DB   $FC                                      ; $4424: $FC
    ld   bc, $03F8                                ; $4425: $01 $F8 $03
    ld   sp, hl                                   ; $4428: $F9
    inc  bc                                       ; $4429: $03
    di                                            ; $442A: $F3
    ld   b, $E7                                   ; $442B: $06 $E7
    dec  c                                        ; $442D: $0D
    rst  $20                                      ; $442E: $E7
    ld   c, $0F                                   ; $442F: $0E $0F
    ld   sp, hl                                   ; $4431: $F9
    rlca                                          ; $4432: $07
    DB   $FC                                      ; $4433: $FC
    inc  bc                                       ; $4434: $03
    cp   $07                                      ; $4435: $FE $07
    cp   $07                                      ; $4437: $FE $07
    DB   $FD                                      ; $4439: $FD
    ld   c, $FA                                   ; $443A: $0E $FA
    dec  e                                        ; $443C: $1D
    push af                                       ; $443D: $F5
    ld   e, $F6                                   ; $443E: $1E $F6
    rst  $38                                      ; $4440: $FF
    nop                                           ; $4441: $00
    rst  $38                                      ; $4442: $FF
    add  b                                        ; $4443: $80
    ccf                                           ; $4444: $3F
    ldh  [$FF7F], a                               ; $4445: $E0 $7F
    ret  nz                                       ; $4447: $C0

    rst  $38                                      ; $4448: $FF
    nop                                           ; $4449: $00
    rst  $38                                      ; $444A: $FF
    nop                                           ; $444B: $00
    rst  $38                                      ; $444C: $FF
    nop                                           ; $444D: $00
    rst  $38                                      ; $444E: $FF
    nop                                           ; $444F: $00
    nop                                           ; $4450: $00
    nop                                           ; $4451: $00

jr_017_4452:
    add  b                                        ; $4452: $80
    add  b                                        ; $4453: $80

jr_017_4454:
    ldh  [rNR41], a                               ; $4454: $E0 $20
    ret  nz                                       ; $4456: $C0

    ld   b, b                                     ; $4457: $40

jr_017_4458:
    nop                                           ; $4458: $00
    nop                                           ; $4459: $00
    nop                                           ; $445A: $00
    nop                                           ; $445B: $00
    nop                                           ; $445C: $00
    nop                                           ; $445D: $00
    nop                                           ; $445E: $00
    nop                                           ; $445F: $00
    rst  $20                                      ; $4460: $E7
    ld   a, $C7                                   ; $4461: $3E $C7
    ld   a, [hl]                                  ; $4463: $7E
    add  a                                        ; $4464: $87
    cp   $87                                      ; $4465: $FE $87
    cp   $C7                                      ; $4467: $FE $C7
    ld   a, [hl]                                  ; $4469: $7E
    rst  $20                                      ; $446A: $E7
    ld   a, $E7                                   ; $446B: $3E $E7
    ld   a, $F7                                   ; $446D: $3E $F7
    ld   e, $39                                   ; $446F: $1E $39
    daa                                           ; $4471: $27
    ld   a, c                                     ; $4472: $79
    ld   b, a                                     ; $4473: $47
    ld   sp, hl                                   ; $4474: $F9
    add  a                                        ; $4475: $87
    ld   sp, hl                                   ; $4476: $F9
    add  a                                        ; $4477: $87
    ld   a, c                                     ; $4478: $79
    ld   b, a                                     ; $4479: $47
    add  hl, sp                                   ; $447A: $39
    daa                                           ; $447B: $27
    add  hl, sp                                   ; $447C: $39
    daa                                           ; $447D: $27
    add  hl, de                                   ; $447E: $19
    rla                                           ; $447F: $17

jr_017_4480:
    rst  $08                                      ; $4480: $CF
    jr   jr_017_4452                              ; $4481: $18 $CF

    jr   jr_017_4454                              ; $4483: $18 $CF

    inc  e                                        ; $4485: $1C
    rst  $08                                      ; $4486: $CF
    jr   jr_017_4458                              ; $4487: $18 $CF

    inc  e                                        ; $4489: $1C
    rst  $08                                      ; $448A: $CF
    ld   a, [de]                                  ; $448B: $1A
    rst  $00                                      ; $448C: $C7
    inc  e                                        ; $448D: $1C
    rst  $20                                      ; $448E: $E7
    ld   c, $38                                   ; $448F: $0E $38
    add  sp, $38                                  ; $4491: $E8 $38
    add  sp, $3C                                  ; $4493: $E8 $3C
    DB   $EC                                      ; $4495: $EC
    jr   c, jr_017_4480                           ; $4496: $38 $E8

    inc  a                                        ; $4498: $3C
    DB   $EC                                      ; $4499: $EC
    ld   a, [hl-]                                 ; $449A: $3A
    ld   [$F43C], a                               ; $449B: $EA $3C $F4
    ld   e, $F6                                   ; $449E: $1E $F6
    rst  $38                                      ; $44A0: $FF
    nop                                           ; $44A1: $00
    rst  $38                                      ; $44A2: $FF
    nop                                           ; $44A3: $00
    rst  $38                                      ; $44A4: $FF
    nop                                           ; $44A5: $00
    rst  $38                                      ; $44A6: $FF
    nop                                           ; $44A7: $00
    rst  $38                                      ; $44A8: $FF
    nop                                           ; $44A9: $00
    rst  $38                                      ; $44AA: $FF
    nop                                           ; $44AB: $00
    rst  $38                                      ; $44AC: $FF
    nop                                           ; $44AD: $00
    rst  $38                                      ; $44AE: $FF
    nop                                           ; $44AF: $00
    rst  $38                                      ; $44B0: $FF
    rst  $38                                      ; $44B1: $FF
    rst  $38                                      ; $44B2: $FF
    rst  $38                                      ; $44B3: $FF
    rst  $38                                      ; $44B4: $FF
    rst  $38                                      ; $44B5: $FF
    rst  $38                                      ; $44B6: $FF
    rst  $38                                      ; $44B7: $FF
    rst  $38                                      ; $44B8: $FF
    rst  $38                                      ; $44B9: $FF
    rst  $38                                      ; $44BA: $FF
    rst  $38                                      ; $44BB: $FF
    rst  $38                                      ; $44BC: $FF
    rst  $38                                      ; $44BD: $FF
    rst  $38                                      ; $44BE: $FF
    rst  $38                                      ; $44BF: $FF
    inc  bc                                       ; $44C0: $03
    ld   c, $01                                   ; $44C1: $0E $01
    rlca                                          ; $44C3: $07
    nop                                           ; $44C4: $00
    rlca                                          ; $44C5: $07
    nop                                           ; $44C6: $00
    inc  bc                                       ; $44C7: $03
    nop                                           ; $44C8: $00
    ld   bc, $0000                                ; $44C9: $01 $00 $00
    nop                                           ; $44CC: $00
    ld   bc, $0301                                ; $44CD: $01 $01 $03
    ld   e, $FA                                   ; $44D0: $1E $FA
    rrca                                          ; $44D2: $0F
    ld   sp, hl                                   ; $44D3: $F9
    rrca                                          ; $44D4: $0F
    DB   $FC                                      ; $44D5: $FC
    rlca                                          ; $44D6: $07
    DB   $FC                                      ; $44D7: $FC
    inc  bc                                       ; $44D8: $03
    cp   $03                                      ; $44D9: $FE $03
    rst  $38                                      ; $44DB: $FF
    inc  bc                                       ; $44DC: $03
    cp   $07                                      ; $44DD: $FE $07
    DB   $FD                                      ; $44DF: $FD
    rst  $38                                      ; $44E0: $FF
    add  b                                        ; $44E1: $80
    rst  $38                                      ; $44E2: $FF
    nop                                           ; $44E3: $00
    rst  $38                                      ; $44E4: $FF
    add  b                                        ; $44E5: $80
    ccf                                           ; $44E6: $3F
    ldh  [$FF1F], a                               ; $44E7: $E0 $1F
    ldh  a, [$FF7F]                               ; $44E9: $F0 $7F
    ret  nz                                       ; $44EB: $C0

    rst  $38                                      ; $44EC: $FF
    add  b                                        ; $44ED: $80
    rst  $38                                      ; $44EE: $FF
    add  b                                        ; $44EF: $80
    add  b                                        ; $44F0: $80
    add  b                                        ; $44F1: $80
    nop                                           ; $44F2: $00
    nop                                           ; $44F3: $00
    add  b                                        ; $44F4: $80
    add  b                                        ; $44F5: $80
    ldh  [rNR41], a                               ; $44F6: $E0 $20
    ldh  a, [rNR10]                               ; $44F8: $F0 $10
    ret  nz                                       ; $44FA: $C0

    ld   b, b                                     ; $44FB: $40
    add  b                                        ; $44FC: $80
    add  b                                        ; $44FD: $80
    add  b                                        ; $44FE: $80
    add  b                                        ; $44FF: $80
    nop                                           ; $4500: $00
    nop                                           ; $4501: $00
    ld   b, d                                     ; $4502: $42
    nop                                           ; $4503: $00
    inc  h                                        ; $4504: $24
    nop                                           ; $4505: $00
    jr   jr_017_4508                              ; $4506: $18 $00

jr_017_4508:
    jr   jr_017_450A                              ; $4508: $18 $00

jr_017_450A:
    inc  h                                        ; $450A: $24
    nop                                           ; $450B: $00
    ld   b, d                                     ; $450C: $42
    nop                                           ; $450D: $00
    nop                                           ; $450E: $00
    nop                                           ; $450F: $00
    nop                                           ; $4510: $00
    nop                                           ; $4511: $00
    ld   b, d                                     ; $4512: $42
    ld   b, d                                     ; $4513: $42
    inc  h                                        ; $4514: $24
    inc  h                                        ; $4515: $24
    jr   jr_017_4530                              ; $4516: $18 $18

    jr   jr_017_4532                              ; $4518: $18 $18

    inc  h                                        ; $451A: $24
    inc  h                                        ; $451B: $24
    ld   b, d                                     ; $451C: $42
    ld   b, d                                     ; $451D: $42
    nop                                           ; $451E: $00
    nop                                           ; $451F: $00
    nop                                           ; $4520: $00
    nop                                           ; $4521: $00
    nop                                           ; $4522: $00
    nop                                           ; $4523: $00
    nop                                           ; $4524: $00
    nop                                           ; $4525: $00
    nop                                           ; $4526: $00
    nop                                           ; $4527: $00
    nop                                           ; $4528: $00
    ccf                                           ; $4529: $3F
    inc  bc                                       ; $452A: $03
    ret  nz                                       ; $452B: $C0

    ld   [bc], a                                  ; $452C: $02
    nop                                           ; $452D: $00
    nop                                           ; $452E: $00
    nop                                           ; $452F: $00

jr_017_4530:
    nop                                           ; $4530: $00
    rst  $38                                      ; $4531: $FF

jr_017_4532:
    nop                                           ; $4532: $00
    rst  $38                                      ; $4533: $FF
    nop                                           ; $4534: $00
    rst  $38                                      ; $4535: $FF
    nop                                           ; $4536: $00
    rst  $38                                      ; $4537: $FF
    ccf                                           ; $4538: $3F
    rst  $38                                      ; $4539: $FF
    rst  $38                                      ; $453A: $FF
    DB   $E3                                      ; $453B: $E3
    rst  $38                                      ; $453C: $FF
    add  d                                        ; $453D: $82
    rst  $38                                      ; $453E: $FF
    nop                                           ; $453F: $00
    nop                                           ; $4540: $00
    nop                                           ; $4541: $00
    nop                                           ; $4542: $00
    nop                                           ; $4543: $00
    nop                                           ; $4544: $00
    rra                                           ; $4545: $1F
    jr   nz, jr_017_4508                          ; $4546: $20 $C0

    add  b                                        ; $4548: $80
    nop                                           ; $4549: $00
    nop                                           ; $454A: $00
    nop                                           ; $454B: $00
    nop                                           ; $454C: $00
    nop                                           ; $454D: $00
    nop                                           ; $454E: $00
    nop                                           ; $454F: $00
    nop                                           ; $4550: $00
    rst  $38                                      ; $4551: $FF
    nop                                           ; $4552: $00
    rst  $38                                      ; $4553: $FF
    rra                                           ; $4554: $1F
    rst  $38                                      ; $4555: $FF
    rst  $38                                      ; $4556: $FF
    ldh  a, [rIE]                                 ; $4557: $F0 $FF
    add  b                                        ; $4559: $80
    rst  $38                                      ; $455A: $FF
    nop                                           ; $455B: $00
    rst  $38                                      ; $455C: $FF
    nop                                           ; $455D: $00
    rst  $38                                      ; $455E: $FF
    nop                                           ; $455F: $00
    nop                                           ; $4560: $00
    nop                                           ; $4561: $00
    nop                                           ; $4562: $00
    nop                                           ; $4563: $00
    nop                                           ; $4564: $00
    add  b                                        ; $4565: $80
    ld   b, b                                     ; $4566: $40
    jr   nz, jr_017_4569                          ; $4567: $20 $00

jr_017_4569:
    inc  de                                       ; $4569: $13
    inc  bc                                       ; $456A: $03
    inc  c                                        ; $456B: $0C
    inc  c                                        ; $456C: $0C
    nop                                           ; $456D: $00
    nop                                           ; $456E: $00
    nop                                           ; $456F: $00
    nop                                           ; $4570: $00
    rst  $38                                      ; $4571: $FF
    nop                                           ; $4572: $00
    rst  $38                                      ; $4573: $FF
    add  b                                        ; $4574: $80
    rst  $38                                      ; $4575: $FF
    ldh  [rIE], a                                 ; $4576: $E0 $FF
    di                                            ; $4578: $F3
    rra                                           ; $4579: $1F
    rst  $38                                      ; $457A: $FF
    rrca                                          ; $457B: $0F
    rst  $38                                      ; $457C: $FF
    inc  c                                        ; $457D: $0C
    rst  $38                                      ; $457E: $FF
    nop                                           ; $457F: $00
    inc  de                                       ; $4580: $13
    ld   e, $09                                   ; $4581: $1E $09
    rrca                                          ; $4583: $0F
    ld   [$040F], sp                              ; $4584: $08 $0F $04
    rlca                                          ; $4587: $07
    ld   [bc], a                                  ; $4588: $02
    set  0, e                                     ; $4589: $CB $C3
    inc  sp                                       ; $458B: $33
    ld   [hl-], a                                 ; $458C: $32
    inc  bc                                       ; $458D: $03
    dec  b                                        ; $458E: $05
    ld   b, $1E                                   ; $458F: $06 $1E
    ld   [$F10F], a                               ; $4591: $EA $0F $F1
    rrca                                          ; $4594: $0F
    DB   $F4                                      ; $4595: $F4
    rlca                                          ; $4596: $07
    ld   hl, sp-$31                               ; $4597: $F8 $CF
    ld   hl, sp-$01                               ; $4599: $F8 $FF
    ldh  a, [rIE]                                 ; $459B: $F0 $FF

jr_017_459D:
    jr   nc, jr_017_459D                          ; $459D: $30 $FE

    nop                                           ; $459F: $00
    add  a                                        ; $45A0: $87
    DB   $FC                                      ; $45A1: $FC
    add  e                                        ; $45A2: $83
    cp   $81                                      ; $45A3: $FE $81
    rst  $38                                      ; $45A5: $FF
    add  c                                        ; $45A6: $81
    rst  $38                                      ; $45A7: $FF
    add  e                                        ; $45A8: $83
    cp   $87                                      ; $45A9: $FE $87
    DB   $FC                                      ; $45AB: $FC
    add  a                                        ; $45AC: $87
    DB   $FC                                      ; $45AD: $FC
    adc  a                                        ; $45AE: $8F
    ld   hl, sp-$04                               ; $45AF: $F8 $FC
    ld   h, h                                     ; $45B1: $64
    cp   $62                                      ; $45B2: $FE $62
    rst  $38                                      ; $45B4: $FF
    ld   h, c                                     ; $45B5: $61
    rst  $38                                      ; $45B6: $FF
    ld   h, c                                     ; $45B7: $61
    cp   $62                                      ; $45B8: $FE $62
    DB   $FC                                      ; $45BA: $FC
    ld   h, h                                     ; $45BB: $64
    DB   $FC                                      ; $45BC: $FC
    ld   h, h                                     ; $45BD: $64
    ld   hl, sp+$68                               ; $45BE: $F8 $68
    rst  $38                                      ; $45C0: $FF
    nop                                           ; $45C1: $00
    rst  $38                                      ; $45C2: $FF
    ld   bc, $03FC                                ; $45C3: $01 $FC $03
    ld   hl, sp+$0F                               ; $45C6: $F8 $0F
    rst  $38                                      ; $45C8: $FF
    inc  bc                                       ; $45C9: $03
    rst  $38                                      ; $45CA: $FF
    nop                                           ; $45CB: $00
    rst  $38                                      ; $45CC: $FF
    nop                                           ; $45CD: $00
    rst  $38                                      ; $45CE: $FF
    nop                                           ; $45CF: $00
    nop                                           ; $45D0: $00
    nop                                           ; $45D1: $00
    ld   bc, $0301                                ; $45D2: $01 $01 $03
    nop                                           ; $45D5: $00
    rrca                                          ; $45D6: $0F
    ld   [$0303], sp                              ; $45D7: $08 $03 $03
    nop                                           ; $45DA: $00
    nop                                           ; $45DB: $00
    nop                                           ; $45DC: $00
    nop                                           ; $45DD: $00
    nop                                           ; $45DE: $00
    nop                                           ; $45DF: $00
    sub  b                                        ; $45E0: $90
    rst  $38                                      ; $45E1: $FF
    jr   nz, @+$01                                ; $45E2: $20 $FF

    ld   b, b                                     ; $45E4: $40
    rst  $38                                      ; $45E5: $FF
    add  b                                        ; $45E6: $80
    rst  $38                                      ; $45E7: $FF
    ld   b, b                                     ; $45E8: $40
    rst  $38                                      ; $45E9: $FF
    and  b                                        ; $45EA: $A0
    rst  $38                                      ; $45EB: $FF
    ldh  [$FF7F], a                               ; $45EC: $E0 $7F
    ret  nc                                       ; $45EE: $D0

    ld   a, a                                     ; $45EF: $7F
    ldh  a, [$FF80]                               ; $45F0: $F0 $80
    ldh  [rP1], a                                 ; $45F2: $E0 $00
    ret  nz                                       ; $45F4: $C0

    nop                                           ; $45F5: $00
    add  b                                        ; $45F6: $80
    nop                                           ; $45F7: $00
    ret  nz                                       ; $45F8: $C0

    nop                                           ; $45F9: $00
    ldh  [$FF80], a                               ; $45FA: $E0 $80
    ld   h, b                                     ; $45FC: $60
    ld   b, b                                     ; $45FD: $40
    ld   [hl], b                                  ; $45FE: $70
    ld   b, b                                     ; $45FF: $40
    add  b                                        ; $4600: $80
    ld   a, a                                     ; $4601: $7F
    DB   $10                                      ; $4602: $10
    rst  $28                                      ; $4603: $EF
    ld   h, b                                     ; $4604: $60
    sbc  a                                        ; $4605: $9F
    ld   h, b                                     ; $4606: $60
    sbc  a                                        ; $4607: $9F
    nop                                           ; $4608: $00
    rst  $38                                      ; $4609: $FF
    nop                                           ; $460A: $00
    rst  $38                                      ; $460B: $FF
    ld   bc, $03FF                                ; $460C: $01 $FF $03
    rst  $38                                      ; $460F: $FF
    ldh  a, [$FFF0]                               ; $4610: $F0 $F0
    ld   [hl], b                                  ; $4612: $70
    ld   [hl], b                                  ; $4613: $70
    ld   h, b                                     ; $4614: $60
    ld   h, b                                     ; $4615: $60
    ld   h, b                                     ; $4616: $60
    ld   h, b                                     ; $4617: $60
    nop                                           ; $4618: $00
    nop                                           ; $4619: $00
    nop                                           ; $461A: $00
    nop                                           ; $461B: $00
    nop                                           ; $461C: $00
    nop                                           ; $461D: $00
    nop                                           ; $461E: $00
    nop                                           ; $461F: $00
    nop                                           ; $4620: $00
    nop                                           ; $4621: $00
    nop                                           ; $4622: $00
    nop                                           ; $4623: $00
    nop                                           ; $4624: $00
    nop                                           ; $4625: $00
    nop                                           ; $4626: $00
    nop                                           ; $4627: $00
    nop                                           ; $4628: $00
    nop                                           ; $4629: $00
    nop                                           ; $462A: $00
    nop                                           ; $462B: $00
    nop                                           ; $462C: $00
    nop                                           ; $462D: $00
    nop                                           ; $462E: $00
    nop                                           ; $462F: $00
    nop                                           ; $4630: $00
    rst  $38                                      ; $4631: $FF
    nop                                           ; $4632: $00
    rst  $38                                      ; $4633: $FF
    nop                                           ; $4634: $00
    rst  $38                                      ; $4635: $FF
    nop                                           ; $4636: $00
    rst  $38                                      ; $4637: $FF
    nop                                           ; $4638: $00
    rst  $38                                      ; $4639: $FF
    nop                                           ; $463A: $00
    rst  $38                                      ; $463B: $FF
    nop                                           ; $463C: $00
    rst  $38                                      ; $463D: $FF
    nop                                           ; $463E: $00
    rst  $38                                      ; $463F: $FF
    inc  bc                                       ; $4640: $03
    ld   [bc], a                                  ; $4641: $02
    inc  bc                                       ; $4642: $03
    inc  b                                        ; $4643: $04
    inc  bc                                       ; $4644: $03
    inc  b                                        ; $4645: $04
    inc  bc                                       ; $4646: $03
    inc  b                                        ; $4647: $04
    inc  bc                                       ; $4648: $03
    ld   b, $01                                   ; $4649: $06 $01
    inc  bc                                       ; $464B: $03
    nop                                           ; $464C: $00
    inc  bc                                       ; $464D: $03
    nop                                           ; $464E: $00
    ld   bc, $FE06                                ; $464F: $01 $06 $FE
    inc  c                                        ; $4652: $0C
    ld   hl, sp+$0C                               ; $4653: $F8 $0C
    ld   hl, sp+$0C                               ; $4655: $F8 $0C
    ld   hl, sp+$0E                               ; $4657: $F8 $0E
    ld   a, [$FD07]                               ; $4659: $FA $07 $FD
    rlca                                          ; $465C: $07
    DB   $FC                                      ; $465D: $FC
    inc  bc                                       ; $465E: $03
    cp   $00                                      ; $465F: $FE $00
    nop                                           ; $4661: $00
    ld   b, d                                     ; $4662: $42
    nop                                           ; $4663: $00
    inc  h                                        ; $4664: $24
    nop                                           ; $4665: $00
    jr   jr_017_4668                              ; $4666: $18 $00

jr_017_4668:
    jr   jr_017_466A                              ; $4668: $18 $00

jr_017_466A:
    inc  h                                        ; $466A: $24
    nop                                           ; $466B: $00
    ld   b, d                                     ; $466C: $42
    nop                                           ; $466D: $00
    nop                                           ; $466E: $00
    nop                                           ; $466F: $00
    nop                                           ; $4670: $00
    nop                                           ; $4671: $00
    ld   b, d                                     ; $4672: $42
    ld   b, d                                     ; $4673: $42
    inc  h                                        ; $4674: $24
    inc  h                                        ; $4675: $24
    jr   jr_017_4690                              ; $4676: $18 $18

    jr   jr_017_4692                              ; $4678: $18 $18

    inc  h                                        ; $467A: $24
    inc  h                                        ; $467B: $24
    ld   b, d                                     ; $467C: $42
    ld   b, d                                     ; $467D: $42
    nop                                           ; $467E: $00
    nop                                           ; $467F: $00
    nop                                           ; $4680: $00
    nop                                           ; $4681: $00
    nop                                           ; $4682: $00
    nop                                           ; $4683: $00
    nop                                           ; $4684: $00
    nop                                           ; $4685: $00
    nop                                           ; $4686: $00
    nop                                           ; $4687: $00
    nop                                           ; $4688: $00
    nop                                           ; $4689: $00
    nop                                           ; $468A: $00
    nop                                           ; $468B: $00
    nop                                           ; $468C: $00
    nop                                           ; $468D: $00
    nop                                           ; $468E: $00
    nop                                           ; $468F: $00

jr_017_4690:
    rst  $38                                      ; $4690: $FF
    nop                                           ; $4691: $00

jr_017_4692:
    rst  $38                                      ; $4692: $FF
    nop                                           ; $4693: $00
    rst  $38                                      ; $4694: $FF
    nop                                           ; $4695: $00
    rst  $38                                      ; $4696: $FF
    nop                                           ; $4697: $00
    rst  $38                                      ; $4698: $FF
    nop                                           ; $4699: $00
    rst  $38                                      ; $469A: $FF
    inc  b                                        ; $469B: $04
    rst  $38                                      ; $469C: $FF
    inc  e                                        ; $469D: $1C
    rst  $38                                      ; $469E: $FF
    cp   $00                                      ; $469F: $FE $00
    nop                                           ; $46A1: $00
    nop                                           ; $46A2: $00
    nop                                           ; $46A3: $00
    nop                                           ; $46A4: $00
    nop                                           ; $46A5: $00
    nop                                           ; $46A6: $00
    nop                                           ; $46A7: $00
    nop                                           ; $46A8: $00
    nop                                           ; $46A9: $00
    nop                                           ; $46AA: $00
    nop                                           ; $46AB: $00
    nop                                           ; $46AC: $00
    nop                                           ; $46AD: $00
    nop                                           ; $46AE: $00
    nop                                           ; $46AF: $00
    rst  $38                                      ; $46B0: $FF
    nop                                           ; $46B1: $00
    rst  $38                                      ; $46B2: $FF
    nop                                           ; $46B3: $00
    rst  $38                                      ; $46B4: $FF
    nop                                           ; $46B5: $00
    rst  $38                                      ; $46B6: $FF
    nop                                           ; $46B7: $00
    rst  $38                                      ; $46B8: $FF
    nop                                           ; $46B9: $00
    rst  $38                                      ; $46BA: $FF
    nop                                           ; $46BB: $00
    rst  $38                                      ; $46BC: $FF
    jr   c, @+$01                                 ; $46BD: $38 $FF

    ld   a, a                                     ; $46BF: $7F
    rlca                                          ; $46C0: $07
    rlca                                          ; $46C1: $07
    dec  bc                                       ; $46C2: $0B
    ld   c, $0B                                   ; $46C3: $0E $0B
    dec  c                                        ; $46C5: $0D
    dec  bc                                       ; $46C6: $0B
    ld   c, $0B                                   ; $46C7: $0E $0B
    ld   c, $05                                   ; $46C9: $0E $05
    rlca                                          ; $46CB: $07
    inc  b                                        ; $46CC: $04
    rlca                                          ; $46CD: $07
    ld   [bc], a                                  ; $46CE: $02
    inc  bc                                       ; $46CF: $03
    rst  $38                                      ; $46D0: $FF
    inc  bc                                       ; $46D1: $03
    cp   $02                                      ; $46D2: $FE $02
    DB   $FD                                      ; $46D4: $FD
    ld   bc, $02FE                                ; $46D5: $01 $FE $02
    cp   $02                                      ; $46D8: $FE $02
    rst  $38                                      ; $46DA: $FF
    ld   bc, $18FF                                ; $46DB: $01 $FF $18
    rst  $38                                      ; $46DE: $FF
    DB   $FC                                      ; $46DF: $FC
    adc  a                                        ; $46E0: $8F
    ldh  a, [$FF8F]                               ; $46E1: $F0 $8F
    ldh  a, [$FF8F]                               ; $46E3: $F0 $8F
    ldh  a, [$FF8F]                               ; $46E5: $F0 $8F
    ldh  a, [$FF8F]                               ; $46E7: $F0 $8F
    ldh  a, [$FF8F]                               ; $46E9: $F0 $8F
    ldh  a, [$FF8F]                               ; $46EB: $F0 $8F
    ldh  a, [$FF8F]                               ; $46ED: $F0 $8F
    ldh  a, [$FFF0]                               ; $46EF: $F0 $F0
    ld   h, b                                     ; $46F1: $60
    ldh  a, [$FF60]                               ; $46F2: $F0 $60
    ldh  a, [$FF60]                               ; $46F4: $F0 $60
    ldh  a, [$FF60]                               ; $46F6: $F0 $60
    ldh  a, [$FF60]                               ; $46F8: $F0 $60
    ldh  a, [$FF60]                               ; $46FA: $F0 $60
    ldh  a, [$FF60]                               ; $46FC: $F0 $60
    ldh  a, [$FF60]                               ; $46FE: $F0 $60
    rst  $38                                      ; $4700: $FF
    nop                                           ; $4701: $00
    rst  $38                                      ; $4702: $FF
    nop                                           ; $4703: $00
    rst  $38                                      ; $4704: $FF
    nop                                           ; $4705: $00
    rst  $38                                      ; $4706: $FF
    ld   bc, $00FF                                ; $4707: $01 $FF $00
    rst  $38                                      ; $470A: $FF
    inc  bc                                       ; $470B: $03
    cp   $01                                      ; $470C: $FE $01
    DB   $FC                                      ; $470E: $FC
    rlca                                          ; $470F: $07
    nop                                           ; $4710: $00
    nop                                           ; $4711: $00
    nop                                           ; $4712: $00
    nop                                           ; $4713: $00
    nop                                           ; $4714: $00
    nop                                           ; $4715: $00
    ld   bc, $0001                                ; $4716: $01 $01 $00
    nop                                           ; $4719: $00
    inc  bc                                       ; $471A: $03
    inc  bc                                       ; $471B: $03
    ld   bc, $0700                                ; $471C: $01 $00 $07
    inc  b                                        ; $471F: $04
    ret  nc                                       ; $4720: $D0

    ld   a, a                                     ; $4721: $7F
    ret  nc                                       ; $4722: $D0

    cp   a                                        ; $4723: $BF
    ret  nc                                       ; $4724: $D0

    ld   a, a                                     ; $4725: $7F
    sbc  h                                        ; $4726: $9C
    ld   a, a                                     ; $4727: $7F
    cp   a                                        ; $4728: $BF
    rst  $38                                      ; $4729: $FF
    ccf                                           ; $472A: $3F
    rst  $38                                      ; $472B: $FF
    ld   a, a                                     ; $472C: $7F
    rst  $38                                      ; $472D: $FF
    rst  $38                                      ; $472E: $FF
    rst  $38                                      ; $472F: $FF
    ld   [hl], b                                  ; $4730: $70
    ld   b, b                                     ; $4731: $40
    or   b                                        ; $4732: $B0
    add  b                                        ; $4733: $80
    ld   [hl], b                                  ; $4734: $70
    ld   b, b                                     ; $4735: $40
    ld   [hl], b                                  ; $4736: $70
    nop                                           ; $4737: $00
    ldh  [$FF80], a                               ; $4738: $E0 $80
    ldh  [rP1], a                                 ; $473A: $E0 $00
    ret  nz                                       ; $473C: $C0

    nop                                           ; $473D: $00
    add  b                                        ; $473E: $80
    nop                                           ; $473F: $00
    rlca                                          ; $4740: $07
    rst  $38                                      ; $4741: $FF
    rrca                                          ; $4742: $0F
    rst  $38                                      ; $4743: $FF
    rra                                           ; $4744: $1F
    rst  $38                                      ; $4745: $FF
    ccf                                           ; $4746: $3F
    rst  $38                                      ; $4747: $FF
    ccf                                           ; $4748: $3F
    rst  $38                                      ; $4749: $FF
    rst  $38                                      ; $474A: $FF
    rst  $38                                      ; $474B: $FF
    rst  $38                                      ; $474C: $FF
    rst  $38                                      ; $474D: $FF
    rst  $38                                      ; $474E: $FF
    rst  $38                                      ; $474F: $FF
    nop                                           ; $4750: $00
    nop                                           ; $4751: $00
    nop                                           ; $4752: $00
    nop                                           ; $4753: $00
    nop                                           ; $4754: $00
    nop                                           ; $4755: $00
    nop                                           ; $4756: $00
    nop                                           ; $4757: $00
    nop                                           ; $4758: $00
    nop                                           ; $4759: $00
    nop                                           ; $475A: $00
    nop                                           ; $475B: $00
    nop                                           ; $475C: $00
    nop                                           ; $475D: $00
    nop                                           ; $475E: $00
    nop                                           ; $475F: $00
    nop                                           ; $4760: $00
    nop                                           ; $4761: $00
    nop                                           ; $4762: $00
    nop                                           ; $4763: $00
    nop                                           ; $4764: $00
    nop                                           ; $4765: $00
    nop                                           ; $4766: $00
    nop                                           ; $4767: $00
    nop                                           ; $4768: $00
    ld   bc, $0100                                ; $4769: $01 $00 $01
    nop                                           ; $476C: $00
    ld   bc, $0100                                ; $476D: $01 $00 $01
    ld   bc, $00FF                                ; $4770: $01 $FF $00
    rst  $38                                      ; $4773: $FF
    ld   bc, $01FF                                ; $4774: $01 $FF $01
    rst  $38                                      ; $4777: $FF
    inc  bc                                       ; $4778: $03
    cp   $03                                      ; $4779: $FE $03
    cp   $03                                      ; $477B: $FE $03
    cp   $03                                      ; $477D: $FE $03
    cp   $8F                                      ; $477F: $FE $8F
    ld   a, h                                     ; $4781: $7C
    rst  $38                                      ; $4782: $FF
    jr   nc, jr_017_4804                          ; $4783: $30 $7F

    ret  nz                                       ; $4785: $C0

    rst  $38                                      ; $4786: $FF
    add  b                                        ; $4787: $80
    rst  $38                                      ; $4788: $FF
    ld   b, b                                     ; $4789: $40
    rst  $38                                      ; $478A: $FF
    and  b                                        ; $478B: $A0
    rst  $38                                      ; $478C: $FF
    ret  nz                                       ; $478D: $C0

    ld   a, a                                     ; $478E: $7F
    ldh  [$FFFC], a                               ; $478F: $E0 $FC
    adc  h                                        ; $4791: $8C
    ldh  a, [$FFF0]                               ; $4792: $F0 $F0
    ret  nz                                       ; $4794: $C0

    ld   b, b                                     ; $4795: $40
    add  b                                        ; $4796: $80
    add  b                                        ; $4797: $80
    ld   b, b                                     ; $4798: $40
    ld   b, b                                     ; $4799: $40
    and  b                                        ; $479A: $A0
    and  b                                        ; $479B: $A0
    ret  nz                                       ; $479C: $C0

    ret  nz                                       ; $479D: $C0

    ldh  [$FF60], a                               ; $479E: $E0 $60
    rst  $38                                      ; $47A0: $FF
    add  b                                        ; $47A1: $80
    ccf                                           ; $47A2: $3F
    ldh  [rIF], a                                 ; $47A3: $E0 $0F
    DB   $FC                                      ; $47A5: $FC
    ld   bc, $00FF                                ; $47A6: $01 $FF $00
    rst  $38                                      ; $47A9: $FF
    rst  $38                                      ; $47AA: $FF
    rst  $38                                      ; $47AB: $FF
    rst  $38                                      ; $47AC: $FF
    rst  $38                                      ; $47AD: $FF
    rst  $38                                      ; $47AE: $FF
    nop                                           ; $47AF: $00
    add  b                                        ; $47B0: $80
    add  b                                        ; $47B1: $80
    ldh  [rNR41], a                               ; $47B2: $E0 $20
    DB   $FC                                      ; $47B4: $FC
    inc  c                                        ; $47B5: $0C
    rst  $38                                      ; $47B6: $FF
    ld   bc, $00FF                                ; $47B7: $01 $FF $00
    nop                                           ; $47BA: $00
    rst  $38                                      ; $47BB: $FF
    nop                                           ; $47BC: $00
    rst  $38                                      ; $47BD: $FF
    rst  $38                                      ; $47BE: $FF
    rst  $38                                      ; $47BF: $FF
    nop                                           ; $47C0: $00
    nop                                           ; $47C1: $00
    nop                                           ; $47C2: $00
    ld   [$C03C], sp                              ; $47C3: $08 $3C $C0
    ld   [bc], a                                  ; $47C6: $02
    ld   a, h                                     ; $47C7: $7C
    nop                                           ; $47C8: $00
    inc  bc                                       ; $47C9: $03
    nop                                           ; $47CA: $00
    nop                                           ; $47CB: $00
    nop                                           ; $47CC: $00
    nop                                           ; $47CD: $00
    nop                                           ; $47CE: $00
    nop                                           ; $47CF: $00
    rst  $38                                      ; $47D0: $FF
    rst  $38                                      ; $47D1: $FF
    rst  $38                                      ; $47D2: $FF
    rst  $38                                      ; $47D3: $FF
    rst  $38                                      ; $47D4: $FF
    rst  $38                                      ; $47D5: $FF
    ld   a, a                                     ; $47D6: $7F
    rst  $38                                      ; $47D7: $FF
    inc  bc                                       ; $47D8: $03
    rst  $38                                      ; $47D9: $FF
    nop                                           ; $47DA: $00
    rst  $38                                      ; $47DB: $FF
    nop                                           ; $47DC: $00
    rst  $38                                      ; $47DD: $FF
    nop                                           ; $47DE: $00
    rst  $38                                      ; $47DF: $FF
    nop                                           ; $47E0: $00
    nop                                           ; $47E1: $00
    nop                                           ; $47E2: $00
    nop                                           ; $47E3: $00
    nop                                           ; $47E4: $00
    nop                                           ; $47E5: $00
    nop                                           ; $47E6: $00
    nop                                           ; $47E7: $00
    add  b                                        ; $47E8: $80
    nop                                           ; $47E9: $00
    ld   [$00F0], sp                              ; $47EA: $08 $F0 $00
    rra                                           ; $47ED: $1F
    nop                                           ; $47EE: $00
    nop                                           ; $47EF: $00
    rst  $38                                      ; $47F0: $FF
    add  c                                        ; $47F1: $81
    rst  $38                                      ; $47F2: $FF
    rst  $38                                      ; $47F3: $FF
    rst  $38                                      ; $47F4: $FF
    rst  $38                                      ; $47F5: $FF
    rst  $38                                      ; $47F6: $FF
    rst  $38                                      ; $47F7: $FF
    rst  $38                                      ; $47F8: $FF
    rst  $38                                      ; $47F9: $FF
    rst  $38                                      ; $47FA: $FF
    rst  $38                                      ; $47FB: $FF
    rra                                           ; $47FC: $1F
    rst  $38                                      ; $47FD: $FF
    nop                                           ; $47FE: $00
    rst  $38                                      ; $47FF: $FF
    nop                                           ; $4800: $00
    nop                                           ; $4801: $00
    nop                                           ; $4802: $00
    nop                                           ; $4803: $00

jr_017_4804:
    nop                                           ; $4804: $00
    nop                                           ; $4805: $00
    nop                                           ; $4806: $00
    nop                                           ; $4807: $00
    ld   [$2700], sp                              ; $4808: $08 $00 $27
    jr   jr_017_480D                              ; $480B: $18 $00

jr_017_480D:
    DB   $E3                                      ; $480D: $E3
    nop                                           ; $480E: $00
    nop                                           ; $480F: $00
    rst  $38                                      ; $4810: $FF
    rst  $38                                      ; $4811: $FF
    rst  $38                                      ; $4812: $FF
    rst  $38                                      ; $4813: $FF
    rst  $38                                      ; $4814: $FF
    rst  $38                                      ; $4815: $FF
    rst  $38                                      ; $4816: $FF
    rst  $38                                      ; $4817: $FF
    rst  $38                                      ; $4818: $FF
    rst  $38                                      ; $4819: $FF
    rst  $38                                      ; $481A: $FF
    rst  $38                                      ; $481B: $FF
    DB   $E3                                      ; $481C: $E3
    rst  $38                                      ; $481D: $FF
    nop                                           ; $481E: $00
    rst  $38                                      ; $481F: $FF
    ld   bc, $0001                                ; $4820: $01 $01 $00
    nop                                           ; $4823: $00
    ld   bc, $0101                                ; $4824: $01 $01 $01
    ld   bc, $0312                                ; $4827: $01 $12 $03
    and  $1B                                      ; $482A: $E6 $1B
    ld   [bc], a                                  ; $482C: $02
    rst  $00                                      ; $482D: $C7
    ld   [bc], a                                  ; $482E: $02
    inc  bc                                       ; $482F: $03
    rst  $38                                      ; $4830: $FF
    cp   $FF                                      ; $4831: $FE $FF
    rst  $38                                      ; $4833: $FF
    rst  $38                                      ; $4834: $FF
    cp   $FF                                      ; $4835: $FE $FF
    cp   $FF                                      ; $4837: $FE $FF
    DB   $FC                                      ; $4839: $FC
    rst  $38                                      ; $483A: $FF
    DB   $FC                                      ; $483B: $FC
    rst  $00                                      ; $483C: $C7
    DB   $FC                                      ; $483D: $FC
    inc  bc                                       ; $483E: $03
    DB   $FC                                      ; $483F: $FC
    rst  $38                                      ; $4840: $FF
    nop                                           ; $4841: $00
    rst  $38                                      ; $4842: $FF
    nop                                           ; $4843: $00
    rst  $38                                      ; $4844: $FF
    nop                                           ; $4845: $00
    rst  $38                                      ; $4846: $FF
    ld   bc, $00FF                                ; $4847: $01 $FF $00
    rst  $38                                      ; $484A: $FF
    nop                                           ; $484B: $00
    rst  $38                                      ; $484C: $FF
    ld   bc, $03FE                                ; $484D: $01 $FE $03
    nop                                           ; $4850: $00
    nop                                           ; $4851: $00
    nop                                           ; $4852: $00
    nop                                           ; $4853: $00
    nop                                           ; $4854: $00
    nop                                           ; $4855: $00
    ld   bc, $0001                                ; $4856: $01 $01 $00
    nop                                           ; $4859: $00
    nop                                           ; $485A: $00
    nop                                           ; $485B: $00
    ld   bc, $0301                                ; $485C: $01 $01 $03
    ld   [bc], a                                  ; $485F: $02
    ld   a, a                                     ; $4860: $7F
    rst  $38                                      ; $4861: $FF
    rst  $38                                      ; $4862: $FF
    rst  $38                                      ; $4863: $FF
    cp   a                                        ; $4864: $BF
    ld   a, a                                     ; $4865: $7F
    cp   a                                        ; $4866: $BF
    ld   a, a                                     ; $4867: $7F
    cp   a                                        ; $4868: $BF
    rst  $38                                      ; $4869: $FF
    rst  $38                                      ; $486A: $FF
    rst  $38                                      ; $486B: $FF
    ld   a, a                                     ; $486C: $7F
    rst  $38                                      ; $486D: $FF
    rst  $38                                      ; $486E: $FF
    rst  $38                                      ; $486F: $FF
    ret  nz                                       ; $4870: $C0

    nop                                           ; $4871: $00
    ret  nz                                       ; $4872: $C0

    add  b                                        ; $4873: $80
    ld   h, b                                     ; $4874: $60
    nop                                           ; $4875: $00
    ld   h, b                                     ; $4876: $60
    nop                                           ; $4877: $00
    ldh  [$FF80], a                               ; $4878: $E0 $80
    ret  nz                                       ; $487A: $C0

    add  b                                        ; $487B: $80
    ret  nz                                       ; $487C: $C0

    nop                                           ; $487D: $00
    add  b                                        ; $487E: $80
    nop                                           ; $487F: $00
    nop                                           ; $4880: $00
    nop                                           ; $4881: $00
    nop                                           ; $4882: $00
    nop                                           ; $4883: $00
    nop                                           ; $4884: $00
    nop                                           ; $4885: $00
    nop                                           ; $4886: $00
    nop                                           ; $4887: $00
    nop                                           ; $4888: $00
    ld   bc, $0301                                ; $4889: $01 $01 $03
    inc  bc                                       ; $488C: $03
    dec  b                                        ; $488D: $05
    rlca                                          ; $488E: $07
    ld   b, $01                                   ; $488F: $06 $01
    rst  $38                                      ; $4891: $FF
    ld   bc, $00FF                                ; $4892: $01 $FF $00
    rst  $38                                      ; $4895: $FF
    ld   bc, $03FF                                ; $4896: $01 $FF $03
    cp   $07                                      ; $4899: $FE $07
    DB   $FD                                      ; $489B: $FD
    dec  c                                        ; $489C: $0D
    ld   sp, hl                                   ; $489D: $F9
    ld   c, $FE                                   ; $489E: $0E $FE
    ld   a, a                                     ; $48A0: $7F
    ret  nz                                       ; $48A1: $C0

    cp   a                                        ; $48A2: $BF
    ret  nz                                       ; $48A3: $C0

    rst  $38                                      ; $48A4: $FF
    jr   nz, @+$01                                ; $48A5: $20 $FF

    nop                                           ; $48A7: $00
    rst  $38                                      ; $48A8: $FF
    ret  nz                                       ; $48A9: $C0

    rst  $38                                      ; $48AA: $FF
    nop                                           ; $48AB: $00
    rst  $38                                      ; $48AC: $FF
    nop                                           ; $48AD: $00
    rst  $38                                      ; $48AE: $FF
    nop                                           ; $48AF: $00
    ret  nz                                       ; $48B0: $C0

    ld   b, b                                     ; $48B1: $40
    ld   b, b                                     ; $48B2: $40
    add  b                                        ; $48B3: $80
    ldh  [$FFE0], a                               ; $48B4: $E0 $E0
    add  b                                        ; $48B6: $80
    add  b                                        ; $48B7: $80
    ret  nz                                       ; $48B8: $C0

    ret  nz                                       ; $48B9: $C0

    nop                                           ; $48BA: $00
    nop                                           ; $48BB: $00
    nop                                           ; $48BC: $00
    nop                                           ; $48BD: $00
    nop                                           ; $48BE: $00
    nop                                           ; $48BF: $00
    rrca                                          ; $48C0: $0F
    ld   hl, sp+$1F                               ; $48C1: $F8 $1F
    ldh  a, [$FF3F]                               ; $48C3: $F0 $3F
    ldh  [$FF7F], a                               ; $48C5: $E0 $7F
    ret  nz                                       ; $48C7: $C0

    rst  $38                                      ; $48C8: $FF
    add  b                                        ; $48C9: $80
    rst  $38                                      ; $48CA: $FF
    ld   b, b                                     ; $48CB: $40
    rst  $38                                      ; $48CC: $FF
    add  b                                        ; $48CD: $80
    rst  $38                                      ; $48CE: $FF
    ld   b, b                                     ; $48CF: $40
    ld   hl, sp-$18                               ; $48D0: $F8 $E8
    ldh  a, [$FFD0]                               ; $48D2: $F0 $D0
    ldh  [$FFA0], a                               ; $48D4: $E0 $A0
    ret  nz                                       ; $48D6: $C0

    ld   b, b                                     ; $48D7: $40
    add  b                                        ; $48D8: $80
    add  b                                        ; $48D9: $80
    ld   b, b                                     ; $48DA: $40
    ld   b, b                                     ; $48DB: $40
    add  b                                        ; $48DC: $80
    add  b                                        ; $48DD: $80
    ld   b, b                                     ; $48DE: $40
    ld   b, b                                     ; $48DF: $40
    rst  $38                                      ; $48E0: $FF
    rst  $38                                      ; $48E1: $FF
    ld   a, a                                     ; $48E2: $7F
    rst  $38                                      ; $48E3: $FF
    ccf                                           ; $48E4: $3F
    rst  $38                                      ; $48E5: $FF
    and  c                                        ; $48E6: $A1
    cp   $91                                      ; $48E7: $FE $91
    ldh  a, [$FFD0]                               ; $48E9: $F0 $D0
    ld   [hl], b                                  ; $48EB: $70
    ret  nc                                       ; $48EC: $D0

    ldh  a, [$FFD0]                               ; $48ED: $F0 $D0
    ld   [hl], b                                  ; $48EF: $70
    add  b                                        ; $48F0: $80
    nop                                           ; $48F1: $00
    ret  nz                                       ; $48F2: $C0

    nop                                           ; $48F3: $00
    ldh  [rP1], a                                 ; $48F4: $E0 $00
    rst  $38                                      ; $48F6: $FF
    sbc  a                                        ; $48F7: $9F
    rst  $38                                      ; $48F8: $FF
    add  c                                        ; $48F9: $81
    ld   a, a                                     ; $48FA: $7F
    ld   b, b                                     ; $48FB: $40
    rst  $38                                      ; $48FC: $FF
    ret  nz                                       ; $48FD: $C0

    ld   a, a                                     ; $48FE: $7F
    ld   b, b                                     ; $48FF: $40
    rst  $38                                      ; $4900: $FF
    rst  $38                                      ; $4901: $FF
    rst  $38                                      ; $4902: $FF
    rst  $38                                      ; $4903: $FF
    rst  $38                                      ; $4904: $FF
    rst  $38                                      ; $4905: $FF
    rst  $38                                      ; $4906: $FF
    rst  $38                                      ; $4907: $FF
    rra                                           ; $4908: $1F
    rst  $38                                      ; $4909: $FF
    rlca                                          ; $490A: $07
    rra                                           ; $490B: $1F
    ld   bc, $0007                                ; $490C: $01 $07 $00
    ld   bc, $0000                                ; $490F: $01 $00 $00
    nop                                           ; $4912: $00
    nop                                           ; $4913: $00
    nop                                           ; $4914: $00
    nop                                           ; $4915: $00
    nop                                           ; $4916: $00
    nop                                           ; $4917: $00
    ldh  [$FFE0], a                               ; $4918: $E0 $E0
    ld   hl, sp+$38                               ; $491A: $F8 $38
    cp   $0E                                      ; $491C: $FE $0E
    rst  $38                                      ; $491E: $FF
    inc  bc                                       ; $491F: $03
    rlca                                          ; $4920: $07
    inc  c                                        ; $4921: $0C
    rlca                                          ; $4922: $07
    inc  c                                        ; $4923: $0C
    rlca                                          ; $4924: $07
    inc  c                                        ; $4925: $0C
    rlca                                          ; $4926: $07
    jr   @+$09                                    ; $4927: $18 $07

    inc  e                                        ; $4929: $1C
    rlca                                          ; $492A: $07
    jr   jr_017_4934                              ; $492B: $18 $07

    jr   jr_017_4936                              ; $492D: $18 $07

    jr   jr_017_494D                              ; $492F: $18 $1C

    DB   $FC                                      ; $4931: $FC
    inc  e                                        ; $4932: $1C
    DB   $F4                                      ; $4933: $F4

jr_017_4934:
    inc  e                                        ; $4934: $1C
    DB   $F4                                      ; $4935: $F4

jr_017_4936:
    jr   c, @-$0E                                 ; $4936: $38 $F0

    inc  a                                        ; $4938: $3C
    DB   $F4                                      ; $4939: $F4
    jr   c, @-$0E                                 ; $493A: $38 $F0

    jr   c, @-$0E                                 ; $493C: $38 $F0

    jr   c, @-$0E                                 ; $493E: $38 $F0

    ret  nc                                       ; $4940: $D0

    ld   [hl], b                                  ; $4941: $70
    ret  nc                                       ; $4942: $D0

    ld   [hl], b                                  ; $4943: $70
    ret  nc                                       ; $4944: $D0

    ldh  a, [$FF90]                               ; $4945: $F0 $90
    ld   [hl], b                                  ; $4947: $70
    and  b                                        ; $4948: $A0
    ldh  [rNR41], a                               ; $4949: $E0 $20
    ldh  [rLCDC], a                               ; $494B: $E0 $40

jr_017_494D:
    ret  nz                                       ; $494D: $C0

    add  b                                        ; $494E: $80
    add  b                                        ; $494F: $80
    ld   a, a                                     ; $4950: $7F
    ld   b, b                                     ; $4951: $40
    ld   a, a                                     ; $4952: $7F
    ld   b, b                                     ; $4953: $40
    rst  $38                                      ; $4954: $FF
    ret  nz                                       ; $4955: $C0

    ld   a, a                                     ; $4956: $7F
    nop                                           ; $4957: $00
    rst  $38                                      ; $4958: $FF
    add  b                                        ; $4959: $80
    rst  $38                                      ; $495A: $FF
    nop                                           ; $495B: $00
    rst  $38                                      ; $495C: $FF
    nop                                           ; $495D: $00
    rst  $38                                      ; $495E: $FF
    nop                                           ; $495F: $00
    nop                                           ; $4960: $00
    nop                                           ; $4961: $00
    nop                                           ; $4962: $00
    nop                                           ; $4963: $00
    nop                                           ; $4964: $00
    nop                                           ; $4965: $00
    nop                                           ; $4966: $00
    nop                                           ; $4967: $00
    nop                                           ; $4968: $00
    nop                                           ; $4969: $00
    nop                                           ; $496A: $00
    nop                                           ; $496B: $00
    nop                                           ; $496C: $00
    nop                                           ; $496D: $00
    nop                                           ; $496E: $00
    nop                                           ; $496F: $00
    rst  $38                                      ; $4970: $FF
    nop                                           ; $4971: $00
    rst  $38                                      ; $4972: $FF
    nop                                           ; $4973: $00
    rst  $38                                      ; $4974: $FF
    nop                                           ; $4975: $00
    rst  $38                                      ; $4976: $FF
    nop                                           ; $4977: $00
    rst  $38                                      ; $4978: $FF
    nop                                           ; $4979: $00
    rst  $38                                      ; $497A: $FF
    nop                                           ; $497B: $00
    rst  $38                                      ; $497C: $FF
    nop                                           ; $497D: $00
    rst  $38                                      ; $497E: $FF
    nop                                           ; $497F: $00
    rlca                                          ; $4980: $07
    ld   [$0C03], sp                              ; $4981: $08 $03 $0C
    inc  bc                                       ; $4984: $03
    inc  c                                        ; $4985: $0C
    ld   bc, $0006                                ; $4986: $01 $06 $00
    rlca                                          ; $4989: $07
    nop                                           ; $498A: $00
    inc  bc                                       ; $498B: $03
    nop                                           ; $498C: $00
    ld   bc, $0000                                ; $498D: $01 $00 $00
    jr   @-$0E                                    ; $4990: $18 $F0

    inc  e                                        ; $4992: $1C
    ldh  a, [rNR32]                               ; $4993: $F0 $1C
    ld   hl, sp+$0E                               ; $4995: $F8 $0E
    ld   hl, sp+$0F                               ; $4997: $F8 $0F
    DB   $FC                                      ; $4999: $FC
    rlca                                          ; $499A: $07
    DB   $FC                                      ; $499B: $FC
    inc  bc                                       ; $499C: $03
    cp   $01                                      ; $499D: $FE $01
    rst  $38                                      ; $499F: $FF
    rst  $38                                      ; $49A0: $FF
    nop                                           ; $49A1: $00
    rst  $38                                      ; $49A2: $FF
    nop                                           ; $49A3: $00
    rst  $38                                      ; $49A4: $FF
    nop                                           ; $49A5: $00
    rst  $38                                      ; $49A6: $FF
    nop                                           ; $49A7: $00
    rst  $38                                      ; $49A8: $FF
    nop                                           ; $49A9: $00
    ld   a, a                                     ; $49AA: $7F
    add  b                                        ; $49AB: $80
    rra                                           ; $49AC: $1F
    ldh  [$FF1F], a                               ; $49AD: $E0 $1F
    ldh  [rP1], a                                 ; $49AF: $E0 $00
    nop                                           ; $49B1: $00
    nop                                           ; $49B2: $00
    nop                                           ; $49B3: $00
    nop                                           ; $49B4: $00
    nop                                           ; $49B5: $00
    nop                                           ; $49B6: $00
    nop                                           ; $49B7: $00
    nop                                           ; $49B8: $00
    nop                                           ; $49B9: $00
    add  b                                        ; $49BA: $80
    nop                                           ; $49BB: $00
    ldh  [rP1], a                                 ; $49BC: $E0 $00
    ldh  [rP1], a                                 ; $49BE: $E0 $00
    ld   hl, sp+$07                               ; $49C0: $F8 $07
    cp   $01                                      ; $49C2: $FE $01
    rst  $38                                      ; $49C4: $FF
    nop                                           ; $49C5: $00
    rst  $38                                      ; $49C6: $FF
    nop                                           ; $49C7: $00
    rst  $38                                      ; $49C8: $FF
    nop                                           ; $49C9: $00
    rst  $38                                      ; $49CA: $FF
    nop                                           ; $49CB: $00
    rst  $38                                      ; $49CC: $FF
    nop                                           ; $49CD: $00
    rst  $38                                      ; $49CE: $FF
    nop                                           ; $49CF: $00
    rlca                                          ; $49D0: $07
    nop                                           ; $49D1: $00
    ld   bc, $0000                                ; $49D2: $01 $00 $00
    nop                                           ; $49D5: $00
    nop                                           ; $49D6: $00
    nop                                           ; $49D7: $00
    nop                                           ; $49D8: $00
    nop                                           ; $49D9: $00
    nop                                           ; $49DA: $00
    nop                                           ; $49DB: $00
    nop                                           ; $49DC: $00
    nop                                           ; $49DD: $00
    nop                                           ; $49DE: $00
    nop                                           ; $49DF: $00
    nop                                           ; $49E0: $00
    nop                                           ; $49E1: $00
    nop                                           ; $49E2: $00
    nop                                           ; $49E3: $00
    nop                                           ; $49E4: $00
    nop                                           ; $49E5: $00
    nop                                           ; $49E6: $00
    nop                                           ; $49E7: $00
    add  c                                        ; $49E8: $81
    nop                                           ; $49E9: $00
    rst  $20                                      ; $49EA: $E7
    nop                                           ; $49EB: $00
    rst  $38                                      ; $49EC: $FF
    nop                                           ; $49ED: $00
    rst  $38                                      ; $49EE: $FF
    nop                                           ; $49EF: $00
    nop                                           ; $49F0: $00
    rst  $38                                      ; $49F1: $FF
    nop                                           ; $49F2: $00
    rst  $38                                      ; $49F3: $FF
    nop                                           ; $49F4: $00
    rst  $38                                      ; $49F5: $FF
    nop                                           ; $49F6: $00
    rst  $38                                      ; $49F7: $FF
    add  c                                        ; $49F8: $81
    ld   a, [hl]                                  ; $49F9: $7E
    rst  $20                                      ; $49FA: $E7
    jr   @+$01                                    ; $49FB: $18 $FF

    nop                                           ; $49FD: $00
    rst  $38                                      ; $49FE: $FF
    nop                                           ; $49FF: $00
    nop                                           ; $4A00: $00
    nop                                           ; $4A01: $00
    nop                                           ; $4A02: $00
    nop                                           ; $4A03: $00
    nop                                           ; $4A04: $00
    nop                                           ; $4A05: $00
    rra                                           ; $4A06: $1F
    nop                                           ; $4A07: $00
    rst  $38                                      ; $4A08: $FF
    nop                                           ; $4A09: $00
    rst  $38                                      ; $4A0A: $FF
    nop                                           ; $4A0B: $00
    rst  $38                                      ; $4A0C: $FF
    nop                                           ; $4A0D: $00
    rst  $38                                      ; $4A0E: $FF
    nop                                           ; $4A0F: $00
    nop                                           ; $4A10: $00
    rst  $38                                      ; $4A11: $FF
    nop                                           ; $4A12: $00
    rst  $38                                      ; $4A13: $FF
    nop                                           ; $4A14: $00
    rst  $38                                      ; $4A15: $FF
    rra                                           ; $4A16: $1F
    ldh  [rIE], a                                 ; $4A17: $E0 $FF
    nop                                           ; $4A19: $00
    rst  $38                                      ; $4A1A: $FF
    nop                                           ; $4A1B: $00
    rst  $38                                      ; $4A1C: $FF
    nop                                           ; $4A1D: $00
    rst  $38                                      ; $4A1E: $FF
    nop                                           ; $4A1F: $00
    nop                                           ; $4A20: $00
    nop                                           ; $4A21: $00
    nop                                           ; $4A22: $00
    nop                                           ; $4A23: $00
    nop                                           ; $4A24: $00
    nop                                           ; $4A25: $00
    ldh  a, [rP1]                                 ; $4A26: $F0 $00
    rst  $38                                      ; $4A28: $FF
    nop                                           ; $4A29: $00
    rst  $38                                      ; $4A2A: $FF
    nop                                           ; $4A2B: $00
    rst  $38                                      ; $4A2C: $FF
    nop                                           ; $4A2D: $00
    rst  $38                                      ; $4A2E: $FF
    nop                                           ; $4A2F: $00
    nop                                           ; $4A30: $00
    rst  $38                                      ; $4A31: $FF
    nop                                           ; $4A32: $00
    rst  $38                                      ; $4A33: $FF
    nop                                           ; $4A34: $00

jr_017_4A35:
    rst  $38                                      ; $4A35: $FF
    ldh  a, [rIF]                                 ; $4A36: $F0 $0F
    rst  $38                                      ; $4A38: $FF
    nop                                           ; $4A39: $00
    rst  $38                                      ; $4A3A: $FF
    nop                                           ; $4A3B: $00
    rst  $38                                      ; $4A3C: $FF
    nop                                           ; $4A3D: $00
    rst  $38                                      ; $4A3E: $FF
    nop                                           ; $4A3F: $00
    nop                                           ; $4A40: $00
    ld   bc, $0301                                ; $4A41: $01 $01 $03
    inc  bc                                       ; $4A44: $03
    ld   [bc], a                                  ; $4A45: $02
    inc  bc                                       ; $4A46: $03
    rlca                                          ; $4A47: $07
    inc  bc                                       ; $4A48: $03
    ld   b, $C3                                   ; $4A49: $06 $C3
    inc  b                                        ; $4A4B: $04
    di                                            ; $4A4C: $F3
    ld   b, $F3                                   ; $4A4D: $06 $F3
    inc  b                                        ; $4A4F: $04
    inc  bc                                       ; $4A50: $03
    cp   $07                                      ; $4A51: $FE $07
    DB   $FD                                      ; $4A53: $FD
    ld   b, $FE                                   ; $4A54: $06 $FE
    rrca                                          ; $4A56: $0F
    ei                                            ; $4A57: $FB
    ld   c, $FA                                   ; $4A58: $0E $FA
    call z, $FE38                                 ; $4A5A: $CC $38 $FE
    ld   a, [bc]                                  ; $4A5D: $0A
    DB   $FC                                      ; $4A5E: $FC
    ld   [$70D0], sp                              ; $4A5F: $08 $D0 $70
    ret  nc                                       ; $4A62: $D0

    jr   nc, jr_017_4A35                          ; $4A63: $30 $D0

    ldh  a, [$FF90]                               ; $4A65: $F0 $90
    ld   [hl], b                                  ; $4A67: $70
    and  b                                        ; $4A68: $A0
    ldh  [rNR41], a                               ; $4A69: $E0 $20
    ldh  [rLCDC], a                               ; $4A6B: $E0 $40
    ret  nz                                       ; $4A6D: $C0

    add  b                                        ; $4A6E: $80
    add  b                                        ; $4A6F: $80
    ld   a, a                                     ; $4A70: $7F
    ld   b, b                                     ; $4A71: $40
    ccf                                           ; $4A72: $3F
    nop                                           ; $4A73: $00
    rst  $38                                      ; $4A74: $FF
    rst  $08                                      ; $4A75: $CF
    ld   a, a                                     ; $4A76: $7F
    rrca                                          ; $4A77: $0F
    rst  $38                                      ; $4A78: $FF
    sbc  a                                        ; $4A79: $9F
    rst  $38                                      ; $4A7A: $FF
    rra                                           ; $4A7B: $1F
    rst  $38                                      ; $4A7C: $FF
    ccf                                           ; $4A7D: $3F
    rst  $38                                      ; $4A7E: $FF
    ld   a, a                                     ; $4A7F: $7F
    nop                                           ; $4A80: $00
    nop                                           ; $4A81: $00
    nop                                           ; $4A82: $00
    nop                                           ; $4A83: $00
    nop                                           ; $4A84: $00
    nop                                           ; $4A85: $00
    nop                                           ; $4A86: $00
    nop                                           ; $4A87: $00
    nop                                           ; $4A88: $00
    nop                                           ; $4A89: $00
    nop                                           ; $4A8A: $00
    nop                                           ; $4A8B: $00
    nop                                           ; $4A8C: $00
    nop                                           ; $4A8D: $00
    nop                                           ; $4A8E: $00
    nop                                           ; $4A8F: $00
    rst  $38                                      ; $4A90: $FF
    nop                                           ; $4A91: $00
    rst  $38                                      ; $4A92: $FF
    nop                                           ; $4A93: $00
    rst  $38                                      ; $4A94: $FF
    nop                                           ; $4A95: $00
    rst  $38                                      ; $4A96: $FF
    ldh  [rIE], a                                 ; $4A97: $E0 $FF
    ld   hl, sp-$01                               ; $4A99: $F8 $FF
    DB   $FC                                      ; $4A9B: $FC
    rst  $38                                      ; $4A9C: $FF
    cp   $FF                                      ; $4A9D: $FE $FF
    rst  $38                                      ; $4A9F: $FF
    rst  $38                                      ; $4AA0: $FF
    nop                                           ; $4AA1: $00
    rst  $38                                      ; $4AA2: $FF
    nop                                           ; $4AA3: $00
    rst  $38                                      ; $4AA4: $FF
    nop                                           ; $4AA5: $00
    rst  $38                                      ; $4AA6: $FF
    nop                                           ; $4AA7: $00
    rst  $38                                      ; $4AA8: $FF
    nop                                           ; $4AA9: $00
    rst  $38                                      ; $4AAA: $FF
    nop                                           ; $4AAB: $00
    ccf                                           ; $4AAC: $3F
    ret  nz                                       ; $4AAD: $C0

    rrca                                          ; $4AAE: $0F
    ldh  a, [rIE]                                 ; $4AAF: $F0 $FF
    nop                                           ; $4AB1: $00
    rst  $38                                      ; $4AB2: $FF
    nop                                           ; $4AB3: $00
    rst  $38                                      ; $4AB4: $FF
    nop                                           ; $4AB5: $00
    rst  $38                                      ; $4AB6: $FF
    nop                                           ; $4AB7: $00
    rst  $38                                      ; $4AB8: $FF
    nop                                           ; $4AB9: $00
    rst  $38                                      ; $4ABA: $FF
    nop                                           ; $4ABB: $00
    ccf                                           ; $4ABC: $3F
    nop                                           ; $4ABD: $00
    rrca                                          ; $4ABE: $0F
    nop                                           ; $4ABF: $00
    ei                                            ; $4AC0: $FB
    ld   c, $FD                                   ; $4AC1: $0E $FD
    ld   b, $FD                                   ; $4AC3: $06 $FD
    rlca                                          ; $4AC5: $07
    cp   $03                                      ; $4AC6: $FE $03
    rst  $38                                      ; $4AC8: $FF
    ld   bc, $01FF                                ; $4AC9: $01 $FF $01
    cp   $03                                      ; $4ACC: $FE $03
    cp   $03                                      ; $4ACE: $FE $03
    cp   $02                                      ; $4AD0: $FE $02
    cp   $00                                      ; $4AD2: $FE $00
    rst  $38                                      ; $4AD4: $FF
    ld   bc, $00FF                                ; $4AD5: $01 $FF $00
    rst  $38                                      ; $4AD8: $FF
    nop                                           ; $4AD9: $00
    rst  $38                                      ; $4ADA: $FF
    nop                                           ; $4ADB: $00
    rst  $38                                      ; $4ADC: $FF
    nop                                           ; $4ADD: $00
    rst  $38                                      ; $4ADE: $FF
    nop                                           ; $4ADF: $00
    inc  bc                                       ; $4AE0: $03
    DB   $FC                                      ; $4AE1: $FC
    pop  bc                                       ; $4AE2: $C1
    cp   $F0                                      ; $4AE3: $FE $F0
    rst  $38                                      ; $4AE5: $FF
    DB   $FC                                      ; $4AE6: $FC
    rst  $38                                      ; $4AE7: $FF
    rst  $38                                      ; $4AE8: $FF
    rst  $38                                      ; $4AE9: $FF
    rst  $38                                      ; $4AEA: $FF
    rst  $38                                      ; $4AEB: $FF
    rst  $38                                      ; $4AEC: $FF
    rst  $38                                      ; $4AED: $FF
    rst  $38                                      ; $4AEE: $FF
    rst  $38                                      ; $4AEF: $FF
    inc  bc                                       ; $4AF0: $03
    nop                                           ; $4AF1: $00
    ld   bc, $0000                                ; $4AF2: $01 $00 $00
    nop                                           ; $4AF5: $00
    nop                                           ; $4AF6: $00
    nop                                           ; $4AF7: $00
    nop                                           ; $4AF8: $00
    nop                                           ; $4AF9: $00
    nop                                           ; $4AFA: $00
    nop                                           ; $4AFB: $00
    nop                                           ; $4AFC: $00
    nop                                           ; $4AFD: $00
    nop                                           ; $4AFE: $00
    nop                                           ; $4AFF: $00
    rst  $38                                      ; $4B00: $FF
    nop                                           ; $4B01: $00
    rst  $38                                      ; $4B02: $FF
    nop                                           ; $4B03: $00
    rst  $38                                      ; $4B04: $FF
    nop                                           ; $4B05: $00
    ld   a, a                                     ; $4B06: $7F
    add  b                                        ; $4B07: $80
    ccf                                           ; $4B08: $3F
    ret  nz                                       ; $4B09: $C0

    sbc  a                                        ; $4B0A: $9F
    ldh  [$FFDF], a                               ; $4B0B: $E0 $DF
    ldh  a, [$FFEE]                               ; $4B0D: $F0 $EE
    pop  af                                       ; $4B0F: $F1
    rst  $38                                      ; $4B10: $FF
    nop                                           ; $4B11: $00
    rst  $38                                      ; $4B12: $FF
    nop                                           ; $4B13: $00
    rst  $38                                      ; $4B14: $FF
    nop                                           ; $4B15: $00
    ld   a, a                                     ; $4B16: $7F
    nop                                           ; $4B17: $00
    ccf                                           ; $4B18: $3F
    nop                                           ; $4B19: $00
    rra                                           ; $4B1A: $1F
    nop                                           ; $4B1B: $00
    rrca                                          ; $4B1C: $0F
    nop                                           ; $4B1D: $00
    rrca                                          ; $4B1E: $0F
    ld   bc, $00FF                                ; $4B1F: $01 $FF $00
    rst  $38                                      ; $4B22: $FF
    nop                                           ; $4B23: $00
    rst  $38                                      ; $4B24: $FF
    nop                                           ; $4B25: $00
    rst  $38                                      ; $4B26: $FF
    nop                                           ; $4B27: $00
    rst  $38                                      ; $4B28: $FF
    nop                                           ; $4B29: $00
    rst  $38                                      ; $4B2A: $FF
    nop                                           ; $4B2B: $00
    add  b                                        ; $4B2C: $80
    ld   a, a                                     ; $4B2D: $7F
    ld   a, a                                     ; $4B2E: $7F
    add  b                                        ; $4B2F: $80
    rst  $38                                      ; $4B30: $FF
    nop                                           ; $4B31: $00
    rst  $38                                      ; $4B32: $FF
    nop                                           ; $4B33: $00
    rst  $38                                      ; $4B34: $FF
    nop                                           ; $4B35: $00
    rst  $38                                      ; $4B36: $FF
    nop                                           ; $4B37: $00
    rst  $38                                      ; $4B38: $FF
    nop                                           ; $4B39: $00
    rst  $38                                      ; $4B3A: $FF
    nop                                           ; $4B3B: $00
    rst  $38                                      ; $4B3C: $FF
    ld   a, a                                     ; $4B3D: $7F
    rst  $38                                      ; $4B3E: $FF
    rst  $38                                      ; $4B3F: $FF
    DB   $FD                                      ; $4B40: $FD
    ld   b, $FD                                   ; $4B41: $06 $FD
    rlca                                          ; $4B43: $07
    DB   $FD                                      ; $4B44: $FD
    rlca                                          ; $4B45: $07
    DB   $FD                                      ; $4B46: $FD
    rlca                                          ; $4B47: $07
    DB   $FC                                      ; $4B48: $FC
    rlca                                          ; $4B49: $07
    cp   $03                                      ; $4B4A: $FE $03
    ld   [bc], a                                  ; $4B4C: $02
    rst  $38                                      ; $4B4D: $FF
    rst  $38                                      ; $4B4E: $FF
    ld   bc, $00FE                                ; $4B4F: $01 $FE $00
    rst  $38                                      ; $4B52: $FF
    ld   bc, $01FF                                ; $4B53: $01 $FF $01
    rst  $38                                      ; $4B56: $FF
    ld   bc, $00FF                                ; $4B57: $01 $FF $00
    rst  $38                                      ; $4B5A: $FF
    nop                                           ; $4B5B: $00
    rst  $38                                      ; $4B5C: $FF
    DB   $FC                                      ; $4B5D: $FC
    rst  $38                                      ; $4B5E: $FF
    cp   $FF                                      ; $4B5F: $FE $FF
    nop                                           ; $4B61: $00
    rst  $38                                      ; $4B62: $FF
    add  b                                        ; $4B63: $80
    rst  $38                                      ; $4B64: $FF
    nop                                           ; $4B65: $00
    rst  $38                                      ; $4B66: $FF
    add  b                                        ; $4B67: $80
    rst  $38                                      ; $4B68: $FF
    ld   b, b                                     ; $4B69: $40
    rst  $38                                      ; $4B6A: $FF
    and  b                                        ; $4B6B: $A0
    ld   a, a                                     ; $4B6C: $7F
    ret  nc                                       ; $4B6D: $D0

    rra                                           ; $4B6E: $1F
    ld   hl, sp+$00                               ; $4B6F: $F8 $00
    nop                                           ; $4B71: $00
    add  b                                        ; $4B72: $80
    add  b                                        ; $4B73: $80
    nop                                           ; $4B74: $00
    nop                                           ; $4B75: $00
    add  b                                        ; $4B76: $80
    add  b                                        ; $4B77: $80
    ld   b, b                                     ; $4B78: $40
    ld   b, b                                     ; $4B79: $40
    and  b                                        ; $4B7A: $A0
    and  b                                        ; $4B7B: $A0
    ret  nc                                       ; $4B7C: $D0

    ld   d, b                                     ; $4B7D: $50
    ld   hl, sp+$18                               ; $4B7E: $F8 $18
    rst  $38                                      ; $4B80: $FF
    rst  $38                                      ; $4B81: $FF
    rst  $38                                      ; $4B82: $FF
    rst  $38                                      ; $4B83: $FF
    rst  $38                                      ; $4B84: $FF
    rst  $38                                      ; $4B85: $FF
    rst  $38                                      ; $4B86: $FF
    rst  $38                                      ; $4B87: $FF
    cp   $FF                                      ; $4B88: $FE $FF
    DB   $FD                                      ; $4B8A: $FD
    cp   $FB                                      ; $4B8B: $FE $FB
    DB   $FC                                      ; $4B8D: $FC
    ei                                            ; $4B8E: $FB
    DB   $FC                                      ; $4B8F: $FC
    nop                                           ; $4B90: $00
    nop                                           ; $4B91: $00
    nop                                           ; $4B92: $00
    nop                                           ; $4B93: $00
    nop                                           ; $4B94: $00
    nop                                           ; $4B95: $00
    nop                                           ; $4B96: $00
    nop                                           ; $4B97: $00
    ld   bc, $0301                                ; $4B98: $01 $01 $03
    inc  bc                                       ; $4B9B: $03
    rlca                                          ; $4B9C: $07
    rlca                                          ; $4B9D: $07
    rlca                                          ; $4B9E: $07
    rlca                                          ; $4B9F: $07
    di                                            ; $4BA0: $F3
    DB   $FC                                      ; $4BA1: $FC
    rst  $08                                      ; $4BA2: $CF
    ldh  a, [$FFBF]                               ; $4BA3: $F0 $BF
    ret  nz                                       ; $4BA5: $C0

    ld   a, a                                     ; $4BA6: $7F
    add  b                                        ; $4BA7: $80
    rst  $38                                      ; $4BA8: $FF
    nop                                           ; $4BA9: $00
    rst  $38                                      ; $4BAA: $FF
    nop                                           ; $4BAB: $00
    rst  $38                                      ; $4BAC: $FF
    nop                                           ; $4BAD: $00
    rst  $38                                      ; $4BAE: $FF
    nop                                           ; $4BAF: $00
    rrca                                          ; $4BB0: $0F
    rrca                                          ; $4BB1: $0F
    ccf                                           ; $4BB2: $3F
    ccf                                           ; $4BB3: $3F
    ld   a, a                                     ; $4BB4: $7F
    ld   a, a                                     ; $4BB5: $7F
    rst  $38                                      ; $4BB6: $FF
    rst  $38                                      ; $4BB7: $FF
    rst  $38                                      ; $4BB8: $FF
    rst  $38                                      ; $4BB9: $FF
    rst  $38                                      ; $4BBA: $FF
    rst  $38                                      ; $4BBB: $FF

jr_017_4BBC:
    rst  $38                                      ; $4BBC: $FF
    rst  $38                                      ; $4BBD: $FF

jr_017_4BBE:
    rst  $38                                      ; $4BBE: $FF
    rst  $38                                      ; $4BBF: $FF
    cp   $03                                      ; $4BC0: $FE $03
    DB   $FD                                      ; $4BC2: $FD
    rlca                                          ; $4BC3: $07
    ei                                            ; $4BC4: $FB
    ld   c, $FF                                   ; $4BC5: $0E $FF
    dec  c                                        ; $4BC7: $0D
    rst  $30                                      ; $4BC8: $F7
    ld   e, $FF                                   ; $4BC9: $1E $FF
    jr   jr_017_4BBC                              ; $4BCB: $18 $EF

    jr   c, jr_017_4BBE                           ; $4BCD: $38 $EF

    jr   nc, @+$01                                ; $4BCF: $30 $FF

    DB   $FC                                      ; $4BD1: $FC
    rst  $38                                      ; $4BD2: $FF
    ld   sp, hl                                   ; $4BD3: $F9
    cp   $F2                                      ; $4BD4: $FE $F2
    DB   $FD                                      ; $4BD6: $FD
    push af                                       ; $4BD7: $F5
    cp   $E6                                      ; $4BD8: $FE $E6
    ld   hl, sp-$18                               ; $4BDA: $F8 $E8
    ld   hl, sp-$38                               ; $4BDC: $F8 $C8
    ldh  a, [$FFC0]                               ; $4BDE: $F0 $C0
    rst  $30                                      ; $4BE0: $F7
    ld   hl, sp-$11                               ; $4BE1: $F8 $EF
    ldh  a, [$FFEF]                               ; $4BE3: $F0 $EF
    ldh  a, [$FFDF]                               ; $4BE5: $F0 $DF
    ldh  [$FFDF], a                               ; $4BE7: $E0 $DF
    ldh  [$FFDF], a                               ; $4BE9: $E0 $DF
    ldh  [$FFBF], a                               ; $4BEB: $E0 $BF
    ret  nz                                       ; $4BED: $C0

    cp   a                                        ; $4BEE: $BF
    ret  nz                                       ; $4BEF: $C0

    rrca                                          ; $4BF0: $0F
    rrca                                          ; $4BF1: $0F
    rra                                           ; $4BF2: $1F
    rra                                           ; $4BF3: $1F
    rra                                           ; $4BF4: $1F
    rra                                           ; $4BF5: $1F
    ccf                                           ; $4BF6: $3F
    ccf                                           ; $4BF7: $3F
    ccf                                           ; $4BF8: $3F
    ccf                                           ; $4BF9: $3F
    ccf                                           ; $4BFA: $3F
    ccf                                           ; $4BFB: $3F
    ld   a, a                                     ; $4BFC: $7F
    ld   a, a                                     ; $4BFD: $7F
    ld   a, a                                     ; $4BFE: $7F
    ld   a, a                                     ; $4BFF: $7F
    rst  $38                                      ; $4C00: $FF
    nop                                           ; $4C01: $00
    rst  $38                                      ; $4C02: $FF
    nop                                           ; $4C03: $00
    cp   $00                                      ; $4C04: $FE $00
    cp   $00                                      ; $4C06: $FE $00
    DB   $FC                                      ; $4C08: $FC
    nop                                           ; $4C09: $00
    DB   $FD                                      ; $4C0A: $FD
    nop                                           ; $4C0B: $00
    rst  $38                                      ; $4C0C: $FF
    nop                                           ; $4C0D: $00
    rst  $38                                      ; $4C0E: $FF
    nop                                           ; $4C0F: $00

jr_017_4C10:
    rst  $38                                      ; $4C10: $FF
    rst  $38                                      ; $4C11: $FF
    rst  $38                                      ; $4C12: $FF
    rst  $38                                      ; $4C13: $FF
    rst  $38                                      ; $4C14: $FF
    rst  $38                                      ; $4C15: $FF
    rst  $38                                      ; $4C16: $FF
    rst  $38                                      ; $4C17: $FF
    rst  $38                                      ; $4C18: $FF
    rst  $38                                      ; $4C19: $FF
    rst  $38                                      ; $4C1A: $FF
    rst  $38                                      ; $4C1B: $FF
    rst  $38                                      ; $4C1C: $FF
    rst  $38                                      ; $4C1D: $FF
    rst  $38                                      ; $4C1E: $FF
    rst  $38                                      ; $4C1F: $FF
    xor  a                                        ; $4C20: $AF
    jr   nc, jr_017_4C52                          ; $4C21: $30 $2F

    jr   c, jr_017_4C54                           ; $4C23: $38 $2F

    inc  a                                        ; $4C25: $3C
    ld   h, a                                     ; $4C26: $67
    jr   c, jr_017_4C10                           ; $4C27: $38 $E7

    ld   a, $F3                                   ; $4C29: $3E $F3
    dec  e                                        ; $4C2B: $1D
    di                                            ; $4C2C: $F3
    ld   e, $F9                                   ; $4C2D: $1E $F9
    rrca                                          ; $4C2F: $0F
    ldh  a, [$FFC0]                               ; $4C30: $F0 $C0
    ld   hl, sp-$38                               ; $4C32: $F8 $C8
    DB   $FC                                      ; $4C34: $FC
    call z, $C0F8                                 ; $4C35: $CC $F8 $C0
    cp   $D6                                      ; $4C38: $FE $D6
    DB   $FD                                      ; $4C3A: $FD
    pop  hl                                       ; $4C3B: $E1
    cp   $EA                                      ; $4C3C: $FE $EA
    rst  $38                                      ; $4C3E: $FF
    pop  af                                       ; $4C3F: $F1
    cp   a                                        ; $4C40: $BF
    ret  nz                                       ; $4C41: $C0

    cp   a                                        ; $4C42: $BF
    ret  nz                                       ; $4C43: $C0

    cp   a                                        ; $4C44: $BF
    ret  nz                                       ; $4C45: $C0

    nop                                           ; $4C46: $00
    rst  $38                                      ; $4C47: $FF
    nop                                           ; $4C48: $00
    nop                                           ; $4C49: $00
    nop                                           ; $4C4A: $00
    nop                                           ; $4C4B: $00
    nop                                           ; $4C4C: $00
    nop                                           ; $4C4D: $00
    nop                                           ; $4C4E: $00
    nop                                           ; $4C4F: $00
    ld   a, a                                     ; $4C50: $7F
    ld   a, a                                     ; $4C51: $7F

jr_017_4C52:
    ld   a, a                                     ; $4C52: $7F
    ld   a, a                                     ; $4C53: $7F

jr_017_4C54:
    ld   a, a                                     ; $4C54: $7F
    ld   a, a                                     ; $4C55: $7F
    rst  $38                                      ; $4C56: $FF
    rst  $38                                      ; $4C57: $FF
    rst  $38                                      ; $4C58: $FF
    nop                                           ; $4C59: $00
    rst  $38                                      ; $4C5A: $FF
    nop                                           ; $4C5B: $00
    rst  $38                                      ; $4C5C: $FF
    nop                                           ; $4C5D: $00
    rst  $38                                      ; $4C5E: $FF
    nop                                           ; $4C5F: $00
    rst  $38                                      ; $4C60: $FF
    nop                                           ; $4C61: $00
    rst  $38                                      ; $4C62: $FF
    nop                                           ; $4C63: $00
    rst  $38                                      ; $4C64: $FF
    nop                                           ; $4C65: $00
    rst  $38                                      ; $4C66: $FF
    nop                                           ; $4C67: $00
    adc  a                                        ; $4C68: $8F
    ld   [hl], b                                  ; $4C69: $70
    inc  bc                                       ; $4C6A: $03
    inc  b                                        ; $4C6B: $04
    nop                                           ; $4C6C: $00
    ld   bc, $0000                                ; $4C6D: $01 $00 $00
    rst  $38                                      ; $4C70: $FF
    rst  $38                                      ; $4C71: $FF
    rst  $38                                      ; $4C72: $FF
    rst  $38                                      ; $4C73: $FF
    rst  $38                                      ; $4C74: $FF
    rst  $38                                      ; $4C75: $FF
    rst  $38                                      ; $4C76: $FF
    rst  $38                                      ; $4C77: $FF
    rst  $38                                      ; $4C78: $FF
    rst  $38                                      ; $4C79: $FF
    rst  $38                                      ; $4C7A: $FF
    rrca                                          ; $4C7B: $0F
    rst  $38                                      ; $4C7C: $FF
    inc  bc                                       ; $4C7D: $03
    rst  $38                                      ; $4C7E: $FF
    nop                                           ; $4C7F: $00
    rst  $38                                      ; $4C80: $FF
    nop                                           ; $4C81: $00
    rst  $38                                      ; $4C82: $FF
    nop                                           ; $4C83: $00
    rst  $38                                      ; $4C84: $FF
    nop                                           ; $4C85: $00
    rst  $38                                      ; $4C86: $FF
    nop                                           ; $4C87: $00
    rst  $38                                      ; $4C88: $FF
    nop                                           ; $4C89: $00
    rst  $38                                      ; $4C8A: $FF
    nop                                           ; $4C8B: $00
    ld   a, a                                     ; $4C8C: $7F
    add  b                                        ; $4C8D: $80
    ld   e, $60                                   ; $4C8E: $1E $60
    rst  $38                                      ; $4C90: $FF
    rst  $38                                      ; $4C91: $FF
    rst  $38                                      ; $4C92: $FF
    rst  $38                                      ; $4C93: $FF
    rst  $38                                      ; $4C94: $FF
    rst  $38                                      ; $4C95: $FF
    rst  $38                                      ; $4C96: $FF
    rst  $38                                      ; $4C97: $FF
    rst  $38                                      ; $4C98: $FF
    rst  $38                                      ; $4C99: $FF
    rst  $38                                      ; $4C9A: $FF
    rst  $38                                      ; $4C9B: $FF
    rst  $38                                      ; $4C9C: $FF
    rst  $38                                      ; $4C9D: $FF
    rst  $38                                      ; $4C9E: $FF
    rst  $38                                      ; $4C9F: $FF
    ld   hl, sp+$0F                               ; $4CA0: $F8 $0F
    DB   $FC                                      ; $4CA2: $FC
    rlca                                          ; $4CA3: $07
    cp   $07                                      ; $4CA4: $FE $07
    cp   $03                                      ; $4CA6: $FE $03
    DB   $FC                                      ; $4CA8: $FC
    rlca                                          ; $4CA9: $07
    DB   $FD                                      ; $4CAA: $FD
    rlca                                          ; $4CAB: $07
    adc  c                                        ; $4CAC: $89
    ld   c, $0B                                   ; $4CAD: $0E $0B
    rrca                                          ; $4CAF: $0F
    rst  $38                                      ; $4CB0: $FF
    DB   $F4                                      ; $4CB1: $F4
    rst  $38                                      ; $4CB2: $FF
    ld   a, [$F9FF]                               ; $4CB3: $FA $FF $F9
    rst  $38                                      ; $4CB6: $FF
    DB   $FC                                      ; $4CB7: $FC
    rst  $38                                      ; $4CB8: $FF
    ld   hl, sp-$01                               ; $4CB9: $F8 $FF
    ld   sp, hl                                   ; $4CBB: $F9
    cp   $F0                                      ; $4CBC: $FE $F0
    rst  $38                                      ; $4CBE: $FF
    di                                            ; $4CBF: $F3
    rst  $38                                      ; $4CC0: $FF
    ret  nz                                       ; $4CC1: $C0

    rra                                           ; $4CC2: $1F
    ldh  a, [$FF3F]                               ; $4CC3: $F0 $3F
    ldh  [$FF7F], a                               ; $4CC5: $E0 $7F
    ret  nz                                       ; $4CC7: $C0

    rst  $38                                      ; $4CC8: $FF
    add  b                                        ; $4CC9: $80
    rst  $38                                      ; $4CCA: $FF
    nop                                           ; $4CCB: $00
    rst  $38                                      ; $4CCC: $FF
    add  b                                        ; $4CCD: $80
    rst  $38                                      ; $4CCE: $FF
    nop                                           ; $4CCF: $00
    ret  nz                                       ; $4CD0: $C0

    ret  nz                                       ; $4CD1: $C0

    ldh  a, [rNR10]                               ; $4CD2: $F0 $10
    ldh  [rNR41], a                               ; $4CD4: $E0 $20
    ret  nz                                       ; $4CD6: $C0

    ld   b, b                                     ; $4CD7: $40
    add  b                                        ; $4CD8: $80
    add  b                                        ; $4CD9: $80
    nop                                           ; $4CDA: $00
    nop                                           ; $4CDB: $00
    add  b                                        ; $4CDC: $80
    add  b                                        ; $4CDD: $80
    nop                                           ; $4CDE: $00
    nop                                           ; $4CDF: $00
    rst  $38                                      ; $4CE0: $FF
    nop                                           ; $4CE1: $00
    rst  $38                                      ; $4CE2: $FF
    rst  $38                                      ; $4CE3: $FF
    rst  $38                                      ; $4CE4: $FF
    rst  $38                                      ; $4CE5: $FF
    nop                                           ; $4CE6: $00
    rst  $38                                      ; $4CE7: $FF
    add  b                                        ; $4CE8: $80
    rst  $38                                      ; $4CE9: $FF
    pop  hl                                       ; $4CEA: $E1
    ld   a, a                                     ; $4CEB: $7F
    di                                            ; $4CEC: $F3
    ld   a, $FF                                   ; $4CED: $3E $FF
    inc  c                                        ; $4CEF: $0C
    rst  $38                                      ; $4CF0: $FF
    rst  $38                                      ; $4CF1: $FF
    nop                                           ; $4CF2: $00
    rst  $38                                      ; $4CF3: $FF
    nop                                           ; $4CF4: $00
    rst  $38                                      ; $4CF5: $FF
    rst  $38                                      ; $4CF6: $FF
    nop                                           ; $4CF7: $00
    rst  $38                                      ; $4CF8: $FF
    add  b                                        ; $4CF9: $80
    ld   a, a                                     ; $4CFA: $7F
    ld   h, c                                     ; $4CFB: $61
    ld   a, $32                                   ; $4CFC: $3E $32
    inc  c                                        ; $4CFE: $0C
    inc  c                                        ; $4CFF: $0C
    rst  $38                                      ; $4D00: $FF
    nop                                           ; $4D01: $00
    rst  $38                                      ; $4D02: $FF
    rst  $38                                      ; $4D03: $FF
    rst  $38                                      ; $4D04: $FF
    rst  $38                                      ; $4D05: $FF
    nop                                           ; $4D06: $00
    rst  $38                                      ; $4D07: $FF
    ld   a, a                                     ; $4D08: $7F
    DB   $F4                                      ; $4D09: $F4
    rst  $38                                      ; $4D0A: $FF
    ld   b, b                                     ; $4D0B: $40
    rst  $38                                      ; $4D0C: $FF
    add  b                                        ; $4D0D: $80
    rst  $38                                      ; $4D0E: $FF
    nop                                           ; $4D0F: $00
    rst  $38                                      ; $4D10: $FF
    rst  $38                                      ; $4D11: $FF
    nop                                           ; $4D12: $00
    rst  $38                                      ; $4D13: $FF
    nop                                           ; $4D14: $00
    rst  $38                                      ; $4D15: $FF
    rst  $38                                      ; $4D16: $FF
    nop                                           ; $4D17: $00
    DB   $F4                                      ; $4D18: $F4
    ld   [hl], h                                  ; $4D19: $74
    ld   b, b                                     ; $4D1A: $40
    ld   b, b                                     ; $4D1B: $40
    add  b                                        ; $4D1C: $80
    add  b                                        ; $4D1D: $80
    nop                                           ; $4D1E: $00
    nop                                           ; $4D1F: $00
    rst  $38                                      ; $4D20: $FF
    nop                                           ; $4D21: $00
    rst  $38                                      ; $4D22: $FF
    rst  $38                                      ; $4D23: $FF
    rst  $38                                      ; $4D24: $FF
    rst  $38                                      ; $4D25: $FF
    nop                                           ; $4D26: $00
    rst  $38                                      ; $4D27: $FF
    ldh  [$FF7F], a                               ; $4D28: $E0 $7F
    ld   hl, sp+$0F                               ; $4D2A: $F8 $0F
    DB   $FC                                      ; $4D2C: $FC
    rlca                                          ; $4D2D: $07
    cp   $03                                      ; $4D2E: $FE $03
    rst  $38                                      ; $4D30: $FF
    rst  $38                                      ; $4D31: $FF
    nop                                           ; $4D32: $00
    rst  $38                                      ; $4D33: $FF
    nop                                           ; $4D34: $00
    rst  $38                                      ; $4D35: $FF
    rst  $38                                      ; $4D36: $FF
    nop                                           ; $4D37: $00
    ld   a, a                                     ; $4D38: $7F
    ld   h, b                                     ; $4D39: $60
    rrca                                          ; $4D3A: $0F
    ld   [$0407], sp                              ; $4D3B: $08 $07 $04
    inc  bc                                       ; $4D3E: $03
    ld   [bc], a                                  ; $4D3F: $02
    rst  $38                                      ; $4D40: $FF
    nop                                           ; $4D41: $00
    rst  $38                                      ; $4D42: $FF
    rst  $38                                      ; $4D43: $FF
    rst  $38                                      ; $4D44: $FF
    rst  $38                                      ; $4D45: $FF
    nop                                           ; $4D46: $00
    rst  $38                                      ; $4D47: $FF
    rrca                                          ; $4D48: $0F
    cp   $3F                                      ; $4D49: $FE $3F
    ldh  a, [$FF7F]                               ; $4D4B: $F0 $7F
    ret  nz                                       ; $4D4D: $C0

    rst  $38                                      ; $4D4E: $FF
    nop                                           ; $4D4F: $00
    rst  $38                                      ; $4D50: $FF
    rst  $38                                      ; $4D51: $FF
    nop                                           ; $4D52: $00
    rst  $38                                      ; $4D53: $FF
    nop                                           ; $4D54: $00
    rst  $38                                      ; $4D55: $FF
    rst  $38                                      ; $4D56: $FF
    nop                                           ; $4D57: $00
    cp   $0E                                      ; $4D58: $FE $0E
    ldh  a, [$FF30]                               ; $4D5A: $F0 $30
    ret  nz                                       ; $4D5C: $C0

    ld   b, b                                     ; $4D5D: $40
    nop                                           ; $4D5E: $00
    nop                                           ; $4D5F: $00
    inc  b                                        ; $4D60: $04
    jr   jr_017_4D63                              ; $4D61: $18 $00

jr_017_4D63:
    inc  b                                        ; $4D63: $04
    nop                                           ; $4D64: $00
    ld   [bc], a                                  ; $4D65: $02
    nop                                           ; $4D66: $00
    ld   bc, $0000                                ; $4D67: $01 $00 $00
    nop                                           ; $4D6A: $00
    nop                                           ; $4D6B: $00
    nop                                           ; $4D6C: $00
    nop                                           ; $4D6D: $00
    nop                                           ; $4D6E: $00
    nop                                           ; $4D6F: $00
    rst  $38                                      ; $4D70: $FF
    ccf                                           ; $4D71: $3F
    rst  $38                                      ; $4D72: $FF
    rrca                                          ; $4D73: $0F
    rst  $38                                      ; $4D74: $FF
    inc  bc                                       ; $4D75: $03
    rst  $38                                      ; $4D76: $FF
    ld   bc, $00FF                                ; $4D77: $01 $FF $00
    rst  $38                                      ; $4D7A: $FF
    nop                                           ; $4D7B: $00
    rst  $38                                      ; $4D7C: $FF
    nop                                           ; $4D7D: $00
    rst  $38                                      ; $4D7E: $FF
    nop                                           ; $4D7F: $00
    dec  bc                                       ; $4D80: $0B
    inc  c                                        ; $4D81: $0C
    dec  bc                                       ; $4D82: $0B
    ld   c, $0B                                   ; $4D83: $0E $0B
    ld   c, $09                                   ; $4D85: $0E $09
    rrca                                          ; $4D87: $0F
    dec  b                                        ; $4D88: $05
    add  a                                        ; $4D89: $87
    inc  b                                        ; $4D8A: $04
    ld   b, a                                     ; $4D8B: $47
    ld   [bc], a                                  ; $4D8C: $02
    inc  hl                                       ; $4D8D: $23
    ld   bc, $FC11                                ; $4D8E: $01 $11 $FC
    ldh  a, [$FFFE]                               ; $4D91: $F0 $FE
    ldh  a, [c]                                   ; $4D93: $F2
    cp   $F2                                      ; $4D94: $FE $F2
    rst  $38                                      ; $4D96: $FF
    pop  af                                       ; $4D97: $F1
    rst  $38                                      ; $4D98: $FF
    ld   sp, hl                                   ; $4D99: $F9
    rst  $38                                      ; $4D9A: $FF
    ld   a, b                                     ; $4D9B: $78
    rst  $38                                      ; $4D9C: $FF
    inc  a                                        ; $4D9D: $3C
    rst  $38                                      ; $4D9E: $FF
    ld   e, $FF                                   ; $4D9F: $1E $FF
    nop                                           ; $4DA1: $00
    rst  $38                                      ; $4DA2: $FF
    nop                                           ; $4DA3: $00
    rst  $38                                      ; $4DA4: $FF
    nop                                           ; $4DA5: $00
    rst  $38                                      ; $4DA6: $FF
    nop                                           ; $4DA7: $00
    rst  $38                                      ; $4DA8: $FF
    nop                                           ; $4DA9: $00
    rst  $38                                      ; $4DAA: $FF
    and  b                                        ; $4DAB: $A0
    ld   a, a                                     ; $4DAC: $7F
    ret  nc                                       ; $4DAD: $D0

    ccf                                           ; $4DAE: $3F
    add  sp, $00                                  ; $4DAF: $E8 $00
    nop                                           ; $4DB1: $00
    nop                                           ; $4DB2: $00
    nop                                           ; $4DB3: $00
    nop                                           ; $4DB4: $00
    nop                                           ; $4DB5: $00
    nop                                           ; $4DB6: $00
    nop                                           ; $4DB7: $00
    nop                                           ; $4DB8: $00
    nop                                           ; $4DB9: $00
    and  b                                        ; $4DBA: $A0
    and  b                                        ; $4DBB: $A0
    ret  nc                                       ; $4DBC: $D0

    ld   d, b                                     ; $4DBD: $50
    add  sp, $28                                  ; $4DBE: $E8 $28
    ld   bc, $0209                                ; $4DC0: $01 $09 $02
    dec  bc                                       ; $4DC3: $0B
    inc  b                                        ; $4DC4: $04
    rlca                                          ; $4DC5: $07
    dec  b                                        ; $4DC6: $05
    rlca                                          ; $4DC7: $07
    add  hl, bc                                   ; $4DC8: $09
    ld   c, $0B                                   ; $4DC9: $0E $0B
    ld   c, $0B                                   ; $4DCB: $0E $0B
    ld   c, $0B                                   ; $4DCD: $0E $0B
    inc  c                                        ; $4DCF: $0C
    rst  $38                                      ; $4DD0: $FF
    ld   e, $FF                                   ; $4DD1: $1E $FF
    inc  c                                        ; $4DD3: $0C
    rst  $38                                      ; $4DD4: $FF
    ld   [$01FF], sp                              ; $4DD5: $08 $FF $01
    cp   $00                                      ; $4DD8: $FE $00
    cp   $02                                      ; $4DDA: $FE $02
    cp   $12                                      ; $4DDC: $FE $12
    DB   $FC                                      ; $4DDE: $FC
    stop                                          ; $4DDF: $10 $00
    nop                                           ; $4DE1: $00
    nop                                           ; $4DE2: $00
    nop                                           ; $4DE3: $00
    nop                                           ; $4DE4: $00
    nop                                           ; $4DE5: $00
    nop                                           ; $4DE6: $00
    nop                                           ; $4DE7: $00
    nop                                           ; $4DE8: $00
    nop                                           ; $4DE9: $00
    nop                                           ; $4DEA: $00
    nop                                           ; $4DEB: $00
    nop                                           ; $4DEC: $00
    nop                                           ; $4DED: $00
    nop                                           ; $4DEE: $00
    nop                                           ; $4DEF: $00
    rst  $38                                      ; $4DF0: $FF
    nop                                           ; $4DF1: $00
    rst  $38                                      ; $4DF2: $FF
    DB   $FC                                      ; $4DF3: $FC
    rst  $38                                      ; $4DF4: $FF
    rst  $38                                      ; $4DF5: $FF
    rst  $38                                      ; $4DF6: $FF
    rst  $38                                      ; $4DF7: $FF
    rst  $38                                      ; $4DF8: $FF
    rst  $38                                      ; $4DF9: $FF
    rst  $38                                      ; $4DFA: $FF
    rst  $38                                      ; $4DFB: $FF
    rst  $38                                      ; $4DFC: $FF
    rst  $38                                      ; $4DFD: $FF
    rst  $38                                      ; $4DFE: $FF
    rst  $38                                      ; $4DFF: $FF
    nop                                           ; $4E00: $00
    nop                                           ; $4E01: $00
    nop                                           ; $4E02: $00
    nop                                           ; $4E03: $00
    nop                                           ; $4E04: $00
    nop                                           ; $4E05: $00
    nop                                           ; $4E06: $00
    nop                                           ; $4E07: $00
    nop                                           ; $4E08: $00
    nop                                           ; $4E09: $00
    nop                                           ; $4E0A: $00
    nop                                           ; $4E0B: $00
    nop                                           ; $4E0C: $00
    nop                                           ; $4E0D: $00
    nop                                           ; $4E0E: $00
    nop                                           ; $4E0F: $00
    rst  $38                                      ; $4E10: $FF
    nop                                           ; $4E11: $00
    rst  $38                                      ; $4E12: $FF
    nop                                           ; $4E13: $00
    rst  $38                                      ; $4E14: $FF
    add  b                                        ; $4E15: $80
    rst  $38                                      ; $4E16: $FF
    ldh  [rIE], a                                 ; $4E17: $E0 $FF
    ld   hl, sp-$01                               ; $4E19: $F8 $FF
    DB   $FC                                      ; $4E1B: $FC
    rst  $38                                      ; $4E1C: $FF
    cp   $FF                                      ; $4E1D: $FE $FF
    rst  $38                                      ; $4E1F: $FF
    dec  bc                                       ; $4E20: $0B
    ld   c, $0B                                   ; $4E21: $0E $0B
    ld   c, $0B                                   ; $4E23: $0E $0B
    rrca                                          ; $4E25: $0F
    add  hl, bc                                   ; $4E26: $09
    rrca                                          ; $4E27: $0F
    dec  c                                        ; $4E28: $0D
    rlca                                          ; $4E29: $07
    inc  d                                        ; $4E2A: $14
    rlca                                          ; $4E2B: $07
    ld   [bc], a                                  ; $4E2C: $02
    inc  bc                                       ; $4E2D: $03
    ld   bc, $FE01                                ; $4E2E: $01 $01 $FE
    ld   [hl-], a                                 ; $4E31: $32
    cp   $32                                      ; $4E32: $FE $32
    rst  $38                                      ; $4E34: $FF
    inc  sp                                       ; $4E35: $33
    rst  $38                                      ; $4E36: $FF
    ld   sp, $39FF                                ; $4E37: $31 $FF $39
    rst  $38                                      ; $4E3A: $FF
    jr   c, @+$01                                 ; $4E3B: $38 $FF

    DB   $10                                      ; $4E3D: $10
    rst  $38                                      ; $4E3E: $FF
    nop                                           ; $4E3F: $00
    nop                                           ; $4E40: $00
    nop                                           ; $4E41: $00
    nop                                           ; $4E42: $00
    nop                                           ; $4E43: $00
    nop                                           ; $4E44: $00
    nop                                           ; $4E45: $00
    nop                                           ; $4E46: $00
    nop                                           ; $4E47: $00
    nop                                           ; $4E48: $00
    nop                                           ; $4E49: $00
    nop                                           ; $4E4A: $00
    nop                                           ; $4E4B: $00
    nop                                           ; $4E4C: $00
    nop                                           ; $4E4D: $00
    nop                                           ; $4E4E: $00
    nop                                           ; $4E4F: $00
    rst  $38                                      ; $4E50: $FF
    rst  $38                                      ; $4E51: $FF
    rst  $38                                      ; $4E52: $FF
    rst  $38                                      ; $4E53: $FF
    rst  $38                                      ; $4E54: $FF
    rst  $38                                      ; $4E55: $FF
    rst  $38                                      ; $4E56: $FF
    rst  $38                                      ; $4E57: $FF
    rst  $38                                      ; $4E58: $FF
    rst  $38                                      ; $4E59: $FF
    rst  $38                                      ; $4E5A: $FF
    rst  $38                                      ; $4E5B: $FF
    rst  $38                                      ; $4E5C: $FF
    rst  $38                                      ; $4E5D: $FF
    rst  $38                                      ; $4E5E: $FF
    rst  $38                                      ; $4E5F: $FF
    nop                                           ; $4E60: $00
    nop                                           ; $4E61: $00
    nop                                           ; $4E62: $00
    nop                                           ; $4E63: $00
    nop                                           ; $4E64: $00
    nop                                           ; $4E65: $00
    nop                                           ; $4E66: $00
    nop                                           ; $4E67: $00
    nop                                           ; $4E68: $00
    nop                                           ; $4E69: $00
    nop                                           ; $4E6A: $00
    nop                                           ; $4E6B: $00
    nop                                           ; $4E6C: $00
    nop                                           ; $4E6D: $00
    nop                                           ; $4E6E: $00
    nop                                           ; $4E6F: $00
    rst  $38                                      ; $4E70: $FF
    add  b                                        ; $4E71: $80
    rst  $38                                      ; $4E72: $FF
    ret  nz                                       ; $4E73: $C0

    rst  $38                                      ; $4E74: $FF
    ret  nz                                       ; $4E75: $C0

    rst  $38                                      ; $4E76: $FF
    ldh  [rIE], a                                 ; $4E77: $E0 $FF
    ldh  [rIE], a                                 ; $4E79: $E0 $FF
    di                                            ; $4E7B: $F3
    rst  $38                                      ; $4E7C: $FF
    rst  $38                                      ; $4E7D: $FF
    rst  $38                                      ; $4E7E: $FF
    rst  $38                                      ; $4E7F: $FF
    ld   bc, $0201                                ; $4E80: $01 $01 $02
    inc  bc                                       ; $4E83: $03
    dec  b                                        ; $4E84: $05
    rlca                                          ; $4E85: $07
    dec  bc                                       ; $4E86: $0B
    ld   c, $0B                                   ; $4E87: $0E $0B
    ld   c, $13                                   ; $4E89: $0E $13
    inc  e                                        ; $4E8B: $1C
    rla                                           ; $4E8C: $17
    inc  e                                        ; $4E8D: $1C
    rla                                           ; $4E8E: $17
    inc  e                                        ; $4E8F: $1C
    rst  $38                                      ; $4E90: $FF
    nop                                           ; $4E91: $00
    rst  $38                                      ; $4E92: $FF
    nop                                           ; $4E93: $00
    rst  $38                                      ; $4E94: $FF
    ld   bc, $12FE                                ; $4E95: $01 $FE $12
    cp   $F2                                      ; $4E98: $FE $F2
    DB   $FC                                      ; $4E9A: $FC
    ldh  [$FFFC], a                               ; $4E9B: $E0 $FC
    DB   $E4                                      ; $4E9D: $E4
    DB   $FC                                      ; $4E9E: $FC
    DB   $E4                                      ; $4E9F: $E4
    nop                                           ; $4EA0: $00
    nop                                           ; $4EA1: $00
    ld   b, d                                     ; $4EA2: $42
    nop                                           ; $4EA3: $00
    inc  h                                        ; $4EA4: $24
    nop                                           ; $4EA5: $00
    jr   jr_017_4EA8                              ; $4EA6: $18 $00

jr_017_4EA8:
    jr   jr_017_4EAA                              ; $4EA8: $18 $00

jr_017_4EAA:
    inc  h                                        ; $4EAA: $24
    nop                                           ; $4EAB: $00
    ld   b, d                                     ; $4EAC: $42
    nop                                           ; $4EAD: $00
    nop                                           ; $4EAE: $00
    nop                                           ; $4EAF: $00
    nop                                           ; $4EB0: $00
    nop                                           ; $4EB1: $00
    ld   b, d                                     ; $4EB2: $42
    ld   b, d                                     ; $4EB3: $42
    inc  h                                        ; $4EB4: $24
    inc  h                                        ; $4EB5: $24
    jr   jr_017_4ED0                              ; $4EB6: $18 $18

    jr   jr_017_4ED2                              ; $4EB8: $18 $18

    inc  h                                        ; $4EBA: $24
    inc  h                                        ; $4EBB: $24
    ld   b, d                                     ; $4EBC: $42
    ld   b, d                                     ; $4EBD: $42
    nop                                           ; $4EBE: $00
    nop                                           ; $4EBF: $00
    nop                                           ; $4EC0: $00
    nop                                           ; $4EC1: $00
    nop                                           ; $4EC2: $00
    nop                                           ; $4EC3: $00
    nop                                           ; $4EC4: $00
    nop                                           ; $4EC5: $00
    nop                                           ; $4EC6: $00
    nop                                           ; $4EC7: $00
    nop                                           ; $4EC8: $00
    nop                                           ; $4EC9: $00
    nop                                           ; $4ECA: $00
    nop                                           ; $4ECB: $00
    nop                                           ; $4ECC: $00
    nop                                           ; $4ECD: $00
    nop                                           ; $4ECE: $00
    nop                                           ; $4ECF: $00

jr_017_4ED0:
    rst  $38                                      ; $4ED0: $FF
    nop                                           ; $4ED1: $00

jr_017_4ED2:
    rst  $38                                      ; $4ED2: $FF
    nop                                           ; $4ED3: $00
    rst  $38                                      ; $4ED4: $FF
    nop                                           ; $4ED5: $00
    rst  $38                                      ; $4ED6: $FF
    rra                                           ; $4ED7: $1F
    rst  $38                                      ; $4ED8: $FF
    rst  $38                                      ; $4ED9: $FF
    rst  $38                                      ; $4EDA: $FF
    rst  $38                                      ; $4EDB: $FF
    rst  $38                                      ; $4EDC: $FF
    rst  $38                                      ; $4EDD: $FF
    rst  $38                                      ; $4EDE: $FF
    rst  $38                                      ; $4EDF: $FF
    rst  $38                                      ; $4EE0: $FF
    rst  $38                                      ; $4EE1: $FF
    nop                                           ; $4EE2: $00
    rst  $38                                      ; $4EE3: $FF
    rst  $38                                      ; $4EE4: $FF
    rst  $38                                      ; $4EE5: $FF
    nop                                           ; $4EE6: $00
    rst  $38                                      ; $4EE7: $FF
    rst  $38                                      ; $4EE8: $FF
    rst  $38                                      ; $4EE9: $FF
    rst  $38                                      ; $4EEA: $FF
    rst  $38                                      ; $4EEB: $FF
    rst  $38                                      ; $4EEC: $FF
    rst  $38                                      ; $4EED: $FF
    rst  $38                                      ; $4EEE: $FF
    rst  $38                                      ; $4EEF: $FF
    nop                                           ; $4EF0: $00
    rst  $38                                      ; $4EF1: $FF
    nop                                           ; $4EF2: $00
    rst  $38                                      ; $4EF3: $FF
    nop                                           ; $4EF4: $00
    rst  $38                                      ; $4EF5: $FF
    nop                                           ; $4EF6: $00
    rst  $38                                      ; $4EF7: $FF
    nop                                           ; $4EF8: $00
    rst  $38                                      ; $4EF9: $FF
    nop                                           ; $4EFA: $00
    rst  $38                                      ; $4EFB: $FF
    nop                                           ; $4EFC: $00
    rst  $38                                      ; $4EFD: $FF
    nop                                           ; $4EFE: $00
    rst  $38                                      ; $4EFF: $FF
    rst  $38                                      ; $4F00: $FF
    rst  $38                                      ; $4F01: $FF
    nop                                           ; $4F02: $00
    rst  $38                                      ; $4F03: $FF
    rst  $38                                      ; $4F04: $FF
    rst  $38                                      ; $4F05: $FF
    nop                                           ; $4F06: $00
    rst  $38                                      ; $4F07: $FF
    rst  $38                                      ; $4F08: $FF
    rst  $38                                      ; $4F09: $FF
    rst  $38                                      ; $4F0A: $FF
    rst  $38                                      ; $4F0B: $FF
    rst  $38                                      ; $4F0C: $FF
    rst  $38                                      ; $4F0D: $FF
    rst  $38                                      ; $4F0E: $FF
    rst  $38                                      ; $4F0F: $FF
    nop                                           ; $4F10: $00
    nop                                           ; $4F11: $00
    nop                                           ; $4F12: $00
    nop                                           ; $4F13: $00
    nop                                           ; $4F14: $00
    nop                                           ; $4F15: $00
    nop                                           ; $4F16: $00
    nop                                           ; $4F17: $00
    nop                                           ; $4F18: $00
    nop                                           ; $4F19: $00
    nop                                           ; $4F1A: $00
    nop                                           ; $4F1B: $00
    nop                                           ; $4F1C: $00
    nop                                           ; $4F1D: $00
    nop                                           ; $4F1E: $00
    nop                                           ; $4F1F: $00
    nop                                           ; $4F20: $00
    nop                                           ; $4F21: $00
    rst  $38                                      ; $4F22: $FF
    rst  $38                                      ; $4F23: $FF
    nop                                           ; $4F24: $00
    nop                                           ; $4F25: $00
    rst  $38                                      ; $4F26: $FF
    rst  $38                                      ; $4F27: $FF
    nop                                           ; $4F28: $00
    nop                                           ; $4F29: $00
    nop                                           ; $4F2A: $00
    nop                                           ; $4F2B: $00
    nop                                           ; $4F2C: $00
    nop                                           ; $4F2D: $00
    nop                                           ; $4F2E: $00
    nop                                           ; $4F2F: $00
    rst  $38                                      ; $4F30: $FF
    nop                                           ; $4F31: $00
    nop                                           ; $4F32: $00
    nop                                           ; $4F33: $00
    rst  $38                                      ; $4F34: $FF
    nop                                           ; $4F35: $00
    nop                                           ; $4F36: $00
    nop                                           ; $4F37: $00
    rst  $38                                      ; $4F38: $FF
    nop                                           ; $4F39: $00
    rst  $38                                      ; $4F3A: $FF
    nop                                           ; $4F3B: $00
    rst  $38                                      ; $4F3C: $FF
    nop                                           ; $4F3D: $00
    rst  $38                                      ; $4F3E: $FF
    nop                                           ; $4F3F: $00
    rst  $38                                      ; $4F40: $FF
    rst  $38                                      ; $4F41: $FF
    nop                                           ; $4F42: $00
    nop                                           ; $4F43: $00
    rst  $38                                      ; $4F44: $FF
    rst  $38                                      ; $4F45: $FF
    nop                                           ; $4F46: $00
    nop                                           ; $4F47: $00
    rst  $38                                      ; $4F48: $FF
    rst  $38                                      ; $4F49: $FF
    rst  $38                                      ; $4F4A: $FF
    rst  $38                                      ; $4F4B: $FF
    rst  $38                                      ; $4F4C: $FF
    rst  $38                                      ; $4F4D: $FF
    rst  $38                                      ; $4F4E: $FF
    rst  $38                                      ; $4F4F: $FF
    rst  $38                                      ; $4F50: $FF
    nop                                           ; $4F51: $00
    rst  $38                                      ; $4F52: $FF
    nop                                           ; $4F53: $00
    rst  $38                                      ; $4F54: $FF
    nop                                           ; $4F55: $00
    rst  $38                                      ; $4F56: $FF
    nop                                           ; $4F57: $00
    rst  $38                                      ; $4F58: $FF
    nop                                           ; $4F59: $00
    rst  $38                                      ; $4F5A: $FF
    nop                                           ; $4F5B: $00
    rst  $38                                      ; $4F5C: $FF
    nop                                           ; $4F5D: $00
    rst  $38                                      ; $4F5E: $FF
    nop                                           ; $4F5F: $00
    nop                                           ; $4F60: $00
    nop                                           ; $4F61: $00
    ld   b, d                                     ; $4F62: $42
    nop                                           ; $4F63: $00
    inc  h                                        ; $4F64: $24
    nop                                           ; $4F65: $00
    jr   jr_017_4F68                              ; $4F66: $18 $00

jr_017_4F68:
    jr   jr_017_4F6A                              ; $4F68: $18 $00

jr_017_4F6A:
    inc  h                                        ; $4F6A: $24
    nop                                           ; $4F6B: $00
    ld   b, d                                     ; $4F6C: $42
    nop                                           ; $4F6D: $00
    nop                                           ; $4F6E: $00
    nop                                           ; $4F6F: $00
    nop                                           ; $4F70: $00
    nop                                           ; $4F71: $00
    ld   b, d                                     ; $4F72: $42
    ld   b, d                                     ; $4F73: $42
    inc  h                                        ; $4F74: $24
    inc  h                                        ; $4F75: $24
    jr   jr_017_4F90                              ; $4F76: $18 $18

    jr   jr_017_4F92                              ; $4F78: $18 $18

    inc  h                                        ; $4F7A: $24
    inc  h                                        ; $4F7B: $24
    ld   b, d                                     ; $4F7C: $42
    ld   b, d                                     ; $4F7D: $42
    nop                                           ; $4F7E: $00
    nop                                           ; $4F7F: $00
    nop                                           ; $4F80: $00
    nop                                           ; $4F81: $00
    ld   b, d                                     ; $4F82: $42
    nop                                           ; $4F83: $00
    inc  h                                        ; $4F84: $24
    nop                                           ; $4F85: $00
    jr   jr_017_4F88                              ; $4F86: $18 $00

jr_017_4F88:
    jr   jr_017_4F8A                              ; $4F88: $18 $00

jr_017_4F8A:
    inc  h                                        ; $4F8A: $24
    nop                                           ; $4F8B: $00
    ld   b, d                                     ; $4F8C: $42
    nop                                           ; $4F8D: $00
    nop                                           ; $4F8E: $00
    nop                                           ; $4F8F: $00

jr_017_4F90:
    nop                                           ; $4F90: $00
    nop                                           ; $4F91: $00

jr_017_4F92:
    ld   b, d                                     ; $4F92: $42
    ld   b, d                                     ; $4F93: $42
    inc  h                                        ; $4F94: $24
    inc  h                                        ; $4F95: $24
    jr   jr_017_4FB0                              ; $4F96: $18 $18

    jr   jr_017_4FB2                              ; $4F98: $18 $18

    inc  h                                        ; $4F9A: $24
    inc  h                                        ; $4F9B: $24
    ld   b, d                                     ; $4F9C: $42
    ld   b, d                                     ; $4F9D: $42
    nop                                           ; $4F9E: $00
    nop                                           ; $4F9F: $00
    nop                                           ; $4FA0: $00
    nop                                           ; $4FA1: $00
    ld   b, d                                     ; $4FA2: $42
    nop                                           ; $4FA3: $00
    inc  h                                        ; $4FA4: $24
    nop                                           ; $4FA5: $00
    jr   jr_017_4FA8                              ; $4FA6: $18 $00

jr_017_4FA8:
    jr   jr_017_4FAA                              ; $4FA8: $18 $00

jr_017_4FAA:
    inc  h                                        ; $4FAA: $24
    nop                                           ; $4FAB: $00
    ld   b, d                                     ; $4FAC: $42
    nop                                           ; $4FAD: $00
    nop                                           ; $4FAE: $00
    nop                                           ; $4FAF: $00

jr_017_4FB0:
    nop                                           ; $4FB0: $00
    nop                                           ; $4FB1: $00

jr_017_4FB2:
    ld   b, d                                     ; $4FB2: $42
    ld   b, d                                     ; $4FB3: $42
    inc  h                                        ; $4FB4: $24
    inc  h                                        ; $4FB5: $24
    jr   jr_017_4FD0                              ; $4FB6: $18 $18

    jr   jr_017_4FD2                              ; $4FB8: $18 $18

    inc  h                                        ; $4FBA: $24
    inc  h                                        ; $4FBB: $24
    ld   b, d                                     ; $4FBC: $42
    ld   b, d                                     ; $4FBD: $42
    nop                                           ; $4FBE: $00
    nop                                           ; $4FBF: $00
    rst  $38                                      ; $4FC0: $FF
    rst  $38                                      ; $4FC1: $FF
    jr   c, jr_017_4FDC                           ; $4FC2: $38 $18

    ldh  a, [rP1]                                 ; $4FC4: $F0 $00
    DB   $E3                                      ; $4FC6: $E3
    nop                                           ; $4FC7: $00
    rst  $38                                      ; $4FC8: $FF
    nop                                           ; $4FC9: $00
    rst  $28                                      ; $4FCA: $EF
    DB   $10                                      ; $4FCB: $10
    ld   de, $FFFE                                ; $4FCC: $11 $FE $FF
    rst  $38                                      ; $4FCF: $FF

jr_017_4FD0:
    nop                                           ; $4FD0: $00
    nop                                           ; $4FD1: $00

jr_017_4FD2:
    rst  $20                                      ; $4FD2: $E7
    rst  $20                                      ; $4FD3: $E7
    rst  $38                                      ; $4FD4: $FF
    rst  $38                                      ; $4FD5: $FF
    rst  $38                                      ; $4FD6: $FF
    rst  $38                                      ; $4FD7: $FF
    rst  $38                                      ; $4FD8: $FF
    rst  $38                                      ; $4FD9: $FF
    rst  $38                                      ; $4FDA: $FF
    rst  $38                                      ; $4FDB: $FF

jr_017_4FDC:
    adc  a                                        ; $4FDC: $8F
    adc  a                                        ; $4FDD: $8F
    nop                                           ; $4FDE: $00
    nop                                           ; $4FDF: $00
    rst  $38                                      ; $4FE0: $FF
    rst  $38                                      ; $4FE1: $FF
    ld   a, a                                     ; $4FE2: $7F
    ld   a, a                                     ; $4FE3: $7F
    ccf                                           ; $4FE4: $3F
    ccf                                           ; $4FE5: $3F
    rst  $38                                      ; $4FE6: $FF
    rra                                           ; $4FE7: $1F
    rst  $38                                      ; $4FE8: $FF
    rrca                                          ; $4FE9: $0F
    rst  $38                                      ; $4FEA: $FF
    inc  bc                                       ; $4FEB: $03
    rst  $38                                      ; $4FEC: $FF
    rst  $38                                      ; $4FED: $FF
    rst  $38                                      ; $4FEE: $FF
    rst  $38                                      ; $4FEF: $FF
    nop                                           ; $4FF0: $00
    nop                                           ; $4FF1: $00
    add  b                                        ; $4FF2: $80
    add  b                                        ; $4FF3: $80
    ret  nz                                       ; $4FF4: $C0

    ret  nz                                       ; $4FF5: $C0

    ldh  [$FFE0], a                               ; $4FF6: $E0 $E0
    ldh  a, [$FFF0]                               ; $4FF8: $F0 $F0
    DB   $FC                                      ; $4FFA: $FC
    DB   $FC                                      ; $4FFB: $FC
    nop                                           ; $4FFC: $00
    nop                                           ; $4FFD: $00
    nop                                           ; $4FFE: $00
    nop                                           ; $4FFF: $00
    rst  $38                                      ; $5000: $FF
    add  b                                        ; $5001: $80
    sbc  a                                        ; $5002: $9F
    ldh  a, [$FF7F]                               ; $5003: $F0 $7F
    ld   a, b                                     ; $5005: $78
    rra                                           ; $5006: $1F
    ld   e, $07                                   ; $5007: $1E $07
    rlca                                          ; $5009: $07
    nop                                           ; $500A: $00
    nop                                           ; $500B: $00
    nop                                           ; $500C: $00
    nop                                           ; $500D: $00
    nop                                           ; $500E: $00
    nop                                           ; $500F: $00
    add  b                                        ; $5010: $80
    add  b                                        ; $5011: $80
    ldh  a, [rNR10]                               ; $5012: $F0 $10
    ld   hl, sp+$18                               ; $5014: $F8 $18
    cp   $26                                      ; $5016: $FE $26
    rst  $38                                      ; $5018: $FF
    jr   c, @+$01                                 ; $5019: $38 $FF

    ccf                                           ; $501B: $3F
    rst  $38                                      ; $501C: $FF
    ccf                                           ; $501D: $3F
    rst  $38                                      ; $501E: $FF
    ccf                                           ; $501F: $3F
    rst  $38                                      ; $5020: $FF
    ld   bc, $0FF9                                ; $5021: $01 $F9 $0F
    and  $3E                                      ; $5024: $E6 $3E
    ld   hl, sp-$08                               ; $5026: $F8 $F8
    ldh  [$FFE0], a                               ; $5028: $E0 $E0
    nop                                           ; $502A: $00
    nop                                           ; $502B: $00
    nop                                           ; $502C: $00
    nop                                           ; $502D: $00
    nop                                           ; $502E: $00
    nop                                           ; $502F: $00
    ld   bc, $0F01                                ; $5030: $01 $01 $0F
    ld   [$213F], sp                              ; $5033: $08 $3F $21
    rst  $38                                      ; $5036: $FF
    rst  $20                                      ; $5037: $E7
    rst  $38                                      ; $5038: $FF
    rra                                           ; $5039: $1F
    rst  $38                                      ; $503A: $FF
    rst  $38                                      ; $503B: $FF
    rst  $38                                      ; $503C: $FF
    rst  $38                                      ; $503D: $FF
    rst  $38                                      ; $503E: $FF
    rst  $38                                      ; $503F: $FF
    sbc  a                                        ; $5040: $9F
    rst  $38                                      ; $5041: $FF
    ccf                                           ; $5042: $3F
    rst  $38                                      ; $5043: $FF
    ld   a, a                                     ; $5044: $7F
    rst  $38                                      ; $5045: $FF
    ccf                                           ; $5046: $3F
    rst  $38                                      ; $5047: $FF
    cp   a                                        ; $5048: $BF
    rst  $38                                      ; $5049: $FF
    rst  $18                                      ; $504A: $DF
    ld   a, a                                     ; $504B: $7F
    rst  $28                                      ; $504C: $EF
    ccf                                           ; $504D: $3F
    rst  $28                                      ; $504E: $EF
    ccf                                           ; $504F: $3F
    ldh  a, [$FF80]                               ; $5050: $F0 $80
    ldh  [rP1], a                                 ; $5052: $E0 $00
    ret  nz                                       ; $5054: $C0

    nop                                           ; $5055: $00
    ldh  [rLCDC], a                               ; $5056: $E0 $40
    ldh  [$FF80], a                               ; $5058: $E0 $80
    ld   [hl], b                                  ; $505A: $70
    ld   b, b                                     ; $505B: $40
    jr   c, @+$22                                 ; $505C: $38 $20

    jr   c, jr_017_5080                           ; $505E: $38 $20

    rst  $38                                      ; $5060: $FF
    rst  $38                                      ; $5061: $FF
    rst  $38                                      ; $5062: $FF
    rst  $38                                      ; $5063: $FF
    rst  $38                                      ; $5064: $FF
    rst  $38                                      ; $5065: $FF
    rst  $38                                      ; $5066: $FF
    rst  $38                                      ; $5067: $FF
    rst  $38                                      ; $5068: $FF
    rst  $38                                      ; $5069: $FF
    rst  $38                                      ; $506A: $FF
    rst  $38                                      ; $506B: $FF
    cp   $FF                                      ; $506C: $FE $FF
    DB   $FC                                      ; $506E: $FC
    rst  $38                                      ; $506F: $FF
    nop                                           ; $5070: $00
    nop                                           ; $5071: $00
    nop                                           ; $5072: $00
    nop                                           ; $5073: $00
    nop                                           ; $5074: $00
    nop                                           ; $5075: $00
    nop                                           ; $5076: $00
    nop                                           ; $5077: $00
    nop                                           ; $5078: $00
    nop                                           ; $5079: $00
    nop                                           ; $507A: $00
    nop                                           ; $507B: $00
    ld   bc, $0201                                ; $507C: $01 $01 $02
    inc  bc                                       ; $507F: $03

jr_017_5080:
    rst  $30                                      ; $5080: $F7
    rrca                                          ; $5081: $0F
    rst  $30                                      ; $5082: $F7
    rrca                                          ; $5083: $0F
    rst  $30                                      ; $5084: $F7
    rra                                           ; $5085: $1F
    rst  $30                                      ; $5086: $F7
    rra                                           ; $5087: $1F
    rst  $30                                      ; $5088: $F7
    rra                                           ; $5089: $1F
    rst  $30                                      ; $508A: $F7
    rra                                           ; $508B: $1F
    rst  $20                                      ; $508C: $E7
    ccf                                           ; $508D: $3F
    rst  $28                                      ; $508E: $EF
    ccf                                           ; $508F: $3F
    inc  c                                        ; $5090: $0C
    nop                                           ; $5091: $00
    inc  c                                        ; $5092: $0C
    nop                                           ; $5093: $00
    inc  e                                        ; $5094: $1C
    DB   $10                                      ; $5095: $10
    inc  e                                        ; $5096: $1C
    DB   $10                                      ; $5097: $10
    inc  e                                        ; $5098: $1C
    DB   $10                                      ; $5099: $10
    inc  e                                        ; $509A: $1C
    DB   $10                                      ; $509B: $10
    inc  a                                        ; $509C: $3C

jr_017_509D:
    jr   z, jr_017_50D7                           ; $509D: $28 $38

    jr   nz, jr_017_509D                          ; $509F: $20 $FC

    rst  $38                                      ; $50A1: $FF
    ld   hl, sp-$01                               ; $50A2: $F8 $FF
    ret  nz                                       ; $50A4: $C0

    rst  $38                                      ; $50A5: $FF
    add  b                                        ; $50A6: $80
    rst  $38                                      ; $50A7: $FF
    add  b                                        ; $50A8: $80
    rst  $38                                      ; $50A9: $FF
    add  b                                        ; $50AA: $80
    rst  $38                                      ; $50AB: $FF
    ldh  [rIE], a                                 ; $50AC: $E0 $FF
    ldh  a, [c]                                   ; $50AE: $F2
    rst  $38                                      ; $50AF: $FF
    ld   [bc], a                                  ; $50B0: $02
    inc  bc                                       ; $50B1: $03

jr_017_50B2:
    inc  b                                        ; $50B2: $04

jr_017_50B3:
    rlca                                          ; $50B3: $07

jr_017_50B4:
    jr   c, jr_017_50F5                           ; $50B4: $38 $3F

    ld   h, b                                     ; $50B6: $60
    ld   a, a                                     ; $50B7: $7F
    ld   b, e                                     ; $50B8: $43
    ld   a, a                                     ; $50B9: $7F
    ld   b, b                                     ; $50BA: $40
    ld   a, a                                     ; $50BB: $7F
    nop                                           ; $50BC: $00
    ccf                                           ; $50BD: $3F
    ld   bc, $1F1F                                ; $50BE: $01 $1F $1F
    rst  $38                                      ; $50C1: $FF
    ld   e, a                                     ; $50C2: $5F
    rst  $38                                      ; $50C3: $FF
    ccf                                           ; $50C4: $3F
    rst  $38                                      ; $50C5: $FF
    ld   a, a                                     ; $50C6: $7F
    rst  $38                                      ; $50C7: $FF
    ccf                                           ; $50C8: $3F
    rst  $38                                      ; $50C9: $FF
    ccf                                           ; $50CA: $3F
    rst  $38                                      ; $50CB: $FF
    ld   a, a                                     ; $50CC: $7F
    rst  $38                                      ; $50CD: $FF
    rst  $38                                      ; $50CE: $FF
    rst  $38                                      ; $50CF: $FF
    jr   nz, jr_017_50B2                          ; $50D0: $20 $E0

    jr   nz, jr_017_50B4                          ; $50D2: $20 $E0

    ld   b, b                                     ; $50D4: $40
    ret  nz                                       ; $50D5: $C0

    add  b                                        ; $50D6: $80

jr_017_50D7:
    add  b                                        ; $50D7: $80
    ld   b, b                                     ; $50D8: $40
    ret  nz                                       ; $50D9: $C0

    ld   b, b                                     ; $50DA: $40
    ret  nz                                       ; $50DB: $C0

    add  b                                        ; $50DC: $80
    add  b                                        ; $50DD: $80
    nop                                           ; $50DE: $00
    nop                                           ; $50DF: $00
    nop                                           ; $50E0: $00
    rst  $38                                      ; $50E1: $FF
    nop                                           ; $50E2: $00
    rst  $38                                      ; $50E3: $FF
    rlca                                          ; $50E4: $07
    rst  $38                                      ; $50E5: $FF
    rra                                           ; $50E6: $1F
    rst  $38                                      ; $50E7: $FF
    ld   a, a                                     ; $50E8: $7F
    rst  $38                                      ; $50E9: $FF
    rst  $38                                      ; $50EA: $FF
    rst  $38                                      ; $50EB: $FF
    rst  $38                                      ; $50EC: $FF
    rst  $38                                      ; $50ED: $FF
    rst  $38                                      ; $50EE: $FF
    rst  $38                                      ; $50EF: $FF
    nop                                           ; $50F0: $00
    nop                                           ; $50F1: $00
    nop                                           ; $50F2: $00
    nop                                           ; $50F3: $00
    nop                                           ; $50F4: $00

jr_017_50F5:
    nop                                           ; $50F5: $00
    nop                                           ; $50F6: $00
    nop                                           ; $50F7: $00
    nop                                           ; $50F8: $00
    nop                                           ; $50F9: $00
    nop                                           ; $50FA: $00
    nop                                           ; $50FB: $00
    nop                                           ; $50FC: $00
    nop                                           ; $50FD: $00
    nop                                           ; $50FE: $00
    nop                                           ; $50FF: $00
    nop                                           ; $5100: $00
    rst  $38                                      ; $5101: $FF
    rst  $38                                      ; $5102: $FF
    rst  $38                                      ; $5103: $FF
    rst  $38                                      ; $5104: $FF
    rst  $38                                      ; $5105: $FF
    rst  $38                                      ; $5106: $FF
    rst  $38                                      ; $5107: $FF
    rst  $38                                      ; $5108: $FF
    rst  $38                                      ; $5109: $FF
    rst  $38                                      ; $510A: $FF
    rst  $38                                      ; $510B: $FF
    rst  $38                                      ; $510C: $FF
    rst  $38                                      ; $510D: $FF
    rst  $38                                      ; $510E: $FF
    rst  $38                                      ; $510F: $FF
    nop                                           ; $5110: $00
    nop                                           ; $5111: $00
    nop                                           ; $5112: $00
    nop                                           ; $5113: $00
    nop                                           ; $5114: $00
    nop                                           ; $5115: $00
    nop                                           ; $5116: $00
    nop                                           ; $5117: $00
    nop                                           ; $5118: $00
    nop                                           ; $5119: $00
    nop                                           ; $511A: $00
    nop                                           ; $511B: $00
    nop                                           ; $511C: $00
    nop                                           ; $511D: $00
    nop                                           ; $511E: $00
    nop                                           ; $511F: $00
    ret  z                                        ; $5120: $C8

    jr   c, jr_017_50B3                           ; $5121: $38 $90

    ld   [hl], b                                  ; $5123: $70
    DB   $10                                      ; $5124: $10
    ldh  a, [rNR41]                               ; $5125: $F0 $20
    ldh  [rLCDC], a                               ; $5127: $E0 $40
    ret  nz                                       ; $5129: $C0

    ret  nz                                       ; $512A: $C0

    ret  nz                                       ; $512B: $C0

    ld   b, b                                     ; $512C: $40
    ret  nz                                       ; $512D: $C0

    and  b                                        ; $512E: $A0
    ld   h, b                                     ; $512F: $60
    jr   c, @+$19                                 ; $5130: $38 $17

    ld   [hl], b                                  ; $5132: $70
    rrca                                          ; $5133: $0F
    ldh  a, [$FF2F]                               ; $5134: $F0 $2F
    ldh  [$FF1F], a                               ; $5136: $E0 $1F
    ret  nz                                       ; $5138: $C0

    ccf                                           ; $5139: $3F
    ret  nz                                       ; $513A: $C0

    ccf                                           ; $513B: $3F
    ret  nz                                       ; $513C: $C0

    ccf                                           ; $513D: $3F
    ld   h, b                                     ; $513E: $60
    rra                                           ; $513F: $1F
    nop                                           ; $5140: $00
    nop                                           ; $5141: $00
    nop                                           ; $5142: $00
    nop                                           ; $5143: $00
    nop                                           ; $5144: $00
    ld   bc, $0100                                ; $5145: $01 $00 $01
    ld   bc, $0103                                ; $5148: $01 $03 $01

jr_017_514B:
    inc  de                                       ; $514B: $13
    ld   bc, $0123                                ; $514C: $01 $23 $01
    ld   b, e                                     ; $514F: $43
    nop                                           ; $5150: $00
    rst  $38                                      ; $5151: $FF
    nop                                           ; $5152: $00
    rst  $38                                      ; $5153: $FF
    ld   bc, $01FF                                ; $5154: $01 $FF $01
    rst  $38                                      ; $5157: $FF
    ld   [bc], a                                  ; $5158: $02
    rst  $38                                      ; $5159: $FF
    ld   e, $FF                                   ; $515A: $1E $FF
    ld   a, $E7                                   ; $515C: $3E $E7
    ld   a, [hl]                                  ; $515E: $7E
    rst  $20                                      ; $515F: $E7
    ld   [de], a                                  ; $5160: $12
    ld   a, a                                     ; $5161: $7F
    jr   nc, @+$01                                ; $5162: $30 $FF

    ldh  [rIE], a                                 ; $5164: $E0 $FF
    ret  nz                                       ; $5166: $C0

    rst  $38                                      ; $5167: $FF
    ret  nz                                       ; $5168: $C0

    rst  $38                                      ; $5169: $FF
    ret  nz                                       ; $516A: $C0

    rst  $38                                      ; $516B: $FF
    ret  nz                                       ; $516C: $C0

    rst  $38                                      ; $516D: $FF
    ldh  [rIE], a                                 ; $516E: $E0 $FF
    ld   h, c                                     ; $5170: $61
    rst  $38                                      ; $5171: $FF
    ret  nz                                       ; $5172: $C0

    rst  $38                                      ; $5173: $FF
    nop                                           ; $5174: $00

jr_017_5175:
    rst  $38                                      ; $5175: $FF
    nop                                           ; $5176: $00

jr_017_5177:
    rst  $38                                      ; $5177: $FF
    nop                                           ; $5178: $00

jr_017_5179:
    rst  $38                                      ; $5179: $FF
    nop                                           ; $517A: $00
    rst  $38                                      ; $517B: $FF
    nop                                           ; $517C: $00
    rst  $38                                      ; $517D: $FF
    nop                                           ; $517E: $00
    rst  $38                                      ; $517F: $FF
    nop                                           ; $5180: $00
    add  b                                        ; $5181: $80
    nop                                           ; $5182: $00
    ret  nz                                       ; $5183: $C0

    ld   b, b                                     ; $5184: $40
    ldh  [rP1], a                                 ; $5185: $E0 $00
    ldh  a, [rNR41]                               ; $5187: $F0 $20
    cp   $00                                      ; $5189: $FE $00
    pop  af                                       ; $518B: $F1
    nop                                           ; $518C: $00
    ldh  a, [rP1]                                 ; $518D: $F0 $00
    ldh  a, [$FF80]                               ; $518F: $F0 $80
    rst  $38                                      ; $5191: $FF
    ld   b, b                                     ; $5192: $40
    rst  $38                                      ; $5193: $FF
    jr   nz, @+$01                                ; $5194: $20 $FF

    jr   nc, @+$01                                ; $5196: $30 $FF

    ld   e, $FF                                   ; $5198: $1E $FF
    rra                                           ; $519A: $1F
    rst  $38                                      ; $519B: $FF
    rra                                           ; $519C: $1F
    ld   sp, hl                                   ; $519D: $F9
    rra                                           ; $519E: $1F
    ld   sp, hl                                   ; $519F: $F9
    ldh  [rNR41], a                               ; $51A0: $E0 $20
    ret  nc                                       ; $51A2: $D0

    jr   nc, jr_017_5175                          ; $51A3: $30 $D0

    jr   nc, jr_017_5177                          ; $51A5: $30 $D0

    jr   nc, jr_017_5179                          ; $51A7: $30 $D0

    jr   nc, jr_017_514B                          ; $51A9: $30 $A0

    ld   h, b                                     ; $51AB: $60
    jr   nz, @-$1E                                ; $51AC: $20 $E0

    ld   b, b                                     ; $51AE: $40
    ret  nz                                       ; $51AF: $C0

    jr   nz, jr_017_51D1                          ; $51B0: $20 $1F

    jr   nc, jr_017_51C3                          ; $51B2: $30 $0F

    jr   nc, jr_017_51C5                          ; $51B4: $30 $0F

    jr   nc, jr_017_51C7                          ; $51B6: $30 $0F

    jr   nc, jr_017_51C9                          ; $51B8: $30 $0F

    ld   h, b                                     ; $51BA: $60
    rra                                           ; $51BB: $1F
    ldh  [$FF1F], a                               ; $51BC: $E0 $1F
    ret  nz                                       ; $51BE: $C0

    ccf                                           ; $51BF: $3F
    nop                                           ; $51C0: $00
    ld   b, c                                     ; $51C1: $41
    nop                                           ; $51C2: $00

jr_017_51C3:
    ld   b, b                                     ; $51C3: $40
    nop                                           ; $51C4: $00

jr_017_51C5:
    ld   b, b                                     ; $51C5: $40
    nop                                           ; $51C6: $00

jr_017_51C7:
    jr   nz, jr_017_51C9                          ; $51C7: $20 $00

jr_017_51C9:
    stop                                          ; $51C9: $10 $00
    rlca                                          ; $51CB: $07
    rlca                                          ; $51CC: $07
    rrca                                          ; $51CD: $0F
    rrca                                          ; $51CE: $0F
    rra                                           ; $51CF: $1F
    ld   a, a                                     ; $51D0: $7F

jr_017_51D1:
    rst  $00                                      ; $51D1: $C7
    ld   a, a                                     ; $51D2: $7F
    jp   $C37F                                    ; $51D3: $C3 $7F $C3


    ccf                                           ; $51D6: $3F
    rst  $38                                      ; $51D7: $FF
    rra                                           ; $51D8: $1F
    rst  $38                                      ; $51D9: $FF
    rlca                                          ; $51DA: $07
    rst  $38                                      ; $51DB: $FF
    ld   [$10FF], sp                              ; $51DC: $08 $FF $10
    rst  $38                                      ; $51DF: $FF
    ldh  [rIE], a                                 ; $51E0: $E0 $FF
    nop                                           ; $51E2: $00
    ld   b, b                                     ; $51E3: $40
    nop                                           ; $51E4: $00
    nop                                           ; $51E5: $00
    nop                                           ; $51E6: $00
    nop                                           ; $51E7: $00
    nop                                           ; $51E8: $00
    nop                                           ; $51E9: $00
    nop                                           ; $51EA: $00
    nop                                           ; $51EB: $00
    add  b                                        ; $51EC: $80
    ret  nz                                       ; $51ED: $C0

    rst  $38                                      ; $51EE: $FF
    rst  $38                                      ; $51EF: $FF
    nop                                           ; $51F0: $00
    rst  $38                                      ; $51F1: $FF
    rst  $38                                      ; $51F2: $FF
    rst  $38                                      ; $51F3: $FF
    rst  $38                                      ; $51F4: $FF
    nop                                           ; $51F5: $00
    rst  $38                                      ; $51F6: $FF
    add  b                                        ; $51F7: $80
    rst  $38                                      ; $51F8: $FF
    rst  $38                                      ; $51F9: $FF
    rst  $38                                      ; $51FA: $FF
    rst  $38                                      ; $51FB: $FF
    ld   a, a                                     ; $51FC: $7F
    rst  $38                                      ; $51FD: $FF
    nop                                           ; $51FE: $00
    rst  $38                                      ; $51FF: $FF
    nop                                           ; $5200: $00
    ldh  [rP1], a                                 ; $5201: $E0 $00
    nop                                           ; $5203: $00
    nop                                           ; $5204: $00
    nop                                           ; $5205: $00
    nop                                           ; $5206: $00
    nop                                           ; $5207: $00
    nop                                           ; $5208: $00
    nop                                           ; $5209: $00
    nop                                           ; $520A: $00
    ld   hl, $FEFC                                ; $520B: $21 $FC $FE
    ld   [bc], a                                  ; $520E: $02
    cp   $3F                                      ; $520F: $FE $3F
    ldh  a, [rIE]                                 ; $5211: $F0 $FF
    ldh  [rIE], a                                 ; $5213: $E0 $FF
    ldh  [rIE], a                                 ; $5215: $E0 $FF
    rst  $38                                      ; $5217: $FF
    rst  $38                                      ; $5218: $FF
    rst  $38                                      ; $5219: $FF
    rst  $38                                      ; $521A: $FF
    rst  $38                                      ; $521B: $FF
    ld   [bc], a                                  ; $521C: $02
    rst  $38                                      ; $521D: $FF
    nop                                           ; $521E: $00
    rst  $38                                      ; $521F: $FF
    add  b                                        ; $5220: $80
    add  b                                        ; $5221: $80
    nop                                           ; $5222: $00
    nop                                           ; $5223: $00
    add  b                                        ; $5224: $80
    add  b                                        ; $5225: $80
    add  b                                        ; $5226: $80
    add  b                                        ; $5227: $80
    ld   b, b                                     ; $5228: $40
    ret  nz                                       ; $5229: $C0

    ld   b, b                                     ; $522A: $40
    jp   $CC40                                    ; $522B: $C3 $40 $CC


    ld   b, b                                     ; $522E: $40
    ret  nc                                       ; $522F: $D0

    add  b                                        ; $5230: $80
    ld   a, a                                     ; $5231: $7F
    nop                                           ; $5232: $00
    rst  $38                                      ; $5233: $FF
    add  b                                        ; $5234: $80
    ld   a, a                                     ; $5235: $7F
    add  b                                        ; $5236: $80
    ld   a, a                                     ; $5237: $7F
    ret  nz                                       ; $5238: $C0

    ccf                                           ; $5239: $3F
    jp   $CF3F                                    ; $523A: $C3 $3F $CF


    ld   a, $DF                                   ; $523D: $3E $DF
    inc  a                                        ; $523F: $3C
    rrca                                          ; $5240: $0F
    rra                                           ; $5241: $1F
    rra                                           ; $5242: $1F
    ccf                                           ; $5243: $3F
    rra                                           ; $5244: $1F
    ccf                                           ; $5245: $3F
    rra                                           ; $5246: $1F
    ccf                                           ; $5247: $3F
    rra                                           ; $5248: $1F
    ccf                                           ; $5249: $3F
    rra                                           ; $524A: $1F
    rst  $38                                      ; $524B: $FF
    rra                                           ; $524C: $1F
    ccf                                           ; $524D: $3F
    rrca                                          ; $524E: $0F
    ccf                                           ; $524F: $3F
    DB   $10                                      ; $5250: $10
    rst  $38                                      ; $5251: $FF
    jr   nz, @+$01                                ; $5252: $20 $FF

    jr   nz, @+$01                                ; $5254: $20 $FF

    jr   nz, @+$01                                ; $5256: $20 $FF

    jr   nz, @+$01                                ; $5258: $20 $FF

    ldh  [rIE], a                                 ; $525A: $E0 $FF
    ldh  [$FF3F], a                               ; $525C: $E0 $3F
    ldh  a, [$FF7F]                               ; $525E: $F0 $7F
    DB   $FC                                      ; $5260: $FC
    rst  $38                                      ; $5261: $FF
    ldh  a, [rIE]                                 ; $5262: $F0 $FF
    ldh  [rIE], a                                 ; $5264: $E0 $FF
    ret  nz                                       ; $5266: $C0

    rst  $38                                      ; $5267: $FF
    ret  nz                                       ; $5268: $C0

    rst  $38                                      ; $5269: $FF
    ret  nz                                       ; $526A: $C0

    rst  $38                                      ; $526B: $FF
    ret  nz                                       ; $526C: $C0

    rst  $38                                      ; $526D: $FF
    ret  nz                                       ; $526E: $C0

    rst  $38                                      ; $526F: $FF
    nop                                           ; $5270: $00
    rst  $38                                      ; $5271: $FF
    nop                                           ; $5272: $00
    rst  $38                                      ; $5273: $FF
    nop                                           ; $5274: $00
    rst  $38                                      ; $5275: $FF
    nop                                           ; $5276: $00
    rst  $38                                      ; $5277: $FF
    nop                                           ; $5278: $00
    rst  $38                                      ; $5279: $FF
    nop                                           ; $527A: $00
    rst  $38                                      ; $527B: $FF
    nop                                           ; $527C: $00
    rst  $38                                      ; $527D: $FF
    nop                                           ; $527E: $00
    rst  $38                                      ; $527F: $FF
    nop                                           ; $5280: $00
    rst  $38                                      ; $5281: $FF
    ld   bc, $00FF                                ; $5282: $01 $FF $00
    rst  $38                                      ; $5285: $FF
    nop                                           ; $5286: $00
    rst  $38                                      ; $5287: $FF
    nop                                           ; $5288: $00
    rst  $38                                      ; $5289: $FF
    nop                                           ; $528A: $00
    rst  $38                                      ; $528B: $FF
    ld   bc, $01FF                                ; $528C: $01 $FF $01
    rst  $38                                      ; $528F: $FF
    ld   bc, $00FF                                ; $5290: $01 $FF $00
    rst  $38                                      ; $5293: $FF
    nop                                           ; $5294: $00
    rst  $38                                      ; $5295: $FF
    nop                                           ; $5296: $00
    rst  $38                                      ; $5297: $FF
    nop                                           ; $5298: $00
    rst  $38                                      ; $5299: $FF
    nop                                           ; $529A: $00
    rst  $38                                      ; $529B: $FF
    nop                                           ; $529C: $00
    rst  $38                                      ; $529D: $FF
    nop                                           ; $529E: $00
    rst  $38                                      ; $529F: $FF
    rst  $38                                      ; $52A0: $FF
    rst  $38                                      ; $52A1: $FF
    rst  $38                                      ; $52A2: $FF
    rst  $38                                      ; $52A3: $FF
    rst  $38                                      ; $52A4: $FF
    rst  $38                                      ; $52A5: $FF
    rst  $38                                      ; $52A6: $FF
    rst  $38                                      ; $52A7: $FF
    rst  $38                                      ; $52A8: $FF
    rst  $38                                      ; $52A9: $FF
    rst  $38                                      ; $52AA: $FF
    rst  $38                                      ; $52AB: $FF
    cp   $FF                                      ; $52AC: $FE $FF
    ld   hl, sp-$02                               ; $52AE: $F8 $FE
    nop                                           ; $52B0: $00
    nop                                           ; $52B1: $00
    nop                                           ; $52B2: $00
    nop                                           ; $52B3: $00
    nop                                           ; $52B4: $00
    nop                                           ; $52B5: $00
    nop                                           ; $52B6: $00
    nop                                           ; $52B7: $00
    nop                                           ; $52B8: $00
    nop                                           ; $52B9: $00
    nop                                           ; $52BA: $00
    nop                                           ; $52BB: $00
    ld   bc, $0701                                ; $52BC: $01 $01 $07
    rlca                                          ; $52BF: $07
    rst  $38                                      ; $52C0: $FF
    rst  $38                                      ; $52C1: $FF
    rst  $38                                      ; $52C2: $FF
    rst  $38                                      ; $52C3: $FF
    rst  $38                                      ; $52C4: $FF
    rst  $38                                      ; $52C5: $FF
    ldh  a, [rIE]                                 ; $52C6: $F0 $FF
    add  b                                        ; $52C8: $80
    ldh  a, [rP1]                                 ; $52C9: $F0 $00
    add  b                                        ; $52CB: $80
    nop                                           ; $52CC: $00
    nop                                           ; $52CD: $00
    nop                                           ; $52CE: $00
    nop                                           ; $52CF: $00
    nop                                           ; $52D0: $00
    nop                                           ; $52D1: $00
    nop                                           ; $52D2: $00
    nop                                           ; $52D3: $00
    nop                                           ; $52D4: $00
    nop                                           ; $52D5: $00
    rrca                                          ; $52D6: $0F
    rrca                                          ; $52D7: $0F
    ld   a, a                                     ; $52D8: $7F
    ld   a, b                                     ; $52D9: $78
    rst  $38                                      ; $52DA: $FF
    ret  nz                                       ; $52DB: $C0

    rst  $38                                      ; $52DC: $FF
    nop                                           ; $52DD: $00
    rst  $38                                      ; $52DE: $FF
    nop                                           ; $52DF: $00
    sub  b                                        ; $52E0: $90
    ld   a, a                                     ; $52E1: $7F
    jr   nz, @+$01                                ; $52E2: $20 $FF

    ld   b, b                                     ; $52E4: $40
    rst  $38                                      ; $52E5: $FF
    add  b                                        ; $52E6: $80
    rst  $38                                      ; $52E7: $FF
    ld   b, b                                     ; $52E8: $40
    rst  $38                                      ; $52E9: $FF
    and  e                                        ; $52EA: $A3
    ld   a, a                                     ; $52EB: $7F
    sbc  a                                        ; $52EC: $9F
    ld   a, a                                     ; $52ED: $7F
    ld   h, e                                     ; $52EE: $63
    DB   $FC                                      ; $52EF: $FC
    ld   [hl], b                                  ; $52F0: $70
    nop                                           ; $52F1: $00
    ldh  [rP1], a                                 ; $52F2: $E0 $00
    ret  nz                                       ; $52F4: $C0

    nop                                           ; $52F5: $00
    add  b                                        ; $52F6: $80
    nop                                           ; $52F7: $00
    ret  nz                                       ; $52F8: $C0

    nop                                           ; $52F9: $00
    ld   l, a                                     ; $52FA: $6F
    inc  c                                        ; $52FB: $0C
    ld   a, a                                     ; $52FC: $7F
    ld   h, b                                     ; $52FD: $60
    ld   hl, sp-$68                               ; $52FE: $F8 $98
    add  b                                        ; $5300: $80
    ld   a, a                                     ; $5301: $7F
    DB   $10                                      ; $5302: $10
    rst  $28                                      ; $5303: $EF
    ld   h, b                                     ; $5304: $60
    sbc  a                                        ; $5305: $9F
    ld   h, b                                     ; $5306: $60
    sbc  a                                        ; $5307: $9F
    nop                                           ; $5308: $00
    rst  $38                                      ; $5309: $FF
    add  b                                        ; $530A: $80
    rst  $38                                      ; $530B: $FF
    ld   sp, hl                                   ; $530C: $F9
    rst  $38                                      ; $530D: $FF
    and  $1F                                      ; $530E: $E6 $1F
    ldh  a, [$FFF0]                               ; $5310: $F0 $F0
    ld   [hl], b                                  ; $5312: $70
    ld   [hl], b                                  ; $5313: $70
    ld   h, b                                     ; $5314: $60
    ld   h, b                                     ; $5315: $60
    ld   h, b                                     ; $5316: $60
    ld   h, b                                     ; $5317: $60
    nop                                           ; $5318: $00
    nop                                           ; $5319: $00
    ldh  [$FF60], a                               ; $531A: $E0 $60
    DB   $FC                                      ; $531C: $FC
    inc  b                                        ; $531D: $04
    rrca                                          ; $531E: $0F
    add  hl, bc                                   ; $531F: $09
    nop                                           ; $5320: $00
    rst  $38                                      ; $5321: $FF
    nop                                           ; $5322: $00
    rst  $38                                      ; $5323: $FF
    rlca                                          ; $5324: $07
    rst  $38                                      ; $5325: $FF
    rra                                           ; $5326: $1F
    rst  $38                                      ; $5327: $FF
    ld   a, a                                     ; $5328: $7F
    rst  $38                                      ; $5329: $FF
    rst  $38                                      ; $532A: $FF
    rst  $38                                      ; $532B: $FF
    rst  $38                                      ; $532C: $FF
    rst  $38                                      ; $532D: $FF
    ld   a, a                                     ; $532E: $7F
    rst  $38                                      ; $532F: $FF
    nop                                           ; $5330: $00
    nop                                           ; $5331: $00
    nop                                           ; $5332: $00
    nop                                           ; $5333: $00
    nop                                           ; $5334: $00
    nop                                           ; $5335: $00
    nop                                           ; $5336: $00
    nop                                           ; $5337: $00
    nop                                           ; $5338: $00
    nop                                           ; $5339: $00
    jr   jr_017_533C                              ; $533A: $18 $00

jr_017_533C:
    jr   nz, jr_017_533E                          ; $533C: $20 $00

jr_017_533E:
    ret  nz                                       ; $533E: $C0

    add  b                                        ; $533F: $80
    cp   $01                                      ; $5340: $FE $01
    DB   $FD                                      ; $5342: $FD
    inc  bc                                       ; $5343: $03
    di                                            ; $5344: $F3

jr_017_5345:
    inc  c                                        ; $5345: $0C
    rst  $20                                      ; $5346: $E7
    jr   jr_017_5345                              ; $5347: $18 $FC

    inc  bc                                       ; $5349: $03
    rst  $38                                      ; $534A: $FF
    nop                                           ; $534B: $00
    rst  $38                                      ; $534C: $FF
    nop                                           ; $534D: $00
    rst  $38                                      ; $534E: $FF
    nop                                           ; $534F: $00
    ld   bc, $0200                                ; $5350: $01 $00 $02
    ld   bc, $030F                                ; $5353: $01 $0F $03
    rra                                           ; $5356: $1F
    rlca                                          ; $5357: $07
    inc  bc                                       ; $5358: $03
    nop                                           ; $5359: $00
    nop                                           ; $535A: $00
    nop                                           ; $535B: $00
    nop                                           ; $535C: $00
    nop                                           ; $535D: $00
    nop                                           ; $535E: $00
    nop                                           ; $535F: $00
    add  b                                        ; $5360: $80
    and  b                                        ; $5361: $A0
    add  b                                        ; $5362: $80
    ldh  [rP1], a                                 ; $5363: $E0 $00
    ret  nz                                       ; $5365: $C0

    nop                                           ; $5366: $00
    ret  nz                                       ; $5367: $C0

    add  b                                        ; $5368: $80
    add  b                                        ; $5369: $80
    ld   b, b                                     ; $536A: $40
    ret  nz                                       ; $536B: $C0

    and  b                                        ; $536C: $A0
    ld   h, b                                     ; $536D: $60
    and  b                                        ; $536E: $A0
    ld   h, b                                     ; $536F: $60
    cp   a                                        ; $5370: $BF
    ld   [hl], b                                  ; $5371: $70
    rst  $38                                      ; $5372: $FF
    ld   h, b                                     ; $5373: $60
    rst  $38                                      ; $5374: $FF
    ldh  [rIE], a                                 ; $5375: $E0 $FF
    ldh  [rIE], a                                 ; $5377: $E0 $FF
    ld   [hl], b                                  ; $5379: $70
    rst  $38                                      ; $537A: $FF
    jr   nc, jr_017_53FC                          ; $537B: $30 $7F

    jr   jr_017_53FE                              ; $537D: $18 $7F

    inc  e                                        ; $537F: $1C
    rrca                                          ; $5380: $0F
    ccf                                           ; $5381: $3F
    nop                                           ; $5382: $00
    add  b                                        ; $5383: $80
    nop                                           ; $5384: $00
    nop                                           ; $5385: $00
    nop                                           ; $5386: $00
    nop                                           ; $5387: $00
    nop                                           ; $5388: $00
    nop                                           ; $5389: $00
    nop                                           ; $538A: $00
    nop                                           ; $538B: $00
    nop                                           ; $538C: $00
    nop                                           ; $538D: $00
    nop                                           ; $538E: $00
    nop                                           ; $538F: $00
    ldh  a, [$FF7F]                               ; $5390: $F0 $7F
    rst  $38                                      ; $5392: $FF
    pop  hl                                       ; $5393: $E1
    rst  $38                                      ; $5394: $FF
    ret  nz                                       ; $5395: $C0

    rst  $38                                      ; $5396: $FF
    add  b                                        ; $5397: $80
    rst  $38                                      ; $5398: $FF
    nop                                           ; $5399: $00
    rst  $38                                      ; $539A: $FF
    nop                                           ; $539B: $00
    rst  $38                                      ; $539C: $FF
    nop                                           ; $539D: $00
    rst  $38                                      ; $539E: $FF
    nop                                           ; $539F: $00
    ret  nz                                       ; $53A0: $C0

    rst  $38                                      ; $53A1: $FF
    ret  nz                                       ; $53A2: $C0

    rst  $38                                      ; $53A3: $FF
    jr   nz, @+$3E                                ; $53A4: $20 $3C

    ld   [$0008], sp                              ; $53A6: $08 $08 $00
    nop                                           ; $53A9: $00
    nop                                           ; $53AA: $00
    nop                                           ; $53AB: $00
    nop                                           ; $53AC: $00
    nop                                           ; $53AD: $00
    nop                                           ; $53AE: $00
    nop                                           ; $53AF: $00
    nop                                           ; $53B0: $00
    rst  $38                                      ; $53B1: $FF
    nop                                           ; $53B2: $00
    rst  $38                                      ; $53B3: $FF
    jp   $F77E                                    ; $53B4: $C3 $7E $F7


    inc  a                                        ; $53B7: $3C
    rst  $38                                      ; $53B8: $FF
    jr   @+$01                                    ; $53B9: $18 $FF

    ld   [$00FF], sp                              ; $53BB: $08 $FF $00
    rst  $38                                      ; $53BE: $FF
    nop                                           ; $53BF: $00
    nop                                           ; $53C0: $00
    rst  $38                                      ; $53C1: $FF
    nop                                           ; $53C2: $00
    ld   bc, $0000                                ; $53C3: $01 $00 $00

jr_017_53C6:
    nop                                           ; $53C6: $00
    nop                                           ; $53C7: $00
    nop                                           ; $53C8: $00
    nop                                           ; $53C9: $00
    nop                                           ; $53CA: $00
    nop                                           ; $53CB: $00
    nop                                           ; $53CC: $00
    nop                                           ; $53CD: $00
    nop                                           ; $53CE: $00
    nop                                           ; $53CF: $00
    ld   bc, $FFFF                                ; $53D0: $01 $FF $FF
    add  a                                        ; $53D3: $87
    rst  $38                                      ; $53D4: $FF
    ld   bc, $00FF                                ; $53D5: $01 $FF $00
    rst  $38                                      ; $53D8: $FF
    nop                                           ; $53D9: $00
    rst  $38                                      ; $53DA: $FF
    nop                                           ; $53DB: $00
    rst  $38                                      ; $53DC: $FF
    nop                                           ; $53DD: $00
    rst  $38                                      ; $53DE: $FF
    nop                                           ; $53DF: $00
    ld   [hl], b                                  ; $53E0: $70
    ld   hl, sp+$20                               ; $53E1: $F8 $20
    ld   [hl], b                                  ; $53E3: $70
    nop                                           ; $53E4: $00
    jr   nz, jr_017_53F7                          ; $53E5: $20 $10

    nop                                           ; $53E7: $00
    ld   [$0400], sp                              ; $53E8: $08 $00 $04
    nop                                           ; $53EB: $00
    nop                                           ; $53EC: $00
    nop                                           ; $53ED: $00
    nop                                           ; $53EE: $00
    nop                                           ; $53EF: $00
    adc  a                                        ; $53F0: $8F
    adc  h                                        ; $53F1: $8C
    rst  $18                                      ; $53F2: $DF
    ld   e, b                                     ; $53F3: $58
    rst  $38                                      ; $53F4: $FF
    inc  a                                        ; $53F5: $3C
    rst  $38                                      ; $53F6: $FF

jr_017_53F7:
    inc  e                                        ; $53F7: $1C
    rst  $38                                      ; $53F8: $FF
    inc  c                                        ; $53F9: $0C

jr_017_53FA:
    rst  $38                                      ; $53FA: $FF
    inc  c                                        ; $53FB: $0C

jr_017_53FC:
    rst  $38                                      ; $53FC: $FF
    inc  b                                        ; $53FD: $04

jr_017_53FE:
    rst  $38                                      ; $53FE: $FF
    nop                                           ; $53FF: $00
    rst  $38                                      ; $5400: $FF
    inc  bc                                       ; $5401: $03
    cp   $07                                      ; $5402: $FE $07
    DB   $FD                                      ; $5404: $FD
    ld   c, $F3                                   ; $5405: $0E $F3
    inc  e                                        ; $5407: $1C
    rst  $18                                      ; $5408: $DF
    jr   nc, jr_017_53FA                          ; $5409: $30 $EF

    jr   nc, jr_017_53C6                          ; $540B: $30 $B9

    ld   h, [hl]                                  ; $540D: $66
    rst  $18                                      ; $540E: $DF
    ld   h, b                                     ; $540F: $60
    inc  bc                                       ; $5410: $03
    nop                                           ; $5411: $00
    ld   b, $00                                   ; $5412: $06 $00
    inc  c                                        ; $5414: $0C
    nop                                           ; $5415: $00
    jr   jr_017_5420                              ; $5416: $18 $08

    jr   nc, jr_017_543A                          ; $5418: $30 $20

    jr   nz, jr_017_541C                          ; $541A: $20 $00

jr_017_541C:
    ld   h, [hl]                                  ; $541C: $66
    ld   b, [hl]                                  ; $541D: $46
    ld   b, b                                     ; $541E: $40
    nop                                           ; $541F: $00

jr_017_5420:
    ccf                                           ; $5420: $3F
    ret  nz                                       ; $5421: $C0

    rst  $38                                      ; $5422: $FF
    nop                                           ; $5423: $00
    rst  $38                                      ; $5424: $FF
    nop                                           ; $5425: $00
    rst  $38                                      ; $5426: $FF
    nop                                           ; $5427: $00
    rst  $38                                      ; $5428: $FF
    nop                                           ; $5429: $00
    rst  $38                                      ; $542A: $FF
    nop                                           ; $542B: $00
    rst  $38                                      ; $542C: $FF
    nop                                           ; $542D: $00
    pop  af                                       ; $542E: $F1
    ld   c, $80                                   ; $542F: $0E $80
    add  b                                        ; $5431: $80
    nop                                           ; $5432: $00
    nop                                           ; $5433: $00
    nop                                           ; $5434: $00
    nop                                           ; $5435: $00
    nop                                           ; $5436: $00
    nop                                           ; $5437: $00
    nop                                           ; $5438: $00
    nop                                           ; $5439: $00

jr_017_543A:
    nop                                           ; $543A: $00
    nop                                           ; $543B: $00
    nop                                           ; $543C: $00
    nop                                           ; $543D: $00
    inc  b                                        ; $543E: $04
    inc  b                                        ; $543F: $04
    ei                                            ; $5440: $FB
    rlca                                          ; $5441: $07
    cp   $01                                      ; $5442: $FE $01
    rst  $38                                      ; $5444: $FF
    nop                                           ; $5445: $00
    rst  $38                                      ; $5446: $FF
    nop                                           ; $5447: $00
    rst  $38                                      ; $5448: $FF
    nop                                           ; $5449: $00
    rst  $38                                      ; $544A: $FF
    nop                                           ; $544B: $00
    rst  $38                                      ; $544C: $FF
    nop                                           ; $544D: $00
    rst  $38                                      ; $544E: $FF
    nop                                           ; $544F: $00
    rlca                                          ; $5450: $07
    inc  b                                        ; $5451: $04
    ld   bc, $0001                                ; $5452: $01 $01 $00
    nop                                           ; $5455: $00
    nop                                           ; $5456: $00
    nop                                           ; $5457: $00
    nop                                           ; $5458: $00
    nop                                           ; $5459: $00
    nop                                           ; $545A: $00
    nop                                           ; $545B: $00
    nop                                           ; $545C: $00
    nop                                           ; $545D: $00
    nop                                           ; $545E: $00
    nop                                           ; $545F: $00
    rst  $38                                      ; $5460: $FF
    rst  $38                                      ; $5461: $FF
    rst  $38                                      ; $5462: $FF
    rst  $38                                      ; $5463: $FF
    ld   a, a                                     ; $5464: $7F
    rst  $38                                      ; $5465: $FF
    ccf                                           ; $5466: $3F
    rst  $38                                      ; $5467: $FF
    cp   a                                        ; $5468: $BF
    ld   a, a                                     ; $5469: $7F
    rst  $10                                      ; $546A: $D7
    ccf                                           ; $546B: $3F
    rst  $28                                      ; $546C: $EF

jr_017_546D:
    rra                                           ; $546D: $1F
    DB   $EB                                      ; $546E: $EB

jr_017_546F:
    rra                                           ; $546F: $1F
    jr   jr_017_5472                              ; $5470: $18 $00

jr_017_5472:
    and  b                                        ; $5472: $A0
    nop                                           ; $5473: $00
    ret  nz                                       ; $5474: $C0

jr_017_5475:
    add  b                                        ; $5475: $80
    ld   l, h                                     ; $5476: $6C
    ld   b, b                                     ; $5477: $40
    jr   nc, jr_017_547A                          ; $5478: $30 $00

jr_017_547A:
    jr   @+$0A                                    ; $547A: $18 $08

    jr   jr_017_548E                              ; $547C: $18 $10

    inc  c                                        ; $547E: $0C
    inc  b                                        ; $547F: $04
    ret  nc                                       ; $5480: $D0

    jr   nc, @-$2E                                ; $5481: $30 $D0

    jr   nc, jr_017_546D                          ; $5483: $30 $E8

    jr   jr_017_546F                              ; $5485: $18 $E8

    jr   @-$16                                    ; $5487: $18 $E8

    jr   jr_017_5475                              ; $5489: $18 $EA

    inc  e                                        ; $548B: $1C
    add  sp, $1B                                  ; $548C: $E8 $1B

jr_017_548E:
    ret  z                                        ; $548E: $C8

    jr   c, jr_017_54D0                           ; $548F: $38 $3F

    inc  c                                        ; $5491: $0C
    ccf                                           ; $5492: $3F
    rrca                                          ; $5493: $0F
    rra                                           ; $5494: $1F
    rlca                                          ; $5495: $07
    rra                                           ; $5496: $1F
    rlca                                          ; $5497: $07
    rra                                           ; $5498: $1F
    rlca                                          ; $5499: $07
    rra                                           ; $549A: $1F
    rlca                                          ; $549B: $07
    dec  de                                       ; $549C: $1B
    rlca                                          ; $549D: $07
    jr   c, jr_017_54A7                           ; $549E: $38 $07

    nop                                           ; $54A0: $00
    nop                                           ; $54A1: $00
    nop                                           ; $54A2: $00
    nop                                           ; $54A3: $00
    nop                                           ; $54A4: $00
    nop                                           ; $54A5: $00
    nop                                           ; $54A6: $00

jr_017_54A7:
    nop                                           ; $54A7: $00
    nop                                           ; $54A8: $00
    nop                                           ; $54A9: $00
    nop                                           ; $54AA: $00
    nop                                           ; $54AB: $00
    nop                                           ; $54AC: $00
    ret  nz                                       ; $54AD: $C0

    nop                                           ; $54AE: $00
    jr   nz, @+$01                                ; $54AF: $20 $FF

    ld   b, b                                     ; $54B1: $40
    rst  $38                                      ; $54B2: $FF
    ldh  a, [rIE]                                 ; $54B3: $F0 $FF
    DB   $FC                                      ; $54B5: $FC
    rst  $38                                      ; $54B6: $FF
    rst  $38                                      ; $54B7: $FF
    rst  $38                                      ; $54B8: $FF
    rst  $38                                      ; $54B9: $FF
    rst  $38                                      ; $54BA: $FF
    rst  $38                                      ; $54BB: $FF
    rst  $38                                      ; $54BC: $FF
    rst  $38                                      ; $54BD: $FF
    ccf                                           ; $54BE: $3F
    rst  $38                                      ; $54BF: $FF
    nop                                           ; $54C0: $00
    nop                                           ; $54C1: $00
    nop                                           ; $54C2: $00
    nop                                           ; $54C3: $00
    nop                                           ; $54C4: $00
    nop                                           ; $54C5: $00
    nop                                           ; $54C6: $00
    nop                                           ; $54C7: $00
    nop                                           ; $54C8: $00
    nop                                           ; $54C9: $00
    nop                                           ; $54CA: $00
    nop                                           ; $54CB: $00
    nop                                           ; $54CC: $00
    nop                                           ; $54CD: $00
    nop                                           ; $54CE: $00
    nop                                           ; $54CF: $00

jr_017_54D0:
    rst  $38                                      ; $54D0: $FF
    nop                                           ; $54D1: $00
    rst  $38                                      ; $54D2: $FF
    rlca                                          ; $54D3: $07
    rst  $38                                      ; $54D4: $FF
    rra                                           ; $54D5: $1F
    rst  $38                                      ; $54D6: $FF
    rst  $38                                      ; $54D7: $FF
    rst  $38                                      ; $54D8: $FF
    rst  $38                                      ; $54D9: $FF
    rst  $38                                      ; $54DA: $FF
    rst  $38                                      ; $54DB: $FF
    rst  $38                                      ; $54DC: $FF
    rst  $38                                      ; $54DD: $FF
    rst  $38                                      ; $54DE: $FF
    rst  $38                                      ; $54DF: $FF
    nop                                           ; $54E0: $00
    nop                                           ; $54E1: $00
    nop                                           ; $54E2: $00
    nop                                           ; $54E3: $00
    nop                                           ; $54E4: $00
    nop                                           ; $54E5: $00
    nop                                           ; $54E6: $00
    nop                                           ; $54E7: $00
    nop                                           ; $54E8: $00
    nop                                           ; $54E9: $00
    nop                                           ; $54EA: $00
    nop                                           ; $54EB: $00
    nop                                           ; $54EC: $00
    nop                                           ; $54ED: $00
    jr   nz, @+$42                                ; $54EE: $20 $40

    rst  $38                                      ; $54F0: $FF
    nop                                           ; $54F1: $00
    rst  $38                                      ; $54F2: $FF
    ld   bc, $FFFF                                ; $54F3: $01 $FF $FF
    rst  $38                                      ; $54F6: $FF
    rst  $38                                      ; $54F7: $FF
    rst  $38                                      ; $54F8: $FF
    rst  $38                                      ; $54F9: $FF
    rst  $38                                      ; $54FA: $FF
    rst  $38                                      ; $54FB: $FF
    rst  $38                                      ; $54FC: $FF
    rst  $38                                      ; $54FD: $FF
    rst  $38                                      ; $54FE: $FF
    rst  $38                                      ; $54FF: $FF
    adc  a                                        ; $5500: $8F
    ldh  a, [$FF8D]                               ; $5501: $F0 $8D
    di                                            ; $5503: $F3
    adc  a                                        ; $5504: $8F
    or   $8E                                      ; $5505: $F6 $8E
    DB   $F4                                      ; $5507: $F4
    adc  a                                        ; $5508: $8F
    or   $8F                                      ; $5509: $F6 $8F
    di                                            ; $550B: $F3
    adc  [hl]                                     ; $550C: $8E
    pop  af                                       ; $550D: $F1
    adc  a                                        ; $550E: $8F
    ldh  a, [$FFF0]                               ; $550F: $F0 $F0
    ld   h, b                                     ; $5511: $60
    di                                            ; $5512: $F3
    ld   h, d                                     ; $5513: $62
    or   $61                                      ; $5514: $F6 $61
    DB   $F4                                      ; $5516: $F4
    ld   h, e                                     ; $5517: $63
    or   $61                                      ; $5518: $F6 $61
    di                                            ; $551A: $F3
    ld   h, b                                     ; $551B: $60
    pop  af                                       ; $551C: $F1
    ld   h, c                                     ; $551D: $61
    ldh  a, [$FF60]                               ; $551E: $F0 $60
    rst  $38                                      ; $5520: $FF
    ret  nz                                       ; $5521: $C0

    di                                            ; $5522: $F3
    DB   $FC                                      ; $5523: $FC
    dec  a                                        ; $5524: $3D
    ld   c, $06                                   ; $5525: $0E $06
    inc  bc                                       ; $5527: $03
    inc  bc                                       ; $5528: $03
    ld   bc, $01F7                                ; $5529: $01 $F7 $01
    cp   $FF                                      ; $552C: $FE $FF
    add  c                                        ; $552E: $81
    cp   $C0                                      ; $552F: $FE $C0
    nop                                           ; $5531: $00
    ld   hl, sp+$08                               ; $5532: $F8 $08
    ld   c, $F2                                   ; $5534: $0E $F2
    inc  bc                                       ; $5536: $03
    DB   $FD                                      ; $5537: $FD
    ld   bc, $01FE                                ; $5538: $01 $FE $01
    cp   $FF                                      ; $553B: $FE $FF
    ld   bc, $7CFC                                ; $553D: $01 $FC $7C
    push hl                                       ; $5540: $E5
    rra                                           ; $5541: $1F
    push af                                       ; $5542: $F5
    rrca                                          ; $5543: $0F
    push af                                       ; $5544: $F5
    rrca                                          ; $5545: $0F
    rst  $30                                      ; $5546: $F7
    rrca                                          ; $5547: $0F
    rst  $30                                      ; $5548: $F7
    rrca                                          ; $5549: $0F
    push af                                       ; $554A: $F5
    rrca                                          ; $554B: $0F
    push hl                                       ; $554C: $E5
    rra                                           ; $554D: $1F
    rst  $20                                      ; $554E: $E7
    rra                                           ; $554F: $1F
    ld   c, $0A                                   ; $5550: $0E $0A
    ld   c, $0A                                   ; $5552: $0E $0A
    ld   c, $0A                                   ; $5554: $0E $0A
    ld   b, $00                                   ; $5556: $06 $00
    ld   b, $00                                   ; $5558: $06 $00
    ld   b, $02                                   ; $555A: $06 $02
    ld   b, $02                                   ; $555C: $06 $02
    inc  b                                        ; $555E: $04
    nop                                           ; $555F: $00
    rst  $38                                      ; $5560: $FF
    nop                                           ; $5561: $00
    rst  $38                                      ; $5562: $FF
    nop                                           ; $5563: $00
    rst  $38                                      ; $5564: $FF
    nop                                           ; $5565: $00
    rst  $38                                      ; $5566: $FF
    nop                                           ; $5567: $00
    rst  $38                                      ; $5568: $FF
    nop                                           ; $5569: $00

jr_017_556A:
    cp   $01                                      ; $556A: $FE $01
    ld   sp, hl                                   ; $556C: $F9
    rlca                                          ; $556D: $07
    DB   $E3                                      ; $556E: $E3
    inc  e                                        ; $556F: $1C
    nop                                           ; $5570: $00
    nop                                           ; $5571: $00
    nop                                           ; $5572: $00
    nop                                           ; $5573: $00
    nop                                           ; $5574: $00
    nop                                           ; $5575: $00
    nop                                           ; $5576: $00
    nop                                           ; $5577: $00
    nop                                           ; $5578: $00
    nop                                           ; $5579: $00
    ld   bc, $0600                                ; $557A: $01 $00 $06
    ld   bc, $031F                                ; $557D: $01 $1F $03
    ret  z                                        ; $5580: $C8

    jr   c, @-$2E                                 ; $5581: $38 $D0

    jr   nc, @-$6E                                ; $5583: $30 $90

    ld   [hl], b                                  ; $5585: $70
    and  b                                        ; $5586: $A0
    ld   h, b                                     ; $5587: $60
    jr   nz, jr_017_556A                          ; $5588: $20 $E0

    ld   b, b                                     ; $558A: $40
    ret  nz                                       ; $558B: $C0

    add  b                                        ; $558C: $80
    add  b                                        ; $558D: $80
    nop                                           ; $558E: $00
    nop                                           ; $558F: $00
    jr   c, jr_017_55A9                           ; $5590: $38 $17

    jr   nc, jr_017_55A3                          ; $5592: $30 $0F

    ld   [hl], b                                  ; $5594: $70
    cpl                                           ; $5595: $2F
    ld   h, b                                     ; $5596: $60
    rra                                           ; $5597: $1F
    ldh  [$FF5F], a                               ; $5598: $E0 $5F
    ret  nz                                       ; $559A: $C0

    cp   a                                        ; $559B: $BF
    add  b                                        ; $559C: $80
    ld   a, a                                     ; $559D: $7F
    nop                                           ; $559E: $00
    rst  $38                                      ; $559F: $FF
    ld   [$0110], sp                              ; $55A0: $08 $10 $01

jr_017_55A3:
    ld   c, $00                                   ; $55A3: $0E $00
    inc  bc                                       ; $55A5: $03
    nop                                           ; $55A6: $00
    nop                                           ; $55A7: $00
    nop                                           ; $55A8: $00

jr_017_55A9:
    nop                                           ; $55A9: $00
    nop                                           ; $55AA: $00
    nop                                           ; $55AB: $00
    nop                                           ; $55AC: $00
    nop                                           ; $55AD: $00
    nop                                           ; $55AE: $00
    nop                                           ; $55AF: $00
    rra                                           ; $55B0: $1F
    rst  $38                                      ; $55B1: $FF
    rrca                                          ; $55B2: $0F
    rst  $38                                      ; $55B3: $FF
    inc  bc                                       ; $55B4: $03
    rst  $38                                      ; $55B5: $FF
    nop                                           ; $55B6: $00
    rst  $38                                      ; $55B7: $FF
    nop                                           ; $55B8: $00
    rst  $38                                      ; $55B9: $FF
    nop                                           ; $55BA: $00
    rst  $38                                      ; $55BB: $FF
    nop                                           ; $55BC: $00
    rst  $38                                      ; $55BD: $FF
    nop                                           ; $55BE: $00
    rst  $38                                      ; $55BF: $FF
    ld   bc, $1800                                ; $55C0: $01 $00 $18
    rlca                                          ; $55C3: $07
    nop                                           ; $55C4: $00
    DB   $FC                                      ; $55C5: $FC
    nop                                           ; $55C6: $00
    nop                                           ; $55C7: $00
    nop                                           ; $55C8: $00
    nop                                           ; $55C9: $00
    nop                                           ; $55CA: $00
    nop                                           ; $55CB: $00
    nop                                           ; $55CC: $00
    nop                                           ; $55CD: $00
    nop                                           ; $55CE: $00
    nop                                           ; $55CF: $00
    rst  $38                                      ; $55D0: $FF
    rst  $38                                      ; $55D1: $FF
    rst  $38                                      ; $55D2: $FF
    rst  $38                                      ; $55D3: $FF
    DB   $FC                                      ; $55D4: $FC
    rst  $38                                      ; $55D5: $FF
    nop                                           ; $55D6: $00
    rst  $38                                      ; $55D7: $FF
    nop                                           ; $55D8: $00
    rst  $38                                      ; $55D9: $FF
    nop                                           ; $55DA: $00
    rst  $38                                      ; $55DB: $FF
    nop                                           ; $55DC: $00
    rst  $38                                      ; $55DD: $FF
    nop                                           ; $55DE: $00
    rst  $38                                      ; $55DF: $FF
    inc  b                                        ; $55E0: $04
    cp   b                                        ; $55E1: $B8
    nop                                           ; $55E2: $00
    rlca                                          ; $55E3: $07
    nop                                           ; $55E4: $00
    nop                                           ; $55E5: $00
    nop                                           ; $55E6: $00
    nop                                           ; $55E7: $00
    nop                                           ; $55E8: $00
    nop                                           ; $55E9: $00
    nop                                           ; $55EA: $00
    nop                                           ; $55EB: $00
    nop                                           ; $55EC: $00
    nop                                           ; $55ED: $00
    nop                                           ; $55EE: $00
    nop                                           ; $55EF: $00
    cp   a                                        ; $55F0: $BF
    rst  $38                                      ; $55F1: $FF
    rlca                                          ; $55F2: $07
    rst  $38                                      ; $55F3: $FF
    nop                                           ; $55F4: $00
    rst  $38                                      ; $55F5: $FF
    nop                                           ; $55F6: $00
    rst  $38                                      ; $55F7: $FF
    nop                                           ; $55F8: $00
    rst  $38                                      ; $55F9: $FF
    nop                                           ; $55FA: $00
    rst  $38                                      ; $55FB: $FF
    nop                                           ; $55FC: $00
    rst  $38                                      ; $55FD: $FF
    nop                                           ; $55FE: $00
    rst  $38                                      ; $55FF: $FF
    nop                                           ; $5600: $00
    nop                                           ; $5601: $00
    nop                                           ; $5602: $00
    nop                                           ; $5603: $00
    nop                                           ; $5604: $00
    nop                                           ; $5605: $00
    nop                                           ; $5606: $00
    nop                                           ; $5607: $00
    nop                                           ; $5608: $00
    nop                                           ; $5609: $00
    nop                                           ; $560A: $00
    nop                                           ; $560B: $00
    nop                                           ; $560C: $00
    nop                                           ; $560D: $00
    nop                                           ; $560E: $00
    nop                                           ; $560F: $00
    rst  $38                                      ; $5610: $FF
    nop                                           ; $5611: $00
    rst  $38                                      ; $5612: $FF
    nop                                           ; $5613: $00
    rst  $38                                      ; $5614: $FF
    inc  bc                                       ; $5615: $03
    rst  $38                                      ; $5616: $FF
    rrca                                          ; $5617: $0F
    rst  $38                                      ; $5618: $FF
    rra                                           ; $5619: $1F
    rst  $38                                      ; $561A: $FF
    ld   a, a                                     ; $561B: $7F
    rst  $38                                      ; $561C: $FF
    rst  $38                                      ; $561D: $FF
    rst  $38                                      ; $561E: $FF
    rst  $38                                      ; $561F: $FF
    nop                                           ; $5620: $00
    nop                                           ; $5621: $00
    nop                                           ; $5622: $00
    nop                                           ; $5623: $00
    nop                                           ; $5624: $00
    nop                                           ; $5625: $00
    nop                                           ; $5626: $00
    nop                                           ; $5627: $00
    nop                                           ; $5628: $00
    nop                                           ; $5629: $00
    nop                                           ; $562A: $00
    nop                                           ; $562B: $00
    nop                                           ; $562C: $00
    nop                                           ; $562D: $00
    nop                                           ; $562E: $00
    nop                                           ; $562F: $00
    rst  $38                                      ; $5630: $FF
    rra                                           ; $5631: $1F
    rst  $38                                      ; $5632: $FF
    ld   a, a                                     ; $5633: $7F
    rst  $38                                      ; $5634: $FF
    rst  $38                                      ; $5635: $FF
    rst  $38                                      ; $5636: $FF
    rst  $38                                      ; $5637: $FF
    rst  $38                                      ; $5638: $FF
    rst  $38                                      ; $5639: $FF
    rst  $38                                      ; $563A: $FF
    rst  $38                                      ; $563B: $FF
    rst  $38                                      ; $563C: $FF
    rst  $38                                      ; $563D: $FF
    rst  $38                                      ; $563E: $FF
    rst  $38                                      ; $563F: $FF
    rrca                                          ; $5640: $0F
    ldh  a, [$FF1F]                               ; $5641: $F0 $1F
    ldh  [$FF3D], a                               ; $5643: $E0 $3D
    jp   $877F                                    ; $5645: $C3 $7F $87


    DB   $FD                                      ; $5648: $FD
    ld   c, $FE                                   ; $5649: $0E $FE
    add  hl, de                                   ; $564B: $19
    rst  $30                                      ; $564C: $F7
    add  hl, sp                                   ; $564D: $39
    rst  $28                                      ; $564E: $EF
    ld   sp, $E0F0                                ; $564F: $31 $F0 $E0
    ldh  [$FFC0], a                               ; $5652: $E0 $C0
    jp   $8682                                    ; $5654: $C3 $82 $86


    nop                                           ; $5657: $00
    inc  c                                        ; $5658: $0C
    nop                                           ; $5659: $00
    add  hl, de                                   ; $565A: $19
    ld   bc, $0031                                ; $565B: $01 $31 $00
    ld   sp, $BF10                                ; $565E: $31 $10 $BF
    ret  nz                                       ; $5661: $C0

    ld   a, a                                     ; $5662: $7F
    ret  nz                                       ; $5663: $C0

    rst  $18                                      ; $5664: $DF
    ldh  [$FFCF], a                               ; $5665: $E0 $CF
    ld   [hl], b                                  ; $5667: $70
    ld   h, e                                     ; $5668: $63
    DB   $FC                                      ; $5669: $FC
    or   b                                        ; $566A: $B0
    rst  $38                                      ; $566B: $FF
    jr   @+$01                                    ; $566C: $18 $FF

    inc  l                                        ; $566E: $2C
    rst  $38                                      ; $566F: $FF
    ret  nz                                       ; $5670: $C0

    ld   b, b                                     ; $5671: $40
    ret  nz                                       ; $5672: $C0

    add  b                                        ; $5673: $80
    ldh  [rNR41], a                               ; $5674: $E0 $20
    ld   h, b                                     ; $5676: $60
    jr   nz, jr_017_56E9                          ; $5677: $20 $70

    DB   $10                                      ; $5679: $10
    ldh  a, [rLCDC]                               ; $567A: $F0 $40
    ld   hl, sp-$20                               ; $567C: $F8 $E0
    DB   $FC                                      ; $567E: $FC
    ret  nc                                       ; $567F: $D0

    rst  $38                                      ; $5680: $FF
    nop                                           ; $5681: $00
    rst  $38                                      ; $5682: $FF
    nop                                           ; $5683: $00
    rst  $38                                      ; $5684: $FF
    nop                                           ; $5685: $00
    rst  $38                                      ; $5686: $FF
    nop                                           ; $5687: $00
    rst  $38                                      ; $5688: $FF
    nop                                           ; $5689: $00
    rst  $38                                      ; $568A: $FF
    nop                                           ; $568B: $00
    ld   a, a                                     ; $568C: $7F
    ret  nz                                       ; $568D: $C0

    nop                                           ; $568E: $00
    rst  $38                                      ; $568F: $FF
    nop                                           ; $5690: $00
    nop                                           ; $5691: $00
    nop                                           ; $5692: $00
    nop                                           ; $5693: $00
    nop                                           ; $5694: $00
    nop                                           ; $5695: $00
    nop                                           ; $5696: $00
    nop                                           ; $5697: $00
    nop                                           ; $5698: $00
    nop                                           ; $5699: $00
    nop                                           ; $569A: $00
    nop                                           ; $569B: $00
    nop                                           ; $569C: $00
    nop                                           ; $569D: $00
    nop                                           ; $569E: $00
    nop                                           ; $569F: $00
    rst  $38                                      ; $56A0: $FF
    nop                                           ; $56A1: $00
    ei                                            ; $56A2: $FB
    inc  b                                        ; $56A3: $04
    ei                                            ; $56A4: $FB
    inc  b                                        ; $56A5: $04
    DB   $FD                                      ; $56A6: $FD
    ld   b, $FD                                   ; $56A7: $06 $FD
    ld   b, $F9                                   ; $56A9: $06 $F9
    ld   c, $C2                                   ; $56AB: $0E $C2
    ld   a, a                                     ; $56AD: $7F
    ld   bc, $00FF                                ; $56AE: $01 $FF $00
    nop                                           ; $56B1: $00
    inc  b                                        ; $56B2: $04
    inc  b                                        ; $56B3: $04
    inc  b                                        ; $56B4: $04
    inc  b                                        ; $56B5: $04
    inc  b                                        ; $56B6: $04
    nop                                           ; $56B7: $00
    ld   b, $02                                   ; $56B8: $06 $02
    ld   [bc], a                                  ; $56BA: $02
    ld   [bc], a                                  ; $56BB: $02
    ld   [bc], a                                  ; $56BC: $02
    nop                                           ; $56BD: $00
    ld   bc, $C700                                ; $56BE: $01 $00 $C7
    ccf                                           ; $56C1: $3F
    rst  $00                                      ; $56C2: $C7
    cp   a                                        ; $56C3: $BF
    ld   c, e                                     ; $56C4: $4B
    rst  $38                                      ; $56C5: $FF
    cp   a                                        ; $56C6: $BF
    ld   a, a                                     ; $56C7: $7F
    rst  $08                                      ; $56C8: $CF
    ccf                                           ; $56C9: $3F
    ld   [hl], e                                  ; $56CA: $73
    adc  a                                        ; $56CB: $8F
    ld   l, [hl]                                  ; $56CC: $6E
    sub  c                                        ; $56CD: $91
    xor  $91                                      ; $56CE: $EE $91
    inc  c                                        ; $56D0: $0C
    ld   [$088C], sp                              ; $56D1: $08 $8C $08
    ld   c, h                                     ; $56D4: $4C
    inc  b                                        ; $56D5: $04
    jr   c, jr_017_56D8                           ; $56D6: $38 $00

jr_017_56D8:
    inc  e                                        ; $56D8: $1C
    DB   $10                                      ; $56D9: $10
    add  a                                        ; $56DA: $87
    add  h                                        ; $56DB: $84
    sub  c                                        ; $56DC: $91
    sub  c                                        ; $56DD: $91
    sub  b                                        ; $56DE: $90
    DB   $10                                      ; $56DF: $10
    rst  $38                                      ; $56E0: $FF
    rst  $38                                      ; $56E1: $FF
    rst  $38                                      ; $56E2: $FF
    rst  $38                                      ; $56E3: $FF
    rst  $38                                      ; $56E4: $FF
    rst  $38                                      ; $56E5: $FF
    ldh  a, [rIE]                                 ; $56E6: $F0 $FF
    add  b                                        ; $56E8: $80

jr_017_56E9:
    ldh  a, [rP1]                                 ; $56E9: $F0 $00
    add  b                                        ; $56EB: $80
    add  b                                        ; $56EC: $80
    add  b                                        ; $56ED: $80
    ld   b, b                                     ; $56EE: $40
    ret  nz                                       ; $56EF: $C0

    nop                                           ; $56F0: $00
    nop                                           ; $56F1: $00
    nop                                           ; $56F2: $00
    nop                                           ; $56F3: $00
    nop                                           ; $56F4: $00
    nop                                           ; $56F5: $00
    rrca                                          ; $56F6: $0F
    rrca                                          ; $56F7: $0F
    ld   a, a                                     ; $56F8: $7F
    ld   a, b                                     ; $56F9: $78
    rst  $38                                      ; $56FA: $FF
    ret  nz                                       ; $56FB: $C0

    rst  $38                                      ; $56FC: $FF
    nop                                           ; $56FD: $00
    ld   a, a                                     ; $56FE: $7F
    nop                                           ; $56FF: $00
    nop                                           ; $5700: $00
    nop                                           ; $5701: $00
    nop                                           ; $5702: $00
    add  b                                        ; $5703: $80
    add  b                                        ; $5704: $80
    ld   b, b                                     ; $5705: $40
    ret  nz                                       ; $5706: $C0

    jr   nz, jr_017_56E9                          ; $5707: $20 $E0

    nop                                           ; $5709: $00
    ldh  [rNR10], a                               ; $570A: $E0 $10
    pop  af                                       ; $570C: $F1
    nop                                           ; $570D: $00
    pop  af                                       ; $570E: $F1
    ld   [$FF80], sp                              ; $570F: $08 $80 $FF
    ret  nz                                       ; $5712: $C0

    ld   a, a                                     ; $5713: $7F
    ld   h, b                                     ; $5714: $60
    ccf                                           ; $5715: $3F
    jr   nc, jr_017_5737                          ; $5716: $30 $1F

    DB   $10                                      ; $5718: $10
    rra                                           ; $5719: $1F
    jr   jr_017_572B                              ; $571A: $18 $0F

    add  hl, bc                                   ; $571C: $09
    ld   c, $0D                                   ; $571D: $0E $0D
    ld   b, $01                                   ; $571F: $06 $01
    nop                                           ; $5721: $00
    rlca                                          ; $5722: $07
    nop                                           ; $5723: $00
    rra                                           ; $5724: $1F
    nop                                           ; $5725: $00
    ccf                                           ; $5726: $3F
    nop                                           ; $5727: $00
    ld   a, a                                     ; $5728: $7F
    nop                                           ; $5729: $00
    rst  $38                                      ; $572A: $FF

jr_017_572B:
    nop                                           ; $572B: $00
    rst  $38                                      ; $572C: $FF
    nop                                           ; $572D: $00
    rst  $38                                      ; $572E: $FF
    nop                                           ; $572F: $00
    ld   bc, $07FE                                ; $5730: $01 $FE $07
    ld   hl, sp+$1F                               ; $5733: $F8 $1F
    ldh  [$FF3F], a                               ; $5735: $E0 $3F

jr_017_5737:
    ret  nz                                       ; $5737: $C0

    ld   a, a                                     ; $5738: $7F
    add  b                                        ; $5739: $80
    rst  $38                                      ; $573A: $FF
    nop                                           ; $573B: $00
    rst  $38                                      ; $573C: $FF
    nop                                           ; $573D: $00
    rst  $38                                      ; $573E: $FF
    nop                                           ; $573F: $00
    ret  nz                                       ; $5740: $C0

    nop                                           ; $5741: $00
    ldh  a, [rP1]                                 ; $5742: $F0 $00
    DB   $FC                                      ; $5744: $FC
    nop                                           ; $5745: $00
    cp   $00                                      ; $5746: $FE $00
    rst  $38                                      ; $5748: $FF
    nop                                           ; $5749: $00
    rst  $38                                      ; $574A: $FF
    nop                                           ; $574B: $00

jr_017_574C:
    rst  $38                                      ; $574C: $FF
    nop                                           ; $574D: $00
    rst  $38                                      ; $574E: $FF
    nop                                           ; $574F: $00
    ret  nz                                       ; $5750: $C0

    ccf                                           ; $5751: $3F
    ldh  a, [rIF]                                 ; $5752: $F0 $0F
    DB   $FC                                      ; $5754: $FC
    inc  bc                                       ; $5755: $03
    cp   $01                                      ; $5756: $FE $01
    rst  $38                                      ; $5758: $FF
    nop                                           ; $5759: $00
    rst  $38                                      ; $575A: $FF
    nop                                           ; $575B: $00
    rst  $38                                      ; $575C: $FF
    nop                                           ; $575D: $00
    rst  $38                                      ; $575E: $FF
    nop                                           ; $575F: $00
    rst  $28                                      ; $5760: $EF
    ld   [hl], c                                  ; $5761: $71
    cp   $61                                      ; $5762: $FE $61
    rst  $38                                      ; $5764: $FF
    ld   h, b                                     ; $5765: $60
    rst  $38                                      ; $5766: $FF
    ld   h, b                                     ; $5767: $60
    cp   a                                        ; $5768: $BF
    ld   [hl], b                                  ; $5769: $70
    rst  $28                                      ; $576A: $EF
    jr   c, jr_017_574C                           ; $576B: $38 $DF

    inc  a                                        ; $576D: $3C
    rst  $38                                      ; $576E: $FF
    jr   c, @+$63                                 ; $576F: $38 $61

    nop                                           ; $5771: $00
    ld   h, b                                     ; $5772: $60
    nop                                           ; $5773: $00
    ld   h, b                                     ; $5774: $60
    nop                                           ; $5775: $00
    ld   h, b                                     ; $5776: $60
    nop                                           ; $5777: $00
    ld   h, b                                     ; $5778: $60
    ld   b, b                                     ; $5779: $40
    jr   nc, jr_017_578C                          ; $577A: $30 $10

    jr   nc, jr_017_579E                          ; $577C: $30 $20

    jr   nc, jr_017_5780                          ; $577E: $30 $00

jr_017_5780:
    scf                                           ; $5780: $37
    rst  $38                                      ; $5781: $FF
    add  $FF                                      ; $5782: $C6 $FF
    rst  $28                                      ; $5784: $EF
    jr   @+$01                                    ; $5785: $18 $FF

    nop                                           ; $5787: $00
    rst  $38                                      ; $5788: $FF
    nop                                           ; $5789: $00
    rst  $38                                      ; $578A: $FF
    nop                                           ; $578B: $00

jr_017_578C:
    rst  $38                                      ; $578C: $FF
    nop                                           ; $578D: $00
    rst  $38                                      ; $578E: $FF
    nop                                           ; $578F: $00
    rst  $38                                      ; $5790: $FF
    ret  z                                        ; $5791: $C8

    DB   $FC                                      ; $5792: $FC

jr_017_5793:
    jr   c, jr_017_57A5                           ; $5793: $38 $10

    stop                                          ; $5795: $10 $00
    nop                                           ; $5797: $00
    nop                                           ; $5798: $00
    nop                                           ; $5799: $00
    nop                                           ; $579A: $00
    nop                                           ; $579B: $00
    nop                                           ; $579C: $00
    nop                                           ; $579D: $00

jr_017_579E:
    nop                                           ; $579E: $00
    nop                                           ; $579F: $00
    ldh  [rIE], a                                 ; $57A0: $E0 $FF
    ret  c                                        ; $57A2: $D8

    ccf                                           ; $57A3: $3F
    rst  $38                                      ; $57A4: $FF

jr_017_57A5:
    rlca                                          ; $57A5: $07
    rst  $38                                      ; $57A6: $FF
    nop                                           ; $57A7: $00
    rst  $38                                      ; $57A8: $FF
    nop                                           ; $57A9: $00
    rst  $38                                      ; $57AA: $FF
    nop                                           ; $57AB: $00
    rst  $38                                      ; $57AC: $FF
    nop                                           ; $57AD: $00
    rst  $38                                      ; $57AE: $FF
    nop                                           ; $57AF: $00
    ldh  a, [rNR10]                               ; $57B0: $F0 $10
    inc  c                                        ; $57B2: $0C
    inc  b                                        ; $57B3: $04
    inc  bc                                       ; $57B4: $03
    nop                                           ; $57B5: $00
    nop                                           ; $57B6: $00
    nop                                           ; $57B7: $00
    nop                                           ; $57B8: $00
    nop                                           ; $57B9: $00
    nop                                           ; $57BA: $00
    nop                                           ; $57BB: $00
    nop                                           ; $57BC: $00
    nop                                           ; $57BD: $00
    nop                                           ; $57BE: $00
    nop                                           ; $57BF: $00
    rra                                           ; $57C0: $1F
    rst  $38                                      ; $57C1: $FF
    ld   l, l                                     ; $57C2: $6D
    di                                            ; $57C3: $F3
    rst  $38                                      ; $57C4: $FF
    add  b                                        ; $57C5: $80
    rst  $38                                      ; $57C6: $FF
    nop                                           ; $57C7: $00
    rst  $38                                      ; $57C8: $FF
    nop                                           ; $57C9: $00
    rst  $38                                      ; $57CA: $FF
    nop                                           ; $57CB: $00
    rst  $38                                      ; $57CC: $FF
    nop                                           ; $57CD: $00
    rst  $38                                      ; $57CE: $FF
    nop                                           ; $57CF: $00
    ccf                                           ; $57D0: $3F
    jr   nz, jr_017_5793                          ; $57D1: $20 $C0

    add  b                                        ; $57D3: $80
    nop                                           ; $57D4: $00
    nop                                           ; $57D5: $00
    nop                                           ; $57D6: $00
    nop                                           ; $57D7: $00
    nop                                           ; $57D8: $00
    nop                                           ; $57D9: $00
    nop                                           ; $57DA: $00
    nop                                           ; $57DB: $00
    nop                                           ; $57DC: $00
    nop                                           ; $57DD: $00
    nop                                           ; $57DE: $00
    nop                                           ; $57DF: $00
    adc  $F9                                      ; $57E0: $CE $F9
    dec  a                                        ; $57E2: $3D
    rst  $38                                      ; $57E3: $FF
    DB   $DB                                      ; $57E4: $DB
    ld   h, a                                     ; $57E5: $67
    rst  $38                                      ; $57E6: $FF
    nop                                           ; $57E7: $00
    rst  $38                                      ; $57E8: $FF
    nop                                           ; $57E9: $00
    rst  $38                                      ; $57EA: $FF
    nop                                           ; $57EB: $00
    rst  $38                                      ; $57EC: $FF
    nop                                           ; $57ED: $00
    rst  $38                                      ; $57EE: $FF
    inc  bc                                       ; $57EF: $03
    ret  z                                        ; $57F0: $C8

    nop                                           ; $57F1: $00
    cp   $C2                                      ; $57F2: $FE $C2
    daa                                           ; $57F4: $27
    inc  h                                        ; $57F5: $24
    nop                                           ; $57F6: $00
    nop                                           ; $57F7: $00
    nop                                           ; $57F8: $00
    nop                                           ; $57F9: $00
    nop                                           ; $57FA: $00
    nop                                           ; $57FB: $00
    nop                                           ; $57FC: $00
    nop                                           ; $57FD: $00
    nop                                           ; $57FE: $00
    nop                                           ; $57FF: $00
    ld   b, b                                     ; $5800: $40
    ret  nz                                       ; $5801: $C0

    ret  nz                                       ; $5802: $C0

    ret  nz                                       ; $5803: $C0

    ret  nz                                       ; $5804: $C0

    ldh  [$FFE0], a                               ; $5805: $E0 $E0
    ld   h, b                                     ; $5807: $60
    ldh  [$FF60], a                               ; $5808: $E0 $60
    ldh  [$FFE0], a                               ; $580A: $E0 $E0
    ld   h, b                                     ; $580C: $60
    ldh  [rSVBK], a                               ; $580D: $E0 $70
    ldh  a, [$FF7F]                               ; $580F: $F0 $7F
    nop                                           ; $5811: $00
    ld   a, a                                     ; $5812: $7F
    nop                                           ; $5813: $00
    rst  $38                                      ; $5814: $FF
    jr   nz, jr_017_5896                          ; $5815: $20 $7F

    nop                                           ; $5817: $00
    ld   a, a                                     ; $5818: $7F
    nop                                           ; $5819: $00
    ld   a, a                                     ; $581A: $7F
    nop                                           ; $581B: $00
    rst  $38                                      ; $581C: $FF
    add  b                                        ; $581D: $80
    rst  $38                                      ; $581E: $FF
    add  b                                        ; $581F: $80
    rst  $30                                      ; $5820: $F7
    inc  c                                        ; $5821: $0C
    rst  $30                                      ; $5822: $F7
    inc  c                                        ; $5823: $0C
    rst  $30                                      ; $5824: $F7
    inc  c                                        ; $5825: $0C
    rst  $30                                      ; $5826: $F7
    inc  c                                        ; $5827: $0C
    rst  $20                                      ; $5828: $E7
    inc  e                                        ; $5829: $1C
    push hl                                       ; $582A: $E5
    ld   e, $C9                                   ; $582B: $1E $C9
    ld   a, $C8                                   ; $582D: $3E $C8
    ccf                                           ; $582F: $3F
    rrca                                          ; $5830: $0F
    nop                                           ; $5831: $00
    rrca                                          ; $5832: $0F
    nop                                           ; $5833: $00
    rrca                                          ; $5834: $0F
    nop                                           ; $5835: $00
    rrca                                          ; $5836: $0F
    nop                                           ; $5837: $00
    rra                                           ; $5838: $1F
    nop                                           ; $5839: $00
    dec  e                                        ; $583A: $1D
    ld   [$0139], sp                              ; $583B: $08 $39 $01
    jr   c, jr_017_5850                           ; $583E: $38 $10

    rst  $38                                      ; $5840: $FF
    nop                                           ; $5841: $00
    rst  $38                                      ; $5842: $FF
    nop                                           ; $5843: $00
    rst  $38                                      ; $5844: $FF
    nop                                           ; $5845: $00
    rst  $38                                      ; $5846: $FF
    nop                                           ; $5847: $00
    rst  $38                                      ; $5848: $FF
    nop                                           ; $5849: $00
    cp   $01                                      ; $584A: $FE $01
    cp   $01                                      ; $584C: $FE $01
    ld   hl, sp+$07                               ; $584E: $F8 $07

jr_017_5850:
    rst  $38                                      ; $5850: $FF
    nop                                           ; $5851: $00
    rst  $38                                      ; $5852: $FF
    nop                                           ; $5853: $00
    rst  $38                                      ; $5854: $FF
    nop                                           ; $5855: $00
    rst  $38                                      ; $5856: $FF
    nop                                           ; $5857: $00
    rst  $38                                      ; $5858: $FF
    nop                                           ; $5859: $00
    rst  $38                                      ; $585A: $FF
    ld   bc, $02FE                                ; $585B: $01 $FE $02
    ld   hl, sp+$00                               ; $585E: $F8 $00
    rst  $38                                      ; $5860: $FF
    nop                                           ; $5861: $00
    rst  $38                                      ; $5862: $FF
    nop                                           ; $5863: $00
    rst  $38                                      ; $5864: $FF
    nop                                           ; $5865: $00
    rst  $38                                      ; $5866: $FF
    nop                                           ; $5867: $00
    sub  b                                        ; $5868: $90
    ld   l, a                                     ; $5869: $6F
    add  b                                        ; $586A: $80
    ld   a, a                                     ; $586B: $7F
    nop                                           ; $586C: $00
    rst  $38                                      ; $586D: $FF
    nop                                           ; $586E: $00
    rst  $38                                      ; $586F: $FF
    rst  $38                                      ; $5870: $FF
    nop                                           ; $5871: $00
    rst  $38                                      ; $5872: $FF
    nop                                           ; $5873: $00
    rst  $38                                      ; $5874: $FF
    nop                                           ; $5875: $00
    rst  $38                                      ; $5876: $FF
    nop                                           ; $5877: $00
    ldh  a, [rSVBK]                               ; $5878: $F0 $70
    add  b                                        ; $587A: $80
    add  b                                        ; $587B: $80
    nop                                           ; $587C: $00
    nop                                           ; $587D: $00
    nop                                           ; $587E: $00
    nop                                           ; $587F: $00
    rst  $38                                      ; $5880: $FF
    nop                                           ; $5881: $00
    rst  $38                                      ; $5882: $FF
    nop                                           ; $5883: $00
    rst  $38                                      ; $5884: $FF
    nop                                           ; $5885: $00
    rst  $38                                      ; $5886: $FF
    nop                                           ; $5887: $00
    rla                                           ; $5888: $17
    add  sp, $03                                  ; $5889: $E8 $03
    DB   $FC                                      ; $588B: $FC
    nop                                           ; $588C: $00
    rst  $38                                      ; $588D: $FF
    nop                                           ; $588E: $00
    rst  $38                                      ; $588F: $FF
    rst  $38                                      ; $5890: $FF
    nop                                           ; $5891: $00
    rst  $38                                      ; $5892: $FF
    nop                                           ; $5893: $00
    rst  $38                                      ; $5894: $FF
    nop                                           ; $5895: $00

jr_017_5896:
    rst  $38                                      ; $5896: $FF
    nop                                           ; $5897: $00
    rra                                           ; $5898: $1F
    jr   jr_017_589E                              ; $5899: $18 $03

    ld   [bc], a                                  ; $589B: $02
    nop                                           ; $589C: $00
    nop                                           ; $589D: $00

jr_017_589E:
    nop                                           ; $589E: $00
    nop                                           ; $589F: $00
    xor  a                                        ; $58A0: $AF
    ld   a, b                                     ; $58A1: $78
    rst  $38                                      ; $58A2: $FF
    ld   [hl], b                                  ; $58A3: $70
    rst  $38                                      ; $58A4: $FF
    ld   [hl], b                                  ; $58A5: $70
    rst  $38                                      ; $58A6: $FF
    ld   a, b                                     ; $58A7: $78
    rst  $38                                      ; $58A8: $FF
    ld   a, h                                     ; $58A9: $7C
    cp   a                                        ; $58AA: $BF
    ld   a, a                                     ; $58AB: $7F
    rst  $38                                      ; $58AC: $FF
    ccf                                           ; $58AD: $3F
    rst  $10                                      ; $58AE: $D7
    ccf                                           ; $58AF: $3F
    ld   [hl], b                                  ; $58B0: $70
    ld   d, b                                     ; $58B1: $50
    ld   h, b                                     ; $58B2: $60
    nop                                           ; $58B3: $00
    ld   h, b                                     ; $58B4: $60
    nop                                           ; $58B5: $00
    ld   h, b                                     ; $58B6: $60
    nop                                           ; $58B7: $00
    ld   h, b                                     ; $58B8: $60
    nop                                           ; $58B9: $00
    ld   h, b                                     ; $58BA: $60
    ld   b, b                                     ; $58BB: $40
    jr   nc, jr_017_58BE                          ; $58BC: $30 $00

jr_017_58BE:
    jr   c, @+$2A                                 ; $58BE: $38 $28

    rst  $38                                      ; $58C0: $FF
    nop                                           ; $58C1: $00
    rst  $38                                      ; $58C2: $FF
    nop                                           ; $58C3: $00
    rst  $38                                      ; $58C4: $FF
    nop                                           ; $58C5: $00
    rst  $38                                      ; $58C6: $FF
    nop                                           ; $58C7: $00
    rst  $38                                      ; $58C8: $FF
    inc  bc                                       ; $58C9: $03
    rst  $38                                      ; $58CA: $FF
    rrca                                          ; $58CB: $0F
    rst  $38                                      ; $58CC: $FF
    rst  $38                                      ; $58CD: $FF
    rst  $38                                      ; $58CE: $FF
    rst  $38                                      ; $58CF: $FF
    nop                                           ; $58D0: $00
    nop                                           ; $58D1: $00
    nop                                           ; $58D2: $00
    nop                                           ; $58D3: $00
    nop                                           ; $58D4: $00
    nop                                           ; $58D5: $00
    nop                                           ; $58D6: $00
    nop                                           ; $58D7: $00
    nop                                           ; $58D8: $00
    nop                                           ; $58D9: $00
    nop                                           ; $58DA: $00
    nop                                           ; $58DB: $00
    nop                                           ; $58DC: $00
    nop                                           ; $58DD: $00
    nop                                           ; $58DE: $00
    nop                                           ; $58DF: $00
    rst  $38                                      ; $58E0: $FF
    nop                                           ; $58E1: $00
    rst  $38                                      ; $58E2: $FF
    nop                                           ; $58E3: $00
    rst  $38                                      ; $58E4: $FF
    nop                                           ; $58E5: $00
    rst  $38                                      ; $58E6: $FF
    ldh  [rIE], a                                 ; $58E7: $E0 $FF
    ld   hl, sp-$01                               ; $58E9: $F8 $FF
    rst  $38                                      ; $58EB: $FF
    rst  $38                                      ; $58EC: $FF
    rst  $38                                      ; $58ED: $FF
    rst  $38                                      ; $58EE: $FF
    rst  $38                                      ; $58EF: $FF
    nop                                           ; $58F0: $00
    nop                                           ; $58F1: $00
    nop                                           ; $58F2: $00
    nop                                           ; $58F3: $00
    nop                                           ; $58F4: $00
    nop                                           ; $58F5: $00
    nop                                           ; $58F6: $00
    nop                                           ; $58F7: $00
    nop                                           ; $58F8: $00
    nop                                           ; $58F9: $00
    nop                                           ; $58FA: $00
    nop                                           ; $58FB: $00
    nop                                           ; $58FC: $00
    nop                                           ; $58FD: $00
    nop                                           ; $58FE: $00
    nop                                           ; $58FF: $00
    rst  $38                                      ; $5900: $FF
    nop                                           ; $5901: $00
    rst  $38                                      ; $5902: $FF
    nop                                           ; $5903: $00
    rst  $38                                      ; $5904: $FF
    nop                                           ; $5905: $00
    rst  $38                                      ; $5906: $FF
    nop                                           ; $5907: $00
    rst  $38                                      ; $5908: $FF
    nop                                           ; $5909: $00
    rst  $38                                      ; $590A: $FF
    ld   bc, $FFFF                                ; $590B: $01 $FF $FF
    rst  $38                                      ; $590E: $FF
    rst  $38                                      ; $590F: $FF
    nop                                           ; $5910: $00
    nop                                           ; $5911: $00
    nop                                           ; $5912: $00
    nop                                           ; $5913: $00
    nop                                           ; $5914: $00
    nop                                           ; $5915: $00
    nop                                           ; $5916: $00
    nop                                           ; $5917: $00
    nop                                           ; $5918: $00
    nop                                           ; $5919: $00
    nop                                           ; $591A: $00
    nop                                           ; $591B: $00
    nop                                           ; $591C: $00
    nop                                           ; $591D: $00
    nop                                           ; $591E: $00
    nop                                           ; $591F: $00
    cp   $07                                      ; $5920: $FE $07
    rst  $38                                      ; $5922: $FF
    inc  bc                                       ; $5923: $03
    rst  $38                                      ; $5924: $FF
    nop                                           ; $5925: $00
    rst  $38                                      ; $5926: $FF
    inc  e                                        ; $5927: $1C
    rst  $38                                      ; $5928: $FF
    ccf                                           ; $5929: $3F
    rst  $38                                      ; $592A: $FF
    rst  $38                                      ; $592B: $FF
    DB   $FC                                      ; $592C: $FC
    rst  $38                                      ; $592D: $FF
    cp   $FF                                      ; $592E: $FE $FF
    ld   bc, $0001                                ; $5930: $01 $01 $00
    nop                                           ; $5933: $00
    nop                                           ; $5934: $00
    nop                                           ; $5935: $00
    nop                                           ; $5936: $00
    nop                                           ; $5937: $00
    nop                                           ; $5938: $00
    nop                                           ; $5939: $00
    nop                                           ; $593A: $00
    nop                                           ; $593B: $00
    inc  bc                                       ; $593C: $03
    inc  bc                                       ; $593D: $03
    inc  bc                                       ; $593E: $03
    ld   bc, $F878                                ; $593F: $01 $78 $F8
    ld   hl, sp-$68                               ; $5942: $F8 $98
    ld   hl, sp+$1C                               ; $5944: $F8 $1C
    DB   $FC                                      ; $5946: $FC
    ld   a, h                                     ; $5947: $7C
    ld   hl, sp-$04                               ; $5948: $F8 $FC
    add  sp, -$08                                 ; $594A: $E8 $F8
    or   b                                        ; $594C: $B0
    ld   hl, sp-$20                               ; $594D: $F8 $E0
    ldh  a, [rIE]                                 ; $594F: $F0 $FF
    add  b                                        ; $5951: $80
    rra                                           ; $5952: $1F
    nop                                           ; $5953: $00
    rrca                                          ; $5954: $0F
    inc  b                                        ; $5955: $04
    rrca                                          ; $5956: $0F
    nop                                           ; $5957: $00
    rrca                                          ; $5958: $0F
    inc  b                                        ; $5959: $04
    rra                                           ; $595A: $1F
    DB   $10                                      ; $595B: $10
    ld   a, a                                     ; $595C: $7F
    ld   c, b                                     ; $595D: $48
    rst  $38                                      ; $595E: $FF
    DB   $10                                      ; $595F: $10
    rst  $38                                      ; $5960: $FF
    nop                                           ; $5961: $00
    rst  $38                                      ; $5962: $FF
    nop                                           ; $5963: $00
    DB   $FC                                      ; $5964: $FC
    inc  bc                                       ; $5965: $03
    ld   hl, sp+$07                               ; $5966: $F8 $07
    rst  $38                                      ; $5968: $FF
    nop                                           ; $5969: $00
    rst  $38                                      ; $596A: $FF
    nop                                           ; $596B: $00
    rst  $38                                      ; $596C: $FF
    nop                                           ; $596D: $00
    rst  $38                                      ; $596E: $FF
    nop                                           ; $596F: $00
    nop                                           ; $5970: $00
    nop                                           ; $5971: $00
    nop                                           ; $5972: $00
    nop                                           ; $5973: $00
    inc  bc                                       ; $5974: $03
    nop                                           ; $5975: $00
    rlca                                          ; $5976: $07
    nop                                           ; $5977: $00
    nop                                           ; $5978: $00
    nop                                           ; $5979: $00
    nop                                           ; $597A: $00
    nop                                           ; $597B: $00
    nop                                           ; $597C: $00
    nop                                           ; $597D: $00
    nop                                           ; $597E: $00
    nop                                           ; $597F: $00
    sub  b                                        ; $5980: $90
    ld   a, a                                     ; $5981: $7F
    jr   nz, @+$01                                ; $5982: $20 $FF

    ld   b, b                                     ; $5984: $40
    rst  $38                                      ; $5985: $FF
    add  b                                        ; $5986: $80
    rst  $38                                      ; $5987: $FF
    ld   b, b                                     ; $5988: $40
    rst  $38                                      ; $5989: $FF
    and  b                                        ; $598A: $A0
    ld   a, a                                     ; $598B: $7F
    ldh  [$FF3F], a                               ; $598C: $E0 $3F
    ret  nc                                       ; $598E: $D0

    ccf                                           ; $598F: $3F
    ld   [hl], b                                  ; $5990: $70
    nop                                           ; $5991: $00
    ldh  [rP1], a                                 ; $5992: $E0 $00
    ret  nz                                       ; $5994: $C0

    nop                                           ; $5995: $00
    add  b                                        ; $5996: $80
    nop                                           ; $5997: $00
    ret  nz                                       ; $5998: $C0

    nop                                           ; $5999: $00
    ld   h, b                                     ; $599A: $60
    nop                                           ; $599B: $00
    jr   nz, jr_017_599E                          ; $599C: $20 $00

jr_017_599E:
    jr   nc, jr_017_59A0                          ; $599E: $30 $00

jr_017_59A0:
    add  b                                        ; $59A0: $80
    rrca                                          ; $59A1: $0F
    DB   $10                                      ; $59A2: $10
    adc  a                                        ; $59A3: $8F
    ld   h, b                                     ; $59A4: $60
    sbc  a                                        ; $59A5: $9F
    ld   h, b                                     ; $59A6: $60
    sbc  a                                        ; $59A7: $9F
    nop                                           ; $59A8: $00
    rst  $38                                      ; $59A9: $FF
    nop                                           ; $59AA: $00
    rst  $38                                      ; $59AB: $FF
    ld   bc, $03FF                                ; $59AC: $01 $FF $03
    rst  $38                                      ; $59AF: $FF
    ldh  a, [$FF80]                               ; $59B0: $F0 $80
    ld   [hl], b                                  ; $59B2: $70
    DB   $10                                      ; $59B3: $10
    ld   h, b                                     ; $59B4: $60
    ld   h, b                                     ; $59B5: $60
    ld   h, b                                     ; $59B6: $60
    ld   h, b                                     ; $59B7: $60
    nop                                           ; $59B8: $00
    nop                                           ; $59B9: $00
    nop                                           ; $59BA: $00
    nop                                           ; $59BB: $00
    nop                                           ; $59BC: $00
    nop                                           ; $59BD: $00
    nop                                           ; $59BE: $00
    nop                                           ; $59BF: $00
    rst  $38                                      ; $59C0: $FF
    rra                                           ; $59C1: $1F
    rst  $28                                      ; $59C2: $EF
    rra                                           ; $59C3: $1F
    or   $0F                                      ; $59C4: $F6 $0F
    ei                                            ; $59C6: $FB
    rlca                                          ; $59C7: $07
    cp   $01                                      ; $59C8: $FE $01
    rst  $38                                      ; $59CA: $FF
    nop                                           ; $59CB: $00
    rst  $38                                      ; $59CC: $FF
    nop                                           ; $59CD: $00
    rst  $38                                      ; $59CE: $FF
    nop                                           ; $59CF: $00
    jr   jr_017_59D2                              ; $59D0: $18 $00

jr_017_59D2:
    inc  e                                        ; $59D2: $1C
    DB   $10                                      ; $59D3: $10
    rrca                                          ; $59D4: $0F
    add  hl, bc                                   ; $59D5: $09
    rlca                                          ; $59D6: $07
    inc  b                                        ; $59D7: $04
    ld   bc, $0001                                ; $59D8: $01 $01 $00
    nop                                           ; $59DB: $00
    nop                                           ; $59DC: $00
    nop                                           ; $59DD: $00
    nop                                           ; $59DE: $00
    nop                                           ; $59DF: $00
    rst  $38                                      ; $59E0: $FF
    rst  $38                                      ; $59E1: $FF
    rst  $38                                      ; $59E2: $FF
    rst  $38                                      ; $59E3: $FF
    rst  $38                                      ; $59E4: $FF
    rst  $38                                      ; $59E5: $FF
    add  b                                        ; $59E6: $80
    rst  $38                                      ; $59E7: $FF
    rst  $38                                      ; $59E8: $FF
    rst  $38                                      ; $59E9: $FF
    cp   e                                        ; $59EA: $BB
    ld   a, l                                     ; $59EB: $7D
    cp   $01                                      ; $59EC: $FE $01
    DB   $FC                                      ; $59EE: $FC
    inc  bc                                       ; $59EF: $03
    nop                                           ; $59F0: $00
    nop                                           ; $59F1: $00
    nop                                           ; $59F2: $00
    nop                                           ; $59F3: $00
    nop                                           ; $59F4: $00
    nop                                           ; $59F5: $00
    rst  $38                                      ; $59F6: $FF
    ld   a, a                                     ; $59F7: $7F
    rst  $38                                      ; $59F8: $FF
    nop                                           ; $59F9: $00
    ld   a, l                                     ; $59FA: $7D
    ld   b, h                                     ; $59FB: $44
    ld   bc, $0300                                ; $59FC: $01 $00 $03
    nop                                           ; $59FF: $00
    rst  $38                                      ; $5A00: $FF
    rst  $38                                      ; $5A01: $FF
    rst  $38                                      ; $5A02: $FF
    rst  $38                                      ; $5A03: $FF
    jp   Jump_000_00FF                            ; $5A04: $C3 $FF $00


    rst  $38                                      ; $5A07: $FF
    nop                                           ; $5A08: $00
    rst  $38                                      ; $5A09: $FF
    add  c                                        ; $5A0A: $81
    rst  $38                                      ; $5A0B: $FF
    ld   a, a                                     ; $5A0C: $7F
    rst  $38                                      ; $5A0D: $FF
    add  b                                        ; $5A0E: $80
    add  b                                        ; $5A0F: $80
    nop                                           ; $5A10: $00
    nop                                           ; $5A11: $00
    nop                                           ; $5A12: $00
    nop                                           ; $5A13: $00
    inc  a                                        ; $5A14: $3C
    inc  a                                        ; $5A15: $3C
    rst  $38                                      ; $5A16: $FF
    rst  $38                                      ; $5A17: $FF
    rst  $38                                      ; $5A18: $FF
    rst  $38                                      ; $5A19: $FF
    rst  $38                                      ; $5A1A: $FF
    ld   a, [hl]                                  ; $5A1B: $7E
    rst  $38                                      ; $5A1C: $FF
    nop                                           ; $5A1D: $00
    rst  $38                                      ; $5A1E: $FF
    ld   a, a                                     ; $5A1F: $7F
    rst  $38                                      ; $5A20: $FF
    rst  $38                                      ; $5A21: $FF
    rst  $38                                      ; $5A22: $FF
    rst  $38                                      ; $5A23: $FF
    rst  $38                                      ; $5A24: $FF
    rst  $38                                      ; $5A25: $FF
    ld   a, a                                     ; $5A26: $7F
    rst  $38                                      ; $5A27: $FF
    ld   c, a                                     ; $5A28: $4F
    rst  $38                                      ; $5A29: $FF
    rst  $38                                      ; $5A2A: $FF
    rst  $38                                      ; $5A2B: $FF
    rrca                                          ; $5A2C: $0F
    rra                                           ; $5A2D: $1F
    nop                                           ; $5A2E: $00
    nop                                           ; $5A2F: $00
    nop                                           ; $5A30: $00
    nop                                           ; $5A31: $00
    nop                                           ; $5A32: $00
    nop                                           ; $5A33: $00
    nop                                           ; $5A34: $00
    nop                                           ; $5A35: $00
    add  b                                        ; $5A36: $80
    add  b                                        ; $5A37: $80
    ldh  a, [$FFB0]                               ; $5A38: $F0 $B0
    rst  $38                                      ; $5A3A: $FF
    nop                                           ; $5A3B: $00
    rst  $38                                      ; $5A3C: $FF
    ldh  a, [rIE]                                 ; $5A3D: $F0 $FF
    rst  $38                                      ; $5A3F: $FF
    ei                                            ; $5A40: $FB
    rst  $38                                      ; $5A41: $FF
    ei                                            ; $5A42: $FB
    rst  $38                                      ; $5A43: $FF
    or   $FE                                      ; $5A44: $F6 $FE
    DB   $EC                                      ; $5A46: $EC
    DB   $FC                                      ; $5A47: $FC
    sbc  b                                        ; $5A48: $98
    ld   hl, sp-$20                               ; $5A49: $F8 $E0
    ldh  a, [$FF80]                               ; $5A4B: $F0 $80
    ret  nz                                       ; $5A4D: $C0

    nop                                           ; $5A4E: $00
    nop                                           ; $5A4F: $00
    rlca                                          ; $5A50: $07

jr_017_5A51:
    inc  b                                        ; $5A51: $04
    rlca                                          ; $5A52: $07
    inc  b                                        ; $5A53: $04
    rrca                                          ; $5A54: $0F
    add  hl, bc                                   ; $5A55: $09
    rra                                           ; $5A56: $1F
    inc  de                                       ; $5A57: $13
    ld   a, a                                     ; $5A58: $7F
    ld   h, a                                     ; $5A59: $67
    rst  $38                                      ; $5A5A: $FF
    rra                                           ; $5A5B: $1F
    rst  $38                                      ; $5A5C: $FF
    ld   a, a                                     ; $5A5D: $7F
    rst  $38                                      ; $5A5E: $FF
    rst  $38                                      ; $5A5F: $FF
    add  b                                        ; $5A60: $80
    ret  nz                                       ; $5A61: $C0

    nop                                           ; $5A62: $00
    nop                                           ; $5A63: $00
    nop                                           ; $5A64: $00
    nop                                           ; $5A65: $00
    nop                                           ; $5A66: $00
    nop                                           ; $5A67: $00
    nop                                           ; $5A68: $00
    nop                                           ; $5A69: $00
    nop                                           ; $5A6A: $00
    nop                                           ; $5A6B: $00
    nop                                           ; $5A6C: $00
    nop                                           ; $5A6D: $00
    nop                                           ; $5A6E: $00
    nop                                           ; $5A6F: $00
    rst  $38                                      ; $5A70: $FF
    ld   e, a                                     ; $5A71: $5F
    rst  $38                                      ; $5A72: $FF
    ld   a, a                                     ; $5A73: $7F
    rst  $38                                      ; $5A74: $FF
    rst  $38                                      ; $5A75: $FF
    rst  $38                                      ; $5A76: $FF
    rst  $38                                      ; $5A77: $FF
    rst  $38                                      ; $5A78: $FF
    rst  $38                                      ; $5A79: $FF
    rst  $38                                      ; $5A7A: $FF
    rst  $38                                      ; $5A7B: $FF
    rst  $38                                      ; $5A7C: $FF
    rst  $38                                      ; $5A7D: $FF
    rst  $38                                      ; $5A7E: $FF
    rst  $38                                      ; $5A7F: $FF
    ret  nc                                       ; $5A80: $D0

    ccf                                           ; $5A81: $3F
    ret  nc                                       ; $5A82: $D0

    ccf                                           ; $5A83: $3F
    ret  nc                                       ; $5A84: $D0

    ccf                                           ; $5A85: $3F
    sbc  h                                        ; $5A86: $9C
    ld   a, a                                     ; $5A87: $7F
    cp   a                                        ; $5A88: $BF
    ld   a, a                                     ; $5A89: $7F
    ccf                                           ; $5A8A: $3F
    rst  $38                                      ; $5A8B: $FF
    ld   a, a                                     ; $5A8C: $7F
    rst  $38                                      ; $5A8D: $FF
    rst  $38                                      ; $5A8E: $FF
    rst  $38                                      ; $5A8F: $FF
    jr   nc, jr_017_5A92                          ; $5A90: $30 $00

jr_017_5A92:
    jr   nc, jr_017_5A94                          ; $5A92: $30 $00

jr_017_5A94:
    jr   nc, jr_017_5A96                          ; $5A94: $30 $00

jr_017_5A96:
    ld   [hl], b                                  ; $5A96: $70
    nop                                           ; $5A97: $00
    ld   h, b                                     ; $5A98: $60
    nop                                           ; $5A99: $00
    ldh  [rP1], a                                 ; $5A9A: $E0 $00
    ret  nz                                       ; $5A9C: $C0

jr_017_5A9D:
    nop                                           ; $5A9D: $00
    add  b                                        ; $5A9E: $80

jr_017_5A9F:
    nop                                           ; $5A9F: $00
    ld   a, a                                     ; $5AA0: $7F
    rst  $38                                      ; $5AA1: $FF
    rst  $38                                      ; $5AA2: $FF
    ld   a, a                                     ; $5AA3: $7F
    cp   a                                        ; $5AA4: $BF
    ld   a, a                                     ; $5AA5: $7F
    cp   a                                        ; $5AA6: $BF
    ld   a, a                                     ; $5AA7: $7F
    cp   a                                        ; $5AA8: $BF
    ld   a, a                                     ; $5AA9: $7F
    rst  $38                                      ; $5AAA: $FF
    ld   a, a                                     ; $5AAB: $7F
    ld   a, a                                     ; $5AAC: $7F
    rst  $38                                      ; $5AAD: $FF
    rst  $38                                      ; $5AAE: $FF
    rst  $38                                      ; $5AAF: $FF
    ret  nz                                       ; $5AB0: $C0

    nop                                           ; $5AB1: $00
    ld   b, b                                     ; $5AB2: $40
    nop                                           ; $5AB3: $00
    ld   h, b                                     ; $5AB4: $60
    nop                                           ; $5AB5: $00
    ld   h, b                                     ; $5AB6: $60

jr_017_5AB7:
    nop                                           ; $5AB7: $00
    ld   h, b                                     ; $5AB8: $60
    nop                                           ; $5AB9: $00
    ld   b, b                                     ; $5ABA: $40
    nop                                           ; $5ABB: $00
    ret  nz                                       ; $5ABC: $C0

    nop                                           ; $5ABD: $00
    add  b                                        ; $5ABE: $80
    nop                                           ; $5ABF: $00
    rst  $38                                      ; $5AC0: $FF
    rst  $38                                      ; $5AC1: $FF
    ld   a, a                                     ; $5AC2: $7F
    rst  $38                                      ; $5AC3: $FF
    ccf                                           ; $5AC4: $3F
    rst  $38                                      ; $5AC5: $FF
    and  c                                        ; $5AC6: $A1
    ld   a, [hl]                                  ; $5AC7: $7E
    sub  c                                        ; $5AC8: $91
    ld   [hl], b                                  ; $5AC9: $70
    ret  nc                                       ; $5ACA: $D0

    jr   nc, jr_017_5A9D                          ; $5ACB: $30 $D0

    jr   nc, jr_017_5A9F                          ; $5ACD: $30 $D0

    jr   nc, jr_017_5A51                          ; $5ACF: $30 $80

    nop                                           ; $5AD1: $00
    ret  nz                                       ; $5AD2: $C0

    nop                                           ; $5AD3: $00
    ldh  [rP1], a                                 ; $5AD4: $E0 $00
    ld   a, a                                     ; $5AD6: $7F
    rra                                           ; $5AD7: $1F
    ld   a, a                                     ; $5AD8: $7F
    ld   bc, $003F                                ; $5AD9: $01 $3F $00
    ccf                                           ; $5ADC: $3F
    nop                                           ; $5ADD: $00
    ccf                                           ; $5ADE: $3F
    nop                                           ; $5ADF: $00
    rst  $38                                      ; $5AE0: $FF
    rst  $38                                      ; $5AE1: $FF
    rst  $38                                      ; $5AE2: $FF
    rst  $38                                      ; $5AE3: $FF
    rst  $38                                      ; $5AE4: $FF
    rst  $38                                      ; $5AE5: $FF
    rst  $38                                      ; $5AE6: $FF
    rst  $38                                      ; $5AE7: $FF
    rra                                           ; $5AE8: $1F
    rst  $38                                      ; $5AE9: $FF
    rlca                                          ; $5AEA: $07
    rra                                           ; $5AEB: $1F
    ld   bc, $0007                                ; $5AEC: $01 $07 $00
    ld   bc, $0000                                ; $5AEF: $01 $00 $00
    nop                                           ; $5AF2: $00

jr_017_5AF3:
    nop                                           ; $5AF3: $00
    nop                                           ; $5AF4: $00

jr_017_5AF5:
    nop                                           ; $5AF5: $00
    nop                                           ; $5AF6: $00

jr_017_5AF7:
    nop                                           ; $5AF7: $00
    ldh  [$FFE0], a                               ; $5AF8: $E0 $E0
    ld   hl, sp+$38                               ; $5AFA: $F8 $38
    cp   $0E                                      ; $5AFC: $FE $0E
    rst  $38                                      ; $5AFE: $FF
    inc  bc                                       ; $5AFF: $03
    rst  $38                                      ; $5B00: $FF
    rst  $38                                      ; $5B01: $FF
    rst  $38                                      ; $5B02: $FF
    rst  $38                                      ; $5B03: $FF
    rst  $38                                      ; $5B04: $FF
    rst  $38                                      ; $5B05: $FF
    ldh  a, [rIE]                                 ; $5B06: $F0 $FF
    add  b                                        ; $5B08: $80
    ldh  a, [rP1]                                 ; $5B09: $F0 $00
    add  b                                        ; $5B0B: $80

jr_017_5B0C:
    nop                                           ; $5B0C: $00
    nop                                           ; $5B0D: $00
    nop                                           ; $5B0E: $00
    nop                                           ; $5B0F: $00
    nop                                           ; $5B10: $00
    nop                                           ; $5B11: $00
    nop                                           ; $5B12: $00
    nop                                           ; $5B13: $00
    nop                                           ; $5B14: $00
    nop                                           ; $5B15: $00
    rrca                                          ; $5B16: $0F
    rrca                                          ; $5B17: $0F
    ld   a, a                                     ; $5B18: $7F
    ld   a, b                                     ; $5B19: $78
    rst  $38                                      ; $5B1A: $FF
    ret  nz                                       ; $5B1B: $C0

    rst  $38                                      ; $5B1C: $FF
    nop                                           ; $5B1D: $00
    rst  $38                                      ; $5B1E: $FF
    nop                                           ; $5B1F: $00
    ret  nc                                       ; $5B20: $D0

    jr   nc, jr_017_5AF3                          ; $5B21: $30 $D0

    jr   nc, jr_017_5AF5                          ; $5B23: $30 $D0

    jr   nc, jr_017_5AB7                          ; $5B25: $30 $90

    ld   [hl], b                                  ; $5B27: $70
    and  b                                        ; $5B28: $A0
    ld   h, b                                     ; $5B29: $60
    jr   nz, jr_017_5B0C                          ; $5B2A: $20 $E0

    ld   b, b                                     ; $5B2C: $40
    ret  nz                                       ; $5B2D: $C0

    add  b                                        ; $5B2E: $80
    add  b                                        ; $5B2F: $80
    ccf                                           ; $5B30: $3F
    nop                                           ; $5B31: $00
    ccf                                           ; $5B32: $3F

jr_017_5B33:
    nop                                           ; $5B33: $00
    ccf                                           ; $5B34: $3F

jr_017_5B35:
    nop                                           ; $5B35: $00
    ld   a, a                                     ; $5B36: $7F
    nop                                           ; $5B37: $00
    ld   a, a                                     ; $5B38: $7F
    nop                                           ; $5B39: $00
    rst  $38                                      ; $5B3A: $FF
    nop                                           ; $5B3B: $00
    rst  $38                                      ; $5B3C: $FF
    nop                                           ; $5B3D: $00
    rst  $38                                      ; $5B3E: $FF
    nop                                           ; $5B3F: $00
    ld   [hl], b                                  ; $5B40: $70
    ld   hl, sp+$20                               ; $5B41: $F8 $20
    ld   [hl], b                                  ; $5B43: $70
    nop                                           ; $5B44: $00
    jr   nz, jr_017_5B57                          ; $5B45: $20 $10

    nop                                           ; $5B47: $00
    ld   [$0400], sp                              ; $5B48: $08 $00 $04
    nop                                           ; $5B4B: $00

jr_017_5B4C:
    nop                                           ; $5B4C: $00
    nop                                           ; $5B4D: $00
    nop                                           ; $5B4E: $00
    nop                                           ; $5B4F: $00
    adc  a                                        ; $5B50: $8F
    adc  h                                        ; $5B51: $8C
    rst  $18                                      ; $5B52: $DF
    ld   e, b                                     ; $5B53: $58
    rst  $38                                      ; $5B54: $FF
    inc  a                                        ; $5B55: $3C
    rst  $38                                      ; $5B56: $FF

jr_017_5B57:
    inc  e                                        ; $5B57: $1C
    rst  $38                                      ; $5B58: $FF
    inc  c                                        ; $5B59: $0C
    rst  $38                                      ; $5B5A: $FF
    inc  c                                        ; $5B5B: $0C
    rst  $38                                      ; $5B5C: $FF
    inc  b                                        ; $5B5D: $04
    rst  $38                                      ; $5B5E: $FF
    nop                                           ; $5B5F: $00
    ret  nc                                       ; $5B60: $D0

    jr   nc, jr_017_5B33                          ; $5B61: $30 $D0

    jr   nc, jr_017_5B35                          ; $5B63: $30 $D0

    jr   nc, jr_017_5AF7                          ; $5B65: $30 $90

    ld   [hl], b                                  ; $5B67: $70
    and  b                                        ; $5B68: $A0
    ld   h, b                                     ; $5B69: $60
    jr   nz, jr_017_5B4C                          ; $5B6A: $20 $E0

    ld   b, b                                     ; $5B6C: $40
    ret  nz                                       ; $5B6D: $C0

    add  b                                        ; $5B6E: $80
    add  b                                        ; $5B6F: $80
    ccf                                           ; $5B70: $3F
    nop                                           ; $5B71: $00
    ccf                                           ; $5B72: $3F
    nop                                           ; $5B73: $00
    ccf                                           ; $5B74: $3F
    rrca                                          ; $5B75: $0F
    ld   a, a                                     ; $5B76: $7F
    rrca                                          ; $5B77: $0F
    ld   a, a                                     ; $5B78: $7F
    rra                                           ; $5B79: $1F
    rst  $38                                      ; $5B7A: $FF
    rra                                           ; $5B7B: $1F
    rst  $38                                      ; $5B7C: $FF
    ccf                                           ; $5B7D: $3F
    rst  $38                                      ; $5B7E: $FF
    ld   a, a                                     ; $5B7F: $7F
    nop                                           ; $5B80: $00
    nop                                           ; $5B81: $00
    nop                                           ; $5B82: $00
    nop                                           ; $5B83: $00
    nop                                           ; $5B84: $00
    nop                                           ; $5B85: $00
    nop                                           ; $5B86: $00
    nop                                           ; $5B87: $00
    nop                                           ; $5B88: $00
    nop                                           ; $5B89: $00
    nop                                           ; $5B8A: $00
    nop                                           ; $5B8B: $00
    nop                                           ; $5B8C: $00
    nop                                           ; $5B8D: $00
    nop                                           ; $5B8E: $00
    nop                                           ; $5B8F: $00
    rst  $38                                      ; $5B90: $FF
    nop                                           ; $5B91: $00
    rst  $38                                      ; $5B92: $FF
    nop                                           ; $5B93: $00
    rst  $38                                      ; $5B94: $FF
    nop                                           ; $5B95: $00
    rst  $38                                      ; $5B96: $FF
    ldh  [rIE], a                                 ; $5B97: $E0 $FF
    ld   hl, sp-$01                               ; $5B99: $F8 $FF
    DB   $FC                                      ; $5B9B: $FC
    rst  $38                                      ; $5B9C: $FF
    cp   $FF                                      ; $5B9D: $FE $FF
    rst  $38                                      ; $5B9F: $FF
    nop                                           ; $5BA0: $00
    nop                                           ; $5BA1: $00
    nop                                           ; $5BA2: $00
    nop                                           ; $5BA3: $00
    nop                                           ; $5BA4: $00
    nop                                           ; $5BA5: $00
    nop                                           ; $5BA6: $00
    nop                                           ; $5BA7: $00
    nop                                           ; $5BA8: $00
    nop                                           ; $5BA9: $00
    nop                                           ; $5BAA: $00
    nop                                           ; $5BAB: $00
    nop                                           ; $5BAC: $00
    nop                                           ; $5BAD: $00
    nop                                           ; $5BAE: $00
    nop                                           ; $5BAF: $00
    rst  $38                                      ; $5BB0: $FF
    nop                                           ; $5BB1: $00
    rst  $38                                      ; $5BB2: $FF

jr_017_5BB3:
    nop                                           ; $5BB3: $00
    rst  $38                                      ; $5BB4: $FF
    inc  bc                                       ; $5BB5: $03
    rst  $38                                      ; $5BB6: $FF
    rrca                                          ; $5BB7: $0F
    rst  $38                                      ; $5BB8: $FF

jr_017_5BB9:
    rra                                           ; $5BB9: $1F
    rst  $38                                      ; $5BBA: $FF
    ld   a, a                                     ; $5BBB: $7F
    rst  $38                                      ; $5BBC: $FF
    rst  $38                                      ; $5BBD: $FF
    rst  $38                                      ; $5BBE: $FF
    rst  $38                                      ; $5BBF: $FF
    nop                                           ; $5BC0: $00
    nop                                           ; $5BC1: $00
    nop                                           ; $5BC2: $00
    nop                                           ; $5BC3: $00
    nop                                           ; $5BC4: $00
    nop                                           ; $5BC5: $00
    nop                                           ; $5BC6: $00
    nop                                           ; $5BC7: $00
    nop                                           ; $5BC8: $00
    nop                                           ; $5BC9: $00
    nop                                           ; $5BCA: $00
    nop                                           ; $5BCB: $00
    nop                                           ; $5BCC: $00
    nop                                           ; $5BCD: $00
    nop                                           ; $5BCE: $00
    nop                                           ; $5BCF: $00
    rst  $38                                      ; $5BD0: $FF
    rra                                           ; $5BD1: $1F
    rst  $38                                      ; $5BD2: $FF
    ld   a, a                                     ; $5BD3: $7F
    rst  $38                                      ; $5BD4: $FF

jr_017_5BD5:
    rst  $38                                      ; $5BD5: $FF
    rst  $38                                      ; $5BD6: $FF

jr_017_5BD7:
    rst  $38                                      ; $5BD7: $FF
    rst  $38                                      ; $5BD8: $FF
    rst  $38                                      ; $5BD9: $FF
    rst  $38                                      ; $5BDA: $FF
    rst  $38                                      ; $5BDB: $FF
    rst  $38                                      ; $5BDC: $FF
    rst  $38                                      ; $5BDD: $FF
    rst  $38                                      ; $5BDE: $FF
    rst  $38                                      ; $5BDF: $FF
    add  b                                        ; $5BE0: $80
    add  b                                        ; $5BE1: $80
    ld   b, b                                     ; $5BE2: $40
    ret  nz                                       ; $5BE3: $C0

    and  b                                        ; $5BE4: $A0
    ld   h, b                                     ; $5BE5: $60
    ret  nc                                       ; $5BE6: $D0

    jr   nc, jr_017_5BB9                          ; $5BE7: $30 $D0

    jr   nc, jr_017_5BB3                          ; $5BE9: $30 $C8

    jr   c, jr_017_5BD5                           ; $5BEB: $38 $E8

    jr   jr_017_5BD7                              ; $5BED: $18 $E8

    jr   @+$01                                    ; $5BEF: $18 $FF

    ld   a, a                                     ; $5BF1: $7F
    rst  $38                                      ; $5BF2: $FF
    ccf                                           ; $5BF3: $3F
    ld   a, a                                     ; $5BF4: $7F
    rra                                           ; $5BF5: $1F
    ccf                                           ; $5BF6: $3F
    rrca                                          ; $5BF7: $0F
    ccf                                           ; $5BF8: $3F
    rrca                                          ; $5BF9: $0F
    ccf                                           ; $5BFA: $3F
    rlca                                          ; $5BFB: $07
    rra                                           ; $5BFC: $1F
    rlca                                          ; $5BFD: $07
    rra                                           ; $5BFE: $1F
    rlca                                          ; $5BFF: $07
    rst  $38                                      ; $5C00: $FF
    nop                                           ; $5C01: $00
    rst  $38                                      ; $5C02: $FF
    nop                                           ; $5C03: $00
    rst  $38                                      ; $5C04: $FF
    nop                                           ; $5C05: $00
    rst  $38                                      ; $5C06: $FF
    nop                                           ; $5C07: $00
    rst  $38                                      ; $5C08: $FF
    rla                                           ; $5C09: $17
    rst  $38                                      ; $5C0A: $FF
    nop                                           ; $5C0B: $00
    rst  $38                                      ; $5C0C: $FF
    nop                                           ; $5C0D: $00
    rst  $38                                      ; $5C0E: $FF
    nop                                           ; $5C0F: $00
    nop                                           ; $5C10: $00
    nop                                           ; $5C11: $00
    nop                                           ; $5C12: $00
    nop                                           ; $5C13: $00
    nop                                           ; $5C14: $00
    nop                                           ; $5C15: $00
    nop                                           ; $5C16: $00
    nop                                           ; $5C17: $00
    rla                                           ; $5C18: $17
    rla                                           ; $5C19: $17
    nop                                           ; $5C1A: $00
    nop                                           ; $5C1B: $00
    nop                                           ; $5C1C: $00
    nop                                           ; $5C1D: $00
    nop                                           ; $5C1E: $00
    nop                                           ; $5C1F: $00
    rst  $38                                      ; $5C20: $FF
    nop                                           ; $5C21: $00
    rst  $38                                      ; $5C22: $FF
    nop                                           ; $5C23: $00
    rst  $38                                      ; $5C24: $FF
    nop                                           ; $5C25: $00
    rst  $38                                      ; $5C26: $FF
    nop                                           ; $5C27: $00
    rst  $38                                      ; $5C28: $FF
    ret  nz                                       ; $5C29: $C0

    rst  $38                                      ; $5C2A: $FF
    ldh  a, [rIE]                                 ; $5C2B: $F0 $FF
    ld   a, b                                     ; $5C2D: $78
    rst  $38                                      ; $5C2E: $FF
    inc  e                                        ; $5C2F: $1C
    nop                                           ; $5C30: $00
    nop                                           ; $5C31: $00
    nop                                           ; $5C32: $00
    nop                                           ; $5C33: $00
    nop                                           ; $5C34: $00
    nop                                           ; $5C35: $00
    nop                                           ; $5C36: $00
    nop                                           ; $5C37: $00
    ret  nz                                       ; $5C38: $C0

    ret  nz                                       ; $5C39: $C0

    ldh  a, [$FFF0]                               ; $5C3A: $F0 $F0
    ld   a, b                                     ; $5C3C: $78
    ld   a, b                                     ; $5C3D: $78
    inc  e                                        ; $5C3E: $1C
    inc  e                                        ; $5C3F: $1C
    rst  $38                                      ; $5C40: $FF
    nop                                           ; $5C41: $00
    rst  $38                                      ; $5C42: $FF
    nop                                           ; $5C43: $00
    rst  $38                                      ; $5C44: $FF
    nop                                           ; $5C45: $00
    rst  $38                                      ; $5C46: $FF
    nop                                           ; $5C47: $00
    rst  $38                                      ; $5C48: $FF
    nop                                           ; $5C49: $00
    rst  $38                                      ; $5C4A: $FF
    ld   bc, $1FFF                                ; $5C4B: $01 $FF $1F
    rst  $38                                      ; $5C4E: $FF
    ld   a, a                                     ; $5C4F: $7F
    nop                                           ; $5C50: $00
    nop                                           ; $5C51: $00
    nop                                           ; $5C52: $00
    nop                                           ; $5C53: $00
    nop                                           ; $5C54: $00
    nop                                           ; $5C55: $00
    nop                                           ; $5C56: $00
    nop                                           ; $5C57: $00
    nop                                           ; $5C58: $00
    nop                                           ; $5C59: $00
    ld   bc, $1F01                                ; $5C5A: $01 $01 $1F
    rra                                           ; $5C5D: $1F
    ld   a, a                                     ; $5C5E: $7F
    ld   a, a                                     ; $5C5F: $7F
    rst  $38                                      ; $5C60: $FF
    inc  c                                        ; $5C61: $0C
    rst  $38                                      ; $5C62: $FF
    jr   nc, @+$01                                ; $5C63: $30 $FF

    ld   h, b                                     ; $5C65: $60
    rst  $38                                      ; $5C66: $FF
    ret  nz                                       ; $5C67: $C0

    rst  $38                                      ; $5C68: $FF
    ret  nz                                       ; $5C69: $C0

    rst  $38                                      ; $5C6A: $FF
    add  b                                        ; $5C6B: $80
    rst  $38                                      ; $5C6C: $FF
    add  b                                        ; $5C6D: $80
    rst  $38                                      ; $5C6E: $FF
    add  b                                        ; $5C6F: $80
    inc  c                                        ; $5C70: $0C
    inc  c                                        ; $5C71: $0C
    jr   nc, jr_017_5CA4                          ; $5C72: $30 $30

    ld   h, b                                     ; $5C74: $60
    ld   h, b                                     ; $5C75: $60
    ret  nz                                       ; $5C76: $C0

    ret  nz                                       ; $5C77: $C0

    ret  nz                                       ; $5C78: $C0

    ret  nz                                       ; $5C79: $C0

    add  b                                        ; $5C7A: $80
    add  b                                        ; $5C7B: $80
    add  b                                        ; $5C7C: $80
    add  b                                        ; $5C7D: $80
    add  b                                        ; $5C7E: $80
    add  b                                        ; $5C7F: $80
    rst  $38                                      ; $5C80: $FF
    ld   c, $FF                                   ; $5C81: $0E $FF
    rrca                                          ; $5C83: $0F
    rst  $38                                      ; $5C84: $FF
    rlca                                          ; $5C85: $07
    rst  $38                                      ; $5C86: $FF
    rlca                                          ; $5C87: $07
    rst  $38                                      ; $5C88: $FF
    inc  bc                                       ; $5C89: $03
    rst  $38                                      ; $5C8A: $FF
    inc  bc                                       ; $5C8B: $03
    rst  $38                                      ; $5C8C: $FF
    ld   [bc], a                                  ; $5C8D: $02
    rst  $38                                      ; $5C8E: $FF
    ld   [bc], a                                  ; $5C8F: $02
    ld   c, $0E                                   ; $5C90: $0E $0E
    rrca                                          ; $5C92: $0F
    rrca                                          ; $5C93: $0F
    rlca                                          ; $5C94: $07
    rlca                                          ; $5C95: $07
    rlca                                          ; $5C96: $07
    rlca                                          ; $5C97: $07
    inc  bc                                       ; $5C98: $03
    inc  bc                                       ; $5C99: $03
    inc  bc                                       ; $5C9A: $03
    inc  bc                                       ; $5C9B: $03
    ld   [bc], a                                  ; $5C9C: $02
    ld   [bc], a                                  ; $5C9D: $02
    ld   [bc], a                                  ; $5C9E: $02
    ld   [bc], a                                  ; $5C9F: $02
    rst  $38                                      ; $5CA0: $FF
    ldh  a, [rIE]                                 ; $5CA1: $F0 $FF
    ret  nz                                       ; $5CA3: $C0

jr_017_5CA4:
    rst  $38                                      ; $5CA4: $FF
    add  b                                        ; $5CA5: $80
    rst  $38                                      ; $5CA6: $FF
    add  b                                        ; $5CA7: $80
    rst  $38                                      ; $5CA8: $FF
    nop                                           ; $5CA9: $00
    rst  $38                                      ; $5CAA: $FF
    nop                                           ; $5CAB: $00
    rst  $38                                      ; $5CAC: $FF
    nop                                           ; $5CAD: $00
    rst  $38                                      ; $5CAE: $FF
    nop                                           ; $5CAF: $00
    ldh  a, [$FFF0]                               ; $5CB0: $F0 $F0
    ret  nz                                       ; $5CB2: $C0

    ret  nz                                       ; $5CB3: $C0

    add  b                                        ; $5CB4: $80
    add  b                                        ; $5CB5: $80
    add  b                                        ; $5CB6: $80
    add  b                                        ; $5CB7: $80
    nop                                           ; $5CB8: $00
    nop                                           ; $5CB9: $00
    nop                                           ; $5CBA: $00
    nop                                           ; $5CBB: $00
    nop                                           ; $5CBC: $00
    nop                                           ; $5CBD: $00
    nop                                           ; $5CBE: $00
    nop                                           ; $5CBF: $00
    rst  $38                                      ; $5CC0: $FF
    ret  nz                                       ; $5CC1: $C0

    rst  $38                                      ; $5CC2: $FF
    jr   nz, @+$01                                ; $5CC3: $20 $FF

    nop                                           ; $5CC5: $00
    rst  $38                                      ; $5CC6: $FF
    nop                                           ; $5CC7: $00
    rst  $38                                      ; $5CC8: $FF
    nop                                           ; $5CC9: $00
    rst  $38                                      ; $5CCA: $FF
    nop                                           ; $5CCB: $00
    rst  $38                                      ; $5CCC: $FF
    nop                                           ; $5CCD: $00
    rst  $38                                      ; $5CCE: $FF
    nop                                           ; $5CCF: $00
    ret  nz                                       ; $5CD0: $C0

    ret  nz                                       ; $5CD1: $C0

    jr   nz, jr_017_5CF4                          ; $5CD2: $20 $20

    nop                                           ; $5CD4: $00
    nop                                           ; $5CD5: $00
    nop                                           ; $5CD6: $00
    nop                                           ; $5CD7: $00
    nop                                           ; $5CD8: $00
    nop                                           ; $5CD9: $00
    nop                                           ; $5CDA: $00
    nop                                           ; $5CDB: $00
    nop                                           ; $5CDC: $00
    nop                                           ; $5CDD: $00
    nop                                           ; $5CDE: $00
    nop                                           ; $5CDF: $00
    nop                                           ; $5CE0: $00
    nop                                           ; $5CE1: $00
    nop                                           ; $5CE2: $00
    nop                                           ; $5CE3: $00
    nop                                           ; $5CE4: $00
    nop                                           ; $5CE5: $00
    nop                                           ; $5CE6: $00
    nop                                           ; $5CE7: $00
    nop                                           ; $5CE8: $00
    nop                                           ; $5CE9: $00
    nop                                           ; $5CEA: $00
    nop                                           ; $5CEB: $00
    nop                                           ; $5CEC: $00
    nop                                           ; $5CED: $00
    nop                                           ; $5CEE: $00
    nop                                           ; $5CEF: $00
    nop                                           ; $5CF0: $00
    nop                                           ; $5CF1: $00
    nop                                           ; $5CF2: $00
    nop                                           ; $5CF3: $00

jr_017_5CF4:
    nop                                           ; $5CF4: $00
    nop                                           ; $5CF5: $00
    nop                                           ; $5CF6: $00
    nop                                           ; $5CF7: $00
    nop                                           ; $5CF8: $00
    nop                                           ; $5CF9: $00
    nop                                           ; $5CFA: $00
    nop                                           ; $5CFB: $00
    nop                                           ; $5CFC: $00
    nop                                           ; $5CFD: $00
    nop                                           ; $5CFE: $00
    nop                                           ; $5CFF: $00
    nop                                           ; $5D00: $00
    nop                                           ; $5D01: $00
    nop                                           ; $5D02: $00
    nop                                           ; $5D03: $00
    nop                                           ; $5D04: $00
    nop                                           ; $5D05: $00
    nop                                           ; $5D06: $00
    nop                                           ; $5D07: $00
    nop                                           ; $5D08: $00
    nop                                           ; $5D09: $00
    nop                                           ; $5D0A: $00
    nop                                           ; $5D0B: $00
    nop                                           ; $5D0C: $00
    nop                                           ; $5D0D: $00
    nop                                           ; $5D0E: $00
    nop                                           ; $5D0F: $00
    nop                                           ; $5D10: $00
    nop                                           ; $5D11: $00
    nop                                           ; $5D12: $00
    nop                                           ; $5D13: $00
    nop                                           ; $5D14: $00
    nop                                           ; $5D15: $00
    nop                                           ; $5D16: $00
    nop                                           ; $5D17: $00
    nop                                           ; $5D18: $00
    nop                                           ; $5D19: $00
    nop                                           ; $5D1A: $00
    nop                                           ; $5D1B: $00
    nop                                           ; $5D1C: $00
    nop                                           ; $5D1D: $00
    nop                                           ; $5D1E: $00
    nop                                           ; $5D1F: $00
    nop                                           ; $5D20: $00
    nop                                           ; $5D21: $00
    nop                                           ; $5D22: $00
    nop                                           ; $5D23: $00
    nop                                           ; $5D24: $00
    nop                                           ; $5D25: $00
    nop                                           ; $5D26: $00
    nop                                           ; $5D27: $00
    nop                                           ; $5D28: $00
    nop                                           ; $5D29: $00
    nop                                           ; $5D2A: $00
    nop                                           ; $5D2B: $00
    nop                                           ; $5D2C: $00
    nop                                           ; $5D2D: $00
    nop                                           ; $5D2E: $00
    nop                                           ; $5D2F: $00
    nop                                           ; $5D30: $00
    nop                                           ; $5D31: $00
    nop                                           ; $5D32: $00
    nop                                           ; $5D33: $00
    nop                                           ; $5D34: $00
    nop                                           ; $5D35: $00
    nop                                           ; $5D36: $00
    nop                                           ; $5D37: $00
    nop                                           ; $5D38: $00
    nop                                           ; $5D39: $00
    nop                                           ; $5D3A: $00
    nop                                           ; $5D3B: $00
    nop                                           ; $5D3C: $00
    nop                                           ; $5D3D: $00
    nop                                           ; $5D3E: $00
    nop                                           ; $5D3F: $00
    nop                                           ; $5D40: $00
    nop                                           ; $5D41: $00
    nop                                           ; $5D42: $00
    nop                                           ; $5D43: $00
    nop                                           ; $5D44: $00
    nop                                           ; $5D45: $00
    nop                                           ; $5D46: $00
    nop                                           ; $5D47: $00
    nop                                           ; $5D48: $00
    nop                                           ; $5D49: $00
    nop                                           ; $5D4A: $00
    nop                                           ; $5D4B: $00
    nop                                           ; $5D4C: $00
    nop                                           ; $5D4D: $00
    nop                                           ; $5D4E: $00
    nop                                           ; $5D4F: $00
    nop                                           ; $5D50: $00
    nop                                           ; $5D51: $00
    nop                                           ; $5D52: $00
    nop                                           ; $5D53: $00
    nop                                           ; $5D54: $00
    nop                                           ; $5D55: $00
    nop                                           ; $5D56: $00
    nop                                           ; $5D57: $00
    nop                                           ; $5D58: $00
    nop                                           ; $5D59: $00
    nop                                           ; $5D5A: $00
    nop                                           ; $5D5B: $00
    nop                                           ; $5D5C: $00
    nop                                           ; $5D5D: $00
    nop                                           ; $5D5E: $00
    nop                                           ; $5D5F: $00
    nop                                           ; $5D60: $00
    nop                                           ; $5D61: $00
    nop                                           ; $5D62: $00
    nop                                           ; $5D63: $00
    nop                                           ; $5D64: $00
    nop                                           ; $5D65: $00
    nop                                           ; $5D66: $00
    nop                                           ; $5D67: $00
    nop                                           ; $5D68: $00
    nop                                           ; $5D69: $00
    nop                                           ; $5D6A: $00
    nop                                           ; $5D6B: $00
    nop                                           ; $5D6C: $00
    nop                                           ; $5D6D: $00
    nop                                           ; $5D6E: $00
    nop                                           ; $5D6F: $00
    nop                                           ; $5D70: $00
    nop                                           ; $5D71: $00
    nop                                           ; $5D72: $00
    nop                                           ; $5D73: $00
    nop                                           ; $5D74: $00
    nop                                           ; $5D75: $00
    nop                                           ; $5D76: $00
    nop                                           ; $5D77: $00
    nop                                           ; $5D78: $00
    nop                                           ; $5D79: $00
    nop                                           ; $5D7A: $00
    nop                                           ; $5D7B: $00
    nop                                           ; $5D7C: $00
    nop                                           ; $5D7D: $00
    nop                                           ; $5D7E: $00
    nop                                           ; $5D7F: $00
    nop                                           ; $5D80: $00
    nop                                           ; $5D81: $00
    nop                                           ; $5D82: $00
    nop                                           ; $5D83: $00
    nop                                           ; $5D84: $00
    nop                                           ; $5D85: $00
    nop                                           ; $5D86: $00
    nop                                           ; $5D87: $00
    nop                                           ; $5D88: $00
    nop                                           ; $5D89: $00
    nop                                           ; $5D8A: $00
    nop                                           ; $5D8B: $00
    nop                                           ; $5D8C: $00
    nop                                           ; $5D8D: $00
    nop                                           ; $5D8E: $00
    nop                                           ; $5D8F: $00
    nop                                           ; $5D90: $00
    nop                                           ; $5D91: $00
    nop                                           ; $5D92: $00
    nop                                           ; $5D93: $00
    nop                                           ; $5D94: $00
    nop                                           ; $5D95: $00
    nop                                           ; $5D96: $00
    nop                                           ; $5D97: $00
    nop                                           ; $5D98: $00
    nop                                           ; $5D99: $00
    nop                                           ; $5D9A: $00
    nop                                           ; $5D9B: $00
    nop                                           ; $5D9C: $00
    nop                                           ; $5D9D: $00
    nop                                           ; $5D9E: $00
    nop                                           ; $5D9F: $00
    nop                                           ; $5DA0: $00
    nop                                           ; $5DA1: $00
    nop                                           ; $5DA2: $00
    nop                                           ; $5DA3: $00
    nop                                           ; $5DA4: $00
    nop                                           ; $5DA5: $00
    nop                                           ; $5DA6: $00
    nop                                           ; $5DA7: $00
    nop                                           ; $5DA8: $00
    nop                                           ; $5DA9: $00
    nop                                           ; $5DAA: $00
    nop                                           ; $5DAB: $00
    nop                                           ; $5DAC: $00
    nop                                           ; $5DAD: $00
    nop                                           ; $5DAE: $00
    nop                                           ; $5DAF: $00
    nop                                           ; $5DB0: $00
    nop                                           ; $5DB1: $00
    nop                                           ; $5DB2: $00
    nop                                           ; $5DB3: $00
    nop                                           ; $5DB4: $00
    nop                                           ; $5DB5: $00
    nop                                           ; $5DB6: $00
    nop                                           ; $5DB7: $00
    nop                                           ; $5DB8: $00
    nop                                           ; $5DB9: $00
    nop                                           ; $5DBA: $00
    nop                                           ; $5DBB: $00
    nop                                           ; $5DBC: $00
    nop                                           ; $5DBD: $00
    nop                                           ; $5DBE: $00
    nop                                           ; $5DBF: $00
    nop                                           ; $5DC0: $00
    nop                                           ; $5DC1: $00
    nop                                           ; $5DC2: $00
    nop                                           ; $5DC3: $00
    nop                                           ; $5DC4: $00
    nop                                           ; $5DC5: $00
    nop                                           ; $5DC6: $00
    nop                                           ; $5DC7: $00
    nop                                           ; $5DC8: $00
    nop                                           ; $5DC9: $00
    nop                                           ; $5DCA: $00
    nop                                           ; $5DCB: $00
    nop                                           ; $5DCC: $00
    nop                                           ; $5DCD: $00
    nop                                           ; $5DCE: $00
    nop                                           ; $5DCF: $00
    nop                                           ; $5DD0: $00
    nop                                           ; $5DD1: $00
    nop                                           ; $5DD2: $00
    nop                                           ; $5DD3: $00
    nop                                           ; $5DD4: $00
    nop                                           ; $5DD5: $00
    nop                                           ; $5DD6: $00
    nop                                           ; $5DD7: $00
    nop                                           ; $5DD8: $00
    nop                                           ; $5DD9: $00
    nop                                           ; $5DDA: $00
    nop                                           ; $5DDB: $00
    nop                                           ; $5DDC: $00
    nop                                           ; $5DDD: $00
    nop                                           ; $5DDE: $00
    nop                                           ; $5DDF: $00
    nop                                           ; $5DE0: $00
    nop                                           ; $5DE1: $00
    nop                                           ; $5DE2: $00
    nop                                           ; $5DE3: $00
    nop                                           ; $5DE4: $00
    nop                                           ; $5DE5: $00
    nop                                           ; $5DE6: $00
    nop                                           ; $5DE7: $00
    nop                                           ; $5DE8: $00
    nop                                           ; $5DE9: $00
    nop                                           ; $5DEA: $00
    nop                                           ; $5DEB: $00
    nop                                           ; $5DEC: $00
    nop                                           ; $5DED: $00
    nop                                           ; $5DEE: $00
    nop                                           ; $5DEF: $00
    nop                                           ; $5DF0: $00
    nop                                           ; $5DF1: $00
    nop                                           ; $5DF2: $00
    nop                                           ; $5DF3: $00
    nop                                           ; $5DF4: $00
    nop                                           ; $5DF5: $00
    nop                                           ; $5DF6: $00
    nop                                           ; $5DF7: $00
    nop                                           ; $5DF8: $00
    nop                                           ; $5DF9: $00
    nop                                           ; $5DFA: $00
    nop                                           ; $5DFB: $00
    nop                                           ; $5DFC: $00
    nop                                           ; $5DFD: $00
    nop                                           ; $5DFE: $00
    nop                                           ; $5DFF: $00
    nop                                           ; $5E00: $00
    nop                                           ; $5E01: $00
    nop                                           ; $5E02: $00
    nop                                           ; $5E03: $00
    nop                                           ; $5E04: $00
    nop                                           ; $5E05: $00
    nop                                           ; $5E06: $00
    nop                                           ; $5E07: $00
    nop                                           ; $5E08: $00
    nop                                           ; $5E09: $00
    nop                                           ; $5E0A: $00
    nop                                           ; $5E0B: $00
    nop                                           ; $5E0C: $00
    nop                                           ; $5E0D: $00
    nop                                           ; $5E0E: $00
    nop                                           ; $5E0F: $00
    nop                                           ; $5E10: $00
    nop                                           ; $5E11: $00
    nop                                           ; $5E12: $00
    nop                                           ; $5E13: $00
    nop                                           ; $5E14: $00
    nop                                           ; $5E15: $00
    nop                                           ; $5E16: $00
    nop                                           ; $5E17: $00
    nop                                           ; $5E18: $00
    nop                                           ; $5E19: $00
    nop                                           ; $5E1A: $00
    nop                                           ; $5E1B: $00
    nop                                           ; $5E1C: $00
    nop                                           ; $5E1D: $00
    nop                                           ; $5E1E: $00
    nop                                           ; $5E1F: $00
    nop                                           ; $5E20: $00
    nop                                           ; $5E21: $00
    nop                                           ; $5E22: $00
    nop                                           ; $5E23: $00
    nop                                           ; $5E24: $00
    nop                                           ; $5E25: $00
    nop                                           ; $5E26: $00
    nop                                           ; $5E27: $00
    nop                                           ; $5E28: $00
    nop                                           ; $5E29: $00
    nop                                           ; $5E2A: $00
    nop                                           ; $5E2B: $00
    nop                                           ; $5E2C: $00
    nop                                           ; $5E2D: $00
    nop                                           ; $5E2E: $00
    nop                                           ; $5E2F: $00
    nop                                           ; $5E30: $00
    nop                                           ; $5E31: $00
    nop                                           ; $5E32: $00
    nop                                           ; $5E33: $00
    nop                                           ; $5E34: $00
    nop                                           ; $5E35: $00
    nop                                           ; $5E36: $00
    nop                                           ; $5E37: $00
    nop                                           ; $5E38: $00
    nop                                           ; $5E39: $00
    nop                                           ; $5E3A: $00
    nop                                           ; $5E3B: $00
    nop                                           ; $5E3C: $00
    nop                                           ; $5E3D: $00
    nop                                           ; $5E3E: $00
    nop                                           ; $5E3F: $00
    nop                                           ; $5E40: $00
    nop                                           ; $5E41: $00
    nop                                           ; $5E42: $00
    nop                                           ; $5E43: $00
    nop                                           ; $5E44: $00
    nop                                           ; $5E45: $00
    nop                                           ; $5E46: $00
    nop                                           ; $5E47: $00
    nop                                           ; $5E48: $00
    nop                                           ; $5E49: $00
    nop                                           ; $5E4A: $00
    nop                                           ; $5E4B: $00
    nop                                           ; $5E4C: $00
    nop                                           ; $5E4D: $00
    nop                                           ; $5E4E: $00
    nop                                           ; $5E4F: $00
    nop                                           ; $5E50: $00
    nop                                           ; $5E51: $00
    nop                                           ; $5E52: $00
    nop                                           ; $5E53: $00
    nop                                           ; $5E54: $00
    nop                                           ; $5E55: $00
    nop                                           ; $5E56: $00
    nop                                           ; $5E57: $00
    nop                                           ; $5E58: $00
    nop                                           ; $5E59: $00
    nop                                           ; $5E5A: $00
    nop                                           ; $5E5B: $00
    nop                                           ; $5E5C: $00
    nop                                           ; $5E5D: $00
    nop                                           ; $5E5E: $00
    nop                                           ; $5E5F: $00
    nop                                           ; $5E60: $00
    nop                                           ; $5E61: $00
    nop                                           ; $5E62: $00
    nop                                           ; $5E63: $00
    nop                                           ; $5E64: $00
    nop                                           ; $5E65: $00
    nop                                           ; $5E66: $00
    nop                                           ; $5E67: $00
    nop                                           ; $5E68: $00
    nop                                           ; $5E69: $00
    nop                                           ; $5E6A: $00
    nop                                           ; $5E6B: $00
    nop                                           ; $5E6C: $00
    nop                                           ; $5E6D: $00
    nop                                           ; $5E6E: $00
    nop                                           ; $5E6F: $00
    nop                                           ; $5E70: $00
    nop                                           ; $5E71: $00
    nop                                           ; $5E72: $00
    nop                                           ; $5E73: $00
    nop                                           ; $5E74: $00
    nop                                           ; $5E75: $00
    nop                                           ; $5E76: $00
    nop                                           ; $5E77: $00
    nop                                           ; $5E78: $00
    nop                                           ; $5E79: $00
    nop                                           ; $5E7A: $00
    nop                                           ; $5E7B: $00
    nop                                           ; $5E7C: $00
    nop                                           ; $5E7D: $00
    nop                                           ; $5E7E: $00
    nop                                           ; $5E7F: $00
    nop                                           ; $5E80: $00
    nop                                           ; $5E81: $00
    nop                                           ; $5E82: $00
    nop                                           ; $5E83: $00
    nop                                           ; $5E84: $00
    nop                                           ; $5E85: $00
    nop                                           ; $5E86: $00
    nop                                           ; $5E87: $00
    nop                                           ; $5E88: $00
    nop                                           ; $5E89: $00
    nop                                           ; $5E8A: $00
    nop                                           ; $5E8B: $00
    nop                                           ; $5E8C: $00
    nop                                           ; $5E8D: $00
    nop                                           ; $5E8E: $00
    nop                                           ; $5E8F: $00
    nop                                           ; $5E90: $00
    nop                                           ; $5E91: $00
    nop                                           ; $5E92: $00
    nop                                           ; $5E93: $00
    nop                                           ; $5E94: $00
    nop                                           ; $5E95: $00
    nop                                           ; $5E96: $00
    nop                                           ; $5E97: $00
    nop                                           ; $5E98: $00
    nop                                           ; $5E99: $00
    nop                                           ; $5E9A: $00
    nop                                           ; $5E9B: $00
    nop                                           ; $5E9C: $00
    nop                                           ; $5E9D: $00
    nop                                           ; $5E9E: $00
    nop                                           ; $5E9F: $00
    nop                                           ; $5EA0: $00
    nop                                           ; $5EA1: $00
    nop                                           ; $5EA2: $00
    nop                                           ; $5EA3: $00
    nop                                           ; $5EA4: $00
    nop                                           ; $5EA5: $00
    nop                                           ; $5EA6: $00
    nop                                           ; $5EA7: $00
    nop                                           ; $5EA8: $00
    nop                                           ; $5EA9: $00
    nop                                           ; $5EAA: $00
    nop                                           ; $5EAB: $00
    nop                                           ; $5EAC: $00
    nop                                           ; $5EAD: $00
    nop                                           ; $5EAE: $00
    nop                                           ; $5EAF: $00
    nop                                           ; $5EB0: $00
    nop                                           ; $5EB1: $00
    nop                                           ; $5EB2: $00
    nop                                           ; $5EB3: $00
    nop                                           ; $5EB4: $00
    nop                                           ; $5EB5: $00
    nop                                           ; $5EB6: $00
    nop                                           ; $5EB7: $00
    nop                                           ; $5EB8: $00
    nop                                           ; $5EB9: $00
    nop                                           ; $5EBA: $00
    nop                                           ; $5EBB: $00
    nop                                           ; $5EBC: $00
    nop                                           ; $5EBD: $00
    nop                                           ; $5EBE: $00
    nop                                           ; $5EBF: $00
    nop                                           ; $5EC0: $00
    nop                                           ; $5EC1: $00
    nop                                           ; $5EC2: $00
    nop                                           ; $5EC3: $00
    nop                                           ; $5EC4: $00
    nop                                           ; $5EC5: $00
    nop                                           ; $5EC6: $00
    nop                                           ; $5EC7: $00
    nop                                           ; $5EC8: $00
    nop                                           ; $5EC9: $00
    nop                                           ; $5ECA: $00
    nop                                           ; $5ECB: $00
    nop                                           ; $5ECC: $00
    nop                                           ; $5ECD: $00
    nop                                           ; $5ECE: $00
    nop                                           ; $5ECF: $00
    nop                                           ; $5ED0: $00
    nop                                           ; $5ED1: $00
    nop                                           ; $5ED2: $00
    nop                                           ; $5ED3: $00
    nop                                           ; $5ED4: $00
    nop                                           ; $5ED5: $00
    nop                                           ; $5ED6: $00
    nop                                           ; $5ED7: $00
    nop                                           ; $5ED8: $00
    nop                                           ; $5ED9: $00
    nop                                           ; $5EDA: $00
    nop                                           ; $5EDB: $00
    nop                                           ; $5EDC: $00
    nop                                           ; $5EDD: $00
    nop                                           ; $5EDE: $00
    nop                                           ; $5EDF: $00
    nop                                           ; $5EE0: $00
    nop                                           ; $5EE1: $00
    nop                                           ; $5EE2: $00
    nop                                           ; $5EE3: $00
    nop                                           ; $5EE4: $00
    nop                                           ; $5EE5: $00
    nop                                           ; $5EE6: $00
    nop                                           ; $5EE7: $00
    nop                                           ; $5EE8: $00
    nop                                           ; $5EE9: $00
    nop                                           ; $5EEA: $00
    nop                                           ; $5EEB: $00
    nop                                           ; $5EEC: $00
    nop                                           ; $5EED: $00
    nop                                           ; $5EEE: $00
    nop                                           ; $5EEF: $00
    nop                                           ; $5EF0: $00
    nop                                           ; $5EF1: $00
    nop                                           ; $5EF2: $00
    nop                                           ; $5EF3: $00
    nop                                           ; $5EF4: $00
    nop                                           ; $5EF5: $00
    nop                                           ; $5EF6: $00
    nop                                           ; $5EF7: $00
    nop                                           ; $5EF8: $00
    nop                                           ; $5EF9: $00
    nop                                           ; $5EFA: $00
    nop                                           ; $5EFB: $00
    nop                                           ; $5EFC: $00
    nop                                           ; $5EFD: $00
    nop                                           ; $5EFE: $00
    nop                                           ; $5EFF: $00
    nop                                           ; $5F00: $00
    nop                                           ; $5F01: $00
    nop                                           ; $5F02: $00
    nop                                           ; $5F03: $00
    nop                                           ; $5F04: $00
    nop                                           ; $5F05: $00
    nop                                           ; $5F06: $00
    nop                                           ; $5F07: $00
    nop                                           ; $5F08: $00
    nop                                           ; $5F09: $00
    nop                                           ; $5F0A: $00
    nop                                           ; $5F0B: $00
    nop                                           ; $5F0C: $00
    nop                                           ; $5F0D: $00
    nop                                           ; $5F0E: $00
    nop                                           ; $5F0F: $00
    nop                                           ; $5F10: $00
    nop                                           ; $5F11: $00
    nop                                           ; $5F12: $00
    nop                                           ; $5F13: $00
    nop                                           ; $5F14: $00
    nop                                           ; $5F15: $00
    nop                                           ; $5F16: $00
    nop                                           ; $5F17: $00
    nop                                           ; $5F18: $00
    nop                                           ; $5F19: $00
    nop                                           ; $5F1A: $00
    nop                                           ; $5F1B: $00
    nop                                           ; $5F1C: $00
    nop                                           ; $5F1D: $00
    nop                                           ; $5F1E: $00
    nop                                           ; $5F1F: $00
    nop                                           ; $5F20: $00
    nop                                           ; $5F21: $00
    nop                                           ; $5F22: $00
    nop                                           ; $5F23: $00
    nop                                           ; $5F24: $00
    nop                                           ; $5F25: $00
    nop                                           ; $5F26: $00
    nop                                           ; $5F27: $00
    nop                                           ; $5F28: $00
    nop                                           ; $5F29: $00
    nop                                           ; $5F2A: $00
    nop                                           ; $5F2B: $00
    nop                                           ; $5F2C: $00
    nop                                           ; $5F2D: $00
    nop                                           ; $5F2E: $00
    nop                                           ; $5F2F: $00
    nop                                           ; $5F30: $00
    nop                                           ; $5F31: $00
    nop                                           ; $5F32: $00
    nop                                           ; $5F33: $00
    nop                                           ; $5F34: $00
    nop                                           ; $5F35: $00
    nop                                           ; $5F36: $00
    nop                                           ; $5F37: $00
    nop                                           ; $5F38: $00
    nop                                           ; $5F39: $00
    nop                                           ; $5F3A: $00
    nop                                           ; $5F3B: $00
    nop                                           ; $5F3C: $00
    nop                                           ; $5F3D: $00
    nop                                           ; $5F3E: $00
    nop                                           ; $5F3F: $00
    nop                                           ; $5F40: $00
    nop                                           ; $5F41: $00
    nop                                           ; $5F42: $00
    nop                                           ; $5F43: $00
    nop                                           ; $5F44: $00
    nop                                           ; $5F45: $00
    nop                                           ; $5F46: $00
    nop                                           ; $5F47: $00
    nop                                           ; $5F48: $00
    nop                                           ; $5F49: $00
    nop                                           ; $5F4A: $00
    nop                                           ; $5F4B: $00
    nop                                           ; $5F4C: $00
    nop                                           ; $5F4D: $00
    nop                                           ; $5F4E: $00
    nop                                           ; $5F4F: $00
    nop                                           ; $5F50: $00
    nop                                           ; $5F51: $00
    nop                                           ; $5F52: $00
    nop                                           ; $5F53: $00
    nop                                           ; $5F54: $00
    nop                                           ; $5F55: $00
    nop                                           ; $5F56: $00
    nop                                           ; $5F57: $00
    nop                                           ; $5F58: $00
    nop                                           ; $5F59: $00
    nop                                           ; $5F5A: $00
    nop                                           ; $5F5B: $00
    nop                                           ; $5F5C: $00
    nop                                           ; $5F5D: $00
    nop                                           ; $5F5E: $00
    nop                                           ; $5F5F: $00
    nop                                           ; $5F60: $00
    nop                                           ; $5F61: $00
    nop                                           ; $5F62: $00
    nop                                           ; $5F63: $00
    nop                                           ; $5F64: $00
    nop                                           ; $5F65: $00
    nop                                           ; $5F66: $00
    nop                                           ; $5F67: $00
    nop                                           ; $5F68: $00
    nop                                           ; $5F69: $00
    nop                                           ; $5F6A: $00
    nop                                           ; $5F6B: $00
    nop                                           ; $5F6C: $00
    nop                                           ; $5F6D: $00
    nop                                           ; $5F6E: $00
    nop                                           ; $5F6F: $00
    nop                                           ; $5F70: $00
    nop                                           ; $5F71: $00
    nop                                           ; $5F72: $00
    nop                                           ; $5F73: $00
    nop                                           ; $5F74: $00
    nop                                           ; $5F75: $00
    nop                                           ; $5F76: $00
    nop                                           ; $5F77: $00
    nop                                           ; $5F78: $00
    nop                                           ; $5F79: $00
    nop                                           ; $5F7A: $00
    nop                                           ; $5F7B: $00
    nop                                           ; $5F7C: $00
    nop                                           ; $5F7D: $00
    nop                                           ; $5F7E: $00
    nop                                           ; $5F7F: $00
    nop                                           ; $5F80: $00
    nop                                           ; $5F81: $00
    nop                                           ; $5F82: $00
    nop                                           ; $5F83: $00
    nop                                           ; $5F84: $00
    nop                                           ; $5F85: $00
    nop                                           ; $5F86: $00
    nop                                           ; $5F87: $00
    nop                                           ; $5F88: $00
    nop                                           ; $5F89: $00
    nop                                           ; $5F8A: $00
    nop                                           ; $5F8B: $00
    nop                                           ; $5F8C: $00
    nop                                           ; $5F8D: $00
    nop                                           ; $5F8E: $00
    nop                                           ; $5F8F: $00
    nop                                           ; $5F90: $00
    nop                                           ; $5F91: $00
    nop                                           ; $5F92: $00
    nop                                           ; $5F93: $00
    nop                                           ; $5F94: $00
    nop                                           ; $5F95: $00
    nop                                           ; $5F96: $00
    nop                                           ; $5F97: $00
    nop                                           ; $5F98: $00
    nop                                           ; $5F99: $00
    nop                                           ; $5F9A: $00
    nop                                           ; $5F9B: $00
    nop                                           ; $5F9C: $00
    nop                                           ; $5F9D: $00
    nop                                           ; $5F9E: $00
    nop                                           ; $5F9F: $00
    nop                                           ; $5FA0: $00
    nop                                           ; $5FA1: $00
    nop                                           ; $5FA2: $00
    nop                                           ; $5FA3: $00
    nop                                           ; $5FA4: $00
    nop                                           ; $5FA5: $00
    nop                                           ; $5FA6: $00
    nop                                           ; $5FA7: $00
    nop                                           ; $5FA8: $00
    nop                                           ; $5FA9: $00
    nop                                           ; $5FAA: $00
    nop                                           ; $5FAB: $00
    nop                                           ; $5FAC: $00
    nop                                           ; $5FAD: $00
    nop                                           ; $5FAE: $00
    nop                                           ; $5FAF: $00
    nop                                           ; $5FB0: $00
    nop                                           ; $5FB1: $00
    nop                                           ; $5FB2: $00
    nop                                           ; $5FB3: $00
    nop                                           ; $5FB4: $00
    nop                                           ; $5FB5: $00
    nop                                           ; $5FB6: $00
    nop                                           ; $5FB7: $00
    nop                                           ; $5FB8: $00
    nop                                           ; $5FB9: $00
    nop                                           ; $5FBA: $00
    nop                                           ; $5FBB: $00
    nop                                           ; $5FBC: $00
    nop                                           ; $5FBD: $00
    nop                                           ; $5FBE: $00
    nop                                           ; $5FBF: $00
    nop                                           ; $5FC0: $00
    nop                                           ; $5FC1: $00
    nop                                           ; $5FC2: $00
    nop                                           ; $5FC3: $00
    nop                                           ; $5FC4: $00
    nop                                           ; $5FC5: $00
    nop                                           ; $5FC6: $00
    nop                                           ; $5FC7: $00
    nop                                           ; $5FC8: $00
    nop                                           ; $5FC9: $00
    nop                                           ; $5FCA: $00
    nop                                           ; $5FCB: $00
    nop                                           ; $5FCC: $00
    nop                                           ; $5FCD: $00
    nop                                           ; $5FCE: $00
    nop                                           ; $5FCF: $00
    nop                                           ; $5FD0: $00
    nop                                           ; $5FD1: $00
    nop                                           ; $5FD2: $00
    nop                                           ; $5FD3: $00
    nop                                           ; $5FD4: $00
    nop                                           ; $5FD5: $00
    nop                                           ; $5FD6: $00
    nop                                           ; $5FD7: $00
    nop                                           ; $5FD8: $00
    nop                                           ; $5FD9: $00
    nop                                           ; $5FDA: $00
    nop                                           ; $5FDB: $00
    nop                                           ; $5FDC: $00
    nop                                           ; $5FDD: $00
    nop                                           ; $5FDE: $00
    nop                                           ; $5FDF: $00
    nop                                           ; $5FE0: $00
    nop                                           ; $5FE1: $00
    nop                                           ; $5FE2: $00
    nop                                           ; $5FE3: $00
    nop                                           ; $5FE4: $00
    nop                                           ; $5FE5: $00
    nop                                           ; $5FE6: $00
    nop                                           ; $5FE7: $00
    nop                                           ; $5FE8: $00
    nop                                           ; $5FE9: $00
    nop                                           ; $5FEA: $00
    nop                                           ; $5FEB: $00
    nop                                           ; $5FEC: $00
    nop                                           ; $5FED: $00
    nop                                           ; $5FEE: $00
    nop                                           ; $5FEF: $00
    nop                                           ; $5FF0: $00
    nop                                           ; $5FF1: $00
    nop                                           ; $5FF2: $00
    nop                                           ; $5FF3: $00
    nop                                           ; $5FF4: $00
    nop                                           ; $5FF5: $00
    nop                                           ; $5FF6: $00
    nop                                           ; $5FF7: $00
    nop                                           ; $5FF8: $00
    nop                                           ; $5FF9: $00
    nop                                           ; $5FFA: $00
    nop                                           ; $5FFB: $00
    nop                                           ; $5FFC: $00
    nop                                           ; $5FFD: $00
    nop                                           ; $5FFE: $00
    nop                                           ; $5FFF: $00

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_17_6000::
    INCBIN "gfx/rle/gfx_17_6000.rle"
    end_asset_slot Gfx_17_6000, $0EC9


; RLE, unpacks to $023A bytes
Tilemap_17_6EC9::
    INCBIN "gfx/rle/tilemap_17_6EC9.rle"
    end_asset_slot Tilemap_17_6EC9, $005A


; RLE, unpacks to $023A bytes
Tilemap_17_6F23::
    INCBIN "gfx/rle/tilemap_17_6F23.rle"
    end_asset_slot Tilemap_17_6F23, $0097


; RLE, unpacks to $023A bytes
Tilemap_17_6FBA::
    INCBIN "gfx/rle/tilemap_17_6FBA.rle"
    end_asset_slot Tilemap_17_6FBA, $00A4

; $FA2 bytes of free space start at $705E.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

