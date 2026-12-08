IMAGE_DEPS = gfx/image_002_7a53.2bpp gfx/image_004_6041.2bpp gfx/image_004_6069.2bpp gfx/image_004_6099.2bpp

all: game.gb

include gfx/assets.mk
include gfx/screens/screens.mk
include gfx/sprites/sprites.mk

# Tile sets: edit gfx/tiles/*.png (4 shades of grey). TILES comes from gfx/assets.mk.
gfx/rle/gfx_%.rle: gfx/tiles/gfx_%.png tools/gfx.py tools/rle.py
	@mkdir -p gfx/rle
	python3 tools/gfx.py png2rle $< $@ --tiles $(TILES)

# Uncompressed tile sets (listed in GFX_RAW in gfx/assets.mk).
gfx/rle/gfx_%.2bpp: gfx/tiles/gfx_%.png tools/gfx.py
	@mkdir -p gfx/rle
	python3 tools/gfx.py png2bin $< $@ --tiles $(TILES)

# Compressed tilemaps: gfx/tilemaps/*.tilemap, one byte per tile.
gfx/rle/tilemap_%.rle: gfx/tilemaps/tilemap_%.tilemap tools/gfx.py tools/rle.py
	@mkdir -p gfx/rle
	python3 tools/gfx.py bin2rle $< $@

# Dialogue: edit text/dialogue.txt; fonts in gfx/fonts/.
TEXT_BINS := $(shell grep -ho 'gfx/rle/text_[0-9A-F_]*\.bin' bank_*.asm)
$(TEXT_BINS) &: text/dialogue.txt $(wildcard gfx/fonts/*) tools/text.py
	@mkdir -p gfx/rle
	python3 tools/text.py build text/dialogue.txt gfx/rle

%.2bpp: %.png
	rgbgfx --colors embedded -o $@ $<

%.1bpp: %.png
	rgbgfx -d 1 -o $@ $<

# The Japanese staff names in the credits (tools/credit_names.py).
CREDIT_NAMES = gfx/rle/names_hiragana.bin gfx/rle/names_kanji.bin gfx/rle/names_katakana.bin
gfx/rle/names_%.bin: gfx/credits/names_%.png text/credits.asm tools/credit_names.py tools/sprites.py tools/gfx.py
	@mkdir -p gfx/rle
	python3 tools/credit_names.py build names_$* $@

ASSET_FILES = $(CREDIT_NAMES) $(GFX_RLE) $(GFX_RAW) $(SCREEN_OUTPUTS) $(TEXT_BINS) $(wildcard gfx/tilemaps/*.tilemap)

gfx/rle/asset_sizes.inc: $(ASSET_FILES) bank_*.asm tools/gfx.py
	@mkdir -p gfx/rle
	python3 tools/gfx.py sizes $@

ASM_DEPS = gfx/rle/asset_sizes.inc game.asm bank_*.asm macros.asm $(wildcard text/*.asm) hardware.inc $(IMAGE_DEPS) $(CREDIT_NAMES) $(GFX_RLE) $(GFX_RAW) $(SCREEN_OUTPUTS) $(TEXT_BINS) $(wildcard gfx/tilemaps/*.tilemap)

# A character missing from a charmap must stop the build. Some rgbasm versions
# print warnings-as-errors but still exit with 0, so also check the messages.
# $(1) = output object, $(2) = extra rgbasm options
define assemble
	rgbasm -Werror=unmapped-char $(2) -o $(1) -p 255 game.asm 2> $(1).err; s=$$?; cat $(1).err >&2; \
	if [ $$s -ne 0 ] || grep -qi '^error' $(1).err; then rm -f $(1) $(1).err; exit 1; fi; rm -f $(1).err
endef

# $(3) = the version byte in the header (0 = v1.0, 1 = v1.1)
define link
	rgblink -n $(basename $(1)).sym -m $(basename $(1)).map -p 255 -o $(1) $(2)
	rgbfix -t "TETRIS ATTACK" -j -n $(or $(3),0) -r 0 -s -l 0x33 -k "01" -m MBC1 -v -p 0xFF $(1)
endef

game.o: $(ASM_DEPS)
	$(call assemble,game.o,)

game.gb: game.o
	$(call link,game.gb,game.o)

	@if which md5sum &>/dev/null; then md5sum $@; else md5 $@; fi

# The hack build: code that loads assets without switching banks goes through
# bank-0 helpers instead, so those assets can move to other banks when they grow.
# Not byte-identical to the original; check it with tools/emu_check.py.
hack: game_hack.gb

game_hack.o: $(ASM_DEPS)
	$(call assemble,game_hack.o,-DHACK)

game_hack.gb: game_hack.o
	$(call link,game_hack.gb,game_hack.o)

# Version 1.1 of the game (the same source with IF DEF(V11) blocks). With no
# changes it matches "input/Tetris Attack (U) (V1.1) [S].gb" byte for byte.
v11: game_v11.gb

game_v11.o: $(ASM_DEPS)
	$(call assemble,game_v11.o,-DV11)

game_v11.gb: game_v11.o
	$(call link,game_v11.gb,game_v11.o,1)
	@if which md5sum &>/dev/null; then md5sum $@; else md5 $@; fi

# Copy an edit to every place that shows the same 8x8 tile (characters, sprite
# pictures, in-game panels); see tools/sync.py.
sync:
	python3 tools/sync.py

.PHONY: all hack v11 clean sync

clean:
	rm -f game.o game.gb game.sym game.map game_hack.o game_hack.gb game_hack.sym game_hack.map game_v11.* *.o.err
	find . \( -iname '*.1bpp' -o -iname '*.2bpp' \) -exec rm {} +
	rm -rf gfx/rle
