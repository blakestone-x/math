"""Integer-only checks, independent of the analytic proof. Python 3.9+."""
from functools import lru_cache
from math import isqrt
from bisect import bisect_right


def growth():
    # Propagate numerical worst-case singleton budgets directly, without
    # assuming a linear growth rate. Expiration times are nondecreasing.
    expiry = []
    total = 0
    for i in range(100001):
        m = (isqrt(8 * total + 9) - 3) // 2
        assert m * (m + 3) <= 2 * total < (m + 1) * (m + 4)
        live = i - bisect_right(expiry, i)
        cost = 2 + m + live + (i == 0)
        assert 5 * cost <= 11 * i + 40
        assert not expiry or expiry[-1] < i + 1 + cost
        expiry.append(i + 1 + cost)
        total += cost
    print("singleton budget indices:", len(expiry), "last cost:", cost)


def inequalities():
    cases = [0] * 5
    for b in range(1, 3201):
        x = (31 * b + 441 + 31) // 32
        assert 63 * (x + 1 - 8) >= 31 * (x + b)
        assert 63 * (x - 8) < 31 * (x - 1 + b)
        H = (11 * b + 40) // 16
        assert H < x
        l = 5 * b // 22
        # Twice the cost estimate multiplied by 10, rounding q down.
        cost20 = 2 * (11 * l * l + 69 * l) + 20 * (b // 2 - l) * (b - b // 2) + 20 * b
        m = 5 * b // 8 + 4
        assert cost20 < 10 * m * (m + 3)
        for s in range(b):
            t = x + s
            if t >= 2 * x - 2:
                L = max(2, t - 2 * x + 3)
                assert 3 * (b - s) < t
                assert 2 * H + 3 <= x + s // 2
                assert 8 * (t - 3 * L - 3) > 3 * (5 * b + 24)
                cases[4] += 1
                continue
            j = (t - 1) // 2
            assert j < t - j < x
            if 4 * s < b:
                assert j > (3 if s == 0 else (11 * s + 29) // 5)
                cases[0] += 1
                continue
            J = min(t - (b - s) - 1, j)
            assert s + 1 <= J < t - J and t - J > b - s
            h = J - s
            P = h * (s + 1 + J) // 2
            I = max(0, (5 * (s - 7) + 10) // 11)
            if J < j:
                assert 10 * P > 11 * s * s + 69 * s
                cases[1] += 1
            elif 2 * s <= b:
                assert P > (s - I) * (b - s)
                cases[2] += 1
            else:
                assert P > h * (b - I - h)
                cases[3] += 1
    print("boundary checks [near, short, middle, high, triple]:", cases)


def triples():
    # Exhaustively construct the protected pair and count disjoint
    # later pairs for every hypothetical first survivor at sample b.
    n = 0
    for b in (600, 700, 1000, 1250, 1600, 2100, 3200):
        x = (31 * b + 472) // 32
        H = (11 * b + 40) // 16
        for s in range(x - 2, b):
            t = x + s
            L = max(2, t - 2 * x + 3)
            for p in range(L, x + 1):
                n += 1
                if 2 * p <= s:
                    v = (t - p - 1) // 2
                    assert p < H < v < t - p - v < x
                else:
                    last = (t - p - 1) // 2
                    if last > p:
                        assert last < t - p - last <= t - 2 * p - 1 < x
                    assert 8 * (p - L + max(0, last - p)) > 5 * b + 24
    print("triple first-survivor checks:", n)


@lru_cache(None)
def score(mask, d):
    # Direct one-pick minimax. Positive d is a deficit for current player.
    if not mask:
        return -int(d > 0)
    ans = -1
    todo = mask
    while todo:
        bit = todo & -todo
        todo ^= bit
        pick = bit.bit_length()
        child = score(mask ^ bit, abs(pick - d))
        ans = max(ans, child if pick < d else -child)
        if ans == 1:
            break
    return ans


def games():
    checks, losses, midpoint = 0, 0, 0
    for mask in range(1, 1 << 12):
        sums = {0}
        for a in range(1, 13):
            if (mask >> (a - 1)) & 1:
                sums |= {u + a for u in sums}
        for t in range(1, 13):
            if score(mask, t) != -1:
                continue
            losses += 1
            if (mask >> (t - 1)) & 1:
                without = mask ^ (1 << (t - 1))
                winners = [w for w in range(1, 13) if (without >> (w - 1)) & 1
                           and score(without ^ (1 << (w - 1)), w) == -1]
                assert winners and min(winners) > t
                checks += 1
            for k in range(1, t):
                if t + k in sums:
                    # L at t and at t+2k prohibits midpoint t+k with max > k.
                    big = [v for v in range(k + 1, 13) if (mask >> (v - 1)) & 1]
                    for v in big:
                        rest = {0}
                        for u in range(1, 13):
                            if u != v and (mask >> (u - 1)) & 1:
                                rest |= {a + u for a in rest}
                        if t + k - v in rest:
                            assert score(mask, t + 2 * k) != -1
                            midpoint += 1
                            break
    print("minimax [losses, exact-loss witnesses, midpoint defenses]:", losses, checks, midpoint)
    tested = []
    for N in range(2, 19):
        for r in range(2, N + 1):
            if 63 * (r - 8) >= 31 * N:
                assert score((1 << N) - 2 - (1 << (r - 1)), r - 1) >= 0
                tested.append((N, r))
    print("direct minimax in theorem range through N=18:", tested)
    print("minimax states:", score.cache_info().currsize)


if __name__ == "__main__":
    growth()
    inequalities()
    triples()
    games()
