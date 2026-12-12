"""Replay the good-center split of the batch 1250 residuals."""
from collections import Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-sterile-sixteen-spokes-1250'))
from verify import outerS,allsets,fits,status,pq,fmt

for e in (4,5):
    O=outerS(e)
    rows=Counter()
    for E,C,good,req,missing in allsets():
        t=8-len(set.union(*C))
        for G,M in O:
            if not fits(G,M,C,good,req) or status(E,C,G,M,t)!='keep':continue
            assert t==0
            if not any(good):
                rows['kept']+=1
                continue
            N=[{j for j in range(7) if pq(i,j) in G} for i in range(7)]
            assert all(N[i]-{6} for i in range(6) if good[i])
            assert fmt(G) in ('03 14 25 26','03 14 25 36','03 14 25 26 36')
            if len(G)==5:
                candidates=[i for i in range(6)
                            if all(pq(i,j) in G+M for j in N[6])
                            and all(pq(6,j) in G+M for j in N[i])]
                assert len(candidates)<=1
            rows[fmt(G)]+=1
            if '--good' in sys.argv:print(e,missing,fmt(E),'|',fmt(G),'|',fmt(M),'|',good)
    print('good-center split, e =',e,sorted(rows.items()))
    assert sum(rows.values())=={4:827,5:290}[e]
    assert rows['kept']=={4:767,5:282}[e]

