"""Reclassify batch 1250 directly, with a separate count after 1251."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-sterile-sixteen-spokes-1250'))
from verify import outerS,allsets,fits,status,pq,fmt
from incidence import canon8

matching=((0,4),(1,5),(2,6),(3,7))
extra=tuple(sorted(matching+((0,3),)))
for e in (4,5):
    O=outerS(e)
    rows=Counter()
    for E,C,good,req,missing in allsets():
        t=8-len(set.union(*C))
        for G,M in O:
            if not fits(G,M,C,good,req) or status(E,C,G,M,t)!='keep':continue
            mask=canon8(E)
            assert mask in (matching,extra)
            assert t==0
            rows[mask,bool(any(good))]+=1
    for mask in (matching,extra):
        print('e',e,fmt(mask),'after 1250 / after 1251:',
              sum(rows[mask,g] for g in (False,True)),rows[mask,False])
    assert sum(rows.values())=={4:827,5:290}[e]
    assert sum(rows[mask,False] for mask in (matching,extra))=={4:767,5:282}[e]

# Independent finite check of the matching argument on both fixed representatives.
for E in (matching,extra):
    for g in range(8):
        # gap after g. A chord to v can be R only if every nonincident
        # matching chord separates the gap from v.
        possible={v for v in range(8) if all(v in (i,j) or
            ((i<v<j)!=(i<=g<j)) for i,j in matching)}
        assert possible=={(g+4)%8,(g+5)%8}
        for rep in product(*matching):
            T=set(rep)
            if T&possible or any(set(p)<=T for p in E):continue
            if sum(sum(pq(x,y) in E for y in T)==1 for x in set(range(8))-T)>=3:break
        else:raise AssertionError((E,g))
        print('mask',fmt(E),'gap',g,'chosen',*rep)

