"""Audit the charging inequality, including both marks on a bare two-run."""
from itertools import product
from collections import Counter

def test(h):
    counts=Counter()
    for occupied in product((0,1),repeat=h):
        j=sum(occupied)
        if j in (0,h):
            counts[0,0]+=1
            continue
        starts=[i for i in range(h) if occupied[i] and not occupied[i-1]]
        runs=[]
        for i in starts:
            k=1
            while occupied[(i+k)%h]:k+=1
            runs.append(tuple((i+t)%h for t in range(k)))
        ends=sorted({v for run in runs for v in (run[0],run[-1])})
        arcs=[i for i in range(h) if occupied[i] and occupied[(i+1)%h]]
        for smooth in product((0,1),repeat=len(arcs)):
            split=dict(zip(arcs,smooth))
            r=sum(len(u)==1 or len(u)==2 and not split[u[0]] for u in runs)
            assert r<=h-j
            for marks in product((0,1),repeat=len(ends)):
                M={v for v,x in zip(ends,marks) if x}
                lost={(i,side*split[i]) for i in arcs for side in (0,1)
                      if (i+side)%h in M}
                assert len(M)-len(lost)<=r
                counts[len(M),len(lost)]+=1
    return sum(counts.values())
for h in range(3,11):
    print('h, cases:',h,test(h))
