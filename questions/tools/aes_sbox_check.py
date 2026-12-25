import re, sys
# --- 1. FIPS 197 forward S-box, built from the definition, no table copied ---
def gmul(a,b):
    r=0
    while b:
        if b&1: r^=a
        a<<=1
        if a&0x100: a^=0x11B
        b>>=1
    return r
inv=[0]*256
for x in range(1,256):
    for y in range(1,256):
        if gmul(x,y)==1: inv[x]=y; break
def affine(b):
    r=0
    for i in range(8):
        bit = ((b>>i)&1) ^ ((b>>((i+4)%8))&1) ^ ((b>>((i+5)%8))&1) ^ ((b>>((i+6)%8))&1) ^ ((b>>((i+7)%8))&1) ^ ((0x63>>i)&1)
        r |= bit<<i
    return r
SBOX=[affine(inv[x]) for x in range(256)]
assert len(set(SBOX))==256, "not bijective"
assert (SBOX[0x00],SBOX[0x01],SBOX[0x53],SBOX[0xff])==(0x63,0x7c,0xed,0x16), "does not match FIPS 197 spot values"
print("S-box built from FIPS 197 definition: bijective, spot values 63 7c ed 16 OK")

# --- 2. parse the straight-line program ---
txt=open(sys.argv[1]).read()
def names(tag, n=8):
    m=re.search(r'^\s*'+tag+r':\s*(\S+)', txt, re.M)
    if not m: return None
    spec=m.group(1)
    if ':' in spec:
        a,b=spec.split(':')
        pre=re.match(r'^([A-Za-z_]+)', a).group(1)
        lo=int(a[len(pre):]); hi=int(b[len(pre):])
        return [f'{pre}{i}' for i in range(lo,hi+1)]
    return spec.split(',')
IN = names('Inputs'); OUT = names('Outputs')
if not IN or not OUT:
    hdr = txt.split('begin SLP')[0]
    toks = re.findall(r'\b([A-Za-z_]+)(\d+)\b', hdr)
    sys.exit('no Inputs/Outputs declaration')
if len(IN)!=8 or len(OUT)!=8: sys.exit(f'expected 8 in/8 out, got {len(IN)}/{len(OUT)}')
body=txt.split('begin SLP')[1].split('end SLP')[0] if 'begin SLP' in txt else txt
gates=[]; kinds={}
for line in body.splitlines():
    line=line.split('%')[0].strip()
    if not line: continue
    p=line.split()
    if len(p)!=4: sys.exit("unexpected line: "+line)
    k,out,a,b=p
    if k not in ('AND','XOR','XNOR'): sys.exit("gate outside {AND,XOR,XNOR}: "+k)
    kinds[k]=kinds.get(k,0)+1
    gates.append((k,out,a,b))
print(f"gates parsed = {len(gates)}  {kinds}  inputs={IN[0]}..{IN[-1]} outputs={OUT[0]}..{OUT[-1]}")

# --- 3. evaluate bit-sliced over all 256 inputs, both bit orders ---
MASK=(1<<256)-1
def run(msb_first):
    env={}
    for i in range(8):
        bit = 7-i if msb_first else i
        col=0
        for x in range(256):
            if (x>>bit)&1: col |= 1<<x
        env[IN[i]]=col
    for k,out,a,b in gates:
        A,B=env[a],env[b]
        env[out] = (A&B) if k=='AND' else (A^B) if k=='XOR' else (~(A^B))&MASK
    got=[0]*256
    for i in range(8):
        bit = 7-i if msb_first else i
        col=env[OUT[i]]
        for x in range(256):
            if (col>>x)&1: got[x] |= 1<<bit
    return got
for name,msb in (("MSB-first (x0 = bit 7)",True),("LSB-first (x0 = bit 0)",False)):
    got=run(msb)
    bad=[x for x in range(256) if got[x]!=SBOX[x]]
    if not bad: print(f"  {name}: MATCHES the FIPS 197 S-box on all 256 inputs")
    else: print(f"  {name}: {len(bad)}/256 mismatch, first at x=0x{bad[0]:02x} (got 0x{got[bad[0]]:02x}, want 0x{SBOX[bad[0]]:02x})")
