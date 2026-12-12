"""Exact arithmetic and finite diagnostics for the prefix transfer."""
from fractions import Fraction as Q
from itertools import product
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")


def layer_bound():
    trials = 0
    for j in range(1, 13):
        for mask in range(1 << j):
            ids = [i+1 for i in range(j) if mask >> i & 1]
            k = len(ids)
            actual = sum(a+b <= j+1 for a in ids for b in ids)
            maximum = k*k - comb(max(0, 2*k-j), 2)
            assert actual <= maximum
            if mask == (1 << k)-1:
                assert actual == maximum
            # Check maximum <= k*(2j+1-sqrt(2j(j+1))) without radicals.
            d = k*(2*j+1)-maximum
            assert d >= 0 and d*d >= 2*j*(j+1)*k*k
            trials += 1
    print("Layer subsets through J=12:", trials)


def block_bound():
    # Original indices, not compressed indices of retained blocks.
    cells = list(product(range(3), repeat=2))
    weights = list(product(range(3), repeat=6))
    ok = checked = 0
    for bits in range(1 << 9):
        occ = [p for i, p in enumerate(cells) if bits >> i & 1]
        if any(k-i >= 2 and j-l >= 2 for i, j in occ for k, l in occ):
            continue
        ok += 1
        for w in weights:
            # Weight 0 deletes a block, testing the hereditary version too.
            assert sum(min(w[i], w[j+3]) for i, j in occ) <= 2*sum(w)
            checked += 1
    print("Permitted 3x3 arrays:", ok, "weighted tests:", checked)


def arithmetic():
    assert 2**11 * 16**3 * 4 <= 3*2**24
    assert 168 + 18*12 + 6*24 == 528
    assert 18*2 + 6*6 == 72
    assert 528 + 5*72 == 888
    assert 2**528 >= max(128, 2**96*2**6, 576*64)
    assert 72 >= max(1, 6, 3)
    assert 4 + 4 + 4*6 == 32 and 32*6 == 192
    assert Q(2,3) + Q(3,16) + Q(192,2**12) == Q(173,192)
    assert Q(31,32) == Q(186,192)
    assert Q(13,192) - Q(4,3*32) == Q(5,192) > Q(1,64)
    for k in range(1, 257):
        j, c = 32*k, 2*k
        n, q = 2**888*k**72, 2**12*j*j
        r = max(1, Q(2**11 * j**9, c*(c-1)*(c+1)))
        assert n >= max(128*k, 2**96*(2*j)**6, 2**168*q**18*r**6)
        assert 18*j*(j+1) >= 4*(2*j+1)**2
        upper = 1 + Q(2*j+1,3) + 3*c + Q(192*j**3,q) + Q(576*j**4,n)
        assert upper < j-k
    print("Exact exponent and slack checks: n >= 2^888 K^72; samples K=1..256")


if __name__ == "__main__":
    layer_bound()
    block_bound()
    arithmetic()
