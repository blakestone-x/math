"""One inner nonvertex and a sterile center: alignments before minimum tests."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-sterile-sixteen-spokes-1250'))
from verify import outerS,allsets,fits,pq,fmt

matching=tuple((i,i+4) for i in range(4))
O=outerS(5)
stats=Counter()
masks=set()
for E,C,good,req,missing in allsets():
    for G,M in O:
        if not fits(G,M,C,good,req):continue
        assert set(matching)<=set(E)
        if len(E)<=5:
            assert all(b-a in (3,4,5) for a,b in E)
            masks.add(tuple(E))
            stats[len(E)]+=1
            continue
        assert len(E)==6
        print('six edges:',fmt(E),'| missing:',missing,'|',fmt(G),'|',fmt(M))
        if C[2]&C[3]=={4}:
            assert (2,6) in G and (3,6) in G and (2,3) not in G
            assert (0,4) in E and 0 not in C[2]|C[3]
            stats['averaging']+=1
        else:
            assert all(p in G for p in [(0,3),(0,4),(1,4),(1,5)])
            assert all(p not in G+M for p in [(3,4),(0,1),(4,5),(1,3)])
            assert (0,5) in M
            assert C[3]&C[4]=={5} and C[0]&C[1]=={1} and C[4]&C[5]=={6}
            assert (1,5) in E and (1,6) in E
            stats['path']+=1
print('one nonvertex before minimum tests:',stats)
assert stats=={4:1154,5:599,'averaging':1,'path':2}
visits=0
for E in sorted(masks):
    for g in range(8):
        possible={v for v in range(8) if all(v in (i,j) or
            ((i<v<j)!=(i<=g<j)) for i,j in matching)}
        assert possible=={(g+4)%8,(g+5)%8}
        family=[set(T) for T in product(*matching) if not possible.intersection(T)
                and not any(set(p)<=set(T) for p in E)]
        assert family
        for T in family:
            visits+=1
            assert sum(sum(pq(x,y) in E for y in T)==1 for x in set(range(8))-T)>=3
            assert any(T^{z,(z+4)%8} in family for z in T)
print('remaining inner masks, transversal visits:',len(masks),visits)

