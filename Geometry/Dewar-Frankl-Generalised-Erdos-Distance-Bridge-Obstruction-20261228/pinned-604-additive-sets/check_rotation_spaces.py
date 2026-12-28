"""Exact checks for rotation-spaces.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd, prod


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def mul(a, b):
    return a[0] * b[0] - a[1] * b[1], a[1] * b[0] + a[0] * b[1]


def norm(a):
    return a[0] ** 2 + a[1] ** 2


def inv(a):
    return Q(a[0], norm(a)), Q(-a[1], norm(a))


def det(a, b):
    return a[0] * b[1] - a[1] * b[0]


def primitive(v):
    a, b = v
    g = gcd(a, b)
    if a < 0 or (a == 0 and b < 0):
        g *= -1
    return a // g, b // g


def convolution(x, y):
    z = Counter()
    for u, p in x.items():
        for v, q in y.items():
            z[add(u, v)] += p * q
    return z


def mass_product(w):
    return prod(p ** p for p in w.values())


def profiles(w, den):
    # Return (dimension, direction) -> exp(N f_X(V)) for N = total count.
    # All directions arise from differences of support points.
    lines = {primitive(sub(a, b)) for a, b in combinations(w, 2)}
    n, base = sum(w.values()), mass_product(w)
    assert den % (2 * n) == 0
    out = {(0, None): Q(1), (2, None): Q(n ** n, base)}
    for d in sorted(lines):
        quotient = Counter()
        for a, p in w.items():
            quotient[det(d, a)] += p
        out[1, d] = Q(mass_product(quotient), base)
    return out


def certify(x, y):
    z = convolution(x, y)
    den = 2 * sum(z.values())
    laws = (x, y, z)
    grids, breaks, entropy = [], {Q(1)}, []
    for law in laws:
        n = sum(law.values())
        p = profiles(law, den)
        # Within each rank only the highest conditional entropy matters.
        best = {d: max(v for (r, _), v in p.items() if r == d) for d in range(3)}
        grid = {w: v ** (den // n) for w, v in p.items() if v == best[w[0]]}
        grids.append(grid)
        entropy.append(grid[2, None])
        # All candidate corners in the variable R=exp(den*s) are rational.
        for d, e in combinations(range(3), 2):
            breaks.add((best[e] / best[d]) ** (den // (n * (e - d))))
    endpoints = sorted(b for b in breaks if b >= 1)
    products, mismatch = [Q(1)] * 3, Q(1)
    ranks = []
    for left, right in zip(endpoints, endpoints[1:]):
        mid = (left + right) / 2
        spaces = []
        for i, grid in enumerate(grids):
            score = {w: h / mid ** w[0] for w, h in grid.items()}
            winners = [w for w in score if score[w] == max(score.values())]
            assert len(winners) == 1
            spaces.append(winners[0])
            products[i] *= (right / left) ** winners[0][0]
        # The only possible positive dimensions here are one and two.
        for v in spaces[:2]:
            assert v[0] == 0 or spaces[2][0] == 2 or v == spaces[2]
        if spaces[0] != spaces[1]:
            mismatch *= right / left
        ranks.append(tuple(v[0] for v in spaces))
    assert products == entropy
    assert mismatch * entropy[0] * entropy[1] <= entropy[2] ** 2
    assert all(max(h / (endpoints[-1] + 1) ** w[0] for w, h in grid.items()) == 1
               for grid in grids)
    return ranks


def variable_spaces():
    # E=Q, X=0, Y=1, Z=i. P_X=(1-i,0), P_Y=(i,i), P_Z=P_X+P_Y.
    zero, one, u = (0, 0), (1, 0), (0, 1)
    rows = []
    for t in range(-8, 9):
        coord = (1, t - 1)
        v = inv(coord)
        a = mul(v, (0, t))
        assert mul(coord, a) == (0, t)
        rows.append((a, v))
    rows.append((one, inv(u)))
    for (a, v), (b, w) in combinations(rows, 2):
        assert a != b and det(v, w) != 0
        # Rows (1,a)/v and (1,b)/w are in the same Q-plane in C^2.
        for point, scale in ((a, v), (b, w)):
            h, c = inv(scale), mul(point, inv(scale))
            assert c[0] == 0 and h[1] == c[1] - h[0]
    (x, vx), (y, vy), (z, vz) = rows[8], rows[-1], rows[9]
    assert (x, y, z) == (zero, one, u)
    assert norm(sub(x, y)) == norm(sub(x, z))
    assert mul(sub(one, u), vx) == mul(u, vy) == vz
    return len(rows)


def constant_spaces():
    # E=Q(i), V=Q^2, rotations are rational invertible linear maps.
    points = list(product(range(6), repeat=2))
    rotations, bases = set(), Counter()
    for x, y, z in product(points, repeat=3):
        if y == z or norm(sub(x, y)) != norm(sub(x, z)):
            continue
        u = mul(sub(z, x), inv(sub(y, x)))
        assert norm(u) == 1 and inv(u) == (u[0], -u[1])
        v = sub((1, 0), u)
        assert norm(v) != 0 and add(mul(v, x), mul(u, y)) == z
        rotations.add(u)
        bases[y, z] += 1
    return len(rotations), sum(bases.values()), max(bases.values())


if __name__ == "__main__":
    a = Counter(product(range(5), range(2)))
    b = Counter(product(range(2), range(4)))
    c = Counter({(0, 0): 3, (1, 1): 2, (2, 2): 4, (1, 2): 1})
    for pair in [(a, a), (a, b), (a, c)]:
        print("Ranks X,Y,X+Y on successive intervals", certify(*pair))
    print("Distinct spaces on one projective Q-line", variable_spaces())
    print("Constant spaces: rotations, comparisons, max ordered base",
          constant_spaces())
