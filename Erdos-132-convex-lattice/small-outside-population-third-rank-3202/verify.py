#!/usr/bin/env python3
"""Check signed ledger identities and integer consequences exactly."""

from collections import Counter
from fractions import Fraction as F
from itertools import product

def plus(*expressions):
    acc = Counter()
    for expr in expressions:
        acc.update(expr)
    return {key: value for key, value in acc.items() if value}

def neg(expr):
    return {key: -value for key, value in expr.items()}

# Use coefficient dictionaries, with signed multiplicities.
strip = dict(c=1, q=-1, w=1)
columns = dict(a=1, u=2, s=1, i=-1, j=-1, b=1, h=-2, Astar=1, L=-1, Delta=-1)
pins = dict(i=2)
inside = dict(s=1)
population = dict(a=1, c=1, s=1)
first = plus(strip, columns, pins, inside, neg(population))
expected_first = dict(q=-1, w=1, b=1, i=1, j=-1, s=1, h=-2,
                      Astar=1, u=2, L=-1, Delta=-1)
assert first == expected_first
unit_residual = dict(j=1, q=2, g=-1, i=-1, beta=-1, u=-1, b=-1, w=-1, rho=-1)
reduced = dict(q=1, g=-1, beta=-1, u=1, s=1, h=-2, Astar=1, rho=-1, L=-1, Delta=-1)
assert plus(first, unit_residual) == reduced
vacancy_slack = dict(h=2, q=-2, j=-1)
final = dict(s=1, q=1, g=-2, beta=-2, Astar=1, rho=-2,
             i=-1, b=-1, w=-1, L=-1, Delta=-1)
assert plus(reduced, vacancy_slack, unit_residual) == final

# Check the lower threshold including no-cuts, cut equality, and stars.
roles = 0
for h in range(3, 15):
    for q, beta in product(range(h + 1), range(1, h + 1)):
        for g, Astar in product((0,) if q == 0 else range(q, q+4), range(beta)):
            threshold = 2*g-q+2*beta-Astar+2
            assert threshold >= g+beta+3
            assert threshold >= (5 if q else 4)
            for s in range(threshold + 1):
                assert s+q-2*g-2*beta+Astar-2 <= 0
                roles += 1
for n in (25, 26):
    for h in range(4, 9):
        q = 8-h
        a_plus_c_min = 8 + 2*h + 1 - 3 + 2*q
        assert a_plus_c_min == 22
        assert n-a_plus_c_min <= (5 if q else 4)
assert F(1, 2) + 2*F(1, 12) == F(2, 3)
assert 2*F(7, 9) > F(4, 3)
print("three signed coefficient identities verified")
print("integer footprint thresholds verified:", roles)
print("h+q=8 original incidence lower bound: 22")
print("double-vacancy deficit upper coefficient: 2/3 (strict)")
