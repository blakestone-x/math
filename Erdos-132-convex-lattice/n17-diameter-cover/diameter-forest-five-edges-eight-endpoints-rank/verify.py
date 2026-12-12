#!/usr/bin/env python3
"""Rank audit for a four-dimer palette with one extra unit cross cap."""
from collections import Counter
from itertools import combinations, permutations, product
import sympy as s

R = a, b, c, d = s.symbols("a b c d")
X = x, y, z, w = s.symbols("x y z w")
G = s.Matrix([[2, 1+a-b, 1+c-d],
              [1+a-b, 2*a, a+c-1],
              [1+c-d, a+c-1, 2*c]])
F = s.expand(-G.det()/2)
J = a+d-b-c

def affine_sign(f):
    if s.Poly(f, *X).total_degree() > 1:
        return False
    corners = [f.subs(dict(zip(X, p))) for p in product((0, 1), repeat=4)]
    return ((min(corners) >= 0 and max(corners) > 0)
            or (max(corners) <= 0 and min(corners) < 0))

def kept(vals, n):
    fv = F.subs(dict(zip(R, vals)), simultaneous=True)
    fs = [s.Poly(f, *X).monic().as_expr()
          for f, unused in s.factor_list(fv)[1] if not affine_sign(f)]
    assert len(fs) == 1 and fs[0].free_symbols == set(X[:n]), vals
    f = fs[0]
    for q in X[:n]:
        assert affine_sign(s.Poly(f, q).LC()), (f, q)
    return f

ordinary = {n: set() for n in range(1, 5)}
by_cosine = {}
ordinary_rows = 0
for n in ordinary:
    for vals in product(X[:n], repeat=4):
        if len(set(vals)) != n:
            continue
        f = kept(vals, n)
        ordinary[n].add(f)
        j = s.expand(J.subs(dict(zip(R, vals)), simultaneous=True))
        if f in by_cosine:
            assert s.rem(s.expand(j*j-by_cosine[f]**2), f, *X) == 0
        else:
            by_cosine[f] = j
        if n == 4:
            assert j != 0 and any(
                s.expand(s.diff(f, u)*s.diff(j, v)-s.diff(f, v)*s.diff(j, u))
                != 0 for u, v in combinations(X, 2))
        ordinary_rows += 1
assert ordinary_rows == 75
assert [len(ordinary[n]) for n in ordinary] == [1, 4, 6, 3]

boundary = {n: set() for n in range(1, 4)}
boundary_rows = 0
for n in boundary:
    for vals in product(X[:n], repeat=3):
        if len(set(vals)) != n:
            continue
        f = kept((1, *vals), n)
        assert f not in ordinary[n], (n, vals, f)
        boundary[n].add(f)
        boundary_rows += 1
assert boundary_rows == 13
assert [len(boundary[n]) for n in boundary] == [1, 4, 3]
print("ordinary assignments / factor groups:", ordinary_rows, [len(v) for v in ordinary.values()])
print("one-unit assignments / new factor groups:", boundary_rows, [len(v) for v in boundary.values()])
print("one-unit / ordinary factor collisions:", 0)

ps = sorted({s.expand(F.subs(dict(zip(R, v)), simultaneous=True))
             for v in permutations(X)}, key=str)
assert len(ps) == 3
differences = {(x-y)*(z-w), (x-z)*(y-w), (x-w)*(y-z)}
allowed = {s.expand(sign*f*(sum(X)-3)) for f in differences for sign in (-1, 1)}
assert all(s.expand(f-g) in allowed for f, g in combinations(ps, 2))
assert {s.Poly(f, *X).monic().as_expr() for f in ps} == ordinary[4]
print("all-distinct placement differences:", 3, "each has the sum-minus-three factor")

p, m0 = s.symbols("p m0")
a0, b0 = p, 1-p
assert s.expand(b0*(b0-m0)**2+a0*(a0-m0)**2
                -(1-m0)**2-a0*b0*(4*m0-3)) == 0
assert s.expand((a0-m0)*(b0-m0)-a0*b0+m0*(1-m0)) == 0
print("midpoint bound: exact quadratic identity verified")

for r in range(4, 9):
    m = s.symbols("m")
    count = r*(17-r)-m
    strict_count = r*(16-r)-m
    assert strict_count-(46-m) > 0
    if r >= 6:
        assert count-(64-m) > 0
print("N17: at least 3 strictly long labels for matching >=4; at least 4 weakly long for matching >=6")
