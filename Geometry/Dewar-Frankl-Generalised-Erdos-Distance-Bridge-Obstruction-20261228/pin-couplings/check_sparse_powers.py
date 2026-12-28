"""Finite exact checks for sparse-powers.md. Python 3.10+, no packages.

The score t = -log f is used only through rational likelihood ratios.
All inputs are finite joint laws. No independence of the two sides.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Use assertions")


def margins(law):
    out = Counter(), Counter()
    for x, f in law.items():
        for i in (0, 1):
            out[i][x[i]] += f
    assert all(sum(row.values()) == 1 for row in out)
    return out


def clouds(p, k):
    # A very small atom can have score much larger than k log p.
    q = p**k
    j = q//p
    sites = [(0, 0), (0, 1), (1, 1), (1, j), (j, j), (j, 0),
             (q-1, 1), (q-1, q-1), (1+j, q-1), (2, 0)]
    sites = list(dict.fromkeys(sites))

    def law(support, exponents):
        a = {x: p**exponents[i % len(exponents)] for i, x in enumerate(support)}
        total = sum(a.values())
        return {x: F(f, total) for x, f in a.items()}

    return (law(sites, (0, 1, 12*k, 2)),
            law(sites[::-1], (3*k, 1, 0)),
            law(sites[:6], (0,)),
            law([(0, 0)], (0,)))


def unchanged():
    counts = Counter()
    for p, k in ((5, 1), (5, 2), (5, 4), (13, 2)):
        q = p**k
        laws = clouds(p, k)
        for s in (0, 1, k, k+3):
            u = 1+p**s
            v = pow(u, -1, q)
            cap = p**min(s, k)
            for c in (u, v):
                assert gcd(1-c, q) == cap and gcd(c, q) == 1
            for f, h in product(laws, repeat=2):
                a, b = margins(f), margins(h)
                for fixed_pin in (False, True):
                    # y fixed gives coefficient 1-u. With x fixed
                    # both coefficients of the varying y are units.
                    mul = (u, v) if fixed_pin else (1-u, 1-v)
                    bound = 1 if fixed_pin else cap
                    for fixed in ((0, 0), (1, 1), (q-1, 1)):
                        ratios = []
                        for x, mass in f.items():
                            ratio = []
                            for i in (0, 1):
                                z = (fixed[i]+mul[i]*(x[i]-fixed[i])) % q
                                ratio.append(b[i][z]/a[i][x[i]])
                                counts["zero ratios"] += not ratio[-1]
                            ratios.append((mass, *ratio))
                        for idx in (1, 2):
                            assert sum(row[0]*row[idx] for row in ratios) <= bound
                        for lam in (F(1, 2), F(1, 8), F(1, 512)):
                            # exp(L_lam), and the positive part above
                            # the log of the actual preimage bound.
                            costs = [(m, 1-lam+lam*(r+t)/2) for m, r, t in ratios]
                            assert sum(m*w for m, w in costs) <= 1-lam+lam*bound
                            if bound == 1:
                                counts["permutation means"] += 1
                            else:
                                assert sum(m*max(1, w/bound) for m, w in costs) <= 2
                                counts["singular means"] += 1
                                counts["order above depth"] += s > k
                                counts["positive recovery"] += any(w > bound for m, w in costs)
    assert all(counts.values())
    print("unchanged", dict(counts))


def signed_row(p, k, r, a, fixed, fixed_pin, f, h, counts):
    # z=x+u(y-x), with u=(a/p^r,p^r/a). Fix one of x,y,
    # including its lift, and integrate the other with law f.
    q, e = p**k, p**r
    v = e*pow(a, -1, q)
    mover = a if fixed_pin else e-a
    contracted = v if fixed_pin else 1-v
    assert gcd(mover, p) == 1
    assert gcd(contracted, q) == (min(e, q) if fixed_pin else 1)
    inverse = pow(mover, -1, e)
    lift = fixed[0]+q*(e//2)
    f0, f1 = margins(f)
    h0, h1 = margins(h)
    costs = [F(0)]*3
    joint = F(0)
    for x, mass in f.items():
        base = mover*x[0]+(e-mover)*lift
        z1 = (fixed[1]+contracted*(x[1]-fixed[1])) % q
        if e <= 625:
            observed = Counter()
            for t in range(e):
                num = base+q*mover*t
                if num % e == 0:
                    observed[(num//e % q, z1)] += 1
            assert all(n == 1 for n in observed.values())
            assert len(observed) == (min(e, q) if (x[0]-fixed[0]) % min(e, q) == 0 else 0)
            counts["exhaustive lift rows"] += 1
        for z in h:
            rhs = e*z[0]-base
            possible = z[1] == z1 and rhs % q == 0
            if e <= 625:
                assert (z in observed) == possible
            if not possible:
                continue
            # Even for r >> k, a prescribed output has exactly
            # one solution in the e choices of the extra lift.
            t = rhs//q*inverse % e
            assert (base+q*mover*t-e*z[0]) % (e*q) == 0
            counts["admissible outputs"] += 1
            counts["above depth"] += r > k
            terms = (F(1, e), h0[z[0]]/f0[x[0]],
                     h1[z[1]]/(f1[x[1]]*(e**2 if fixed_pin else e)))
            for i in range(3):
                costs[i] += mass*terms[i]/e
            joint += mass*max(terms)/e
            counts["negative signed costs"] += max(terms) > 1
            counts["contraction maximal"] += terms[2] > max(terms[:2])
    assert max(costs) <= F(1, e)
    assert joint <= sum(costs) <= F(3, e)
    counts["fixed pin" if fixed_pin else "fixed endpoint"] += 1


def changes():
    counts = Counter()
    for p, k in ((5, 1), (5, 2), (5, 4), (13, 2)):
        q = p**k
        laws = clouds(p, k)
        for r in sorted({1, k, k+1, 7*k+3}):
            for a, fixed, fixed_pin in product((1, 2), ((0, 0), (1, 1), (q-1, 1)), (True, False)):
                for i, f in enumerate(laws):
                    signed_row(p, k, r, a, fixed, fixed_pin, f, laws[(i+1) % 4], counts)
    assert all(counts.values())
    print("signed changes", dict(counts))


def rays():
    # Homogenize TL (9) by the nonnegative power weight r. Split all
    # minima and maxima by their comparison planes, plus the coordinate
    # planes. This gives pointed cones in five dimensions. On each cone
    # the eight desired signed-coordinate inequalities are linear.
    tl = run_path(str(Path(__file__).with_name("check_three_labels.py")))
    primitive, det = tl["primitive"], tl["det"]
    basis = [tuple(int(i == j) for i in range(5)) for j in range(5)]
    planes = set(basis)
    for group in zip(*(tl["pieces"](*v) for v in basis)):
        for x, y in combinations(zip(*group), 2):
            planes.add(primitive([u-v for u, v in zip(x, y)]))
    directions = set()
    for rows in combinations(sorted(planes), 4):
        normal = primitive([(-1)**i*det(tuple(row[:i]+row[i+1:] for row in rows))
                            for i in range(5)])
        if not any(normal):
            continue
        assert all(sum(a*b for a, b in zip(row, normal)) == 0 for row in rows)
        for sign in (-1, 1):
            if sign*normal[-1] >= 0:
                directions.add(tuple(sign*x for x in normal))

    def check(point):
        a, b, c, d, r = point
        m, n = sorted((0, a, b))[1], sorted((0, c, d))[1]
        x1, x2, y, z = (min(args) for args in tl["pieces"](*point)[:4])
        p, q = c-a-x1, b-d-x2
        u, v = 2*(r+a-y)-m, 2*(r+d-z)-n
        assert p >= 0 and q >= 0
        assert u >= max(0, a, -b) and v >= max(0, d, -c)
        gap = 4*r-tl["twice_lhs"](point)
        assert gap == p+q+u+v
        # 2(2r-L) >= max(|a|,|b|,|c|,|d|)-r. With all three
        # labels listing, 2(3r-L) also pays a whole extra 2r.
        size = max(map(abs, point[:4]))
        assert gap >= max(0, size-r)
        return size, gap

    ratios = []
    for point in directions:
        size, gap = check(point)
        if size > point[-1]:
            ratios.append(F(gap, size-point[-1]))
    assert min(ratios) == 1 and check((0, 2, 1, 1, 1)) == (2, 1)
    count = 0
    for args in product((-10**40, -17, -3, -1, 0, 1, 3, 7, 10**40), repeat=4):
        for r in (0, 1, 3):
            check((*args, r))
            count += 1
    print("slack planes", len(planes), "directions", len(directions),
          "at infinity", sum(x[-1] == 0 for x in directions),
          "minimum ratio", min(ratios), "additional tests", count)


def upper_root(p, d):
    # Bound p^(-1/d) from above and below by adjacent dyadic numbers.
    scale = 1 << 24
    lo, hi = 0, scale
    target = scale**d
    while hi-lo > 1:
        mid = (hi+lo)//2
        if p*mid**d < target:
            lo = mid
        else:
            hi = mid
    assert p*lo**d < target <= p*hi**d
    return F(lo, scale), F(hi, scale)


def specifications():
    # At each prime specify nothing, or one positive power with either
    # sign. Include a third choice to allow congruences to one as well.
    primes = (5, 13, 29, 61, 137, 277, 557)
    counts = Counter()
    for d in (10, 64, 1000):
        intervals = [upper_root(p, d) for p in primes]
        assert all(0 < lo < hi < 1 for lo, hi in intervals)
        for choices in (2, 3):
            # Verify expansion on a finite rectangle, then dominate
            # every depth by the infinite geometric factors. The sum of
            # increments controls the log of the full product.
            lows, highs = zip(*intervals)
            finite = infinite = F(1)
            increments = F(0)
            for hi in highs:
                increment = choices*hi/(1-hi)
                increments += increment
                infinite *= 1+increment
                finite *= 1+choices*(hi+hi**2)
            expansion = F(0)
            for powers in product((0, 1, 2), repeat=len(primes)):
                term = F(1)
                for r, hi in zip(powers, highs):
                    if r:
                        term *= choices*hi**r
                expansion += term
                counts["power patterns"] += 1
            assert expansion == finite < infinite
            assert increments <= 2*choices*sum(lows)/(1-highs[0])
            counts["Euler products"] += 1
    print("sparse specifications", dict(counts))


def robust_pin():
    # Scores in quarters of log p. Use integer multiplicities for an
    # empirical law and double the half-integral quantities throughout.
    counts = Counter()

    def check(orders, scores, listed, weights, active_zero=False):
        arms = range(len(orders))
        unlisted = [i for i in arms if not listed[i]]
        assert len({scores[i] for i in unlisted}) <= 1
        v = [max(0, *s) for s in scores]
        xi2 = [b-a for a, b in scores]
        g, loss2, t2 = {}, {}, {}
        total, error, target = 0, 0, 0
        for i, j in product(arms, repeat=2):
            a, b = scores[i]
            c, d = scores[j]
            if orders[i] < orders[j]:
                a, b, c, d = b, a, d, c
            r = 4*abs(orders[i]-orders[j])
            if not r or (not active_zero and not any((a, b, c, d))):
                counts["inactive zero"] += bool(r)
                counts["unequal profiles at equal order"] += not r and scores[i] != scores[j]
                r = y = z = g[i, j] = loss2[i, j] = 0
            else:
                x1, x2 = min(r, c-a, 2*r+d-b), min(r, b-d, 2*r+a-c)
                y, z = min(r, b, r+a), min(r, c, r+d)
                gap = loss2[i, j] = 2*r-x1-x2
                g[i, j] = min(r, b, c)
                assert max(abs(c-a-r), abs(b-d-r)) <= gap
                assert 2*r <= abs(xi2[i]-xi2[j])+2*gap
                assert y+z <= 2*g[i, j]+2*gap
                assert 2*(v[i]+v[j]-2*g[i, j]+gap) >= abs(xi2[i]+xi2[j])
                counts["positive pin loss"] += gap > 0
                counts["active zero"] += not any((a, b, c, d))
            assert g[i, j] <= min(v[i], v[j])
            both = r if listed[i] and listed[j] else 0
            t2[i, j] = 4*g[i, j]-3*both
            if listed[i] and listed[j]:
                assert t2[i, j] <= min(v[i], v[j], r)
            if not (listed[i] or listed[j]):
                assert loss2[i, j] == 2*r
            assert 2*r*(listed[i]+listed[j]) >= 2*(r+both)-loss2[i, j]
            mass = weights[i]*weights[j]
            total += mass*t2[i, j]
            target += mass*(2*(y+z)-3*both)
            error += mass*loss2[i, j]

        # Compare every listed pair to the same unlisted draw, including
        # cases where one or both comparisons with that draw are inactive.
        ll = [i for i in arms if listed[i]]
        for i, j, k in product(ll, ll, unlisted):
            bound = sum(v[a]+v[k]-2*g[a, k]+loss2[a, k] for a in (i, j))
            assert t2[i, j] <= bound+loss2[i, j]
        n = sum(weights)
        rhs = 2*n*sum(w*t for w, t in zip(weights, v))
        assert total <= rhs+9*error
        assert target <= total+4*error
        assert target <= rhs+13*error
        counts["families"] += 1
        counts["rare unlisted"] += 0 < 10*sum(weights[i] for i in unlisted) <= n
        counts["loss needed"] += target > rhs
        counts["positive tight"] += target == rhs > 0 and not error

    # Perturb both the mean and the order shift. The first two profiles
    # coincide even when one actually lists and the other does not.
    for u, xi, shift, order in product((-8, 0, 2, 6), (-4, 0, 2),
                                       ((0, 0), (1, -2), (-5, -1), (8, 8)), (0, 1, 3)):
        a, b = u-xi, u+xi
        s = (a, b)
        scores = (s, s, (a-4+shift[0], b+4+shift[1]), (a-8, b+8), (0, 0))
        for l0, l1, weights in product((0, 1), (0, 1),
                                       ((1, 1, 1, 1, 1), (1, 1, 3, 4, 1), (1, 2, 6, 20, 5))):
            check((0, order, 1, 2, 3), scores, (l0, l1, 1, 1, 1), weights)
    check((0, 1, 2, 3), ((4, 4),)*4, (0,)*4, (1,)*4)
    check((0, 1, 2, 3), ((0, 0),)*4, (0,)*4, (1,)*4, active_zero=True)
    check((0, 0, 1, 1), ((4, 0),)*2+((0, 4),)*2, (0, 0, 1, 1), (1, 2, 2, 1))
    assert all(counts.values())
    print("robust pin averaging", dict(counts))


if __name__ == "__main__":
    unchanged()
    changes()
    rays()
    specifications()
    robust_pin()
