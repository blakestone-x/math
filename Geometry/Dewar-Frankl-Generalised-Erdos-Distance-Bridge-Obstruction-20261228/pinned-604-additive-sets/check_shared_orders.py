"""Exact local diagnostics for shared-orders.md. Run with Python 3."""

from collections import Counter, defaultdict
from itertools import combinations, product
from math import inf


P = 5
INDEX = tuple(product(range(P), repeat=2))


def add(x, y, scale=1):
    return x[0] + scale * y[0], x[1] + scale * y[1]


def norm(z):
    return z[0] ** 2 + z[1] ** 2


def order(a):
    if a == 0:
        return inf
    k = 0
    while a % P == 0:
        a //= P
        k += 1
    return k


def orders(z):
    """Lift i = 2 or -2 mod 5 far enough to determine both orders."""
    if z == (0, 0):
        return inf, inf
    k = order(norm(z))
    r, modulus = 2, P
    for _ in range(k):
        roots = [r + h * modulus for h in range(P)
                 if ((r + h * modulus) ** 2 + 1) % (P * modulus) == 0]
        assert len(roots) == 1
        r = roots[0]
        modulus *= P
    values = tuple(order(z[0] + sign * r * z[1]) for sign in (1, -1))
    assert sum(values) == k
    return values


def predict(i, j):
    shift, g = i
    other, h = j
    return tuple(min(v, order(g), order(h))
                 for v in orders(add(other, shift, -1)))


def residual(piece):
    # D=5. Positive integral scalar spacings clear by their own numerator.
    return order(piece[1]) > 1


def points(piece):
    a, g = piece
    return [add(a, v, g) for v in INDEX]


def scalar_squares():
    data = [(0, 25), (1, 125), (5, 25), (25, 125), (375, 625),
            (10, 5), (0, 1), (2, 1), (-1, -25), (0, 5), (1, 25)]
    pieces = tuple(((a, 0), g) for a, g in data)
    totals, signs = Counter(), Counter()
    for i, j in product(pieces, repeat=2):
        if not (residual(i) or residual(j)):
            continue
        t = predict(i, j)
        assert t[0] == t[1]
        shared = residual(i) and residual(j)
        failures = 0
        for x, y in product(points(i), points(j)):
            actual = orders(add(y, x, -1))
            assert all(v >= u for v, u in zip(actual, t))
            if actual != t:
                failures += 1  # Count coincidences too.
            else:
                if not shared:
                    assert max(actual) <= 1
                else:
                    # Subtract the order of D on both sides.
                    signs[(actual[0] > 1) - (actual[0] < 1)] += 1
        assert P * failures <= 2 * len(INDEX) ** 2
        totals['pairs'] += len(INDEX) ** 2
        totals['failures'] += failures
    assert min(signs[k] for k in (-1, 0, 1)) > 0
    assert totals['failures'] > 0
    print("Ordered raw pairs touching a residual support:", totals['pairs'])
    print("Failed predictions including coincidences:", totals['failures'])
    print("Retained shared pairs by post-clearing sign (-,0,+):",
          tuple(signs[k] for k in (-1, 0, 1)))

    counts = Counter()
    for i in filter(residual, pieces):
        for x in points(i):
            groups = defaultdict(list)
            allocations = defaultdict(set)
            for j in pieces:
                t = predict(i, j)
                for y in points(j):
                    arm = add(y, x, -1)
                    if orders(arm) == t:
                        length = norm(arm)
                        allocations[order(length)].add(t)
                        groups[length].append((j, y, t))
            assert all(len(options) == 1 for options in allocations.values())
            for group in groups.values():
                for (j, y, v), (k, z, w) in combinations(group, 2):
                    how_many = residual(j) + residual(k)
                    if how_many and y != z:
                        assert v == w
                        counts[how_many] += 1
    assert counts[1] and counts[2]
    print("Equal-length comparisons (one shared arm, both shared arms):",
          (counts[1], counts[2]))


def direction_and_tiling():
    # Same original pin and target grids. Different target tile origins
    # already fix different orders below the cleared depth b=2.
    x = ((0, 0), 125)
    y = ((0, 0), 1)
    assert predict(x, y) == (0, 0)
    tiled = [predict(x, (v, 25)) for v in ((1, 2), (1, -2))]
    assert tiled == [(1, 0), (0, 1)]
    print("Predictions from raw pieces and from two tile pairs:",
          predict(x, y), tiled)

    # A shared prime with no excess in *either* arm can still change.
    # The two target shift directions are different.
    x = ((0, 0), 25)
    y, z = [((1, h), 25) for h in (2, -2)]
    vectors = [predict(x, j) for j in (y, z)]
    assert vectors == [orders(y[0]), orders(z[0])] == tiled
    assert norm(y[0]) == norm(z[0]) == 5

    # Rotation (-3-4i)/5. For lifts of the three origins, examine only
    # integrality of the rotated arm before requiring the target coset.
    def integral(difference):
        a, b = difference
        return (-3 * a + 4 * b) % 5 == (-4 * a - 3 * b) % 5 == 0

    population = len(INDEX) ** 2
    damaged = sum(integral(add(v, u, -1))
                  for u, v in product(points(x), points(y)))
    ordinary = sum(integral(add(v, u, -1)) for u, v in product(INDEX, repeat=2))
    assert damaged == population == 5 * ordinary
    print("Asymmetric shared allocations at squared length 5:", vectors)
    print("Integral rotated arms out of", population,
          "(both damaged, ordinary):", (damaged, ordinary))


if __name__ == "__main__":
    scalar_squares()
    direction_and_tiling()
