#!/usr/bin/env python3
"""Exact combinatorial diagnostics of weighted arithmetic Euler interactions.

Tests local split chain predecessor rows, actual arithmetic projection
equivalence for repeated quadratic point fields, integer interaction generation
and recovery, and split count vs arithmetic counts. Synthetic nested congruence
patterns are arithmetic tests only, not assertions about possible CSA indices.
"""
from itertools import product
from collections import defaultdict
from random import Random
from math import lcm, prod

rng = Random(20270102)
row_checks = wrap_checks = 0
for r in range(1, 9):
    for _ in range(30):
        widths = [rng.randint(1, 5) for _ in range(r)]
        cols = [j for j,h in enumerate(widths) for _ in range(h)]
        for a in range(r):
            # t-exponents of a primitive row of the split hereditary order.
            row = [int(a < j) for j in cols]
            radical = [int(a <= j) for j in cols]
            pred = (a-1) % r
            prev = [int(pred < j) for j in cols]
            if a == 0:
                prev = [e+1 for e in prev]
                wrap_checks += 1
            assert radical == prev
            assert sum(c==a for c in cols) == widths[a]
            row_checks += 1

def projection(v, J):
    # E^tensor m for a common separable quadratic field has factors
    # determined by signs of embeddings up to simultaneous conjugation.
    # Represent J projection by relative signs, normalizing first J sign.
    if not J:
        return ()
    return tuple(v[i]*v[J[0]] for i in J)

def interaction_value(label, aj):
    # e_j - e_(j-1) for j=1,...,r-1; spanning path of cyclic edges.
    return int(label==aj)-int(label==aj-1)

cases = table_cells = marginal_checks = interaction_checks = 0
for m in range(2, 5):
    axes = tuple(range(m))
    full = (1 << m)-1
    masks = tuple(range(1 << m))
    subsets = {mask:tuple(i for i in axes if mask >> i & 1) for mask in masks}
    factors = [(1,)+s for s in product((-1,1), repeat=m-1)]
    for trial in range(36):
        V = [v for v in factors if rng.randrange(4)] or [factors[0]]
        widths = [rng.randint(1,3) for _ in axes]
        labs = list(product(*(range(r) for r in widths)))
        # Actual constant quaternion parity family, or synthetic nested
        # congruences with varying arithmetic simple division multipliers.
        actual_quaternion = trial%2==0
        b = {v:(2 if m%2 else 1) if actual_quaternion else rng.choice((1,2,4))
             for v in V}
        def gamma(mask,w):
            matches = [b[v] for v in V if projection(v,subsets[mask])==w]
            assert matches
            if actual_quaternion:
                return matches[0]
            # LCM decreases along specialization; additional power-of-two
            # congruences form a consistent synthetic nested lattice.
            return lcm(*matches) * 2**(m-len(subsets[mask]))
        coeff = {}
        y = {v:dict.fromkeys(labs,0) for v in V}
        for mask,J in subsets.items():
            rest = tuple(i for i in axes if not mask>>i&1)
            for w in {projection(v,J) for v in V}:
                g = gamma(mask,w)
                for aj in product(*(range(1,widths[i]) for i in J)):
                    u = rng.randint(-3,3)
                    coeff[mask,w,aj]=u
                    for v in V:
                        if projection(v,J)!=w:
                            continue
                        for a in labs:
                            if any(a[i] != 0 for i in rest):
                                continue
                            y[v][a] += g*u*prod(interaction_value(a[i],j)
                                                for i,j in zip(J,aj))
        # All weighted interactions give integral arithmetic count d=y/b_v.
        for v in V:
            d = {a:n//b[v] for a,n in y[v].items()}
            assert all(d[a]*b[v]==n for a,n in y[v].items())
            table_cells += len(labs)
        coherence = {}
        recovered = {}
        for v in V:
            for mask,J in subsets.items():
                w=projection(v,J)
                marg=defaultdict(int)
                for a,n in y[v].items():
                    marg[tuple(a[i] for i in J)]+=n
                g=gamma(mask,w)
                for aj,n in marg.items():
                    assert n % g == 0
                    key=mask,w,aj
                    assert key not in coherence or coherence[key]==n
                    coherence[key]=n
                    marginal_checks+=1
                # Projection rho changes only coefficients with a zero
                # coordinate. For positive indices, cumulative tail sums
                # invert the adjacent-difference tensor basis.
                for aj in product(*(range(1,widths[i]) for i in J)):
                    val=sum(n for a,n in marg.items()
                            if all(k>=j for k,j in zip(a,aj)))//g
                    key=mask,w,aj
                    assert key not in recovered or recovered[key]==val
                    recovered[key]=val
                    interaction_checks+=1
        assert recovered==coeff
        cases+=1

# Constant Hamilton quaternion examples in paper:
# arithmetic cell index b = 1 (even number) or 2 (odd);
# external tensor of m arithmetic simples multiplies by 2^m/b.
for m in (2,3,4):
    b=2 if m%2 else 1
    assert 2**m//b == (4 if m in (2,3) else 16)
    arith={a:prod(1 if j==0 else -1 for j in a)
           for a in product((0,1),repeat=m)}
    y={a:b*n for a,n in arith.items()}
    assert all(n%b==0 for n in y.values())
    for axis in range(m):
        marg=defaultdict(int)
        for a,n in arith.items():
            marg[a[:axis]+a[axis+1:]]+=n
        assert set(marg.values())=={0}
    assert set(n+1 for n in arith.values())=={0,2}

print(f"PASS: {row_checks} local predecessor rows ({wrap_checks} cyclic wraps); "
      f"{cases} arithmetic Euler interaction systems, {table_cells} cells, "
      f"{marginal_checks} marginal entries, {interaction_checks} recovered interaction coefficients; "
      "nonsplit quaternion multiplicity examples.")
