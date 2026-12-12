"""Exact arithmetic, unrestricted-witness stress tests, and direct game checks."""
from functools import lru_cache

def cancellation():
    # Direct integer bounds obtained by enumerating possible earliest live
    # witness indices, independently of the relaxed half-integer cap.
    max_live = 0
    for i in range(1001):
        live = max([i - j for j in range(i) if i - j <= j + 2] + [0])
        max_live = max(live, max_live)
        cost = i + live + 2 + (i == 0)
        span = 2 * i - live + (i > 0)
        assert 2 * cost <= 3 * i + 6 and 2 * span >= 3 * i
    print("earliest live witness indices checked through:", i, "max live:", max_live)


def inequalities():
    cases = [0] * 3
    for b in range(1, 3201):
        x = (3 * b + 31) // 4
        assert 7 * (x + 1 - 5) >= 3 * (x + b)
        assert 7 * (x - 5) < 3 * (x - 1 + b)
        H = (b + 3) // 2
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
                if s < b + 6 - x:
                    assert j > s + 3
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
        assert 2 * (t - x) >= 3 * i
        m = x - 2 - sum(v < x for v in S)
        assert m == i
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
                    if y + u > d:
                        break
                    if u in C:
                        search(Y | {u}, y + u, u + 1)

            search(set(), 0, 2)
            assert 2 * d <= 3 * i + 6 and 2 * d <= N - x + 3 and d < x
            if best:
                for Y in best:
                    assert len(Y) == 1 and sum(Y) == d
                    stats[3] += len(Y) > 1
                    visit(x, N, C - Y, w - d, prior_w + [w], prior_m + [m])
            else:
                stats[4] += 1
                # All terminal prefixes have cost < c.
                if t < 2 * x - 2:
                    j = (t - 1) // 2
                    picks = (j, t - j)
                else:
                    n, e = divmod(t, 3)
                    picks = ((n-1, n, n+1), (n-1, n, n+2), (n-1, n+1, n+2))[e]
                assert sum(picks) == t and len(set(picks)) == len(picks)
                assert set(picks) <= C and min(picks) > c

    for N in range(2, 45):
        for x in range(2, N):
            if 7 * (x - 4) >= 3 * N:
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
            if 7 * (r - 5) >= 3 * N:
                assert score((1 << N) - 2 - (1 << (r - 1)), r - 1) >= 0
                tested.append((N, r))
    print("direct minimax in theorem range through N=18:", tested)
    print("minimax states:", score.cache_info().currsize)


if __name__ == "__main__":
    cancellation()
    inequalities()
    chains()
    games()
