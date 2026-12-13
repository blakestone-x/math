"""Supplementary exact checks, not a finite reduction of the theorem."""
from fractions import Fraction as F
from itertools import combinations


def pair_rank(a, b, period):
    d = (a - b) % period
    return min(d, period-d)


def test():
    # L=4 exceptional double.
    m = F(422, 1000)
    assert 2*m**4 - 6*m**2 + 1 < 0
    assert (1-m)**2 > F(1, 3)
    print("double: polynomial at .422 =", 2*m**4 - 6*m**2 + 1)
    print("double: (1-.422)^2 - 1/3 =", (1-m)**2 - F(1, 3))

    # Omitting one rank: both the low-prefix and final chain uses.
    lists = 0
    for r in range(2, 128):
        for w in combinations(range(1, r+1), r-1):
            assert all(k in (j, j+1) for j, k in enumerate(w, 1))
            if len(w) >= 2:
                assert w[0] in (1, 2) and w[1] in (2, 3)
                if w[0] == 2:
                    assert w[1] == 3
            lists += 1
    print("one-omission lists", lists)

    pairs = 0
    slots = 0
    for K in range(4, 161):
        L = K - 1
        N = 2*L + 1
        # sign of sin(4 pi/N) - sin(2 pi/N)
        assert 2*3 < N
        for i in range(1, L):
            q = i + L + 1
            # antipode of the midpoint at i+1/2
            assert 2*q - (2*i+1) == N
            assert pair_rank(i, q, N) == pair_rank(i+1, q, N) == L
            left = [pair_rank(j, q, N) for j in range(i)]
            right = [pair_rank(j, q, N) for j in range(L+1, i+1, -1)]
            assert left == list(range(L-i, L))
            assert right == list(range(i, L))
            assert [L-2, L-1] in (left[-2:], right[-2:])
            for row in (left, right):
                cap = L
                for j in reversed(row):
                    assert cap == j+1
                    cap -= 1
                    slots += 1
            if K == 4:
                print("K=4", i, left, right)
            pairs += 1
    print("K=4..160 radial pairs", pairs, "side slots", slots)


if __name__ == "__main__":
    test()
