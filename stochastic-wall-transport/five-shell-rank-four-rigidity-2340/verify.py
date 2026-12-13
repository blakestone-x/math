"""Exact finite geometry for the rank-four shell-32 projection obstruction."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import isqrt

def neg(x):
    return tuple(-a for a in x)

def add(x, y):
    return tuple(a+b for a, b in zip(x, y))

def sub(x, y):
    return add(x, neg(y))

def dot(x, y):
    return sum(a*b for a, b in zip(x, y))

def norm(x):
    return dot(x, x)

def scale(n, x):
    return tuple(n*a for a in x)

@lru_cache(None)
def shell(t):
    ans = set()
    for x in range(-isqrt(t), isqrt(t)+1):
        r = isqrt(t-x*x)
        for y in range(-r, r+1):
            z2 = t-x*x-y*y
            z = isqrt(z2)
            if z*z == z2:
                ans.add((x, y, z))
                ans.add((x, y, -z))
    return frozenset(ans)

def high_matching(S, T):
    """All differences in S-S, retaining all signed orientation choices."""
    diffs = defaultdict(list)
    for p, r in product(S, repeat=2):
        if p != r:
            diffs[sub(p, r)].append((p, r))
    degrees = Counter()
    for b in shell(T):
        hits = [d for d in diffs if sub(b, d) in shell(T)]
        assert len(hits) <= 1
        if not hits:
            degrees[(0, 0)] += 1
        else:
            d = hits[0]
            degrees[(norm(d), len(diffs[d]))] += 1
    return tuple(sorted(degrees.items()))

def issquare(n):
    return isqrt(n)**2 == n

ts = (32, 33, 441, 2466, 2467)
print('shell sizes', [len(shell(t)) for t in ts])
assert {tuple(sorted(map(abs, p))) for p in shell(32)} == {(0, 4, 4)}
assert not any(dot(p, q) == 0 for p in shell(33) for q in shell(441-33))

# Every nonempty subset of antipodal lines on shell 32.
lines = sorted(p for p in shell(32) if p > neg(p))
assert len(lines) == 6
classes = Counter()
counts = Counter()
for n in range(1, 7):
    for D in combinations(lines, n):
        S = set(D) | set(map(neg, D))
        zero_count = sorted(sum(p[k] == 0 for p in D) for k in range(3))
        classes[(n, tuple(zero_count))] += 1
        sums = defaultdict(list)
        for a, b in combinations(sorted(S), 2):
            if a != neg(b):
                sums[add(a, b)].append((a, b))
        for decomps in sums.values():
            for (a, b), (c, d) in combinations(decomps, 2):
                used = {max(p, neg(p)) for p in (a, b, c, d)}
                assert len(used) == 4
                assert sorted(sum(p[k] == 0 for p in used) for k in range(3)) == [0, 2, 2]

        if n == 2:
            p, r = D
            if dot(p, r) < 0:
                r = neg(r)
            k = dot(p, r)
            assert k in (0, 16)
            kind = 'orth' if k == 0 else 'oblique'
            u = tuple(a//2 for a in add(p, r))
            v = tuple(a//2 for a in sub(p, r))
            assert dot(u, v) == 0 and (norm(u), norm(v)) == (16+k//2, 16-k//2)
            for T in (2466, 2467):
                counts[(kind, T, high_matching(S, T))] += 1
                # At most two nonzero summands can meet in the rotated equation.
                fibers = defaultdict(list)
                for b in shell(T):
                    for a in S:
                        fibers[sub(b, a)].append(a)
                assert max(map(len, fibers.values())) <= 2
            assert not any(dot(p, q) == dot(r, q) == 0 for q in shell(2434))
        if n == 4 and zero_count == [0, 2, 2]:
            j = next(k for k in range(3) if all(p[k] != 0 for p in D))
            i, k = [h for h in range(3) if h != j]
            E = [(1,0,0), (0,1,0), (0,0,1)]
            e, f, g = scale(4, E[j]), scale(2, add(E[i], E[k])), scale(2, sub(E[i], E[k]))
            assert S == {add(add(scale(a, e), scale(b, f)), scale(c, g))
                         for a, b, c in product((-1, 1), repeat=3)}
            for T in (2466, 2467):
                counts[('box', T, high_matching(S, T))] += 1
                for p in S:
                    for r in S:
                        if p != r and any(sub(b, sub(p, r)) in shell(T) for b in shell(T)):
                            d = sub(p, r)
                            if T == 2467:
                                assert d in {scale(h, a) for a in (f,g) for h in (-2,2)}
                            elif norm(d) == 64:
                                assert d in {scale(h, a) for a in (e, scale(4,E[i]), scale(4,E[k])) for h in (-2,2)}
                            else:
                                assert r == neg(p)
print('support subsets', sum(classes.values()), sorted(classes.items()))
for (kind, T, hist), times in sorted(counts.items()):
    print(kind, T, times, 'orientations; (difference square, contact count):', dict(hist))
assert sum(counts.values()) == 36

transverse = {(abs(x), abs(y)) for x, y, z in shell(2434) if y == z}
assert transverse == {(16, 33)}
circle = {(abs(x), abs(y)) for x, y, z in shell(2450) if z == 0}
assert circle == {(7,49), (35,35), (49,7)}
shifts = {s*x-4 for x, y in circle for s in (-1, 1)}
assert shifts.isdisjoint({-a for a in shifts}) and max(map(abs, shifts)) < 66
assert all(a % 2 == 1 for a in shifts)
print('transverse and circle pairs', sorted(transverse), sorted(circle))
print('shifted transverse coordinates', sorted(shifts))

for T, R, divisor in [(2466, 2450, 1), (2467, 2459, 2)]:
    tests = []
    for s in (33, 441, 2466):
        if s < T:
            r = T-s
            val = r*(R-r)
            assert val > 0 and val % divisor == 0 and not issquare(val//divisor)
            tests.append((r, val//divisor))
    print(T, 'scalar shell, nonsquare obstruction', tests)


for T, u, v, w in [
    (2466, (0,4,0), (0,0,4), (7,49,0)),
    (2467, (2,2,4), (-2,2,0), (35,35,3))
]:
    assert dot(u,v) == dot(w,v) == 0
    assert norm(add(u,v)) == norm(sub(u,v)) == 32
    assert norm(add(w,v)) == norm(sub(w,v)) == T
    assert add(u,v) != neg(sub(u,v)) and add(u,v) != sub(u,v)
print('Both pair examples passed.')
print('All exact tests passed.')
