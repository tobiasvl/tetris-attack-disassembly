"""List graphics/tilemap blocks loaded by Tetris Attack's RLE decompressors and far-copy routine."""
import re, glob, json
import os
D=os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '')
ROM=open(D+'input/Tetris Attack (U) (V1.0) [M][!].gb','rb').read()
# entry point (bank, addr) -> (kind, how bank is chosen, fixed bc, fixed de)
ENTRY={
 (0,0x043B):('RLE','mbc',None,None),
 (0,0x0458):('PLANAR','mbc',0x8000,0x9800),
 (0,0x045E):('PLANAR','mbc',None,None),
 (3,0x6742):('PLANAR','d532',None,None), (0x0C,0x46CC):('PLANAR','d532',None,None),
 (3,0x6756):('RLE','d532',None,None),    (0x0C,0x46B8):('RLE','d532',None,None),
 (3,0x689B):('COPY','d532',None,None),   (0x0C,0x6499):('COPY','d532',None,None),
 (0x11,0x7E52):('PLANAR','mbc',0x8800,0x8C00), (0x11,0x7E5B):('PLANAR','mbc',0x8400,0x8800),
 (0x11,0x7E64):('PLANAR','mbc',0x8CF0,0x8E80), (0x11,0x7E6D):('PLANAR','mbc',0x8E80,0x9150),
}
NAMES={'DecompressRLE':(0,0x043B),'DecompressPlanarRLE_AllTiles':(0,0x0458),'DecompressPlanarRLE':(0,0x045E)}
SKIP={(0,a) for a in range(0x043B,0x04A4)}|{(0,a) for a in range(0x20FF,0x2310)}|{(0x11,a) for a in range(0x7E52,0x7E76)}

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
def off(b,a): return a if a<0x4000 else b*0x4000+a-0x4000
def unrle(o):
    out=0; s=o
    while True:
        c=ROM[o]; o+=1
        if c==0: return out,o-s
        if c&0x80: n=c&0x7f; out+=n; o+=n
        else: out+=c; o+=1
LABEL=re.compile(r'^(\w+):')
def normalize(l):
    """Read the hack-build macros (macros.asm) as the instructions they are in the normal build."""
    l=re.sub(r'^(\s+)ld_hl_asset (\w+)', lambda m: (m[1]+'ld   hl, '+m[2]).ljust(len(m[0])), l)
    return re.sub(r'^(\s+)decompress_ref (call|jp), (\w+)', lambda m: (m[1]+m[2]+' '+m[3]).ljust(len(m[0])), l)
def walk_hl(lines, i):
    """Walk back from line i: (hl, labels passed before hl was set, whether hl was found)"""
    hl=None; labels=[]; j=i-1; n=0
    while j>=0 and n<40:
        lm=LABEL.match(lines[j])
        if lm and hl is None: labels.append(lm[1])
        mm=INS.match(lines[j]); j-=1
        if not mm: continue
        n+=1; op,arg=mm[1],mm[2]
        if op in('ret','reti') or (op in('jp','jr') and ',' not in arg): break
        if op=='ld' and hl is None:
            if imm16(arg,'hl') is not None: hl=imm16(arg,'hl'); break
            elif re.match(r'(hl|h|l),',arg): hl='?'; break
    return hl, labels
sites=[]; unresolved=[]
for f in sorted(glob.glob(D+'bank_*.asm')):
    fb=int(f[-7:-4],16); lines=[normalize(l) for l in open(f).read().split('\n')]
    for i,l in enumerate(lines):
        m=INS.match(l)
        if not m or m[1] not in('call','jp','jr'): continue
        tgt=next((v for k,v in NAMES.items() if re.search(rf'\b{k}$',m[2])),None)
        if tgt is None:
            t=re.search(r'_([0-9A-F]{3})_([0-9A-F]{4})\b',m[2])
            if not t: continue
            tgt=(int(t[1],16),int(t[2],16))
        here=(fb,int(m[3],16))
        if tgt not in ENTRY or here in SKIP: continue
        kind,bsel,bc,de=ENTRY[tgt]; hl=bank=None; st=None
        j=i-1; n=0
        while j>=0 and n<40:
            mm=INS.match(lines[j]); j-=1
            if not mm: continue
            n+=1; op,arg=mm[1],mm[2]
            if op in('ret','reti') or (op in('jp','jr') and ',' not in arg): break
            if op!='ld': continue
            if hl is None and imm16(arg,'hl') is not None: hl=imm16(arg,'hl')
            elif hl is None and re.match(r'(hl|h|l),',arg): hl='?'
            if bc is None and imm16(arg,'bc') is not None: bc=imm16(arg,'bc')
            if de is None and imm16(arg,'de') is not None: de=imm16(arg,'de')
            want='[$2100], a' if bsel=='mbc' else '[$D532], a'
            if bank is None and arg==want: st='pending'; bank='?'
            elif st=='pending':
                st=None
                if imm8bank(arg,'a') is not None: bank=imm8bank(arg,'a')
        if bank is None: bank=fb if (fb and bsel=='mbc') else '?'
        site=f'{fb:02X}:{here[1]:04X}'
        if not(isinstance(bank,int) and isinstance(hl,int)):
            unresolved.append((site,kind,bank,hl)); continue
        sites.append(dict(site=site,kind=kind,bank=bank,addr=hl,bc=bc,de=de))
        # Code that sets hl and jumps to a label between here and the ld hl above
        # (e.g. a list of 'ld hl, $XXXX / jr shared_load') loads more blocks.
        if bsel=='mbc' and fb:
            _, labels = walk_hl(lines, i)
            for k,l2 in enumerate(lines):
                m2=INS.match(l2)
                if not m2 or m2[1] not in ('jr','jp') or m2[2].split(',')[-1].strip() not in labels: continue
                hl2,_=walk_hl(lines, k)
                if isinstance(hl2,int):
                    sites.append(dict(site=f'{fb:02X}:{int(m2[3],16):04X}',kind=kind,bank=bank,addr=hl2,bc=bc,de=de))
blocks={}
for s in sites:
    key=(s['bank'],s['addr'])
    b=blocks.setdefault(key,dict(kind=s['kind'],callers=[],dests=set()))
    assert b['kind']==s['kind'],(key,b['kind'],s['kind'])
    b['callers'].append(s['site'])
    if s['kind']=='COPY': b['clen']=b['raw']=s['de']
    else: b['raw'],b['clen']=unrle(off(*key))
    if s['bc'] is not None:
        b['dests'].add(f"{s['bc']:04X}" + (f"-{s['de']:04X}" if s['kind']=='PLANAR' and s['de'] is not None else ''))
print(f'{len(sites)} resolved call sites, {len(blocks)} distinct blocks')
for u in unresolved: print('UNRESOLVED',u)
print(f'\n{"block":8} {"kind":6} {"len":>6} {"unpacked":>8}  {"dest":11} next    callers')
keys=sorted(blocks)
for idx,(bk,a) in enumerate(keys):
    b=blocks[(bk,a)]; end=a+b['clen']
    nxt=keys[idx+1] if idx+1<len(keys) else None
    gap='' if not nxt or nxt[0]!=bk else ('adj' if nxt[1]==end else f'+{nxt[1]-end:X}' if nxt[1]>end else 'OVERLAP')
    print(f'{bk:02X}:{a:04X}  {b["kind"]:6} ${b["clen"]:04X} ${b["raw"]:04X}    {",".join(sorted(b["dests"])) or "?":11} {gap:7} {" ".join(b["callers"])}')
json.dump([dict(bank=k[0],addr=k[1],**{**v,'dests':sorted(v['dests'])}) for k,v in sorted(blocks.items())],open(os.path.join(D,'tools','blocks.json'),'w'),indent=1)
