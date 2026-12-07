; Placement checks for assets loaded through the game's bank-dispatch tables.
; These loaders jump through a table indexed by the asset's bank number, so
; an asset moved to a bank without a table entry would crash the game.

; \1 = asset label, loaded via FarDecompressPlanarRLE or FarDecompressRLE
MACRO assert_far_rle_bank
    ASSERT BANK(\1) == $04 || BANK(\1) == $05 || BANK(\1) == $06 || BANK(\1) == $0B || BANK(\1) == $0C || BANK(\1) == $0D, \
        "\1 must be in bank 4, 5, 6, B, C or D (FarDecompressPlanarRLE_Table / FarDecompressRLE_Table)"
ENDM

; \1 = asset label, loaded via FarCopy
MACRO assert_far_copy_bank
    ASSERT BANK(\1) == $04 || BANK(\1) == $05 || BANK(\1) == $06 || BANK(\1) == $0A, \
        "\1 must be in bank 4, 5, 6 or A (FarCopy_Table)"
ENDM

; \1 = text message label. The text renderer in the message's bank reads it directly.
MACRO assert_text_bank
    ASSERT BANK(\1) == $05 || BANK(\1) == $09 || BANK(\1) == $0D || BANK(\1) == $0E, \
        "\1 must be in bank 5, 9, D or E (RunTextRenderer_Table)"
ENDM

; An asset (graphics or tilemap) with a fixed-size slot at its original address.
; \1 = label, \2 = file, \3 = slot size (original size + padding), \4 = bank.
; If the file fits, it stays in its slot (padded with $00), so nothing after it moves.
; If an edited file is bigger, the slot is left empty and the asset moves to free
; space in the same bank (so the bank rules for its loaders still hold).
; ASSET_SIZE_<label> comes from gfx/rle/asset_sizes.inc (tools/gfx.py sizes).
MACRO asset
    IF ASSET_SIZE_\1 <= \3
\1::
        INCBIN \2
        ds \3 - ASSET_SIZE_\1, 0
    ELSE
        ds \3, 0
        PUSHS
        SECTION "\1", ROMX, BANK[\4]
\1::
        INCBIN \2
        POPS
    ENDC
ENDM
