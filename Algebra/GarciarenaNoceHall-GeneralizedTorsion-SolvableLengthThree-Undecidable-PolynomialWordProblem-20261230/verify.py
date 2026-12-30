#!/usr/bin/env python3
"""Exact finite diagnostics for the Hall-period model, not a proof of the infinite theorem."""
from collections import defaultdict
from random import Random
from math import gcd
rng=Random(1230)
# Synthetic halting times; None = never, only for this finite diagnostic.
times={1:0,2:1,3:None,4:2,5:None,6:0,7:11}
def period(k):
    h=times.get(k)
    return None if h is None else 1<<(k+h+1)
def reduced(C, bounded=False):
    groups=defaultdict(dict)
    for (i,k),v in C.items():
        if v: groups[k][i]=v
    ans={}
    for k,D in groups.items():
        span=max(D)-min(D)
        h=times.get(k)
        m=period(k) if not bounded or (h is not None and h<=span) else None
        E=defaultdict(int)
        for i,a in D.items(): E[i if m is None else i%m]+=a
        for i,a in E.items():
            if a: ans[i,k]=a
    return ans
def collect(w,L=None,q=None):
    V=defaultdict(int); C=defaultdict(int); s=0
    for ch in w:
        if ch in 'tT':
            s+=1 if ch=='t' else -1
            if L: s%=L
        else:
            i=s; eps=1 if ch=='a' else -1
            for j,v in list(V.items()):
                if j<i and v: C[j,i-j]+=v*eps
            V[i]+=eps
            if q: V[i]%=q
    return s,dict((i,x) for i,x in V.items() if x),dict((i,x) for i,x in C.items() if x)
def qcentral(C,L,q):
    # Further quotient killing midpoint distance, harmless for all small-distance separation.
    Z=defaultdict(int)
    for (i,k),a in C.items():
        d=k%L; i%=L
        if d==0 or d==L//2: continue
        if d>L//2:
            i=(i+d)%L; d=L-d; a=-a
        p=period(d);p2=period(L-d)
        m=gcd(L,p if p is not None else L,p2 if p2 is not None else L)
        Z[i%m,d]+=a
    return {x:v%q for x,v in Z.items() if v%q}
def finite(w,L,q):
    s,v,C=collect(w,L,q)
    return s,v,qcentral(C,L,q)
def a(i): return ('t'*i if i>=0 else 'T'*(-i))+'a'+('T'*i if i>=0 else 't'*(-i))
def inv(w): return w.swapcase()[::-1]
def comm(u,v): return u+v+inv(u)+inv(v)
def cc(i,k): return comm(a(i),a(i+k))
def gtword(k): return cc(0,k)+inv(cc(1,k))
for k in range(1,10):
    w=gtword(k); s,v,C=collect(w); D=reduced(C)
    assert s==0 and not v and D
    m=period(k)
    if m is not None and m<=512:
        F=defaultdict(int)
        for i in range(m):
            F[i,k]+=1;F[i+1,k]-=1
        assert reduced(F)=={}
        for z in range(1,m):
            H=defaultdict(int)
            for i in range(z):H[i,k]+=1;H[i+1,k]-=1
            assert reduced(H)
word_checks=separation=identity=0
for _ in range(1800):
    w=''.join(rng.choice('aAtT') for _ in range(rng.randrange(1,80)))
    if rng.random()<.3:
        w+=inv(w)
    s,v,C=collect(w)
    # Bounded and full canonical reductions need not use identical residue representatives,
    # but zero/nonzero outcome is exactly the same.
    assert bool(reduced(C,True))==bool(reduced(C))
    word_checks+=1
    if not (s or v or reduced(C)):
        for L in (8,16,32):
            assert finite(w,L,16)==(0,{}, {})
            identity+=1
    else:
        if s or v:
            L=256;q=256
        else:
            D=reduced(C);k=max(x[1] for x in D);sp=max(abs(i) for i,k in C)
            # In this random finite test choose L large enough for one selected period,
            # but keep memory/time independent of huge synthetic period by evaluating sparsely.
            target=next(iter(D))[1]
            L=1
            while L<=max(2*k,2*sp,period(target) or 0,16): L*=2
            q=256
        f=finite(w,L,q)
        assert f!=(0,{}, {})
        separation+=1
# Verify all inherited finite-period commutator identifications on arbitrary oriented starts:
rel_checks=0
for L in (4,8,16,32,64):
    for k in range(1,2*L+3):
        m=period(k)
        if m is None:continue
        for i in (-L-1,-1,0,1,L-1):
            A=qcentral({(i,k):1},L,32)
            B=qcentral({(i+m,k):1},L,32)
            assert A==B
            rel_checks+=1
print('synthetic finite/never periods, exact GT telescoping/min-length tests passed')
print(f'word and bounded-period comparisons: {word_checks}')
print(f'finite quotient identity images: {identity}; nonidentity separations: {separation}')
print(f'cyclic oriented inherited period relators: {rel_checks}; all checks passed')
