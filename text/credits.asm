; Staff credits, shown after the ending. They scroll up the screen one row
; at a time, so each block below is a stack of rows in the order they appear.
;
; Edit freely: rows, blocks and names can be added, removed or changed, and
; the build works out the size. Each row is 16 tiles wide; shorter rows are
; padded with spaces, and a longer row stops the build.
;
; Characters (the charmap below):
;   A-Z    the big title font
;   a-z    the font used for names. It also shows capital letters; lowercase
;          here only picks the font.
;   space
;   ~      the wavy border above a heading
;   =      the wavy border below a heading
; There is no Q or X in either font: those tiles hold pieces of a logo.
; Using a character that isn't in the charmap stops the build.
;
; Macros (macros.asm):
;   credits_block            start a block of rows
;   credits_block_picture    start a block that also loads the next picture
;                            (pictures alternate between two tile slots)
;   credits_row "text"       one row; raw tile numbers can be mixed in.
;                            credits_row on its own is an empty row.
;   credits_picture [left, width]
;                            the two rows that show this block's picture,
;                            starting at column left (default 2), width
;                            tiles wide (default 14, at most 16)
;   credits_end              end of the credits
;   CREDITS_PIC              in a credits_row: the first tile of this block's
;                            picture (top row; + $10 for the bottom row), for
;                            rows that mix picture tiles with others
;
; The pictures are the staff names in Japanese, in gfx/credits/names_*.png
; (one PNG per version of the credits, one name per picture block, in order;
; tools/credit_names.py). Each credits_block_picture shows the next name, so
; when you add or remove a picture block, add or remove its name in all three
; PNGs at the same place. The build checks that the counts match.
;
; The credits must stay in one bank, but it can be any bank: if they grow
; too big for bank $1E, change BANK[$1E] in bank_01e.asm to e.g. BANK[$18].

PUSHC
NEWCHARMAP credits
    CHARMAP " ", $FF
    CHARMAP "A", $80
    CHARMAP "B", $81
    CHARMAP "C", $82
    CHARMAP "D", $83
    CHARMAP "E", $84
    CHARMAP "F", $85
    CHARMAP "G", $86
    CHARMAP "H", $87
    CHARMAP "I", $88
    CHARMAP "J", $89
    CHARMAP "K", $8A
    CHARMAP "L", $8B
    CHARMAP "M", $8C
    CHARMAP "N", $8D
    CHARMAP "O", $8E
    CHARMAP "P", $8F
    CHARMAP "R", $91
    CHARMAP "S", $92
    CHARMAP "T", $93
    CHARMAP "U", $94
    CHARMAP "V", $95
    CHARMAP "W", $96
    CHARMAP "Y", $98
    CHARMAP "Z", $99
    CHARMAP "a", $E0
    CHARMAP "b", $E1
    CHARMAP "c", $E2
    CHARMAP "d", $E3
    CHARMAP "e", $E4
    CHARMAP "f", $E5
    CHARMAP "g", $E6
    CHARMAP "h", $E7
    CHARMAP "i", $E8
    CHARMAP "j", $E9
    CHARMAP "k", $EA
    CHARMAP "l", $EB
    CHARMAP "m", $EC
    CHARMAP "n", $ED
    CHARMAP "o", $EE
    CHARMAP "p", $EF
    CHARMAP "r", $F1
    CHARMAP "s", $F2
    CHARMAP "t", $F3
    CHARMAP "u", $F4
    CHARMAP "v", $F5
    CHARMAP "w", $F6
    CHARMAP "y", $F8
    CHARMAP "z", $F9
    CHARMAP "~", $FA
    CHARMAP "=", $FB

Credits::

    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    ; Raw numbers are tiles: $80-$FF of gfx/tiles/gfx_1E_6C10.png
    credits_row $A0, $A1, $A2, $A3, $A4, $A5, $A6, $A7, $A8, $A9, $AA, $AB, $AC, $AD, $AE, $AF
    credits_row $B0, $B1, $B2, $B3, $B4, $B5, $B6, $B7, $B8, $B9, $BA, $BB, $BC, $BD, $BE, $BF
    credits_row $C0, $C1, $C2, $C3, $C4, $C5, $C6, $C7, $C8, $C9, $CA, $CB, $CC, $CD, $CE, $CF
    credits_row $D0, $D1, $D2, $D3, $D4, $D5, $D6, $D7, $D8, $D9, $DA, $DB, $DC, $DD, $DE, $DF
    credits_row "================"

    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row " CREATIVE STAFF"
    credits_row "================"
    credits_row
    credits_row

    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row "  PROGRAM"
    credits_row "      CREATORS"
    credits_row "================"
    credits_row

    credits_block_picture
    credits_row "MAIN PROGRAM"
    credits_row "SYSTEM PROGRAM"
    credits_row "CP PROGRAM"
    credits_picture
    credits_row " yoshinori"
    credits_row "     katsuki"

    credits_block_picture
    credits_row "MENU PROGRAM"
    credits_row "STORY PROGRAM"
    credits_picture
    credits_row " satoshi"
    credits_row "     matsumura"

    credits_block_picture
    credits_row "STORY PROGRAM"
    credits_row "COMMUNICATION"
    credits_row "        PROGRAM"
    credits_picture
    credits_row " hitoshi"
    credits_row "     yamagami"

    credits_block_picture
    credits_row "PROGRAM ADVISER"
    credits_row
    credits_picture
    credits_row " shinya"
    credits_row "     yamamoto"

    credits_block_picture
    credits_row "PROGRAM ADVISER"
    credits_row
    credits_picture
    credits_row " toshihiro"
    credits_row "     nishii"

    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row "  DESIGN"
    credits_row "      CREATORS"
    credits_row "================"

    credits_block_picture
    credits_row "DESIGN DIRECTOR"
    credits_row "GRAPHIC DESIGN"
    credits_picture
    credits_row " ryuichi"
    credits_row "     nakada"

    credits_block_picture
    credits_row "GRAPHIC DESIGN"
    credits_row
    credits_picture
    credits_row " takehiko"
    credits_row "     hosokawa"

    credits_block_picture
    credits_row "PANEL DESIGN"
    credits_row
    credits_picture
    credits_row " ryuji kuwaki"

    credits_block_picture
    credits_row "TITLE DESIGN"
    credits_row
    credits_picture
    credits_row " mary cocoma"
    credits_row

    credits_block_picture
    credits_row "DESIGN ADVISER"
    credits_row
    credits_picture
    credits_row " takashi"
    credits_row "     tezuka"

    credits_block_picture
    credits_row "DESIGN ADVISER"
    credits_row
    credits_picture
    credits_row " youichi"
    credits_row "     kotabe"

    credits_block_picture
    credits_row "DESIGN ADVISER"
    credits_row
    credits_picture
    credits_row " toshitaka"
    credits_row "     muramatsu"

    credits_block_picture
    credits_row "DESIGN ADVISER"
    credits_row
    credits_picture
    credits_row " makiko tsujino"

    credits_block_picture
    credits_row "DESIGN ADVISER"
    credits_row
    credits_picture
    credits_row " yumiko"
    credits_row "     morisada"

    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row "  SOUND"
    credits_row "      CREATORS"
    credits_row "================"
    credits_row
    credits_row

    credits_block_picture
    credits_row "MUSIC COMPOSER"
    credits_row "SOUND PROGRAM"
    credits_row "SOUND EFFECTS"
    credits_picture
    credits_row " masaru tajima"

    credits_block_picture
    credits_row "MUSIC COMPOSER"
    credits_row
    credits_picture
    credits_row " masaya kuzume"
    credits_row

    credits_block_picture
    credits_row "MUSIC COMPOSER"
    credits_row
    credits_picture
    credits_row " yuka tsujiyoko"
    credits_row

    credits_block_picture
    credits_row "ORIGINAL"
    credits_row "YOSHI MUSIC"
    credits_picture
    credits_row " koji kondo"
    credits_row

    credits_block
    credits_row
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row " SPECIAL"
    credits_row "      THANKS TO"
    credits_row "================"

    credits_block
    credits_row "masafumi"
    credits_row "      sakashita"
    credits_row
    credits_row "fujiko nomura"
    credits_row
    credits_row "tomoyoshi yamane"
    credits_row
    credits_row "yasuo inoue"
    credits_row
    credits_row "shinya sano"
    credits_row
    credits_row "noriyuki sato"

    credits_block
    credits_row "takahiro harada"
    credits_row
    credits_row "masaru yamanaka"
    credits_row
    credits_row "kentaro"
    credits_row "      nishimura"
    credits_row
    credits_row "kimiko nakamichi"
    credits_row
    credits_row "takanobu ohashi"

    credits_block_picture
    credits_picture 1, 15
    credits_row " super mario"
    credits_row "          club"
    credits_row

    credits_block
    credits_row
    credits_row " ~~~~~~~~~~~~~~~"
    credits_row "   TRANSLATORS"
    credits_row " ==============="

    credits_block_picture
    credits_picture 1, 15
    credits_row " phil sandhop"
    credits_row

    credits_block_picture
    credits_picture 1, 15
    credits_row " kayomi"
    credits_row "     mcdonald"
    credits_row
    credits_row

    credits_block_picture
    credits_row " ~~~~~~~~~~~~"
    credits_row "   DIRECTOR"
    credits_row " ============"
    credits_row
    credits_picture
    credits_row " hitoshi"
    credits_row "     yamagami"

    credits_block_picture
    credits_row " ~~~~~~~~~~~~"
    credits_row "   PRODUCER"
    credits_row " ============"
    credits_row
    credits_picture
    credits_row " gumpei yokoi"

    credits_block
    credits_row "~~~~~~~~~~~~~~~"
    credits_row " TETRIS ATTACK"
    credits_row "  INSPIRED BY"
    credits_row "ORIGINAL TETRIS"
    credits_row "==============="

    credits_block_picture
    credits_row
    credits_row
    credits_row
    credits_row
    credits_row
    ; This block's picture is the last strip of gfx/credits/names_*.png (the
    ; copyright line): CREDITS_PIC + n is tile n of its top row, CREDITS_PIC +
    ; $10 + n of its bottom row. Other numbers are tiles $80-$FF of
    ; gfx/tiles/gfx_1E_6C10.png (here pieces of the font that patch the picture).
    credits_row "  ", CREDITS_PIC + 0, CREDITS_PIC + 1, CREDITS_PIC + 2, CREDITS_PIC + 3, CREDITS_PIC + 4, CREDITS_PIC + 5, CREDITS_PIC + 6, $97, CREDITS_PIC + 8, CREDITS_PIC + 9, CREDITS_PIC + 10, CREDITS_PIC + 11, CREDITS_PIC + 12, CREDITS_PIC + 13
    credits_row "  ", CREDITS_PIC + $10, CREDITS_PIC + $11, CREDITS_PIC + $12, CREDITS_PIC + $13, CREDITS_PIC + $14, CREDITS_PIC + $15, CREDITS_PIC + $16, $97, $F7, CREDITS_PIC + $19, CREDITS_PIC + $1A, CREDITS_PIC + $1B, CREDITS_PIC + $1C, CREDITS_PIC + $1D
    credits_row "     ", $9A, $9B, $9C, $9D, $9E, $9F, $FC, $FD, $FE, $90, $F0

    credits_block
    credits_row
    credits_end
POPC
