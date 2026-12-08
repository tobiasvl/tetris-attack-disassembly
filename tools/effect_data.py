"""Record which bank-7 bytes the sound effect player reads.

    ~/venvs/pyboy/bin/python tools/effect_data.py

Plays every sound effect (like tools/sound_check.py) with hooks on the
effect player's reads (`ld a, [hl]` / `ld a, [hl+]` in 07:4D8E-4FFF and the
copy loop 07:407F) and writes tools/effect_data.json: [[bank, address, length]]
runs of effect stream bytes. The effect streams are data that was partly
disassembled as code; tools/relabel.py uses this to turn such lines into DB.
"""
import json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sound_check, linemap

ROOT = sound_check.ROOT
OUT = os.path.join(ROOT, 'tools', 'effect_data.json')


def read_sites():
    lm = linemap.linemap(['bank_007.asm'])['bank_007.asm']
    src = open(os.path.join(ROOT, 'bank_007.asm')).read().split('\n')
    return sorted(a for i, (b, a) in lm.items()
                  if 0x4D8E <= a < 0x5000 and re.match(r'\s+ld\s+a, \[hl\+?\]', src[i - 1])) + [0x407F]


def main():
    from pyboy import PyBoy
    rom = sound_check.ORIGINAL
    pb = PyBoy(rom, window='null', sound_emulated=False)
    pb.set_emulation_speed(0)
    seen, pending = set(), {}

    def req(_):
        for a, v in pending.items():
            pb.memory[a] = v
        pending.clear()

    def read(_):
        hl = pb.register_file.HL
        if 0x4000 <= hl < 0x8000 and pb.memory[0xFFFD] == 7:
            seen.add(hl)
    pb.hook_register(0, sound_check.sound_update(rom), req, None)
    for a in read_sites():
        pb.hook_register(7, a, read, None)
    pb.tick(400)
    import io
    state = io.BytesIO()
    pb.save_state(state)
    for e in sound_check.EFFECTS:
        state.seek(0)
        pb.load_state(state)
        pending[0xD360] = e
        pb.tick(240, False)
    runs = []
    for a in sorted(seen):
        if runs and runs[-1][1] + runs[-1][2] == a:
            runs[-1][2] += 1
        else:
            runs.append([7, a, 1])
    json.dump(runs, open(OUT, 'w'))
    print(f'{len(seen)} bytes in {len(runs)} runs -> {OUT}')


if __name__ == '__main__':
    main()
