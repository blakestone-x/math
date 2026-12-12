"""Layer-cap intersection for the 20 unscored edge-0 seams of row 33."""
from math import comb,factorial
from pathlib import Path
import sys
T=6_617_973_188
CUTS=(3,4,5,6,7,9,10,14,15,17,18,19,21,22,23,24,25,26,27,28)
INCUM=(20,12)
WORDS={(c,32-c) for c in CUTS}

def load(p):
    return [tuple(map(int,l.split())) for l in p.read_text().splitlines()]

def input_rows(unique,paired,scored):
    fringe=load(unique/'remaining-21.tsv')
    assert len(fringe)==21 and all(e==0 and (c+g)%32==0 and u>=T for c,g,e,u in fringe)
    assert {row[:2] for row in fringe}==WORDS|{INCUM}
    assert any(row==(20,12,0,T) for row in fringe)
    baseline={(c,g):u for c,g,e,u in fringe if (c,g)!=INCUM}
    one,two=({(c,g):(s,v) for c,g,s,*v in load(d/f)}
        for d,f in ((scored,'survivor-tails.txt'),(paired,'tail-k15.txt')))
    out=[]
    for c,g in sorted(WORDS):
        p,v=one[c,g]
        q,w=two[c,g]
        assert p==q and len(v)==len(w)==33
        assert all(0<=x<=comb(32,j) and 0<=y<=comb(32,j)
                   for j,(x,y) in enumerate(zip(v,w)))
        z=[min(x,y,(min(j,g)-max(0,j-(32-g))+1)*factorial(j))
           for j,(x,y) in enumerate(zip(v,w))]
        assert p+sum(z)<=baseline[c,g]
        out.append((c,g,p,*z))
    return out,baseline

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    assert len(sys.argv)==4
    rows,_=input_rows(*map(Path,sys.argv[1:]))
    for row in rows:print(*row)
