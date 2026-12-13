"""Independent diagnostics for 2234: both-tree words and mutual unit-flank cycles."""
from itertools import product, combinations
from math import gcd
from collections import Counter
words=0
cycles=Counter()
for a in range(4,17):
 for b in range(a-3):
  for u in product((0,1),repeat=a-4):
    # start each half-period at a jump; one more B after b single steps
    i,j=0,2+sum(u)
    sep=j
    seq=[(i,j)]
    for s in (*u[:b],2,*u[b:]):
        i+=int(s!=0);j+=int(s!=1)
        seq.append((i,j))
    assert i+1==sep and j+1==a
    D=[set() for x in range(a)]
    for x,y in seq:D[x].add(y);D[y].add(x)
    words+=1
    first=[];last=[]
    inn=set()
    for x in range(a):
        arow=sorted(y if y>x else y+a for y in D[x])
        assert arow==list(range(arow[0],arow[-1]+1))
        for y in arow[1:-1]:
            assert len(D[y%a])==1
            inn.add(y%a)
        first.append((arow[0]-1)%a)
        last.append((arow[-1]+1)%a)
    active=[x for x in range(a) if x not in inn]
    assert all(len(D[x]-inn) in (1,2) for x in active)
    assert sum(not (D[x]&D[y]) for x,y in zip(active,active[1:]+active[:1]))==4
    # A cycle in a subgraph of the reciprocal unit-flank graph
    # must already be an entire component, both degrees saturated.
    cand=[{first[x],last[x]}-{x} for x in range(a)]
    V=[{y for y in cand[x] if x in cand[y]} for x in range(a)]
    un=set(range(a))
    while un:
        start=un.pop(); L=[start]
        for x in L:
            for y in V[x]&un:
                L.append(y);un.remove(y)
        if not all(len(V[x])==2 for x in L):continue
        C=sorted(L)
        outside=set(range(a))-set(C)
        m=len(C);k=C.index(first[C[0]]);t=m-2*k-1
        cycles[m]+=1
        assert t in (0,1) and gcd(k,m)==1
        for s,x in enumerate(C):
            assert first[x]==C[(s+k)%m] and last[x]==C[(s-k)%m]
            assert len(D[x]&set(C))==t
        for h in (m//2,):
            if m%2==0:
                for j in range(m):assert C[(j+h-1)%m] in V[C[j]]
        gaps=[[(x+d)%a for d in range(1,(C[(s+1)%m]-x)%a)] for s,x in enumerate(C)]
        if t==0:
            assert all(gaps)
            owner={x:next(iter(D[x]&set(C))) for x in outside}
            for x in outside:assert len(D[x]&set(C))==1
            edges=set()
            for x,y in seq:
                if x in outside and y in outside:
                    assert owner[x] in V[owner[y]]
                    assert x in {(owner[y]+1)%a,(owner[y]-1)%a}
                    assert y in {(owner[x]+1)%a,(owner[x]-1)%a}
                    edges.add(frozenset([owner[x],owner[y]]))
            assert len(edges)==m-2
        else:
            h=m//2
            assert h%2==0 and len(outside)==h-2
            for j,v in enumerate(gaps):
                assert len(v)<=1 and not (v and gaps[(j+h)%m])
                if v:assert D[v[0]]=={C[(j+h)%m],C[(j+h+1)%m]}
print('two-tree half-words',words)
print('abstract reciprocal cycle sizes',sorted(cycles.items()))
# square coordinates in 1/2 Z[sqrt(3)]: (2x,2y), each entry rational+radical
F=((0,0),(2,0),(2,2),(0,2))
S=[((x,0),(y,0)) for x,y in F]+[((1,0),(0,1)),((2,-1),(1,0))]
def dist(U,V):
    x=y=0
    for (a,b),(c,d) in zip(U,V):
        x+=(a-c)**2+3*(b-d)**2;y+=2*(a-c)*(b-d)
    return x,y
M=Counter(dist(X,Y) for X,Y in combinations(S,2))
assert M=={(8,0):2,(4,0):8,(8,-4):5}
# 2-sqrt3 < (2-sqrt2)^2 iff 4+sqrt3 >4sqrt2 iff 8sqrt3>13
assert 8**2*3>13**2
print('4 times squared square-example distances as a+b sqrt(3)',sorted(M.items()))
