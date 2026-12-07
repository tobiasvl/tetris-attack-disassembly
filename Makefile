IMAGE_DEPS = gfx/image_002_742a.2bpp gfx/image_002_7a53.2bpp gfx/image_004_6041.2bpp gfx/image_004_6069.2bpp gfx/image_004_6099.2bpp gfx/image_010_5da5.2bpp gfx/image_010_63a5.2bpp

all: game.gb

include gfx/assets.mk
include gfx/screens/screens.mk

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

ASSET_FILES = $(GFX_RLE) $(GFX_RAW) $(SCREEN_OUTPUTS) $(TEXT_BINS) $(wildcard gfx/tilemaps/*.tilemap)

gfx/rle/asset_sizes.inc: $(ASSET_FILES) bank_*.asm tools/gfx.py
	@mkdir -p gfx/rle
	python3 tools/gfx.py sizes $@

game.o: gfx/rle/asset_sizes.inc game.asm bank_*.asm macros.asm $(wildcard text/*.asm) hardware.inc $(IMAGE_DEPS) $(GFX_RLE) $(GFX_RAW) $(SCREEN_OUTPUTS) $(TEXT_BINS) $(wildcard gfx/tilemaps/*.tilemap)
	@# A character missing from a charmap must stop the build. Some rgbasm
	@# versions print warnings-as-errors but still exit with 0, so also check
	@# the messages.
	rgbasm -Werror=unmapped-char -o game.o -p 255 game.asm 2> game.err; s=$$?; cat game.err >&2; \
	if [ $$s -ne 0 ] || grep -qi '^error' game.err; then rm -f game.o game.err; exit 1; fi; rm -f game.err

game.gb: game.o
	rgblink -n game.sym -m game.map -p 255 -o $@ $<
	rgbfix -t "TETRIS ATTACK" -j -n 0 -r 0 -s -l 0x33 -k "01" -m MBC1 -v -p 0xFF $@

	@if which md5sum &>/dev/null; then md5sum $@; else md5 $@; fi

clean:
	rm -f game.o game.err game.gb game.sym game.map
	find . \( -iname '*.1bpp' -o -iname '*.2bpp' \) -exec rm {} +
	rm -rf gfx/rle
