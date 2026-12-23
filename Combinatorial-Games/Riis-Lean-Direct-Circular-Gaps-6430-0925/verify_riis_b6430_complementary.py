#!/usr/bin/env python3
"""Independent exact integer B6430 arithmetic. Run in source-packet directory."""
from pathlib import Path
import bisect
import re

P = 2**300
DD = 2**60
AF = 49529755329949340511
M = 1609

def cd(n, d):
    return (n+d-1)//d

def logratio(n, d, terms=100):
    # 2*atanh((n-d)/(n+d)); outward scaled integer series bounds.
    x, y = n-d, n+d
    lo, hi = P*x//y, cd(P*x,y)
    s, t = 0, 0
    for j in range(terms):
        s += lo//(2*j+1)
        t += cd(hi,2*j+1)
        lo, hi = lo*x*x//(y*y), cd(hi*x*x,y*y)
    return 2*s, 2*(t+cd(hi*y*y,y*y-x*x))

lb, hb = logratio(16,15)
l2, h2 = logratio(2,1)
assert AF*hb <= 4*l2*DD and 4*h2*DD <= (AF+1)*lb

def catalog(t):
    master = Path(f'RiisDirectCatalogT{t}GroupedFormal.lean').read_text()
    v = list(map(int,re.search(r'def values\s*:\s*List Int\s*:=\s*\[(.*?)\]',master,re.S).group(1).split(',')))
    rows = []
    for f in sorted(Path('.').glob(f'RiisDirectCatalogT{t}GroupedG*.lean')):
        rows.extend(tuple(map(int,k)) for k in re.findall(r'⟨(\d+),(\d+),(\d+)⟩',f.read_text()))
    expected = {(z,o) for z in range(1,11*t+1) for o in range(1,t//4+1) if 16**(z+o)<=2**t*15**z}
    assert len(rows)==len(expected) and {(z,o) for z,o,r in rows}==expected
    assert [0]+sorted(r for z,o,r in rows)==v
    assert all(x<y for x,y in zip(v,v[1:])) and 0==v[0]<v[-1]<DD
    for z,o,r in rows:
        # -log(1-x/y); positive-power series with rigorous remainder.
        x,y=15**z,16**(z+o)
        assert 16*x<=y
        lo,hi=P*x//y,cd(P*x,y)
        s,t1=0,0
        for j in range(1,101):
            s+=lo//j
            t1+=cd(hi,j)
            lo,hi=lo*x//y,cd(hi*x,y)
        t1+=cd(hi*y,y-x)
        assert r*hb<=DD*s and DD*t1<=(r+1)*lb, (z,o,r)
    print('CAT',t,'rows',len(rows),'representatives',len(v),'all exact tags and floors PASS')
    return v

A=catalog(26)
B=catalog(35)
s=Path('RiisDirectStage6430CFTwoData.lean').read_text()
for letter,v in [('a',A),('b',B)]:
    chunks=re.findall(r'def '+letter+r'(\d+):List Int:=\[(.*?)\]',s,re.S)
    x=[int(i) for j,k in sorted(chunks,key=lambda z:int(z[0])) for i in k.split(',')]
    assert x==v
    print('literal CF blocks',letter,len(chunks),len(x),'PASS')

for E,g,bs in [(23,137438955083,[0]),(32,268437067,B)]:
    assert (g-M-2)*2**E==DD and g>=M+2
    best=DD
    witness=None
    checks=0
    n=len(bs)
    # Every possible m,a, with exact nearest circular neighbors of x.
    # Only equal a=b at m=0 is excluded; in that case use strict neighbors.
    for m in range(-M,M+1):
        shift=m*AF%DD
        for a in A:
            x=(a+shift)%DD
            left=bisect.bisect_left(bs,x)
            right=bisect.bisect_right(bs,x)
            if m==0 and left<right:
                if n==1: continue
                ids=((left-1)%n,right%n)
            else:
                ids=((left-1)%n,left%n)
            for i in ids:
                b=bs[i]
                dist=(x-b)%DD
                dist=min(dist,DD-dist)
                if dist<best:
                    best,witness=dist,(a,b,m)
            checks+=1
    assert best>=g,(best,g,witness)
    print('GATE',E,'shift-a cases',checks,'equivalent literal pairs',len(A)*len(bs)*(2*M+1)-len(set(A)&set(bs)),'exact min',best,'required',g,'margin',best-g,'at',witness,'PASS')

