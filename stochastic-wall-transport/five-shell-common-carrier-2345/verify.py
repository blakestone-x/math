"""Exact signed-shell checks for rigidity of a 33/2467 four-space pair."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import gcd, isqrt

def add(x, y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x, y):
    return tuple(a-b for a,b in zip(x,y))

def neg(x):
    return tuple(-a for a in x)

def dot(x, y):
    return sum(a*b for a,b in zip(x,y))

def norm(x):
    return dot(x,x)

def multiple(n, x):
    return tuple(n*a for a in x)

def half(x):
    assert all(a % 2 == 0 for a in x)
    return tuple(a//2 for a in x)

def signed_images(X):
    for ix in permutations(range(3)):
        for signs in product((-1, 1), repeat=3):
            yield frozenset(tuple(s*q[i] for i,s in zip(ix,signs)) for q in X)

@lru_cache(None)
def shell(t):
    ans = set()
    if t >= 0:
        for a in range(isqrt(t//3)+1):
            for b in range(a, isqrt((t-a*a)//2)+1):
                c = isqrt(t-a*a-b*b)
                if c*c+b*b+a*a == t:
                    for image in signed_images([(a,b,c)]):
                        ans.update(image)
    return frozenset(ans)

@lru_cache(None)
def transverse(p, r):
    return frozenset(q for q in shell(r) if dot(p,q) == 0)

P, D, A, Q, B = map(shell,(32,33,441,2466,2467))
assert list(map(len,(P,D,A,Q,B))) == [12,48,270,720,168]
print('signed shells:', *map(len,(P,D,A,Q,B)))
diffs = {sub(d,e) for d,e in product(D,repeat=2) if d != e}
graph = {p:{q for q in B if sub(p,q) in diffs} for p in B}
component = set()
for p in B:
    seen, stack = set(), [p]
    while stack:
        x = stack.pop()
        if x not in seen:
            seen.add(x)
            stack.extend(graph[x]-seen)
    component.add(frozenset(seen))
expected = set()
for X in [[(-9,19,45),(-1,21,45),(1,21,45),(9,19,45)],
          [(3,33,37),(3,37,33)], [(17,33,33)]]:
    expected.update(signed_images(X))
    for i, a in enumerate(X):
        for j, b in enumerate(X):
            assert (b in graph[a]) == (abs(i-j)==1)
assert component == expected
assert all(C.isdisjoint(map(neg,C)) for C in component)
print('component sizes/counts:', sorted(Counter(map(len,component)).items()))

sums = Counter(add(a,b) for a,b in product(B,repeat=2))
pair_tests = 0
oriented = Counter()
for C in component:
    if len(C) > 1:
        assert sorted(len(graph[q]) for q in C) == [1,1]+[2]*(len(C)-2)
    for a,b in combinations(C,2):
        assert sums[add(a,b)] == 2 and norm(add(a,b)) > 4*2026
        pair_tests += 1
    for d in D:
        # At most one ordered high edge can participate in a collision
        # of a difference q-d with q'-d', with d fixed.
        hits = [(q,r,sub(d,sub(q,r))) for q in C for r in graph[q]
                if sub(d,sub(q,r)) in D]
        assert len(hits) <= 1
    for q in C:
        for r in graph[q]:
            v, w = half(sub(q,r)), half(add(q,r))
            assert dot(v,w) == 0 and norm(w) == 2467-norm(v)
            m = transverse(v,33-norm(v))
            assert norm(v) in (1,8,17)
            assert norm(v)//gcd(*v)**2 == {1:1, 8:2, 17:17}[norm(v)]
            assert len(m) == {1:4, 8:2, 17:2}[norm(v)]
            assert min(norm(sub(a,b)) for a,b in combinations(m,2)) >= 64
            oriented[norm(v)] += 1
print('unique component sums checked:', pair_tests)
print('oriented edge counts by |v|^2:', sorted(oriented.items()))

for t, factor in ((1,1),(8,2),(17,17)):
    results = []
    for r in (1,2026):
        value = r*(2467-t-r)
        quotient, rem = divmod(value,factor)
        assert rem or isqrt(quotient)**2 != quotient
        results.append((value, factor, quotient, rem))
    print('chord tests', t, results)
assert not any(0 in q for q in shell(440))
print('planar 440: empty')
for v,k,w in [((1,0,0),(0,4,4),(0,21,45)),
              ((0,2,-2),(5,0,0),(3,35,35)),
              ((4,1,0),(0,0,4),(5,-20,45))]:
    assert dot(v,k) == dot(v,w) == 0
    assert add(k,v) in D and sub(k,v) in D and add(w,v) in B and sub(w,v) in B
print('pair example frequencies: all three checked')

# The lower-rank transfer: enumerate all relative signed orientations.
assert all(not transverse(p,2467-32) for p in P)
assert all(sorted(map(abs,p)) == [0,4,4] for p in P)
rows = [(32,33,2467), (32,33,441), (32,33,2466),
        (441,2467,2466), (2466,2467,441)]
for s,t,m in rows:
    counts = Counter()
    powers = set()
    for p in shell(s):
        modes = transverse(p,t-s)
        if t-s == 1 and modes:
            assert len(modes) == 2
        for v in modes:
            counts['pv'] += 1
            centers = transverse(v,s)
            if s == 441:
                assert centers == {p,neg(p)}
            for b in centers:
                counts['pvb'] += 1
                if b not in (p,neg(p)) and m > s:
                    assert s == 32 and dot(b,p) == 0 and norm(v) == 1
                    for q in transverse(p,m-s):
                        j = dot(q,v)
                        h = sub(q,multiple(j,v))
                        L = sorted(m-norm(add(b,x)) for x in (h,neg(h)))
                        powers.add((abs(j),*L))
                G = transverse(b,m-s)
                if (s,m) in [(32,2467), (2466,441)]:
                    assert not G
                for q in G:
                    assert add(q,multiple(2,v)) not in G
                    counts['modes'] += 1
    assert powers == {(32,441):{(11,-71,313)},
                      (32,2466):{(16,-272,784)}}.get((s,m),set())
    assert counts['pv'] and counts['pvb']
    print('transfer', (s,t,m), counts['pv'], counts['pvb'], counts['modes'], sorted(powers))
assert isqrt(313)**2 != 313 and 28**2 == 784 and 16+1 != 28+1
print('All exact tests passed.')
