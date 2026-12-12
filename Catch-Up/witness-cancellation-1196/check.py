"""Exact arithmetic, unrestricted-witness stress tests, and direct game checks."""
from functools import lru_cache
from math import isqrt
from bisect import bisect_left


def growth():
    # Propagate integer upper bounds without using the proposed linear cap.
    # The earliest live j must satisfy i <= j + m_j + 2.
    expiry = []
    total = 0
    for i in range(100001):
        m = (isqrt(8 * total + 9) - 3) // 2
        assert m * (m + 3) <= 2 * total < (m + 1) * (m + 4)
        live = i - bisect_left(expiry, i)
        cost = 2 + m + live + (i == 0)
        assert cost <= 2 * i + 4
        assert 5 * (2 * i - live + (i > 0)) >= 7 * i - 5
        assert not expiry or expiry[-1] < i + m + 2
        expiry.append(i + m + 2)
        total += cost
    print("singleton budget indices:", len(expiry), "last cost:", cost)


def inequalities():
    cases = [0] * 3
    for b in range(1, 3201):
        x = (15 * b + 128 + 16) // 17
        assert 32 * (x + 1 - 5) >= 15 * (x + b)
        assert 32 * (x - 5) < 15 * (x - 1 + b)
        H = (10 * b + 38) // 17
        assert H < x
        for s in range(b):
            t = x + s
            if t >= 2 * x - 2:
                n, e = divmod(t, 3)
                picks = ((n-1, n, n+1), (n-1, n, n+2), (n-1, n+1, n+2))[e]
                assert H < picks[0] < picks[1] < picks[2] < x and sum(picks) == t
                cases[2] += 1
            else:
                j = (t - 1) // 2
                assert j < t - j < x
                if 17 * s < 5 * b:
                    assert j > (3 if s == 0 else 2 * s + 2)
                    cases[0] += 1
                else:
                    assert j > H
                    cases[1] += 1
    print("boundary checks [early pair, late pair, triple]:", cases)


def chains():
    # Deliberately ignore the L/W requirement. Try every available w>t,
    # and enumerate every cheapest ascent prefix as a subset.
    stats = [0] * 5

    def visit(x, N, S, t, prior_w, prior_m):
        stats[0] += 1
        i = len(prior_w)
        stats[1] = max(stats[1], i)
        live = [j for j, w in enumerate(prior_w) if w > t]
        if live:
            j = live[0]
            assert i - j <= prior_m[j] + 2
        assert 5 * (t - x + 1) >= 7 * i
        m = x - 2 - sum(v < x for v in S)
        for w in S:
            if w <= t:
                continue
            stats[2] += 1
            C = S - {t, w}
            c = w - t
            d, best = c, []

            def search(Y, y, start):
                nonlocal best, d
                if y > d:
                    return
                if y and w - y in C and w - y not in Y:
                    if y < d:
                        best, d = [], y
                    best.append(Y)
                    return
                for u in range(start, min(d, c - 1) - y + 1):
                    if u in C:
                        search(Y | {u}, y + u, u + 1)

            search(set(), 0, 2)
            assert d <= 2 * i + 4 and 17 * d <= 10 * (N - x) + 38 and d < x
            if best:
                for Y in best:
                    stats[3] += len(Y) > 1
                    visit(x, N, C - Y, w - d, prior_w + [w], prior_m + [m])
            else:
                stats[4] += 1
                # All terminal prefixes have cost < c.
                assert any(j > c and t - j in C for j in C if j < t - j < x) or (
                    t >= 2 * x - 2 and t // 3 - 1 > c
                )

    for N in range(2, 45):
        for x in range(2, N):
            if 32 * (x - 4) >= 15 * N:
                visit(x, N, set(range(2, N + 1)) - {x + 1}, x, [], [])
    print("arbitrary-witness chains through N=44 [visits, max depth, steps, multi, stops]:", stats)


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
            if 32 * (r - 5) >= 15 * N:
                assert score((1 << N) - 2 - (1 << (r - 1)), r - 1) >= 0
                tested.append((N, r))
    print("direct minimax in theorem range through N=18:", tested)
    print("minimax states:", score.cache_info().currsize)


if __name__ == "__main__":
    growth()
    inequalities()
    chains()
    games()
