"""Independent exact small weighted seed-order diagnostic, Python Fraction."""
from fractions import Fraction as F
from random import Random
from itertools import product
R=Random(20261230)
def integral(a):
    p=[F(1)]
    for z in a:
        nxt=[F(0)]*(len(p)+1)
        for i,c in enumerate(p):
            nxt[i]+=c
            nxt[i+1]-=c*z
        p=nxt
    return sum(c/F(i+1) for i,c in enumerate(p))
def order(A,b):
    n=len(A); V=set(range(n))
    D=[max(max(A[v].values(),default=F(0)),4*b[v]) for v in V]
    a=[{u:w/D[v] for u,w in A[v].items()} for v in V]
    C=[D[v]/(D[v]-2*b[v]) if A[v] else F(1) for v in V]
    use=[bool(A[v]) and C[v]*integral(a[v].values())<1 for v in V]
    def z(prefix):
        P=set(prefix); out=F(0); pos={v:i for i,v in enumerate(prefix)}
        for v in V:
            if not use[v]: out+=1; continue
            q=F(1)
            for u,w in a[v].items():
                if u in P and (v not in P or pos[u]<pos[v]): q*=1-w
            if v not in P:q*=integral(w for u,w in a[v].items() if u not in P)
            out+=C[v]*q
        return out
    P=[]; init=z(P)
    while len(P)<n:
        before=z(P); v=min(V-set(P),key=lambda v:z(P+[v]))
        P.append(v); assert z(P)<=before
    assert z(P)<=init
    S=[]; seen=set()
    for v in P:
        if sum(w for u,w in A[v].items() if u in seen)<=2*b[v]:S.append(v)
        seen.add(v)
    assert len(S)<=z(P)
    return P,S
def valid(A,b,x):
    return all(sum(w for u,w in A[v].items() if x[u]!=x[v])<=b[v] for v in range(len(A)))
def decode(A,b):
    P,S=order(A,b); res=set()
    for f in product(range(2),repeat=len(S)):
        x=dict(zip(S,f)); ok=True; seen=set()
        for v in P:
            if v not in x:
                bad=[sum(w for u,w in A[v].items() if u in seen and x[u]!=c) for c in range(2)]
                choices=[c for c in range(2) if bad[c]<=b[v]]
                assert len(choices)<=1
                if not choices:ok=False;break
                x[v]=choices[0]
            seen.add(v)
        if ok and valid(A,b,x):res.add(tuple(x[i] for i in range(len(A))))
    return res
checks=0; cols=0
for n in range(1,7):
    for i in range(100):
        A=[{} for _ in range(n)]
        for u in range(n):
            for v in range(u+1,n):
                if R.randrange(3):
                    w=F(R.randrange(1,30),R.randrange(1,13)); A[u][v]=A[v][u]=w
        b=[F(R.randrange(0,13),R.randrange(1,7)) for _ in range(n)]
        brute={x for x in product(range(2),repeat=n) if valid(A,b,x)}
        got=decode(A,b); assert brute==got,(A,b,brute,got)
        checks+=1; cols+=2**n
print({'weighted_instances':checks,'brute_colorings':cols,'status':'all exact'})
