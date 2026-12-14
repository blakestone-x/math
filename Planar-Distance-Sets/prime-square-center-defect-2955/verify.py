#!/usr/bin/env python3
"""Optional exact diagnostics for the square-root defect extension."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt


def condition(n, r):
    return n >= 10 and n > max(3*r*r - r + 6, 52*r + 5)


def budgets():
    count = 0
    for r in range(501):
        n = max(10, 3*r*r-r+7, 52*r+6)
        assert condition(n, r)
        if r <= 13:
            assert n > max(4*r*r-2*r+8, 18*r+4)
            continue
        assert n > 256
        assert n-r*(r+1)-2 > 2*r*r-2*r+4 >= 368
        assert r*r-r+2 > 10*r
        s = n//2 - r   # worst for the upper bounds on deficiency
        assert 2*s > 3*(2*s-n+2+r*(r+1))
        assert n-1-12*r > 2*(20*r+2)
        for h in range(r+1):
            t = r-h
            assert 2*s > 3*(2*s-n+2+t*(t+1)+7*h)
            assert 2*s-n+1+12*t+6*h <= 10*r+1
            count += 1
    for s in range(184, 100001):
        assert (2*s-15)**2 > 495*s
    print('parameter pairs:', count, 'r=14..500; line test through s=100000')


def field_dimensions():
    counts = [0, 0]
    # Possible projection/stabilizer dimensions. Test at the smallest
    # v > 4s/3 since increasing v only tightens these implications.
    for s in range(1, 161):
        v = 4*s//3 + 1
        for b in range((v+1)//2, s+1):
            for k in range(v-b, b+1):
                if b % k:
                    continue
                assert 3*k > s and b in (k, 2*k)
                if b == k:
                    assert v-b > 2*(s-b)
                    counts[0] += 1
                else:
                    assert 9*k > 4*s
                    assert (v+1)//2 + 2*k - s > k
                    assert v-k-2*(s-2*k) > k
                    assert v-2*k > 2*(s-2*k)
                    assert v-k > k
                    counts[1] += 1
    print('field dimension cases: one- and two-dimensional B over E:', counts)


def sparse_cases():
    for k in range(1, 501):
        for l in range(k):
            if 3*l < 2*k:
                assert k+l < 5*(k-l)
            if 3*l < k:
                assert 3*(k+l) < 6*(k-l)
    remaining = []
    for u in range(5):
        for a in range(8+2*(u+1)):
            if a+2*u < 7:
                continue
            # (11): upper is strict. h/k < 1/10.
            bound = (u+1)*(Q(2, 3)+Q(max(0, a-7), 10))
            lower = (a+2*u-2)//2
            if lower < bound:
                remaining.append((u, a, lower))
    assert remaining == [(3, 1, 2), (4, 0, 3), (4, 1, 3)]
    for u in (0, 1):
        for w in range(2*u, 3*u+1):
            for a in range(8+3*(u+1)):
                if a+w < 4:
                    continue
                # Here 4h <= e0+7h-D < k/3.
                bound = (u+1)*(Q(1, 3)+Q(max(0, a-7), 12))
                assert (a+w-2)//2 >= bound
    print('remaining field triples (u,a,supported dimension):', remaining)
    print('remaining three-variable cases: none')


def intersections():
    def maximum(size):
        return (2*size-1)//3
    tight = {s for s in range(1, 10) if 2*s-3*maximum(s) == 1}
    assert tight == {2, 5, 8}
    # A four-set intersecting a tight pair at one creates a tight five-set.
    assert 2+1-maximum(1) == maximum(5) == 3
    # Once no pair is tight:
    assert 2+2-0 > maximum(6)
    assert 2+2-maximum(3) == maximum(5)
    for length in range(3, 1001):
        assert 2*length > maximum(3*length)
    print('tight sizes through nine:', sorted(tight), 'cycle tests through 1000')


def discrepancy_equations():
    # Ensure the monic elimination does not require division at X=c.
    # On the x=0 line both coordinates may take their reflected values.
    n = drops = 0
    for x, y in product(range(-8, 9), repeat=2):
        X = x*x+1
        c = 1
        Z = (3-2*y) if x == 0 else 0
        deltas = []
        for alpha, b in ((1, 2), (3, -4)):
            base = alpha*y + b*x
            actual = base + alpha*Z
            d = 3*alpha
            P = (X-c)*base
            Q0 = base**2-d*base
            assert (X-c)*actual == P
            assert actual**2 == d*actual+Q0
            assert P**2-d*P*(X-c)-Q0*(X-c)**2 == 0
            deltas.append(actual-base)
        assert deltas[1] == 3*deltas[0]
        if deltas[0]:
            assert x == 0
            drops += 1
        n += 1
    assert drops == 17
    print('discrepancy controls:', n, 'nonzero:', drops)


def polygons():
    N = 50001
    phi = list(range(N+1))
    for p in range(2, N+1):
        if phi[p] == p:
            for k in range(p, N+1, p):
                phi[k] -= phi[k]//p
    counts = [0, 0, 0]
    for k in range(9, N+1, 2):
        for offset in (-1, 0, 1):
            n = k+offset
            d = k//2 + int(offset == 1)
            r = d - phi[k]//2
            if not condition(n, r):
                continue
            if phi[k] == k-1:
                counts[0] += 1
                assert r == int(offset == 1)
            else:
                p = isqrt(k)
                assert p*p == k and phi[p] == p-1
                assert 2*r == p-1+2*int(offset == 1)
                counts[1+int(offset == 1)] += 1
                if offset == 1:
                    assert p >= 29 and not n > 4*r*r-2*r+8
    assert all(counts)
    print('eligible through 50001; prime, square, centered square:', counts)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    budgets()
    field_dimensions()
    sparse_cases()
    intersections()
    discrepancy_equations()
    polygons()
