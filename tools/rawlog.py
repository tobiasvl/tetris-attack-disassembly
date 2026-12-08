"""Record which ROM bank is mapped when the game runs each raw `ld rr, $XXXX`.

    ~/venvs/pyboy/bin/python tools/rawlog.py [ROM]   (default: the original ROM)

Finds every `ld bc/de/hl, $4000-$7FFF` still written as a raw number in reached
code (tools/codemap.json + tools/linemap.py), hooks each one in PyBoy, plays the
emulator check route (tools/emu_check.py) and writes tools/rawlog.json:
{"BB:AAAA": {"file": ..., "line": ..., "value": "XXXX", "banks": {mapped: hits}}}.
The mapped bank is the game's own copy in [$FFFD]. For code in a switchable bank
that is normally its own bank; for bank-0 code it says which bank the value
probably points into. A value that is only a number (a size, a VRAM offset)
shows up here too: the log only narrows the search.
"""
import json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import codemap, emu, emu_check, linemap, relabel

OUT = os.path.join(codemap.ROOT, 'tools', 'rawlog.json')


def raw_sites():
    tr, code, words = relabel.code_layout()
    sites = {}
    for f, addrs in linemap.linemap().items():
        src = open(os.path.join(codemap.ROOT, f)).read().split('\n')
        for i, (b, a) in addrs.items():
            k = (b if a >= 0x4000 else 0, a)
            if k not in code:
                continue
            m = re.match(r'\s+ld\s+(bc|de|hl)\s*,\s*\$([0-9A-Fa-f]{4})\s*(;|$)', src[i - 1])
            if m and 0x4000 <= int(m[2], 16) < 0x8000:
                sites[k] = {'file': f, 'line': i, 'reg': m[1], 'value': m[2].upper(), 'banks': {}}
    return sites


def main():
    rom = sys.argv[1] if len(sys.argv) > 1 else emu_check.ORIGINAL
    sites = raw_sites()
    boot = emu.boot

    def hooked(r='game.gb'):
        pb = boot(r)
        for (b, a), s in sites.items():
            def hit(p, s=s):
                k = str(p.memory[0xFFFD])
                s['banks'][k] = s['banks'].get(k, 0) + 1
            pb.hook_register(b, a, hit, pb)
        return pb
    emu.boot = hooked
    for name, _ in emu_check.route(rom):
        print(name, end=' ', flush=True)
    print()
    out = {f'{b:02X}:{a:04X}': s for (b, a), s in sorted(sites.items())}
    json.dump(out, open(OUT, 'w'), indent=1)
    ran = sum(1 for s in sites.values() if s['banks'])
    print(f'{len(sites)} raw sites, {ran} ran on the route -> {OUT}')


if __name__ == '__main__':
    main()
