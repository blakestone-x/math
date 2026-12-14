"""Exact finite diagnostics of the switch, additive comparisons and strip counts."""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import gcd


def add(x,y):
    return (x[0]+y[0], x[1]+y[1])


def sub(x,y):
    return (x[0]-y[0], x[1]-y[1])


def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]


def norm(x):
    return dot(x,x)


def diff(X,Y):
    return {sub(a,b) for a in X for b in Y}


def freq(S):
    return Counter(norm(sub(a,b)) for a,b in combinations(S,2))


def direction(h):
    x,y = h
    k = gcd(x,y)
    if x<0 or (x==0 and y<0):
        k = -k
    return x//k,y//k


def check_rank(S,T):
    n,b = len(S),len(S)-len(T)
    full, retained = freq(S),freq(T)
    Freq = Counter(norm(v) for v in diff(T,T) if norm(v))
    for ranks in (sorted(full,reverse=True), sorted(retained,reverse=True)):
        d = len(ranks)
        G = energy = rare = lost = 0
        hardy = harmonic = F(0)
        for j,r in enumerate(ranks,1):
            g = Freq[r]
            assert 2*retained[r] <= g*(1+G)
            G += g
            assert 2*retained[r] <= g*G
            energy += g*g
            hardy += F(G*G,j*j)
            harmonic += F(retained[r],j)
            rare += (full[r]<=n)
            lost += (full[r]>n and 2*retained[r]<n)
        assert lost <= 2*b and (len(T)-1)**2 <= G*G <= d*energy
        assert hardy<=6*energy and 4*harmonic**2<=6*energy**2
        assert 2*harmonic>=n*sum((F(1,j) for j in range(rare+2*b+1,d+1)),F(0))
    return 2


def projection_check(S):
    V = diff(S,S)
    Z = diff(V,V)
    total = len({add(v,t) for v in Z for t in S})
    dirs = Counter(direction(v) for v in Z if norm(v))
    used = 0
    for u,v in product(V,repeat=2):
        if not norm(u) or norm(u)!=norm(v):
            continue
        h,z = sub(u,v),add(u,v)
        assert not dot(h,z)
        if not norm(h) or not norm(z):
            continue
        for a in (h,z):
            w = (-a[1],a[0])
            images = {dot(w,t) for t in S}
            assert (1+dirs[direction(a)])*len(images)<=total
        used += 1
    return used


def strip_check(A,B,W):
    U,X = diff(A,A),diff(B,B)
    for u,v in permutations(U,2):
        if u[0]>=0 and v[0]>=0 and norm(u)==norm(v):
            assert norm(sub(u,v))<=5*W*W
    V = diff(A,B)
    I = U&X
    reps = {sub(x,y):(x,y) for x,y in product(U,X)}
    assert set(reps)==diff(V,V)
    assert len(I)*len(V)>=len(A)*len(B)
    assert len(reps)*len(I)<=len(diff(U,U))*len(diff(X,X))
    LA,LB = F(len(U),len(A)),F(len(X),len(B))
    assert len(reps)<=(LA*LB)**4*len(V)
    per_h = defaultdict(set)
    buckets = defaultdict(list)
    for u in V:
        buckets[norm(u)].append(u)
    for vals in buckets.values():
        for u,v in permutations(vals,2):
            h = sub(u,v)
            assert 2*dot(u,h)==norm(h) and abs(h[1])<=2*W
            per_h[h].add(u)
    diagonal,short,first,extra = len(V),0,0,0
    seen = set()
    for h,solutions in per_h.items():
        if abs(h[0])<1:
            assert norm(h)<1+4*W*W
            short += len(solutions)
            continue
        first += 1
        u0 = min(solutions)
        for u in solutions-{u0}:
            w = sub(u,u0)
            assert w in reps and norm(w) and dot(w,h)==0
            assert abs(w[1])<=2*W and abs(w[0])<=4*W*W
            assert (h,w) not in seen
            seen.add((h,w))
            extra += 1
    assert first<=len(reps)
    assert sum(len(v)**2 for v in buckets.values())==diagonal+short+first+extra
    return diagonal,short,first,extra


rank_tests = projections = 0
grid = list(product(range(3),range(2)))
for code in product(range(3),repeat=len(grid)):
    S = [x for x,i in zip(grid,code) if i]
    T = [x for x,i in zip(grid,code) if i==2]
    if len(T)>=2:
        rank_tests += check_rank(S,T)
for r in range(2,len(grid)+1):
    for S in combinations(grid,r):
        projections += projection_check(S)

samples = [list(t) for t in combinations(grid,4)]
strips = 0
totals = [0]*4
for A,B0,gap in product(samples,samples,(0,1,5,10**6,10**40)):
    B = [(x,y+gap) for x,y in B0]
    stats = strip_check(A,B,1)
    totals = [x+y for x,y in zip(totals,stats)]
    strips += 1
assert all(totals)

# Missing ranks with truly nonrare labels and a zero-width strip.
P = list(product(range(5),range(5)))
assert any(v>len(P) for v in freq(P).values())
for j in range(2,len(P)+1):
    rank_tests += check_rank(P,P[:j])
line = [(i,0) for i in range(12)]
strip_check(line,[(i,10**60) for i in range(12)],0)
print("rank-list tests / nondegenerate perpendicular pairs:",rank_tests,projections)
print("strip tests plus zero-width case:",strips,"+ 1")
print("diagonal / short h / charged first / short perpendicular extras:",*totals)
print("PASS: exact finite diagnostics only")
