"""Exact finite tests for unit-sieve.md using Python 3.10+ standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cache
from itertools import product
from math import prod


def root_lift(p, root, depth):
    """Lift a root of -1 at p to p**depth."""
    m = p
    assert (root**2+1) % m == 0
    for _ in range(1, depth):
        roots = [r for r in range(root, m*p, m) if (r**2+1) % (m*p) == 0]
        assert len(roots) == 1
        root, = roots
        m *= p
    return root


def classes():
    # g=(2+i)^3*(3+2i)^2/65 and x=g*(t+(3+7i)/2).
    # The two step orders are (2,-1) at 5 and (1,-1) at 13.
    sides = []
    for p, root, depth, orders in [(5, 3, 2, (2, -1)), (13, 5, 1, (1, -1))]:
        for sign, e in zip((1, -1), orders):
            i = root_lift(p, (sign*root) % p, 5)
            numerator = (2+i)**3 * (3+2*i)**2
            assert numerator % p**(1+e) == 0
            unit = (numerator // p**(1+e)) * pow(65//p, -1, p) % p
            assert unit
            modulus = p**depth
            shift = (3+7*i) * pow(2, -1, modulus) % modulus
            sides.append((p, i % modulus, modulus, shift, unit, e))

    D = 25*13
    hist = defaultdict(Counter)
    for a, b in product(range(D), repeat=2):
        orders, digits = [], []
        for p, i, modulus, shift, unit, e in sides:
            value = (a+i*b+shift) % modulus
            if value == 0:  # orders beyond this finite cutoff
                break
            while value % p == 0:
                e += 1
                value //= p
            orders.append(e)
            digits.append(unit*value % p)
        else:
            hist[tuple(orders)][tuple(digits)] += 1

    expected_digits = prod(p-1 for p, *_ in sides)
    assert len(hist) == 4
    total = 0
    for orders, counts in hist.items():
        pi = prod(Q(s[0]-1, s[0]**(1+e-s[-1])) for e, s in zip(orders, sides))
        assert len(counts) == expected_digits and len(set(counts.values())) == 1
        assert sum(counts.values()) == D**2*pi
        total += sum(counts.values())
    print("Class and digit test, D", D, "classes", len(hist),
          "digit vectors per class", expected_digits, "retained", total, "of", D**2)


def tensor_test():
    # On 4 and 12 unit digits at p=5 and 13, test the normalized
    # averaging operator on a complete tensor basis.
    alphabets = [range(4), range(12)]
    words = list(product(*alphabets))
    neighbors = {x: [y for y in words if all(a != b for a, b in zip(x, y))]
                 for x in words}

    def mode(k, x):
        return 1 if k == 0 else int(x == k)-int(x == 0)

    spectrum = Counter()
    for i, j in words:
        lam = (Q(-1, 3) if i else Q(1)) * (Q(-1, 11) if j else Q(1))
        f = {(x, y): mode(i, x)*mode(j, y) for x, y in words}
        for x, block in neighbors.items():
            assert len(block) == 33
            assert Q(sum(f[y] for y in block), len(block)) == lam*f[x]
        spectrum[str(lam)] += 1
    print("Two-digit normalized eigenvalues and multiplicities", dict(spectrum))


def prescriptions():
    tests = sharp = 0
    for p, depth in ((5, 1), (5, 2), (5, 3), (13, 1), (13, 2)):
        m = p**depth
        units = [x for x in range(m) if x % p]
        for a, b in ((1, 0), (1, 1), (p, 3), (2, -p), (-1, 1)):
            assert a % p or b % p
            counts = Counter((a*x+b*y) % m for x, y in product(units, repeat=2))
            for residue in range(m):
                mass = Q(counts[residue], len(units)**2)
                bound = Q(p, m*(p-1))
                assert mass <= bound
                tests += 1
                sharp += mass == bound
    assert sharp
    print("Primitive unit prescriptions", tests, "attaining upper bound", sharp)


P = 5
DEN = P-1
ORDERS = list(product(range(-1, 2), repeat=2))
DIGITS = list(product(range(1, P), repeat=2))


def split(value):
    """Order and leading digit of a nonzero rational on one side at 5."""
    assert value
    a, b = value.numerator, value.denominator
    e = 0
    while a % P == 0:
        a //= P
        e += 1
    while b % P == 0:
        b //= P
        e -= 1
    return e, a * pow(b, -1, P) % P


def weight(x, y):
    """Numerator with denominator p-1. A site has two (order,digit) pairs."""
    for (e, a), (f, b) in zip(x, y):
        if e == f:
            return DEN if a != b else 0
    return DEN-1


def rigid_excess():
    # Use local representatives with independent orders, digits and further
    # lifts. In a fixed length class the order of that length is fixed.
    @cache
    def excess(e, digit, f, other, lift):
        x = Q(P)**e * digit
        y = Q(P)**f * (other+P*lift)
        return split(y-x)[0] - min(e, f)

    records = defaultdict(set)
    passing = positive = 0
    for e, f, digits, others in product(ORDERS, ORDERS, DIGITS, DIGITS):
        x, y = tuple(zip(e, digits)), tuple(zip(f, others))
        if not weight(x, y):
            continue
        for lifts in product((1, P), repeat=2):
            extra = tuple(excess(*x[h], *y[h], lifts[h]) for h in range(2))
            length_order = sum(min(a, b) for a, b in zip(e, f)) + sum(extra)
            assert extra == (0, max(0, length_order-sum(e)))
            if any(extra):
                assert e == f and extra[1] > 0
                positive += 1
            records[x, length_order].add(extra)
            passing += 1
    assert positive and all(len(values) == 1 for values in records.values())
    print("Passing local arms", passing, "with excess", positive,
          "pin and length-order records", len(records))


@cache
def recover_side(ey, ez, dy, dz, u):
    """Exact local computation. Vary a higher digit to avoid zero sites."""
    y = Q(P)**ey * dy
    for lift in (1, 2, 3):
        z = Q(P)**ez * (dz+lift*P**2)
        if z != y and z != u*y:
            break
    assert z != y and z != u*y
    x = (z-u*y)/(1-u)
    assert z-x == u*(y-x)
    assert split(y) == (ey, dy) and split(z) == (ez, dz)
    return split(x)


def two_targets():
    # In the split algebra the two components of u are reciprocal.
    rotations = [Q(i) for i in (2, 3, -1, 1+P, 1+P**2, P, P**2)]
    rotations += [Q(1, P), Q(1, P**2)]
    counts = Counter()
    successes = Counter()
    worst = defaultdict(Q)
    for ey, ez, u in product(ORDERS, ORDERS, rotations):
        a, b = suborders = tuple(j-k for j, k in zip(ey, ez))
        width = min(abs(a), abs(b)) if a*b < 0 else 0
        r = abs(split(u)[0])
        v = split(1-u)[0]
        if not r:
            assert v == split(1-1/u)[0] >= 0
        total = 0
        for dy, dz in product(DIGITS, repeat=2):
            y, z = tuple(zip(ey, dy)), tuple(zip(ez, dz))
            x = tuple(recover_side(ey[h], ez[h], dy[h], dz[h], q)
                      for h, q in enumerate((u, 1/u)))
            actual = weight(x, y)*weight(x, z)
            if actual:
                assert r <= width
            if r > width:
                continue
            if width:
                kind = "opposite"
                upper = DEN**2
            elif v:
                kind = "singular"
                exceptional = any(y[h] == z[h] for h in (0, 1))
                upper = DEN**2 if exceptional else (DEN-1)**2
                if not exceptional:
                    assert all(x[h][0] < min(ey[h], ez[h]) for h in (0, 1))
            elif 0 in suborders:
                h = suborders.index(0)
                kind = "first tie" if h == 0 else "second tie"
                upper = DEN**2 if dy[h] != dz[h] else 0
            else:
                kind = "strict"
                upper = DEN*(DEN-1)
            assert actual <= upper
            total += upper
            counts[kind] += 1
            successes[kind] += bool(actual)
        if r <= width:
            mean = Q(total, DEN**2 * len(DIGITS)**2)
            if width:
                assert mean == 1
            elif v:
                assert mean <= 1-Q(1, P)
            else:
                assert mean == Q(DEN-1, DEN)
            worst[kind] = max(mean, worst[kind])
    assert len(counts) == 5 and all(successes[k] for k in counts)
    for k in sorted(counts):
        print(" ", k, "probes", counts[k], "positive", successes[k],
              "largest conditional majorant mean", worst[k])


def large_prime_switch():
    # The argument off the supports uses just the first projection.
    # Work at a small prime to enumerate a model of this local implication.
    count = 0
    for u, y, z in product((Q(2), Q(3), Q(-1)), range(30), range(30)):
        if y == z or z == u*y:
            continue
        x = (z-u*y)/(1-u)
        assert split(u)[0] == split(1-u)[0] == 0
        if split(y-x)[0] <= 0:
            assert split(z-y)[0] == 0
            count += 1
    # If 1-u is not a unit an unknown negative pin order can cancel its
    # positive order. The test on z-y must be omitted here.
    u, y, z = Q(1+P**2), Q(1), Q(1+P)
    x = (z-u*y)/(1-u)
    assert split(x)[0] == split(y-x)[0] == -1
    assert split(z-y)[0] == 1 and split(1-u)[0] == 2
    print("Large-prime transfer probes", count,
          "singular exception orders", (split(y-x)[0], split(z-y)[0]))


if __name__ == "__main__":
    classes()
    tensor_test()
    prescriptions()
    rigid_excess()
    print("Two-target majorants at p =", P)
    two_targets()
    large_prime_switch()
    print("All finite checks passed.")
