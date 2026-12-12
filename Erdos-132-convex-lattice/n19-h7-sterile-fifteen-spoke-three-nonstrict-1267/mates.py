"""Opposite-mate test; arithmetic adapted from batch 1237."""

from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import json

def load(name, digest):
    raw = Path(name+'.json').read_bytes().strip()+b'\n'
    assert sha256(raw).hexdigest() == digest
    return json.loads(raw)

from itertools import product
from math import floor,ceil
import sympy as sp

P=load("L9","178a911e9e6c6d8c8676cf7dadce14c7b32abdcf5a310baae656102b318160f4")["patterns"]
S=load("solutions9","0217a265a06c2a39d060db613671181ed2f93bf828277efe4052f43e511fb31a")["by_pattern"]
assert len(P)==len(S)==635
assert [i for i,r in enumerate(S) if r.get("flexible")]==[124,520]
V=range(9)
pairs=list(combinations(V,2))
@lru_cache(None)
def roots(f):
    t=sp.symbols('t')
    poly=sp.Poly(sum(sp.Rational(v)*t**i for i,v in enumerate(f)),t)
    return [(F(a),F(b)) for (a,b),k in poly.intervals(eps=sp.Rational(1,10**35))]
def plus(a,b):
    return (a[0]+b[0],a[1]+b[1])

def minus(a,b):
    return (a[0]-b[1],a[1]-b[0])

def times(a,b):
    cs = [x*y for x in a for y in b]
    return min(cs),max(cs)

def iv(c):
    return c,c

def bound(p,ab):
    r = iv(F(0))
    for c in reversed(p):
        r = plus(times(r,ab),iv(c))
    return r

def area_zero(x,y,z,f):
    # Test (x+y-z)^2 - 4xy modulo monic f.
    n = len(x)
    v = [a+b-c for a,b,c in zip(x,y,z)]
    r = [F(0)]*(2*n-1)
    for i in range(n):
        for j in range(n):
            r[i+j] += v[i]*v[j]-4*x[i]*y[j]
    for k in range(len(r)-1,n-1,-1):
        for j in range(n):
            r[k-n+j] -= r[k]*f[j]
    return not any(r[:n])


def poly_mul(p,q,f):
    n=len(f)-1
    r=[F(0)]*(2*n-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    for k in range(len(r)-1,n-1,-1):
        for j in range(n):
            r[k-n+j]-=r[k]*f[j]
    return r[:n]

def scale(k,p):return times(iv(k),p)
def haszero(p):return p[0]<=0<=p[1]

def feasible(P):
    # An exactly collinear triple or a point with no possible supporting line
    # through any other point rules out strict convexity.
    for i,(a,b) in enumerate(P):
        supporting=False
        for j,(x,y) in enumerate(P):
            if i==j:continue
            signs=set()
            for k,(p,q) in enumerate(P):
                if k==i or k==j:continue
                l,h=minus(times(minus(x,a),minus(q,b)),times(minus(y,b),minus(p,a)))
                if l==h==0:return False
                if l>0:signs.add(1)
                if h<0:signs.add(-1)
            if len(signs)<2:supporting=True
        if not supporting:return False
    return True


def replace(D,d,c,W,z,f,L,circle):
    # i,j,k are strict vertices distinct from z, so noncollinear.
    i,j,k=[e for e in W if e!=z][:3]
    A=D[i][j]; B=D[i][k]
    U=minus(plus(A,B),D[j][k])
    det=minus(scale(4,times(A,B)),times(U,U))
    assert det[0]>0
    old=[times(det,r) for r in d]
    top=max(old)
    existing={(c[i,x],c[j,x],c[k,x]) for x in V if x not in (i,j,k)}
    for I in product(range(len(d)),repeat=3):
        if I in existing:continue
        R,Rj,Rk=[d[h] for h in I]
        p=minus(plus(A,R),Rj);q=minus(plus(B,R),Rk)
        M=minus(scale(2,times(B,p)),times(U,q))
        N=minus(scale(2,times(A,q)),times(U,p))
        if not haszero(minus(plus(times(M,p),times(N,q)),scale(2,times(R,det)))):continue
        DY=[]
        for x in V:
            v=D[i][x]
            e=minus(plus(A,v),D[j][x])
            g=minus(plus(B,v),D[k][x])
            r=minus(times(plus(R,v),det),plus(times(M,e),times(N,g)))
            if r[1]<=0: break
            DY.append((F(max(0,r[0]),det[1]),F(r[1],det[0])))
            if x!=z and any(haszero(minus(r,a)) for a in old):continue
            if x!=z or r[1]<=top[0]:break
        else:
            if circle:
                def mul(g,h):return poly_mul(L[g],L[h],f)
                if area_zero(mul(c[i,j],I[2]),mul(c[i,k],I[1]),mul(c[j,k],I[0]),f):
                    signs['certified circular']+=1
                    continue
            P=[(minus(plus(A,D[i][v]),D[j][v]),minus(plus(B,D[i][v]),D[k][v])) for v in W]+[(p,q)]
            if any(feasible([P[v] for v in H]+[P[-1]]) for H in combinations(range(len(W)),6) if W.index(z) in H):
                yield (i,j,k,I,DY)

def classify(pattern,f,L,ab):
    d=[bound(p,ab) for p in L]
    if any(b<=0 for a,b in d):return 'nonpositive'
    assert all(a>0 for a,b in d)
    from math import lcm
    unit=lcm(10**21,*(a.denominator for a,b in d if a==b))
    d=[(floor(a*unit),ceil(b*unit)) for a,b in d]
    assert all(b<c or a>e for (a,b),(c,e) in combinations(d,2))
    c={(a,b):k for (a,b),k in zip(pairs,pattern)}
    c.update({(b,a):k for (a,b),k in zip(pairs,pattern)})
    D=[[iv(0) for _ in V] for _ in V]
    for (i,j),k in c.items():D[i][j]=d[k]
    bad={frozenset((i,j,k)) for i,j,k in combinations(V,3) if area_zero(L[c[i,j]],L[c[i,k]],L[c[j,k]],f)}
    def pair(i,j,k,l):return poly_mul(L[c[i,j]],L[c[k,l]],f)
    u,v,w=next(t for t in combinations(V,3) if frozenset(t) not in bad)
    B=[tuple(minus(plus(D[u][i],D[u][j]),D[i][j]) for j in (v,w)) for i in V]
    def orient(i,j,k):
        if frozenset((i,j,k)) in bad:return 0
        a,b=B[i];x,y=B[j];p,q=B[k]
        l,h=minus(times(minus(x,a),minus(q,b)),times(minus(y,b),minus(p,a)))
        assert h<0 or l>0
        return 1 if l>0 else -1
    middle=set()
    for a in bad:
        i,j=max(combinations(a,2),key=lambda t:D[t[0]][t[1]])
        middle.update(a-{i,j})
    W=set()
    for i,j in combinations(V,2):
        if len({orient(i,j,k) for k in V if k not in (i,j)}-{0})==1:W.update((i,j))
    W=sorted(W-middle)

    if len(W)<6:return 'fewer than six strict'
    u,v,w=W[:3]
    circle=len(W)>=8 and all(area_zero(pair(u,v,w,k),pair(u,w,v,k),pair(u,k,v,w),f) for k in W[3:])
    good=[];matches={}
    for z in W:
        if len(d)<6 and len(set(c[j,k] for j,k in pairs if z not in (j,k)))<len(d):
            # Rank-critical vertices: no restriction.
            good.append(z);continue
        matches[z]=list(replace(D,d,c,W,z,f,L,circle))
        if matches[z]:good.append(z)
    need=3-(9-len(W) if circle else 0)
    if len(good)<need:return 'individual test'
    assert not circle and len(d)==6 and len(good)==3
    print('joint test:',index,'strict',W,'possible mates for',good)
    for Lf in product(*(matches[z] for z in good)):
        if any(y[:4]==x[:4] for y,x in combinations(Lf,2)):
            signs['duplicate']+=1
            continue
        X=[]
        for cand in Lf:
            dist=cand[-1]
            X.append(tuple(minus(plus(D[u][j],dist[u]),dist[j]) for j in (v,w)))
        for H in combinations(W,6):
            if not set(good)<=set(H):continue
            signs['joint supports']+=1
            P0=[tuple(minus(plus(D[u][i],D[u][j]),D[i][j]) for j in (v,w)) for i in H]
            assert not feasible(P0+X)
    return 'joint test'

def flex(index):
    c=dict(zip(pairs,P[index]))
    assert len(set(P[index]))==(5 if index==124 else 6)
    def g(u,v):return c[tuple(sorted((u,v)))]
    visits=0
    def visit(A,B,m):
        nonlocal visits
        if len(A)==8:
            y=next(i for i in V if i not in B)
            assert all(m[g(u,z)]==g(v,y) for u,v in zip(A,B))
            visits+=1
            return
        u=next(i for i in V if i not in A and i!=z)
        for v in V:
            if v in B:continue
            n=dict(m)
            if all(n.setdefault(g(u,h),g(v,j))==g(v,j) for h,j in zip(A,B)) and len(set(n.values()))==len(n):
                visit(A+[u],B+[v],n)
    for z in V:
        assert {c[p] for p in pairs if z not in p}==set(P[index])
        visit([],[],{})
    print('flexible',index,'eight-site bijections',visits)

flex(124)
flex(520)
signs=Counter()
counts=Counter()
for index,(pattern,entry) in enumerate(zip(P,S)):
    for row in entry.get('solutions',[]):
        if row['f'] is None:
            F0=(F(0),F(1))
            L=[(F(v),) for v in row['lengths']]
            boxes=[iv(F(0))]
        else:
            F0=tuple(map(F,row['f']))
            L=[tuple(map(F,v)) for v in row['lengths']]
            boxes=roots(F0)
        assert len(pattern)==36 and set(pattern)==set(range(len(L)))
        assert F0[-1]==1 and all(len(p)==len(F0)-1 for p in L)
        for ab in boxes:
            counts[classify(pattern,F0,L,ab)]+=1

print('root labels:',sorted(counts.items()))
print('candidate checks:',sorted(signs.items()))
assert sum(counts.values())==814 and counts['nonpositive']==3
assert counts['joint test']==2
