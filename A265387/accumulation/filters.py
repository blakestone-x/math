"""Diagnostics for filters.md. Python 3.9+, no packages."""
from fractions import Fraction as Q
from itertools import product
from math import comb
from random import Random

from interpolation import gray, require, segment, transform, valuation


def qualifies(a, b):
    for sigma in (1, 2):
        vals = [valuation(c) - sigma*j - i
                for i, row in enumerate((a, b))
                for j, c in enumerate(row) if c]
        if not vals or vals.count(min(vals)) != 1:
            return False
    return True


def combination_test():
    count = 0
    for t in range(1, 17):
        for p in range(-40, 41):
            if not p:
                continue
            a = [-p] + [0]*(t-1) + [1]
            require(qualifies(a, []) == (valuation(p) not in (-t, -2*t)), p)
            count += 1
            c = Q(1, p)
            a = [-c] + [0]*(t-1) + [1]
            require(qualifies([], a) == (valuation(c) not in (-t, -2*t)), c)
            count += 1
        require(qualifies([(-1)**j * comb(t, j) for j in range(t+1)], []), t)
    require(qualifies([-1], [1]), "Gray difference")
    require(not qualifies([0, 0, 4], [-1, -2]), "recurrence")
    print("Two-term tests", count, "finite-difference orders checked", 16)


def pattern_test():
    rng = Random(927)
    total = zeros = 0
    for _ in range(400):
        a, b, c, e = (Q(rng.randrange(256, 384), 512) for _ in range(4))
        if rng.randrange(4) == 0:
            c = a
        if rng.randrange(4) == 0:
            e = b
        if (a, b) == (c, e):
            continue
        s, t = segment(a, b, 14), segment(c, e, 14)
        d = [valuation(x-y) if x != y else None for x, y in zip(s, t)]
        require(d.count(None) <= 1, "multiple zeros")
        zeros += int(None in d)

        def clean(i, k):
            if d[i] is None:
                return False
            return any(all(d[i+j] == d[i]-sigma*j for j in range(k+1))
                       for sigma in (1, 2))

        for k in range(7):
            for p in range(k+2, len(d)-k):
                require(clean(0, k) or clean(p, k), ("windows", d, p, k))
                total += 1
    print("Disjoint window tests", total, "pairs with a zero row", zeros)


def copies():
    V = segment(Q(5, 8), Q(5, 8), 48)
    U = tuple(map(transform, V))
    m = max(x.denominator.bit_length()-1 for x in V + U)
    spacing = m+2
    shifts = 6
    q = m + shifts*spacing
    starts = set()
    for mask in product((0, 1), repeat=shifts):
        scale = 1+sum(Q(bit, 1 << (j*spacing)) for j, bit in enumerate(mask, 1))
        b = [int(V[i]*scale*(1 << (q+i))) for i in range(2)]
        starts.add(tuple(b))
        for _ in range(2, len(V)):
            b.append(gray(b[-1]) + gray(b[-2]))
        for i, x in enumerate(b):
            denom = 1 << (q+i)
            require(x.bit_length() == q+i, "length")
            require(Q(x, denom) == scale*V[i], "copy V")
            require(Q(gray(x), denom) == scale*U[i], "copy U")
    require(len(starts) == 1 << shifts, "distinct seeds")
    print("Scaled integer seed pairs", len(starts), "matching both ratio lists of length", len(V)-1)


if __name__ == "__main__":
    combination_test()
    pattern_test()
    copies()
