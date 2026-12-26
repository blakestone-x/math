"""Verify Theorem 7. Python 3.12 and SymPy 1.14.0.

No transfer matrix in the spin calculation. Isolate the real roots
for all ring sizes together, preserving shared algebraic roots exactly.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import comb

from sympy import Symbol, intervals

from verify import K, Model


def check_walks():
    # Compare the logarithmic derivative from the f_m recurrence to
    # actual closed-walk counts. All series use rational coefficients.
    a, b = [2] + [0]*35, [1] + [0]*35
    prev = None
    for m in range(1, 17):
        coeff = [Q(0)]
        walks = {0: 1}
        counts = [1]
        for k in range(1, len(b)):
            for _ in range(2):
                new = defaultdict(int)
                for pos, count in walks.items():
                    for step in (-1, 1):
                        if abs(pos+step) < m:
                            new[pos+step] += count
                walks = new
            counts.append(walks.get(0, 0))
            coeff.append(Q(-k*b[k], m) - sum(coeff[k-j]*b[j] for j in range(1, k+1)))
            assert 2*coeff[k] == counts[k]
            if prev is not None:
                assert (counts[k] > prev[k] if k >= m-1 else counts[k] == prev[k])
        prev = counts
        a, b = b, [1] + [b[j]-a[j-1] for j in range(1, len(b))]
    print("Walk counts and exact formal derivatives matched for m=1..16 and k=1..35.")


def angle_poly(model, direction, m, x):
    # F(t)/cos(t)^N is an even polynomial in tan(t) for integer directions.
    # Group configurations by the total weight carried by negative spins.
    N = m*sum(direction)
    groups = defaultdict(Q)
    for field, weight in model.atoms:
        marked = sum(s*l for s, l in zip(field, direction))
        groups[(N-marked)//2] += weight
    poly = 0
    for j in range(N//2+1):
        coeff = 0
        for neg, w in groups.items():
            coeff += w * sum((-1)**b*comb(neg, b)*comb(N-neg, 2*j-b)
                             for b in range(2*j+1))
        poly += (-1)**j*coeff*x**j
    return poly


def order_check(models, direction):
    x = Symbol("x")
    polys = [angle_poly(a, direction, m, x) for m, a in enumerate(models, 1)]
    events = []
    for (lo, hi), mult in intervals(polys, strict=True):
        assert lo >= 0 and hi > 0 and all(v == 1 for v in mult.values())
        events.append(set(i+1 for i in mult))
    # A possible root at pi/2 and the reflected roots up to pi.
    middle = {m for m in range(1, len(models)+1) if (m*sum(direction)) % 2}
    events = events + ([middle] if middle else []) + list(reversed(events))
    count = [0]*(len(models)+1)
    for event in events:
        for m in event:
            count[m] += 1
        for m in event:
            j = count[m]
            for ell in range(1, len(models)+1):
                assert count[ell] == (ell*(2*j-1)+m)//(2*m)
                assert (ell in event) == (ell*(2*j-1) == m*(2*count[ell]-1))
                if ell > m:
                    assert count[ell] - int(ell in event) >= j
    assert count[1:] == [m*sum(direction) for m in range(1, len(models)+1)]
    return sum(count)


def example(name, edges, R):
    models = [Model(3, edges, m) for m in range(1, 5)]
    r = min(R)
    checks = 0
    for m, a in enumerate(models, 1):
        for ell, b in enumerate(models[m:], m+1):
            for i in range(3):
                for k in range(K+1):
                    d = b.q[i][k] - a.q[i][k]
                    assert (d > 0 if k >= (m-1)*r+R[i] else d == 0)
            for s in range(1, 4):
                for sites in combinations_with_replacement(range(3), 2*s):
                    delta = b.cumulant(sites)/ell - a.cumulant(sites)/m
                    assert (-1)**(s-1)*delta > 0
                    checks += 1
    u = models[0].den[0] / models[0].den[1]  # tan^2 of first base zero
    assert u > 0
    ratios = []
    for m, model in enumerate(models, 1):
        real = sum(c*(-u)**j for j, c in enumerate(model.den))
        for i, row in enumerate(model.num):
            imag = sum(c*(-u)**j for j, c in enumerate(row))  # scaled by cot(t)
            if m % 2:
                assert real == 0 and (-1)**(m//2)*imag > 0
            else:
                assert (-1)**(m//2)*real > 0
                # In these examples the designated crossing cycle is unique.
                assert (imag == 0 if R[i] == r else (-1)**(m//2)*imag > 0)
                if m == 2:
                    ratios.append(imag/real)
                else:
                    assert imag/real == ratios[i]
    ranks = sum(order_check(models, direction)
                for direction in ((1, 1, 1), (1, 0, 2), (1, 0, 0), (2, 3, 1)))
    print(f"{name}: q through k={K}, {checks} strict cumulant tests, "
          f"{ranks} zeros ordered exactly and pinned signs verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_walks()
    example("triangle", [(0, 1, Q(1, 2), 1), (1, 2, Q(2, 3), 0),
                         (2, 0, Q(2, 5), 0)], [3, 3, 3])
    example("parallel edges with leaf",
            [(0, 1, Q(1, 3), 1), (0, 1, Q(3, 4), 0), (1, 2, Q(2, 5), 0)],
            [2, 2, 3])
