"""Exact auxiliary checks, not a search for all site sets. Python 3.9+."""
from itertools import combinations
from math import comb


def partitions(n):
    """Restricted-growth words represent equality partitions."""
    if n == 0:
        yield ()
        return
    for a in partitions(n-1):
        for b in range(max(a, default=-1)+2):
            yield a+(b,)


words = [a for a in partitions(6) if max(a)]
diffs = [sum(x != y for x, y in combinations(a, 2)) for a in words]
assert len(words) == 202 and min(diffs) == 5
assert 7*min(diffs) > comb(7, 2)
print("Nonconstant partitions:", len(words), "minimum unequal pairs:", min(diffs))
for r in (2, 3):
    assert 2*(4-r) < 7
    assert 3-r <= 1


# Exact finite-field specialization of X^7-2, using all seven distinct roots.
# Test the block and radical statements on a coordinate example with many
# more than nine lengths. This is not a nine-distance realization.
p = 631
assert all(p % j for j in range(2, 26))
roots = [a for a in range(p) if pow(a, 7, p) == 2]
assert len(roots) == 7


def kernel(A):
    R = [[x % p for x in row] for row in A]
    n = len(R[0])
    piv = []
    for j in range(n):
        i = len(piv)
        h = next((h for h in range(i, len(R)) if R[h][j]), None)
        if h is None:
            continue
        R[h], R[i] = R[i], R[h]
        scale = pow(R[i][j], -1, p)
        R[i] = [(x*scale) % p for x in R[i]]
        for h in range(len(R)):
            a = R[h][j]
            if h != i and a:
                R[h] = [(x-a*y) % p for x, y in zip(R[h], R[i])]
        piv.append(j)
    basis = []
    for j in range(n):
        if j in piv:
            continue
        x = [0]*n
        x[j] = 1
        for i, k in enumerate(piv):
            x[k] = -R[i][j] % p
        basis.append(x)
    return basis


def rank(A):
    return len(A[0])-len(kernel(A))


def pairing(A, u, v):
    return sum(x*sum(a*y for a, y in zip(row, v)) for x, row in zip(u, A)) % p


def form(S, a, b):
    # Use basis e_i-e_0 of the sum-zero hyperplane for a*d^2+b*d^4.
    def f(x, y):
        d = sum((r-s)**2 for r, s in zip(x, y)) % p
        return (a*d+b*d*d) % p
    return [[(f(x, y)-f(x, S[0])-f(S[0], y)) % p for y in S[1:]] for x in S[1:]]


rows = []
grams = []
ranks = []
for a in roots:
    vals = [pow(a, j, p) for j in range(7)]
    S = ([(0, 0)] + [(x, 0) for x in vals] + [(0, x) for x in vals]
         + [(1, 1), (a, a), (1, a), (vals[3], vals[5])])
    assert len(set(S)) == 19
    rows.extend([[x[k] for x in S[1:]] for k in range(2)])
    G = form(S, 1, 0)
    D = form(S, 0, 1)
    assert rank(G) == 2
    V = kernel(G)
    r = rank([[pairing(D, u, v) for v in V] for u in V])
    assert r <= 3
    ranks.append(r)
    grams.append(G)
assert rank(rows) == 14 and len(kernel(rows)) == 4
for mask in range(1, 1 << 7):
    selected = [g for i, g in enumerate(grams) if mask >> i & 1]
    total = [[sum(x) % p for x in zip(*row)] for row in zip(*selected)]
    assert rank(total) == 2*len(selected)
print("Split-field diagnostic: 127 block sums; fourth-power ranks:", ranks)


# Unit circle parametrization over the same field, plus its center.
S = [((1-a*a)*pow(1+a*a, -1, p) % p, 2*a*pow(1+a*a, -1, p) % p)
     for a in range(18)]
assert len(set(S)) == 18
assert all((x*x+y*y) % p == 1 for x, y in S)
assert rank(form(S, -4, 1)) == 2
assert rank(form(S+[(0, 0)], -4, 1)) == 3
assert comb(20, 2)-2*comb(17, 2)+comb(14, 2) == 9
print("Circle ranks without/with center: 2, 3; coprime cubic quotient: 9")

tested = 0
for n in (18, 19):
    for k in range(18, n+1):
        for A in combinations(range(n), k):
            assert {(a-b) % n for a in A for b in A} == set(range(n))
            tested += 1
assert tested == 21
print("Cyclic subsets checked:", tested)
