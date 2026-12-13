"""Independent finite checks; no nonintegral tolerances."""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, permutations, product
from math import isqrt


def add(x,y):
    return tuple(a+b for a,b in zip(x,y))


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def sq(x):
    return dot(x,x)


def twice(x):
    return add(x,x)


def turn(x,p,s):
    return tuple(a*x[i] for i,a in zip(p,s))


sym = list(product(permutations(range(3)), product((-1,1),repeat=3)))
radii = (1,7,8,24,25,32,33,441,2026,2459,2466,2467)
S = {j:set() for j in radii}
for x in combinations_with_replacement(range(1+isqrt(max(S))),3):
    j = sq(x)
    if j in S:
        S[j].update(turn(x,p,s) for p,s in sym)
assert not S[7]
print('signed spheres by unordered absolute triples', [len(S[j]) for j in radii])
H = S[2467]
orient = {(turn((37,33,3),p,s),turn((33,37,3),p,s)) for p,s in sym}
assert len(orient) == len(dict(orient)) == 48
doubled = Counter(add(q,r) for q,r in product(H,repeat=2))
assert all(doubled[add(q,r)]==2 and sq(add(q,r)) > 4*2026 for q,r in orient)
nrows = Counter()
for j in (32,33):
    bins = defaultdict(list)
    for q in H:
        for d in S[j]:
            bins[sub(q,d)].append((q,d))
    involved = set()
    for terms in bins.values():
        for (q,d),(r,e) in permutations(terms,2):
            involved.add((q,r))
            if j==32 or q in dict(orient):
                assert len(terms)==2 and (q,r) in orient
                assert sub(q,r)==sub(d,e)
                nrows[j] += 1
    assert orient == (involved if j==32 else {(q,r) for q,r in involved if q in dict(orient)})
    for q,r in orient:
        v = tuple(c//2 for c in sub(q,r))
        assert v in S[8] and twice(v)==sub(q,r)
        used = set()
        for d in S[j]:
            if len(bins[sub(q,d)])==2:
                e = sub(d,twice(v))
                assert (r,e) in bins[sub(q,d)] and d not in used and e not in used
                assert len(bins[sub(q,e)])==len(bins[sub(r,d)])==1
                used.update((d,e))
        assert len(used)==(8 if j==32 else 4)
print('ordered two-term equations', sorted(nrows.items()))

tally = Counter()
for v in S[8]:
    L,K,W = [{p for p in S[j] if not dot(p,v)} for j in (24,25,2459)]
    assert (len(L),len(K),len(W))==(4,2,4)
    assert all((add(w,v),sub(w,v)) in orient for w in W)
    for q,r in product(S[32],S[33]):
        for l,k in product(L,K):
            if sub(q,r)==sub(l,k):
                assert sub(q,l)==sub(r,k) in (v,tuple(-a for a in v))
                tally['low cross difference'] += 1
    for q,r in product(S[32],repeat=2):
        if sub(q,r) in {twice(l) for l in L}:
            assert add(q,r) in (twice(v),tuple(-2*a for a in v))
            tally['low double mode'] += 1
    for q,d in product(H,L|K):
        assert sub(q,twice(d)) not in H
        assert sub(twice(add(v,d)),q) not in H
        assert (sub(twice(v),q) in H)==(dot(q,v)==8)
        tally['high pairing triples'] += 1
    for w,z in product(W,repeat=2):
        assert sq(sub(w,z)) not in (4,4*2026)
        tally['high scalar comparisons'] += 1
    for w,m in product(W,(441,2466)):
        for q in S[m]:
            for shift in (w,add(w,v),sub(w,v)):
                assert add(q,twice(shift)) not in S[m]
                tally['fourth signed shifts'] += 1
for d in S[32]|S[33]:
    assert not doubled[twice(d)]
print('transverse and rotated incidence',sorted(tally.items()))

# Scale the §8 complex coordinates by ten. Each Gaussian component
# is an integer pair, including in the Hermitian convolutions.
def herm(x,y):
    a,b = x
    c,d = y
    return (a*c+b*d,a*d-b*c)


zero = (0,0)
origin = (0,0,0)
count = 0
for p,s in sym:
    v,l,k,w = (turn(x,p,s) for x in ((2,-2,0),(2,2,4),(0,0,5),(35,35,3)))
    P = {add(v,l): ((3,0),(4,0),(0,-5)),sub(v,l): ((3,0),(4,0),(0,5))}
    D = {add(v,k): ((0,3),(0,-4),(5,0)),sub(v,k): ((0,3),(0,-4),(-5,0))}
    B = {add(v,w): ((8,0),zero,zero),sub(v,w): (zero,(-6,0),zero)}
    fields = P,D,B
    for F,j in zip(fields,(32,33,2467)):
        assert set(F)<=S[j] and len(F)==2 and add(*F)!=origin
        x,y = F.values()
        assert any(herm((x[i][0],-x[i][1]),y[r])!=herm((x[r][0],-x[r][1]),y[i])
                   for i,r in permutations(range(3),2))
    for F,G in product(fields,repeat=2):
        coeff = defaultdict(lambda:zero)
        for X,Y in ((F,G),(G,F)):
            for (d,x),(e,y) in product(X.items(),Y.items()):
                for a,b in zip(x,y):
                    t = sub(e,d)
                    coeff[t] = add(coeff[t],herm(a,b))
        assert {t:c for t,c in coeff.items() if c!=zero}==({origin:(200,0)} if F is G else {})
        count += 1
print('real Gram identities, all signed variants',count)
print('singleton, high loss, fourth loss, initial residual inner product')
for s in (441,2466):
    m=441+2466-s
    print(s,2467-s,max(m-s,0),'-hc' if m>s else 'zero')
    shifts = (m-32,m-33)+((m-s,) if m>s else ())
    assert min(shifts)>0 and len(set(shifts))==len(shifts)
print('PASS')
