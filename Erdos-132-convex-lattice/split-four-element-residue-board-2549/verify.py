"""Deterministic integer checks for the split four-element board; Python 3.10+."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product

# Z[t]/(t^2-4t+1), constant coefficient first. The indicated coordinates
# in the calculation below are scaled by 2, so all operations are integral.
def add(p, q):
    return (p[0]+q[0], p[1]+q[1])


def sub(p, q):
    return (p[0]-q[0], p[1]-q[1])


def mul(p, q):
    a, b = p
    c, d = q
    return (a*c-b*d, a*d+b*c+4*b*d)


def scale(n, p):
    return (n*p[0], n*p[1])


def sq(p):
    return mul(p, p)


def dsq(p, q):
    return add(sq(sub(p[0], q[0])), sq(sub(p[1], q[1])))


def projections():
    z, u, t = (0, 0), (1, 0), (0, 1)
    two, r = (2, 0), (2, -1)
    C = [(z, z)]
    A = [(two, z), (z, two)]
    B = [(u, r), (u, t)]
    E = [(t, u), (r, u)]
    seen = []
    for w, d1, d2 in product((u, t), repeat=3):
        # Y = 2y satisfies (t-1)(Y-1) = d1-d2.
        Y = 1 + (d1 == t) - (d2 == t)
        assert scale(Y-1, sub(t, u)) == sub(d1, d2)
        X = sub(scale(2, add(w, sub(u, d1))), scale(Y, r))
        P = (X, (Y, 0))
        defect = sub(dsq(P, C[0]), scale(4, w))
        print("defect", *(1 if d == u else 't' for d in (w, d1, d2)), defect)
        if defect == z:
            assert dsq(P, B[0]) == scale(4, d1)
            assert dsq(P, B[1]) == scale(4, d2)
            seen.append(P)
    assert sorted(seen) == sorted(A+E)
    cross = Counter(dsq(x, y) for G, H in combinations([C, A, B, E], 2)
                    for x in G for y in H)
    assert set(cross) == {scale(4, u), scale(4, t)}
    assert [dsq(*G) for G in (A, B, E)] == [scale(8, x) for x in (u, t, t)]
    print("fixture cross counts (1,t):", cross[scale(4, u)], cross[scale(4, t)])


# F4 = {0,1,w,1+w}; w^2=w+1. Addition is exclusive-or.
I = range(4)
M = ((0, 0, 0, 0), (0, 1, 2, 3), (0, 2, 3, 1), (0, 3, 1, 2))


def affine(f):
    return [tuple(M[a][f[x]] ^ b for x in I)
            for a in (1, 2, 3) for b in I]


lines = affine(I)  # in three runs of four parallel lines
frobenius = [M[x][x] for x in I]
groups = [lines, affine(frobenius)]
assert len(set(groups[0]+groups[1])) == 24


def orbit(board):
    for a in (board, tuple(zip(*board))):
        for perms in groups:
            for x in perms:
                for y in perms:
                    yield tuple(tuple(a[i][j] for j in y) for i in x)


def cross_count(row):
    a, b, c, d = sorted(row, reverse=True)
    if b >= 5 or (b == 4 and a > 5) or (b == 3 and a > 6):
        return -1  # two-label cross bounds; a <= 7 always
    if a >= 3 and b >= 2 and c >= 1:
        return -1  # forbidden K_{3,2,1}
    return a*(b+c+d) + b*(c+d) + c*d


# Each table entry gives the root-pair count unless the block is impossible.
J = range(8)
counts = [[[[cross_count((a, b, c, d)) for d in J] for c in J]
           for b in J] for a in J]
rows = [[] for _ in J]
first = [[] for _ in J]
for r in product(J, repeat=4):
    s = sum(r)
    if s <= 7:
        rows[s].append(r)
        if all(r >= tuple(r[i] for i in p) for p in lines):
            first[s].append(r)


@lru_cache(None)
def bottom(size, caps):
    return tuple(r for r in rows[size] if all(x <= y for x, y in zip(r, caps)))


def boards(n):
    for a, b, c, d in product(J, repeat=4):
        if not (a >= b >= c >= d and a+b+c+d == n):
            continue
        for A, B in product(first[a], rows[b]):
            caps = tuple(7-x-y for x, y in zip(A, B))
            if min(caps) < 0:
                continue
            for C in bottom(c, caps):
                tail = tuple(x-y for x, y in zip(caps, C))
                for D in bottom(d, tail):
                    yield A, B, C, D


def two_rich(board, need):
    A, B, C, D = board
    hits = total = 0
    for h, (i, j, k, l) in enumerate(lines, 1):
        x = counts[A[i]][B[j]][C[k]][D[l]]
        if x < 0:
            return False
        total += x
        if h % 4 == 0:
            hits += total >= need
            total = 0
    return hits >= 2


def check(n):
    raw = 0
    survivors = Counter()
    for board in boards(n):
        raw += 1
        if two_rich(board, 2*n+2):
            survivors[max(orbit(board))] += 1
    print("order, boards, survivors, types:", n, raw, sum(survivors.values()),
          len(survivors))
    if n == 19:
        assert raw == 2697568 and not survivors
        return
    assert n == 20 and raw == 3241919 and sum(survivors.values()) == 11
    expected = {"2220/2102/0022/1202": (3, (2, 2)),
                "2220/2112/0022/0202": (8, (0, 0))}
    assert len(survivors) == len(expected)
    for board, multiplicity in sorted(survivors.items()):
        name = '/'.join(''.join(map(str, r)) for r in board)
        doubles = {}
        for h, line in enumerate(lines):
            if sorted(board[x][line[x]] for x in I) == [1, 2, 2, 2]:
                doubles[h//4+1, h % 4] = {(x, line[x]) for x in I
                                             if board[x][line[x]] == 2}
        (a, b), (c, d) = sorted(doubles)
        assert a != c
        shared = doubles[a, b] & doubles[c, d]
        assert len(shared) == 1 and (multiplicity, min(shared)) == expected[name]
        print(name, "copies", multiplicity, "lines", (a, b), (c, d),
              "shared", min(shared), "orbit", len(set(orbit(board))))


if __name__ == "__main__":
    projections()
    check(19)
    check(20)
