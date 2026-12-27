"""Exact small staircase tests including jumps. No infinite assertions."""
from fractions import Fraction as F
from itertools import combinations_with_replacement


def tables(b, steps):
    n = len(b)-1
    # variable endpoint, zero or repeated widths permitted
    a = [[0]*(n+1)]
    for k in range(steps):
        a.append([max(a[-1][i]+(j-i)*b[j] for i in range(j+1))
                  for j in range(n+1)])
    scores = [max(row) for row in a]
    # The all-order area in grid units for a left-continuous step profile.
    area = sum(b[1:])
    assert all(x <= y <= area for x, y in zip(scores, scores[1:]))
    for k, best in enumerate(scores[1:], start=1):
        assert (best == scores[k-1]) == (scores[k-1] == area)
        # Alternative optimum as size of a union of anchored rectangles.
        raw = 0
        for ends in combinations_with_replacement(range(n+1), k):
            if len(set(ends)) < k:
                continue
            value = sum(max((b[j] for j in ends if j >= i), default=0)
                        for i in range(1, n+1))
            raw = max(raw, value)
        assert max(raw, scores[k-1]) == best
    return scores


number = 0
for heights in combinations_with_replacement(range(6), 6):
    tables(heights[::-1], 5)
    number += 1
print("step profiles, all orders 1 to 5:", number)
for k in range(1, 9):
    # For the sum norm the grid with k+1 equal widths contains the optimizer.
    n = k+1
    value = tables(tuple(range(n, -1, -1)), k)[-1]
    assert F(value, n*n) == F(k, 2*(k+1))
print("sum norm, exact 1 to 8: passed")

count = 0
for i in range(43):
    r = F(i, 6)
    assert 1+r**3-r**2 >= max(F(23, 27), (1+r)/3)
    for j in range(43):
        s = F(j, 6)
        assert r**3+2*s**3-3*r*s*s == (r-s)**2*(r+2*s)
        count += 1
print("cubic inequalities:", count)
