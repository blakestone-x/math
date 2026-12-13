"""Exact finite diagnostics. No asymptotic or external theorem is assumed checked."""
from collections import defaultdict
from itertools import product, combinations
from fractions import Fraction as F


def add(x, y):
    return (x[0] + y[0], x[1] + y[1])


def sub(x, y):
    return (x[0] - y[0], x[1] - y[1])


def dot(x, y):
    return x[0]*y[0] + x[1]*y[1]


def det(x, y):
    return x[0]*y[1] - x[1]*y[0]


def sq(x):
    return dot(x, x)


def d2(x, y):
    return sq(sub(x, y))


packing = 0
for n in range(2, 80):
    for m in range(1, n+1):
        for U, c in product((1, 2, 5, 11), (2, 3, 7)):
            R = (c*n*U + m-1)//m
            s = F(c*n, 4*R*R)
            assert F(m, U) >= F(c*n, R) >= s
            assert 2*c*n - R*(2*R-1)*s >= F(3*c*n, 2)
            assert s >= F(m*m, 16*c*n*U*U)
            assert R*(m/s)**3 <= 2*16**3*c**4*F(n, m)**4*U**7
            packing += 1

# A deliberately nonproper core with a translated origin and oblique basis.
a = (4, -9)
v = ((2, 1), (-1, 2), (1, 3))
assert add(v[0], v[1]) == v[2]
J = 2
idx = {}
for t in product(range(J+1), repeat=len(v)):
    y = tuple(a[k] + sum(t[i]*w[k] for i, w in enumerate(v)) for k in (0, 1))
    idx.setdefault(y, t)
A = sorted(idx)
assert len(A) < (J+1)**len(v)
S = sorted(set(A) | {(-4, 3), (0, 0), (9, -1), (6, -7), (3, -8)})
assert len(S) > len(A)
labels = {}
for z in S:
    labels[z] = {d2(x, z): x for x in A}


def coefficients(x):
    t = idx[x]
    return t + tuple(i*j for i in t for j in t)


recons = outside = badline = diff = 0
for p in S:
    gens = tuple(2*dot(sub(a, p), w) for w in v) + tuple(dot(u, w) for u in v for w in v)
    for y0, yi in product(A, repeat=2):
        delta = tuple(i-j for i,j in zip(coefficients(yi), coefficients(y0)))
        assert len(gens) == len(delta) == len(v)+len(v)**2
        assert max(map(abs, delta)) <= J**2
        assert sum(k*b for k,b in zip(delta, gens)) == d2(yi, p)-d2(y0, p)
        diff += 1
    for z in S:
        common = sorted(labels[z].keys() & labels[p].keys())
        q = len(common)
        if q < 3:
            continue
        X = [labels[z][r] for r in common]
        on_line = max(sum(det(sub(x,y), sub(w,y)) == 0 for w in X)
                      for x,y in combinations(X, 2))
        count = 0
        for r0, r1, r2 in combinations(common, 3):
            x0, x1, x2 = (labels[z][r] for r in (r0, r1, r2))
            y0, y1, y2 = (labels[p][r] for r in (r0, r1, r2))
            u, w = sub(x1, x0), sub(x2, x0)
            D = det(u, w)
            if not D:
                badline += 1
                continue
            rhs1 = sq(x1)-sq(x0)-d2(y1,p)+d2(y0,p)
            rhs2 = sq(x2)-sq(x0)-d2(y2,p)+d2(y0,p)
            assert (rhs1*w[1]-rhs2*u[1], rhs2*u[0]-rhs1*w[0]) == (2*D*z[0], 2*D*z[1])
            count += 6
            recons += 1
            outside += (z not in idx and p != z)
        assert count >= q*(q-1)*(q-on_line)
        if 2*on_line <= q:
            assert 4*count >= q**3
assert outside and badline

# Exhaust all labelled partitions into at most three parts of eight sites.
subS = [(-2, 1), (-1, 0), (-1, 2), (0, 0), (0, 1), (0, 2), (1, 1), (2, 2)]
ordered = [(i, j, sub(y, x)) for i,x in enumerate(subS) for j,y in enumerate(subS) if i != j]
ranks = sorted({sq(w) for i,j,w in ordered}, reverse=True)
freq = [sum(sq(w)==r for i,j,w in ordered) for r in ranks]
partitions = switches = 0
for typ in product(range(3), repeat=len(subS)):
    parts = defaultdict(lambda: defaultdict(list))
    for i,j,w in ordered:
        parts[typ[i], typ[j]][w].append(subS[i])
    U = 1
    for d in parts.values():
        lengths = defaultdict(int)
        for w, starts in d.items():
            r = sq(w)
            lengths[r] += 1
            x = min(starts, key=lambda t: dot(t,w))
            longer = {add(sub(y,x),w) for y in starts if y != x}
            assert len(longer)==len(starts)-1
            assert all(u in d and sq(u)>r for u in longer)
            switches += len(longer)
        U = max(U, max(lengths.values()))
    h = len(set(typ))
    assert len(ranks)*h*U >= len(subS)-1
    assert all(f <= h*h*j*U*U for j,f in enumerate(freq,1))
    partitions += 1

print("packing and cover scalar rows:", packing)
print("core sites / coefficient tuples / full sites:", len(A), (J+1)**len(v), len(S))
print("palette-difference expansions:", diff)
print("noncollinear reconstructions / exterior with different reference / collinear skips:",
      recons, outside, badline)
print("partitions / switched longer vectors:", partitions, switches)
print("PASS: exact finite diagnostics only")
