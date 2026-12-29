"""Exact supplementary orbit-fibre and binary Fourier checks, Python 3."""
from itertools import product, combinations
from collections import Counter
from math import comb

def add(a,b,q):
    return (a^b) if q==4 else (a+b)%q

def mul(a,b,q):
    if q!=4: return a*b%q
    v=0
    while b:
        if b&1: v^=a
        b>>=1
        a<<=1
        if a&4: a^=7
    return v

def vm(v,c,q): return tuple(mul(x,c,q) for x in v)
def va(v,w,q): return tuple(add(x,y,q) for x,y in zip(v,w))
def rank(rows,n,q):
    s={tuple([0]*n)}
    r=0
    for v in rows:
        if v not in s:
            s={va(x,vm(v,c,q),q) for x in s for c in range(q)}
            r+=1
    return r

def dot(a,b,q):
    z=0
    for x,y in zip(a,b): z=add(z,mul(x,y,q),q)
    return z

def cnt(n,k): return comb(n,k) if 0<=k<=n else 0

checks=0
for q,n in [(2,2),(2,3),(2,4),(3,3),(4,3)]:
    allv=list(product(range(q),repeat=n))
    for a in range(1,min(2,n)+1):
        for b in range(1,min(2,n)+1):
            fibers=Counter(tuple(x for v in yy for x in v[:a])
                           for yy in product(allv,repeat=b) if rank(yy,n,q)==b)
            for H in product(range(q),repeat=a*b):
                r=rank([H[j*a:(j+1)*a] for j in range(b)],a,q)
                m=n-a
                expected=q**(r*m)
                for j in range(b-r): expected*=q**m-q**j
                assert fibers[H]==expected,(q,n,a,b,H,expected,fibers[H])
                checks+=1
print('Exact full-rank cross-pairing fibers:',checks)

check2=0
for n in range(2,31):
    for w in range(1,n):
        pairs=min(w,n-w)
        for l in range(1,n):
            signed=sum((-1)**j*cnt(w,j)*cnt(n-w,l-j) for j in range(l+1))
            unsplit=sum(cnt(pairs,j)*cnt(n-2*pairs,l-2*j) for j in range(pairs+1))
            assert abs(signed)<=unsplit,(n,w,l)
            check2+=1
print('Exact binary split-pair bounds:',check2)

# Explicit group orbit classification in small binary dimension:
q,n=2,3
vs=[x for x in product(range(q),repeat=n) if any(x)]
bases=[x for x in product(vs,repeat=n) if rank(x,n,q)==n]
def image(G,v):
    return tuple(sum(G[i][j]*v[j] for j in range(n))%2 for i in range(n))
def Gv(columns,v):
    return tuple(sum(columns[j][i]*v[j] for j in range(n))%2 for i in range(n))
def GinvT(columns,v):
    return next(z for z in product(range(q),repeat=n) if tuple(dot(z,c,q) for c in columns)==v)
orbitchecks=actions=0
for a in (1,2):
    for b in (1,2):
        xs=[x for x in product(vs,repeat=a) if rank(x,n,q)==a]
        ys=[y for y in product(vs,repeat=b) if rank(y,n,q)==b]
        groups={}
        for x in xs:
            for y in ys:
                H=tuple(dot(v,u,q) for v in x for u in y)
                groups.setdefault(H,set()).add((x,y))
        for H,pairs in groups.items():
            x,y=next(iter(pairs))
            orbit={(tuple(Gv(g,v) for v in x),tuple(GinvT(g,u) for u in y)) for g in bases}
            assert orbit==pairs
            orbitchecks+=1;actions+=len(bases)
print('Binary cross orbit classes:',orbitchecks,'group actions:',actions)
