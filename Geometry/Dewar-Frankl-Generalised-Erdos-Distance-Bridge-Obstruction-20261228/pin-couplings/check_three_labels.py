"""Exact checks of the three-label inequalities. Python 3.10+, no packages."""

from collections import Counter
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def pieces(a, b, c, d, r):
    # Homogenize the two-label score differences by the power weight r.
    # For each term keep all candidate linear forms before taking minima.
    return ((r, c-a, 2*r+d-b), (r, b-d, 2*r+a-c),
            (r, b, r+a), (r, c, r+d),
            (0, -a, -b), (0, a, b), (0, -c, -d), (0, c, d))


def twice_lhs(args):
    x, xx, y, z, ey, vy, ez, vz = pieces(*args)
    return (min(x)+min(xx)+2*(min(y)+min(z))
            + max(ey)-max(vy)+max(ez)-max(vz))


def profile_type(a, b, c, d):
    if not any((a, b, c, d)):
        return "zero"
    if (a, b) == (c, d):
        return "x"
    if (c, d) == (0, 0):
        return "y"
    if (a, b) == (0, 0):
        return "z"
    return "three"


def predicted(kind, a, b, c, d, r):
    if kind == "zero":
        return True
    if kind == "x":
        return a == b == c == d == r
    if kind == "y":
        return 0 <= -a <= r and 0 <= b <= r and b-a >= r
    if kind == "z":
        return 0 <= -d <= r and 0 <= c <= r and c-d >= r
    return a == d and b == c == r+a and -r <= a <= 0


def verify_local(args, counts):
    a, b, c, d, r = args
    kind = profile_type(a, b, c, d)
    count = len({(0, 0), (a, b), (c, d)})-1
    slack = 2*count*r-twice_lhs(args)
    assert slack >= 0, args
    if r:
        assert (not slack) == predicted(kind, *args), args
    else:
        assert slack > 0, args  # no nonzero zero-slack directions at infinity
    counts[kind, bool(slack)] += 1


def primitive(v):
    g = gcd(*v)
    if not g:
        return tuple(v)
    if next(x for x in v if x) < 0:
        g = -g
    return tuple(x//g for x in v)


def det(rows):
    if len(rows) == 1:
        return rows[0][0]
    return sum((-1)**i*c*det(tuple(row[:i]+row[i+1:] for row in rows[1:]))
               for i, c in enumerate(rows[0]) if c)


def local_cones():
    # Cones in a,b,c,d,r have linear LHS when all within-term
    # comparisons are fixed. Include the axes and profile coincidences,
    # so cones are pointed and each one-label exception is a union
    # of faces. Every extreme ray has four independent active planes.
    basis = [tuple(int(i == j) for i in range(5)) for j in range(5)]
    planes = set(basis)
    for group in zip(*(pieces(*v) for v in basis)):
        for x, y in combinations(zip(*group), 2):
            planes.add(primitive([u-v for u, v in zip(x, y)]))
    planes.update(((1, 0, -1, 0, 0), (0, 1, 0, -1, 0)))
    assert (0,)*5 not in planes
    rays = set()
    for rows in combinations(sorted(planes), 4):
        z = primitive([(-1)**i*det(tuple(row[:i]+row[i+1:] for row in rows))
                       for i in range(5)])
        if not any(z):
            continue
        assert all(sum(x*y for x, y in zip(row, z)) == 0 for row in rows)
        for sign in (-1, 1):
            if sign*z[-1] >= 0:
                rays.add(tuple(sign*x for x in z))
    counts = Counter()
    for z in sorted(rays):
        verify_local(z, counts)
    # On a cone with three labels use the bound for three even on
    # smaller faces, and similarly for the one-label exceptions.
    # At r>0 a ray on a smaller stratum has strict slack for the
    # larger bound. Thus equality requires a sum of equality rays
    # in the same stratum. Each predicted equality locus is convex.
    # Conversely the vertices in each locus share active linear
    # forms, proving equality throughout their convex hull.
    loci = dict(x=[(1, 1, 1, 1)], y=[(-1, 0, 0, 0), (0, 1, 0, 0), (-1, 1, 0, 0)],
                z=[(0, 0, 0, -1), (0, 0, 1, 0), (0, 0, 1, -1)],
                three=[(0, 1, 1, 0), (-1, 0, 0, -1)])
    for kind, vertices in loci.items():
        for v in vertices:
            assert (*v, 1) in rays and predicted(kind, *v, 1)
        for i, group in enumerate(zip(*(pieces(*v, 1) for v in vertices))):
            operation = min if i < 4 else max
            assert any(all(t[j] == operation(t) for t in group) for j in range(3))
    print("homogeneous planes", len(planes), "rays", len(rays),
          "at infinity", sum(not t[-1] for t in rays))
    print("nonzero equality rays", [(k, counts[k, False]) for k in sorted(loci)])


def local_grid():
    counts = Counter()
    for r in (1, 2, 3, 5):
        for point in product(range(-2*r, 2*r+1), repeat=4):
            if any(point):
                verify_local((*point, r), counts)
    print("rational grid tests", sum(counts.values()), "equalities",
          sum(n for (_, strict), n in counts.items() if not strict))


def averaging_case(u, xi, masses, v, gain, gap, exceptional):
    # Scores and gaps are in quarter units, probabilities are counts
    # divided by N. The total LHS is multiplied by 2*N^2.
    n = sum(masses)
    q = masses[exceptional] if exceptional >= 0 else 0
    h = n-q
    v0 = v[exceptional] if exceptional >= 0 else 0
    a = sum(m*t for m, t in zip(masses, v))-q*v0
    b = (sum(m*g for m, g in zip(masses, gain[exceptional])) if q else 0)
    assert b <= min(a, h*v0)
    listed = 0
    for i, j in combinations(range(len(masses)), 2):
        if exceptional in (i, j):
            continue
        w = 4*gain[i][j]-3*gap[i][j]
        assert w <= min(v[i], v[j])
        if q:
            li = v[i]+v0-2*gain[i][exceptional]
            lj = v[j]+v0-2*gain[j][exceptional]
            assert li >= abs(xi[i]+xi[exceptional])
            assert lj >= abs(xi[j]+xi[exceptional])
            assert w <= gap[i][j] <= li+lj
        listed += 2*w*masses[i]*masses[j]
    assert listed <= h*a
    if q:
        assert listed <= 2*h*(a+h*v0-2*b)
    slack = 2*n*(a+q*v0)-8*q*b-listed
    assert slack >= 0, (u, xi, masses, exceptional)
    # Use the first listed-pair bound with weight min(1,q*N/h^2),
    # where q,h here are counts. Compare polynomials without rounding.
    if q*n <= h*h:
        assert 2*h*slack >= 2*a*(7*q*q-5*q*n+n*n)
        assert 28*(7*q*q-5*q*n+n*n) == (14*q-5*n)**2+3*n*n
    elif 5*q < 2*n:
        assert slack >= 2*((2*n-5*q)*a+(n*q-h*h)*v0)
    else:
        assert slack >= 2*(2*q-n)**2*v0
    expected = (len(xi) == 2 and q > 0 and v[0] == v[1] == gain[0][1]
                and (v[0] == 0 or 2*q == n))
    assert (not slack) == expected, (u, xi, masses, exceptional)
    return bool(slack), bool(a+q*v0)


def averaging():
    counts = Counter()
    for k in range(2, 7):
        for positions in combinations(range(6), k):
            for offset in (-12, -10, -8, -6, -4, -2, 0):
                xi = tuple(offset+4*i for i in positions)
                gap = [[abs(x-y) for x in xi] for y in xi]
                for u in (-12, -8, -6, -4, -2, 0, 2, 4, 9):
                    v = [max(0, u+x, u-x) for x in xi]
                    gain = [[min(abs(x-y), u+max(x, y), u-min(x, y)) if x != y else 0
                             for x in xi] for y in xi]
                    weights = [(1,)*k, tuple(range(1, k+1)), tuple(range(k, 0, -1)),
                               tuple(7 if i == 0 else 1 for i in range(k)),
                               tuple(5 if i == k-1 else 2 for i in range(k))]
                    for masses in weights:
                        for j in range(-1, k):
                            strict, positive = averaging_case(u, xi, masses, v, gain, gap, j)
                            counts[k, strict, positive] += 1
    total = sum(counts.values())
    print("pin averages", total, "with at least three states",
          sum(n for (k, _, _), n in counts.items() if k >= 3))
    print("two-state equalities, positive and zero",
          counts[2, False, True], counts[2, False, False])
    assert counts[2, False, True] and counts[2, False, False]


if __name__ == "__main__":
    local_cones()
    local_grid()
    averaging()
