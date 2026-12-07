; Disassembly of "Tetris Attack (U) (V1.0) [M][!].gb"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $01e", ROMX[$4000], BANK[$1e]

; RLE, bitplanes separated, unpacks to $1800 bytes -> $8000-9800
Gfx_1E_4000::
    INCBIN "gfx/rle/gfx_1E_4000.rle"
    end_asset_slot Gfx_1E_4000, $11B1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_51B1::
    INCBIN "gfx/rle/gfx_1E_51B1.rle"
    end_asset_slot Gfx_1E_51B1, $0179


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_532A::
    INCBIN "gfx/rle/gfx_1E_532A.rle"
    end_asset_slot Gfx_1E_532A, $01D1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_54FB::
    INCBIN "gfx/rle/gfx_1E_54FB.rle"
    end_asset_slot Gfx_1E_54FB, $01C1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_56BC::
    INCBIN "gfx/rle/gfx_1E_56BC.rle"
    end_asset_slot Gfx_1E_56BC, $0191


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_584D::
    INCBIN "gfx/rle/gfx_1E_584D.rle"
    end_asset_slot Gfx_1E_584D, $0199


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_59E6::
    INCBIN "gfx/rle/gfx_1E_59E6.rle"
    end_asset_slot Gfx_1E_59E6, $01B9


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_5B9F::
    INCBIN "gfx/rle/gfx_1E_5B9F.rle"
    end_asset_slot Gfx_1E_5B9F, $0171


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_5D10::
    INCBIN "gfx/rle/gfx_1E_5D10.rle"
    end_asset_slot Gfx_1E_5D10, $0139


; RLE, bitplanes separated, unpacks to $0100 bytes
Gfx_1E_5E49::
    INCBIN "gfx/rle/gfx_1E_5E49.rle"
    end_asset_slot Gfx_1E_5E49, $00C1


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_5F0A::
    INCBIN "gfx/rle/gfx_1E_5F0A.rle"
    end_asset_slot Gfx_1E_5F0A, $0129


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_6033::
    INCBIN "gfx/rle/gfx_1E_6033.rle"
    end_asset_slot Gfx_1E_6033, $0199


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_61CC::
    INCBIN "gfx/rle/gfx_1E_61CC.rle"
    end_asset_slot Gfx_1E_61CC, $0189


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_6355::
    INCBIN "gfx/rle/gfx_1E_6355.rle"
    end_asset_slot Gfx_1E_6355, $0169


; RLE, bitplanes separated, unpacks to $0200 bytes
Gfx_1E_64BE::
    INCBIN "gfx/rle/gfx_1E_64BE.rle"
    end_asset_slot Gfx_1E_64BE, $01E9


; RLE, bitplanes separated, unpacks to $0800 bytes
Gfx_1E_66A7::
    INCBIN "gfx/rle/gfx_1E_66A7.rle"
    end_asset_slot Gfx_1E_66A7, $0569


; RLE, bitplanes separated, unpacks to $0800 bytes
Gfx_1E_6C10::
    INCBIN "gfx/rle/gfx_1E_6C10.rle"
    end_asset_slot Gfx_1E_6C10, $0621

    ld   bc, $FAFA                                ; $7231: $01 $FA $FA
    ld   a, [$FAFA]                               ; $7234: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7237: $FA $FA $FA
    ld   a, [$FAFA]                               ; $723A: $FA $FA $FA
    ld   a, [$FAFA]                               ; $723D: $FA $FA $FA
    ld   a, [$A0FA]                               ; $7240: $FA $FA $A0
    and  c                                        ; $7243: $A1
    and  d                                        ; $7244: $A2
    and  e                                        ; $7245: $A3
    and  h                                        ; $7246: $A4
    and  l                                        ; $7247: $A5
    and  [hl]                                     ; $7248: $A6
    and  a                                        ; $7249: $A7
    xor  b                                        ; $724A: $A8
    xor  c                                        ; $724B: $A9
    xor  d                                        ; $724C: $AA
    xor  e                                        ; $724D: $AB
    xor  h                                        ; $724E: $AC
    xor  l                                        ; $724F: $AD
    xor  [hl]                                     ; $7250: $AE
    xor  a                                        ; $7251: $AF
    or   b                                        ; $7252: $B0
    or   c                                        ; $7253: $B1
    or   d                                        ; $7254: $B2
    or   e                                        ; $7255: $B3
    or   h                                        ; $7256: $B4
    or   l                                        ; $7257: $B5
    or   [hl]                                     ; $7258: $B6
    or   a                                        ; $7259: $B7
    cp   b                                        ; $725A: $B8
    cp   c                                        ; $725B: $B9
    cp   d                                        ; $725C: $BA
    cp   e                                        ; $725D: $BB
    cp   h                                        ; $725E: $BC
    cp   l                                        ; $725F: $BD
    cp   [hl]                                     ; $7260: $BE
    cp   a                                        ; $7261: $BF
    ret  nz                                       ; $7262: $C0

    pop  bc                                       ; $7263: $C1
    jp   nz, $C4C3                                ; $7264: $C2 $C3 $C4

    push bc                                       ; $7267: $C5
    add  $C7                                      ; $7268: $C6 $C7
    ret  z                                        ; $726A: $C8

    ret                                           ; $726B: $C9


    jp   z, $CCCB                                 ; $726C: $CA $CB $CC

    call $CFCE                                    ; $726F: $CD $CE $CF
    ret  nc                                       ; $7272: $D0

    pop  de                                       ; $7273: $D1
    jp   nc, $D4D3                                ; $7274: $D2 $D3 $D4

    push de                                       ; $7277: $D5
    sub  $D7                                      ; $7278: $D6 $D7
    ret  c                                        ; $727A: $D8

    reti                                          ; $727B: $D9


    jp   c, $DCDB                                 ; $727C: $DA $DB $DC

    DB   $DD                                      ; $727F: $DD
    sbc  $DF                                      ; $7280: $DE $DF
    ei                                            ; $7282: $FB
    ei                                            ; $7283: $FB
    ei                                            ; $7284: $FB
    ei                                            ; $7285: $FB
    ei                                            ; $7286: $FB
    ei                                            ; $7287: $FB
    ei                                            ; $7288: $FB
    ei                                            ; $7289: $FB
    ei                                            ; $728A: $FB
    ei                                            ; $728B: $FB
    ei                                            ; $728C: $FB
    ei                                            ; $728D: $FB
    ei                                            ; $728E: $FB
    ei                                            ; $728F: $FB
    ei                                            ; $7290: $FB
    ei                                            ; $7291: $FB
    nop                                           ; $7292: $00
    ld   bc, $FAFA                                ; $7293: $01 $FA $FA
    ld   a, [$FAFA]                               ; $7296: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7299: $FA $FA $FA
    ld   a, [$FAFA]                               ; $729C: $FA $FA $FA
    ld   a, [$FAFA]                               ; $729F: $FA $FA $FA
    ld   a, [$FFFA]                               ; $72A2: $FA $FA $FF
    add  d                                        ; $72A5: $82
    sub  c                                        ; $72A6: $91
    add  h                                        ; $72A7: $84
    add  b                                        ; $72A8: $80
    sub  e                                        ; $72A9: $93
    adc  b                                        ; $72AA: $88
    sub  l                                        ; $72AB: $95
    add  h                                        ; $72AC: $84
    rst  $38                                      ; $72AD: $FF
    sub  d                                        ; $72AE: $92
    sub  e                                        ; $72AF: $93
    add  b                                        ; $72B0: $80
    add  l                                        ; $72B1: $85
    add  l                                        ; $72B2: $85
    rst  $38                                      ; $72B3: $FF
    ei                                            ; $72B4: $FB
    ei                                            ; $72B5: $FB
    ei                                            ; $72B6: $FB
    ei                                            ; $72B7: $FB
    ei                                            ; $72B8: $FB
    ei                                            ; $72B9: $FB
    ei                                            ; $72BA: $FB
    ei                                            ; $72BB: $FB
    ei                                            ; $72BC: $FB
    ei                                            ; $72BD: $FB
    ei                                            ; $72BE: $FB
    ei                                            ; $72BF: $FB
    ei                                            ; $72C0: $FB
    ei                                            ; $72C1: $FB
    ei                                            ; $72C2: $FB
    ei                                            ; $72C3: $FB
    rst  $38                                      ; $72C4: $FF
    rst  $38                                      ; $72C5: $FF
    rst  $38                                      ; $72C6: $FF
    rst  $38                                      ; $72C7: $FF
    rst  $38                                      ; $72C8: $FF
    rst  $38                                      ; $72C9: $FF
    rst  $38                                      ; $72CA: $FF
    rst  $38                                      ; $72CB: $FF
    rst  $38                                      ; $72CC: $FF
    rst  $38                                      ; $72CD: $FF
    rst  $38                                      ; $72CE: $FF
    rst  $38                                      ; $72CF: $FF
    rst  $38                                      ; $72D0: $FF
    rst  $38                                      ; $72D1: $FF
    rst  $38                                      ; $72D2: $FF
    rst  $38                                      ; $72D3: $FF
    rst  $38                                      ; $72D4: $FF
    rst  $38                                      ; $72D5: $FF
    rst  $38                                      ; $72D6: $FF
    rst  $38                                      ; $72D7: $FF
    rst  $38                                      ; $72D8: $FF
    rst  $38                                      ; $72D9: $FF
    rst  $38                                      ; $72DA: $FF
    rst  $38                                      ; $72DB: $FF
    rst  $38                                      ; $72DC: $FF
    rst  $38                                      ; $72DD: $FF
    rst  $38                                      ; $72DE: $FF
    rst  $38                                      ; $72DF: $FF
    rst  $38                                      ; $72E0: $FF
    rst  $38                                      ; $72E1: $FF
    rst  $38                                      ; $72E2: $FF
    rst  $38                                      ; $72E3: $FF
    nop                                           ; $72E4: $00
    ld   bc, $FAFA                                ; $72E5: $01 $FA $FA
    ld   a, [$FAFA]                               ; $72E8: $FA $FA $FA
    ld   a, [$FAFA]                               ; $72EB: $FA $FA $FA
    ld   a, [$FAFA]                               ; $72EE: $FA $FA $FA
    ld   a, [$FAFA]                               ; $72F1: $FA $FA $FA
    ld   a, [$FFFA]                               ; $72F4: $FA $FA $FF
    rst  $38                                      ; $72F7: $FF
    adc  a                                        ; $72F8: $8F
    sub  c                                        ; $72F9: $91
    adc  [hl]                                     ; $72FA: $8E
    add  [hl]                                     ; $72FB: $86
    sub  c                                        ; $72FC: $91
    add  b                                        ; $72FD: $80
    adc  h                                        ; $72FE: $8C
    rst  $38                                      ; $72FF: $FF
    rst  $38                                      ; $7300: $FF
    rst  $38                                      ; $7301: $FF
    rst  $38                                      ; $7302: $FF
    rst  $38                                      ; $7303: $FF
    rst  $38                                      ; $7304: $FF
    rst  $38                                      ; $7305: $FF
    rst  $38                                      ; $7306: $FF
    rst  $38                                      ; $7307: $FF
    rst  $38                                      ; $7308: $FF
    rst  $38                                      ; $7309: $FF
    rst  $38                                      ; $730A: $FF
    rst  $38                                      ; $730B: $FF
    add  d                                        ; $730C: $82
    sub  c                                        ; $730D: $91
    add  h                                        ; $730E: $84
    add  b                                        ; $730F: $80
    sub  e                                        ; $7310: $93
    adc  [hl]                                     ; $7311: $8E
    sub  c                                        ; $7312: $91
    sub  d                                        ; $7313: $92
    rst  $38                                      ; $7314: $FF
    rst  $38                                      ; $7315: $FF
    ei                                            ; $7316: $FB
    ei                                            ; $7317: $FB
    ei                                            ; $7318: $FB
    ei                                            ; $7319: $FB
    ei                                            ; $731A: $FB
    ei                                            ; $731B: $FB
    ei                                            ; $731C: $FB
    ei                                            ; $731D: $FB
    ei                                            ; $731E: $FB
    ei                                            ; $731F: $FB
    ei                                            ; $7320: $FB
    ei                                            ; $7321: $FB
    ei                                            ; $7322: $FB
    ei                                            ; $7323: $FB
    ei                                            ; $7324: $FB
    ei                                            ; $7325: $FB
    rst  $38                                      ; $7326: $FF
    rst  $38                                      ; $7327: $FF
    rst  $38                                      ; $7328: $FF
    rst  $38                                      ; $7329: $FF
    rst  $38                                      ; $732A: $FF
    rst  $38                                      ; $732B: $FF
    rst  $38                                      ; $732C: $FF
    rst  $38                                      ; $732D: $FF
    rst  $38                                      ; $732E: $FF
    rst  $38                                      ; $732F: $FF
    rst  $38                                      ; $7330: $FF
    rst  $38                                      ; $7331: $FF
    rst  $38                                      ; $7332: $FF
    rst  $38                                      ; $7333: $FF
    rst  $38                                      ; $7334: $FF
    rst  $38                                      ; $7335: $FF
    nop                                           ; $7336: $00
    ld   [bc], a                                  ; $7337: $02
    adc  h                                        ; $7338: $8C
    add  b                                        ; $7339: $80
    adc  b                                        ; $733A: $88
    adc  l                                        ; $733B: $8D
    rst  $38                                      ; $733C: $FF
    adc  a                                        ; $733D: $8F
    sub  c                                        ; $733E: $91
    adc  [hl]                                     ; $733F: $8E
    add  [hl]                                     ; $7340: $86
    sub  c                                        ; $7341: $91
    add  b                                        ; $7342: $80
    adc  h                                        ; $7343: $8C
    rst  $38                                      ; $7344: $FF
    rst  $38                                      ; $7345: $FF
    rst  $38                                      ; $7346: $FF
    rst  $38                                      ; $7347: $FF
    sub  d                                        ; $7348: $92
    sbc  b                                        ; $7349: $98
    sub  d                                        ; $734A: $92
    sub  e                                        ; $734B: $93
    add  h                                        ; $734C: $84
    adc  h                                        ; $734D: $8C
    rst  $38                                      ; $734E: $FF
    adc  a                                        ; $734F: $8F
    sub  c                                        ; $7350: $91
    adc  [hl]                                     ; $7351: $8E
    add  [hl]                                     ; $7352: $86
    sub  c                                        ; $7353: $91
    add  b                                        ; $7354: $80
    adc  h                                        ; $7355: $8C
    rst  $38                                      ; $7356: $FF
    rst  $38                                      ; $7357: $FF
    add  d                                        ; $7358: $82
    adc  a                                        ; $7359: $8F
    rst  $38                                      ; $735A: $FF
    adc  a                                        ; $735B: $8F
    sub  c                                        ; $735C: $91
    adc  [hl]                                     ; $735D: $8E
    add  [hl]                                     ; $735E: $86
    sub  c                                        ; $735F: $91
    add  b                                        ; $7360: $80
    adc  h                                        ; $7361: $8C
    rst  $38                                      ; $7362: $FF
    rst  $38                                      ; $7363: $FF
    rst  $38                                      ; $7364: $FF
    rst  $38                                      ; $7365: $FF
    rst  $38                                      ; $7366: $FF
    rst  $38                                      ; $7367: $FF
    rst  $38                                      ; $7368: $FF
    rst  $38                                      ; $7369: $FF
    and  b                                        ; $736A: $A0
    and  c                                        ; $736B: $A1
    and  d                                        ; $736C: $A2
    and  e                                        ; $736D: $A3
    and  h                                        ; $736E: $A4
    and  l                                        ; $736F: $A5
    and  [hl]                                     ; $7370: $A6
    and  a                                        ; $7371: $A7
    xor  b                                        ; $7372: $A8
    xor  c                                        ; $7373: $A9
    xor  d                                        ; $7374: $AA
    xor  e                                        ; $7375: $AB
    xor  h                                        ; $7376: $AC
    xor  l                                        ; $7377: $AD
    rst  $38                                      ; $7378: $FF
    rst  $38                                      ; $7379: $FF
    or   b                                        ; $737A: $B0
    or   c                                        ; $737B: $B1
    or   d                                        ; $737C: $B2
    or   e                                        ; $737D: $B3
    or   h                                        ; $737E: $B4
    or   l                                        ; $737F: $B5
    or   [hl]                                     ; $7380: $B6
    or   a                                        ; $7381: $B7
    cp   b                                        ; $7382: $B8
    cp   c                                        ; $7383: $B9
    cp   d                                        ; $7384: $BA
    cp   e                                        ; $7385: $BB
    cp   h                                        ; $7386: $BC
    cp   l                                        ; $7387: $BD
    rst  $38                                      ; $7388: $FF
    ld   hl, sp-$12                               ; $7389: $F8 $EE
    ldh  a, [c]                                   ; $738B: $F2
    rst  $20                                      ; $738C: $E7
    add  sp, -$13                                 ; $738D: $E8 $ED
    xor  $F1                                      ; $738F: $EE $F1
    add  sp, -$01                                 ; $7391: $E8 $FF
    rst  $38                                      ; $7393: $FF
    rst  $38                                      ; $7394: $FF
    rst  $38                                      ; $7395: $FF
    rst  $38                                      ; $7396: $FF
    rst  $38                                      ; $7397: $FF
    rst  $38                                      ; $7398: $FF
    rst  $38                                      ; $7399: $FF
    rst  $38                                      ; $739A: $FF
    rst  $38                                      ; $739B: $FF
    rst  $38                                      ; $739C: $FF
    ld   [$F3E0], a                               ; $739D: $EA $E0 $F3
    ldh  a, [c]                                   ; $73A0: $F2
    DB   $F4                                      ; $73A1: $F4
    ld   [$FFE8], a                               ; $73A2: $EA $E8 $FF
    rst  $38                                      ; $73A5: $FF
    rst  $38                                      ; $73A6: $FF
    rst  $38                                      ; $73A7: $FF
    nop                                           ; $73A8: $00
    ld   [bc], a                                  ; $73A9: $02
    adc  h                                        ; $73AA: $8C
    add  h                                        ; $73AB: $84
    adc  l                                        ; $73AC: $8D
    sub  h                                        ; $73AD: $94
    rst  $38                                      ; $73AE: $FF
    adc  a                                        ; $73AF: $8F
    sub  c                                        ; $73B0: $91
    adc  [hl]                                     ; $73B1: $8E
    add  [hl]                                     ; $73B2: $86
    sub  c                                        ; $73B3: $91
    add  b                                        ; $73B4: $80
    adc  h                                        ; $73B5: $8C
    rst  $38                                      ; $73B6: $FF
    rst  $38                                      ; $73B7: $FF
    rst  $38                                      ; $73B8: $FF
    rst  $38                                      ; $73B9: $FF
    sub  d                                        ; $73BA: $92
    sub  e                                        ; $73BB: $93
    adc  [hl]                                     ; $73BC: $8E
    sub  c                                        ; $73BD: $91
    sbc  b                                        ; $73BE: $98
    rst  $38                                      ; $73BF: $FF
    adc  a                                        ; $73C0: $8F
    sub  c                                        ; $73C1: $91
    adc  [hl]                                     ; $73C2: $8E
    add  [hl]                                     ; $73C3: $86
    sub  c                                        ; $73C4: $91
    add  b                                        ; $73C5: $80
    adc  h                                        ; $73C6: $8C
    rst  $38                                      ; $73C7: $FF
    rst  $38                                      ; $73C8: $FF
    rst  $38                                      ; $73C9: $FF
    rst  $38                                      ; $73CA: $FF
    rst  $38                                      ; $73CB: $FF
    ret  nz                                       ; $73CC: $C0

    pop  bc                                       ; $73CD: $C1
    jp   nz, $C4C3                                ; $73CE: $C2 $C3 $C4

    push bc                                       ; $73D1: $C5
    add  $C7                                      ; $73D2: $C6 $C7
    ret  z                                        ; $73D4: $C8

    ret                                           ; $73D5: $C9


    jp   z, $CCCB                                 ; $73D6: $CA $CB $CC

    call $FFFF                                    ; $73D9: $CD $FF $FF
    ret  nc                                       ; $73DC: $D0

    pop  de                                       ; $73DD: $D1
    jp   nc, $D4D3                                ; $73DE: $D2 $D3 $D4

    push de                                       ; $73E1: $D5
    sub  $D7                                      ; $73E2: $D6 $D7
    ret  c                                        ; $73E4: $D8

    reti                                          ; $73E5: $D9


    jp   c, $DCDB                                 ; $73E6: $DA $DB $DC

    DB   $DD                                      ; $73E9: $DD
    rst  $38                                      ; $73EA: $FF
    ldh  a, [c]                                   ; $73EB: $F2
    ldh  [$FFF3], a                               ; $73EC: $E0 $F3
    xor  $F2                                      ; $73EE: $EE $F2
    rst  $20                                      ; $73F0: $E7
    add  sp, -$01                                 ; $73F1: $E8 $FF
    rst  $38                                      ; $73F3: $FF
    rst  $38                                      ; $73F4: $FF
    rst  $38                                      ; $73F5: $FF
    rst  $38                                      ; $73F6: $FF
    rst  $38                                      ; $73F7: $FF
    rst  $38                                      ; $73F8: $FF
    rst  $38                                      ; $73F9: $FF
    rst  $38                                      ; $73FA: $FF
    rst  $38                                      ; $73FB: $FF
    rst  $38                                      ; $73FC: $FF
    rst  $38                                      ; $73FD: $FF
    rst  $38                                      ; $73FE: $FF
    DB   $EC                                      ; $73FF: $EC

Jump_01E_7400:
    ldh  [$FFF3], a                               ; $7400: $E0 $F3
    ldh  a, [c]                                   ; $7402: $F2
    DB   $F4                                      ; $7403: $F4
    DB   $EC                                      ; $7404: $EC
    DB   $F4                                      ; $7405: $F4
    pop  af                                       ; $7406: $F1
    ldh  [rIE], a                                 ; $7407: $E0 $FF
    rst  $38                                      ; $7409: $FF
    nop                                           ; $740A: $00
    ld   [bc], a                                  ; $740B: $02
    sub  d                                        ; $740C: $92
    sub  e                                        ; $740D: $93
    adc  [hl]                                     ; $740E: $8E
    sub  c                                        ; $740F: $91
    sbc  b                                        ; $7410: $98
    rst  $38                                      ; $7411: $FF
    adc  a                                        ; $7412: $8F
    sub  c                                        ; $7413: $91
    adc  [hl]                                     ; $7414: $8E
    add  [hl]                                     ; $7415: $86
    sub  c                                        ; $7416: $91
    add  b                                        ; $7417: $80
    adc  h                                        ; $7418: $8C
    rst  $38                                      ; $7419: $FF
    rst  $38                                      ; $741A: $FF
    rst  $38                                      ; $741B: $FF
    add  d                                        ; $741C: $82
    adc  [hl]                                     ; $741D: $8E
    adc  h                                        ; $741E: $8C
    adc  h                                        ; $741F: $8C
    sub  h                                        ; $7420: $94
    adc  l                                        ; $7421: $8D
    adc  b                                        ; $7422: $88
    add  d                                        ; $7423: $82
    add  b                                        ; $7424: $80
    sub  e                                        ; $7425: $93
    adc  b                                        ; $7426: $88
    adc  [hl]                                     ; $7427: $8E
    adc  l                                        ; $7428: $8D
    rst  $38                                      ; $7429: $FF
    rst  $38                                      ; $742A: $FF
    rst  $38                                      ; $742B: $FF
    rst  $38                                      ; $742C: $FF
    rst  $38                                      ; $742D: $FF
    rst  $38                                      ; $742E: $FF
    rst  $38                                      ; $742F: $FF
    rst  $38                                      ; $7430: $FF
    rst  $38                                      ; $7431: $FF
    rst  $38                                      ; $7432: $FF
    rst  $38                                      ; $7433: $FF
    adc  a                                        ; $7434: $8F
    sub  c                                        ; $7435: $91
    adc  [hl]                                     ; $7436: $8E
    add  [hl]                                     ; $7437: $86
    sub  c                                        ; $7438: $91
    add  b                                        ; $7439: $80
    adc  h                                        ; $743A: $8C
    rst  $38                                      ; $743B: $FF
    rst  $38                                      ; $743C: $FF
    rst  $38                                      ; $743D: $FF
    and  b                                        ; $743E: $A0
    and  c                                        ; $743F: $A1
    and  d                                        ; $7440: $A2
    and  e                                        ; $7441: $A3
    and  h                                        ; $7442: $A4
    and  l                                        ; $7443: $A5
    and  [hl]                                     ; $7444: $A6
    and  a                                        ; $7445: $A7
    xor  b                                        ; $7446: $A8
    xor  c                                        ; $7447: $A9
    xor  d                                        ; $7448: $AA
    xor  e                                        ; $7449: $AB
    xor  h                                        ; $744A: $AC
    xor  l                                        ; $744B: $AD
    rst  $38                                      ; $744C: $FF
    rst  $38                                      ; $744D: $FF
    or   b                                        ; $744E: $B0
    or   c                                        ; $744F: $B1
    or   d                                        ; $7450: $B2
    or   e                                        ; $7451: $B3
    or   h                                        ; $7452: $B4
    or   l                                        ; $7453: $B5
    or   [hl]                                     ; $7454: $B6
    or   a                                        ; $7455: $B7
    cp   b                                        ; $7456: $B8
    cp   c                                        ; $7457: $B9
    cp   d                                        ; $7458: $BA
    cp   e                                        ; $7459: $BB
    cp   h                                        ; $745A: $BC
    cp   l                                        ; $745B: $BD
    rst  $38                                      ; $745C: $FF
    rst  $20                                      ; $745D: $E7
    add  sp, -$0D                                 ; $745E: $E8 $F3
    xor  $F2                                      ; $7460: $EE $F2
    rst  $20                                      ; $7462: $E7
    add  sp, -$01                                 ; $7463: $E8 $FF
    rst  $38                                      ; $7465: $FF
    rst  $38                                      ; $7466: $FF
    rst  $38                                      ; $7467: $FF
    rst  $38                                      ; $7468: $FF
    rst  $38                                      ; $7469: $FF
    rst  $38                                      ; $746A: $FF
    rst  $38                                      ; $746B: $FF
    rst  $38                                      ; $746C: $FF
    rst  $38                                      ; $746D: $FF
    rst  $38                                      ; $746E: $FF
    rst  $38                                      ; $746F: $FF
    rst  $38                                      ; $7470: $FF
    ld   hl, sp-$20                               ; $7471: $F8 $E0
    DB   $EC                                      ; $7473: $EC
    ldh  [$FFE6], a                               ; $7474: $E0 $E6
    ldh  [$FFEC], a                               ; $7476: $E0 $EC
    add  sp, -$01                                 ; $7478: $E8 $FF
    rst  $38                                      ; $747A: $FF
    rst  $38                                      ; $747B: $FF
    nop                                           ; $747C: $00
    ld   [bc], a                                  ; $747D: $02
    adc  a                                        ; $747E: $8F
    sub  c                                        ; $747F: $91
    adc  [hl]                                     ; $7480: $8E
    add  [hl]                                     ; $7481: $86
    sub  c                                        ; $7482: $91
    add  b                                        ; $7483: $80
    adc  h                                        ; $7484: $8C
    rst  $38                                      ; $7485: $FF
    add  b                                        ; $7486: $80
    add  e                                        ; $7487: $83
    sub  l                                        ; $7488: $95
    adc  b                                        ; $7489: $88
    sub  d                                        ; $748A: $92
    add  h                                        ; $748B: $84
    sub  c                                        ; $748C: $91
    rst  $38                                      ; $748D: $FF
    rst  $38                                      ; $748E: $FF
    rst  $38                                      ; $748F: $FF
    rst  $38                                      ; $7490: $FF
    rst  $38                                      ; $7491: $FF
    rst  $38                                      ; $7492: $FF
    rst  $38                                      ; $7493: $FF
    rst  $38                                      ; $7494: $FF
    rst  $38                                      ; $7495: $FF
    rst  $38                                      ; $7496: $FF
    rst  $38                                      ; $7497: $FF
    rst  $38                                      ; $7498: $FF
    rst  $38                                      ; $7499: $FF
    rst  $38                                      ; $749A: $FF
    rst  $38                                      ; $749B: $FF
    rst  $38                                      ; $749C: $FF
    rst  $38                                      ; $749D: $FF
    rst  $38                                      ; $749E: $FF
    rst  $38                                      ; $749F: $FF
    ret  nz                                       ; $74A0: $C0

    pop  bc                                       ; $74A1: $C1
    jp   nz, $C4C3                                ; $74A2: $C2 $C3 $C4

    push bc                                       ; $74A5: $C5
    add  $C7                                      ; $74A6: $C6 $C7
    ret  z                                        ; $74A8: $C8

    ret                                           ; $74A9: $C9


    jp   z, $CCCB                                 ; $74AA: $CA $CB $CC

    call $FFFF                                    ; $74AD: $CD $FF $FF
    ret  nc                                       ; $74B0: $D0

    pop  de                                       ; $74B1: $D1
    jp   nc, $D4D3                                ; $74B2: $D2 $D3 $D4

    push de                                       ; $74B5: $D5
    sub  $D7                                      ; $74B6: $D6 $D7
    ret  c                                        ; $74B8: $D8

    reti                                          ; $74B9: $D9


    jp   c, $DCDB                                 ; $74BA: $DA $DB $DC

    DB   $DD                                      ; $74BD: $DD
    rst  $38                                      ; $74BE: $FF
    ldh  a, [c]                                   ; $74BF: $F2
    rst  $20                                      ; $74C0: $E7
    add  sp, -$13                                 ; $74C1: $E8 $ED
    ld   hl, sp-$20                               ; $74C3: $F8 $E0
    rst  $38                                      ; $74C5: $FF
    rst  $38                                      ; $74C6: $FF
    rst  $38                                      ; $74C7: $FF
    rst  $38                                      ; $74C8: $FF
    rst  $38                                      ; $74C9: $FF
    rst  $38                                      ; $74CA: $FF
    rst  $38                                      ; $74CB: $FF
    rst  $38                                      ; $74CC: $FF
    rst  $38                                      ; $74CD: $FF
    rst  $38                                      ; $74CE: $FF
    rst  $38                                      ; $74CF: $FF
    rst  $38                                      ; $74D0: $FF
    rst  $38                                      ; $74D1: $FF
    rst  $38                                      ; $74D2: $FF
    ld   hl, sp-$20                               ; $74D3: $F8 $E0
    DB   $EC                                      ; $74D5: $EC
    ldh  [$FFEC], a                               ; $74D6: $E0 $EC
    xor  $F3                                      ; $74D8: $EE $F3
    xor  $FF                                      ; $74DA: $EE $FF
    rst  $38                                      ; $74DC: $FF
    rst  $38                                      ; $74DD: $FF
    nop                                           ; $74DE: $00
    ld   [bc], a                                  ; $74DF: $02
    adc  a                                        ; $74E0: $8F
    sub  c                                        ; $74E1: $91
    adc  [hl]                                     ; $74E2: $8E
    add  [hl]                                     ; $74E3: $86
    sub  c                                        ; $74E4: $91
    add  b                                        ; $74E5: $80
    adc  h                                        ; $74E6: $8C
    rst  $38                                      ; $74E7: $FF
    add  b                                        ; $74E8: $80
    add  e                                        ; $74E9: $83
    sub  l                                        ; $74EA: $95
    adc  b                                        ; $74EB: $88
    sub  d                                        ; $74EC: $92
    add  h                                        ; $74ED: $84
    sub  c                                        ; $74EE: $91
    rst  $38                                      ; $74EF: $FF
    rst  $38                                      ; $74F0: $FF
    rst  $38                                      ; $74F1: $FF
    rst  $38                                      ; $74F2: $FF
    rst  $38                                      ; $74F3: $FF
    rst  $38                                      ; $74F4: $FF
    rst  $38                                      ; $74F5: $FF
    rst  $38                                      ; $74F6: $FF
    rst  $38                                      ; $74F7: $FF
    rst  $38                                      ; $74F8: $FF
    rst  $38                                      ; $74F9: $FF
    rst  $38                                      ; $74FA: $FF
    rst  $38                                      ; $74FB: $FF
    rst  $38                                      ; $74FC: $FF
    rst  $38                                      ; $74FD: $FF
    rst  $38                                      ; $74FE: $FF
    rst  $38                                      ; $74FF: $FF
    rst  $38                                      ; $7500: $FF
    rst  $38                                      ; $7501: $FF
    and  b                                        ; $7502: $A0
    and  c                                        ; $7503: $A1
    and  d                                        ; $7504: $A2
    and  e                                        ; $7505: $A3
    and  h                                        ; $7506: $A4
    and  l                                        ; $7507: $A5
    and  [hl]                                     ; $7508: $A6
    and  a                                        ; $7509: $A7
    xor  b                                        ; $750A: $A8
    xor  c                                        ; $750B: $A9
    xor  d                                        ; $750C: $AA
    xor  e                                        ; $750D: $AB
    xor  h                                        ; $750E: $AC
    xor  l                                        ; $750F: $AD
    rst  $38                                      ; $7510: $FF
    rst  $38                                      ; $7511: $FF
    or   b                                        ; $7512: $B0
    or   c                                        ; $7513: $B1
    or   d                                        ; $7514: $B2
    or   e                                        ; $7515: $B3
    or   h                                        ; $7516: $B4
    or   l                                        ; $7517: $B5
    or   [hl]                                     ; $7518: $B6
    or   a                                        ; $7519: $B7
    cp   b                                        ; $751A: $B8
    cp   c                                        ; $751B: $B9
    cp   d                                        ; $751C: $BA
    cp   e                                        ; $751D: $BB
    cp   h                                        ; $751E: $BC
    cp   l                                        ; $751F: $BD
    rst  $38                                      ; $7520: $FF
    di                                            ; $7521: $F3
    xor  $F2                                      ; $7522: $EE $F2
    rst  $20                                      ; $7524: $E7
    add  sp, -$19                                 ; $7525: $E8 $E7
    add  sp, -$0F                                 ; $7527: $E8 $F1
    xor  $FF                                      ; $7529: $EE $FF
    rst  $38                                      ; $752B: $FF
    rst  $38                                      ; $752C: $FF
    rst  $38                                      ; $752D: $FF
    rst  $38                                      ; $752E: $FF
    rst  $38                                      ; $752F: $FF
    rst  $38                                      ; $7530: $FF
    rst  $38                                      ; $7531: $FF
    rst  $38                                      ; $7532: $FF
    rst  $38                                      ; $7533: $FF
    rst  $38                                      ; $7534: $FF
    DB   $ED                                      ; $7535: $ED
    add  sp, -$0E                                 ; $7536: $E8 $F2
    rst  $20                                      ; $7538: $E7
    add  sp, -$18                                 ; $7539: $E8 $E8
    rst  $38                                      ; $753B: $FF
    rst  $38                                      ; $753C: $FF
    rst  $38                                      ; $753D: $FF
    rst  $38                                      ; $753E: $FF
    rst  $38                                      ; $753F: $FF
    nop                                           ; $7540: $00
    ld   bc, $FAFA                                ; $7541: $01 $FA $FA
    ld   a, [$FAFA]                               ; $7544: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7547: $FA $FA $FA
    ld   a, [$FAFA]                               ; $754A: $FA $FA $FA
    ld   a, [$FAFA]                               ; $754D: $FA $FA $FA
    ld   a, [$FFFA]                               ; $7550: $FA $FA $FF
    rst  $38                                      ; $7553: $FF
    add  e                                        ; $7554: $83
    add  h                                        ; $7555: $84
    sub  d                                        ; $7556: $92
    adc  b                                        ; $7557: $88
    add  [hl]                                     ; $7558: $86
    adc  l                                        ; $7559: $8D
    rst  $38                                      ; $755A: $FF
    rst  $38                                      ; $755B: $FF
    rst  $38                                      ; $755C: $FF
    rst  $38                                      ; $755D: $FF
    rst  $38                                      ; $755E: $FF
    rst  $38                                      ; $755F: $FF
    rst  $38                                      ; $7560: $FF
    rst  $38                                      ; $7561: $FF
    rst  $38                                      ; $7562: $FF
    rst  $38                                      ; $7563: $FF
    rst  $38                                      ; $7564: $FF
    rst  $38                                      ; $7565: $FF
    rst  $38                                      ; $7566: $FF
    rst  $38                                      ; $7567: $FF
    add  d                                        ; $7568: $82
    sub  c                                        ; $7569: $91
    add  h                                        ; $756A: $84
    add  b                                        ; $756B: $80
    sub  e                                        ; $756C: $93
    adc  [hl]                                     ; $756D: $8E
    sub  c                                        ; $756E: $91
    sub  d                                        ; $756F: $92
    rst  $38                                      ; $7570: $FF
    rst  $38                                      ; $7571: $FF
    ei                                            ; $7572: $FB
    ei                                            ; $7573: $FB
    ei                                            ; $7574: $FB
    ei                                            ; $7575: $FB
    ei                                            ; $7576: $FB
    ei                                            ; $7577: $FB
    ei                                            ; $7578: $FB
    ei                                            ; $7579: $FB
    ei                                            ; $757A: $FB
    ei                                            ; $757B: $FB
    ei                                            ; $757C: $FB
    ei                                            ; $757D: $FB
    ei                                            ; $757E: $FB
    ei                                            ; $757F: $FB
    ei                                            ; $7580: $FB
    ei                                            ; $7581: $FB
    nop                                           ; $7582: $00
    ld   [bc], a                                  ; $7583: $02
    add  e                                        ; $7584: $83
    add  h                                        ; $7585: $84
    sub  d                                        ; $7586: $92
    adc  b                                        ; $7587: $88
    add  [hl]                                     ; $7588: $86
    adc  l                                        ; $7589: $8D
    rst  $38                                      ; $758A: $FF
    add  e                                        ; $758B: $83
    adc  b                                        ; $758C: $88
    sub  c                                        ; $758D: $91
    add  h                                        ; $758E: $84
    add  d                                        ; $758F: $82
    sub  e                                        ; $7590: $93
    adc  [hl]                                     ; $7591: $8E
    sub  c                                        ; $7592: $91
    rst  $38                                      ; $7593: $FF
    add  [hl]                                     ; $7594: $86
    sub  c                                        ; $7595: $91
    add  b                                        ; $7596: $80
    adc  a                                        ; $7597: $8F
    add  a                                        ; $7598: $87
    adc  b                                        ; $7599: $88
    add  d                                        ; $759A: $82
    rst  $38                                      ; $759B: $FF
    add  e                                        ; $759C: $83
    add  h                                        ; $759D: $84
    sub  d                                        ; $759E: $92
    adc  b                                        ; $759F: $88
    add  [hl]                                     ; $75A0: $86
    adc  l                                        ; $75A1: $8D
    rst  $38                                      ; $75A2: $FF
    rst  $38                                      ; $75A3: $FF
    rst  $38                                      ; $75A4: $FF
    rst  $38                                      ; $75A5: $FF
    ret  nz                                       ; $75A6: $C0

    pop  bc                                       ; $75A7: $C1
    jp   nz, $C4C3                                ; $75A8: $C2 $C3 $C4

    push bc                                       ; $75AB: $C5
    add  $C7                                      ; $75AC: $C6 $C7
    ret  z                                        ; $75AE: $C8

    ret                                           ; $75AF: $C9


    jp   z, $CCCB                                 ; $75B0: $CA $CB $CC

    call $FFFF                                    ; $75B3: $CD $FF $FF
    ret  nc                                       ; $75B6: $D0

    pop  de                                       ; $75B7: $D1
    jp   nc, $D4D3                                ; $75B8: $D2 $D3 $D4

    push de                                       ; $75BB: $D5
    sub  $D7                                      ; $75BC: $D6 $D7
    ret  c                                        ; $75BE: $D8

    reti                                          ; $75BF: $D9


    jp   c, $DCDB                                 ; $75C0: $DA $DB $DC

    DB   $DD                                      ; $75C3: $DD
    rst  $38                                      ; $75C4: $FF
    pop  af                                       ; $75C5: $F1
    ld   hl, sp-$0C                               ; $75C6: $F8 $F4
    add  sp, -$1E                                 ; $75C8: $E8 $E2
    rst  $20                                      ; $75CA: $E7
    add  sp, -$01                                 ; $75CB: $E8 $FF
    rst  $38                                      ; $75CD: $FF
    rst  $38                                      ; $75CE: $FF
    rst  $38                                      ; $75CF: $FF
    rst  $38                                      ; $75D0: $FF
    rst  $38                                      ; $75D1: $FF
    rst  $38                                      ; $75D2: $FF
    rst  $38                                      ; $75D3: $FF
    rst  $38                                      ; $75D4: $FF
    rst  $38                                      ; $75D5: $FF
    rst  $38                                      ; $75D6: $FF
    rst  $38                                      ; $75D7: $FF
    rst  $38                                      ; $75D8: $FF
    DB   $ED                                      ; $75D9: $ED
    ldh  [$FFEA], a                               ; $75DA: $E0 $EA
    ldh  [$FFE3], a                               ; $75DC: $E0 $E3
    ldh  [rIE], a                                 ; $75DE: $E0 $FF
    rst  $38                                      ; $75E0: $FF
    rst  $38                                      ; $75E1: $FF
    rst  $38                                      ; $75E2: $FF
    rst  $38                                      ; $75E3: $FF
    nop                                           ; $75E4: $00
    ld   [bc], a                                  ; $75E5: $02
    add  [hl]                                     ; $75E6: $86
    sub  c                                        ; $75E7: $91
    add  b                                        ; $75E8: $80
    adc  a                                        ; $75E9: $8F
    add  a                                        ; $75EA: $87
    adc  b                                        ; $75EB: $88
    add  d                                        ; $75EC: $82
    rst  $38                                      ; $75ED: $FF
    add  e                                        ; $75EE: $83
    add  h                                        ; $75EF: $84
    sub  d                                        ; $75F0: $92
    adc  b                                        ; $75F1: $88
    add  [hl]                                     ; $75F2: $86
    adc  l                                        ; $75F3: $8D
    rst  $38                                      ; $75F4: $FF
    rst  $38                                      ; $75F5: $FF
    rst  $38                                      ; $75F6: $FF
    rst  $38                                      ; $75F7: $FF
    rst  $38                                      ; $75F8: $FF
    rst  $38                                      ; $75F9: $FF
    rst  $38                                      ; $75FA: $FF
    rst  $38                                      ; $75FB: $FF
    rst  $38                                      ; $75FC: $FF
    rst  $38                                      ; $75FD: $FF
    rst  $38                                      ; $75FE: $FF
    rst  $38                                      ; $75FF: $FF
    rst  $38                                      ; $7600: $FF
    rst  $38                                      ; $7601: $FF
    rst  $38                                      ; $7602: $FF
    rst  $38                                      ; $7603: $FF
    rst  $38                                      ; $7604: $FF
    rst  $38                                      ; $7605: $FF
    rst  $38                                      ; $7606: $FF
    rst  $38                                      ; $7607: $FF
    and  b                                        ; $7608: $A0
    and  c                                        ; $7609: $A1
    and  d                                        ; $760A: $A2
    and  e                                        ; $760B: $A3
    and  h                                        ; $760C: $A4
    and  l                                        ; $760D: $A5
    and  [hl]                                     ; $760E: $A6
    and  a                                        ; $760F: $A7
    xor  b                                        ; $7610: $A8
    xor  c                                        ; $7611: $A9
    xor  d                                        ; $7612: $AA
    xor  e                                        ; $7613: $AB
    xor  h                                        ; $7614: $AC
    xor  l                                        ; $7615: $AD
    rst  $38                                      ; $7616: $FF
    rst  $38                                      ; $7617: $FF
    or   b                                        ; $7618: $B0
    or   c                                        ; $7619: $B1
    or   d                                        ; $761A: $B2
    or   e                                        ; $761B: $B3
    or   h                                        ; $761C: $B4
    or   l                                        ; $761D: $B5
    or   [hl]                                     ; $761E: $B6
    or   a                                        ; $761F: $B7
    cp   b                                        ; $7620: $B8
    cp   c                                        ; $7621: $B9
    cp   d                                        ; $7622: $BA
    cp   e                                        ; $7623: $BB
    cp   h                                        ; $7624: $BC
    cp   l                                        ; $7625: $BD
    rst  $38                                      ; $7626: $FF
    di                                            ; $7627: $F3
    ldh  [$FFEA], a                               ; $7628: $E0 $EA
    DB   $E4                                      ; $762A: $E4
    rst  $20                                      ; $762B: $E7
    add  sp, -$16                                 ; $762C: $E8 $EA
    xor  $FF                                      ; $762E: $EE $FF
    rst  $38                                      ; $7630: $FF
    rst  $38                                      ; $7631: $FF
    rst  $38                                      ; $7632: $FF
    rst  $38                                      ; $7633: $FF
    rst  $38                                      ; $7634: $FF
    rst  $38                                      ; $7635: $FF
    rst  $38                                      ; $7636: $FF
    rst  $38                                      ; $7637: $FF
    rst  $38                                      ; $7638: $FF
    rst  $38                                      ; $7639: $FF
    rst  $38                                      ; $763A: $FF
    rst  $20                                      ; $763B: $E7
    xor  $F2                                      ; $763C: $EE $F2
    xor  $EA                                      ; $763E: $EE $EA
    ldh  [$FFF6], a                               ; $7640: $E0 $F6
    ldh  [rIE], a                                 ; $7642: $E0 $FF
    rst  $38                                      ; $7644: $FF
    rst  $38                                      ; $7645: $FF
    nop                                           ; $7646: $00
    ld   [bc], a                                  ; $7647: $02
    adc  a                                        ; $7648: $8F
    add  b                                        ; $7649: $80
    adc  l                                        ; $764A: $8D
    add  h                                        ; $764B: $84
    adc  e                                        ; $764C: $8B
    rst  $38                                      ; $764D: $FF
    add  e                                        ; $764E: $83
    add  h                                        ; $764F: $84
    sub  d                                        ; $7650: $92
    adc  b                                        ; $7651: $88
    add  [hl]                                     ; $7652: $86
    adc  l                                        ; $7653: $8D
    rst  $38                                      ; $7654: $FF
    rst  $38                                      ; $7655: $FF
    rst  $38                                      ; $7656: $FF
    rst  $38                                      ; $7657: $FF
    rst  $38                                      ; $7658: $FF
    rst  $38                                      ; $7659: $FF
    rst  $38                                      ; $765A: $FF
    rst  $38                                      ; $765B: $FF
    rst  $38                                      ; $765C: $FF
    rst  $38                                      ; $765D: $FF
    rst  $38                                      ; $765E: $FF
    rst  $38                                      ; $765F: $FF
    rst  $38                                      ; $7660: $FF
    rst  $38                                      ; $7661: $FF
    rst  $38                                      ; $7662: $FF
    rst  $38                                      ; $7663: $FF
    rst  $38                                      ; $7664: $FF
    rst  $38                                      ; $7665: $FF
    rst  $38                                      ; $7666: $FF
    rst  $38                                      ; $7667: $FF
    rst  $38                                      ; $7668: $FF
    rst  $38                                      ; $7669: $FF
    ret  nz                                       ; $766A: $C0

    pop  bc                                       ; $766B: $C1
    jp   nz, $C4C3                                ; $766C: $C2 $C3 $C4

    push bc                                       ; $766F: $C5
    add  $C7                                      ; $7670: $C6 $C7
    ret  z                                        ; $7672: $C8

    ret                                           ; $7673: $C9


    jp   z, $CCCB                                 ; $7674: $CA $CB $CC

    call $FFFF                                    ; $7677: $CD $FF $FF
    ret  nc                                       ; $767A: $D0

    pop  de                                       ; $767B: $D1
    jp   nc, $D4D3                                ; $767C: $D2 $D3 $D4

    push de                                       ; $767F: $D5
    sub  $D7                                      ; $7680: $D6 $D7
    ret  c                                        ; $7682: $D8

    reti                                          ; $7683: $D9


    jp   c, $DCDB                                 ; $7684: $DA $DB $DC

    DB   $DD                                      ; $7687: $DD
    rst  $38                                      ; $7688: $FF
    pop  af                                       ; $7689: $F1
    ld   hl, sp-$0C                               ; $768A: $F8 $F4
    jp   hl                                       ; $768C: $E9


    add  sp, -$01                                 ; $768D: $E8 $FF
    ld   [$F6F4], a                               ; $768F: $EA $F4 $F6
    ldh  [$FFEA], a                               ; $7692: $E0 $EA
    add  sp, -$01                                 ; $7694: $E8 $FF
    rst  $38                                      ; $7696: $FF
    rst  $38                                      ; $7697: $FF
    nop                                           ; $7698: $00
    ld   [bc], a                                  ; $7699: $02
    sub  e                                        ; $769A: $93
    adc  b                                        ; $769B: $88
    sub  e                                        ; $769C: $93
    adc  e                                        ; $769D: $8B
    add  h                                        ; $769E: $84
    rst  $38                                      ; $769F: $FF
    add  e                                        ; $76A0: $83
    add  h                                        ; $76A1: $84
    sub  d                                        ; $76A2: $92
    adc  b                                        ; $76A3: $88
    add  [hl]                                     ; $76A4: $86
    adc  l                                        ; $76A5: $8D
    rst  $38                                      ; $76A6: $FF
    rst  $38                                      ; $76A7: $FF
    rst  $38                                      ; $76A8: $FF
    rst  $38                                      ; $76A9: $FF
    rst  $38                                      ; $76AA: $FF
    rst  $38                                      ; $76AB: $FF
    rst  $38                                      ; $76AC: $FF
    rst  $38                                      ; $76AD: $FF
    rst  $38                                      ; $76AE: $FF
    rst  $38                                      ; $76AF: $FF
    rst  $38                                      ; $76B0: $FF
    rst  $38                                      ; $76B1: $FF
    rst  $38                                      ; $76B2: $FF
    rst  $38                                      ; $76B3: $FF
    rst  $38                                      ; $76B4: $FF
    rst  $38                                      ; $76B5: $FF
    rst  $38                                      ; $76B6: $FF
    rst  $38                                      ; $76B7: $FF
    rst  $38                                      ; $76B8: $FF
    rst  $38                                      ; $76B9: $FF
    rst  $38                                      ; $76BA: $FF
    rst  $38                                      ; $76BB: $FF
    and  b                                        ; $76BC: $A0
    and  c                                        ; $76BD: $A1
    and  d                                        ; $76BE: $A2
    and  e                                        ; $76BF: $A3
    and  h                                        ; $76C0: $A4
    and  l                                        ; $76C1: $A5
    and  [hl]                                     ; $76C2: $A6
    and  a                                        ; $76C3: $A7
    xor  b                                        ; $76C4: $A8
    xor  c                                        ; $76C5: $A9
    xor  d                                        ; $76C6: $AA
    xor  e                                        ; $76C7: $AB
    xor  h                                        ; $76C8: $AC
    xor  l                                        ; $76C9: $AD
    rst  $38                                      ; $76CA: $FF
    rst  $38                                      ; $76CB: $FF
    or   b                                        ; $76CC: $B0
    or   c                                        ; $76CD: $B1
    or   d                                        ; $76CE: $B2
    or   e                                        ; $76CF: $B3
    or   h                                        ; $76D0: $B4
    or   l                                        ; $76D1: $B5
    or   [hl]                                     ; $76D2: $B6
    or   a                                        ; $76D3: $B7
    cp   b                                        ; $76D4: $B8
    cp   c                                        ; $76D5: $B9
    cp   d                                        ; $76D6: $BA
    cp   e                                        ; $76D7: $BB
    cp   h                                        ; $76D8: $BC
    cp   l                                        ; $76D9: $BD
    rst  $38                                      ; $76DA: $FF
    DB   $EC                                      ; $76DB: $EC
    ldh  [$FFF1], a                               ; $76DC: $E0 $F1
    ld   hl, sp-$01                               ; $76DE: $F8 $FF
    ldh  [c], a                                   ; $76E0: $E2
    xor  $E2                                      ; $76E1: $EE $E2
    xor  $EC                                      ; $76E3: $EE $EC
    ldh  [rIE], a                                 ; $76E5: $E0 $FF
    rst  $38                                      ; $76E7: $FF
    rst  $38                                      ; $76E8: $FF
    rst  $38                                      ; $76E9: $FF
    rst  $38                                      ; $76EA: $FF
    rst  $38                                      ; $76EB: $FF
    rst  $38                                      ; $76EC: $FF
    rst  $38                                      ; $76ED: $FF
    rst  $38                                      ; $76EE: $FF
    rst  $38                                      ; $76EF: $FF
    rst  $38                                      ; $76F0: $FF
    rst  $38                                      ; $76F1: $FF
    rst  $38                                      ; $76F2: $FF
    rst  $38                                      ; $76F3: $FF
    rst  $38                                      ; $76F4: $FF
    rst  $38                                      ; $76F5: $FF
    rst  $38                                      ; $76F6: $FF
    rst  $38                                      ; $76F7: $FF
    rst  $38                                      ; $76F8: $FF
    rst  $38                                      ; $76F9: $FF
    nop                                           ; $76FA: $00
    ld   [bc], a                                  ; $76FB: $02
    add  e                                        ; $76FC: $83
    add  h                                        ; $76FD: $84
    sub  d                                        ; $76FE: $92
    adc  b                                        ; $76FF: $88
    add  [hl]                                     ; $7700: $86
    adc  l                                        ; $7701: $8D
    rst  $38                                      ; $7702: $FF
    add  b                                        ; $7703: $80
    add  e                                        ; $7704: $83
    sub  l                                        ; $7705: $95
    adc  b                                        ; $7706: $88
    sub  d                                        ; $7707: $92
    add  h                                        ; $7708: $84
    sub  c                                        ; $7709: $91
    rst  $38                                      ; $770A: $FF
    rst  $38                                      ; $770B: $FF
    rst  $38                                      ; $770C: $FF
    rst  $38                                      ; $770D: $FF
    rst  $38                                      ; $770E: $FF
    rst  $38                                      ; $770F: $FF
    rst  $38                                      ; $7710: $FF
    rst  $38                                      ; $7711: $FF
    rst  $38                                      ; $7712: $FF
    rst  $38                                      ; $7713: $FF
    rst  $38                                      ; $7714: $FF
    rst  $38                                      ; $7715: $FF
    rst  $38                                      ; $7716: $FF
    rst  $38                                      ; $7717: $FF
    rst  $38                                      ; $7718: $FF
    rst  $38                                      ; $7719: $FF
    rst  $38                                      ; $771A: $FF
    rst  $38                                      ; $771B: $FF
    rst  $38                                      ; $771C: $FF
    rst  $38                                      ; $771D: $FF
    ret  nz                                       ; $771E: $C0

    pop  bc                                       ; $771F: $C1
    jp   nz, $C4C3                                ; $7720: $C2 $C3 $C4

    push bc                                       ; $7723: $C5
    add  $C7                                      ; $7724: $C6 $C7
    ret  z                                        ; $7726: $C8

    ret                                           ; $7727: $C9


    jp   z, $CCCB                                 ; $7728: $CA $CB $CC

    call $FFFF                                    ; $772B: $CD $FF $FF
    ret  nc                                       ; $772E: $D0

    pop  de                                       ; $772F: $D1
    jp   nc, $D4D3                                ; $7730: $D2 $D3 $D4

    push de                                       ; $7733: $D5
    sub  $D7                                      ; $7734: $D6 $D7
    ret  c                                        ; $7736: $D8

    reti                                          ; $7737: $D9


    jp   c, $DCDB                                 ; $7738: $DA $DB $DC

    DB   $DD                                      ; $773B: $DD
    rst  $38                                      ; $773C: $FF
    di                                            ; $773D: $F3
    ldh  [$FFEA], a                               ; $773E: $E0 $EA
    ldh  [$FFF2], a                               ; $7740: $E0 $F2
    rst  $20                                      ; $7742: $E7
    add  sp, -$01                                 ; $7743: $E8 $FF
    rst  $38                                      ; $7745: $FF
    rst  $38                                      ; $7746: $FF
    rst  $38                                      ; $7747: $FF
    rst  $38                                      ; $7748: $FF
    rst  $38                                      ; $7749: $FF
    rst  $38                                      ; $774A: $FF
    rst  $38                                      ; $774B: $FF
    rst  $38                                      ; $774C: $FF
    rst  $38                                      ; $774D: $FF
    rst  $38                                      ; $774E: $FF
    rst  $38                                      ; $774F: $FF
    rst  $38                                      ; $7750: $FF
    di                                            ; $7751: $F3
    DB   $E4                                      ; $7752: $E4
    ld   sp, hl                                   ; $7753: $F9
    DB   $F4                                      ; $7754: $F4
    ld   [$FFE0], a                               ; $7755: $EA $E0 $FF
    rst  $38                                      ; $7758: $FF
    rst  $38                                      ; $7759: $FF
    rst  $38                                      ; $775A: $FF
    rst  $38                                      ; $775B: $FF
    nop                                           ; $775C: $00
    ld   [bc], a                                  ; $775D: $02
    add  e                                        ; $775E: $83
    add  h                                        ; $775F: $84
    sub  d                                        ; $7760: $92
    adc  b                                        ; $7761: $88
    add  [hl]                                     ; $7762: $86
    adc  l                                        ; $7763: $8D
    rst  $38                                      ; $7764: $FF
    add  b                                        ; $7765: $80
    add  e                                        ; $7766: $83
    sub  l                                        ; $7767: $95
    adc  b                                        ; $7768: $88
    sub  d                                        ; $7769: $92
    add  h                                        ; $776A: $84
    sub  c                                        ; $776B: $91
    rst  $38                                      ; $776C: $FF
    rst  $38                                      ; $776D: $FF
    rst  $38                                      ; $776E: $FF
    rst  $38                                      ; $776F: $FF
    rst  $38                                      ; $7770: $FF
    rst  $38                                      ; $7771: $FF
    rst  $38                                      ; $7772: $FF
    rst  $38                                      ; $7773: $FF
    rst  $38                                      ; $7774: $FF
    rst  $38                                      ; $7775: $FF
    rst  $38                                      ; $7776: $FF
    rst  $38                                      ; $7777: $FF
    rst  $38                                      ; $7778: $FF
    rst  $38                                      ; $7779: $FF
    rst  $38                                      ; $777A: $FF
    rst  $38                                      ; $777B: $FF
    rst  $38                                      ; $777C: $FF
    rst  $38                                      ; $777D: $FF
    rst  $38                                      ; $777E: $FF
    rst  $38                                      ; $777F: $FF
    and  b                                        ; $7780: $A0
    and  c                                        ; $7781: $A1
    and  d                                        ; $7782: $A2
    and  e                                        ; $7783: $A3
    and  h                                        ; $7784: $A4
    and  l                                        ; $7785: $A5
    and  [hl]                                     ; $7786: $A6
    and  a                                        ; $7787: $A7
    xor  b                                        ; $7788: $A8
    xor  c                                        ; $7789: $A9
    xor  d                                        ; $778A: $AA
    xor  e                                        ; $778B: $AB
    xor  h                                        ; $778C: $AC
    xor  l                                        ; $778D: $AD
    rst  $38                                      ; $778E: $FF
    rst  $38                                      ; $778F: $FF
    or   b                                        ; $7790: $B0
    or   c                                        ; $7791: $B1
    or   d                                        ; $7792: $B2
    or   e                                        ; $7793: $B3
    or   h                                        ; $7794: $B4
    or   l                                        ; $7795: $B5
    or   [hl]                                     ; $7796: $B6
    or   a                                        ; $7797: $B7
    cp   b                                        ; $7798: $B8
    cp   c                                        ; $7799: $B9
    cp   d                                        ; $779A: $BA
    cp   e                                        ; $779B: $BB
    cp   h                                        ; $779C: $BC
    cp   l                                        ; $779D: $BD
    rst  $38                                      ; $779E: $FF
    ld   hl, sp-$12                               ; $779F: $F8 $EE
    DB   $F4                                      ; $77A1: $F4
    add  sp, -$1E                                 ; $77A2: $E8 $E2
    rst  $20                                      ; $77A4: $E7
    add  sp, -$01                                 ; $77A5: $E8 $FF
    rst  $38                                      ; $77A7: $FF
    rst  $38                                      ; $77A8: $FF
    rst  $38                                      ; $77A9: $FF
    rst  $38                                      ; $77AA: $FF
    rst  $38                                      ; $77AB: $FF
    rst  $38                                      ; $77AC: $FF
    rst  $38                                      ; $77AD: $FF
    rst  $38                                      ; $77AE: $FF
    rst  $38                                      ; $77AF: $FF
    rst  $38                                      ; $77B0: $FF
    rst  $38                                      ; $77B1: $FF
    rst  $38                                      ; $77B2: $FF
    ld   [$F3EE], a                               ; $77B3: $EA $EE $F3
    ldh  [$FFE1], a                               ; $77B6: $E0 $E1
    DB   $E4                                      ; $77B8: $E4
    rst  $38                                      ; $77B9: $FF
    rst  $38                                      ; $77BA: $FF
    rst  $38                                      ; $77BB: $FF
    rst  $38                                      ; $77BC: $FF
    rst  $38                                      ; $77BD: $FF
    nop                                           ; $77BE: $00
    ld   [bc], a                                  ; $77BF: $02
    add  e                                        ; $77C0: $83
    add  h                                        ; $77C1: $84
    sub  d                                        ; $77C2: $92
    adc  b                                        ; $77C3: $88
    add  [hl]                                     ; $77C4: $86
    adc  l                                        ; $77C5: $8D
    rst  $38                                      ; $77C6: $FF
    add  b                                        ; $77C7: $80
    add  e                                        ; $77C8: $83
    sub  l                                        ; $77C9: $95
    adc  b                                        ; $77CA: $88
    sub  d                                        ; $77CB: $92
    add  h                                        ; $77CC: $84
    sub  c                                        ; $77CD: $91
    rst  $38                                      ; $77CE: $FF
    rst  $38                                      ; $77CF: $FF
    rst  $38                                      ; $77D0: $FF
    rst  $38                                      ; $77D1: $FF
    rst  $38                                      ; $77D2: $FF
    rst  $38                                      ; $77D3: $FF
    rst  $38                                      ; $77D4: $FF
    rst  $38                                      ; $77D5: $FF
    rst  $38                                      ; $77D6: $FF
    rst  $38                                      ; $77D7: $FF
    rst  $38                                      ; $77D8: $FF
    rst  $38                                      ; $77D9: $FF
    rst  $38                                      ; $77DA: $FF
    rst  $38                                      ; $77DB: $FF
    rst  $38                                      ; $77DC: $FF
    rst  $38                                      ; $77DD: $FF
    rst  $38                                      ; $77DE: $FF
    rst  $38                                      ; $77DF: $FF
    rst  $38                                      ; $77E0: $FF
    rst  $38                                      ; $77E1: $FF
    ret  nz                                       ; $77E2: $C0

    pop  bc                                       ; $77E3: $C1
    jp   nz, $C4C3                                ; $77E4: $C2 $C3 $C4

    push bc                                       ; $77E7: $C5
    add  $C7                                      ; $77E8: $C6 $C7
    ret  z                                        ; $77EA: $C8

    ret                                           ; $77EB: $C9


    jp   z, $CCCB                                 ; $77EC: $CA $CB $CC

    call $FFFF                                    ; $77EF: $CD $FF $FF
    ret  nc                                       ; $77F2: $D0

    pop  de                                       ; $77F3: $D1
    jp   nc, $D4D3                                ; $77F4: $D2 $D3 $D4

    push de                                       ; $77F7: $D5
    sub  $D7                                      ; $77F8: $D6 $D7
    ret  c                                        ; $77FA: $D8

    reti                                          ; $77FB: $D9


    jp   c, $DCDB                                 ; $77FC: $DA $DB $DC

    DB   $DD                                      ; $77FF: $DD
    rst  $38                                      ; $7800: $FF
    di                                            ; $7801: $F3
    xor  $F2                                      ; $7802: $EE $F2
    rst  $20                                      ; $7804: $E7
    add  sp, -$0D                                 ; $7805: $E8 $F3
    ldh  [$FFEA], a                               ; $7807: $E0 $EA
    ldh  [rIE], a                                 ; $7809: $E0 $FF
    rst  $38                                      ; $780B: $FF
    rst  $38                                      ; $780C: $FF
    rst  $38                                      ; $780D: $FF
    rst  $38                                      ; $780E: $FF
    rst  $38                                      ; $780F: $FF
    rst  $38                                      ; $7810: $FF
    rst  $38                                      ; $7811: $FF
    rst  $38                                      ; $7812: $FF
    rst  $38                                      ; $7813: $FF
    rst  $38                                      ; $7814: $FF
    DB   $EC                                      ; $7815: $EC
    DB   $F4                                      ; $7816: $F4
    pop  af                                       ; $7817: $F1
    ldh  [$FFEC], a                               ; $7818: $E0 $EC
    ldh  [$FFF3], a                               ; $781A: $E0 $F3
    ldh  a, [c]                                   ; $781C: $F2
    DB   $F4                                      ; $781D: $F4
    rst  $38                                      ; $781E: $FF
    rst  $38                                      ; $781F: $FF
    nop                                           ; $7820: $00
    ld   [bc], a                                  ; $7821: $02
    add  e                                        ; $7822: $83
    add  h                                        ; $7823: $84
    sub  d                                        ; $7824: $92
    adc  b                                        ; $7825: $88
    add  [hl]                                     ; $7826: $86
    adc  l                                        ; $7827: $8D
    rst  $38                                      ; $7828: $FF
    add  b                                        ; $7829: $80
    add  e                                        ; $782A: $83
    sub  l                                        ; $782B: $95
    adc  b                                        ; $782C: $88
    sub  d                                        ; $782D: $92
    add  h                                        ; $782E: $84
    sub  c                                        ; $782F: $91
    rst  $38                                      ; $7830: $FF
    rst  $38                                      ; $7831: $FF
    rst  $38                                      ; $7832: $FF
    rst  $38                                      ; $7833: $FF
    rst  $38                                      ; $7834: $FF
    rst  $38                                      ; $7835: $FF
    rst  $38                                      ; $7836: $FF
    rst  $38                                      ; $7837: $FF
    rst  $38                                      ; $7838: $FF
    rst  $38                                      ; $7839: $FF
    rst  $38                                      ; $783A: $FF
    rst  $38                                      ; $783B: $FF
    rst  $38                                      ; $783C: $FF
    rst  $38                                      ; $783D: $FF
    rst  $38                                      ; $783E: $FF
    rst  $38                                      ; $783F: $FF
    rst  $38                                      ; $7840: $FF
    rst  $38                                      ; $7841: $FF
    rst  $38                                      ; $7842: $FF
    rst  $38                                      ; $7843: $FF
    and  b                                        ; $7844: $A0
    and  c                                        ; $7845: $A1
    and  d                                        ; $7846: $A2
    and  e                                        ; $7847: $A3
    and  h                                        ; $7848: $A4
    and  l                                        ; $7849: $A5
    and  [hl]                                     ; $784A: $A6
    and  a                                        ; $784B: $A7
    xor  b                                        ; $784C: $A8
    xor  c                                        ; $784D: $A9
    xor  d                                        ; $784E: $AA
    xor  e                                        ; $784F: $AB
    xor  h                                        ; $7850: $AC
    xor  l                                        ; $7851: $AD
    rst  $38                                      ; $7852: $FF
    rst  $38                                      ; $7853: $FF
    or   b                                        ; $7854: $B0
    or   c                                        ; $7855: $B1
    or   d                                        ; $7856: $B2
    or   e                                        ; $7857: $B3
    or   h                                        ; $7858: $B4
    or   l                                        ; $7859: $B5
    or   [hl]                                     ; $785A: $B6
    or   a                                        ; $785B: $B7
    cp   b                                        ; $785C: $B8
    cp   c                                        ; $785D: $B9
    cp   d                                        ; $785E: $BA
    cp   e                                        ; $785F: $BB
    cp   h                                        ; $7860: $BC
    cp   l                                        ; $7861: $BD
    rst  $38                                      ; $7862: $FF
    DB   $EC                                      ; $7863: $EC
    ldh  [$FFEA], a                               ; $7864: $E0 $EA
    add  sp, -$16                                 ; $7866: $E8 $EA
    xor  $FF                                      ; $7868: $EE $FF
    di                                            ; $786A: $F3
    ldh  a, [c]                                   ; $786B: $F2
    DB   $F4                                      ; $786C: $F4
    jp   hl                                       ; $786D: $E9


    add  sp, -$13                                 ; $786E: $E8 $ED
    xor  $FF                                      ; $7870: $EE $FF
    nop                                           ; $7872: $00
    ld   [bc], a                                  ; $7873: $02
    add  e                                        ; $7874: $83
    add  h                                        ; $7875: $84
    sub  d                                        ; $7876: $92
    adc  b                                        ; $7877: $88
    add  [hl]                                     ; $7878: $86
    adc  l                                        ; $7879: $8D
    rst  $38                                      ; $787A: $FF
    add  b                                        ; $787B: $80
    add  e                                        ; $787C: $83
    sub  l                                        ; $787D: $95
    adc  b                                        ; $787E: $88
    sub  d                                        ; $787F: $92
    add  h                                        ; $7880: $84
    sub  c                                        ; $7881: $91
    rst  $38                                      ; $7882: $FF
    rst  $38                                      ; $7883: $FF
    rst  $38                                      ; $7884: $FF
    rst  $38                                      ; $7885: $FF
    rst  $38                                      ; $7886: $FF
    rst  $38                                      ; $7887: $FF
    rst  $38                                      ; $7888: $FF
    rst  $38                                      ; $7889: $FF
    rst  $38                                      ; $788A: $FF
    rst  $38                                      ; $788B: $FF
    rst  $38                                      ; $788C: $FF
    rst  $38                                      ; $788D: $FF
    rst  $38                                      ; $788E: $FF
    rst  $38                                      ; $788F: $FF
    rst  $38                                      ; $7890: $FF
    rst  $38                                      ; $7891: $FF
    rst  $38                                      ; $7892: $FF
    rst  $38                                      ; $7893: $FF
    rst  $38                                      ; $7894: $FF
    rst  $38                                      ; $7895: $FF
    ret  nz                                       ; $7896: $C0

    pop  bc                                       ; $7897: $C1
    jp   nz, $C4C3                                ; $7898: $C2 $C3 $C4

    push bc                                       ; $789B: $C5
    add  $C7                                      ; $789C: $C6 $C7
    ret  z                                        ; $789E: $C8

    ret                                           ; $789F: $C9


    jp   z, $CCCB                                 ; $78A0: $CA $CB $CC

    call $FFFF                                    ; $78A3: $CD $FF $FF
    ret  nc                                       ; $78A6: $D0

    pop  de                                       ; $78A7: $D1
    jp   nc, $D4D3                                ; $78A8: $D2 $D3 $D4

    push de                                       ; $78AB: $D5
    sub  $D7                                      ; $78AC: $D6 $D7
    ret  c                                        ; $78AE: $D8

    reti                                          ; $78AF: $D9


    jp   c, $DCDB                                 ; $78B0: $DA $DB $DC

    DB   $DD                                      ; $78B3: $DD
    rst  $38                                      ; $78B4: $FF
    ld   hl, sp-$0C                               ; $78B5: $F8 $F4
    DB   $EC                                      ; $78B7: $EC
    add  sp, -$16                                 ; $78B8: $E8 $EA
    xor  $FF                                      ; $78BA: $EE $FF
    rst  $38                                      ; $78BC: $FF
    rst  $38                                      ; $78BD: $FF
    rst  $38                                      ; $78BE: $FF
    rst  $38                                      ; $78BF: $FF
    rst  $38                                      ; $78C0: $FF
    rst  $38                                      ; $78C1: $FF
    rst  $38                                      ; $78C2: $FF
    rst  $38                                      ; $78C3: $FF
    rst  $38                                      ; $78C4: $FF
    rst  $38                                      ; $78C5: $FF
    rst  $38                                      ; $78C6: $FF
    rst  $38                                      ; $78C7: $FF
    rst  $38                                      ; $78C8: $FF
    DB   $EC                                      ; $78C9: $EC
    xor  $F1                                      ; $78CA: $EE $F1
    add  sp, -$0E                                 ; $78CC: $E8 $F2
    ldh  [$FFE3], a                               ; $78CE: $E0 $E3
    ldh  [rIE], a                                 ; $78D0: $E0 $FF
    rst  $38                                      ; $78D2: $FF
    rst  $38                                      ; $78D3: $FF
    nop                                           ; $78D4: $00
    ld   bc, $FAFA                                ; $78D5: $01 $FA $FA
    ld   a, [$FAFA]                               ; $78D8: $FA $FA $FA
    ld   a, [$FAFA]                               ; $78DB: $FA $FA $FA
    ld   a, [$FAFA]                               ; $78DE: $FA $FA $FA
    ld   a, [$FAFA]                               ; $78E1: $FA $FA $FA
    ld   a, [$FFFA]                               ; $78E4: $FA $FA $FF
    rst  $38                                      ; $78E7: $FF
    sub  d                                        ; $78E8: $92
    adc  [hl]                                     ; $78E9: $8E
    sub  h                                        ; $78EA: $94
    adc  l                                        ; $78EB: $8D
    add  e                                        ; $78EC: $83
    rst  $38                                      ; $78ED: $FF
    rst  $38                                      ; $78EE: $FF
    rst  $38                                      ; $78EF: $FF
    rst  $38                                      ; $78F0: $FF
    rst  $38                                      ; $78F1: $FF
    rst  $38                                      ; $78F2: $FF
    rst  $38                                      ; $78F3: $FF
    rst  $38                                      ; $78F4: $FF
    rst  $38                                      ; $78F5: $FF
    rst  $38                                      ; $78F6: $FF
    rst  $38                                      ; $78F7: $FF
    rst  $38                                      ; $78F8: $FF
    rst  $38                                      ; $78F9: $FF
    rst  $38                                      ; $78FA: $FF
    rst  $38                                      ; $78FB: $FF

Call_01E_78FC:
    add  d                                        ; $78FC: $82
    sub  c                                        ; $78FD: $91
    add  h                                        ; $78FE: $84
    add  b                                        ; $78FF: $80
    sub  e                                        ; $7900: $93
    adc  [hl]                                     ; $7901: $8E
    sub  c                                        ; $7902: $91
    sub  d                                        ; $7903: $92
    rst  $38                                      ; $7904: $FF
    rst  $38                                      ; $7905: $FF
    ei                                            ; $7906: $FB
    ei                                            ; $7907: $FB
    ei                                            ; $7908: $FB
    ei                                            ; $7909: $FB
    ei                                            ; $790A: $FB
    ei                                            ; $790B: $FB
    ei                                            ; $790C: $FB
    ei                                            ; $790D: $FB
    ei                                            ; $790E: $FB
    ei                                            ; $790F: $FB
    ei                                            ; $7910: $FB
    ei                                            ; $7911: $FB
    ei                                            ; $7912: $FB
    ei                                            ; $7913: $FB
    ei                                            ; $7914: $FB
    ei                                            ; $7915: $FB
    rst  $38                                      ; $7916: $FF
    rst  $38                                      ; $7917: $FF
    rst  $38                                      ; $7918: $FF
    rst  $38                                      ; $7919: $FF
    rst  $38                                      ; $791A: $FF
    rst  $38                                      ; $791B: $FF
    rst  $38                                      ; $791C: $FF
    rst  $38                                      ; $791D: $FF
    rst  $38                                      ; $791E: $FF
    rst  $38                                      ; $791F: $FF
    rst  $38                                      ; $7920: $FF
    rst  $38                                      ; $7921: $FF
    rst  $38                                      ; $7922: $FF
    rst  $38                                      ; $7923: $FF
    rst  $38                                      ; $7924: $FF
    rst  $38                                      ; $7925: $FF
    rst  $38                                      ; $7926: $FF
    rst  $38                                      ; $7927: $FF
    rst  $38                                      ; $7928: $FF
    rst  $38                                      ; $7929: $FF
    rst  $38                                      ; $792A: $FF
    rst  $38                                      ; $792B: $FF
    rst  $38                                      ; $792C: $FF
    rst  $38                                      ; $792D: $FF
    rst  $38                                      ; $792E: $FF
    rst  $38                                      ; $792F: $FF
    rst  $38                                      ; $7930: $FF
    rst  $38                                      ; $7931: $FF
    rst  $38                                      ; $7932: $FF
    rst  $38                                      ; $7933: $FF
    rst  $38                                      ; $7934: $FF
    rst  $38                                      ; $7935: $FF
    nop                                           ; $7936: $00
    ld   [bc], a                                  ; $7937: $02
    adc  h                                        ; $7938: $8C
    sub  h                                        ; $7939: $94
    sub  d                                        ; $793A: $92
    adc  b                                        ; $793B: $88
    add  d                                        ; $793C: $82
    rst  $38                                      ; $793D: $FF
    add  d                                        ; $793E: $82
    adc  [hl]                                     ; $793F: $8E
    adc  h                                        ; $7940: $8C
    adc  a                                        ; $7941: $8F
    adc  [hl]                                     ; $7942: $8E
    sub  d                                        ; $7943: $92
    add  h                                        ; $7944: $84
    sub  c                                        ; $7945: $91
    rst  $38                                      ; $7946: $FF
    rst  $38                                      ; $7947: $FF
    sub  d                                        ; $7948: $92
    adc  [hl]                                     ; $7949: $8E
    sub  h                                        ; $794A: $94
    adc  l                                        ; $794B: $8D
    add  e                                        ; $794C: $83
    rst  $38                                      ; $794D: $FF
    adc  a                                        ; $794E: $8F
    sub  c                                        ; $794F: $91
    adc  [hl]                                     ; $7950: $8E
    add  [hl]                                     ; $7951: $86
    sub  c                                        ; $7952: $91
    add  b                                        ; $7953: $80
    adc  h                                        ; $7954: $8C
    rst  $38                                      ; $7955: $FF
    rst  $38                                      ; $7956: $FF
    rst  $38                                      ; $7957: $FF
    sub  d                                        ; $7958: $92
    adc  [hl]                                     ; $7959: $8E
    sub  h                                        ; $795A: $94
    adc  l                                        ; $795B: $8D
    add  e                                        ; $795C: $83
    rst  $38                                      ; $795D: $FF
    add  h                                        ; $795E: $84
    add  l                                        ; $795F: $85
    add  l                                        ; $7960: $85
    add  h                                        ; $7961: $84
    add  d                                        ; $7962: $82
    sub  e                                        ; $7963: $93
    sub  d                                        ; $7964: $92
    rst  $38                                      ; $7965: $FF
    rst  $38                                      ; $7966: $FF
    rst  $38                                      ; $7967: $FF
    rst  $38                                      ; $7968: $FF
    rst  $38                                      ; $7969: $FF
    and  b                                        ; $796A: $A0
    and  c                                        ; $796B: $A1
    and  d                                        ; $796C: $A2
    and  e                                        ; $796D: $A3
    and  h                                        ; $796E: $A4
    and  l                                        ; $796F: $A5
    and  [hl]                                     ; $7970: $A6
    and  a                                        ; $7971: $A7
    xor  b                                        ; $7972: $A8
    xor  c                                        ; $7973: $A9
    xor  d                                        ; $7974: $AA
    xor  e                                        ; $7975: $AB
    xor  h                                        ; $7976: $AC
    xor  l                                        ; $7977: $AD
    rst  $38                                      ; $7978: $FF
    rst  $38                                      ; $7979: $FF
    or   b                                        ; $797A: $B0
    or   c                                        ; $797B: $B1
    or   d                                        ; $797C: $B2
    or   e                                        ; $797D: $B3
    or   h                                        ; $797E: $B4
    or   l                                        ; $797F: $B5
    or   [hl]                                     ; $7980: $B6
    or   a                                        ; $7981: $B7
    cp   b                                        ; $7982: $B8
    cp   c                                        ; $7983: $B9
    cp   d                                        ; $7984: $BA
    cp   e                                        ; $7985: $BB
    cp   h                                        ; $7986: $BC
    cp   l                                        ; $7987: $BD
    rst  $38                                      ; $7988: $FF
    DB   $EC                                      ; $7989: $EC
    ldh  [$FFF2], a                               ; $798A: $E0 $F2
    ldh  [$FFF1], a                               ; $798C: $E0 $F1
    DB   $F4                                      ; $798E: $F4
    rst  $38                                      ; $798F: $FF
    di                                            ; $7990: $F3
    ldh  [$FFE9], a                               ; $7991: $E0 $E9
    add  sp, -$14                                 ; $7993: $E8 $EC
    ldh  [rIE], a                                 ; $7995: $E0 $FF
    rst  $38                                      ; $7997: $FF
    nop                                           ; $7998: $00
    ld   [bc], a                                  ; $7999: $02
    adc  h                                        ; $799A: $8C
    sub  h                                        ; $799B: $94
    sub  d                                        ; $799C: $92
    adc  b                                        ; $799D: $88
    add  d                                        ; $799E: $82
    rst  $38                                      ; $799F: $FF
    add  d                                        ; $79A0: $82
    adc  [hl]                                     ; $79A1: $8E
    adc  h                                        ; $79A2: $8C
    adc  a                                        ; $79A3: $8F
    adc  [hl]                                     ; $79A4: $8E
    sub  d                                        ; $79A5: $92
    add  h                                        ; $79A6: $84
    sub  c                                        ; $79A7: $91
    rst  $38                                      ; $79A8: $FF
    rst  $38                                      ; $79A9: $FF
    rst  $38                                      ; $79AA: $FF
    rst  $38                                      ; $79AB: $FF
    rst  $38                                      ; $79AC: $FF
    rst  $38                                      ; $79AD: $FF
    rst  $38                                      ; $79AE: $FF
    rst  $38                                      ; $79AF: $FF
    rst  $38                                      ; $79B0: $FF
    rst  $38                                      ; $79B1: $FF
    rst  $38                                      ; $79B2: $FF
    rst  $38                                      ; $79B3: $FF
    rst  $38                                      ; $79B4: $FF
    rst  $38                                      ; $79B5: $FF
    rst  $38                                      ; $79B6: $FF
    rst  $38                                      ; $79B7: $FF
    rst  $38                                      ; $79B8: $FF
    rst  $38                                      ; $79B9: $FF
    rst  $38                                      ; $79BA: $FF
    rst  $38                                      ; $79BB: $FF
    ret  nz                                       ; $79BC: $C0

    pop  bc                                       ; $79BD: $C1
    jp   nz, $C4C3                                ; $79BE: $C2 $C3 $C4

    push bc                                       ; $79C1: $C5
    add  $C7                                      ; $79C2: $C6 $C7
    ret  z                                        ; $79C4: $C8

    ret                                           ; $79C5: $C9


    jp   z, $CCCB                                 ; $79C6: $CA $CB $CC

    call $FFFF                                    ; $79C9: $CD $FF $FF
    ret  nc                                       ; $79CC: $D0

    pop  de                                       ; $79CD: $D1
    jp   nc, $D4D3                                ; $79CE: $D2 $D3 $D4

    push de                                       ; $79D1: $D5
    sub  $D7                                      ; $79D2: $D6 $D7
    ret  c                                        ; $79D4: $D8

    reti                                          ; $79D5: $D9


    jp   c, $DCDB                                 ; $79D6: $DA $DB $DC

    DB   $DD                                      ; $79D9: $DD
    rst  $38                                      ; $79DA: $FF
    DB   $EC                                      ; $79DB: $EC
    ldh  [$FFF2], a                               ; $79DC: $E0 $F2
    ldh  [$FFF8], a                               ; $79DE: $E0 $F8
    ldh  [rIE], a                                 ; $79E0: $E0 $FF
    ld   [$F9F4], a                               ; $79E2: $EA $F4 $F9
    DB   $F4                                      ; $79E5: $F4
    DB   $EC                                      ; $79E6: $EC
    DB   $E4                                      ; $79E7: $E4
    rst  $38                                      ; $79E8: $FF
    rst  $38                                      ; $79E9: $FF
    rst  $38                                      ; $79EA: $FF
    rst  $38                                      ; $79EB: $FF
    rst  $38                                      ; $79EC: $FF
    rst  $38                                      ; $79ED: $FF
    rst  $38                                      ; $79EE: $FF
    rst  $38                                      ; $79EF: $FF
    rst  $38                                      ; $79F0: $FF
    rst  $38                                      ; $79F1: $FF
    rst  $38                                      ; $79F2: $FF
    rst  $38                                      ; $79F3: $FF
    rst  $38                                      ; $79F4: $FF
    rst  $38                                      ; $79F5: $FF
    rst  $38                                      ; $79F6: $FF
    rst  $38                                      ; $79F7: $FF
    rst  $38                                      ; $79F8: $FF
    rst  $38                                      ; $79F9: $FF
    nop                                           ; $79FA: $00
    ld   [bc], a                                  ; $79FB: $02
    adc  h                                        ; $79FC: $8C
    sub  h                                        ; $79FD: $94
    sub  d                                        ; $79FE: $92
    adc  b                                        ; $79FF: $88
    add  d                                        ; $7A00: $82
    rst  $38                                      ; $7A01: $FF
    add  d                                        ; $7A02: $82
    adc  [hl]                                     ; $7A03: $8E
    adc  h                                        ; $7A04: $8C
    adc  a                                        ; $7A05: $8F
    adc  [hl]                                     ; $7A06: $8E
    sub  d                                        ; $7A07: $92
    add  h                                        ; $7A08: $84
    sub  c                                        ; $7A09: $91
    rst  $38                                      ; $7A0A: $FF
    rst  $38                                      ; $7A0B: $FF
    rst  $38                                      ; $7A0C: $FF
    rst  $38                                      ; $7A0D: $FF
    rst  $38                                      ; $7A0E: $FF
    rst  $38                                      ; $7A0F: $FF
    rst  $38                                      ; $7A10: $FF
    rst  $38                                      ; $7A11: $FF
    rst  $38                                      ; $7A12: $FF
    rst  $38                                      ; $7A13: $FF
    rst  $38                                      ; $7A14: $FF
    rst  $38                                      ; $7A15: $FF
    rst  $38                                      ; $7A16: $FF
    rst  $38                                      ; $7A17: $FF
    rst  $38                                      ; $7A18: $FF
    rst  $38                                      ; $7A19: $FF
    rst  $38                                      ; $7A1A: $FF
    rst  $38                                      ; $7A1B: $FF
    rst  $38                                      ; $7A1C: $FF
    rst  $38                                      ; $7A1D: $FF
    and  b                                        ; $7A1E: $A0
    and  c                                        ; $7A1F: $A1
    and  d                                        ; $7A20: $A2
    and  e                                        ; $7A21: $A3
    and  h                                        ; $7A22: $A4
    and  l                                        ; $7A23: $A5
    and  [hl]                                     ; $7A24: $A6
    and  a                                        ; $7A25: $A7
    xor  b                                        ; $7A26: $A8
    xor  c                                        ; $7A27: $A9
    xor  d                                        ; $7A28: $AA
    xor  e                                        ; $7A29: $AB
    xor  h                                        ; $7A2A: $AC
    xor  l                                        ; $7A2B: $AD
    rst  $38                                      ; $7A2C: $FF
    rst  $38                                      ; $7A2D: $FF
    or   b                                        ; $7A2E: $B0
    or   c                                        ; $7A2F: $B1
    or   d                                        ; $7A30: $B2
    or   e                                        ; $7A31: $B3
    or   h                                        ; $7A32: $B4
    or   l                                        ; $7A33: $B5
    or   [hl]                                     ; $7A34: $B6
    or   a                                        ; $7A35: $B7
    cp   b                                        ; $7A36: $B8
    cp   c                                        ; $7A37: $B9
    cp   d                                        ; $7A38: $BA
    cp   e                                        ; $7A39: $BB
    cp   h                                        ; $7A3A: $BC
    cp   l                                        ; $7A3B: $BD
    rst  $38                                      ; $7A3C: $FF
    ld   hl, sp-$0C                               ; $7A3D: $F8 $F4
    ld   [$FFE0], a                               ; $7A3F: $EA $E0 $FF
    di                                            ; $7A42: $F3
    ldh  a, [c]                                   ; $7A43: $F2
    DB   $F4                                      ; $7A44: $F4
    jp   hl                                       ; $7A45: $E9


    add  sp, -$08                                 ; $7A46: $E8 $F8
    xor  $EA                                      ; $7A48: $EE $EA
    xor  $FF                                      ; $7A4A: $EE $FF
    rst  $38                                      ; $7A4C: $FF
    rst  $38                                      ; $7A4D: $FF
    rst  $38                                      ; $7A4E: $FF
    rst  $38                                      ; $7A4F: $FF
    rst  $38                                      ; $7A50: $FF
    rst  $38                                      ; $7A51: $FF
    rst  $38                                      ; $7A52: $FF
    rst  $38                                      ; $7A53: $FF
    rst  $38                                      ; $7A54: $FF
    rst  $38                                      ; $7A55: $FF
    rst  $38                                      ; $7A56: $FF
    rst  $38                                      ; $7A57: $FF
    rst  $38                                      ; $7A58: $FF
    rst  $38                                      ; $7A59: $FF
    rst  $38                                      ; $7A5A: $FF
    rst  $38                                      ; $7A5B: $FF
    nop                                           ; $7A5C: $00
    ld   [bc], a                                  ; $7A5D: $02
    adc  [hl]                                     ; $7A5E: $8E
    sub  c                                        ; $7A5F: $91
    adc  b                                        ; $7A60: $88
    add  [hl]                                     ; $7A61: $86
    adc  b                                        ; $7A62: $88
    adc  l                                        ; $7A63: $8D
    add  b                                        ; $7A64: $80
    adc  e                                        ; $7A65: $8B
    rst  $38                                      ; $7A66: $FF
    rst  $38                                      ; $7A67: $FF
    rst  $38                                      ; $7A68: $FF
    rst  $38                                      ; $7A69: $FF
    rst  $38                                      ; $7A6A: $FF
    rst  $38                                      ; $7A6B: $FF
    rst  $38                                      ; $7A6C: $FF
    rst  $38                                      ; $7A6D: $FF
    sbc  b                                        ; $7A6E: $98
    adc  [hl]                                     ; $7A6F: $8E
    sub  d                                        ; $7A70: $92
    add  a                                        ; $7A71: $87
    adc  b                                        ; $7A72: $88
    rst  $38                                      ; $7A73: $FF
    adc  h                                        ; $7A74: $8C
    sub  h                                        ; $7A75: $94
    sub  d                                        ; $7A76: $92
    adc  b                                        ; $7A77: $88
    add  d                                        ; $7A78: $82
    rst  $38                                      ; $7A79: $FF
    rst  $38                                      ; $7A7A: $FF
    rst  $38                                      ; $7A7B: $FF
    rst  $38                                      ; $7A7C: $FF
    rst  $38                                      ; $7A7D: $FF
    rst  $38                                      ; $7A7E: $FF
    rst  $38                                      ; $7A7F: $FF
    ret  nz                                       ; $7A80: $C0

    pop  bc                                       ; $7A81: $C1
    jp   nz, $C4C3                                ; $7A82: $C2 $C3 $C4

    push bc                                       ; $7A85: $C5
    add  $C7                                      ; $7A86: $C6 $C7
    ret  z                                        ; $7A88: $C8

    ret                                           ; $7A89: $C9


    jp   z, $CCCB                                 ; $7A8A: $CA $CB $CC

    call $FFFF                                    ; $7A8D: $CD $FF $FF
    ret  nc                                       ; $7A90: $D0

    pop  de                                       ; $7A91: $D1
    jp   nc, $D4D3                                ; $7A92: $D2 $D3 $D4

    push de                                       ; $7A95: $D5
    sub  $D7                                      ; $7A96: $D6 $D7
    ret  c                                        ; $7A98: $D8

    reti                                          ; $7A99: $D9


    jp   c, $DCDB                                 ; $7A9A: $DA $DB $DC

    DB   $DD                                      ; $7A9D: $DD
    rst  $38                                      ; $7A9E: $FF
    ld   [$E9EE], a                               ; $7A9F: $EA $EE $E9
    add  sp, -$01                                 ; $7AA2: $E8 $FF
    ld   [$EDEE], a                               ; $7AA4: $EA $EE $ED
    DB   $E3                                      ; $7AA7: $E3
    xor  $FF                                      ; $7AA8: $EE $FF
    rst  $38                                      ; $7AAA: $FF
    rst  $38                                      ; $7AAB: $FF
    rst  $38                                      ; $7AAC: $FF
    rst  $38                                      ; $7AAD: $FF
    rst  $38                                      ; $7AAE: $FF
    rst  $38                                      ; $7AAF: $FF
    rst  $38                                      ; $7AB0: $FF
    rst  $38                                      ; $7AB1: $FF
    rst  $38                                      ; $7AB2: $FF
    rst  $38                                      ; $7AB3: $FF
    rst  $38                                      ; $7AB4: $FF
    rst  $38                                      ; $7AB5: $FF
    rst  $38                                      ; $7AB6: $FF
    rst  $38                                      ; $7AB7: $FF
    rst  $38                                      ; $7AB8: $FF
    rst  $38                                      ; $7AB9: $FF
    rst  $38                                      ; $7ABA: $FF
    rst  $38                                      ; $7ABB: $FF
    rst  $38                                      ; $7ABC: $FF
    rst  $38                                      ; $7ABD: $FF
    nop                                           ; $7ABE: $00
    ld   bc, $FFFF                                ; $7ABF: $01 $FF $FF
    rst  $38                                      ; $7AC2: $FF
    rst  $38                                      ; $7AC3: $FF
    rst  $38                                      ; $7AC4: $FF
    rst  $38                                      ; $7AC5: $FF
    rst  $38                                      ; $7AC6: $FF
    rst  $38                                      ; $7AC7: $FF
    rst  $38                                      ; $7AC8: $FF
    rst  $38                                      ; $7AC9: $FF
    rst  $38                                      ; $7ACA: $FF
    rst  $38                                      ; $7ACB: $FF
    rst  $38                                      ; $7ACC: $FF
    rst  $38                                      ; $7ACD: $FF
    rst  $38                                      ; $7ACE: $FF
    rst  $38                                      ; $7ACF: $FF
    ld   a, [$FAFA]                               ; $7AD0: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7AD3: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7AD6: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7AD9: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7ADC: $FA $FA $FA
    ld   a, [$92FF]                               ; $7ADF: $FA $FF $92
    adc  a                                        ; $7AE2: $8F
    add  h                                        ; $7AE3: $84
    add  d                                        ; $7AE4: $82
    adc  b                                        ; $7AE5: $88
    add  b                                        ; $7AE6: $80
    adc  e                                        ; $7AE7: $8B
    rst  $38                                      ; $7AE8: $FF
    rst  $38                                      ; $7AE9: $FF
    rst  $38                                      ; $7AEA: $FF
    rst  $38                                      ; $7AEB: $FF
    rst  $38                                      ; $7AEC: $FF
    rst  $38                                      ; $7AED: $FF
    rst  $38                                      ; $7AEE: $FF
    rst  $38                                      ; $7AEF: $FF
    rst  $38                                      ; $7AF0: $FF
    rst  $38                                      ; $7AF1: $FF
    rst  $38                                      ; $7AF2: $FF
    rst  $38                                      ; $7AF3: $FF
    rst  $38                                      ; $7AF4: $FF
    rst  $38                                      ; $7AF5: $FF
    sub  e                                        ; $7AF6: $93
    add  a                                        ; $7AF7: $87
    add  b                                        ; $7AF8: $80
    adc  l                                        ; $7AF9: $8D
    adc  d                                        ; $7AFA: $8A
    sub  d                                        ; $7AFB: $92
    rst  $38                                      ; $7AFC: $FF
    sub  e                                        ; $7AFD: $93
    adc  [hl]                                     ; $7AFE: $8E
    rst  $38                                      ; $7AFF: $FF
    ei                                            ; $7B00: $FB
    ei                                            ; $7B01: $FB
    ei                                            ; $7B02: $FB
    ei                                            ; $7B03: $FB
    ei                                            ; $7B04: $FB
    ei                                            ; $7B05: $FB
    ei                                            ; $7B06: $FB
    ei                                            ; $7B07: $FB
    ei                                            ; $7B08: $FB
    ei                                            ; $7B09: $FB
    ei                                            ; $7B0A: $FB
    ei                                            ; $7B0B: $FB
    ei                                            ; $7B0C: $FB
    ei                                            ; $7B0D: $FB
    ei                                            ; $7B0E: $FB
    ei                                            ; $7B0F: $FB
    nop                                           ; $7B10: $00
    ld   bc, $E0EC                                ; $7B11: $01 $EC $E0
    ldh  a, [c]                                   ; $7B14: $F2
    ldh  [$FFE5], a                               ; $7B15: $E0 $E5
    DB   $F4                                      ; $7B17: $F4
    DB   $EC                                      ; $7B18: $EC
    add  sp, -$01                                 ; $7B19: $E8 $FF
    rst  $38                                      ; $7B1B: $FF
    rst  $38                                      ; $7B1C: $FF
    rst  $38                                      ; $7B1D: $FF
    rst  $38                                      ; $7B1E: $FF
    rst  $38                                      ; $7B1F: $FF
    rst  $38                                      ; $7B20: $FF
    rst  $38                                      ; $7B21: $FF
    rst  $38                                      ; $7B22: $FF
    rst  $38                                      ; $7B23: $FF
    rst  $38                                      ; $7B24: $FF
    rst  $38                                      ; $7B25: $FF
    rst  $38                                      ; $7B26: $FF
    rst  $38                                      ; $7B27: $FF
    ldh  a, [c]                                   ; $7B28: $F2
    ldh  [$FFEA], a                               ; $7B29: $E0 $EA
    ldh  [$FFF2], a                               ; $7B2B: $E0 $F2
    rst  $20                                      ; $7B2D: $E7
    add  sp, -$0D                                 ; $7B2E: $E8 $F3
    ldh  [rIE], a                                 ; $7B30: $E0 $FF
    rst  $38                                      ; $7B32: $FF
    rst  $38                                      ; $7B33: $FF
    rst  $38                                      ; $7B34: $FF
    rst  $38                                      ; $7B35: $FF
    rst  $38                                      ; $7B36: $FF
    rst  $38                                      ; $7B37: $FF
    rst  $38                                      ; $7B38: $FF
    rst  $38                                      ; $7B39: $FF
    rst  $38                                      ; $7B3A: $FF
    rst  $38                                      ; $7B3B: $FF
    rst  $38                                      ; $7B3C: $FF
    rst  $38                                      ; $7B3D: $FF
    rst  $38                                      ; $7B3E: $FF
    rst  $38                                      ; $7B3F: $FF
    rst  $38                                      ; $7B40: $FF
    rst  $38                                      ; $7B41: $FF
    push hl                                       ; $7B42: $E5
    DB   $F4                                      ; $7B43: $F4
    jp   hl                                       ; $7B44: $E9


    add  sp, -$16                                 ; $7B45: $E8 $EA
    xor  $FF                                      ; $7B47: $EE $FF
    DB   $ED                                      ; $7B49: $ED
    xor  $EC                                      ; $7B4A: $EE $EC
    DB   $F4                                      ; $7B4C: $F4
    pop  af                                       ; $7B4D: $F1
    ldh  [rIE], a                                 ; $7B4E: $E0 $FF
    rst  $38                                      ; $7B50: $FF
    rst  $38                                      ; $7B51: $FF
    rst  $38                                      ; $7B52: $FF
    rst  $38                                      ; $7B53: $FF
    rst  $38                                      ; $7B54: $FF
    rst  $38                                      ; $7B55: $FF
    rst  $38                                      ; $7B56: $FF
    rst  $38                                      ; $7B57: $FF
    rst  $38                                      ; $7B58: $FF
    rst  $38                                      ; $7B59: $FF
    rst  $38                                      ; $7B5A: $FF
    rst  $38                                      ; $7B5B: $FF
    rst  $38                                      ; $7B5C: $FF
    rst  $38                                      ; $7B5D: $FF
    rst  $38                                      ; $7B5E: $FF
    rst  $38                                      ; $7B5F: $FF
    rst  $38                                      ; $7B60: $FF
    rst  $38                                      ; $7B61: $FF
    di                                            ; $7B62: $F3
    xor  $EC                                      ; $7B63: $EE $EC
    xor  $F8                                      ; $7B65: $EE $F8
    xor  $F2                                      ; $7B67: $EE $F2
    rst  $20                                      ; $7B69: $E7
    add  sp, -$01                                 ; $7B6A: $E8 $FF
    ld   hl, sp-$20                               ; $7B6C: $F8 $E0
    DB   $EC                                      ; $7B6E: $EC
    ldh  [$FFED], a                               ; $7B6F: $E0 $ED
    DB   $E4                                      ; $7B71: $E4
    rst  $38                                      ; $7B72: $FF
    rst  $38                                      ; $7B73: $FF
    rst  $38                                      ; $7B74: $FF
    rst  $38                                      ; $7B75: $FF
    rst  $38                                      ; $7B76: $FF
    rst  $38                                      ; $7B77: $FF
    rst  $38                                      ; $7B78: $FF
    rst  $38                                      ; $7B79: $FF
    rst  $38                                      ; $7B7A: $FF
    rst  $38                                      ; $7B7B: $FF
    rst  $38                                      ; $7B7C: $FF
    rst  $38                                      ; $7B7D: $FF
    rst  $38                                      ; $7B7E: $FF
    rst  $38                                      ; $7B7F: $FF
    rst  $38                                      ; $7B80: $FF
    rst  $38                                      ; $7B81: $FF
    ld   hl, sp-$20                               ; $7B82: $F8 $E0
    ldh  a, [c]                                   ; $7B84: $F2
    DB   $F4                                      ; $7B85: $F4
    xor  $FF                                      ; $7B86: $EE $FF
    add  sp, -$13                                 ; $7B88: $E8 $ED
    xor  $F4                                      ; $7B8A: $EE $F4
    DB   $E4                                      ; $7B8C: $E4
    rst  $38                                      ; $7B8D: $FF
    rst  $38                                      ; $7B8E: $FF
    rst  $38                                      ; $7B8F: $FF
    rst  $38                                      ; $7B90: $FF
    rst  $38                                      ; $7B91: $FF
    rst  $38                                      ; $7B92: $FF
    rst  $38                                      ; $7B93: $FF
    rst  $38                                      ; $7B94: $FF
    rst  $38                                      ; $7B95: $FF
    rst  $38                                      ; $7B96: $FF
    rst  $38                                      ; $7B97: $FF
    rst  $38                                      ; $7B98: $FF
    rst  $38                                      ; $7B99: $FF
    rst  $38                                      ; $7B9A: $FF
    rst  $38                                      ; $7B9B: $FF
    rst  $38                                      ; $7B9C: $FF
    rst  $38                                      ; $7B9D: $FF
    rst  $38                                      ; $7B9E: $FF
    rst  $38                                      ; $7B9F: $FF
    rst  $38                                      ; $7BA0: $FF
    rst  $38                                      ; $7BA1: $FF
    ldh  a, [c]                                   ; $7BA2: $F2
    rst  $20                                      ; $7BA3: $E7
    add  sp, -$13                                 ; $7BA4: $E8 $ED
    ld   hl, sp-$20                               ; $7BA6: $F8 $E0
    rst  $38                                      ; $7BA8: $FF
    ldh  a, [c]                                   ; $7BA9: $F2
    ldh  [$FFED], a                               ; $7BAA: $E0 $ED
    xor  $FF                                      ; $7BAC: $EE $FF
    rst  $38                                      ; $7BAE: $FF
    rst  $38                                      ; $7BAF: $FF
    rst  $38                                      ; $7BB0: $FF
    rst  $38                                      ; $7BB1: $FF
    rst  $38                                      ; $7BB2: $FF
    rst  $38                                      ; $7BB3: $FF
    rst  $38                                      ; $7BB4: $FF
    rst  $38                                      ; $7BB5: $FF
    rst  $38                                      ; $7BB6: $FF
    rst  $38                                      ; $7BB7: $FF
    rst  $38                                      ; $7BB8: $FF
    rst  $38                                      ; $7BB9: $FF
    rst  $38                                      ; $7BBA: $FF
    rst  $38                                      ; $7BBB: $FF
    rst  $38                                      ; $7BBC: $FF
    rst  $38                                      ; $7BBD: $FF
    rst  $38                                      ; $7BBE: $FF
    rst  $38                                      ; $7BBF: $FF
    rst  $38                                      ; $7BC0: $FF
    rst  $38                                      ; $7BC1: $FF
    DB   $ED                                      ; $7BC2: $ED
    xor  $F1                                      ; $7BC3: $EE $F1
    add  sp, -$08                                 ; $7BC5: $E8 $F8
    DB   $F4                                      ; $7BC7: $F4
    ld   [$FFE8], a                               ; $7BC8: $EA $E8 $FF
    ldh  a, [c]                                   ; $7BCB: $F2
    ldh  [$FFF3], a                               ; $7BCC: $E0 $F3
    xor  $FF                                      ; $7BCE: $EE $FF
    rst  $38                                      ; $7BD0: $FF
    rst  $38                                      ; $7BD1: $FF
    nop                                           ; $7BD2: $00
    ld   bc, $E0F3                                ; $7BD3: $01 $F3 $E0
    ld   [$E7E0], a                               ; $7BD6: $EA $E0 $E7
    add  sp, -$0F                                 ; $7BD9: $E8 $F1
    xor  $FF                                      ; $7BDB: $EE $FF
    rst  $20                                      ; $7BDD: $E7
    ldh  [$FFF1], a                               ; $7BDE: $E0 $F1
    ldh  [$FFE3], a                               ; $7BE0: $E0 $E3
    ldh  [rIE], a                                 ; $7BE2: $E0 $FF
    rst  $38                                      ; $7BE4: $FF
    rst  $38                                      ; $7BE5: $FF
    rst  $38                                      ; $7BE6: $FF
    rst  $38                                      ; $7BE7: $FF
    rst  $38                                      ; $7BE8: $FF
    rst  $38                                      ; $7BE9: $FF
    rst  $38                                      ; $7BEA: $FF
    rst  $38                                      ; $7BEB: $FF
    rst  $38                                      ; $7BEC: $FF
    rst  $38                                      ; $7BED: $FF
    rst  $38                                      ; $7BEE: $FF
    rst  $38                                      ; $7BEF: $FF
    rst  $38                                      ; $7BF0: $FF
    rst  $38                                      ; $7BF1: $FF
    rst  $38                                      ; $7BF2: $FF
    rst  $38                                      ; $7BF3: $FF
    DB   $EC                                      ; $7BF4: $EC
    ldh  [$FFF2], a                               ; $7BF5: $E0 $F2
    ldh  [$FFF1], a                               ; $7BF7: $E0 $F1
    DB   $F4                                      ; $7BF9: $F4
    rst  $38                                      ; $7BFA: $FF
    ld   hl, sp-$20                               ; $7BFB: $F8 $E0
    DB   $EC                                      ; $7BFD: $EC
    ldh  [$FFED], a                               ; $7BFE: $E0 $ED
    ldh  [$FFEA], a                               ; $7C00: $E0 $EA
    ldh  [rIE], a                                 ; $7C02: $E0 $FF
    rst  $38                                      ; $7C04: $FF
    rst  $38                                      ; $7C05: $FF
    rst  $38                                      ; $7C06: $FF
    rst  $38                                      ; $7C07: $FF
    rst  $38                                      ; $7C08: $FF
    rst  $38                                      ; $7C09: $FF
    rst  $38                                      ; $7C0A: $FF
    rst  $38                                      ; $7C0B: $FF
    rst  $38                                      ; $7C0C: $FF
    rst  $38                                      ; $7C0D: $FF
    rst  $38                                      ; $7C0E: $FF
    rst  $38                                      ; $7C0F: $FF
    rst  $38                                      ; $7C10: $FF
    rst  $38                                      ; $7C11: $FF
    rst  $38                                      ; $7C12: $FF
    rst  $38                                      ; $7C13: $FF
    ld   [$EDE4], a                               ; $7C14: $EA $E4 $ED
    di                                            ; $7C17: $F3
    ldh  [$FFF1], a                               ; $7C18: $E0 $F1
    xor  $FF                                      ; $7C1A: $EE $FF
    rst  $38                                      ; $7C1C: $FF
    rst  $38                                      ; $7C1D: $FF
    rst  $38                                      ; $7C1E: $FF
    rst  $38                                      ; $7C1F: $FF
    rst  $38                                      ; $7C20: $FF
    rst  $38                                      ; $7C21: $FF
    rst  $38                                      ; $7C22: $FF
    rst  $38                                      ; $7C23: $FF
    rst  $38                                      ; $7C24: $FF
    rst  $38                                      ; $7C25: $FF
    rst  $38                                      ; $7C26: $FF
    rst  $38                                      ; $7C27: $FF
    rst  $38                                      ; $7C28: $FF
    rst  $38                                      ; $7C29: $FF
    DB   $ED                                      ; $7C2A: $ED
    add  sp, -$0E                                 ; $7C2B: $E8 $F2
    rst  $20                                      ; $7C2D: $E7
    add  sp, -$14                                 ; $7C2E: $E8 $EC
    DB   $F4                                      ; $7C30: $F4
    pop  af                                       ; $7C31: $F1
    ldh  [rIE], a                                 ; $7C32: $E0 $FF
    rst  $38                                      ; $7C34: $FF
    rst  $38                                      ; $7C35: $FF
    rst  $38                                      ; $7C36: $FF
    rst  $38                                      ; $7C37: $FF
    rst  $38                                      ; $7C38: $FF
    rst  $38                                      ; $7C39: $FF
    rst  $38                                      ; $7C3A: $FF
    rst  $38                                      ; $7C3B: $FF
    rst  $38                                      ; $7C3C: $FF
    rst  $38                                      ; $7C3D: $FF
    rst  $38                                      ; $7C3E: $FF
    rst  $38                                      ; $7C3F: $FF
    rst  $38                                      ; $7C40: $FF
    rst  $38                                      ; $7C41: $FF
    rst  $38                                      ; $7C42: $FF
    rst  $38                                      ; $7C43: $FF
    ld   [$ECE8], a                               ; $7C44: $EA $E8 $EC
    add  sp, -$16                                 ; $7C47: $E8 $EA
    xor  $FF                                      ; $7C49: $EE $FF
    DB   $ED                                      ; $7C4B: $ED
    ldh  [$FFEA], a                               ; $7C4C: $E0 $EA
    ldh  [$FFEC], a                               ; $7C4E: $E0 $EC
    add  sp, -$1E                                 ; $7C50: $E8 $E2
    rst  $20                                      ; $7C52: $E7
    add  sp, -$01                                 ; $7C53: $E8 $FF
    rst  $38                                      ; $7C55: $FF
    rst  $38                                      ; $7C56: $FF
    rst  $38                                      ; $7C57: $FF
    rst  $38                                      ; $7C58: $FF
    rst  $38                                      ; $7C59: $FF
    rst  $38                                      ; $7C5A: $FF
    rst  $38                                      ; $7C5B: $FF
    rst  $38                                      ; $7C5C: $FF
    rst  $38                                      ; $7C5D: $FF
    rst  $38                                      ; $7C5E: $FF
    rst  $38                                      ; $7C5F: $FF
    rst  $38                                      ; $7C60: $FF
    rst  $38                                      ; $7C61: $FF
    rst  $38                                      ; $7C62: $FF
    rst  $38                                      ; $7C63: $FF
    di                                            ; $7C64: $F3
    ldh  [$FFEA], a                               ; $7C65: $E0 $EA
    ldh  [$FFED], a                               ; $7C67: $E0 $ED
    xor  $E1                                      ; $7C69: $EE $E1
    DB   $F4                                      ; $7C6B: $F4
    rst  $38                                      ; $7C6C: $FF
    xor  $E7                                      ; $7C6D: $EE $E7
    ldh  [$FFF2], a                               ; $7C6F: $E0 $F2
    rst  $20                                      ; $7C71: $E7
    add  sp, -$01                                 ; $7C72: $E8 $FF
    nop                                           ; $7C74: $00
    ld   [bc], a                                  ; $7C75: $02
    rst  $38                                      ; $7C76: $FF
    and  b                                        ; $7C77: $A0
    and  c                                        ; $7C78: $A1
    and  d                                        ; $7C79: $A2
    and  e                                        ; $7C7A: $A3
    and  h                                        ; $7C7B: $A4
    and  l                                        ; $7C7C: $A5
    and  [hl]                                     ; $7C7D: $A6
    and  a                                        ; $7C7E: $A7
    xor  b                                        ; $7C7F: $A8
    xor  c                                        ; $7C80: $A9
    xor  d                                        ; $7C81: $AA
    xor  e                                        ; $7C82: $AB
    xor  h                                        ; $7C83: $AC
    xor  l                                        ; $7C84: $AD
    xor  [hl]                                     ; $7C85: $AE
    rst  $38                                      ; $7C86: $FF
    or   b                                        ; $7C87: $B0
    or   c                                        ; $7C88: $B1
    or   d                                        ; $7C89: $B2
    or   e                                        ; $7C8A: $B3
    or   h                                        ; $7C8B: $B4
    or   l                                        ; $7C8C: $B5
    or   [hl]                                     ; $7C8D: $B6
    or   a                                        ; $7C8E: $B7
    cp   b                                        ; $7C8F: $B8
    cp   c                                        ; $7C90: $B9
    cp   d                                        ; $7C91: $BA
    cp   e                                        ; $7C92: $BB
    cp   h                                        ; $7C93: $BC
    cp   l                                        ; $7C94: $BD
    cp   [hl]                                     ; $7C95: $BE
    rst  $38                                      ; $7C96: $FF
    ldh  a, [c]                                   ; $7C97: $F2
    DB   $F4                                      ; $7C98: $F4
    rst  $28                                      ; $7C99: $EF
    DB   $E4                                      ; $7C9A: $E4
    pop  af                                       ; $7C9B: $F1
    rst  $38                                      ; $7C9C: $FF
    DB   $EC                                      ; $7C9D: $EC
    ldh  [$FFF1], a                               ; $7C9E: $E0 $F1
    add  sp, -$12                                 ; $7CA0: $E8 $EE
    rst  $38                                      ; $7CA2: $FF
    rst  $38                                      ; $7CA3: $FF
    rst  $38                                      ; $7CA4: $FF
    rst  $38                                      ; $7CA5: $FF
    rst  $38                                      ; $7CA6: $FF
    rst  $38                                      ; $7CA7: $FF
    rst  $38                                      ; $7CA8: $FF
    rst  $38                                      ; $7CA9: $FF
    rst  $38                                      ; $7CAA: $FF
    rst  $38                                      ; $7CAB: $FF
    rst  $38                                      ; $7CAC: $FF
    rst  $38                                      ; $7CAD: $FF
    rst  $38                                      ; $7CAE: $FF
    rst  $38                                      ; $7CAF: $FF
    ldh  [c], a                                   ; $7CB0: $E2
    DB   $EB                                      ; $7CB1: $EB
    DB   $F4                                      ; $7CB2: $F4
    pop  hl                                       ; $7CB3: $E1
    rst  $38                                      ; $7CB4: $FF
    rst  $38                                      ; $7CB5: $FF
    rst  $38                                      ; $7CB6: $FF
    rst  $38                                      ; $7CB7: $FF
    rst  $38                                      ; $7CB8: $FF
    rst  $38                                      ; $7CB9: $FF
    rst  $38                                      ; $7CBA: $FF
    rst  $38                                      ; $7CBB: $FF

Call_01E_7CBC:
    rst  $38                                      ; $7CBC: $FF
    rst  $38                                      ; $7CBD: $FF
    rst  $38                                      ; $7CBE: $FF
    rst  $38                                      ; $7CBF: $FF
    rst  $38                                      ; $7CC0: $FF
    rst  $38                                      ; $7CC1: $FF
    rst  $38                                      ; $7CC2: $FF
    rst  $38                                      ; $7CC3: $FF
    rst  $38                                      ; $7CC4: $FF
    rst  $38                                      ; $7CC5: $FF
    nop                                           ; $7CC6: $00
    ld   bc, $FFFF                                ; $7CC7: $01 $FF $FF
    rst  $38                                      ; $7CCA: $FF
    rst  $38                                      ; $7CCB: $FF
    rst  $38                                      ; $7CCC: $FF
    rst  $38                                      ; $7CCD: $FF
    rst  $38                                      ; $7CCE: $FF
    rst  $38                                      ; $7CCF: $FF
    rst  $38                                      ; $7CD0: $FF
    rst  $38                                      ; $7CD1: $FF
    rst  $38                                      ; $7CD2: $FF
    rst  $38                                      ; $7CD3: $FF
    rst  $38                                      ; $7CD4: $FF
    rst  $38                                      ; $7CD5: $FF
    rst  $38                                      ; $7CD6: $FF
    rst  $38                                      ; $7CD7: $FF
    rst  $38                                      ; $7CD8: $FF
    ld   a, [$FAFA]                               ; $7CD9: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7CDC: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7CDF: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7CE2: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7CE5: $FA $FA $FA
    rst  $38                                      ; $7CE8: $FF
    rst  $38                                      ; $7CE9: $FF
    rst  $38                                      ; $7CEA: $FF
    sub  e                                        ; $7CEB: $93
    sub  c                                        ; $7CEC: $91
    add  b                                        ; $7CED: $80
    adc  l                                        ; $7CEE: $8D
    sub  d                                        ; $7CEF: $92
    adc  e                                        ; $7CF0: $8B
    add  b                                        ; $7CF1: $80
    sub  e                                        ; $7CF2: $93
    adc  [hl]                                     ; $7CF3: $8E
    sub  c                                        ; $7CF4: $91
    sub  d                                        ; $7CF5: $92
    rst  $38                                      ; $7CF6: $FF
    rst  $38                                      ; $7CF7: $FF
    rst  $38                                      ; $7CF8: $FF
    ei                                            ; $7CF9: $FB
    ei                                            ; $7CFA: $FB
    ei                                            ; $7CFB: $FB
    ei                                            ; $7CFC: $FB
    ei                                            ; $7CFD: $FB
    ei                                            ; $7CFE: $FB
    ei                                            ; $7CFF: $FB
    ei                                            ; $7D00: $FB
    ei                                            ; $7D01: $FB
    ei                                            ; $7D02: $FB
    ei                                            ; $7D03: $FB
    ei                                            ; $7D04: $FB
    ei                                            ; $7D05: $FB
    ei                                            ; $7D06: $FB
    ei                                            ; $7D07: $FB
    nop                                           ; $7D08: $00
    ld   [bc], a                                  ; $7D09: $02
    rst  $38                                      ; $7D0A: $FF
    ret  nz                                       ; $7D0B: $C0

    pop  bc                                       ; $7D0C: $C1
    jp   nz, $C4C3                                ; $7D0D: $C2 $C3 $C4

    push bc                                       ; $7D10: $C5
    add  $C7                                      ; $7D11: $C6 $C7
    ret  z                                        ; $7D13: $C8

    ret                                           ; $7D14: $C9


    jp   z, $CCCB                                 ; $7D15: $CA $CB $CC

    call $FFCE                                    ; $7D18: $CD $CE $FF
    ret  nc                                       ; $7D1B: $D0

    pop  de                                       ; $7D1C: $D1
    jp   nc, $D4D3                                ; $7D1D: $D2 $D3 $D4

    push de                                       ; $7D20: $D5
    sub  $D7                                      ; $7D21: $D6 $D7
    ret  c                                        ; $7D23: $D8

    reti                                          ; $7D24: $D9


    jp   c, $DCDB                                 ; $7D25: $DA $DB $DC

    DB   $DD                                      ; $7D28: $DD
    sbc  $FF                                      ; $7D29: $DE $FF
    rst  $28                                      ; $7D2B: $EF
    rst  $20                                      ; $7D2C: $E7
    add  sp, -$15                                 ; $7D2D: $E8 $EB
    rst  $38                                      ; $7D2F: $FF
    ldh  a, [c]                                   ; $7D30: $F2
    ldh  [$FFED], a                               ; $7D31: $E0 $ED
    DB   $E3                                      ; $7D33: $E3
    rst  $20                                      ; $7D34: $E7
    xor  $EF                                      ; $7D35: $EE $EF
    rst  $38                                      ; $7D37: $FF
    rst  $38                                      ; $7D38: $FF
    rst  $38                                      ; $7D39: $FF
    rst  $38                                      ; $7D3A: $FF
    rst  $38                                      ; $7D3B: $FF
    rst  $38                                      ; $7D3C: $FF
    rst  $38                                      ; $7D3D: $FF
    rst  $38                                      ; $7D3E: $FF
    rst  $38                                      ; $7D3F: $FF
    rst  $38                                      ; $7D40: $FF
    rst  $38                                      ; $7D41: $FF
    rst  $38                                      ; $7D42: $FF
    rst  $38                                      ; $7D43: $FF
    rst  $38                                      ; $7D44: $FF
    rst  $38                                      ; $7D45: $FF
    rst  $38                                      ; $7D46: $FF
    rst  $38                                      ; $7D47: $FF
    rst  $38                                      ; $7D48: $FF
    rst  $38                                      ; $7D49: $FF
    nop                                           ; $7D4A: $00
    ld   [bc], a                                  ; $7D4B: $02
    rst  $38                                      ; $7D4C: $FF
    and  b                                        ; $7D4D: $A0
    and  c                                        ; $7D4E: $A1
    and  d                                        ; $7D4F: $A2
    and  e                                        ; $7D50: $A3
    and  h                                        ; $7D51: $A4
    and  l                                        ; $7D52: $A5
    and  [hl]                                     ; $7D53: $A6
    and  a                                        ; $7D54: $A7
    xor  b                                        ; $7D55: $A8
    xor  c                                        ; $7D56: $A9
    xor  d                                        ; $7D57: $AA
    xor  e                                        ; $7D58: $AB
    xor  h                                        ; $7D59: $AC
    xor  l                                        ; $7D5A: $AD
    xor  [hl]                                     ; $7D5B: $AE
    rst  $38                                      ; $7D5C: $FF
    or   b                                        ; $7D5D: $B0
    or   c                                        ; $7D5E: $B1
    or   d                                        ; $7D5F: $B2
    or   e                                        ; $7D60: $B3
    or   h                                        ; $7D61: $B4
    or   l                                        ; $7D62: $B5
    or   [hl]                                     ; $7D63: $B6
    or   a                                        ; $7D64: $B7
    cp   b                                        ; $7D65: $B8
    cp   c                                        ; $7D66: $B9
    cp   d                                        ; $7D67: $BA
    cp   e                                        ; $7D68: $BB
    cp   h                                        ; $7D69: $BC
    cp   l                                        ; $7D6A: $BD
    cp   [hl]                                     ; $7D6B: $BE
    rst  $38                                      ; $7D6C: $FF
    ld   [$F8E0], a                               ; $7D6D: $EA $E0 $F8
    xor  $EC                                      ; $7D70: $EE $EC
    add  sp, -$01                                 ; $7D72: $E8 $FF
    rst  $38                                      ; $7D74: $FF
    rst  $38                                      ; $7D75: $FF
    rst  $38                                      ; $7D76: $FF
    rst  $38                                      ; $7D77: $FF
    rst  $38                                      ; $7D78: $FF
    rst  $38                                      ; $7D79: $FF
    rst  $38                                      ; $7D7A: $FF
    rst  $38                                      ; $7D7B: $FF
    rst  $38                                      ; $7D7C: $FF
    rst  $38                                      ; $7D7D: $FF
    rst  $38                                      ; $7D7E: $FF
    rst  $38                                      ; $7D7F: $FF
    rst  $38                                      ; $7D80: $FF
    DB   $EC                                      ; $7D81: $EC
    ldh  [c], a                                   ; $7D82: $E2
    DB   $E3                                      ; $7D83: $E3
    xor  $ED                                      ; $7D84: $EE $ED
    ldh  [$FFEB], a                               ; $7D86: $E0 $EB
    DB   $E3                                      ; $7D88: $E3
    rst  $38                                      ; $7D89: $FF
    rst  $38                                      ; $7D8A: $FF
    rst  $38                                      ; $7D8B: $FF
    rst  $38                                      ; $7D8C: $FF
    rst  $38                                      ; $7D8D: $FF
    rst  $38                                      ; $7D8E: $FF
    rst  $38                                      ; $7D8F: $FF
    rst  $38                                      ; $7D90: $FF
    rst  $38                                      ; $7D91: $FF
    rst  $38                                      ; $7D92: $FF
    rst  $38                                      ; $7D93: $FF
    rst  $38                                      ; $7D94: $FF
    rst  $38                                      ; $7D95: $FF
    rst  $38                                      ; $7D96: $FF
    rst  $38                                      ; $7D97: $FF
    rst  $38                                      ; $7D98: $FF
    rst  $38                                      ; $7D99: $FF
    rst  $38                                      ; $7D9A: $FF
    rst  $38                                      ; $7D9B: $FF
    rst  $38                                      ; $7D9C: $FF
    rst  $38                                      ; $7D9D: $FF
    rst  $38                                      ; $7D9E: $FF
    rst  $38                                      ; $7D9F: $FF
    rst  $38                                      ; $7DA0: $FF
    rst  $38                                      ; $7DA1: $FF
    rst  $38                                      ; $7DA2: $FF
    rst  $38                                      ; $7DA3: $FF
    rst  $38                                      ; $7DA4: $FF
    rst  $38                                      ; $7DA5: $FF
    rst  $38                                      ; $7DA6: $FF
    rst  $38                                      ; $7DA7: $FF
    rst  $38                                      ; $7DA8: $FF
    rst  $38                                      ; $7DA9: $FF
    rst  $38                                      ; $7DAA: $FF
    rst  $38                                      ; $7DAB: $FF
    nop                                           ; $7DAC: $00
    ld   [bc], a                                  ; $7DAD: $02
    rst  $38                                      ; $7DAE: $FF
    ld   a, [$FAFA]                               ; $7DAF: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7DB2: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7DB5: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7DB8: $FA $FA $FA
    rst  $38                                      ; $7DBB: $FF
    rst  $38                                      ; $7DBC: $FF
    rst  $38                                      ; $7DBD: $FF
    rst  $38                                      ; $7DBE: $FF
    rst  $38                                      ; $7DBF: $FF
    rst  $38                                      ; $7DC0: $FF
    add  e                                        ; $7DC1: $83
    adc  b                                        ; $7DC2: $88
    sub  c                                        ; $7DC3: $91
    add  h                                        ; $7DC4: $84
    add  d                                        ; $7DC5: $82
    sub  e                                        ; $7DC6: $93
    adc  [hl]                                     ; $7DC7: $8E
    sub  c                                        ; $7DC8: $91
    rst  $38                                      ; $7DC9: $FF
    rst  $38                                      ; $7DCA: $FF
    rst  $38                                      ; $7DCB: $FF
    rst  $38                                      ; $7DCC: $FF
    rst  $38                                      ; $7DCD: $FF
    rst  $38                                      ; $7DCE: $FF
    ei                                            ; $7DCF: $FB
    ei                                            ; $7DD0: $FB
    ei                                            ; $7DD1: $FB
    ei                                            ; $7DD2: $FB
    ei                                            ; $7DD3: $FB
    ei                                            ; $7DD4: $FB
    ei                                            ; $7DD5: $FB
    ei                                            ; $7DD6: $FB
    ei                                            ; $7DD7: $FB
    ei                                            ; $7DD8: $FB
    ei                                            ; $7DD9: $FB
    ei                                            ; $7DDA: $FB
    rst  $38                                      ; $7DDB: $FF
    rst  $38                                      ; $7DDC: $FF
    rst  $38                                      ; $7DDD: $FF
    rst  $38                                      ; $7DDE: $FF
    rst  $38                                      ; $7DDF: $FF
    rst  $38                                      ; $7DE0: $FF
    rst  $38                                      ; $7DE1: $FF
    rst  $38                                      ; $7DE2: $FF
    rst  $38                                      ; $7DE3: $FF
    rst  $38                                      ; $7DE4: $FF
    rst  $38                                      ; $7DE5: $FF
    rst  $38                                      ; $7DE6: $FF
    rst  $38                                      ; $7DE7: $FF
    rst  $38                                      ; $7DE8: $FF
    rst  $38                                      ; $7DE9: $FF
    rst  $38                                      ; $7DEA: $FF
    rst  $38                                      ; $7DEB: $FF
    rst  $38                                      ; $7DEC: $FF
    rst  $38                                      ; $7DED: $FF
    rst  $38                                      ; $7DEE: $FF
    rst  $38                                      ; $7DEF: $FF
    ret  nz                                       ; $7DF0: $C0

    pop  bc                                       ; $7DF1: $C1
    jp   nz, $C4C3                                ; $7DF2: $C2 $C3 $C4

    push bc                                       ; $7DF5: $C5
    add  $C7                                      ; $7DF6: $C6 $C7
    ret  z                                        ; $7DF8: $C8

    ret                                           ; $7DF9: $C9


    jp   z, $CCCB                                 ; $7DFA: $CA $CB $CC

    call $FFFF                                    ; $7DFD: $CD $FF $FF
    ret  nc                                       ; $7E00: $D0

    pop  de                                       ; $7E01: $D1
    jp   nc, $D4D3                                ; $7E02: $D2 $D3 $D4

    push de                                       ; $7E05: $D5
    sub  $D7                                      ; $7E06: $D6 $D7
    ret  c                                        ; $7E08: $D8

    reti                                          ; $7E09: $D9


    jp   c, $DCDB                                 ; $7E0A: $DA $DB $DC

    DB   $DD                                      ; $7E0D: $DD
    rst  $38                                      ; $7E0E: $FF
    rst  $20                                      ; $7E0F: $E7
    add  sp, -$0D                                 ; $7E10: $E8 $F3
    xor  $F2                                      ; $7E12: $EE $F2
    rst  $20                                      ; $7E14: $E7
    add  sp, -$01                                 ; $7E15: $E8 $FF
    rst  $38                                      ; $7E17: $FF
    rst  $38                                      ; $7E18: $FF
    rst  $38                                      ; $7E19: $FF
    rst  $38                                      ; $7E1A: $FF
    rst  $38                                      ; $7E1B: $FF
    rst  $38                                      ; $7E1C: $FF
    rst  $38                                      ; $7E1D: $FF
    rst  $38                                      ; $7E1E: $FF
    rst  $38                                      ; $7E1F: $FF
    rst  $38                                      ; $7E20: $FF
    rst  $38                                      ; $7E21: $FF
    rst  $38                                      ; $7E22: $FF
    ld   hl, sp-$20                               ; $7E23: $F8 $E0
    DB   $EC                                      ; $7E25: $EC
    ldh  [$FFE6], a                               ; $7E26: $E0 $E6
    ldh  [$FFEC], a                               ; $7E28: $E0 $EC
    add  sp, -$01                                 ; $7E2A: $E8 $FF
    rst  $38                                      ; $7E2C: $FF
    rst  $38                                      ; $7E2D: $FF
    nop                                           ; $7E2E: $00
    ld   [bc], a                                  ; $7E2F: $02
    rst  $38                                      ; $7E30: $FF
    ld   a, [$FAFA]                               ; $7E31: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7E34: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7E37: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7E3A: $FA $FA $FA
    rst  $38                                      ; $7E3D: $FF
    rst  $38                                      ; $7E3E: $FF
    rst  $38                                      ; $7E3F: $FF
    rst  $38                                      ; $7E40: $FF
    rst  $38                                      ; $7E41: $FF
    rst  $38                                      ; $7E42: $FF
    adc  a                                        ; $7E43: $8F
    sub  c                                        ; $7E44: $91
    adc  [hl]                                     ; $7E45: $8E
    add  e                                        ; $7E46: $83
    sub  h                                        ; $7E47: $94
    add  d                                        ; $7E48: $82
    add  h                                        ; $7E49: $84
    sub  c                                        ; $7E4A: $91
    rst  $38                                      ; $7E4B: $FF
    rst  $38                                      ; $7E4C: $FF
    rst  $38                                      ; $7E4D: $FF
    rst  $38                                      ; $7E4E: $FF
    rst  $38                                      ; $7E4F: $FF
    rst  $38                                      ; $7E50: $FF
    ei                                            ; $7E51: $FB
    ei                                            ; $7E52: $FB
    ei                                            ; $7E53: $FB
    ei                                            ; $7E54: $FB
    ei                                            ; $7E55: $FB
    ei                                            ; $7E56: $FB
    ei                                            ; $7E57: $FB
    ei                                            ; $7E58: $FB
    ei                                            ; $7E59: $FB
    ei                                            ; $7E5A: $FB
    ei                                            ; $7E5B: $FB
    ei                                            ; $7E5C: $FB
    rst  $38                                      ; $7E5D: $FF
    rst  $38                                      ; $7E5E: $FF
    rst  $38                                      ; $7E5F: $FF
    rst  $38                                      ; $7E60: $FF
    rst  $38                                      ; $7E61: $FF
    rst  $38                                      ; $7E62: $FF
    rst  $38                                      ; $7E63: $FF
    rst  $38                                      ; $7E64: $FF
    rst  $38                                      ; $7E65: $FF
    rst  $38                                      ; $7E66: $FF
    rst  $38                                      ; $7E67: $FF
    rst  $38                                      ; $7E68: $FF
    rst  $38                                      ; $7E69: $FF
    rst  $38                                      ; $7E6A: $FF
    rst  $38                                      ; $7E6B: $FF
    rst  $38                                      ; $7E6C: $FF
    rst  $38                                      ; $7E6D: $FF
    rst  $38                                      ; $7E6E: $FF
    rst  $38                                      ; $7E6F: $FF
    rst  $38                                      ; $7E70: $FF
    rst  $38                                      ; $7E71: $FF
    and  b                                        ; $7E72: $A0
    and  c                                        ; $7E73: $A1
    and  d                                        ; $7E74: $A2
    and  e                                        ; $7E75: $A3
    and  h                                        ; $7E76: $A4
    and  l                                        ; $7E77: $A5
    and  [hl]                                     ; $7E78: $A6
    and  a                                        ; $7E79: $A7
    xor  b                                        ; $7E7A: $A8
    xor  c                                        ; $7E7B: $A9
    xor  d                                        ; $7E7C: $AA
    xor  e                                        ; $7E7D: $AB
    xor  h                                        ; $7E7E: $AC
    xor  l                                        ; $7E7F: $AD
    rst  $38                                      ; $7E80: $FF
    rst  $38                                      ; $7E81: $FF
    or   b                                        ; $7E82: $B0
    or   c                                        ; $7E83: $B1
    or   d                                        ; $7E84: $B2
    or   e                                        ; $7E85: $B3
    or   h                                        ; $7E86: $B4
    or   l                                        ; $7E87: $B5
    or   [hl]                                     ; $7E88: $B6
    or   a                                        ; $7E89: $B7
    cp   b                                        ; $7E8A: $B8
    cp   c                                        ; $7E8B: $B9
    cp   d                                        ; $7E8C: $BA
    cp   e                                        ; $7E8D: $BB
    cp   h                                        ; $7E8E: $BC
    cp   l                                        ; $7E8F: $BD
    rst  $38                                      ; $7E90: $FF
    and  $F4                                      ; $7E91: $E6 $F4
    DB   $EC                                      ; $7E93: $EC
    rst  $28                                      ; $7E94: $EF
    DB   $E4                                      ; $7E95: $E4
    add  sp, -$01                                 ; $7E96: $E8 $FF
    ld   hl, sp-$12                               ; $7E98: $F8 $EE
    ld   [$E8EE], a                               ; $7E9A: $EA $EE $E8
    rst  $38                                      ; $7E9D: $FF
    rst  $38                                      ; $7E9E: $FF
    rst  $38                                      ; $7E9F: $FF
    nop                                           ; $7EA0: $00
    ld   bc, $FAFA                                ; $7EA1: $01 $FA $FA
    ld   a, [$FAFA]                               ; $7EA4: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7EA7: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7EAA: $FA $FA $FA
    ld   a, [$FAFA]                               ; $7EAD: $FA $FA $FA
    ld   a, [$FFFF]                               ; $7EB0: $FA $FF $FF
    sub  e                                        ; $7EB3: $93
    add  h                                        ; $7EB4: $84
    sub  e                                        ; $7EB5: $93
    sub  c                                        ; $7EB6: $91
    adc  b                                        ; $7EB7: $88
    sub  d                                        ; $7EB8: $92
    rst  $38                                      ; $7EB9: $FF
    add  b                                        ; $7EBA: $80
    sub  e                                        ; $7EBB: $93
    sub  e                                        ; $7EBC: $93
    add  b                                        ; $7EBD: $80
    add  d                                        ; $7EBE: $82
    adc  d                                        ; $7EBF: $8A
    rst  $38                                      ; $7EC0: $FF
    rst  $38                                      ; $7EC1: $FF
    rst  $38                                      ; $7EC2: $FF
    rst  $38                                      ; $7EC3: $FF
    adc  b                                        ; $7EC4: $88
    adc  l                                        ; $7EC5: $8D
    sub  d                                        ; $7EC6: $92
    adc  a                                        ; $7EC7: $8F
    adc  b                                        ; $7EC8: $88
    sub  c                                        ; $7EC9: $91
    add  h                                        ; $7ECA: $84
    add  e                                        ; $7ECB: $83
    rst  $38                                      ; $7ECC: $FF
    add  c                                        ; $7ECD: $81
    sbc  b                                        ; $7ECE: $98
    rst  $38                                      ; $7ECF: $FF
    rst  $38                                      ; $7ED0: $FF
    rst  $38                                      ; $7ED1: $FF
    adc  [hl]                                     ; $7ED2: $8E
    sub  c                                        ; $7ED3: $91
    adc  b                                        ; $7ED4: $88
    add  [hl]                                     ; $7ED5: $86
    adc  b                                        ; $7ED6: $88
    adc  l                                        ; $7ED7: $8D
    add  b                                        ; $7ED8: $80
    adc  e                                        ; $7ED9: $8B
    rst  $38                                      ; $7EDA: $FF
    sub  e                                        ; $7EDB: $93
    add  h                                        ; $7EDC: $84
    sub  e                                        ; $7EDD: $93
    sub  c                                        ; $7EDE: $91
    adc  b                                        ; $7EDF: $88
    sub  d                                        ; $7EE0: $92
    rst  $38                                      ; $7EE1: $FF
    ei                                            ; $7EE2: $FB
    ei                                            ; $7EE3: $FB
    ei                                            ; $7EE4: $FB
    ei                                            ; $7EE5: $FB
    ei                                            ; $7EE6: $FB
    ei                                            ; $7EE7: $FB
    ei                                            ; $7EE8: $FB
    ei                                            ; $7EE9: $FB
    ei                                            ; $7EEA: $FB
    ei                                            ; $7EEB: $FB
    ei                                            ; $7EEC: $FB
    ei                                            ; $7EED: $FB
    ei                                            ; $7EEE: $FB
    ei                                            ; $7EEF: $FB
    ei                                            ; $7EF0: $FB
    rst  $38                                      ; $7EF1: $FF
    nop                                           ; $7EF2: $00
    ld   [bc], a                                  ; $7EF3: $02
    rst  $38                                      ; $7EF4: $FF
    rst  $38                                      ; $7EF5: $FF
    rst  $38                                      ; $7EF6: $FF
    rst  $38                                      ; $7EF7: $FF
    rst  $38                                      ; $7EF8: $FF
    rst  $38                                      ; $7EF9: $FF
    rst  $38                                      ; $7EFA: $FF
    rst  $38                                      ; $7EFB: $FF
    rst  $38                                      ; $7EFC: $FF
    rst  $38                                      ; $7EFD: $FF
    rst  $38                                      ; $7EFE: $FF
    rst  $38                                      ; $7EFF: $FF
    rst  $38                                      ; $7F00: $FF
    rst  $38                                      ; $7F01: $FF
    rst  $38                                      ; $7F02: $FF
    rst  $38                                      ; $7F03: $FF
    rst  $38                                      ; $7F04: $FF
    rst  $38                                      ; $7F05: $FF
    rst  $38                                      ; $7F06: $FF
    rst  $38                                      ; $7F07: $FF
    rst  $38                                      ; $7F08: $FF
    rst  $38                                      ; $7F09: $FF
    rst  $38                                      ; $7F0A: $FF
    rst  $38                                      ; $7F0B: $FF
    rst  $38                                      ; $7F0C: $FF
    rst  $38                                      ; $7F0D: $FF
    rst  $38                                      ; $7F0E: $FF
    rst  $38                                      ; $7F0F: $FF
    rst  $38                                      ; $7F10: $FF
    rst  $38                                      ; $7F11: $FF
    rst  $38                                      ; $7F12: $FF
    rst  $38                                      ; $7F13: $FF
    rst  $38                                      ; $7F14: $FF
    rst  $38                                      ; $7F15: $FF
    rst  $38                                      ; $7F16: $FF
    rst  $38                                      ; $7F17: $FF
    rst  $38                                      ; $7F18: $FF
    rst  $38                                      ; $7F19: $FF
    rst  $38                                      ; $7F1A: $FF
    rst  $38                                      ; $7F1B: $FF
    rst  $38                                      ; $7F1C: $FF
    rst  $38                                      ; $7F1D: $FF
    rst  $38                                      ; $7F1E: $FF
    rst  $38                                      ; $7F1F: $FF
    rst  $38                                      ; $7F20: $FF
    rst  $38                                      ; $7F21: $FF
    rst  $38                                      ; $7F22: $FF
    rst  $38                                      ; $7F23: $FF
    rst  $38                                      ; $7F24: $FF
    rst  $38                                      ; $7F25: $FF
    rst  $38                                      ; $7F26: $FF
    rst  $38                                      ; $7F27: $FF
    rst  $38                                      ; $7F28: $FF
    rst  $38                                      ; $7F29: $FF
    rst  $38                                      ; $7F2A: $FF
    rst  $38                                      ; $7F2B: $FF
    rst  $38                                      ; $7F2C: $FF
    rst  $38                                      ; $7F2D: $FF
    rst  $38                                      ; $7F2E: $FF
    rst  $38                                      ; $7F2F: $FF
    rst  $38                                      ; $7F30: $FF
    rst  $38                                      ; $7F31: $FF
    rst  $38                                      ; $7F32: $FF
    rst  $38                                      ; $7F33: $FF
    rst  $38                                      ; $7F34: $FF
    rst  $38                                      ; $7F35: $FF
    rst  $38                                      ; $7F36: $FF
    rst  $38                                      ; $7F37: $FF
    rst  $38                                      ; $7F38: $FF
    rst  $38                                      ; $7F39: $FF
    rst  $38                                      ; $7F3A: $FF
    rst  $38                                      ; $7F3B: $FF
    rst  $38                                      ; $7F3C: $FF
    rst  $38                                      ; $7F3D: $FF
    rst  $38                                      ; $7F3E: $FF
    rst  $38                                      ; $7F3F: $FF
    rst  $38                                      ; $7F40: $FF
    rst  $38                                      ; $7F41: $FF
    rst  $38                                      ; $7F42: $FF
    rst  $38                                      ; $7F43: $FF
    rst  $38                                      ; $7F44: $FF
    rst  $38                                      ; $7F45: $FF
    ret  nz                                       ; $7F46: $C0

    pop  bc                                       ; $7F47: $C1
    jp   nz, $C4C3                                ; $7F48: $C2 $C3 $C4

    push bc                                       ; $7F4B: $C5
    add  $97                                      ; $7F4C: $C6 $97
    ret  z                                        ; $7F4E: $C8

    ret                                           ; $7F4F: $C9


    jp   z, $CCCB                                 ; $7F50: $CA $CB $CC

    call $FFFF                                    ; $7F53: $CD $FF $FF
    ret  nc                                       ; $7F56: $D0

    pop  de                                       ; $7F57: $D1
    jp   nc, $D4D3                                ; $7F58: $D2 $D3 $D4

    push de                                       ; $7F5B: $D5
    sub  $97                                      ; $7F5C: $D6 $97
    rst  $30                                      ; $7F5E: $F7
    reti                                          ; $7F5F: $D9


    jp   c, $DCDB                                 ; $7F60: $DA $DB $DC

    DB   $DD                                      ; $7F63: $DD
    rst  $38                                      ; $7F64: $FF
    rst  $38                                      ; $7F65: $FF
    rst  $38                                      ; $7F66: $FF
    rst  $38                                      ; $7F67: $FF
    rst  $38                                      ; $7F68: $FF
    sbc  d                                        ; $7F69: $9A
    sbc  e                                        ; $7F6A: $9B
    sbc  h                                        ; $7F6B: $9C
    sbc  l                                        ; $7F6C: $9D
    sbc  [hl]                                     ; $7F6D: $9E
    sbc  a                                        ; $7F6E: $9F
    DB   $FC                                      ; $7F6F: $FC
    DB   $FD                                      ; $7F70: $FD
    cp   $90                                      ; $7F71: $FE $90
    ldh  a, [rP1]                                 ; $7F73: $F0 $00
    ld   bc, $FFFF                                ; $7F75: $01 $FF $FF
    rst  $38                                      ; $7F78: $FF
    rst  $38                                      ; $7F79: $FF
    rst  $38                                      ; $7F7A: $FF
    rst  $38                                      ; $7F7B: $FF
    rst  $38                                      ; $7F7C: $FF
    rst  $38                                      ; $7F7D: $FF
    rst  $38                                      ; $7F7E: $FF
    rst  $38                                      ; $7F7F: $FF
    rst  $38                                      ; $7F80: $FF
    rst  $38                                      ; $7F81: $FF
    rst  $38                                      ; $7F82: $FF
    rst  $38                                      ; $7F83: $FF
    rst  $38                                      ; $7F84: $FF
    rst  $38                                      ; $7F85: $FF
    nop                                           ; $7F86: $00
    inc  bc                                       ; $7F87: $03

; $78 bytes of free space start at $7F88.
; The first 16 are kept as $FF in case the data above ends with a $FF terminator.
    ds   16, $FF

