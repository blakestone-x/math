from collections import Counter
from itertools import combinations
from fractions import Fraction
from math import comb

def C(n,k): return comb(n,k) if 0<=k<=n else 0
def mul(p,q):
    r=Counter()
    for i,pi in p.items():
        for j,qj in q.items(): r[i+j]+=pi*qj
    return r

A={}; B={}
for r in range(1,5):
    for c in range(1,5):
        A[r,c]=Counter({k:sum((-1)**(r-i+c-j)*C(r,i)*C(c,j)*C(i*j,k)
                            for i in range(r+1) for j in range(c+1))
                        for k in range(r*c+1)})
        B[r,c]=A[r,c].copy()
        for i in range(1,r):
            for j in range(1,c): B[r,c].subtract(mul(B[i,j],A[r-i,c-j]))

def expectation(n, profile):
    return sum((Fraction(C(n,k)-profile[k],C(n-1,k))
                for k in range(n)), Fraction())

total=0
for a,b in [(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]:
    V=[(x,y) for x in range(a) for y in range(b)]
    E=[(v,w) for v,w in combinations(V,2) if sum(abs(x-y) for x,y in zip(v,w))==1]
    N=len(V); masks=[]
    for elems in [[(v,) for v in V],E,[(v,) for v in V]+E]:
        d=[[min(sum(abs(x-y) for x,y in zip(s,v)) for v in e) for s in V] for e in elems]
        masks.append({sum((x==y)<<i for i,(x,y) in enumerate(zip(u,v)))
                      for u,v in combinations(d,2)})
    diagmasks=[sum((((x<=i)==(y<=j)) if d else ((x<=i)!=(y<=j)))<<k
                   for k,(x,y) in enumerate(V))
                for i in range(a-1) for j in range(b-1) for d in (0,1)]
    actual=[Counter() for _ in range(3)]
    for s in range(1<<N):
        W=[v for k,v in enumerate(V) if (s>>k)&1]
        diag=any(s&~m==0 for m in diagmasks)
        line=not W or any(all(v[i]==p for v in W)
                          for i,z in [(0,a),(1,b)] for p in range(1,z-1))
        bound=bool(W) and {0,a-1}<={v[0] for v in W} and {0,b-1}<={v[1] for v in W}
        expected=[not diag and not line,not diag and not line,not diag and bound]
        observed=[not any(s&~m==0 for m in M) for M in masks]
        assert expected==observed,(a,b,W,expected,observed)
        for i,ok in enumerate(observed):
            if ok: actual[i][s.bit_count()]+=1
    p,m=Counter(),Counter()
    for r in range(2,a+1):
        for c in range(2,b+1):
            w=C(a-2,r-2)*C(b-2,c-2)
            w0=C(a-2,r-2)*C(b,c)+C(a,r)*C(b-2,c-2)-w
            q=B[r,c].copy(); q.update(B[r,c]); q.subtract(A[r,c])
            for k,v in q.items(): p[k]+=v*w0; m[k]+=v*w
    for c in range(2,b+1): p[c]+=2*C(b-2,c-2)
    for r in range(2,a+1): p[r]+=2*C(a-2,r-2)
    assert actual[0]==p==actual[1] and actual[2]==m
    total+=1<<N
    print(a,b,'PASS subsets',1<<N,'standard/edge',expectation(N,p),'mixed',expectation(N,m))
print('TOTAL',total,'PASS')
