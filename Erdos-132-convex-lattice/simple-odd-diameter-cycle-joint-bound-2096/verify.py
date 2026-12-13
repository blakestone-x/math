"""Rational diagnostics for the simple odd-cycle joint bound.

Only finite bookkeeping is checked here. The proof of the geometric
inputs and the uniform inequalities is analytic.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd


def indices(h):
    m = h//2
    assert h == 2*m+1 and m >= 3 and gcd(h,m) == 1
    legs, junctions, chords, endpoints, slots = [Counter() for _ in range(5)]

    def pair(a,b):
        return tuple(sorted((a % h,b % h)))

    for t, side in product(range(h), (-1,1)):
        # p is the neighbor, v the mate opposite the side of the charge.
        p, v, z = t+side, t-side*(m+1), t-side*(m+2)
        legs[pair(p,v)] += 1
        junctions[v % h] += 1
        chords[pair(p,z)] += 1
        slots[t, side] += 1
        # This slot + its reflected partner v -> z
        assert (z-v) == -side
        assert pair(z,v+side*(m+2)) == pair(p,z)
        # The two outside neighbors assigned to a selected X_v.
        endpoints[v % h, p % h] += 1
        assert t % h in ((v+m) % h, (v-m) % h)
        assert p % h in ((v+m-1) % h, (v-m+1) % h)

    assert legs == Counter({pair(t,t+m-1): 2 for t in range(h)})
    assert junctions == Counter({t: 2 for t in range(h)})
    assert chords == Counter({pair(t,t+m-2): 2 for t in range(h)})
    assert len(endpoints) == len(slots) == 2*h
    assert all(c == 1 for c in endpoints.values())


def charge():
    arcs = 0
    for u,x,v,y in product((0,1), repeat=4):
        def b(a,z):
            return F(2,3)+F(z,3)-F(1-a,6)

        def load(a,z):
            return a * F(1+z,2)

        for s in range(31):
            budget = b(u,x)+b(v,y)+F(4*s,3)
            used = 2 if s else load(u,x)+load(v,y)
            err = F(s+4-u-v-x-y,15)
            assert budget-used >= err
            assert (budget == used) == (s == 0 and u+x+v+y == 4)
            arcs += 1
    return arcs


if __name__ == "__main__":
    print("PASS: local charge rows:", charge())
    cases = orders = 0
    for h in range(7, 502, 2):
        indices(h)
        orders += 1
        for t in range(h):
            n, a, b = 2*h+t, 3*h, 2*h+2*t
            assert a > n and 2*a+3*b == 6*n and 5*min(a,b) < 6*n
            cases += 1
    print("PASS: cyclic inventories:", orders)
    print("PASS: equality-family arithmetic rows:", cases)
