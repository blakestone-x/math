#!/usr/bin/env python3
"""Exact integer/rational checks; the theorem supplies the general proof."""
from fractions import Fraction as F
from itertools import product
from math import comb

# Each index below is doubled inside the circle, so half-indices are exact.
def minor_double(point, radial_double, order):
    q = (2 * point - radial_double) % (2 * order)
    return min(q, 2 * order - q)

pivots = counts = 0
boundary = {}
for r in range(10, 81):
    B = (r + 1) // 2
    assert B + 4 <= r - 1
    assert r + 3 < 2*r - 3
    assert F(2, 2*r - 3) < F(1, 3)  # cos(2 alpha) > 1/2
    for s, t in product((1, 2), repeat=2):
        u, v = 1 - s, r + t
        spans = (r - u, v - 1, v - u)
        assert spans == (r - 1 + s, r - 1 + t, r - 1 + s + t)
        if s != t:  # the two required sums for sin equality are different
            assert spans[0] + spans[1] != spans[0] + spans[2]
        else:
            assert spans[0] + spans[2] == 2*r - 2 + 3*s
    for i in range(1, r):
        pivots += 1
        for s in (1, 2):
            counts += 1
            order = 2*r - 2 + 3*s
            radial = 2*i + 1 + order
            # The endpoints extend the index pattern; skipped extensions
            # do not put a site at the omitted neighboring index.
            left_sites = [1-s] + list(range(1, i))
            right_sites = [r+s] + list(range(r, i+1, -1))
            left = [minor_double(t, radial, order) for t in left_sites]
            right = [minor_double(t, radial, order) for t in right_sites]
            if s == 1:
                expected_left = list(range(2*r - 2*i, 2*r, 2))
                expected_right = list(range(2*i, 2*r, 2))
            else:
                a, b = 2*r + 1 - 2*i, 2*i + 1
                expected_left = [a] + list(range(a+4, 2*r+2, 2))
                expected_right = [b] + list(range(b+4, 2*r+2, 2))
                assert 0 not in left_sites and r+1 not in right_sites
                assert a+2 not in left and b+2 not in right
                if r == 10 and i in (1, 5, 9):
                    boundary[i] = (left, right)
            assert left == expected_left and right == expected_right
            mate = 2*r if s == 1 else 2*r + 3
            assert minor_double(i, radial, order) == mate
            assert minor_double(i+1, radial, order) == mate
            assert max(left+right) < mate < order
            seq = min((left, right), key=lambda x: x[0])
            if s == 1:
                assert set(range(2*B, 2*r, 2)) <= set(seq)
                for offsets in product((1, 2), repeat=3):
                    if sorted(offsets) != list(offsets):
                        continue
                    j = next(B+k for k in range(2) if offsets[k] == offsets[k+1])
                    b = offsets[j-B]
                    assert j+b+1 <= r-1
                    phase1 = F(2*j+1, order)
                    phase2 = F(2*j+2*b+1, order)
                    assert F(1, 2) < phase1 < phase2 < 1
                for j in range(B, r):
                    assert (r+1) - (r-1-j) == j+2
            else:
                j0 = B+2
                genuine_tail = list(range(2*j0+1, 2*r+2, 2))
                assert seq[0] <= 2*B+1
                assert seq[-len(genuine_tail):] == genuine_tail
                assert j0+2 <= r-1
                for j in range(j0, r):
                    higher = sum(k > 2*j+1 for k in genuine_tail)
                    assert higher == r-j
                    assert (r+1) - higher == j+1
                phase1 = F(2*B+6, order)
                phase2 = F(2*B+7, order)
                assert F(1, 2) < phase1 < phase2 < 1

assert boundary == {
    1: ([19], [3,7,9,11,13,15,17,19,21]),
    5: ([11,15,17,19,21], [11,15,17,19,21]),
    9: ([3,7,9,11,13,15,17,19,21], [19]),
}
assert 8 + 12*27 > comb(26, 2)
assert 1 - F(1, 2) - F(1, 4) == F(1, 4)
assert F(1, 2) < F(2, 3) < F(4, 5) < 1
# All integer saturation roles with a matching cut and beta+u >= 2.
roles = set()
for a, c, q, beta, u, i, k, j in product(
    range(10, 23), range(2, 14, 2), range(1, 3), range(1, 3),
    range(4), range(5), range(6), range(5),
):
    if a+c != 22 or c < 2*q or beta+u < 2 or j > 2*(2-q):
        continue
    g = c//2
    excess = j + 2*q - g - i - beta - u - k
    if excess > 0:
        roles.add((a,c,g,q,beta,u,i,k,j,excess))
assert roles == {(20,2,1,1,1,1,0,0,2,1), (20,2,1,1,2,0,0,0,2,1)}
print("shore orders checked: 10 through 80")
print("pivot indices checked:", pivots)
print("exact circular index branches, actual vertices only:", counts)
print("skipped-extension r=10 pivot checks, doubled indices:", sorted(boundary.items()))
print("order-26 original saturation roles:", sorted(roles))
