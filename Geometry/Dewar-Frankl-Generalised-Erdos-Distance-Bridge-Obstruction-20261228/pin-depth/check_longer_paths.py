"""Finite checks for longer-paths.md. Python 3.10 or later, assertions enabled."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import e, log, prod, sqrt

if not __debug__:
    raise RuntimeError("Enable assertions")

GRAPHS = (
    ("two-edge path", 1, ((0, 1),)),
    ("three-edge path", 2, ((0, 1), (1, 2))),
    ("two inner leaves", 2, ((1, 0), (0, 2))),
    ("four-edge path", 3, ((1, 0), (1, 2), (3, 2))),
    ("three inner leaves", 3, ((0, 1), (2, 0), (0, 3))),
    ("triangle with pendant", 3, ((2, 3),)),
)
ZERO = (0, 0)


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def incident(edges, eta, p, t):
    out = [[0, 0] for _ in range(t + 1)]
    for (tail, head), vec in zip(edges, eta):
        for j in (0, 1):
            out[head][j] = (out[head][j] + vec[j]) % p
            out[tail][j] = (out[tail][j] - vec[j]) % p
    return [tuple(v) for v in out]


def axis(p, root):
    return [(a, a * root % p) for a in range(p)]


def fourier():
    """Evaluate (15) in Z[x]/(1+x+...+x^(p-1)) with packed integers.

    For a fixed primitive fifth root x, evaluating a polynomial at base B
    modulo 1+B+...+B^(p-1) respects all ring operations. The coefficient
    bound checked below prevents a false zero. After folding x^p=1 and
    reducing the degree p-1 term, every coefficient has size below B/2.
    A nonzero balanced expansion of degree at most p-2 then has absolute
    value strictly between 0 and 1+B+...+B^(p-1).
    """
    p, root = 5, 2
    base = 2 ** 64
    modulus = sum(base ** j for j in range(p))
    phase = [base ** j for j in range(p)]
    points = [(x, y) for x, y in product(range(-3, 4), repeat=2)
              if x*x + y*y in (5, 10) and x + y != 2]
    chords = [(y, yp) for y in points for yp in points
              if y != yp and dot(y, y) == dot(yp, yp)]
    field = list(product(range(p), repeat=2))
    c = Counter(axis(p, root) + axis(p, -root))
    d = {v: -1 for v in axis(p, root)}
    d[ZERO] = p - 1
    point = {u: sum(phase[dot(u, z) % p] for z in points) for u in field}
    chord = {(u, h): sum(phase[(dot(u, sub(yp, y)) - dot(h, y)) % p]
                         for y, yp in chords) for u in field for h in field}

    def hit(v):
        return (v[0] + root * v[1]) % p == 0

    def major(v):
        return hit(v) + ((v[0] - root * v[1]) % p == 0)

    print("Exact character expansion. Sites", len(points), "chords", len(chords))
    for name, t, edges in GRAPHS:
        direct = 0
        k = len(edges)
        for yz in product(points, repeat=t + 1):
            if any(hit(sub(yz[j], yz[i])) for i, j in edges):
                continue
            for yp in points:
                y = yz[0]
                if yp != y and dot(yp, yp) == dot(y, y):
                    direct += prod(major(sub(z, sub(y, yp))) for z in yz[1:])
        expanded = 0
        for eta in product(d, repeat=k):
            inc = incident(edges, eta, p, t)
            h = tuple(-x % p for x in inc[0])
            ds = prod(d[v] for v in eta)
            for xi in product(c, repeat=t):
                sx = sy = 0
                value = ds
                for j, (x, y) in enumerate(xi, start=1):
                    sx, sy = sx + x, sy + y
                    theta = (x + inc[j][0]) % p, (y + inc[j][1]) % p
                    value *= c[(x, y)] * point[theta]
                expanded += value * chord[((sx % p, sy % p), h)]
        bound = (len(points) ** (t+2) * (2*p) ** t * (2*p-2) ** k
                 + direct * p ** (t+k))
        assert 4 * bound < base
        assert (expanded - direct * p ** (t+k)) % modulus == 0
        print(name, direct)


def local_ranks():
    tested = 0
    survivors = 0
    for p, root in ((5, 2), (13, 5)):
        assert (root ** 2 + 1) % p == 0
        lines = {v: sign for sign in (1, -1) for v in axis(p, root * sign)}
        lines[ZERO] = 0
        for _, t, edges in GRAPHS:
            # Zero output at every point determines each xi from the eta.
            candidates = []
            for eta in product(lines, repeat=len(edges)):
                if not any(v != ZERO for v in eta):
                    continue
                inc = incident(edges, eta, p, t)
                xi = tuple((-x % p, -y % p) for x, y in inc[1:])
                if not all(v in lines for v in xi):
                    continue
                pattern = tuple(lines[v] for v in xi + eta)
                h = tuple(-x % p for x in inc[0])
                total = tuple(sum(v[j] for v in xi) % p for j in (0, 1))
                candidates.append((pattern, total, h))
            for k, ell in product(range(1, 4), range(-2, 3)):
                if (k*k + ell*ell) % p == 0:
                    continue
                for mode in ("short", "long"):
                    tally = Counter()
                    for pattern, (x, y), (a, b) in candidates:
                        if mode == "short":
                            out = ((2*x+a)*k + (2*y+b)*ell, a*ell - b*k)
                        else:
                            out = (2*k*x + k*a - ell*b, 2*k*y + k*b + ell*a)
                        if all(z % p == 0 for z in out):
                            tally[pattern] += 1
                    for pattern, count in tally.items():
                        q = sum(value != 0 for value in pattern)
                        assert q >= 2 and count <= p ** (q-2)
                    tested += 1
                    survivors += sum(tally.values())
    assert survivors > 0  # Cancellations at every output really occur.
    print("Local zero-output tests", tested, "nontrivial solutions", survivors)


def weighted_norms():
    for _, t, edges in GRAPHS:
        graph = tuple((0, j) for j in range(1, t+1)) + edges
        inc = [tuple(i for i, edge in enumerate(graph) if j in edge)
               for j in range(t+1)]

        def norm_weight(bits):
            return Fraction(1, 5 ** sum(bits))

        for constant in (True, False):
            def value(j, bits):
                return 1 if constant else 1 + (sum((i+2)*b for i, b in enumerate(bits)) + j) % 7

            lhs = sum(norm_weight(bits) * prod(value(j, tuple(bits[i] for i in indices))
                                               for j, indices in enumerate(inc))
                      for bits in product(range(2), repeat=len(graph)))
            rhs_squared = prod(sum(norm_weight(bits) * value(j, bits) ** 2
                                   for bits in product(range(2), repeat=len(indices)))
                               for j, indices in enumerate(inc))
            assert lhs ** 2 <= rhs_squared
            if constant:
                assert lhs ** 2 == rhs_squared
    print("Weighted product inequalities", 2 * len(GRAPHS))


def rate(x):
    return 1 - x + x * log(x)


def maximum(cap, branches, upper):
    h = log(2)
    best = 0
    for mask in product(range(2), repeat=len(branches)):
        b = sum(mask)
        total = sum(flag * t for flag, (t, _) in zip(mask, branches))
        bridges = sum((1 if upper else flag) * k for flag, (_, k) in zip(mask, branches))
        y = cap if total == 0 else min(cap, 2 ** (b / total))
        best = max(best, bridges / 2 + b * h * y - total * rate(y))
    return best


def optimization():
    print("Path length, critical T/W and plateau (floating point)")
    for t in range(1, 7):
        y = 2 ** (1/t)
        plateau = t * (y - 0.5)
        for cap in (1.0, 1.1, 1.5, 2.5, e):
            z = min(cap, y)
            exact = t/2 + log(2) * z - t * rate(z)
            for upper in (False, True):
                assert abs(maximum(cap, [(t, t)], upper) - exact) < 1e-10
        print(t + 1, f"{rate(y):.8f}", f"{plateau:.8f}")
    assert abs(maximum(e, [(2, 2)], False) - (2*sqrt(2)-1)) < 1e-10
    mixed = [(0, 0), (10, 10)]
    lo = maximum(e, mixed, False)
    hi = maximum(e, mixed, True)
    assert abs(lo - (5 + 10 * (2 ** 0.2 - 1))) < 1e-10
    assert abs(hi - (5 + log(2) * e)) < 1e-10
    assert hi > lo
    print("Mixed lower and upper", f"{lo:.8f}", f"{hi:.8f}")


if __name__ == "__main__":
    fourier()
    local_ranks()
    weighted_norms()
    optimization()
    print("All finite checks passed.")
