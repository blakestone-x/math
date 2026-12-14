#!/usr/bin/env python3
"""Finite diagnostics only for the analytic bounds in 2698."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb, lcm
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions")

# Constants of the angle graph bound and the two energy charges.
assert 32 < 4**3 and 32*4 == 128 and 32+16 <= 128
assert 128*3 == 384 and 25*384 == 9600 and 2*384 == 768
assert 25*25 < 40*16 and (25*5)**2 < 10**3*4**2
assert 41 <= 3*16 and 128*13 == 1664 and 5*1664+2 < 10000

# Every weight below is represented as an integer multiple of 1/Z.
def data(pop, s, balanced=False):
    m = len(pop)
    N = sum(pop)
    n = N+s
    I = list(combinations_with_replacement(range(m), 2))
    cap = [pop[i] if i == j else 2*min(pop[i], pop[j]) for i,j in I]
    size = [comb(pop[i], 2) if i == j else pop[i]*pop[j] for i,j in I]
    assert sum(size) == comb(N, 2)
    if balanced:
        assert m >= 3 and len(set(pop)) == 1
        Z = 2*pop[0]
        w = [2 if i == j else 1 for i,j in I]
        gamma, a, b = 6, 2, pop[0]**2
        assert 4*sum(u*v for u,v in zip(w, size)) == Z*((m+1)*N-2*m)
    else:
        assert 5*max(pop) <= 4*n
        hot = [i for i,r in enumerate(pop) if 5*r > 2*n]
        assert len(hot) <= 2
        Z = lcm(n, *(pop[i] for i in hot))
        w = []
        for i,j in I:
            if len(hot)==2 and i in hot and j in hot:
                w.append(Z//pop[i] if i==j else 0)
            else:
                w.append(Z//n)
        gamma, a, b = 10, 25, n*n
        assert 2*sum(u*v for u,v in zip(w, size)) >= Z*(n-2*s-2)
    assert all(u*v <= Z for u,v in zip(w, cap))
    assert all(not u or gamma*v <= (gamma-2)*n for u,v in zip(w, cap))
    return n,I,Z,w,cap,gamma,a,b

def check(data_, r, rho):
    n,I,Z,w,cap,g,a,b = data_
    R = sum(r)
    E = sum(t*(R-t) for t in r)
    W = sum(u*v for u,v in zip(w,r))
    assert all(0 <= v <= t for t,v in zip(cap,r))
    assert W*b*n <= Z*(int(R+rho <= n)*b*n + g*rho*b + a*E*n)
    return bool(R+rho > n)

profiles = controls = rich = 0
for k in range(1,4):
    for pop in combinations_with_replacement(range(1,5),k):
        for s in range(3):
            if 5*max(pop) > 4*(sum(pop)+s):
                continue
            for eq in ([False,True] if k>=3 and len(set(pop))==1 else [False]):
                d = data(pop,s,eq)
                n,I,Z,w,cap,g,a,b = d
                profiles += 1
                for r in product(*(range(t+1) for t in cap)):
                    h = n-sum(r)
                    for rho in {0,1,h,h+1,n//g,(n+g-1)//g,s*n}:
                        if 0 <= rho <= s*n:
                            controls += 1
                            rich += check(d,r,rho)
print("abstract profiles / capacity tests / rich tests", profiles, controls, rich)

# Exact squared distances between points of integer radius at angular
# multiples of pi/6, encoded as (constant, coefficient of sqrt(3)).
T = [(2,0),(0,1),(1,0),(0,0),(-1,0),(0,-1),
     (-2,0),(0,-1),(-1,0),(0,0),(1,0),(0,1)]

def sq(p,q):
    a,x = p
    b,y = q
    u,v = T[(x-y)%12]
    return (a*a+b*b-a*b*u,-a*b*v)

def geometry(shells, extra):
    chosen = [(i,(r,x)) for i,(r,X) in enumerate(shells) for x in X]
    P = chosen + [(None,p) for p in extra]
    n = len(P)
    assert len(set(p for _,p in P)) == n
    counts = Counter()
    types = {}
    for (i,p),(j,q) in combinations(P,2):
        t = sq(p,q)
        assert t != (0,0)
        counts[t] += 1
        if j is not None:
            types.setdefault(t,Counter())[i,j] += 1
    assert sum(counts.values()) == comb(n,2)
    pop = [len(X) for _,X in shells]
    if 5*max(pop) <= 4*n:
        for eq in ([False,True] if len(pop)>=3 and len(set(pop))==1 else [False]):
            d = data(pop,len(extra),eq)
            for t,total in counts.items():
                c = types.get(t,Counter())
                r = [c[ij] for ij in d[1]]
                check(d,r,total-sum(r))
    return counts,types

# A saturated cross layer is not harmless: at squared distance 3, the
# 24 mixed pairs alone meet the threshold and 12 diagonal pairs exceed it.
full = tuple(range(12))
D,V = geometry([(1,full),(2,full)],[])
assert D[(3,0)] == 36 and V[(3,0)][0,1] == 24 and V[(3,0)][0,0] == 12
assert D[(1,0)] == 24
D,V = geometry([(1,full),(3,full),(5,full)],[(0,0)])
assert V[(4,0)][0,0] == 6 and V[(4,0)][0,1] == V[(4,0)][1,2] == 12
assert V[(16,0)][0,1] == V[(16,0)][0,2] == 12
print("saturated mixed type and diameter/endpoint ties: exact")

rng = Random(2698)
trials = tied = outside = 0
for trial in range(500):
    k = rng.randrange(2,8)
    radii = rng.sample(range(1,10),k)
    shells = []
    for r in radii:
        m = 12 if trial%7 == 0 else rng.randrange(1,13)
        shells.append((r,tuple(rng.sample(full,m))))
    extra = [(0,0)]*(trial%2)
    for r,X in shells:
        rest = [x for x in full if x not in X]
        if rest and rng.randrange(2):
            extra.append((r,rng.choice(rest)))
    extra += [(11,x) for x in rng.sample(full,trial%4)]
    D,V = geometry(shells,extra)
    trials += 1
    tied += sum(len(c)>1 for c in V.values())
    outside += sum(t not in V or D[t]>sum(V[t].values()) for t in D)
print("exact shell trials / different-type ties / labels with unselected pairs",
      trials, tied, outside)

# Stress the averaging step with the ACTUAL per-pin overlap, without
# the much larger universal B0. Omit any labels incident to a center.
cases = seen = 0
for a in range(1,5):
    A = [(a,i) for i in full]
    for b in range(1,7):
        if b==a:
            continue
        for size in (1,2):
            for idx in combinations(full,size):
                B = [(b,j) for j in idx]
                for z in (0,1):
                    P = A+B+[(0,0)]*z
                    n = len(P)
                    if 5*len(A) <= 4*n:
                        continue
                    D = Counter(sq(p,q) for p,q in combinations(P,2))
                    F = {t for t,j in D.items() if j>n}
                    if z:
                        F -= {sq((0,0),q) for q in A+B}
                    S = {p:{sq(p,q) for q in A if p!=q} for p in A+B}
                    bound = max(len(S[p]&S[q]) for p in A for q in B)
                    assert all(2*sum(t in S[p] for p in A)>len(A) for t in F)
                    assert all(len(F&S[q])<=2*bound for q in B)
                    assert size*len(F)<=4*size*bound+comb(size,2)
                    cases += 1
                    seen += len(F)
assert seen>0
print("dominant two-shell pin checks / retained rich labels", cases, seen)
