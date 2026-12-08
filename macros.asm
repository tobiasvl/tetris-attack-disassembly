; Placement checks for assets loaded through the game's bank-dispatch tables.
; These loaders jump through a table indexed by the asset's bank number, so
; an asset moved to a bank without a table entry would crash the game.

; \1 = asset label, loaded via FarDecompressPlanarRLE or FarDecompressRLE
MACRO assert_far_rle_bank
    ; (the hack build dispatches to any bank)
    ASSERT DEF(HACK) || BANK(\1) == $04 || BANK(\1) == $05 || BANK(\1) == $06 || BANK(\1) == $0B || BANK(\1) == $0C || BANK(\1) == $0D, \
        "\1 must be in bank 4, 5, 6, B, C or D (FarDecompressPlanarRLE_Table / FarDecompressRLE_Table)"
ENDM

; \1 = asset label, loaded via FarCopy
MACRO assert_far_copy_bank
    ASSERT DEF(HACK) || BANK(\1) == $04 || BANK(\1) == $05 || BANK(\1) == $06 || BANK(\1) == $0A, \
        "\1 must be in bank 4, 5, 6 or A (FarCopy_Table)"
ENDM

; \1 = text message label. RunTextRenderer_Table runs the renderer in the message's
; bank, and that renderer reads the message directly. The renderers in banks 5, 9
; and E are identical (3 lines per page); the one in bank D draws the hints (2 lines
; of 12 tiles), so hints (Text_0D_...) must stay in bank D.
MACRO assert_text_bank
    IF STRFIND("\1", "Text_0D_") == 0
        ASSERT BANK(\1) == $0D, "\1 must be in bank D (hint text box)"
    ELSE
        ASSERT BANK(\1) == $05 || BANK(\1) == $09 || BANK(\1) == $0E, \
            "\1 must be in bank 5, 9 or E (RunTextRenderer_Table)"
    ENDC
ENDM

; An asset (graphics or tilemap) with a fixed-size slot at its original address.
; \1 = label, \2 = file, \3 = slot size (original size + padding), \4 = bank.
; If the file fits, it stays in its slot (padded with $00), so nothing after it moves.
; If an edited file is bigger, the slot is left empty and the asset moves to free
; space in bank \4 (its own bank, unless its loaders can reach another one).
; \5 (optional) = the bank to move to in the hack build (-DHACK), for assets that
; code loads without switching banks (see ld_hl_asset). The hack build also gets a
; 3-byte record AssetRef_<label> (bank, address) in ROM0 for them.
; ASSET_SIZE_<label> comes from gfx/rle/asset_sizes.inc (tools/gfx.py sizes).
MACRO asset
    IF _NARG == 5 && DEF(HACK)
        DEF ASSET_MOVE_BANK EQUS "\5"
        PUSHS
        SECTION FRAGMENT "Hack: far asset loaders", ROM0
AssetRef_\1::
        db BANK(\1)
        dw \1
        POPS
    ELSE
        DEF ASSET_MOVE_BANK EQUS "\4"
    ENDC
    IF ASSET_SIZE_\1 <= \3
\1::
        INCBIN \2
        ds \3 - ASSET_SIZE_\1, 0
    ELIF ASSET_INPLACE_\1
        ; bigger, but the bank has room (tools/gfx.py sizes): the rest of the bank moves down
\1::
        INCBIN \2
    ELSE
        ds \3, 0
        PUSHS
        SECTION "\1", ROMX, BANK[ASSET_MOVE_BANK]
\1::
        INCBIN \2
        POPS
    ENDC
    PURGE ASSET_MOVE_BANK
ENDM

; hl = an asset that this code hands to a bank-0 decompressor without switching
; banks (\1 = label). Normal build: the asset itself, which must then stay in this
; bank. Hack build: its AssetRef_ record; the decompressor call is then a
; decompress_ref, which switches to the asset's bank. Both are 3 bytes.
MACRO ld_hl_asset
    IF DEF(HACK)
        ld hl, AssetRef_\1
    ELSE
        ld hl, \1
        ASSERT BANK(\1) == BANK(@), "\1 must stay in the same bank as this code"
    ENDC
ENDM

; \1 = call or jp, \2 = DecompressRLE, DecompressPlanarRLE or
; DecompressPlanarRLE_AllTiles, for a hl set by ld_hl_asset.
MACRO decompress_ref
    IF DEF(HACK)
        \1 Ref\2
    ELSE
        \1 \2
    ENDC
ENDM

; Staff credits (text/credits.asm). Each block is a control byte ($01 = rows only,
; $02 = also load the next picture), rows of 16 tiles, and a $00. $03 ends the list.
DEF CREDITS_BLOCK_OPEN = 0
DEF CREDITS_PICTURES = 0
DEF CREDITS_PIC = 0       ; first tile of the current block's picture ($A0 or $C0)

MACRO credits_block
    IF CREDITS_BLOCK_OPEN
        db $00
    ENDC
    db $01
    REDEF CREDITS_BLOCK_OPEN = 1
ENDM

MACRO credits_block_picture
    IF CREDITS_BLOCK_OPEN
        db $00
    ENDC
    db $02
    REDEF CREDITS_BLOCK_OPEN = 1
    REDEF CREDITS_PICTURES += 1
    REDEF CREDITS_PIC = $A0 + ((CREDITS_PICTURES + 1) % 2) * $20
ENDM

; One row of 16 tiles: strings (credits charmap) and tile numbers, padded with spaces.
MACRO credits_row
    ASSERT CREDITS_BLOCK_OPEN, "credits_row must come after credits_block or credits_block_picture"
.start\@:
    IF _NARG > 0
        db \#
    ENDC
.end\@:
    ASSERT .end\@ - .start\@ <= 16, "credits row is longer than 16 tiles: \#"
    ds 16 - (.end\@ - .start\@), $FF
ENDM

; The two rows of this block's picture. Pictures alternate between tile slots
; $A0 and $C0 (32 tiles each). \1 = first column (default 2), \2 = width (default 14).
MACRO credits_picture
    ASSERT CREDITS_PICTURES > 0, "credits_picture must be in a credits_block_picture"
    IF _NARG > 0
        DEF CREDITS_LEFT = \1
        DEF CREDITS_WIDTH = \2
    ELSE
        DEF CREDITS_LEFT = 2
        DEF CREDITS_WIDTH = 14
    ENDC
    ASSERT CREDITS_LEFT + CREDITS_WIDTH <= 16, "credits picture is wider than the row"
    DEF CREDITS_SLOT = CREDITS_PIC
    FOR CREDITS_Y, 2
        ds CREDITS_LEFT, $FF
        FOR CREDITS_X, CREDITS_WIDTH
            db CREDITS_SLOT + CREDITS_Y * $10 + CREDITS_X
        ENDR
        ds 16 - CREDITS_LEFT - CREDITS_WIDTH, $FF
    ENDR
    PURGE CREDITS_LEFT, CREDITS_WIDTH, CREDITS_SLOT, CREDITS_X, CREDITS_Y
ENDM

MACRO credits_end
    IF CREDITS_BLOCK_OPEN
        db $00
    ENDC
    db $03
    REDEF CREDITS_BLOCK_OPEN = 0
ENDM
