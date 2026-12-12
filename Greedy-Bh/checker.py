"""Replay the proof for the fifth positive greedy B_h term, using Python 3.10+.

Rows are integer affine forms in (i, j, k, n), with the constant last.
A row f stands for f <= 0.  No numerical LP solver or external data are used.
"""
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import gcd


def check(condition, info):
    if not condition:
        raise ArithmeticError(info)


def add(*forms):
    return tuple(map(sum, zip(*forms, strict=True)))


def scale(c, row):
    return tuple(c * x for x in row)


def minus(row):
    return scale(-1, row)


def sub(left, right):
    return add(left, minus(right))


def constant(c):
    return (0, 0, 0, 0, c)


def violation(row):
    # Integer negation of f <= 0 is 1 - f <= 0.
    return sub(constant(1), row)


def tighten(row):
    # If g divides every coefficient except the constant, round that
    # constant UP after division. This preserves the integer solutions.
    g = gcd(*row[:-1]) or 1
    return tuple(a // g for a in row[:-1]) + (-((-row[-1]) // g),)


def merge(rows):
    # For equal normals retain the strongest inequality.
    strongest = {}
    for row in rows:
        normal = row[:-1]
        if not any(normal):
            if row[-1] > 0:
                return None  # An explicit contradiction.
        elif normal not in strongest or row[-1] > strongest[normal]:
            strongest[normal] = row[-1]
    return tuple(sorted(normal + (c,) for normal, c in strongest.items()))


@lru_cache(None)
def survives(rows):
    """False certifies impossibility. True makes no claim about feasibility."""
    if rows is None:
        return False
    if not rows:
        return True

    def cost(idx):
        return sum(row[idx] > 0 for row in rows) * sum(row[idx] < 0 for row in rows)

    idx = min(range(len(rows[0]) - 1), key=cost)

    def omit(row):
        return row[:idx] + row[idx + 1:]

    projected = [omit(row) for row in rows if row[idx] == 0]
    positive = [row for row in rows if row[idx] > 0]
    negative = [row for row in rows if row[idx] < 0]
    for p, q in product(positive, negative):
        # Both multipliers are positive. The selected variable cancels.
        new = add(scale(-q[idx], p), scale(p[idx], q))
        check(new[idx] == 0, "projection failure")
        projected.append(tighten(omit(new)))
    return survives(merge(projected))


def subtract(cell, region):
    """Keep a cover of all integer points of cell outside region."""
    if not survives(merge(cell + region)):
        yield cell
        return
    for row in region:
        outside = cell + [violation(row)]
        if survives(merge(outside)):
            yield outside
            cell = cell + [row]
        # Otherwise every integer point remaining already satisfies row.
    # The remaining intersection is in the region.


i = (1, 0, 0, 0, 0)
j = (0, 1, 0, 0, 0)
k = (0, 0, 1, 0, 0)
n = (0, 0, 0, 1, 0)
at_least_one = sub(constant(1), n)


def parameters(r):
    h = add(scale(6, n), constant(r))
    b = add(h, constant(1))
    t = add(scale(3, n), constant((r + 1) // 2))
    z = minus(t) if r % 2 else add(t, constant(1))
    L = add(scale(4, n), constant([0, 0, 1, 2, 3, 3][r]))
    K = add(n, constant([0, 1, 1, 0, 0, 1][r]))
    J = add(n, constant(int(r >= 3)))
    I = add(scale(5 if r % 2 else 1, n), constant([1, 2, 1, 3, 2, 5][r]))
    return h, b, t, z, L, K, J, I


def domains(r):
    h, b, t, z, L, K, J, I = parameters(r)
    base = [at_least_one, minus(i), sub(i, h), minus(j), sub(j, h),
            minus(k), sub(k, t)]
    yield base, add(L, constant(-1))
    # l = L and (k, j, i) lexicographically smaller than (K, J, I).
    for x, X in ((k, K), (j, J), (i, I)):
        yield base + [violation(sub(X, x))], L
        base += [sub(x, X), sub(X, x)]


def carries(r):
    for d in (0, -1):
        for a in (0, -1):
            yield a, d, 0
    e = r % 2
    yield -e, 0, -1
    yield -e - 1, 0, -1
    yield -e, -1, -1
    for d in (0, 1):
        for a in (0, 1):
            yield a - 2 * e, d, -2


def region(r, ell, a, d, c, digits=(i, j, k)):
    h, b, t, z, *_ = parameters(r)
    x, y, w = digits
    D = (add(x, scale(a, b), constant(d), scale(c, z)),
         add(y, constant(-a), scale(d, h), scale(c, t)),
         add(w, constant(-d), scale(c, t)))
    D4 = sub(ell, constant(c))
    rows = [minus(D4), sub(D4, h)]
    for mask in product((0, 1), repeat=3):
        if any(mask):
            S = add(*(v for v, use in zip(D, mask) if use))
            rows.append(sub(add(S, D4), h))
            rows.append(sub(add(minus(S), constant(1)), h))
    return rows


def verify_residue(r):
    h, b, t, z, L, K, J, I = parameters(r)
    peak = []
    for index, (cell, ell) in enumerate(domains(r)):
        cells = [cell]
        peak.append(1)
        for a, d, c in carries(r):
            poly = region(r, ell, a, d, c)
            cells = [child for old in cells for child in subtract(old, poly)]
            peak[-1] = max(peak[-1], len(cells))
        check(not cells, ("uncovered region", r, index, cells[:1]))

    excluded = 0
    for a, d, c in product(range(-3, 4), range(-3, 4), range(-2, 3)):
        rows = region(r, L, a, d, c, (I, J, K))
        check(not survives(merge([at_least_one] + rows)), ("target", r, a, d, c))
        excluded += 1
    print(f"r={r}  peak cell counts {peak}  all covered  target exclusions {excluded}")


def formula(h):
    if h == 4:
        return 153
    coeff = ((5, 8, 7, 6), (5, 7, 7, 9), (4, 10, 6, 4),
             (7, 5, 9, 3), (6, 6, 8, 8), (6, 6, 8, 6))
    a, b, c, d = coeff[h % 6]
    val = 2*h**4 + a*h**3 + b*h**2 + c*h + d
    check(val % 6 == 0, ("nonintegral", h))
    return val // 6


def check_polynomials():
    # Both sides are polynomials of degree <= 4 on each residue class.
    for r in range(6):
        for q in range(1, 6):
            h, b, t, z, L, K, J, I = (row[3]*q + row[4] for row in parameters(r))
            u = h*b + 1
            v = t*u + t*b + z
            known = (h + 1)**3 if h % 2 else (h + 1)*(h*h + h + 2)
            check(2*v == known, ("fourth term", h))
            check(L*v + K*u + J*b + I == formula(h), ("fifth term", h))
    print("Checked 6 polynomial identities for each of terms 4 and 5.")


def direct(h):
    terms = [0]
    while len(terms) < 6:
        x = terms[-1] + 1
        while True:
            sums = set()
            for selection in combinations_with_replacement(terms + [x], h):
                s = sum(selection)
                if s in sums:
                    break
                sums.add(s)
            else:
                terms.append(x)
                break
            x += 1
    return terms


if __name__ == "__main__":
    check_polynomials()
    for h in range(1, 6):
        terms = direct(h)
        check(terms[-1] == formula(h), ("direct enumeration", h))
        print(f"h={h}  greedy prefix {terms}")
    for residue in range(6):
        verify_residue(residue)
    print("All checks passed.")
