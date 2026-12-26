"""Exact conditional probability for the five-car phase boundary, in integer units."""

from fractions import Fraction as F
from itertools import permutations


def winner(n, a, b):
    # t=n**4, powers are a/4 and b/4. Measure gaps in units 1/(2*t).
    t = n**4
    u = 2 * n ** (4 - a)
    v = 2 * n ** (4 - b)
    d = (2 * t - u - v) // 2
    gaps = [d, u - 1, 1, 1, v - 1, d]
    assert d > 0 and sum(gaps) == 2 * t and min(gaps) > 0
    w = [x + y for x, y in zip(gaps, gaps[1:])]
    edges = [2 * t - x for x in gaps[1:-1]]
    assert min(w) == 2 and w.count(2) == 1

    def hazard(mask):
        return sum(w[i] for i in range(5) if mask >> i & 1) + sum(
            edges[i] for i in range(4) if (mask >> i) & 3 == 3
        )

    rates = [hazard(m) for m in range(32)]
    mass = [F(0)] * 5
    for order in permutations(range(5)):
        mask = 31
        weight = F(1)
        for i in order:
            weight /= rates[mask]
            mask ^= 1 << i
        mass[order[-1]] += weight
    return mass[2] / sum(mass)


if __name__ == "__main__":
    print("n,quarter_exponents,center_win,limit")
    for a, b, limit in [
        (1, 1, F(1)),
        (1, 3, F(162, 187)),
        (2, 2, F(162, 187)),
        (3, 3, F(0)),
    ]:
        for n in (10, 100, 10000, 10**10):
            p = winner(n, a, b)
            print(f"{n},{a}+{b},{float(p):.14g},{limit}")
        assert abs(p - limit) < F(1, 10**8)
