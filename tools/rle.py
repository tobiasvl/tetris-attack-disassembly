"""Tetris Attack RLE format.

Control bytes:
  $00            end of stream
  $80 | n        n literal bytes follow (n = 1..127)
  n (1..127), x  repeat byte x n times

"Planar" streams are used for tile data: the decompressor writes every other
byte, first all even bytes (bitplane 0 of every tile row), then all odd bytes
(bitplane 1). See DecompressPlanarRLE in bank_000.asm.
"""


def decompress(data, start=0):
    """Return (unpacked bytes, number of compressed bytes read incl. the $00 end)."""
    out = bytearray()
    i = start
    while True:
        c = data[i]
        i += 1
        if c == 0:
            return bytes(out), i - start
        if c & 0x80:
            n = c & 0x7F
            out += data[i:i + n]
            i += n
        else:
            out += bytes([data[i]]) * c
            i += 1


def compress(raw):
    """Compress like the original encoder (reproduces all original streams byte for byte).

    Runs of 3+ equal bytes become repeats; so does a run of 2 at the very end.
    Everything else goes into literal chunks of up to 127 bytes.
    """
    out = bytearray()
    lit = bytearray()

    def flush():
        nonlocal lit
        while lit:
            chunk = lit[:127]
            out.append(0x80 | len(chunk))
            out.extend(chunk)
            lit = lit[127:]

    i = 0
    while i < len(raw):
        j = i
        while j < len(raw) and raw[j] == raw[i] and j - i < 127:
            j += 1
        if j - i >= 3 or (j == len(raw) and j - i >= 2):
            flush()
            out += bytes([j - i, raw[i]])
            i = j
        else:
            lit.append(raw[i])
            i += 1
            if len(lit) == 127:
                flush()
    flush()
    out.append(0)
    return bytes(out)


def compress_planar(tiles):
    """Compress 2bpp tile data for DecompressPlanarRLE.

    The original tools appended two $00 bytes before compressing; the
    decompressor stops at the end of the VRAM range and never writes them.
    """
    return compress(split_planes(tiles) + b'\0\0')


def split_planes(tiles):
    """2bpp tile data -> the order planar streams store it in (all even bytes, then all odd)."""
    return bytes(tiles[0::2]) + bytes(tiles[1::2])


def merge_planes(raw, size):
    """Inverse of split_planes, emulating DecompressPlanarRLE for a range of `size` bytes."""
    out = bytearray(size)
    half = size // 2
    out[0::2] = raw[:half]
    out[1::2] = raw[half:size]
    return bytes(out)
