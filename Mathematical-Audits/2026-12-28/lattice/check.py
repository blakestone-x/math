"""Exact finite checks for 'When the corners lose on a square grid'."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb


def histogram(points):
    return Counter((x - a)**2 + (y - b)**2
                   for (x, y), (a, b) in combinations(points, 2))


def grid_histogram(n):
    # Sum all ordered gap types with strictly positive first component.
    # At second component zero the factor two includes the vertical axis.
    counts = Counter()
    for a in range(1, n):
        for b in range(n):
            counts[a*a + b*b] += 2 * (n-a) * (n-b)
    assert sum(counts.values()) == comb(n*n, 2)
    return counts


def shape(side, p):
    if p == 4:
        return tuple(product((0, side), repeat=2))
    assert side % 2 == 0 and p in (5, 9)
    half = side // 2
    if p == 5:
        return shape(side, 4) + ((half, half),)
    return tuple(product((0, half, side), repeat=2))


def score(n, full, points):
    p = len(points)
    assert len(set(points)) == p
    assert all(0 <= x < n and 0 <= y < n for x, y in points)
    sub = histogram(points)
    direct = sum(abs(n**4 * sub[r] - p*p * count) for r, count in full.items())
    overlap = sum(min(n**4 * freq, p*p * full[r]) for r, freq in sub.items())
    assert direct == p*p * comb(n*n, 2) + n**4 * comb(p, 2) - 2 * overlap
    return Q(direct, p*p * len(full))


def exhaustive(n):
    points = list(product(range(n), repeat=2))
    full = histogram(points)
    assert full == grid_histogram(n)
    values = {P: score(n, full, P) for P in combinations(points, 4)}
    best = max(values.values())
    winners = {P for P, value in values.items() if value == best}
    side = n-2 if n == 6 else n-1
    assert winners == {tuple((x+i, y+j) for x, y in shape(side, 4))
                       for i, j in product(range(n-side), repeat=2)}
    assert len(values) == comb(n*n, 4)
    corners = values[shape(n-1, 4)]
    if n == 6:
        assert (len(full), full[25], full[50], full[16], full[32]) == (19,36,2,24,8)
        assert (corners, best) == (Q(1040,19), Q(1052,19))
    else:
        assert best == (comb(n*n,2) + Q(3*n**4,8) - 4*n - 4) / len(full)
    print(f"N={n} subsets={len(values)} corners={corners} max={best} winners={len(winners)}")


def compare(n):
    full = grid_histogram(n)
    gains = []
    for p in (4, 5, 9):
        outer = score(n, full, shape(n-1, p))
        smaller = score(n, full, shape(n-3, p))
        assert smaller > outer
        gains.append(smaller - outer)
    if n == 21:
        assert gains == [Q(k,197) for k in (160,1132,2408)]
    if n == 131:
        u = (n-1)//10
        left = [2*n+2+4*(4*u+1)*(2*u+1),
                2*(5*u+1)**2+4*(9*u+1)*(3*u+1),
                2*n*(5*u+1)+4*(7*u+1)*(6*u+1)+4*(5*u+1)]
        right = [6*n+18, 2*(5*u+2)**2, 2*n*(5*u+2)+12*(5*u+2)]
        for side, bounds in [(n-1, left), (n-3, right)]:
            previous = set()
            for p, bound in zip((4, 5, 9), bounds):
                h = histogram(shape(side, p))
                assert min(h.values()) >= 2 and previous <= set(h)
                increment = sum(full[r] for r in set(h) - previous)
                if side == n-1:
                    assert increment >= bound
                else:
                    assert increment == bound
                previous = set(h)
    print(f"N={n} gains for p=4,5,9:", *gains)


def bound():
    n = 144
    full = grid_histogram(n)
    assert (len(full), full[143**2], full[2*143**2]) == (7300, 4560, 2)
    exact = score(n, full, shape(n-1, 4))
    stated = Q(5*n*n-5*n+13, 2) - Q(15, 2*(n-1)) - Q(16, n+2)
    assert exact == Q(94053623, 1825) > stated == Q(537465882, 10439)
    print(f"N={n} exact={exact} > equation (4.3)={stated}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use the default Python mode to enable assertions.")
    for size in (4, 5, 6):
        exhaustive(size)
    for size in (21, 131):
        compare(size)
    for size in (66, 1026):
        full_grid = grid_histogram(size)
        value = score(size, full_grid, shape(size-2, 4))
        assert value == (comb(size*size,2)+Q(3*size**4,8)-8*size-16) / len(full_grid)
        assert value > score(size, full_grid, shape(size-1, 4))
        print(f"N={size} side N-2 attains predicted score {value}")
    bound()
