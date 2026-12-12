"""Six-junction reduction and the nine-grid center check."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-sterile-sixteen-spokes-1250'))
from verify import outerS, fits, pq, fmt, crosses
from itertools import combinations,combinations_with_replacement,product
from collections import Counter

V=range(6)
def core(G=(),rest=tuple(combinations(V,2))):
    yield G
    for i,p in enumerate(rest):
        yield from core(G+(p,),[q for q in rest[i+1:] if set(p)&set(q) or crosses(p,q)])

O=outerS(5)
assert len(O)==167
A=[{i,(i+1)%6} for i in range(6)]+[set()]
Z=Counter()
matching=((0,3),(1,4),(2,5))
plus=((0,3),(1,4),(1,5),(2,5))
for E in core():
    if not E:continue
    req={pq((i+j)%6,(k+j)%6) for i,k in E if (k-i) in (2,3,4) for j in (0,-1)}
    N=[{x for x in V if pq(i,x) in E} for i in V]
    good=[N[i]&N[(i+1)%6] for i in V]+[set()]
    masks=[(G,M) for G,M in O if fits(G,M,A,good,req)]
    if not masks:
        Z['outer']+=1
        continue
    ok=any(not any(set(p)<=T for p in E) and all(len(N[u]&T)<=2 for u in set(V)-T)
           for T in map(set,combinations(V,4)))
    if ok:Z['independent four']+=1
    else:
        assert E in (matching,plus)
        Z[fmt(E)]+=1
        print('other inner mask',fmt(E),'outer rows',len(masks))
        if E==plus:
            assert masks==[(((0,3),(0,4),(1,4),(1,5),(2,5),(2,6),(3,6)),
                            ((0,2),(0,5),(1,6),(3,5),(4,6)))]
print('nonempty six-site masks:',sorted(Z.items()))
assert sum(Z.values())==599 and Z['independent four']==89

# Batch 1216 grid check with an explicit center, distinguished from all
# reductions of noncentral candidates by its non-old radius.
n,p=9,1009
assert all(p%i for i in range(2,p))
w=next(t for t in range(2,p) if pow(t,n,p)==1 and all(pow(t,k,p)!=1 for k in range(1,n)))
grid=[(pow(w,i,p),pow(w,-i,p)) for i in range(n)]
def dis(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
D=set(dis(grid[0],u) for u in grid[1:])
assert len(D)==4 and 0 not in D and 1 not in D
Q=set()
for a,b,c in combinations(grid,3):
    m,h=b[1]-a[1],b[0]-a[0]
    q,s=c[1]-a[1],c[0]-a[0]
    inv=pow(m*s-h*q,-1,p)
    for x,y,z in product(D,repeat=3):
        U=(((x-y)*s-(x-z)*h)*inv%p,((x-z)*m-(x-y)*q)*inv%p)
        if U in grid:continue
        if dis(U,a)!=x:continue
        if len({dis(U,v) for v in grid}-D)<=3:Q.add(U)
assert (0,0) not in Q
surv=[L for L in combinations_with_replacement(Q|{(0,0)},3)
      if len({dis(a,b) for a,b in combinations(grid+list(L),2)}-D)<=3]
assert surv==[((0,0),)*3]
print('nine-grid residues before center:',len(Q),'triples after center:',surv)

