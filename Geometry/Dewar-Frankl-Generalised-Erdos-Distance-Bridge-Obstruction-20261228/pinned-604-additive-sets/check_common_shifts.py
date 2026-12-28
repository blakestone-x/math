"""Exact diagnostics for common-shifts.md. Run with python3 -I."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm, prod


def value(poly, x, y):
    a, b, c, d, e, f = poly
    return a*x*x + b*x*y + c*y*y + d*x + e*y + f


def local_roots():
    forms = [(1, 0, -1, 0, 0, 0), (0, 1, 0, 1, -1, -1),
             (3, 2, 5, 1, -3, 2), (0, 4, 2, 1, 1, 0),
             (2, 6, -2, 0, 0, 3), (1, 0, -49, 0, 0, 0),
             (8, 12, 3, 2, 1, 5), (9, 18, 0, 5, -4, -1)]
    good = bad = 0
    for f in forms:
        assert gcd(*f) == 1
        a, b, c = f[:3]
        disc = b*b - 4*a*c
        assert disc
        for p in (2, 3, 5, 7, 11, 13):
            q, depth = p, 1
            while q <= 180:
                roots = sum(value(f, x, y) % q == 0 for x, y in product(range(q), repeat=2))
                if (2*disc) % p:
                    assert roots <= (depth+1)*q
                    good += 1
                else:
                    assert roots * p**((depth+1)//2) <= 2*q*q
                    bad += 1
                q *= p
                depth += 1
    print(f"Prime-power root counts: {good} good and {bad} bad cases")


def divisor_blocks():
    # M=2^16, C=1. Check the small-prime blocking step without
    # raising divisor counts to their fourth powers.
    m = 2**16
    least = list(range(m+1))
    for j in range(2, 257):
        if least[j] == j:
            for k in range(j*j, m+1, j):
                least[k] = min(least[k], j)

    def tau(factors):
        return prod(t+1 for t in Counter(factors).values())

    max_blocks = 0
    for number in range(1, m+1):
        t = number
        large, blocks = [], [[]]
        while t > 1:
            p = least[t]
            if p > 4:
                large.append(p)
            else:
                if prod(blocks[-1]) > 4:
                    blocks.append([])
                blocks[-1].append(p)
            t //= p
        assert len(large) <= 8 and len(blocks) <= 9
        assert all(prod(block) <= 16 and number % prod(block) == 0 for block in blocks)
        all_factors = large + sum(blocks, [])
        assert tau(all_factors) <= 2**8 * max(map(tau, blocks))**9
        max_blocks = max(max_blocks, len(blocks))
    print(f"Divisor blocks: all {m} integers, at most {max_blocks} blocks used")


def residue_average():
    # Each side has length M^1/2=256. Verify the short-divisor
    # majorant through the complete-residue averaging step.
    side = 256
    forms = [(1, 0, -1, 0, 0, 0), (0, 1, 0, 1, -1, -1),
             (1, 1, -1, 1, 2, -5)]
    checks = 0
    for f in forms:
        vals = [abs(value(f, x, y)) for x, y in product(range(-128, 128), repeat=2)]
        assert max(vals) <= side**2
        for d in range(1, 17):
            roots = sum(value(f, x, y) % d == 0 for x, y in product(range(d), repeat=2))
            hits = sum(v % d == 0 for v in vals)
            assert hits*d*d <= 4*roots*side*side
            if side % d == 0:
                assert hits*d*d == roots*side*side
            checks += 1
    print(f"Residue averaging on {side} by {side} boxes: {checks} bounds")


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def parallel_slices(q, side):
    # Squared lengths with offsets (3,4)/(2q) and (4,3)/(2q).
    # The orientation-reversing identity w=(v2,v1) must lie in r=0.
    linear = (3, 4, -4, -3)

    def quad(v):
        a, b, c, d = v
        return a*a + b*b - c*c - d*d

    def residue(x):
        return (x + q//2) % q - q//2

    candidates = [tuple(residue(j*x) for x in linear) for j in range(1, q)]
    assert len(set(candidates)) == q-1
    ell = min(candidates, key=lambda r: max(map(abs, r)))
    assert max(map(abs, ell))**4 <= 16*q**3 and ell[3]
    k = ell[3]

    def equation(w, t, r, u):
        # (v1,v2,w1,w2) times k after solving the affine slice.
        lifted = (k*t, k*u, k*w, q*r - dot(ell[:3], (t, u, w)))
        return 2*(q*quad(lifted) + k*dot(linear, lifted))

    f10, f01 = equation(1, 0, 0, 0), equation(0, 1, 0, 0)
    a = (f10 + equation(-1, 0, 0, 0))//2
    c = (f01 + equation(0, -1, 0, 0))//2
    b = (equation(1, 1, 0, 0)-f10-f01)//2
    det = a*c - b*b
    assert det and a < 0

    def residual(r, u):
        g = equation(0, 0, r, u)
        h = (equation(1, 0, r, u)-g-a)//2
        j = (equation(0, 1, r, u)-g-c)//2
        adj1, adj2 = c*h-b*j, a*j-b*h
        return det*(h*adj1 + j*adj2)-det*det*g, adj1, adj2

    rr = (residual(1, 0)[0]+residual(-1, 0)[0])//2-residual(0, 0)[0]
    uu = (residual(0, 1)[0]+residual(0, -1)[0])//2-residual(0, 0)[0]
    ru = residual(1, 1)[0]-residual(1, 0)[0]-residual(0, 1)[0]+residual(0, 0)[0]
    assert ru*ru != 4*rr*uu

    def pell(w, t, r, u):
        right, adj1, adj2 = residual(r, u)
        xx = a*(det*w+adj1) + b*(det*t+adj2)
        yy = det*t+adj2
        assert xx*xx + det*yy*yy - a*right == a*det**2*equation(w, t, r, u)
        return right

    for args in product(range(-2, 3), repeat=4):
        pell(*args)

    slices = Counter()
    nonzero = 0
    for t, u, w, y in product(range(side), repeat=4):
        v = (t, u, w, y)
        if q*quad(v)+dot(linear, v):
            continue
        num = dot(ell, v)
        assert num % q == 0
        r = num//q
        if (w, y) == (u, t):
            assert r == 0
        assert equation(w, t, r, u) == 0
        nonzero += pell(w, t, r, u) != 0
        slices[r] += 1
    assert slices[0] >= side**2
    print(f"q={q}: {sum(slices.values())} matches on {len(slices)} slice(s), "
          f"{nonzero} nonzero Pell levels")
    return len(slices), nonzero


# Arithmetic on pairs over Q(i), for an exact quotient example.
zero = (0, 0)
one = (1, 0)


def add(x, y):
    return (x[0]+y[0], x[1]+y[1])


def scale(k, x):
    return (k*x[0], k*x[1])


def sub(x, y):
    return add(x, scale(-1, y))


def mul(x, y):
    return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])


def norm(x):
    return dot(x, x)


def div(x, y):
    return scale(F(1, norm(y)), mul(x, (y[0], -y[1])))


def determinant(rows):
    if not rows:
        return one
    total = zero
    for j, val in enumerate(rows[0]):
        minor = [row[:j]+row[j+1:] for row in rows[1:]]
        total = add(total, scale((-1)**j, mul(val, determinant(minor))))
    return total


def shared_minor(size):
    # Five pieces. Anchor the first and write an initial difference
    # followed by three direct comparison rows with step offsets.
    points = [zero, scale(F(1, 7), (5*size, 3))]
    rows = [[(7, 0), zero, zero, zero]]
    rhs = [(5*size, 3)]
    for j, (num, den) in enumerate([((3, 4), 5), ((5, 12), 13), ((8, 15), 17)], 2):
        assert norm(num) == den**2
        u = scale(F(1, den), num)
        step = (j*size, -j*j)
        p = add(points[-2], mul(u, sub(points[-1], points[-2])))
        points.append(sub(p, step))
        row = [zero]*5
        row[j-2], row[j-1], row[j] = sub(num, (den, 0)), scale(-1, num), (den, 0)
        rows.append(row[1:])
        rhs.append(scale(-den, step))
    # A nonreal determinant exercises the conjugation step.
    rows[0] = [mul((1, 1), t) for t in rows[0]]
    rhs[0] = mul((1, 1), rhs[0])
    det = determinant(rows)
    q = norm(det)
    assert det[1]
    for j in range(4):
        replaced = [row[:j]+[k]+row[j+1:] for row, k in zip(rows, rhs)]
        assert div(determinant(replaced), det) == points[j+1]
    denoms = set()
    for p, r in product(points, repeat=2):
        diff = sub(p, r)
        denom = lcm(*(a.denominator for a in diff))
        assert q % denom == 0
        denoms.add(denom)
    assert len(denoms) > 1
    print(f"Constant scale {size}: {len(denoms)} difference denominators, common norm {q}")
    return q


if __name__ == "__main__":
    local_roots()
    divisor_blocks()
    residue_average()
    counts = [parallel_slices(q, 14) for q in (5, 7, 11, 13, 17, 25, 53)]
    assert max(t for t, _ in counts) > 1 and sum(d for _, d in counts) > 0
    assert shared_minor(1) == shared_minor(10**12)
