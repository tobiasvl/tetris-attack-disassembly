"""Find the 1bpp text messages started via Call_00C_46E0 (hl = message, b = bank, de = VRAM)
and write tools/messages.json. With --render OUT.png, also draw every message into one image.

Message format: a stream of 8-byte records. Normal records are one 8x8 1bpp tile.
$FF,x (x != $FF) = newline, $FF,$FF,x = new page (waits for button), $FF,$FF,$FF = end.
"""
import os, sys
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
os.chdir(D)
import re, collections, json
ROM=open('input/Tetris Attack (U) (V1.0) [M][!].gb','rb').read()
off=lambda b,a: b*0x4000+a-0x4000

ASSET=r'(?:Gfx|Tilemap|Text)_([0-9A-F]{2})_([0-9A-F]{4})'
def imm16(arg, reg):
    """value of `reg, $XXXX` or `reg, Asset_BB_AAAA` (address part)"""
    m=re.match(reg+r', (?:\$([0-9A-F]{4})|'+ASSET+r')$',arg)
    if not m: return None
    return int(m[1] or m[3],16)
def imm8bank(arg, reg):
    """value of `reg, $NN` or `reg, BANK(Asset_BB_AAAA)`"""
    m=re.match(reg+r', (?:\$([0-9A-F]{2})|BANK\('+ASSET+r'\))$',arg)
    if not m: return None
    return int(m[1] or m[2],16)
INS=re.compile(r'^\s+(\w+)\s*(.*?)\s*;\s*\$([0-9A-F]{4}):')
L=open('bank_00c.asm').read().split('\n')
sites=[]
for i,l in enumerate(L):
    m=INS.match(l)
    if not m or 'Call_00C_46E0' not in m[2]: continue
    hl=b=de=None; j=i-1
    while j>0 and (hl is None or b is None or de is None):
        mm=INS.match(L[j]); j-=1
        if not mm: continue
        if mm[1] in('ret','jp','jr') and ',' not in mm[2]: break
        if mm[1]=='ld':
            a=mm[2]
            if hl is None and imm16(a,'hl') is not None: hl=imm16(a,'hl')
            if de is None and imm16(a,'de') is not None: de=imm16(a,'de')
            if b is None and imm8bank(a,'b') is not None: b=imm8bank(a,'b')
    sites.append((m[3],b,hl,de))
def parse(b,a):
    o=off(b,a); tiles=lines=pages=0
    while True:
        r=ROM[o:o+8]
        if r[0]==0xFF:
            if r[1]!=0xFF: lines+=1
            elif r[2]!=0xFF: pages+=1
            else: return o+3-off(b,a), tiles, lines, pages   # end: FF FF FF
        else: tiles+=1
        o+=8
msgs={}
for s,b,hl,de in sites:
    if b is None or hl is None: print('UNRESOLVED',s,b,hl); continue
    msgs.setdefault((b,hl),dict(callers=[],dest=set()))['callers'].append('0C:'+s)
    msgs[(b,hl)]['dest'].add(de)
print(len(sites),'call sites',len(msgs),'messages')
out=[]
prev=None
for (b,a),v in sorted(msgs.items()):
    ln,t,li,pg=parse(b,a)
    gap='' if not prev or prev[0]!=b else f'{a-prev[1]:+X}'
    print(f'{b:02X}:{a:04X} len ${ln:04X} tiles {t:3} newlines {li:2} pages {pg} gap-from-prev {gap:5} dest {",".join("%04X"%d for d in v["dest"] if d)}')
    prev=(b,a+ln); out.append(dict(bank=b,addr=a,len=ln,callers=v['callers']))
json.dump(out,open('tools/messages.json','w'),indent=1)

if '--render' in sys.argv:
    OUT = sys.argv[sys.argv.index('--render') + 1]
    from PIL import Image
    ROM=open('input/Tetris Attack (U) (V1.0) [M][!].gb','rb').read()
    off=lambda b,a: b*0x4000+a-0x4000
    M=out
    def render(b,a):
        o=off(b,a); rows=[[]]
        while True:
            r=ROM[o:o+8]; o+=8
            if r[0]==0xFF:
                if r[1]!=0xFF: rows.append([])
                elif r[2]!=0xFF: rows.append(None); rows.append([])
                else: break
            else: rows[-1].append(r)
        W=max(len(x) for x in rows if x) ; H=len(rows)
        im=Image.new('L',(W*8,H*8+2),255)
        for y,row in enumerate(rows):
            if row is None:
                for x in range(W*8): im.putpixel((x,y*8+4),170)
                continue
            for t,r in enumerate(row):
                for yy in range(8):
                    for xx in range(8):
                        if r[yy]>>(7-xx)&1: im.putpixel((t*8+xx,y*8+yy),0)
        return im
    ims=[render(m['bank'],m['addr']) for m in M]
    sel=range(len(ims))
    sh=[ims[i] for i in sel]
    canvas=Image.new('L',(max(i.width for i in sh),sum(i.height+6 for i in sh)),255)
    y=0
    for i in sh: canvas.paste(i,(0,y)); y+=i.height+6
    canvas.save(OUT); print(canvas.size)
