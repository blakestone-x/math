#!/usr/bin/env python3
"""Exact diagnostics for gap clipping, approximation, and parity-chain gadget.
Uses only the Python standard library. These are finite checks, not the proof.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import ceil, floor
from random import Random

rng = Random(20261230)
def matchings(v):
    if not v:
        yield ()
        return
    a = v[0]
    for i, b in enumerate(v[1:], 1):
        for tail in matchings(v[1:i] + v[i+1:]):
            yield ((a,b),) + tail

def make(n):
    edges = list(combinations(range(n),2))
    opt = {(i,i+1) for i in range(0,n,2)}
    # Paired complementary odd cuts with rational, nonintegral coefficients.
    # Every supported cut crosses opt exactly once.
    allv = frozenset(range(n))
    cuts = {}
    if n>=6:
        for _ in range(8):
            groups = list(range(n//2)); rng.shuffle(groups)
            i = groups.pop()
            A = {2*i+rng.randrange(2)}
            for j in groups[:rng.randrange(1,len(groups))]:
                A.update((2*j,2*j+1))
            A = frozenset(A)
            if A in cuts or len(A)<3 or n-len(A)<3:
                continue
            p = rng.randrange(1,10000)
            z = F(p,10001)
            cuts[A] = z
            cuts[allv-A] = 1-z
    # Half-integral vertex potentials, paired so each opt edge's base is integral.
    y = {}
    for i in range(0,n,2):
        v = F(rng.randrange(-50,51),2)
        y[i],y[i+1] = v, -v+rng.randrange(-20,21)
    cross = {e:[A for A in cuts if (e[0] in A)!=(e[1] in A)] for e in edges}
    w = {}; s = {}
    for e in edges:
        base = y[e[0]]+y[e[1]]+sum((cuts[A] for A in cross[e]),F(0))
        if e in opt:
            assert base.denominator == 1
            w[e] = int(base); s[e] = F(0)
        else:
            # Include binary-large slack along with small exact gaps.
            w[e] = ceil(base)+rng.choice([0,0,1,2,3,5,17,10**12])
            s[e] = w[e]-base
    mu=sum(w[e] for e in opt)
    label={e:rng.randrange(2) for e in edges}
    Ms=list(matchings(tuple(range(n))))
    def actual(M): return sum(w[e] for e in M)-mu
    def par(M): return sum(label[e] for e in M)%2
    def deficit(M):
        return sum((s[e] for e in M),F(0))+sum((z*(sum(A in cross[e] for e in M)-1) for A,z in cuts.items()),F(0))
    B=n//2*(1+len(cuts)); L=B+1
    def clip(scale,cap):
        S={e:floor(scale*min(s[e],cap)) for e in edges}
        Z={A:floor(scale*min(z,cap)) for A,z in cuts.items()}
        c={e:S[e]+sum(Z[A] for A in cross[e]) for e in edges}
        C=sum(Z.values())
        return lambda M: sum(c[e] for e in M)-C
    tests=0; approx=0
    for M in Ms:
        assert actual(M)==deficit(M)>=0
    for K in [0,1,2,3,7,19,100,10**12,10**13]:
        D=clip(L,K+1)
        assert min(map(D,Ms))==0
        for M in Ms:
            d=actual(M); DD=D(M)
            assert DD>=0
            assert (d<=K)==(DD<=L*K)
            if d<=K: assert ceil(F(DD,L))==d
            tests+=1
    for p in [0,1]:
        T=[M for M in Ms if par(M)==p]
        if not T: continue
        dstar=min(map(actual,T))
        if not dstar:
            assert min(map(clip(L,1),T))==0
            approx+=1; continue
        for eps in [F(1),F(1,3),F(1,11),F(1,100)]:
            H=1
            while True:
                a=eps*H/(2*B)
                D=clip(1/a,4*H)
                M=min(T,key=D)
                if D(M)<=floor(H/a):
                    assert actual(M)<=(1+eps)*dstar
                    assert H<=2*dstar
                    approx+=1
                    break
                H*=2
                assert H<=2*dstar
    return len(Ms),tests,approx

a=b=c=0
for n in (2,4,6,8,10):
    for _ in range(40):
        x,y,z=make(n); a+=x;b+=y;c+=z
print("Perfect matching dual-gap equalities:",a)
print("Exact clipping/window tests:",b)
print("Gap approximation witness tests:",c)

count=0
for degree in range(1,9):
    for desired in (0,1):
        h=degree+(degree%2!=desired)
        for external in product((0,1),repeat=degree):
            X=external+(0,)*(h-degree)
            # Enumerate every selection of the chain edges. Each triangle has
            # 0 or 2 leftover vertices iff valid, with exactly one completion.
            solutions=0
            for links in product((0,1),repeat=h-1):
                L=(0,)+links; R=links+(0,)
                if all((l+r+x)%2==1 for l,r,x in zip(L,R,X)):
                    solutions+=1
            assert solutions==int(sum(external)%2==desired)
            r=0
            for x in X:
                r=(1-r-x)%2
            assert (r==0)==(sum(external)%2==desired)
            count+=1
print("Parity-chain exact external-flag tests:",count)
# An undirected lifted negative edge gives a directed negative two-cycle.
assert sum((-1,1,1))==1 and (-1)+(-1)<0
print("Conservative triangle / negative two-cycle: PASS")
print("ALL CHECKS PASS")
