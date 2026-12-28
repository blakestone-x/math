"""Finite exact checks for lift-surfaces.md. Run with Python 3.10 or later."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import comb


def dependence():
    # Null coordinates. For f(u,v)=(u^2,v^2), vanishing of the
    # Jacobian of ((u-p)(v-q), (u^2-a)(v^2-b)) says L*a+M*b=N.
    def row(p, q, u, v):
        left, middle = v * (v - q), -u * (u - p)
        return left, middle, left * u**2 + middle * v**2

    samples = list(product(range(-2, 3), repeat=2))
    exceptional = []
    singular = 0
    eliminated = 0
    for p, q in samples:
        rows = [row(p, q, u, v) for u, v in samples]
        for a, b in samples:
            if all(left * a + middle * b == right for left, middle, right in rows):
                exceptional.append((p, q, a, b))
        l1, m1, n1 = row(p, q, 1, 1)
        l2, m2, n2 = row(p, q, 2, -1)
        det = l1 * m2 - l2 * m1
        if det == 0:
            singular += 1
            continue
        num_a = n1 * m2 - n2 * m1
        num_b = l1 * n2 - l2 * n1
        # Check the cubic residual after clearing denominators.
        bad = any(l * num_a + m * num_b != n * det for l, m, n in rows)
        assert bad == ((p, q) != (0, 0))
        eliminated += int(bad)
    assert exceptional == [(0, 0, 0, 0)]
    assert 0 < singular < len(samples) and eliminated > 0
    print(f"Null-coordinate squaring, dependent pin pairs {exceptional}")
    print(f"Two chart equations, singular {singular}, ruled out by residual {eliminated}")


def fibers():
    # Graph Z=(x+Q-1,y). Its image in (Q,R,x) is a hypersurface
    # with a vertical line above (1,1).
    points = set(product(map(Fraction, range(-8, 9)), repeat=2))
    for k in range(-15, 16):
        points.add((Fraction(1 - k**2, 1 + k**2), Fraction(2 * k, 1 + k**2)))
    grouped = defaultdict(set)
    for x, y in points:
        q = x**2 + y**2
        r = (x + q - 1) ** 2 + y**2
        c0, c1 = r - q - (q - 1) ** 2, -2 * (q - 1)
        assert c0 + c1 * x == 0
        assert (c0 == c1 == 0) == ((q, r) == (1, 1))
        if q != 1:
            assert -c0 / c1 == x
        grouped[q, r].add((x, y))
    exceptional = len(grouped.pop((1, 1)))
    assert exceptional >= 30
    assert max(map(len, grouped.values())) == 2
    print(f"Vertical fiber sample {exceptional}, ordinary fibers {len(grouped)}, max size 2")


def embedded_grid():
    # T=(i+i^2 sqrt(2), j+j^2 sqrt(2)). Pairs represent a+b sqrt(2).
    # S is its image under the nontrivial automorphism of Q(sqrt(2)).
    def add(x, y):
        return x[0] + y[0], x[1] + y[1]

    def sub(x, y):
        return x[0] - y[0], x[1] - y[1]

    def mul(x, y):
        return x[0] * y[0] + 2 * x[1] * y[1], x[0] * y[1] + x[1] * y[0]

    def sigma(x):
        return x[0], -x[1]

    def distance(p, q):
        d, e = sub(p[0], q[0]), sub(p[1], q[1])
        return add(mul(d, d), mul(e, e))

    # Rational function (t^2+sqrt(2))/(t^2+t+1) and its conjugate.
    # Include the pair (1,1) attained at infinity, where both leading
    # coefficients vanish, and rule out other diagonal pairs.
    def resultant(x, y):
        z, one = (0, 0), (1, 0)
        a, b, c = sub(one, x), sub(z, x), sub((0, 1), x)
        d, e, f = sub(one, y), sub(z, y), sub((0, -1), y)
        rows = [[a, b, c, z], [z, a, b, c], [d, e, f, z], [z, d, e, f]]
        total = z
        for perm in permutations(range(4)):
            inversions = sum(u > v for u, v in combinations(perm, 2))
            term = ((-1) ** inversions, 0)
            for row, col in zip(rows, perm):
                term = mul(term, row[col])
            total = add(total, term)
        return total

    for t in range(-8, 9):
        den = t*t + t + 1
        x = Fraction(t*t, den), Fraction(1, den)
        assert resultant(x, sigma(x)) == (0, 0)
        assert (resultant((t, 0), (t, 0)) == (0, 0)) == (t == 1)
    print("Quadratic resultant, 17 common parameters, unique diagonal root at infinity")

    coords = [(i, i * i) for i in range(-3, 4)]
    points = list(product(coords, repeat=2))
    images = [tuple(map(sigma, p)) for p in points]
    assert len(points) == len(set(points)) == len(set(images))
    for p, q in zip(points, images):
        for u, v in zip(p, q):
            assert mul((0, 1), sub(u, v)) == mul(add(u, v), add(u, v))
    labels = range(len(points))
    true = [[distance(p, q) for q in points] for p in points]
    other = [[distance(p, q) for q in images] for p in images]
    hits = []
    ties = 0
    pairs = set()
    for i in labels:
        grouped = defaultdict(set)
        for j in labels:
            a, b = true[i][j], other[i][j]
            assert sigma(a) == b
            assert (a == (0, 0)) == (i == j)
            if i != j:
                grouped[a].add(b)
                pairs.add((a, b))
        assert all(len(fiber) == 1 for fiber in grouped.values())
        ties += sum(comb(count, 2) for count in Counter(true[i]).values())
        # Agreement rows for G(U,V)=U-V, with diagonals included.
        hits.append({j for j in labels if true[i][j] == other[i][j]})
    assert ties > 0 and any(a == b for a, b in pairs) and any(a != b for a, b in pairs)
    # These two types rule out a common similarity. The grid
    # is small, with no assumption that its distance density is low.
    max_overlap = 0
    max_fiber = 0
    for i, j in combinations(labels, 2):
        left = Counter((true[i][k], true[j][k]) for k in labels)
        right = Counter((other[i][k], other[j][k]) for k in labels)
        max_fiber = max(max_fiber, max(left.values()), max(right.values()))
        max_overlap = max(max_overlap, len(hits[i] & hits[j]))
    assert max_fiber == 2 and max_overlap > 1
    print(f"Quadratic grid {len(points)} sites, persistent unordered ties {ties}")
    print(f"Two-pin max fiber on either side {max_fiber}, max agreement row overlap {max_overlap}")


def packing():
    # A nontrivial VC family. Test with replacement and count every
    # weighted distance-one edge, including repeated projected rows.
    rows = [word for word in product(range(2), repeat=5) if sum(word) <= 2]
    r = len(rows)
    n = len(rows[0])
    vc = max(
        len(indices)
        for size in range(n + 1)
        for indices in combinations(range(n), size)
        if len({tuple(word[i] for i in indices) for word in rows}) == 2**size
    )
    assert vc == 2
    delta = Fraction(min(sum(i != j for i, j in zip(a, b))
                         for a, b in combinations(rows, 2)), n)
    for m in (2, 3, 4):
        weight_sum = 0
        block_sum = 0
        for draw in product(range(n), repeat=m):
            counts = Counter(tuple(row[i] for i in draw) for row in rows)
            weight = sum(min(counts[a], counts[b]) for a, b in combinations(counts, 2)
                         if sum(i != j for i, j in zip(a, b)) == 1)
            assert weight <= vc * r
            weight_sum += weight
            for j in range(m):
                block_sum += r - len({p[:j] + p[j + 1:] for p in counts})
        assert weight_sum >= delta * block_sum / 2
        print(f"Packing m={m}, lower {delta * block_sum / (2 * n**m)}, "
              f"mean weight {Fraction(weight_sum, n**m)}, upper {vc * r}")


def products():
    # Check orientation in the product injection with noncommuting S3.
    group = list(permutations(range(3)))
    one, c = group[0], (1, 0, 2)

    def compose(a, b):
        return tuple(a[b[i]] for i in range(3))

    def inverse(a):
        return tuple(a.index(i) for i in range(3))

    def quotients(gamma):
        return {compose(inverse(a), b) for a in gamma for b in gamma}

    valid = []
    for size in range(1, len(group) + 1):
        for gamma in combinations(group, size):
            conjugate = {compose(compose(c, a), c) for a in gamma}
            unique = quotients(gamma) & quotients(conjugate) == {one}
            image = {compose(a, inverse(b)) for a in gamma for b in conjugate}
            assert unique == (len(image) == size * size)
            if unique:
                valid.append(size)
    assert max(valid) == 2
    print(f"S3, admissible nonempty families {len(valid)}, largest size {max(valid)}")


if __name__ == "__main__":
    dependence()
    fibers()
    embedded_grid()
    packing()
    products()
