# Tetris Attack (Game Boy) – ROM hacking kit

This project rebuilds the Game Boy game *Tetris Attack* (US, v1.0) from
editable files. You can replace its graphics and text by editing PNG
images and text files, then run one command to get a new ROM.

You don't need to know assembly. You do need a terminal.

## What you need

- **The original ROM.** It isn't included. Put your own copy in `input/` with
  exactly this name:
  `input/Tetris Attack (U) (V1.0) [M][!].gb`
  (MD5 `7fbda0c87af7701bb5e75c2a77bb0143`).
- **RGBDS**, the Game Boy assembler: <https://rgbds.gbdev.io/install>
- **Python 3** with **Pillow**: `pip install pillow`
- **make**. On Windows, use WSL (Windows Subsystem for Linux) and install
  everything inside it.
- An image editor that keeps pixels sharp (e.g. Aseprite, GIMP, or
  Paint.NET). Don't let it resize or smooth the images.

## Building

```
make hack
```

This makes **`game_hack.gb`**, the ROM with your changes. Use this one for your
hack. Graphics and text that get bigger stay where they are if there's room
nearby, and otherwise move to free space elsewhere in the ROM.

`make` on its own builds `game.gb`. With no changes, `game.gb` is an exact copy
of the original ROM, which is how the project checks that nothing broke. Edits
that grow a lot may not fit in `game.gb`, so always use `make hack` for hacks.

`make clean` deletes everything the build made.

### Version 1.1

There are two versions of the US cartridge. The project is based on 1.0. The
differences in 1.1 are in the source too, inside `IF DEF(V11)` blocks.

```
make v11
```

builds **`game_v11.gb`**, an exact copy of 1.1 (it prints the MD5; 1.1's is
`8517ac370fc46971d8a8c106bde4d4c4`). It doesn't need a 1.1 ROM. Edited graphics and text
go into the 1.1 build too, but make your hacks with `make hack`: the hack
build is 1.0, and only it has been tested with edits.

## What you can edit

### Whole screens: `gfx/screens/*.png`

Each PNG is a complete screen: the title screen, menus, the round intros and
backgrounds, the hint pages, game over, and so on. Open one, paint on it,
save, and run `make hack`.

| File | What it is |
|---|---|
| `title.png` | the title screen |
| `main_menu.png` | the main menu |
| `set_level.png`, `select_stage.png` | level and stage select |
| `round1.png` … `round6.png` | the round intro pictures |
| `round1_background.png` … | the background during a round |
| `last_stage.png` | the intro of Stage Clear round 7 (Bowser) |
| `game_over.png` | after losing in VS. Com |
| `congratulations.png` | after beating the last VS. Com opponent |
| `try_this_1.png` … `try_this_4.png` | the "TRY THIS" secrets shown after the staff credits (see below) |
| `best_score.png` | the Time Trial result and best scores |
| `result_window.png` | the RESULT box after an Endless game with 10000 points or more |
| `story_background.png`, `story_text_box.png` | story mode (VS. Com) |
| `story_castle.png` | the castle behind the select box, before opponents 8–10 |
| `panel_10_*.png` | the boxes on the right during play (see below) |

Rules:

- **Use the 4 Game Boy shades:** white, light grey, dark grey, black.
  (Pure greys of `255`, `170`, `85` and `0` are safest. Transparent counts as white.)
- **Keep the image size.** Each PNG is 256 pixels wide: the full map. The game
  shows only the top-left 160×144 pixels; the rest is usually unused.
- **Screens are made of 8×8 tiles.** The game has room for a limited number of
  different tiles. If you add a lot of new detail, the build stops with
  *"need about N more different 8x8 tiles"*. Reusing the same 8×8 pattern in
  several places doesn't cost anything extra.
- **Some screens share tiles.** If two screens show the same tile (e.g. the
  frame of the hint pages), editing it in one screen gives that screen its own
  copy, as long as there is room.
- **Cells the game draws itself stay blank in the PNG.** The dialogue area of
  `story_text_box.png` is blank. Drawing there stops the build with
  *"…is drawn by the game (e.g. dialogue text); leave it blank"*.

#### The in-game panels: `panel_10_*.png`

These are the boxes on the right side of the screen during play (score, time,
speed, level, Puzzle's COUNT sign, the HP/PW gauges against the computer). Only
the left 64×144 pixels of each PNG are shown. There is one panel per mode and
stage, and each stage has its own frame style. Each file is `panel_10_` + the code below + `.png`:

| Mode | Files, in order |
|---|---|
| Endless and Time Trial, stages 1–6 (in the stage select order) | `4000`, `4098`, `412F`, `41C4`, `4261`, `42FE` |
| Puzzle, levels 1–6 | `4395`, `4432`, `44CB`, `4564`, `4601`, `469E` |
| Puzzle, levels 1–6 of the "Extra" set (password J0!J0060) | `473B`, `47D8`, `4873`, `48FC`, `4999`, `4A30` |
| Stage Clear, rounds 1–7 (7 is Bowser) | `51ED`, `5284`, `531B`, `53AF`, `544C`, `54E9`, `5581` |
| VS. Com, opponents 1–11 | `56A8`, `5739`, `57CB`, `585E`, `58F1`, `5984`, `5A17`, `5AAA`, `5B32`, `5BC5`, `5C52` |
| Two-player VS over the link cable | `4ACD` … `5154` (not checked in an emulator; test edits on real hardware or a linked emulator) |

**The panels have no room for extra tiles.** You can restyle them (redraw a
frame, change a label), but every cell that shares a tile must look the same
in every panel PNG. For example, a stage's frame appears in its Endless,
Puzzle, Stage Clear, VS. Com and two-player panels. You don't have to repeat
your edit everywhere: edit one panel, then run

    make sync

It copies every cell you changed to all the other panel cells that show the
same tile, in all panel PNGs. Without it, the build stops with *"…this cell
shares its 8x8 tile with other cells of the in-game panels…"*.

One exception: if you change a cell so that it looks exactly like another
tile the panel already has (say, plain grey), `make sync` leaves the other
cells alone and only that cell changes.

### Characters: `gfx/characters/*.png`

The character next to the playfield: Yoshi and the VS. Com opponents.
`character_00.png` is Yoshi, `character_01.png` … `character_11.png` are the
opponents in VS. Com order (11 is Bowser). Each file shows all of that
character's poses, 7 per row:

- **The top row(s):** the character as your VS. Com opponent, at the bottom of
  the panel. White is **transparent** here. Bowser's file has a second row: his
  version in the last Stage Clear round.
- **The bottom row:** the character above the panel in Endless, Time Trial,
  Puzzle and Stage Clear. Here white is drawn white. Which character appears
  there depends on the stage: Endless and Time Trial stages 1–6 and Stage
  Clear rounds 1–6 show characters 0, 1, 2, 4, 5 and 7; Puzzle level N shows
  character N − 1 (N + 5 in the Extra set).

Only the 8×8 squares the game draws can change. Everything striped must stay
striped: a pose can't grow or get more squares. The game reuses some squares
in several poses, and in both kinds of rows (feet, a head). Those must look the
same everywhere they appear, or the build tells you where they differ. A
square used both on top and at the bottom is transparent in one place and
white in the other, so keep that in mind when you use white.

You don't have to copy your changes by hand. Edit a square in one place, then
run

    make sync

It copies every square you changed to all the other places that show the same
square (mirrored where the game mirrors it), and puts back any stripes you drew
over. It only stops if you changed the same square in two places in different
ways; then make them the same yourself.

### Other sprites: `gfx/sprites/*.png`

Everything else the game draws as sprites (moving pictures on top of the
background), each frame shown once. A file is named after the tile set most of
its pictures come from:

| File | What it shows |
|---|---|
| `gfx_02_4000.png` | in-game texts and the cursor: TIME, READY 1 2 3, chain counters, PASSWORD, PUSH ANY KEY, TIME OVER |
| `gfx_04_408E.png` | the menu cursor boxes and the menu title letters |
| `gfx_04_4D07.png`, `gfx_12_6104.png` | small menu icons |
| `gfx_06_5A8E.png`, `gfx_0B_*.png` | the moving objects in the Stage Clear round intros (`gfx_0B_7B46.png`: the credits) |
| `gfx_1E_*.png` | story mode: the opponents on their islands and in the castle, Yoshi, Bowser's big picture (`gfx_1E_64BE.png`) |
| `gfx_1F_70E1.png`, `gfx_1E_66A7.png` | more story mode scenes |

White is **transparent**. The rules are the same as for the characters: draw
only on the parts that aren't striped, and a square that appears several times
must look the same everywhere (`make sync` copies your
change to the others, see Characters).

A few pictures are made of sprites that overlap, like a Shy Guy with extra
shading pieces drawn on top. These are shown as two (or more) layers side by
side, the same size: the game draws them on top of each other. Edit each layer
on its own; where both layers have a coloured pixel at the same spot, only one
of them shows in the game, so check the result in an emulator.

Some sprite tiles are also part of a screen, like a menu letter. The sprite
picture decides how that tile looks. If you edit it in the sprite picture only,
the screen keeps the old look, and the build quietly gives the screen its own
copy of the tile. So to change it everywhere, edit both.

### Playfield: `gfx/playfield/*.png`

The blocks and garbage you play with, in every mode.

- `blocks.png`: one row per block (diamond, heart, circle, star, triangle and
  the "!" block), one column per state:
  1. normal;
  2. the face a block makes when it's cleared;
  3. dark: the new row rising from the bottom, not playable yet;
  4. squashed: the bounce after a block lands. (The last "!" square is also
     the filler the game keeps just below the visible playfield.)
- `garbage_00.png` … `garbage_11.png`: the garbage bars that drop onto your
  playfield in VS. Com, one style per character, numbered like the character
  files (01 is the garbage against VS. Com opponent 1). Each shows a two-row
  bar and a one-row bar. Garbage always spans the whole playfield; taller bars
  repeat the middle row.
- `garbage_dark.png`: a dark one-row bar.

Same rules as the sprite pictures: draw only on the squares, not on the
stripes, and each square must look the same wherever it appears. The one-row
bar uses the same squares as the top and bottom of the two-row bar, so edit
one and run `make sync`. White is drawn white here, not transparent.

### Single tile sets: `gfx/tiles/*.png`

These are the raw graphics as the game loads them. Almost everything is easier
to edit in the pictures above; use these for what's left: the few tiles the
game draws by code. Edit tiles in place; don't change the image size or the
order of tiles.

Tiles shown with **diagonal stripes** are part of a screen, a character, a
sprite or a playfield picture. Edit those in `gfx/screens/`, `gfx/characters/`,
`gfx/sprites/` or `gfx/playfield/` instead and leave the stripes alone, or the
build stops and says where to edit them.

### Dialogue: `text/dialogue.txt`

The story dialogue, Yoshi's hints and the stage title cards. Edit the text;
the build draws it with the game's font and lays it out.

```
[Text_05_4FA6]
 "Howdy there!!
Welcome back to
Yoshi's Island."

 "Oh, no!!"
```

- Keep the `[Text_…]` headers as they are. Messages can't be added or removed,
  only changed.
- One line in the file is one line on screen. Lines that are too long wrap at a
  space, and text that doesn't fit on a page continues on the next.
- A blank line starts a new page (the game waits for a button).
- Straight quotes become curly ones.
- `{bold}` or `{title}` at the start of a line uses the bold or big title font.
- `{+N}` / `{-N}` move the rest of the line N pixels right or left. The
  original text uses them to reproduce its hand-made spacing; new text doesn't
  need them.
- **Missing letters:** the dialogue font has no Q, V, X or Z (the game never
  used them). Using one stops the build with the row and column of the empty
  cell in `gfx/fonts/regular.png` to draw it in. Other new characters also
  need a name in `gfx/fonts/regular.txt`.

### Staff credits: `text/credits.asm`

The rolling staff credits. They come at the end of four ways to finish the
game, each with its own version of the Japanese names (below) and its own
"TRY THIS" secret afterwards:

| How | Japanese names | Then "TRY THIS" |
|---|---|---|
| beat the last VS. Com opponent on HARD (after `congratulations.png`) | `names_kanji.png` | `try_this_2.png` |
| clear the last Puzzle level | `names_kanji.png` | `try_this_1.png` |
| clear Stage Clear round 7 | `names_hiragana.png` | `try_this_3.png` |
| score 30000 or more in Endless (under the RESULT box) | `names_katakana.png` | `try_this_4.png` |

All four use the same `text/credits.asm`. Despite the `.asm` name it's mostly plain
text; the comments at the top explain everything.

```
    credits_block
    credits_row "~~~~~~~~~~~~~~~~"
    credits_row "    PROGRAMMER"
    credits_row "================"
    credits_row
    credits_row "  your name"
```

- Rows are at most 16 characters wide.
- `A`–`Z` use the big heading font, `a`–`z` the name font (which also shows
  capitals). There is no Q or X.
- Each `credits_block_picture` block also shows a staff name in Japanese, the
  next one from the name pictures below. Blocks can be added or removed, as
  long as the name pictures get or lose a name at the same place.

#### The Japanese names: `gfx/credits/*.png`

The credits show each name in Japanese as well, as a picture. There are three
versions of the credits, each with its own list:

- `names_kanji.png`: after VS. Com on HARD and after Puzzle;
- `names_hiragana.png`: after Stage Clear;
- `names_katakana.png`: under the RESULT box after Endless.

Each file has one 128×16 strip per `credits_block_picture` block, in the same
order, with an 8-pixel striped gap between strips. The last strip is the
"©1995 NINTENDO" line. To add a name, make the image 24 pixels taller and draw
the new strip where its block is in `text/credits.asm`, in all three files;
to remove one, cut its strip and a gap. Name number N (counting the picture
blocks from the top of `text/credits.asm`) is the strip at y = 24 × (N − 1),
e.g. name 20 at y = 456. The build stops if the number of names doesn't match
the number of picture blocks.

- Draw within the strip; white squares at the right end aren't stored.
- An 8×8 square whose top pixel row is all black stops the build (the game
  would read it as the end of the name); change one pixel there.
- The `credits_picture` row in a block shows the strip (14 squares from column
  2 by default; `credits_picture 1, 15` shows 15 from column 1).
- Bigger name lists only fit in `make hack`.

## Testing your hack

Always play your hack in an emulator. Also check the screens you changed, and
check the ones you didn't change still look right.

There is also an automatic check that plays through the title screen, menus,
every Endless stage, an Endless game on HARD until GAME OVER, Time Trial,
all Puzzle levels (also the Extra set), every Stage Clear round (intro and
play), the story dialogue, each VS. Com opponent's select screen and match
(two also on HARD), the game over screen, the Time Trial result, the RESULT box, the
congratulations screen, the four "TRY THIS" pages and all three versions of
the staff credits, and compares 108 screens with the original game. It needs
the PyBoy emulator (once:
`python3 -m venv ~/venvs/pyboy && ~/venvs/pyboy/bin/pip install pyboy pillow`):

```
make hack
~/venvs/pyboy/bin/python tools/emu_check.py
```

It saves the screens that differ side by side in `emu_check/` (original on the
left, yours on the right). With `--all` it saves every screen. The block
layout during play is random, so differences there alone are ignored (and so
is the password on the game over screen).
Differences on screens you didn't edit point to a problem.

## When the build stops

| Message | Meaning |
|---|---|
| `… pixels are not one of the 4 shades` | use only the 4 greys (see above) |
| `… must stay 256x… pixels` | a screen PNG changed size |
| `… is used by screens; edit it in gfx/screens/*.png instead` | you edited a striped tile in `gfx/tiles/` |
| `… is used by the poses; edit it in gfx/characters/…` | the same, for a character's tile |
| `drawn outside the sprites …` | in a character, sprite or playfield PNG, you drew on the stripes; `make sync` puts them back |
| `… show the same 8x8 tile and must look the same, but they differ …` | a square in a character, sprite or playfield PNG appears several times; run `make sync` to copy your change to the others |
| `… is used by sprite pictures …` | you edited a striped tile in `gfx/tiles/` that belongs to a sprite picture |
| `… need about N more different 8x8 tiles …` | too much new detail; simplify, or reuse the same 8×8 patterns |
| `… shares its 8x8 tile with other cells of the in-game panels …` | run `make sync` to copy your panel edit to the other cells (see above) |
| `… is drawn by the game …; leave it blank` | you drew in an area the game draws into |
| `font "regular" has no glyph …` | a letter missing from the font; draw it (see Dialogue) |
| `a word is too wide for the line` | a single word doesn't fit in a text box line |
| `Unmapped character` | a character the credits font doesn't have |
| `credits row is longer than 16 tiles` | a credits row is too long |
| `… has N names, but text/credits.asm has M credits_block_picture blocks …` | add or remove a name in each `gfx/credits/names_*.png` (see Staff credits) |
| `… has an all-black top row, which the game reads as the end of the name …` | change a pixel in the top row of that square |
| `Unable to place "…"` | the ROM is out of room where that graphic must go. Use `make hack` if you weren't; if it still happens, make the edit simpler |

## Limits

- New messages, screens or graphics can't be added, only existing ones changed.
- A screen can't use more different tiles than its tile set has room for.
- Blocks and garbage can't get new states, shapes or sizes.
