"""Nested ordinal intervals, one-based labels and exact masses.

Inputs are integers, Fractions or decimal strings. Returns inclusive
(left, right) pairs. Calibration and test pairs must be exchangeable.
"""
from bisect import bisect_right
from fractions import Fraction as F


def exact(x):
    if isinstance(x, float):
        raise TypeError("pass a rational number or decimal string")
    return F(x)


def chain(row):
    """Merge the two sorted sides of a unimodal row. Equal neighbors go left."""
    p = tuple(map(exact, row))
    if not p or min(p) < 0 or sum(p) != 1 or p.count(max(p)) != 1:
        raise ValueError("need probability vector with unique mode")
    l = r = p.index(max(p))
    if (any(p[i] > p[i + 1] for i in range(l))
            or any(p[i] < p[i + 1] for i in range(r, len(p) - 1))):
        raise ValueError("both sides must be nonincreasing away from the mode")
    mass = p[l]
    yield l + 1, r + 1, mass
    while l or r + 1 < len(p):
        if l and (r == len(p) - 1 or p[l - 1] >= p[r + 1]):
            l -= 1
            mass += p[l]
        else:
            r += 1
            mass += p[r]
        yield l + 1, r + 1, mass


def predict(row, t):
    """Shortest anchored interval of mass >= t. None means full set."""
    t = None if t is None else exact(t)
    if t is not None and not 0 < t <= 1:
        raise ValueError("threshold must be in (0,1]")
    for l, r, mass in chain(row):
        if t is not None and mass >= t:
            return l, r
    return 1, len(row)


def calibrate(data, alpha, grid):
    """Use a fixed increasing grid, explicit full fallback and first entry.

    data is an iterable of pairs (row, one_based_label).
    Returns a mass for predict, or None for the full prediction set.
    """
    alpha = exact(alpha)
    grid = tuple(map(exact, grid))
    if not 0 < alpha < 1 or any(not 0 < t <= 1 for t in grid):
        raise ValueError("invalid alpha or mass")
    if any(x >= y for x, y in zip(grid, grid[1:])):
        raise ValueError("grid must increase strictly")
    entries = []
    for p, y in data:
        if y not in range(1, len(p) + 1):
            raise ValueError("label out of range")
        before = F(0)
        for l, r, mass in chain(p):
            if l <= y <= r:
                break
            before = mass
        # Strictly above the mass just before entry, even for zero tails.
        entries.append(bisect_right(grid, before))
    N = len(entries) + 1
    k = N - int(alpha * N)
    if k == N:
        return None
    return (grid + (None,))[sorted(entries)[k - 1]]

