"""Exact diagnostics for profiles.md, frames.md and theorem.md.

No floating arithmetic or nonstandard imports. These finite checks do not
certify the geometric arguments or the literature inputs.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("Run without -O")


def sweeps():
    def reduced(seq):
        p = seq[-1]
        more = False
        for i in range(len(p)-1):
            if p[i] < p[i+1]:
                more = True
                q = p[:i]+(p[i+1], p[i])+p[i+2:]
                yield from reduced(seq+[q])
        if not more:
            yield seq

    trials = 0
    for seq in reduced([tuple(range(5))]):
        for d in (3, 4, 5):
            for a in range(1, (d+1)//2):
                start, restarts, shallow = 0, 0, 0
                common = set(seq[0][:d])
                marks = set(seq[0][:d-a])
                for j, order in enumerate(seq[1:], 1):
                    swap = next(i for i in range(4)
                                if order[i] != seq[j-1][i])
                    if swap < d:
                        shallow += 1
                    nxt = common & set(order[:d])
                    if len(marks-nxt) >= a:
                        restarts += 1
                        assert j-start >= a*a
                        assert shallow >= restarts*a*a
                        start = j
                        common = set(order[:d])
                        marks = set(order[:d-a])
                    else:
                        common = nxt
                    assert len(common & marks) >= d-2*a
                trials += 1
    print("Complete five-curve sweep / threshold tests:", trials)


def weighted_hamming():
    trials = 0
    for weights in product(range(3), repeat=8):
        words = [x for x in range(8) if weights[x]]
        if not words:
            continue
        dim = max(mask.bit_count() for mask in range(8)
                  if len({x & mask for x in words}) == (1 << mask.bit_count()))
        weight = sum(min(weights[x], weights[y])
                     for x, y in combinations(words, 2)
                     if (x ^ y).bit_count() == 1)
        assert weight <= dim * sum(weights)
        trials += 1
    print("Weighted Hamming graph tests on three bits:", trials)


def exceptional():
    trials = 0
    for a in range(1, 9):
        for b in range(-a, a+1):
            if b in (0, a):
                continue
            for t, z in product(range(-7, 8), repeat=2):
                # First coordinates of the common line and a test site.
                if t == z:
                    continue
                t, z = Q(t, 3), Q(z, 3)
                d1 = (a-t)**2 - t**2
                d2 = (b-t)**2 - t**2
                e1 = (a-z)**2 - z**2
                e2 = (b-z)**2 - z**2
                r = (d2-e2)/(d1-e1)
                assert r == Q(b, a)
                assert (d2-r*d1)/(r*(r-1)) == a*a
                trials += 1
    print("Off-line exact collinear recoveries:", trials)


def displacement():
    def energy(A, B):
        counts = Counter((x-u, y-v) for x, y in A for u, v in B)
        return sum(w*w for w in counts.values())

    layers = [[(x, x*x+offset) for x in range(4)] for offset in range(3)]
    P = sum(layers, [])
    trials = 0
    for mask in range(1 << len(P)):
        S = [p for i, p in enumerate(P) if mask >> i & 1]
        assert energy(S, S) <= 3*3**2*len(S)**2
        trials += 1
    print("Translation-energy tests on translated convex layers:", trials)


def exponents():
    # Exponent triples refer to J, log J, log log J in that order.
    def add(*rows):
        return tuple(map(sum, zip(*rows)))
    q, b = (0, 2, 1), (1, 2, 0)
    R1, R2 = (3, 0, 3), (1, 0, 1)
    T = add(R1, b, q, q)
    T2 = add(R2, b, b, q, q, q)
    assert T == (4, 6, 5) and T2 == (3, 10, 4) and T2 < T
    circle = add(q, T, (Q(1, 2), 0, 0))
    six = add(*([circle]*6))
    assert six == (27, 48, 36) and six < (27, 54, 0)
    assert add((2, 0, 0), T, T, T, T, q) < (27, 54, 0)
    assert 2 * 27 == 54
    assert 2**11 >= max(2*24, 2*24**2)
    assert 16*512 == 2**13 and 2*32**2 == 4*512
    print("Exponents: J^27 (log J)^48 (log log J)^36 < J^27 (log J)^54 eventually")


if __name__ == "__main__":
    sweeps()
    weighted_hamming()
    exceptional()
    displacement()
    exponents()
