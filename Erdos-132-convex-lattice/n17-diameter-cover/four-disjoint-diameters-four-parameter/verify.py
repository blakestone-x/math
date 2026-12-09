#!/usr/bin/env python3
"""Exact pair-factor audit for four disjoint unit diameters."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

import sympy as sp

a, b, c, d = R = sp.symbols("a b c d")
X = sp.symbols("x1:5")
G = sp.Matrix([[2, 1+a-b, 1+c-d],
               [1+a-b, 2*a, a+c-1],
               [1+c-d, a+c-1, 2*c]])
F = sp.expand(-G.det()/2)
J = a + d - b - c

def strict_box_sign(f):
    """For an affine polynomial, prove a strict sign at each interior point."""
    if sp.Poly(f, *X).total_degree() > 1:
        return False
    v = [f.subs(dict(zip(X, p))) for p in product((0, 1), repeat=4)]
    return ((min(v) >= 0 and max(v) > 0) or
            (max(v) <= 0 and min(v) < 0))

def words(w=(0,), n=1):
    if len(w) == 4:
        yield w, n
        return
    for i in range(n+1):
        yield from words((*w, i), max(n, i+1))

def main():
    groups = defaultdict(list)
    independence_checks = 0
    for w, n in words():
        for p in permutations(range(n)):
            u = tuple(p[i] for i in w)
            f = F.subs(dict(zip(R, (X[i] for i in u))), simultaneous=True)
            j = sp.expand(J.subs(dict(zip(R, (X[i] for i in u))), simultaneous=True))
            kept = []
            for factor, e in sp.factor_list(f)[1]:
                if strict_box_sign(factor):
                    continue
                kept.append(sp.Poly(factor, *X).monic().as_expr())
            assert len(kept) == 1
            g = kept[0]
            assert g.free_symbols == set(X[:n])
            for x in X[:n]:
                coeff = sp.Poly(g, x).LC()
                assert strict_box_sign(coeff)
            if j != 0:
                assert any(sp.expand(sp.diff(g, a) * sp.diff(j, b)
                                     - sp.diff(g, b) * sp.diff(j, a)) != 0
                           for a, b in combinations(X[:n], 2))
                independence_checks += 1
            groups[n, g].append((u, j))
            if p == tuple(range(n)):
                print("".join(map(str, w)), n, sp.factor(g), "J =", j)
    for (n, g), rows in groups.items():
        j0 = rows[0][1]
        for u, j in rows:
            assert sp.rem(sp.expand(j*j-j0*j0), g, *X) == 0, (u, g)
    assert Counter(n for n, _ in groups) == {1: 1, 2: 4, 3: 6, 4: 3}
    assert sum(map(len, groups.values())) == 75 and independence_checks == 70
    # Four distinct labels: after fixing one label and J, the residual
    # polynomial in two variables always has a unit coefficient.
    m, t = sp.symbols("fixed_label fixed_J")
    for x in R:
        y = next(a for a in R if a != x)
        others = [a for a in R if a not in (x, y)]
        P = F.subs({x: m, y: sp.solve(J-t, y)[0].subs(x, m)},
                   simultaneous=True)
        assert any(c in (1, -1) for c in sp.Poly(P, *others).coeffs())
    print("15 equality profiles; 75 assignments; monic groups", sorted(Counter(n for n, _ in groups).items()))
    print("same monic factor implies same cosine square; 70 nonzero-cosine polynomial/linear independence checks")
    print("4 fixed-label and fixed-cosine fiber checks for all-distinct cubic")

if __name__ == "__main__":
    main()
