"""Exact upper bounds for planar 8-distance sets with seven collinear anchors."""
from collections import Counter
from fractions import Fraction as F
from functools import reduce
from itertools import combinations, product
from math import gcd


def compatible(p, q, allowed):
    x, h, sig = p
    z, k, tau = q
    for R in allowed:
        w = (x-z)**2 + h + k - R
        if w*w == 4*h*k and (not w or (w > 0) == (sig*tau > 0)):
            return True
    return False


def clique(vertices, allowed):
    if not vertices:
        return 0
    v, *rest = vertices
    return max(clique(rest, allowed), 1 + clique(
        [p for p in rest if compatible(v, p, allowed)], allowed))


def bound(A, S):
    u = 8-len(S)
    candidates = {}
    for a, b in combinations(A, 2):
        for r, s in product(S, repeat=2):
            x = F(r-s+b*b-a*a, 2*(b-a))
            h = r-(x-a)**2
            if h < 0 or (h == 0 and x in A):
                continue
            outside = frozenset((x-c)**2+h for c in A) - S
            if len(outside) <= u:
                for sign in ((1, -1) if h else (1,)):
                    candidates[x, h, sign] = outside
    vals = sorted(set().union(*candidates.values()))
    best = 7
    for j in range(u+1):
        for extra in combinations(vals, j):
            E = set(extra)
            V = [p for p, uses in candidates.items() if uses <= E]
            # Unseen pair-only distances might exist if j<u: ignore all such pairs.
            k = len(V) if j < u else clique(V, S | E)
            best = max(best, 7+k)
    return best


hist = Counter()
for tail in combinations(range(1,11), 6):
    A = (0,)+tail
    if reduce(gcd, A) != 1:
        continue
    S = {(b-a)**2 for a,b in combinations(A,2)}
    if len(S) <= 8:
        hist[bound(A,S)] += 1
assert hist == {7:4, 8:6, 9:28}, hist
print(dict(sorted(hist.items())))

# Verify sharpness without evaluating radicals: center-line pairs
# have squared distance (x-a)^2+h; the off-line pair has equal heights.
A = range(7)
Ds = {(b-a)**2 for a,b in combinations(A,2)}
x,z,h = F(5,2),F(7,2),F(15,4)
Ds |= {(y-a)**2+h for y in (x,z) for a in A}
Ds.add((x-z)**2)
assert Ds == {1,4,6,9,10,16,25,36}
print("Sharpness witness passed.")
