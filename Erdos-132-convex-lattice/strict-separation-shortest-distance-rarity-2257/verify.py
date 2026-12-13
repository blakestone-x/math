"""Finite ledger and graph diagnostics only."""
from itertools import combinations

checked=0
for a in range(2,41):
    for q in range(a//2+1):
        for L in range(a-1):
            for v in range(a-2*q+1):
                # i+lambda is most adverse at equality in (4).
                cap=v+q-L
                if cap>0:
                    assert 2*cap<=a+v-2*L
                    checked+=1
print("ledger caps",checked)
for c in range(2,7):
    for i in range(c):
        assert (i if i<=2 else 3*i-6)<=c+i-2
for a in range(2,8):
    V=range(a)
    edges=list(combinations(V,2))
    surviving=peak=0
    for m in (a-1,a):
        for E in combinations(edges,m):
            g=[0]*a
            for x,y in E:
                g[x]|=1<<y
                g[y]|=1<<x
            if not all(g): continue
            # No four-cycle; no two induced independent edges.
            if any((g[x]&g[y]).bit_count()>=2 for x,y in edges): continue
            if any(not ((g[x]|g[y])&((1<<z)|(1<<w)))
                   for (x,y),(z,w) in combinations(E,2)): continue
            c=a-sum(max(0,sum((g[y]>>x)&1 for y in V if g[y].bit_count()==1)-1) for x in V)
            assert c<=(4 if m==a-1 else 6)
            surviving+=1
            peak=max(peak,c)
    print("active",a,"surviving",surviving,"peak",peak)
