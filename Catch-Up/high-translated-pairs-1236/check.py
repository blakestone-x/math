"""Direct actual-turn minimax plus recursive strategy checks. Standard library only."""
from functools import lru_cache
from itertools import combinations
from collections import Counter

counts = Counter()


def solver(S):
    # +1,0,-1 from the viewpoint of the mover. One physical pick only:
    # the same player may pick again whenever the pick was too small.
    @lru_cache(None)
    def value(mask, d):
        if not mask:
            return -int(d > 0)
        choices, best = mask, -1
        while choices:
            bit = choices & -choices
            choices ^= bit
            x = S[bit.bit_length() - 1]
            v = value(mask ^ bit, abs(d - x))
            best = max(best, v if d > x else -v)
            if best == 1:
                break
        return best
    return value


def direct(S, d):
    return solver(S)((1 << len(S)) - 1, d)


def unit_pairs(S):
    return all(b - a == 1 for a, b in zip(S[::2], S[1::2]))


def descent(S, d, a, b, rule, value):
    # Verify *specific* recommendations and the hypotheses of every child.
    E = 1 - (sum(S) + d) % 2
    m, g = len(S) // 2 - 1, b - a
    O = tuple(v for v in S if v not in (a, b))
    assert unit_pairs(O)
    mates = {x: O[i ^ 1] for i, x in enumerate(O)}
    ell = sum(v > b for v in O) // 2
    assert S[0] >= max(2 * (S[-1]-S[0]), d+g) + m
    M = (1 << len(S)) - 1
    state = value(M, d)
    counts[rule] += 1
    if rule == "U":
        assert d >= g + ell - E and state <= 0
        assert E or state == -1
    elif rule == "T":
        assert (a, b) == S[-2:] and d == g - 1 and state == 1 - m % 2
    else:
        assert (a, b) == S[-2:] and d == g == 1 and not m % 2 and state == 0

    if m == 0:
        assert state == (d < g) - (d > g)
        return
    if rule == "U":
        plays = []
        for x in S:
            if x == a:
                y = b
            elif x == b:
                y = O[-1] if d == g and not E else a
            elif mates[x] > x or x > b or d > g + ell - E:
                y = mates[x]
            else:
                y = b
                counts["boundary_swap"] += 1
            plays.append((x, y))
    else:
        plays = [(b, y) for y in S if y != b]

    for x, y in plays:
        counts["branches"] += 1
        assert x >= d and x != y
        h = d + y - x
        B = tuple(v for v in S if v not in (x, y))
        nmask = M ^ (1 << S.index(x)) ^ (1 << S.index(y))
        child = value(nmask, abs(h))
        actual = child if h >= 0 else -child
        assert actual <= 0 if rule == "U" else actual >= 0
        if not E:
            assert actual == (-1 if rule == "U" else 1)
        assert (abs(h) + sum(B)) % 2 == 1 - E
        if {x, y} == {a, b}:
            aa, bb = B[-2:]
        elif x in O and y in O:
            assert mates[x] == y
            aa, bb = a, b
        else:
            assert b in (x, y)
            aa, bb = sorted((a, mates[x if x in O else y]))
        assert unit_pairs(tuple(v for v in B if v not in (aa, bb)))
        gap = bb - aa
        assert B[0] >= max(abs(h) + gap, 2 * (B[-1]-B[0])) + m - 1
        above = sum(v > bb for v in B) // 2
        # Child must be of the required sign by a named recursive case.
        upper = abs(h) >= gap + above - E
        lower_T = (aa, bb) == B[-2:] and abs(h) == gap - 1
        lower_P = (aa, bb) == B[-2:] and abs(h) == gap == 1 and m % 2 == 1
        need_upper = (rule == "U") == (h >= 0)
        assert upper if need_upper else lower_T or lower_P
        if h < 0:
            counts["continuations"] += 1


def check_shape(base):
    # Base is normalized to start at 0, before adding a high translation.
    D = base[-1]
    m = len(base) // 2 - 1
    choices = [(a, b) for a, b in combinations(base, 2)
               if unit_pairs(tuple(v for v in base if v not in (a, b)))]
    if not choices:
        return
    counts["shapes"] += 1
    for extra in (0, 2):
        L = 2 * D + m + extra
        S = tuple(x + L for x in base)
        solve = solver(S)
        if unit_pairs(S):
            r = m + 1
            counts["pair_sets"] += 1
            assert solve((1 << len(S)) - 1, 0) == r % 2
            assert solve((1 << len(S)) - 1, 1) == r % 2 - 1
            for d in range(1, L - m):
                v = solve((1 << len(S)) - 1, d)
                assert v <= 0 and (v == -1 or not (r + d) % 2)
                counts["positive"] += 1
        for u, v in choices:
            a, b = u + L, v + L
            g = b - a
            ell = sum(w > b for w in S) // 2
            for d in range(L - m - g + 1):
                E = 1 - (sum(S) + d) % 2
                if d >= g + ell - E:
                    descent(S, d, a, b, "U", solve)
            if (a, b) == S[-2:]:
                descent(S, g - 1, a, b, "T", solve)
                if g == 1 and not m % 2:
                    descent(S, 1, a, b, "P", solve)
        counts["minimax_states"] += solve.cache_info().currsize
        solve.cache_clear()


def main():
    for D in range(1, 10):
        for size in range(2, D + 2, 2):
            for inside in combinations(range(1, D), size - 2):
                check_shape((0,) + inside + (D,))
    print("all special-pair shapes through span 9:", sorted(counts.items()))
    # Borderline translations, separated pairs and comparison with the
    # opposite geometric checkerboard outcome. Nothing outside the stated
    # sufficient range is used to support the theorem.
    tests = [
        (0, 1, 2, 3), (0, 1, 4, 5), (0, 1, 80, 81),
        tuple(range(6)), tuple(range(8)), tuple(range(10)),
        (0, 1, 20, 21, 70, 71), (0, 1, 6, 7, 20, 21, 45, 46)
    ]
    for B in tests:
        r = len(B) // 2
        H = 2 * B[-1] + r - 1
        output = []
        for L in sorted({1, H-1, H, H+1}):
            S = tuple(x + L for x in B)
            pair = (direct(S, 0), direct(S, 1))
            if L >= H:
                assert pair == (r % 2, r % 2 - 1)
            output.append((L, pair))
        print("offsets", B, "threshold", H, "height:(d0,d1)", output)
    assert [direct(tuple(range(k, k+10)), 0) for k in (1, 21, 22)] == [-1, 1, 1]
    for S, expected in [((10,11,12,13), -1), ((20,21,100,101), 1)]:
        assert direct(S, 1) == expected
        print(S, "d=1:", expected)


if __name__ == "__main__":
    main()
