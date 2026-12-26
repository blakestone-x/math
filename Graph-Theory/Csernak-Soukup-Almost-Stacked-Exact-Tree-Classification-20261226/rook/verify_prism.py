#!/usr/bin/env python3
"""Exhaustive stacking and clearing check on the triangular prism."""

from functools import lru_cache
from math import comb


def configurations(total, size):
    if size == 1:
        yield (total,)
        return
    for x in range(total + 1):
        for suffix in configurations(total - x, size - 1):
            yield (x,) + suffix


def adjacent(u, v):
    return u != v and (u // 3 == v // 3 or u % 3 == v % 3)


@lru_cache(maxsize=None)
def solve(counts, clear):
    if sum(counts) == 1 or (not clear and counts.count(0) == 5):
        return ()
    for u, value in enumerate(counts):
        if value < 2:
            continue
        for v in range(6):
            if adjacent(u, v):
                after = list(counts)
                after[u] -= 2
                after[v] += 1
                tail = solve(tuple(after), clear)
                if tail is not None:
                    return ((u, v),) + tail
    return None


def replay(counts, moves, clear):
    position = list(counts)
    for u, v in moves:
        allowed = set(range(3 * (u // 3), 3 * (u // 3) + 3)) - {u}
        allowed.add((u + 3) % 6)
        if position[u] < 2 or v not in allowed:
            raise ValueError("illegal move")
        position[u] -= 2
        position[v] += 1
    if len([x for x in position if x]) != 1 or (clear and sum(position) != 1):
        raise ValueError("goal missed")


def main():
    for total in (7, 8):
        boards = set(configurations(total, 6))
        if len(boards) != comb(total + 5, 5):
            raise ValueError("incorrect number of configurations")
        failures = set()
        for start in boards:
            if sum(start) != total or min(start) < 0 or len(start) != 6:
                raise ValueError("invalid configuration")
            moves = solve(start, True)
            if moves is not None:
                replay(start, moves, True)
            else:
                stack = solve(start, False)
                if stack is not None:
                    replay(start, stack, False)
                    raise ValueError("stackable but not clearable")
                failures.add(start)
        expected = set()
        if total == 7:
            for a in range(6):
                expected.add(tuple(5 if v == a else int(not adjacent(a, v))
                                   for v in range(6)))
        if expected != failures:
            raise ValueError("unexpected obstruction set")
        print(f"total={total}  checked={len(boards)}  failures={len(failures)}")


if __name__ == "__main__":
    main()
