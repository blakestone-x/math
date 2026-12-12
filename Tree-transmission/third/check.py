"""Exact lower bounds on all remaining shapes, and a direct tripod comparison.

Run with standard-library Python 3.10+ and assertions enabled.
"""
from census import profile

INF = float("inf")  # only a sentinel, never a finite score


def target(n, k):
    """Claimed gap Lambda from a path to the tripod one step off center."""
    u = k//2
    first = k*k//4 + (u if (n-k)%2 == 0 else 0)
    second = n-2
    if n%2:
        return min(first + (2 if k%2 == 0 else 0), second + 3)
    return min(first, second + (2 if k%2 == 0 else 0))


def merge(out, *sources):
    for source in sources:
        for p, cost in source.items():
            if cost < out.get(p, INF):
                out[p] = cost


def join(out, left, right):
    for p, x in left.items():
        for q, y in right.items():
            if x+y < out.get(p+q, INF):
                out[p+q] = x+y


def bound(n, k):
    """Minimize charge over all branch labels without imposing sign quotas.

    The centroid has label -1. Exclude paths and tripods with a unit arm.
    Each dictionary contains exact minima indexed by the sum of the labels.
    """
    m, c, d = n//2, k*k//4, (n-k)**2//4

    def grow(children, size):
        result = {}
        for p, x in children.items():
            for label, price in ((-1, 0), (0, c), (1, c+d)):
                q = p+label
                cost = x+price-(n-2*size)*q
                if cost < result.get(q, INF):
                    result[q] = cost
        return result

    chain, split, other = [{0: 0}], [{}], [{}]
    any_branch, several, forest = [{}], [{}], [{}]
    for s in range(1, m+1):
        # Adding one parent to one child preserves all three types.
        unit = split[s-1].copy()
        rest = other[s-1].copy()
        if s >= 3:
            # Exactly two children, at least one a singleton.
            join(unit, chain[1], chain[s-2])
            join(rest, chain[1], split[s-2])
            join(rest, chain[1], other[s-2])
            # Exactly two children, both at least size two.
            for j in range(2, (s-1)//2+1):
                join(rest, any_branch[j], any_branch[s-1-j])
            # At least three children.
            for j in range(1, s-2):
                join(rest, any_branch[j], several[s-1-j])

        chain.append(grow(chain[s-1], s))
        split.append(grow(unit, s))
        other.append(grow(rest, s))
        any_branch.append({})
        merge(any_branch[s], chain[s], split[s], other[s])
        several.append({})
        for j in range(1, s):
            join(several[s], any_branch[j], forest[s-j])
        forest.append({})
        merge(forest[s], any_branch[s], several[s])

    # The centroid has no incoming edge. Hence keeping only the best
    # score in each shape and size class is exact for the relaxed problem.
    def prices(states):
        return [min(row.values(), default=INF) for row in states]

    a, b, z, w = map(prices, (chain, split, other, any_branch))
    # dp[h][s] is the min cost of h branches totalling size s, with h
    # capped at four. All component sizes are at most m.
    dp = [[INF]*n for _ in range(5)]
    dp[0][0] = 0
    for s in range(1, n):
        for j in range(1, min(m, s)+1):
            for h in range(5):
                t = min(4, h+1)
                dp[t][s] = min(dp[t][s], dp[h][s-j]+w[j])

    best = dp[4][n-1]
    for i in range(1, m+1):
        j = n-1-i
        # Degree two. One other branch, or two splits.
        if j <= m:
            best = min(best, z[i]+w[j], b[i]+b[j])
        # Degree three. A nonchain, or three chains of length at least two.
        best = min(best, min(b[i], z[i])+dp[2][j])
        if i >= 2:
            for j in range(2, m+1):
                h = n-1-i-j
                if 2 <= h <= m:
                    best = min(best, a[i]+a[j]+a[h])
    return best


def tripod(n, r):
    """Path 0,...,n-2 plus one leaf at r. With r=0 this is P_n."""
    adj = [[] for _ in range(n)]
    for v in range(1, n):
        w = v-1 if v < n-1 else r
        adj[v].append(w)
        adj[w].append(v)
    return profile(adj)


def check_tripods(n):
    m = n//2
    first, path = tripod(n, 0)
    second, central = tripod(n, m-1)
    third, offset = tripod(n, m-2)
    fork, _ = tripod(n, 1)
    assert first > second > third > fork
    assert first-fork == n*n-9*n+22
    for k, (p, b, x) in enumerate(zip(path, central, offset), 1):
        step = k//2 if (n-k)%2 == 0 else 0
        assert p == (n-k)*(k*k//4)+k*((n-k)**2//4)
        assert p-b == min(n-2, k*k//4+step)
        assert p-x == target(n, k)
    for r in range(2, m-2):
        total, tails = tripod(n, r)
        assert total < third
        assert all(x <= y for x, y in zip(tails, offset))
        if n >= 18:
            assert tails[-1] < offset[-1]


def main():
    total = 0
    for n in range(16, 64):
        check_tripods(n)
        # k=1 and, for odd n, k=2 have elementary proofs. At odd
        # order the relaxation loses a unit for k=2.
        gaps = []
        for k in range(2+n%2, n//2+1):
            score = bound(n, k)
            assert score >= target(n, k)+(k == n//2), (n, k, score)
            assert type(score) is int
            gaps.append(score)
        print(f"n={n} k={2+n%2}..{n//2} relaxed", *gaps)
        total += len(gaps)
    assert bound(17, 2) == 2 < target(17, 2)
    assert bound(15, 7) == 14 < target(15, 7)
    assert tripod(15, 2)[1][-1] == 194 > 193 == tripod(15, 5)[1][-1]
    print(f"{total} relaxed lower bounds verified. All unit-arm tests passed.")
    print("Obstructions confirmed at (17,2) and (15,7).")


if __name__ == "__main__":
    main()
