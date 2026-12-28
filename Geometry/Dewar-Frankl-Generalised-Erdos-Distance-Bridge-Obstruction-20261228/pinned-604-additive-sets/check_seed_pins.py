"""Finite checks for seed-pins.md. Uses exact integer and finite-field arithmetic."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise SystemExit("Enable assertions to run this diagnostic.")


def square(v):
    a, b = v
    return a*a+b*b


def line(v, w):
    """Homogeneous coefficients of the bisector of (a/d,b/d),(e/g,f/g)."""
    a, b, d = v
    e, f, g = w
    return (2*d*g*(a*g-e*d), 2*d*g*(b*g-f*d),
            square((a, b))*g*g-square((e, f))*d*d)


def intersection(u, v):
    a, b, c = u
    e, f, g = v
    det = a*f-b*e
    if det == 0:
        return None
    return c*f-b*g, a*g-c*e, det


def key(row):
    a, b, c = row
    d = gcd(a, b, c)
    if a < 0 or (a == 0 and b < 0):
        d = -d
    return a//d, b//d, c//d


def distance(x, y):
    return square((x[0]-y[0], x[1]-y[1]))


def circles(points):
    out = {}
    for x in points:
        table = defaultdict(list)
        for y in points:
            if x != y:
                table[distance(x, y)].append(y)
        out[x] = list(table.values())
    return out


def growth_check(points, groups, old, k):
    """Exact two-set split of the candidates at each qualifying pin."""
    n = len(points)
    stats = Counter()
    sizes = []
    for x in points:
        if x in old:
            continue
        old_axes = {key(line((*y, 1), (*z, 1))) for g in groups[x]
                    for y, z in combinations([v for v in g if v in old], 2)}
        if len(old_axes) >= 2:
            stats["available"] += 1
            continue
        choices = defaultdict(list)
        nrich = 0
        arms = 0
        for g in groups[x]:
            present = [v for v in g if v in old]
            assert len(present) <= 2
            if not present or len(g) < k:
                continue
            nrich += 1
            arms += len(present)
            y = present[0]
            for z in [v for v in g if v not in old][:k-2]:
                axis = key(line((*y, 1), (*z, 1)))
                choices[axis].append(z)
        if 2*arms < len(old):
            continue
        stats["rich and unavailable"] += 1
        assert 4*nrich >= len(old)
        total = sum(map(len, choices.values()))
        assert max(map(len, choices.values())) <= nrich
        assert total == nrich*(k-2)
        left, right = [], []
        for axis, targets in choices.items():
            a, b, c = axis
            assert a*x[0]+b*x[1] == c
            part = left if 3*len(left) < total else right
            part.extend((axis, v) for v in targets)
        assert len({v for _, v in left+right}) == total
        assert 3*min(len(left), len(right)) >= total
        for (u, _), (v, _) in product(left, right):
            a, b, d = intersection(u, v)
            assert (a, b) == (x[0]*d, x[1]*d)
            stats["certificates"] += 1
        sizes.append((len(left), len(right)))
    assert sizes
    expectation = sum((1-Fraction(n-a, n)**2)*(1-Fraction(n-b, n)**2)
                      for a, b in sizes)
    print("two batches", "old sites", len(old), dict(stats),
          "exact expected hits at batch size 2", expectation)


def recover(points, groups, initial, batches):
    """Use one old and one fresh site per pair in each batch round."""
    known = {x: (*x, 1) for x in initial}
    history = [len(known)]
    input_sites = set(initial)
    for batch in batches:
        fresh = set(batch)-set(known)
        input_sites.update(fresh)
        added = {x: (*x, 1) for x in fresh}
        for x in points:
            if x in known or x in fresh:
                continue
            rows = {}
            for g in groups[x]:
                for y in g:
                    if y not in known:
                        continue
                    for z in g:
                        if z in fresh:
                            row = line(known[y], (*z, 1))
                            rows[key(row)] = row
            if len(rows) >= 2:
                added[x] = intersection(*list(rows.values())[:2])
        known.update(added)
        history.append(len(known))
    # Any two distinct witnessed bisectors can now be used.
    for _ in range(2):
        added = {}
        for x in points:
            if x in known:
                continue
            rows = {}
            for g in groups[x]:
                for y, z in combinations((v for v in g if v in known), 2):
                    row = line(known[y], known[z])
                    rows[key(row)] = row
            if len(rows) >= 2:
                added[x] = intersection(*list(rows.values())[:2])
        known.update(added)
        history.append(len(known))
    for (a, b), (u, v, d) in known.items():
        assert d and (u, v) == (a*d, b*d)
    assert len(known) == len(points)
    print("grid", len(points), "input sites", len(input_sites),
          "known by round", history)


def grid_check():
    points = list(product(range(-7, 8), repeat=2))
    groups = circles(points)
    old = [(-1, 0), (1, 0), (0, -1), (0, 1)]
    growth_check(points, groups, old, 8)
    recover(points, groups, old, [
        [(0, 2), (-2, -1), (1, 2), (3, 0)],
        [(-5, 2), (2, -6), (-3, 4)],
    ])
    # All four infinitesimal similarities lie in the kernel. Rank modulo a
    # prime gives a lower bound on the real rank of the integral matrix.
    test = list(product(range(5), repeat=2))
    index = {x: 2*i for i, x in enumerate(test)}
    p = 1009
    pivots = {}
    for x, table in circles(test).items():
        for g in table:
            y = g[0]
            for z in g[1:]:
                row = [0]*(2*len(test))
                for j in (0, 1):
                    row[index[x]+j] = z[j]-y[j]
                    row[index[y]+j] = y[j]-x[j]
                    row[index[z]+j] = x[j]-z[j]
                for i in range(len(row)):
                    if not row[i] % p:
                        continue
                    if i not in pivots:
                        pivots[i] = [v*pow(row[i], -1, p) % p for v in row]
                        break
                    row = [(a-row[i]*b) % p for a, b in zip(row, pivots[i])]
    assert len(pivots) == 2*len(test)-4
    print("linearized pins", len(test), "exact nullity", 2*len(test)-len(pivots))


def matrix(w, form, p):
    """Multiplication by l after (7), w = 1/epsilon. D=3 gives 7^2 terms."""
    # For F = X^2 - 2 and the compactness bracket active, the polynomial
    # part is (X^2-2)^2 + (T + T X^2 - 1)^2. Each rule replaces degree 7
    # by terms of degree <= 5 and w-degree <= 2.
    c = pow(8, -1, p)
    terms = [
        [(3, 0, -4*w*w), (1, 0, 8*w*w), (1, 2, -4*w*w),
         (3, 2, -4*w*w), (1, 1, 4*w*w)],
        [(0, 1, -2*w*w), (2, 1, -4*w*w), (4, 1, -2*w*w),
         (0, 0, w+2*w*w), (2, 0, 2*w*w)],
    ]

    @lru_cache(None)
    def reduce_term(a, b):
        v = [0]*49
        if a < 7 and b < 7:
            v[7*a+b] = 1
            return v
        active = 0 if a >= 7 else 1
        a -= 7*(active == 0)
        b -= 7*(active == 1)
        for i, j, coeff in terms[active]:
            child = reduce_term(a+i, b+j)
            for k in range(49):
                v[k] += coeff*child[k]
        return [(c*x) % p for x in v]

    return [[(form[0]*u+form[1]*v) % p
             for u, v in zip(reduce_term(a+1, b), reduce_term(a, b+1))]
            for a, b in product(range(7), repeat=2)]


def characteristic(A, p):
    """Coefficients in ascending order, using upper Hessenberg similarity."""
    n = len(A)
    H = [row[:] for row in A]
    for j in range(1, n-1):
        pivot = next((i for i in range(j, n) if H[i][j-1]), None)
        if pivot is None:
            continue
        H[pivot], H[j] = H[j], H[pivot]
        for row in H:
            row[pivot], row[j] = row[j], row[pivot]
        inverse = pow(H[j][j-1], -1, p)
        for i in range(j+1, n):
            if H[i][j-1]:
                factor = H[i][j-1]*inverse % p
                H[i] = [(a-factor*b) % p for a, b in zip(H[i], H[j])]
                for row in H:
                    row[j] = (row[j]+factor*row[i]) % p
    f = [[1]]
    for j in range(n):
        poly = [0]+f[j]
        scale = 1
        for i in reversed(range(j+1)):
            if i < j:
                scale = (scale*H[i+1][i]) % p
            for k, coeff in enumerate(f[i]):
                poly[k] -= scale * H[i][j] * coeff
        f.append([x % p for x in poly])
    return f[-1]


def evaluate(poly, t, p):
    out = 0
    for c in reversed(poly):
        out = (out*t+c) % p
    return out


def reduction_check(p):
    # Compactness is active for small epsilon in this example, since
    # otherwise the T derivative is -epsilon+8 epsilon^2 T^7 < 0.
    # The limiting equality gives X^2=2 and T=1/3.
    roots = [x for x in range(p) if x*x % p == 2]
    assert len(roots) == 2
    for form in [(1, 0), (0, 1), (1, 2)]:
        # Each entry from a monomial of degree a onto one of degree b
        # has w-degree <= a+1-b. Thus det(tI-M) has total degree <=49
        # in w,t by summing over a permutation. Evaluate at 50 w values.
        data = [characteristic(matrix(w, form, p), p) for w in range(50)]
        assert data[0] == [0]*49+[1]
        # Take differences through the last nonzero order. This gives
        # the top w coefficient times the factorial of its degree.
        degree = 0
        while len(data) > 1:
            lower = [[(x-y) % p for x, y in zip(u, v)]
                     for u, v in zip(data[1:], data)]
            if not any(map(any, lower)):
                break
            degree += 1
            data = lower
        leading = data[0]
        tdegree = max(i for i, a in enumerate(leading) if a)
        assert degree+tdegree <= 49
        expected = {(form[0]*x+form[1]*pow(3, -1, p)) % p for x in roots}
        assert all(evaluate(leading, t, p) == 0 for t in expected)
        print("prime", p, "form", form, "top w degree", degree,
              "remaining t degree", tdegree, "verified roots", sorted(expected))


if __name__ == "__main__":
    grid_check()
    reduction_check(1009)
    reduction_check(1033)
