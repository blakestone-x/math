"""Exact finite checks of block selection, matrix clipping and thinning.

No Gaussian probability is estimated. The calculations use rational
orthogonal bases, integer weights and finite locally dependent toy laws.
"""
from fractions import Fraction as F
from itertools import product
from math import prod
from random import Random


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def add(A, B):
    return [[x+y for x, y in zip(a, b)] for a, b in zip(A, B)]


def assemble(basis, eig):
    # The columns encoded by basis are orthogonal of squared norm 2.
    rows = list(zip(*basis))
    return [[sum(x*y*l/2 for x, y, l in zip(r, c, eig))
             for c in rows] for r in rows]


def check_clipping():
    rng = Random(20261228)
    count = 0
    for n in range(1, 6):
        for _ in range(24):
            # A Householder reflection mixes coordinates while keeping
            # the exact spectral decomposition available.
            x = [F(rng.randrange(1, 10)) for i in range(n)]
            basis0 = [[F(i == j)-2*x[i]*x[j]/dot(x, x) for j in range(n)]
                      for i in range(n)]
            basis = [v+[sign*y for y in v]
                     for sign in [1, -1] for v in basis0]
            assert all(dot(v, w) == 2*(i == j)
                       for i, v in enumerate(basis) for j, w in enumerate(basis))
            rho = [F(rng.randrange(-10, 11), 10) for _ in range(n)]
            eig = [1+sign*r for sign in [1, -1] for r in rho]
            R = assemble(basis, eig)
            assert all(R[i][j] == (i == j)
                       for st in [0, n] for i in range(st, st+n)
                       for j in range(st, st+n))
            J = sum((x-(i == j))**2 for i, row in enumerate(R)
                    for j, x in enumerate(row))
            assert J == 2*dot(rho, rho)
            for a in [F(1, 100), F(1, 7), F(1, 2), F(7, 8)]:
                cut = [max(F(0), v-1-a) for v in eig]
                eig0 = [v-d for v, d in zip(eig, cut)]
                R0, R1 = assemble(basis, eig0), assemble(basis, cut)
                assert add(R0, R1) == R
                tr1 = sum(row[i] for i, row in enumerate(R1))
                assert tr1 == sum(cut) <= J/a
                assert min(eig0) >= 0 and max(eig0) <= 1+a
                for st in [0, n]:
                    block_trace = sum(R1[i][i] for i in range(st, st+n))
                    for j in range(n):
                        # Test the entire diagonal block in its eigenbasis.
                        assert (cut[j]+cut[j+n])/2 <= block_trace
                        if block_trace <= a**4:
                            assert (eig0[j]+eig0[j+n])/2 >= 1-a**4
                count += 1
    print("Rational covariance clipping and PSD certificates:", count)


def check_marks():
    rng = Random(271828)
    total = 0
    for n in range(1, 7):
        states = list(product([0, 1], repeat=n))
        weights = [rng.randrange(1, 21) for _ in states]
        # A joint law on exceedance configurations with no independence.
        for a, b in [(0, 1), (1, 9), (1, 2), (3, 4), (1, 1)]:
            left = sum(w*(b-a)**sum(s)*b**(n-sum(s))
                       for w, s in zip(weights, states))
            right = sum(a**sum(m)*(b-a)**(n-sum(m))*
                        sum(w for w, s in zip(weights, states) if not dot(m, s))
                        for m in states)
            assert left == right
            # A multiplicative bound on each marked set factors on average.
            factors = [F(rng.randrange(1, 11), 11) for _ in range(n)]
            p = F(a, b)
            direct = sum(p**sum(m)*(1-p)**(n-sum(m))*
                         prod(q for bit, q in zip(m, factors) if bit)
                         for m in states)
            assert direct == prod(1-p+p*q for q in factors)
            total += len(states)**2
    print("Dependent violation and independent mark configurations:", total)


def check_cutoffs():
    count = 0
    for n in range(1, 5):
        masks = list(product([0, 1], repeat=n))
        for chi in product([F(0), F(1, 3), F(2, 3), F(1)], repeat=n):
            for s in masks:
                cost = max(x*x*b for x, b in zip(chi, s))
                assert cost <= any(x*b for x, b in zip(chi, s))
                assert any(s)-cost <= sum(b for x, b in zip(chi, s) if x < 1)
                for j in range(n):
                    assert cost >= chi[j]**2*s[j]
                    changed = max(x*x*(b if i != j else 1-b)
                                  for i, (x, b) in enumerate(zip(chi, s)))
                    assert abs(cost-changed) <= chi[j]**2
                count += 1
    print("Soft maximum cutoff configurations:", count)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    check_clipping()
    check_marks()
    check_cutoffs()
    print("PASS finite exact checks only")
