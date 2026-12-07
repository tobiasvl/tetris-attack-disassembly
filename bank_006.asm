; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $006", ROMX[$4000], BANK[$6]

; RLE, unpacks to $0400 bytes -> $9C00
Tilemap_06_4000::
    INCBIN "gfx/rle/tilemap_06_4000.rle"
    end_asset_slot Tilemap_06_4000, $00B4


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_40B4::
    INCBIN "gfx/rle/tilemap_06_40B4.rle"
    end_asset_slot Tilemap_06_40B4, $013B


; RLE, unpacks to $0400 bytes -> $9C00
Tilemap_06_41EF::
    INCBIN "gfx/rle/tilemap_06_41EF.rle"
    end_asset_slot Tilemap_06_41EF, $00A9


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_4298::
    INCBIN "gfx/rle/tilemap_06_4298.rle"
    end_asset_slot Tilemap_06_4298, $0141


; RLE, unpacks to $0400 bytes -> $9C00
Tilemap_06_43D9::
    INCBIN "gfx/rle/tilemap_06_43D9.rle"
    end_asset_slot Tilemap_06_43D9, $00D0


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_44A9::
    INCBIN "gfx/rle/tilemap_06_44A9.rle"
    end_asset_slot Tilemap_06_44A9, $0155


; RLE, unpacks to $0400 bytes -> $9C00
Tilemap_06_45FE::
    INCBIN "gfx/rle/tilemap_06_45FE.rle"
    end_asset_slot Tilemap_06_45FE, $00C9


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_46C7::
    INCBIN "gfx/rle/tilemap_06_46C7.rle"
    end_asset_slot Tilemap_06_46C7, $013D


    ld   b, c                                     ; $4804: $41
    ld   a, a                                     ; $4805: $7F
    sub  d                                        ; $4806: $92
    or   l                                        ; $4807: $B5
    ldh  a, [rNR10]                               ; $4808: $F0 $10
    ld   a, a                                     ; $480A: $7F
    ld   a, a                                     ; $480B: $7F
    and  b                                        ; $480C: $A0
    and  c                                        ; $480D: $A1
    and  d                                        ; $480E: $A2
    xor  c                                        ; $480F: $A9
    xor  d                                        ; $4810: $AA
    xor  e                                        ; $4811: $AB
    xor  a                                        ; $4812: $AF
    rst  $08                                      ; $4813: $CF
    push de                                       ; $4814: $D5
    ld   a, a                                     ; $4815: $7F
    or   l                                        ; $4816: $B5
    ldh  a, [rNR10]                               ; $4817: $F0 $10
    rrca                                          ; $4819: $0F
    ld   a, a                                     ; $481A: $7F
    add  c                                        ; $481B: $81
    inc  bc                                       ; $481C: $03
    inc  bc                                       ; $481D: $03
    ld   a, a                                     ; $481E: $7F
    adc  [hl]                                     ; $481F: $8E
    or   c                                        ; $4820: $B1
    ret                                           ; $4821: $C9


    cp   d                                        ; $4822: $BA
    cp   c                                        ; $4823: $B9
    ld   a, a                                     ; $4824: $7F
    cp   e                                        ; $4825: $BB
    cp   a                                        ; $4826: $BF
    rst  $18                                      ; $4827: $DF
    push hl                                       ; $4828: $E5
    ld   a, a                                     ; $4829: $7F
    ld   a, a                                     ; $482A: $7F
    inc  bc                                       ; $482B: $03
    dec  d                                        ; $482C: $15
    rst  $38                                      ; $482D: $FF
    rrca                                          ; $482E: $0F
    ld   a, a                                     ; $482F: $7F
    add  [hl]                                     ; $4830: $86
    and  e                                        ; $4831: $A3
    and  h                                        ; $4832: $A4
    and  l                                        ; $4833: $A5
    and  [hl]                                     ; $4834: $A6
    and  a                                        ; $4835: $A7
    xor  b                                        ; $4836: $A8
    inc  bc                                       ; $4837: $03
    ld   a, a                                     ; $4838: $7F
    adc  b                                        ; $4839: $88
    xor  h                                        ; $483A: $AC
    xor  l                                        ; $483B: $AD
    xor  [hl]                                     ; $483C: $AE
    ld   a, a                                     ; $483D: $7F
    ld   a, a                                     ; $483E: $7F
    add  hl, de                                   ; $483F: $19
    inc  a                                        ; $4840: $3C
    ld   l, a                                     ; $4841: $6F
    inc  c                                        ; $4842: $0C
    ld   a, a                                     ; $4843: $7F
    adc  c                                        ; $4844: $89
    or   b                                        ; $4845: $B0
    or   b                                        ; $4846: $B0
    or   d                                        ; $4847: $B2
    or   e                                        ; $4848: $B3
    or   h                                        ; $4849: $B4
    inc  d                                        ; $484A: $14
    or   [hl]                                     ; $484B: $B6
    or   a                                        ; $484C: $B7
    cp   b                                        ; $484D: $B8
    inc  bc                                       ; $484E: $03
    or   b                                        ; $484F: $B0
    adc  b                                        ; $4850: $88
    cp   h                                        ; $4851: $BC
    cp   l                                        ; $4852: $BD
    cp   [hl]                                     ; $4853: $BE
    or   b                                        ; $4854: $B0
    or   b                                        ; $4855: $B0
    reti                                          ; $4856: $D9


    ld   d, d                                     ; $4857: $52
    or   b                                        ; $4858: $B0
    inc  c                                        ; $4859: $0C
    ld   a, a                                     ; $485A: $7F
    sub  h                                        ; $485B: $94
    ret  nz                                       ; $485C: $C0

    pop  bc                                       ; $485D: $C1
    jp   nz, $C4C3                                ; $485E: $C2 $C3 $C4

    push bc                                       ; $4861: $C5
    add  $C7                                      ; $4862: $C6 $C7
    ret  nz                                       ; $4864: $C0

    pop  bc                                       ; $4865: $C1
    jp   z, $CCCB                                 ; $4866: $CA $CB $CC

    call $CBCE                                    ; $4869: $CD $CE $CB
    ret  nz                                       ; $486C: $C0

    pop  bc                                       ; $486D: $C1
    jp   z, $0CCB                                 ; $486E: $CA $CB $0C

    ld   a, a                                     ; $4871: $7F
    sub  h                                        ; $4872: $94
    ret  nc                                       ; $4873: $D0

    pop  de                                       ; $4874: $D1
    jp   nc, $D4D3                                ; $4875: $D2 $D3 $D4

    push af                                       ; $4878: $F5
    sub  $D7                                      ; $4879: $D6 $D7
    ret  c                                        ; $487B: $D8

    DB   $DB                                      ; $487C: $DB
    jp   c, $DCDB                                 ; $487D: $DA $DB $DC

    DB   $DD                                      ; $4880: $DD
    sbc  $DB                                      ; $4881: $DE $DB
    jp   c, $DB28                                 ; $4883: $DA $28 $DB

    DB   $DB                                      ; $4886: $DB
    inc  c                                        ; $4887: $0C
    ld   a, a                                     ; $4888: $7F
    sub  h                                        ; $4889: $94
    ldh  [$FFE1], a                               ; $488A: $E0 $E1
    ldh  [c], a                                   ; $488C: $E2
    DB   $E3                                      ; $488D: $E3
    DB   $E4                                      ; $488E: $E4
    push af                                       ; $488F: $F5
    and  $E7                                      ; $4890: $E6 $E7
    add  sp, -$17                                 ; $4892: $E8 $E9
    ld   [$ECEB], a                               ; $4894: $EA $EB $EC
    DB   $ED                                      ; $4897: $ED
    xor  $EF                                      ; $4898: $EE $EF
    ld   [$6968], a                               ; $489A: $EA $68 $69
    ld   l, d                                     ; $489D: $6A
    inc  c                                        ; $489E: $0C
    ld   a, a                                     ; $489F: $7F
    sub  h                                        ; $48A0: $94
    push af                                       ; $48A1: $F5
    pop  af                                       ; $48A2: $F1
    ldh  a, [c]                                   ; $48A3: $F2
    di                                            ; $48A4: $F3
    DB   $F4                                      ; $48A5: $F4
    push af                                       ; $48A6: $F5
    or   $F7                                      ; $48A7: $F6 $F7
    ld   hl, sp-$07                               ; $48A9: $F8 $F9
    ld   a, [$FCFB]                               ; $48AB: $FA $FB $FC
    DB   $FD                                      ; $48AE: $FD
    cp   $F5                                      ; $48AF: $FE $F5
    ld   l, e                                     ; $48B1: $6B
    ld   l, h                                     ; $48B2: $6C
    ld   l, l                                     ; $48B3: $6D
    ld   l, [hl]                                  ; $48B4: $6E
    inc  c                                        ; $48B5: $0C
    ld   a, a                                     ; $48B6: $7F
    sub  h                                        ; $48B7: $94
    nop                                           ; $48B8: $00
    ld   bc, $C802                                ; $48B9: $01 $02 $C8
    inc  b                                        ; $48BC: $04
    dec  b                                        ; $48BD: $05
    ld   b, $07                                   ; $48BE: $06 $07
    ld   [$0A09], sp                              ; $48C0: $08 $09 $0A
    dec  bc                                       ; $48C3: $0B
    inc  c                                        ; $48C4: $0C
    dec  c                                        ; $48C5: $0D
    ld   c, $0F                                   ; $48C6: $0E $0F
    ld   e, l                                     ; $48C8: $5D
    ld   e, [hl]                                  ; $48C9: $5E
    ld   e, [hl]                                  ; $48CA: $5E
    ld   e, a                                     ; $48CB: $5F
    inc  c                                        ; $48CC: $0C
    ld   a, a                                     ; $48CD: $7F
    sub  c                                        ; $48CE: $91
    push af                                       ; $48CF: $F5
    ld   de, $1312                                ; $48D0: $11 $12 $13
    push af                                       ; $48D3: $F5
    push af                                       ; $48D4: $F5
    ld   d, $17                                   ; $48D5: $16 $17
    jr   @+$5E                                    ; $48D7: $18 $5C

    ld   a, [de]                                  ; $48D9: $1A
    dec  de                                       ; $48DA: $1B
    inc  e                                        ; $48DB: $1C
    dec  e                                        ; $48DC: $1D
    ld   e, $1F                                   ; $48DD: $1E $1F
    ld   e, e                                     ; $48DF: $5B
    inc  bc                                       ; $48E0: $03
    ld   e, h                                     ; $48E1: $5C
    inc  c                                        ; $48E2: $0C
    ld   a, a                                     ; $48E3: $7F
    sub  h                                        ; $48E4: $94
    jr   nz, jr_006_4908                          ; $48E5: $20 $21

    ld   [hl+], a                                 ; $48E7: $22
    inc  hl                                       ; $48E8: $23
    inc  h                                        ; $48E9: $24
    dec  h                                        ; $48EA: $25
    ld   h, $27                                   ; $48EB: $26 $27
    add  hl, hl                                   ; $48ED: $29
    add  hl, hl                                   ; $48EE: $29
    ld   a, [hl+]                                 ; $48EF: $2A
    dec  hl                                       ; $48F0: $2B
    inc  l                                        ; $48F1: $2C
    dec  l                                        ; $48F2: $2D
    ld   l, $2F                                   ; $48F3: $2E $2F
    ld   d, b                                     ; $48F5: $50
    ld   d, c                                     ; $48F6: $51
    add  hl, hl                                   ; $48F7: $29
    add  hl, hl                                   ; $48F8: $29
    inc  c                                        ; $48F9: $0C
    ld   a, a                                     ; $48FA: $7F
    sub  h                                        ; $48FB: $94
    jr   nc, jr_006_492F                          ; $48FC: $30 $31

    ld   [hl-], a                                 ; $48FE: $32
    inc  sp                                       ; $48FF: $33
    inc  [hl]                                     ; $4900: $34
    dec  [hl]                                     ; $4901: $35
    ld   [hl], $37                                ; $4902: $36 $37
    jr   c, @+$3B                                 ; $4904: $38 $39

    ld   a, [hl-]                                 ; $4906: $3A
    dec  sp                                       ; $4907: $3B

jr_006_4908:
    inc  c                                        ; $4908: $0C
    dec  a                                        ; $4909: $3D
    ld   a, $3F                                   ; $490A: $3E $3F
    ld   d, e                                     ; $490C: $53
    ld   d, h                                     ; $490D: $54
    ld   d, l                                     ; $490E: $55
    ld   d, [hl]                                  ; $490F: $56
    inc  c                                        ; $4910: $0C
    ld   a, a                                     ; $4911: $7F
    sub  h                                        ; $4912: $94
    ld   b, b                                     ; $4913: $40
    ld   b, c                                     ; $4914: $41
    ld   b, d                                     ; $4915: $42
    ld   b, e                                     ; $4916: $43
    ld   b, h                                     ; $4917: $44
    ld   b, l                                     ; $4918: $45
    ld   b, [hl]                                  ; $4919: $46
    ld   b, a                                     ; $491A: $47
    ld   c, b                                     ; $491B: $48
    ld   c, c                                     ; $491C: $49
    ld   c, d                                     ; $491D: $4A
    ld   c, e                                     ; $491E: $4B
    ld   c, h                                     ; $491F: $4C
    ld   c, l                                     ; $4920: $4D
    ld   c, [hl]                                  ; $4921: $4E
    ld   c, a                                     ; $4922: $4F
    ld   d, a                                     ; $4923: $57
    ld   e, b                                     ; $4924: $58
    ld   e, c                                     ; $4925: $59
    ld   e, d                                     ; $4926: $5A
    ld   a, a                                     ; $4927: $7F
    ld   a, a                                     ; $4928: $7F
    ld   a, a                                     ; $4929: $7F
    ld   a, a                                     ; $492A: $7F
    ld   a, a                                     ; $492B: $7F
    ld   a, a                                     ; $492C: $7F
    ld   a, a                                     ; $492D: $7F
    ld   a, a                                     ; $492E: $7F

jr_006_492F:
    jr   nc, @+$81                                ; $492F: $30 $7F

    nop                                           ; $4931: $00

; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_4932::
    INCBIN "gfx/rle/tilemap_06_4932.rle"
    end_asset_slot Tilemap_06_4932, $0164


; RLE, unpacks to $0400 bytes -> $9C00
Tilemap_06_4A96::
    INCBIN "gfx/rle/tilemap_06_4A96.rle"
    end_asset_slot Tilemap_06_4A96, $00C5


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_4B5B::
    INCBIN "gfx/rle/tilemap_06_4B5B.rle"
    end_asset_slot Tilemap_06_4B5B, $015C


; RLE, unpacks to $0400 bytes -> $9800
Tilemap_06_4CB7::
    INCBIN "gfx/rle/tilemap_06_4CB7.rle"
    end_asset_slot Tilemap_06_4CB7, $0106


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_06_4DBD::
    INCBIN "gfx/rle/gfx_06_4DBD.rle"
    end_asset_slot Gfx_06_4DBD, $0CD1


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_06_5A8E::
    INCBIN "gfx/rle/gfx_06_5A8E.rle"
    end_asset_slot Gfx_06_5A8E, $0F79


; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_06_6A07::
    INCBIN "gfx/rle/gfx_06_6A07.rle"
    end_asset_slot Gfx_06_6A07, $0CA9

; $950 bytes of free space start at $76B0.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

