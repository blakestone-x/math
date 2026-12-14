"""Exact F4 board census for 21 through 28 sites; Python 3.10+.

Board generation follows the audited 2549 checker; terminal predicates and
order range are new. No geometry is inferred from a surviving board.
"""
from itertools import product
from fractions import Fraction as Q
from functools import lru_cache


# Q(sqrt(3)), (r,s) represents r+s*sqrt(3).
def add(p, q):
    return (p[0]+q[0], p[1]+q[1])


def sub(p, q):
    return (p[0]-q[0], p[1]-q[1])


def mul(p, q):
    return (p[0]*q[0]+3*p[1]*q[1], p[0]*q[1]+p[1]*q[0])


def scale(x, p):
    return (x*p[0], x*p[1])


def mixed():
    one = (1, 0)
    t = (2, 1)
    possible = (scale(2, one), scale(2, t), (0, 0))
    constant = forced = solved = 0
    for indices in product(range(3), repeat=4):
        a, b, c, d = (possible[i] for i in indices)
        k = indices[:2].count(2)-indices[2:].count(2)
        h = sub(sub(add(a, b), add(c, d)), sub(t, one))
        if k == 0:
            constant += 1
            assert h != (0, 0)
            continue
        forced += 1
        z = scale(Q(-1, k), h)
        a, b, c, d = (z if i == 2 else possible[i] for i in indices)
        assert sub(add(a, b), add(c, d)) == sub(t, one)
        x = scale(Q(1, 4), mul(sub(b, a), (-1, 1)))
        y = sub(scale(Q(1, 2), sub(d, c)), x)
        if add(scale(2, add(mul(x, x), mul(y, y))), t) == add(a, b):
            solved += 1
    print("mixed:", constant, forced, solved)
    assert constant+forced == 81 and solved == 0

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



def stage(board):
    # Call only after the line bounds, forbidden K321 and
    # two-rich-colors test have passed.
    used = set()
    four_doubles = False
    for line in lines:
        sizes = [board[i][line[i]] for i in I]
        if min(sizes) == 0 or sorted(sizes)[1] < 2:
            continue
        assert max(sizes) == 2
        four_doubles |= min(sizes) == 2
        here = {(i, line[i]) for i in I if sizes[i] == 2}
        # Parallel lines are disjoint; a shared pair means two colors.
        if used & here:
            return 1
        used |= here
    if four_doubles and all(min(row) for row in board):
        return 2
    R = list(map(sum, board))
    C = list(map(sum, zip(*board)))
    if any(R[i] == 7 or C[j] == 7 for i, j in used):
        return 3
    if any(board[i][j] == 2 and R[i] == C[j] == 7 for i in I for j in I):
        return 4
    return 5


def check(n):
    raw = 0
    hist = [0] * 6
    for board in boards(n):
        raw += 1
        if two_rich(board, 2*n+2):
            hist[stage(board)] += 1
    survivors = [sum(hist[k:]) for k in range(1, 6)]
    print(n, raw, *survivors)
    assert survivors[-1] == 0


if __name__ == "__main__":
    mixed()
    for n in range(21, 29):
        check(n)
