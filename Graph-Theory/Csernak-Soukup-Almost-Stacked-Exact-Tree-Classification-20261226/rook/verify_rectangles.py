#!/usr/bin/env python3
"""Direct exhaustive tests on three small nonsquare rook graphs.

Run with Python 3.10 or newer. Construct a clearing sequence for each
configuration up to permutations of columns, then replay it on the counts.
The general proof is independent of this check.
"""

from functools import lru_cache
from math import factorial, prod, comb
from collections import Counter


def sorted_columns(rows, cols, total):
    """Generate arrays of nonnegative column vectors in graded lexicographic order."""
    def vectors(m, t):
        if m == 1:
            yield (t,)
            return
        for x in range(t + 1):
            for tail in vectors(m - 1, t - x):
                yield (x,) + tail

    def visit(left, budget, previous):
        if left == 0:
            if budget == 0:
                yield ()
            return
        lower = sum(previous)
        for s in range(lower, budget // left + 1):
            if left == 1 and s != budget:
                continue
            for vec in vectors(rows, s):
                if s == lower and vec < previous:
                    continue
                for tail in visit(left - 1, budget - s, vec):
                    yield (vec,) + tail

    yield from visit(cols, total, (0,) * rows)


def verify(m, n):
    vertices = m * n
    total = vertices + 1
    neighbors = [[x for x in range(vertices) if u != x and (u // m == x // m or u % m == x % m)]
                 for u in range(vertices)]

    @lru_cache(maxsize=100000)
    def solve(state):
        if sum(state) == 1:
            return ()
        sources = [i for i, value in enumerate(state) if value >= 2]
        # First prefer targets that already hold a singleton.
        for u in sources:
            for v in sorted(neighbors[u], key=lambda j: state[j] != 1):
                after = list(state)
                after[u] -= 2
                after[v] += 1
                tail = solve(tuple(after))
                if tail is not None:
                    return ((u, v),) + tail
        return None

    boards = classes = 0
    for columns in sorted_columns(m, n, total):
        state = [x for col in columns for x in col]
        moves = solve(tuple(state))
        if moves is None:
            raise RuntimeError(f"counterexample candidate {m} x {n}, {columns}")
        for u, v in moves:
            i, j = divmod(u, m)
            r, c = divmod(v, m)
            if int(i == r) + int(j == c) != 1 or state[u] < 2:
                raise ValueError("illegal move")
            state[u] -= 2
            state[v] += 1
        if sum(state) != 1:
            raise ValueError("not cleared")
        boards += factorial(n) // prod(factorial(k) for k in Counter(columns).values())
        classes += 1
    if boards != comb(total + vertices - 1, vertices - 1):
        raise ValueError("unexpected coverage")
    print(f"{m} x {n}  column classes={classes}  labeled configurations={boards}", flush=True)
    solve.cache_clear()


if __name__ == "__main__":
    for sides in [(2, 4), (2, 5), (3, 4)]:
        verify(*sides)
