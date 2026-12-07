IMAGE_DEPS = gfx/image_002_5240.2bpp gfx/image_002_5340.2bpp gfx/image_002_742a.2bpp gfx/image_002_7a53.2bpp gfx/image_004_6041.2bpp gfx/image_004_6069.2bpp gfx/image_004_6099.2bpp gfx/image_010_5da5.2bpp gfx/image_010_63a5.2bpp

all: game.gb

%.2bpp: %.png
	rgbgfx --colors embedded -o $@ $<

%.1bpp: %.png
	rgbgfx -d 1 -o $@ $<

game.o: game.asm bank_*.asm $(IMAGE_DEPS)
	rgbasm -o game.o -p 255 game.asm

game.gb: game.o
	rgblink -n game.sym -m game.map -p 255 -o $@ $<
	rgbfix -t "TETRIS ATTACK" -j -n 0 -r 0 -s -l 0x33 -k "01" -m MBC1 -v -p 0xFF $@

	@if which md5sum &>/dev/null; then md5sum $@; else md5 $@; fi

clean:
	rm -f game.o game.gb game.sym game.map
	find . \( -iname '*.1bpp' -o -iname '*.2bpp' \) -exec rm {} +
