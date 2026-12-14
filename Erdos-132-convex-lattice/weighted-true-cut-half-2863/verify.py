"""Weighted true-cut half tests. Standard library Python 3; keep assertions on."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import gcd


def words(n):
    if not n:
        yield ()
    for size in (1, 2):
        if n >= size:
            for tail in words(n - size):
                yield (size,) + tail


def side(B):
    # The first singleton is U, not one of the seven or eight open slots.
    # Outer then inner in L, inner then outer in R.
    blk, role, R = [], [], []
    for i, size in enumerate(B):
        n = len(blk)
        blk += [i] * size
        role.append('A' if i else 'U')
        if size == 2:
            role.append('Y')
        R.extend(reversed(range(n, n + size)))
    assert len(blk) in (8, 9)
    return blk, role, R


def profiles(blk, role, R):
    n = len(blk)
    G = [[0] * n for _ in range(n)]
    bit = [[0] * n for _ in range(n)]
    for i, j in combinations(range(n), 2):
        if blk[i] == blk[j]:
            G[i][j] = G[j][i] = 1
    cells = [(i, i + d) for d in range(1, n)
             for i in range(n - d) if blk[i] != blk[i + d]]

    def visit(t):
        if t == len(cells):
            yield G
            return
        i, j = cells[t]
        u, v = i, R[j]
        low = max(bit[i + 1][j], bit[i][j - 1])
        if j == i + 1 and ((role[u] == 'A') != (role[v] == 'A')):
            low = 1
        for b in range(low, 2):
            bit[i][j] = b
            G[u][v] = G[v][u] = j - i + b
            yield from visit(t + 1)

    yield from visit(0)


def extend(G, blk, role):
    # Restore V. Unit ties with UV are allowed.
    n = len(blk)
    for h in combinations(range(1, 10), n - 1):
        if h[0] == 1 and role[-1] == 'A':
            continue
        r = (9,) + h[::-1]
        if any(G[i][j] >= r[i] for i, j in combinations(range(1, n), 2)
               if blk[i] != blk[j]):
            continue
        if any(role[i] == 'Y' and ((G[0][i] == 1 and r[i] >= 8)
                                    or (r[i] == 1 and G[0][i] >= 8)) for i in range(n)):
            continue
        yield [row + [r[i]] for i, row in enumerate(G)] + [list(r) + [0]]


def signs(blk, role):
    n = len(blk)
    O = [[[0] * n for _ in range(n)] for _ in range(n)]
    for a, b, c in combinations(range(n), 3):
        if blk[a] < blk[b] < blk[c] and role[b] == 'A':
            O[a][b][c] = O[b][c][a] = O[c][a][b] = -1
            O[b][a][c] = O[c][b][a] = O[a][c][b] = 1
    return O


def consistent(G, O):
    n = len(G)
    # Probe both signs of the unique isometry with the specified sign
    # taking one ordered pair to another of the same length.
    by = [[] for _ in range(10)]
    for c in range(n):
        for d in range(n):
            if d != c:
                by[G[c][d]].append((c, d))
    for a, b in combinations(range(n), 2):
        for c, d in by[G[a][b]]:
            if a == c and b == d:
                continue
            for s in (-1, 1):
                f = [-1] * n
                f[a], f[b] = c, d
                base = [a, b]
                while True:
                    count = len(base)
                    for i in range(n):
                        if f[i] != -1:
                            continue
                        for j in range(n):
                            if j in f:
                                continue
                            S = [x for x in base if G[x][i] == G[f[x]][j]]
                            if len(S) < 2:
                                continue
                            zn = [O[x][y][i] * O[f[x]][f[y]][j]
                                  for x, y in combinations(S, 2)]
                            if s not in zn and not any(O[x][y][z]
                                                       for x, y, z in combinations(S, 3)):
                                continue
                            if len(S) < len(base) or -s in zn:
                                return False
                            f[i] = j
                            base.append(i)
                            break
                    if count == len(base):
                        break
    return True


def gram(G):
    """Exact row-span test on cubic minors of twice the Gram matrix."""
    n = len(G)
    mon = list(combinations_with_replacement(range(1, 10), 3))[::-1]
    assert len(mon) == 165 and mon[-1] == (1, 1, 1)
    index = {v: k for k, v in enumerate(mon)}
    triples = list(combinations(range(1, n), 3))
    A = [[tuple((a, s) for a, s in ((G[0][i], 1), (G[0][j], 1),
                                      (G[i][j], -1)) if a)
          for j in range(n)] for i in range(n)]
    piv = {}
    for t, (i, j, k) in enumerate(triples):
        for a, b, c in triples[:t + 1]:
            q = [0] * len(mon)
            for u, v, w, s in ((a, b, c, 1), (b, c, a, 1), (c, a, b, 1),
                               (a, c, b, -1), (b, a, c, -1), (c, b, a, -1)):
                for x, r in A[i][u]:
                    for y, h in A[j][v]:
                        for z, p in A[k][w]:
                            q[index[tuple(sorted((x, y, z)))]] += s * r * h * p
            for col in range(len(mon)):
                if q[col] == 0:
                    continue
                if col + 1 == len(mon):
                    return True     # a nonzero multiple of m^6 would vanish
                if col not in piv:
                    r = gcd(*q[col:])
                    piv[col] = [v // r for v in q[col:]]
                    break
                w = piv[col]
                e, f = w[0], q[col]
                r = gcd(e, f)
                e, f = e // r, f // r
                q[col:] = [e * u - f * v for u, v in zip(q[col:], w)]
                if q[-1].bit_length() > 160:
                    r = gcd(*q[col:])
                    if r > 1:
                        q[col:] = [v // r for v in q[col:]]
    return False


def check(k):
    totals = [0] * 6
    for W in words(k):
        if 2 not in W:
            continue
        if k == 8 and (W[0] == 1 or W[-1] == 1):
            continue   # deleting the outermost singleton gives a strict seven
        B = (1,) + W
        blk, role, R = side(B)
        O = signs(blk, role)
        Q = signs(blk + [len(B)], role + ['V'])
        totals[0] += 1
        for G in profiles(blk, role, R):
            totals[1] += 1
            if not consistent(G, O):
                continue
            totals[2] += 1
            for M in extend(G, blk, role):
                totals[3] += 1
                if not consistent(M, Q):
                    continue
                totals[4] += 1
                assert gram(M)
                totals[5] += 1
    print("weighted", k, *totals, flush=True)


def main():
    print("weight: words, profiles, transport survivors, extensions, survivors, Gram exclusions")
    check(7)
    check(8)
    for k in (7, 8):
        # All-active side (strict at 7, possibly with unit contact at 8).
        blk, role, R = side((1,) * (k + 1))
        O = signs(blk, role)
        one = two = three = four = 0
        for G in profiles(blk, role, R):
            one += 1
            if not consistent(G, O):
                continue
            two += 1
            if G[1][2] == G[2][3] == 1 and G[1][3] == 2:
                three += 1
                continue
            assert all(G[i][j] == j - i + 1 for i, j in combinations(range(k + 1), 2))
            four += 1
        print("active", k, "profiles, survivors, sibling, regular:", one, two, three, four)
    assert F(4)-F(1,25) > F(2)+F(7,4)
    assert F(7,4)**2 > 3
    # Remaining constants for the regular arc.
    c = F(22, 91)
    for m in (F(1, 13), F(1, 5)):
        assert 4*c*(1+m) - 2*(1-c*c)*m > 0
        assert 2*(4*c*(1+m) - 2*(1-c*c)*m) < F(173, 100)+m
    assert F(173, 100)**2 < 3
    print("regular arc endpoint estimates exact")


if __name__ == "__main__":
    main()
