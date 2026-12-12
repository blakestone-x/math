"""Independent gap census for h=15 with a unique branching vertex."""
from itertools import combinations_with_replacement
from collections import Counter
from pathlib import Path
import json

def edge(x,y): return tuple(sorted((x%15,y%15)))
def canon(U):
    return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U))
               for a in range(15) for s in (-1,1))
data=json.loads(Path('masks.json').read_text())
for arms in (2,):
    cross=6-arms
    active=1+arms+2*cross
    L=[(0,i) for i in range(cross+1,cross+arms+1)]
    L.extend((i,i+cross+arms) for i in range(1,cross+1))
    retained=set()
    all_types=set()
    for pts in combinations_with_replacement(range(active),15-active):
        gaps=Counter(pts)
        A=[0]
        for j in range(active-1): A.append(A[-1]+1+gaps[j])
        U=set(edge(A[x],A[y]) for x,y in L)
        C=canon(U)
        all_types.add(C)
        valid=True
        for x,y in U:
            if min(y-x,15-y+x)<5:
                valid=False
                break
            if (x-y)%15==5:x,y=y,x
            if (y-x)%15==5 and (edge(x,y+1) not in U or edge(x-1,y) not in U):
                valid=False
                break
        if valid:retained.add(C)
    reference=set()
    for r in data:
        U=r['U']; V=set(sum(U,[]))
        if len(V)==active and max(sum(x in e for e in U) for x in V)==arms:
            reference.add(canon(U))
    assert reference==retained
    assert len(retained)=={2:305,3:175}[arms]
    print(f'PASS {active} active, one center with {arms} arms: {len(all_types)} gap orbits; {len(retained)} admissible',flush=True)
