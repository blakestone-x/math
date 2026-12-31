from itertools import product
from random import Random
from math import prod
# Every vector row (a(z),b(z)) over F2[z] with degree <=2.
def mul(a,b):
    c=0
    while a:
        i=(a&-a).bit_length()-1
        c^=b<<i
        a^=1<<i
    return c
def rank(rows):
    nonzero=[r for r in rows if any(r)]
    if not nonzero:return 0
    a,b=nonzero[0]
    return 2 if any(mul(a,d)^mul(b,c) for c,d in nonzero[1:]) else 1
def bitrank(vecs):
    piv={}
    for x in vecs:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)
def hvecs(rows,k):
    for a,b in rows:
        for u in range(k+2):
            x=0
            for h in range(k):
                s=u-h
                if 0<=s<=2:x|=((a>>s)&1)<<(2*h);x|=((b>>s)&1)<<(2*h+1)
            yield x
checks=0
rows=list(product(range(8),repeat=2))
for R in product(rows,repeat=2):
    r=rank(R)
    for k in range(1,7):
        hr=bitrank(hvecs(R,k))
        assert r*k<=hr<=min(2*k,r*k+2*(2-r))
        if r==2: assert hr==2*k
        checks+=1
print('F2 Laurent rank / finite block subgroup bounds:',checks)
print('Explicit one-row / two-row ranks:',[(k,bitrank(hvecs([(1,2)],k)),bitrank(hvecs([(1,2),(2,1)],k))) for k in range(1,7)])

# Exact G=Z/4 x Z/2 subgroup and annihilator filtration.
# Character (a,b) paired by exponent a*x + 2*b*y modulo 4.
G=list(product(range(4),range(2)))
def add(v,w):return tuple((a+c)%m for (a,c,m) in zip(v,w,(4,2)* (len(v)//2)))
def pair(v,w):return sum((a*b*(1 if i%2==0 else 2)) for i,(a,b) in enumerate(zip(v,w)))%4
def subgroup(gens,k):
    H={tuple([0]*(2*k))}
    for g in gens:
        prev=list(H); cur=g
        while any(cur):
            H.update(add(x,cur) for x in prev)
            cur=add(cur,g)
    return H
def blockgen(rows,k):
    for row in rows:
        for u in range(k+len(row)-1):
            v=[]
            for h in range(k):
                s=u-h; v.extend(row[s] if 0<=s<len(row) else (0,0))
            yield tuple(v)
def layer(K,j):
    if j==0: return {(tuple(a%2 for a in x)) for x in K}
    if j==1:
        return {tuple((x[i]//2)%2 for i in range(0,len(x),2)) for x in K if all(x[i]%2==0 and x[i+1]==0 for i in range(0,len(x),2))}
    raise ValueError
rng=Random(42);checks=0
for _ in range(60):
    R=[[rng.choice(G) for _ in range(2)] for _ in range(2)]
    for k in range(1,4):
        gens=list(blockgen(R,k));H=subgroup(gens,k)
        K={tuple(y for pair0 in x for y in pair0) for x in product(G,repeat=k) if all(pair(tuple(y for pair0 in x for y in pair0),g)==0 for g in gens)}
        assert len(H)*len(K)==8**k
        assert len(K)==len(layer(K,0))*len(layer(K,1))
        checks+=1
print('Mixed Z4 x Z2 annihilator / primary filtration identities:',checks)
# Root visibility and multiplicity gcd for quadratic example, independent residue counts.
checks=0
for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
    r1=sum((n*n+1)%p==0 for n in range(p))
    r2=sum((n*n-2)%p==0 for n in range(p))
    assert r1==(2 if p%4==1 else 0)
    assert r2==(2 if p%8 in (1,7) else 0)
    checks+=1
print('Quadratic Chebotarev visibility checks:',checks)
print('PASS')
