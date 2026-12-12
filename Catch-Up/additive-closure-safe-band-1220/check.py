"""Integer arithmetic, arbitrary witness trees, and single-pick minimax. Python 3."""
from fractions import Fraction as F
from functools import lru_cache


def arithmetic():
    a = F(1, 30) - F(1, 24576)
    coeff = (F(3, 4)*a*a - F(5, 6144), F(5, 2)-F(9, 2)*a, F(27, 4))
    assert min(coeff) > 0
    assert F(1, 2) - F(1, 12500) > F(3072, 6145)
    print("positive polynomial coefficients:", [str(c) for c in coeff])
    for q in range(3072, 1000001):
        # Most forgiving integer G under the putative violation.
        G = q // 3072 - 1
        K = q + 1 + G // 2
        I, h = 4 * q // 5, q // 4
        pmax = (K - 1 - I + 3) // 4
        m = min(q // 5, h - 1 - pmax)
        assert 40 * m >= 8 * q - 5 * G - 120
        j = 2 * h // 3
        assert j < m
        # Sum of twice the forced defects.
        price2 = 3 * (m * (m + 1) - j * (j + 1)) // 2 - 2 * h * (m - j)
        assert price2 > 5 * q * G
    print("integer matching-gap tests through q =", q)


def safe(N, r):
    return 560000 * (r - 4) >= 239993 * N


def boundaries():
    cases = [0] * 4
    # Worst x for the slightly weaker, rounded proof hypothesis.
    for b in range(1, 3201):
        x = (18749 * b + 24999) // 25000 + 5
        assert not safe(x - 1 + b, x)
        K = (b + 1) // 2
        for s in range(b):
            t = x + s
            if t <= 2 * x - 3:
                j = (t - 1) // 2
                assert j < t - j < x
                if t >= b + 4:
                    assert j > K and t - j > K + 1
                    cases[0] += 1
                else:
                    assert j > (b if b <= 2 else s + 3)
                    cases[1] += 1
            elif t >= 3 * K + 6:
                n, e = divmod(t, 3)
                u, v, w = ((n-1, n, n+1), (n-1, n, n+2), (n-1, n+1, n+2))[e]
                assert K < u < v < w < x and u + v + w == t
                cases[2] += 1
            else:
                L, R = max(2, t - 2 * x + 3), min(K, t - 2 * K - 3)
                assert 2 <= L < R <= K
                assert 2 * K + 3 <= t - R < t - L <= 2 * x - 3
                assert b - s - 1 < R
                assert 6145 * (R - L) > 3072 * b
                cases[3] += 1
    print("rounded-boundary [protected pair, early pair, triple, interval]:", cases)
    # Exercise the new interval case at scales where the slope matters.
    extra = 0
    for b in (50000, 100000, 250000, 1000000, 10000000, 10**12):
        x = (18749 * b + 24999) // 25000 + 5
        K = (b + 1) // 2
        for t in {2 * x - 2, 2 * x - 1, 2 * x, 3 * K + 3, 3 * K + 4, 3 * K + 5}:
            if not 2 * x - 2 <= t <= 3 * K + 5:
                continue
            L, R = max(2, t - 2 * x + 3), min(K, t - 2 * K - 3)
            assert 2 <= L < R <= K and b + x - t - 1 < R
            assert 2 * K + 3 <= t - R < t - L <= 2 * x - 3
            assert 6145 * (R - L) > 3072 * b
            extra += 1
    print("large interval boundary checks:", extra)
    for N in (700, 560000, 10**9):
        lo = 4 + (239993 * N + 559999) // 560000
        assert safe(N, lo) and not safe(N, lo - 1)
        print("N, first reply, improvement over 1197:", N, lo, (3 * N + 6) // 7 + 5 - lo)


def chains():
    # Enumerate arbitrary high-witness choices on minimal supports x>H.
    # Search every cheap subset, not just singletons, in the original set.
    stats = [0] * 6

    def visit(b, x, S, U, W):
        stats[0] += 1
        q = len(U)
        stats[1] = max(stats[1], q)
        t = x + (U[-1] if U else 0)
        G = b - 1 - 2 * q
        K = (b + 1) // 2
        assert 6145 * q < 3072 * b and G >= 0
        D = [v - u for u, v in zip(U, W)]
        assert len(set(D)) == q and set(D) <= set(range(2, K + 1))
        low = {v for v in S if v < x}
        assert low == set(range(2, x)) - set(D)
        for p in low:
            for z in low:
                if p + z < x:
                    assert p + z in low
                    stats[2] += 1
        E2 = [2*u - 3*i for i, u in enumerate(U, 1)]
        defects = [min(q, 2*i) - sum(u < v for u in U) for i, v in enumerate(W, 1)]
        assert all(e >= 0 for e in E2) and all(f >= 0 for f in defects)
        assert 2 * sum(defects) <= sum(E2) <= 2 * q * G
        for i in range(1, q+1):
            assert 2*D[i-1] >= 3*min(i, q-i) - E2[i-1] - 3*defects[i-1]
        for w in S:
            if w <= t:
                continue
            C = S - {t, w}
            best, subsets = w - t, []

            def search(Y, y, start):
                nonlocal best, subsets
                if y > best:
                    return
                if y and w - y in C and w - y not in Y:
                    if y < best:
                        best, subsets = y, []
                    subsets.append(Y)
                    return
                for u in range(start, min(best, w - t - 1) - y + 1):
                    if y + u > best:
                        break
                    if u in C:
                        search(Y | {u}, y + u, u + 1)

            search(set(), 0, 2)
            stats[3] += 1
            if not subsets:
                assert best <= K + 1
                stats[4] += 1
                continue
            assert subsets == [{best}]
            stats[5] += 1
            visit(b, x, C - subsets[0], U + [w - best - x], W + [w - x])

    for b in range(1, 24):
        x = max(4, (b + 3) // 2 + 1)
        visit(b, x, set(range(2, x + b + 1)) - {x + 1}, [], [])
    print("arbitrary witnesses through b=23 [nodes, max q, sums, steps, stops, ascents]:", stats)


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
            if safe(N, r):
                assert score((1 << N) - 2 - (1 << (r - 1)), r - 1) >= 0
                tested.append((N, r))
    print("direct minimax in theorem range through N=18:", tested)
    print("minimax states:", score.cache_info().currsize)


if __name__ == "__main__":
    arithmetic()
    boundaries()
    chains()
    games()
