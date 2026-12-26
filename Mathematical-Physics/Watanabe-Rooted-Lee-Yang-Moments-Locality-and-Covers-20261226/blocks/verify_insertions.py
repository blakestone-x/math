"""Checks for insertions.md and gluing.md by rational spin enumeration.
Python 3.12, SymPy 1.14.0. Edges (u,v,p,q,twist) have exp(-2J)=p/q.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, prod
from sympy import Symbol, intervals


def spins(n, edges):
    for sigma in product((1, -1), repeat=n):
        # A common scaling clears all denominators.
        weight = prod(q if sigma[u] == sigma[v] else p for u, v, p, q, _ in edges)
        yield sigma, weight


def cycle(n, twist=0):
    return [(i, (i+1) % n, 1+i, 3+2*i, int(i == 0)*twist)
            for i in range(n)]


def leaves(n, sites):
    return [(v, n+j, 1+b, 3+j+b, b) for j, v in enumerate(sites) for b in (0, 1)]


def insertion_check(n, edges, boundary):
    atoms = list(spins(n, edges))
    lists = [z for k in (2, 4, 6)
             for z in combinations_with_replacement(boundary, k)]
    tested = 0

    @cache
    def total(mask):
        return sum(w*prod(s[i] for i in range(n) if (mask >> i) & 1) for s, w in atoms)

    for B in range(1 << n):
        if B.bit_count() % 2:
            continue
        assert total(B) > 0

        @cache
        def moment(items):
            mask = B
            for i in items:
                mask ^= 1 << i
            return F(total(mask), total(B))

        @cache
        def pfaffian(items):
            if not items:
                return F(1)
            return sum((-1)**(j+1)*moment((items[0], items[j]))
                       * pfaffian(items[1:j]+items[j+1:]) for j in range(1, len(items)))

        @cache
        def cumulant(items):
            # Direct partition formula grouped by the block containing index zero.
            value = moment(items)
            for k in range(2, len(items), 2):
                for J in combinations(range(1, len(items)), k-1):
                    u = (items[0],) + tuple(items[j] for j in J)
                    v = tuple(x for j, x in enumerate(items) if j and j not in J)
                    value -= cumulant(u)*moment(v)
            return value

        actual = []
        for items in lists:
            assert moment(items) == pfaffian(items)
            actual.append((-1)**(len(items)//2-1)*cumulant(items))
        if B == 0:
            base = actual
            assert min(base) >= 0
        else:
            assert all(x >= y for x, y in zip(actual, base))
            tested += len(lists)
    return tested


def polynomial(n, pairs, pinned, x):
    # The phase zero is a zero of Im P_i(t). Divide by cos(t)^n tan(t).
    # For the base use the real part of Z(t) divided by cos(t)^n.
    by_minus = defaultdict(int)
    for sigma, weight in pairs:
        if pinned is None or sigma[pinned] == 1:
            by_minus[sigma.count(-1)] += weight
    parity = int(pinned is not None)
    poly = 0
    for d in range(parity, n+1, 2):
        coeff = sum(w*sum((-1)**q*comb(k, q)*comb(n-k, d-q) for q in range(d+1))
                    for k, w in by_minus.items())
        poly += (-1)**(d//2)*coeff*x**(d//2)
    return poly


def pinned_check(name, n, edges, equal):
    lift = [(u+s*n, v+(s ^ b)*n, p, q, 0)
            for u, v, p, q, b in edges for s in range(2)]
    pairs = list(spins(2*n, lift))
    x = Symbol("x")
    polys = [polynomial(n, spins(n, edges), None, x)]
    polys.extend(polynomial(2*n, pairs, j, x) for j in range(n))
    first = {}
    # Joint isolation preserves exact equalities of algebraic roots.
    for j, ((lo, hi), mult) in enumerate(intervals(polys, strict=True)):
        if hi <= 0:
            continue
        assert lo >= 0
        for k in mult:
            first.setdefault(k, j)
    assert len(first) == n+1
    assert all(first[i+1] <= first[0] for i in range(n))
    found = {i for i in range(n) if first[i+1] == first[0]}
    assert found == equal
    print(name, "verified at", n, "fibers, equality at", sorted(found))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    # Boundary pentagon plus diagonals, then a wheel with one interior marked site.
    total = insertion_check(5, cycle(5)+[(0, 2, 1, 2, 0), (0, 3, 3, 8, 0)], range(5))
    total += insertion_check(6, cycle(5)+[(i, 5, 1, i+2, 0) for i in range(5)], range(5))
    print("Boundary Pfaffians and signed cumulants checked for", total, "nonempty insertions and lists.")
    pinned_check("triangle with tail", 4, cycle(3, 1)+[(0, 3, 3, 8, 0)], {0, 1, 2})
    pinned_check("dumbbell", 4, [(0, 1, 3, 7, 0)]+leaves(2, [0, 1]), set())
    pinned_check("three contacts", 7, cycle(4, 1)+leaves(4, [0, 1, 2]), set())
    pinned_check("triangulated block", 7,
                 cycle(4)+[(0, 2, 3, 5, 0)]+leaves(4, [0, 1, 2]), set())
    pinned_check("K4 host", 6, cycle(4)+[(0, 2, 3, 7, 0), (1, 3, 1, 2, 0)]
                 +leaves(4, [0, 1]), set())
