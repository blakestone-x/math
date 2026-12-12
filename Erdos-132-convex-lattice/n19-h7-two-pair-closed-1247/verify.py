"""Replay all 312 raw alignments; each has a minimum-gap witness."""
from collections import Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-two-pair-alignments-1237'))
from incidence import R,fmt

def pq(i,j):return tuple(sorted((i,j)))

def witnesses(E,G,M):
    N=[[j for j in range(7) if pq(i,j) in G] for i in range(7)]
    assert all(1<=len(t)<=2 for t in N)
    V=[i for i in range(7) if len(N[i])==2]
    # Strict flanks and three-edge chords at most d.
    assert all(tuple(N[i]) not in G+M for i in V)
    assert sum(all(len(N[j])==1 for j in N[i]) for i in V)<=1
    for i,j in G:
        if i in V and j in V:
            a=next(k for k in N[i] if k!=j)
            b=next(k for k in N[j] if k!=i)
            assert len(set((a,i,j,b)))==4 and pq(a,b) not in G
    out=[]
    for i in V:
        a,b=N[i]
        if b!=a+1:continue
        # X=B_b has contacts a,b. Y=B_y has contact i but not a,b.
        for y in (i,i+1):
            if y==b or pq(y,b) not in E:continue
            if any(y in (v,v+1) for v in (a,b)):continue
            out.append((i,a,b,y))
    return out

counts=Counter()
for idx,(E,G,M) in enumerate(R,1):
    W=witnesses(E,G,M)
    counts[len(W)]+=1
    if '--ledger' in sys.argv:print(idx,fmt(E),'|',fmt(G),'|',fmt(M),'|',W)
    assert W
print('witnesses per row / rows:',sorted(counts.items()))
print('rows covered:',sum(counts.values()),'of',len(R))
assert len(R)==312 and min(counts)>0

