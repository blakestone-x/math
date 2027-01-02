#!/usr/bin/env python3
"""Exact integer diagnostic for complementary-index interaction decomposition.
This tests arithmetic reconstruction and congruences, not existence of CSA modules.
"""
from itertools import product
from random import Random
from math import prod

rng = Random(20270102)
cases = cells = marginal_entries = 0
for m in range(2, 6):
    axes = range(m)
    masks = range(1 << m)
    full = (1 << m) - 1
    for trial in range(100):
        # Nonmaximal pattern: arbitrary shared-slot groups.
        # beta(H) is 2 to the number of groups represented by H.
        groups = [rng.randrange(max(1, m//2)) for _ in axes]
        def beta(mask):
            return 2 ** len({groups[i] for i in axes if mask >> i & 1})
        widths = [[rng.randrange(1, 4) for _ in range(2)] for i in axes]
        V = [v for v in product(range(2), repeat=m) if rng.randrange(3)]
        if not V:
            V = [(0,) * m]
        labels = {v: list(product(*(range(widths[i][v[i]]) for i in axes))) for v in V}
        # Integral interaction coefficients on non-distinguished label bases.
        u = {}
        for mask in masks:
            J = [i for i in axes if mask >> i & 1]
            for pj in {tuple(v[i] for i in J) for v in V}:
                for aj in product(*(range(1, widths[i][p]) for i,p in zip(J,pj))):
                    u[mask,pj,aj] = rng.randrange(-3,4)
        table = {v: {a: 0 for a in labels[v]} for v in V}
        for (mask,pj,aj), val in u.items():
            J = [i for i in axes if mask >> i & 1]
            comp = [i for i in axes if not mask >> i & 1]
            for v in V:
                if tuple(v[i] for i in J) != pj:
                    continue
                for a in labels[v]:
                    if any(a[i] for i in comp):
                        continue
                    coeff = beta(full ^ mask) * val
                    for i, j in zip(J, aj):
                        coeff *= (a[i] == j) - (a[i] == 0)
                    table[v][a] += coeff
        recovered = {}
        for v in V:
            for mask in masks:
                J = [i for i in axes if mask >> i & 1]
                marg = {}
                for a,n in table[v].items():
                    aj = tuple(a[i] for i in J)
                    marg[aj] = marg.get(aj, 0) + n
                for aj,n in marg.items():
                    assert n % beta(full ^ mask) == 0
                    marginal_entries += 1
                    key = (mask,tuple(v[i] for i in J),aj)
                    if all(aj):  # rho preserves non-distinguished coefficients
                        got = n // beta(full ^ mask)
                        assert key not in recovered or recovered[key] == got
                        recovered[key] = got
            cells += len(table[v])
        assert recovered == u
        cases += 1

# Exact dependent two-axis example: old maximal product 4 not valid.
for t in (((2,0),(0,0)),((3,1),(1,1))):
    total = sum(map(sum,t))
    assert total % 2 == 0 and total % 4 != 0
    assert all(sum(row)%2 == 0 for row in t)
    assert all(sum(col)%2 == 0 for col in zip(*t))
print(f"PASS: {cases} dependent-pattern systems; {cells} table cells; {marginal_entries} marginal entries; both quaternion-example tables.")
