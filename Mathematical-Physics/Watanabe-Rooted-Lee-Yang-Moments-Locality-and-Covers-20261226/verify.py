"""Exact finite checks by spin enumeration. Requires Python 3.10+, no packages."""
from fractions import Fraction as F
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, prod

K = 14


def series(a, b):
    """Division to order K inclusive."""
    y = []
    for i in range(K + 1):
        s = a[i] if i < len(a) else F(0)
        y.append((s - sum(b[j]*y[i-j] for j in range(1, min(i+1, len(b))))) / b[0])
    return y


def square(a):
    b = [F(0)] * (2*len(a)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(a):
            b[i+j] += x*y
    return b


def transform(a):
    """Coefficients after substituting 1-w for the argument."""
    return [(-1)**j * sum(comb(i, j)*a[i] for i in range(j, len(a)))
            for j in range(len(a))]


class Model:
    # Edges are (u, v, exp(-2J), cyclic_shift). The shift only affects lifts.
    def __init__(self, n, edges, sheets=1):
        arcs = [(s*n+u, ((s + bit) % sheets)*n+v, b)
                for u, v, b, bit in edges for s in range(sheets)]
        N = n*sheets
        self.atoms = []
        coefficients = [[F(0)] * (N+1) for _ in range(n+1)]
        for spins in product((-1, 1), repeat=N):
            weight = prod((b for u, v, b in arcs if spins[u] != spins[v]), start=F(1))
            field = tuple(sum(spins[j::n]) for j in range(n))
            self.atoms.append((field, weight))
            # Multiply factors 1+sigma*t, t=tanh h.
            p = [weight]
            for s in spins:
                p = [x+s*y for x, y in zip(p+[0], [0]+p)]
            for row, sign in zip(coefficients, (1,)+spins[:n]):
                for j, x in enumerate(p):
                    row[j] += sign*x / (2**N)
        self.den = coefficients[0][::2]
        self.num = [c[1::2] for c in coefficients[1:]]
        self.p = transform(self.den)
        self.q = [series(transform(c), self.p) for c in self.num]
        self.Z = sum(weight for _, weight in self.atoms)
        assert self.p[0] == 1
        assert all(c[0] == 1 for c in self.q)

    @cache
    def moment(self, sites):
        if len(sites) % 2:
            return F(0)
        return sum(w*prod(field[i] for i in sites)
                   for field, w in self.atoms) / self.Z

    @cache
    def cumulant(self, sites):
        # Split off the block of the first mark in a set partition.
        value = self.moment(sites)
        for size in range(2, len(sites), 2):
            for rest in combinations(range(1, len(sites)), size-1):
                block = (sites[0],) + tuple(sites[j] for j in rest)
                others = tuple(x for j, x in enumerate(sites) if j and j not in rest)
                value -= self.cumulant(block)*self.moment(others)
        return value


def lift_test(name, n, edges, thresholds, phase_signs=None):
    base, lift = (Model(n, edges, m) for m in (1, 2))
    assert all(x >= 0 for x in series(square(base.p), lift.p))
    if thresholds is None:
        # The disjoint-cycle example of Watanabe, §13.2.
        assert series(lift.p, square(base.p))[9] > 0
        print(name, "quotient and reverse-quotient obstruction checked")
        return
    for i, first in enumerate(thresholds):
        for k in range(K + 1):
            d = lift.q[i][k] - base.q[i][k]
            assert (d > 0 if k >= first else d == 0)
    checked = 0
    for r in (1, 2, 3):
        for sites in combinations_with_replacement(range(n), 2*r):
            # Summing also at the root gives twice the rooted value.
            delta = lift.cumulant(sites) - 2*base.cumulant(sites)
            assert (-1)**(r-1)*delta > 0
            checked += 1
    if phase_signs is not None:
        # The base has three vertices, so tan^2(t_G) is rational.
        u = base.den[0]/base.den[1]
        assert u > 0 and len(base.den) == 2
        # Positive multiple of Im of pinned sum at t_G.
        signs = [sum(x*(-u)**j for j, x in enumerate(row)) for row in lift.num]
        assert [(x > 0)-(x < 0) for x in signs] == phase_signs
    print(name, "first strict degrees", thresholds, "cumulants checked", checked,
          "pinned signs", phase_signs)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    path = [(i, i+1, F(1, i+2), 0) for i in range(5)]
    before = Model(6, path[:-1])
    after = Model(6, path)
    for i in range(6):
        for k in range(K+1):
            d = after.q[i][k] - before.q[i][k]
            assert (d > 0 if k >= 1+max(4-i, 0) else d == 0)
    print("Edge addition checked through degree", K)
    triangle = [(0, 1, F(1, 2), 0), (1, 2, F(2, 3), 0), (2, 0, F(2, 5), 1)]
    lift_test("triangle", 3, triangle, [3]*3, [0]*3)
    lift_test("doubled side", 3, triangle+[(0, 1, F(1, 3), 1)],
              [2, 2, 3], [0, 0, -1])
    lift_test("tail", 5, triangle+path[2:4], [3, 3, 3, 4, 5])
    lift_test("negative K5", 5, [(i, j, F(i+1, j+3), 1)
                                 for i, j in combinations(range(5), 2)], [3]*5)
    dumbbell = [(i, i+1, F(1, 10), bit) for i in (0, 2) for bit in (0, 1)]
    lift_test("disjoint cycles", 4, dumbbell+[(1, 2, F(9, 10), 0)], None)
