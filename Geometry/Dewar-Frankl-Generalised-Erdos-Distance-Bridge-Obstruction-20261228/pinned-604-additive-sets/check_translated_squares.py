"""Small exact checks for translated-squares.md. Python 3.10+, no packages."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt, lcm

if not __debug__:
    raise RuntimeError("Use assertions")


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def mul(x, y):
    a, b = x
    c, d = y
    return a*c-b*d, a*d+b*c


def bar(x):
    return x[0], -x[1]


def norm(x):
    return x[0]**2+x[1]**2


def scale(x, a):
    return x[0]*a, x[1]*a


def div(x, y):
    return scale(mul(x, bar(y)), F(1, norm(y)))


def den(x):
    return lcm(x[0].denominator, x[1].denominator)


def height(x):
    q = den(x)
    return max(q, *(abs(t*q) for t in x))


def mod(x, n):
    return x[0] % n, x[1] % n


def divides(d, w):
    return mod(mul(w, bar(d)), norm(d)) == (0, 0)


def rotations(bound):
    # All primitive triples of integer coordinates and common
    # denominator, with all four signs, including the axial rotations.
    for q in range(1, bound+1):
        for a in range(-q, q+1):
            b = isqrt(q*q-a*a)
            if a*a+b*b == q*q and gcd(a, b, q) == 1:
                for t in sorted({b, -b}):
                    yield F(a, q), F(t, q)


def high_arms():
    M, Z = 17, 13
    turns = list(rotations(Z*Z))
    small = list(rotations(Z))
    assert len(set(turns)) == len(turns)
    counts = Counter()
    for u in turns:
        q = den(u)
        assert norm(u) == 1 and q == den(bar(u)) <= Z*Z
        # Same denominator for v -> u conjugate(v). The lattice of
        # integral inputs has index q and each column has one residue.
        a, b = map(int, scale(u, q))
        assert gcd(a, q) == gcd(b, q) == 1
        for sign in (-1, 1):
            def integral(i, j):
                return (a*i-sign*b*j) % q == (b*i+sign*a*j) % q == 0

            kernel = [(i, j) for i, j in product(range(q), repeat=2) if integral(i, j)]
            assert len(kernel) == q and all(norm(v) % q == 0 for v in kernel)
            for v in ((0, 0), (3, 8), (M-1, 2)):
                n = sum(integral(i-v[0], j-v[1]) for i, j in product(range(M), repeat=2))
                assert 1 <= n and n*q <= M*q+M*M
                # Disks of radius sqrt(q)/2 about successful inputs
                # are disjoint. A containing disk gives this bound.
                assert n*q <= 2*q+16*M*M
                counts["lattice translates"] += 1

    # A rational offset too high for two different direct maps.
    # Test a necessary condition for ANY pair of integer indices,
    # including indices different from the original witnesses.
    x = (F(2, 10**30+1), F(7, 10**30+1))
    assert height(x) > 16*M*Z**8
    for u in turns:
        y = sub(mul(u, add(x, (2, 7))), (3, 4))
        for a, b, wanted in ((x, y, u), (y, x, bar(u))):
            candidates = [t for t in turns if den(t) % den(sub(b, mul(t, a))) == 0]
            assert candidates == [wanted]
            counts["unique ordered maps"] += 1
    for u, v in combinations(small, 2):
        # Stress the rational recovery step at offsets where two
        # direct maps actually coexist.
        c = sub((2, M-1), mul(u, (M-1, 0)))
        d = sub((M-1, 4), mul(v, (1, M-1)))
        a = div(sub(c, d), sub(u, v))
        assert sub(mul(u, a), c) == sub(mul(v, a), d)
        assert height(a) <= 16*M*(den(u)*den(v))**2
        counts["recoveries"] += 1
        # Ratios within either sign group are direct, but may still
        # need the second deletion at the smaller denominator cutoff.
        for arg in (x, bar(x)):
            direct = mul(v, bar(u))
            assert mul(direct, mul(u, arg)) == mul(v, arg)
            assert den(direct) <= Z*Z
            counts["second cutoff needed"] += den(direct) > Z
    assert all(counts.values())
    print("high arms", dict(counts))


def order(n, p):
    assert n
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def gaussian_order(x, pi):
    assert norm(x) > 0
    q = den(x)
    z = tuple(map(int, scale(x, q)))
    v = -order(q, norm(pi))
    while divides(pi, z):
        z = tuple(map(int, div(z, pi)))
        v += 1
    return v


def sides(x, pi):
    return gaussian_order(x, pi), gaussian_order(x, bar(pi))


def power(z, n):
    ans = (1, 0)
    for _ in range(abs(n)):
        ans = mul(ans, z) if n > 0 else div(ans, z)
    return ans


def split_orders():
    # Keep global clearing deliberately much larger than the local
    # denominator. Test all sign combinations, including cancellation.
    counts = Counter()
    for pi in ((2, 1), (3, 2), (4, 1), (5, 2)):
        p = norm(pi)
        k = 6
        Q = p**k*37**3
        examples = []
        for a, b in product(range(-3, 4), repeat=2):
            x = mul(power(pi, a), power(bar(pi), b))
            assert sides(x, pi) == (a, b)
            assert sides(scale(x, Q), pi) == (k+a, k+b)
            assert order(den(x), p) == max(0, -a, -b)
            sq = norm(x)
            assert order(sq.numerator, p)-order(sq.denominator, p) == a+b
            # Negative orders are visible on the scaled label. A
            # strictly positive order needs a free digit after k.
            residue = mod(scale(x, Q), p**k)
            for side, v in ((pi, a), (bar(pi), b)):
                assert divides(power(side, k), residue) == (v >= 0)
            if a*b < 0:
                counts["cancelled"] += 1
            if min(a, b) >= 0:
                # Identical labels at this prime cannot pass a test
                # excluding a digit on which they agree. The free
                # test on side one then requires unscaled order zero.
                assert (k+a == k) == (a == 0)
                counts["positive integral orders cut"] += a > 0
            examples.append((x, a, b))
        for (x, a, b), (y, c, d) in combinations(examples, 2):
            if norm(x) != norm(y):
                continue
            u = div(y, x)
            r = abs(c-a)
            assert r == abs(d-b) == order(den(u), p)
            if den(x) % p and den(y) % p:
                assert a == c == 0 or a > 0 or c > 0
                if a == c == 0:
                    assert not r
                assert r <= order(norm(x).numerator, p)
            if a*b < 0 or c*d < 0:
                counts["gap beyond norm order"] += r > abs(a+b)
                continue
            assert r <= abs(a+b)
            counts["uncancelled pairs"] += 1
            # A record of positive orders at a large prime prevents
            # changes there unless both arms have nonpositive orders.
            if (max(0, a), max(0, b)) == (max(0, c), max(0, d)):
                assert not r or max(a, b, c, d) <= 0
                assert r <= k
                counts["retained negative changes"] += r > 0
        # Exposed negative order on one side and free order on the
        # other. Exactly 1/p of all free digits cause cancellation.
        for depth in (1, 2, 3):
            x = power(pi, -depth)
            hist = Counter()
            for v in product(range(p), repeat=2):
                a, b = sides(add(x, v), pi)
                assert a == -depth and b >= 0
                hist[b > 0] += 1
            assert hist[True] == p and hist[False] == p*p-p
            counts["free digit trials"] += p*p
    # Multiple large split primes with a fixed signed norm valuation.
    # No opposite signs on the same prime. Low records retain all
    # allocations. For high arms retain only positive allocations.
    totals = (-3, 2, 0, -1, 1)
    options = [range(min(s, 0), max(s, 0)+1) for s in totals]
    records = defaultdict(list)
    for first in product(*options):
        signature = tuple(a for a, s in zip(first, totals) if s > 0)
        records[signature].append(first)
    assert len(records) == 3*2 and sum(map(len, records.values())) == 4*3*2*2
    for group in records.values():
        for y, z in combinations(group, 2):
            for a, b, s in zip(y, z, totals):
                if a != b:
                    assert s < 0 and max(a, b, s-a, s-b) <= 0
                    counts["negative gaps in groups"] += 1
    assert all(counts.values())
    print("split orders", dict(counts))


def repeated_labels():
    # The first coordinate of the reveal is the joint nonsplit
    # residue mod 3. The second is the split symbol mod 5.
    Q = 15
    labels = {(0, 0), (2, 1), (2, 14)}
    labels.update((i, j) for i, j in product(range(Q), repeat=2)
                  if (7*i+3*j+i*j) % 13 == 1)
    weights = {x: 1+(3*x[0]+x[1]+4*x[0]*x[1]) % 5 for x in labels}
    m = sum(weights.values())
    prefix = Counter()
    for x, w in weights.items():
        prefix[mod(x, 3)] += w
    laws = {}
    for x, w in weights.items():
        size = prefix[mod(x, 3)]
        laws[x] = F(size, m), F(w, size)
        assert laws[x][0]*laws[x][1] == F(w, m)
    counts = Counter()
    for alpha, beta in (((-1, 0), (1, 0)), ((2, 1), (2, -1)),
                        ((3, 2), (3, -2)), ((3, -2), (3, 2))):
        t = sub(beta, alpha)
        q, h = norm(beta), norm(t)
        assert norm(alpha) == q and 0 < h <= 4*q
        sums = [F(0)]*3
        for x, y, z in product(labels, repeat=3):
            # For fixed x,y solve for z, for x,z solve for y, for y,z
            # solve for x. In each case vary one of the two input lifts.
            diff = sub(add(mul(t, x), mul(alpha, y)), mul(beta, z))
            if mod(diff, Q) != (0, 0):
                continue
            carry = tuple(a//Q for a in diff)
            for divisor, slope in ((beta, alpha), (alpha, beta), (t, beta)):
                d = norm(divisor)
                hits = sum(divides(divisor, add(carry, mul(slope, w)))
                           for w in product(range(d), repeat=2))
                assert hits == d  # exact fraction 1/d of the d^2 lifts
                counts["lift rectangles"] += 1
            a, b, c = (F(weights[i], m) for i in (x, y, z))
            terms = (a*b/q, a*c/q, b*c/h)
            for i, val in enumerate(terms):
                sums[i] += val
            # Check the geometric mean of all three projections as well
            # as the two-direction bound below. Cubes keep both exact.
            cube = terms[0]*terms[1]*terms[2]
            assert min(terms)**3 <= cube == (a*b*c)**2/(q*q*h)
            path = F(1)
            for f, g, j in zip(laws[x], laws[y], laws[z]):
                path *= (f*g*j)**2
            assert path == (a*b*c)**2
            # Far successes orient both arms away from a label of
            # smaller or equal multiplicity. Then just the two input
            # directions with the same fixed pin suffice.
            if a <= min(b, c):
                assert (a*min(b, c))**3 <= path
                counts["reverse needed"] += (a*b)**3 > path
                counts["forward needed"] += (a*c)**3 > path
                counts["oriented triples"] += 1
            else:
                counts["unoriented failures"] += (a*min(b, c))**3 > path
            counts["admissible triples"] += 1
            counts["forward differs from tilt"] += (a*b)**3 != path
            counts["three distinct labels"] += len({x, y, z}) == 3
        assert max(sums) <= 1  # each projection is a subprobability
    assert all(counts.values())
    print("repeated labels", len(labels), "pieces", m, dict(counts))


def gaussian_lifts():
    # The larger range uses Gaussian classes of index q, even for q>M.
    # Test both directions, prime powers, and products of split powers.
    M = 43
    counts = Counter()
    for beta in ((1, 18), (1, -18), (3, 4), (3, -4), (4, 7), (4, -7)):
        alpha = bar(beta)
        q = norm(beta)
        root = -beta[0]*pow(beta[1], -1, q) % q
        assert root**2 % q == q-1 and den(div(alpha, beta)) == q
        # x+i*y -> x+root*y modulo q identifies the quotient by (beta).
        hist = Counter((x+root*y) % q for x, y in product(range(q), repeat=2))
        assert len(hist) == q and set(hist.values()) == {q}
        classes = defaultdict(list)
        for w in product(range(M), repeat=2):
            t = (w[0]+root*w[1]) % q
            delta = sub(w, (t, 0))
            assert divides(beta, delta)
            classes[t].append(tuple(map(int, div(delta, beta))))
        assert len(classes) == q
        for points in classes.values():
            for axis in zip(*points):
                assert (max(axis)-min(axis))**2*q <= 2*(M-1)**2
            counts["classes"] += 1
            counts["classes with q>M"] += q > M

        # Multiplication by beta leaves a free affine exclusion on
        # either split side at an unchanged prime.
        for p in (17, 29):
            assert gcd(p, q) == 1
            for j in range(p):
                if (j*j+1) % p:
                    continue
                freq = Counter((x+j*y) % p for x, y in
                               (mul(beta, z) for z in product(range(p), repeat=2)))
                assert len(freq) == p and set(freq.values()) == {p}
                counts["free-side checks"] += 1

        # Use input labels c,d with at least one feasible lift. Hold
        # the first lift fixed and vary the second over its q classes.
        # Exactly gcd(Q,q) classes give integral scaled output, each
        # with a different label. Moving either input within its class
        # leaves that label unchanged.
        for Q in (3, 15, 39, 75, 195, 975, 5**4*13**2*3):
            c = (1, 2)
            d = mod(add(c, mul(beta, (2, -1))), Q)
            hits = Counter()
            for t in range(q):
                z = add(mul(sub(beta, alpha), c), mul(alpha, add(d, (Q*t, 0))))
                if not divides(beta, z):
                    continue
                label = mod(div(z, beta), Q)
                hits[label] += 1
                for shift in ((0, 1), (1, 0), (-2, 3)):
                    for coeff in (alpha, sub(beta, alpha)):
                        translated = add(z, scale(mul(mul(beta, coeff), shift), Q))
                        assert mod(div(translated, beta), Q) == label
                        counts["invariant lifts"] += 1
            assert len(hits) == gcd(Q, q) and max(hits.values()) == 1
            counts["conditional laws"] += 1
    assert all(counts.values())
    print("Gaussian lifts", dict(counts))


if __name__ == "__main__":
    high_arms()
    split_orders()
    repeated_labels()
    gaussian_lifts()
