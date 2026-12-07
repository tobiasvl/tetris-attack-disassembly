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

; Ends a fixed-size slot for an asset that starts at label \1 and may use \2 bytes.
; Pads with $00, so edited assets that shrink keep everything after them in place.
; (Assets can't grow yet: data after them is still referenced by raw addresses.)
MACRO end_asset_slot
    ASSERT @ - \1 <= \2, STRFMT("\1 is %d bytes, but only %d bytes fit in its slot", @ - \1, \2)
    ds \2 - (@ - \1), 0
ENDM
