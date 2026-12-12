"""Derive independent per-layer cap intersections for the seven off-edge-0 words."""
from hashlib import sha256
from math import comb,factorial
from pathlib import Path
import sys
T=6_617_973_188
MONO_OLD=3_244_018_303
BOUND=32
TARGET={(1,19),(19,14),(20,11),(20,13),(21,10),(21,12),(31,21)}
PIN_20='113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e'

def load(p):
    return [tuple(map(int,l.split())) for l in p.read_text().splitlines()]

def input_rows(paired,scored):
    p=[tuple(r) for r in load(paired/'remaining-28.tsv')]
    assert len(p)==len({(c,g) for c,g,e,u in p})==28
    assert {row[:2] for row in p if row[2]!=0}==TARGET
    assert (20,12,0,T) in p and all((c+g)%32==e and u>=T for c,g,e,u in p)
    baseline={(c,g):u for c,g,e,u in p if e!=0}
    one,paired_caps=({(c,g):(s,v) for c,g,s,*v in load(d/f)}
        for d,f in ((scored,'survivor-tails.txt'),(paired,'tail-k15.txt')))
    a=(scored/'exact-20-12.txt').read_bytes()
    assert sha256(a).hexdigest()==PIN_20
    x,y,z=a.decode().split('|')
    assert x.strip()==f'cut=20 gap=12 exact=1 score={T}'
    assert sum(map(int,y.split()))==T and z.split()[0]==f'old={MONO_OLD}'
    old=tuple(map(int,z.split()[1:]))
    assert len(old)==32 and sum(old)==MONO_OLD
    P=(1,)+old+(0,)
    out=[]
    for k in sorted(TARGET):
        c,g=k
        s,v=one[k]
        b,w=paired_caps[k]
        assert b==s and len(v)==len(w)==33
        assert all(0<=x<=comb(32,j) and 0<=y<=comb(32,j)
                   for j,(x,y) in enumerate(zip(v,w)))
        z=[]
        for j,(x,y) in enumerate(zip(v,w)):
            R=min(j,g)-max(0,j-(32-g))+1
            cap=min(x,y,R*factorial(j))
            if c==20:cap=min(cap,R*P[j],(j+1)*P[j]-P[j+1])
            z.append(cap)
        u=MONO_OLD if c==20 else s
        assert min(z)>=0 and u+sum(z)<=baseline[k]
        out.append((c,g,u,*z))
    return out,baseline,P

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    assert len(sys.argv)==3
    rows,*_=input_rows(*map(Path,sys.argv[1:]))
    for row in rows:print(*row)
