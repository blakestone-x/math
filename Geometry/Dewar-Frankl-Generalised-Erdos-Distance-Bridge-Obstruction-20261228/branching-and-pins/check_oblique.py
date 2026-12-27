"""Exact correspondence and local checks for oblique rows. Python 3.10+.

Uses integer interpolation grids, rational fibres and Gaussian division.
Finite examples do not check any asymptotic counting or sieve argument.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import lcm

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def radius(c, a, beta):
    return (a+c*beta)**2 + beta**2


def polynomials():
    # Polynomials in a,b,c,s,t,x with degree at most four in each variable.
    # Five distinct integers in each variable suffice by interpolation.
    grid = range(-2, 3)
    checks = 0
    for a, b, c, s, t, x in product(grid, repeat=6):
        A, L = 1+c*c, b*b-a*a
        d, e = A*s+c*(a-b), A*t+c*(a-b)
        n = A*s*s-2*c*b*s+L
        v = A*t*t-2*c*b*t+L
        assert radius(c, a, x)-radius(c, b, x-s) == 2*d*x-n
        # Backward polynomial A*s^2 + B*s + C and branch discriminant.
        B, C = -2*(c*b+A*x), L-2*c*(a-b)*x
        assert A*s*s+B*s+C == n-2*d*x
        assert B*B-4*A*C == 4*((c*a+A*x)**2-L)
        assert (c*a+A*x)**2-L == A*(a+c*x)**2 + A*x*x - b*b
        # The reduced discriminant in x has discriminant 4*A^2*L.
        assert (2*A*c*a)**2-4*A*A*(c*c*a*a-L) == 4*A*A*L
        # Pole test, fibre identity and derivative numerator.
        assert A*n == d*d-2*c*a*d+L
        assert n*e-v*d == (s-t)*(d*e-L)
        assert (2*A*s-2*c*b)*d-A*n == d*d-L
        checks += 1
    print("polynomial grid points", checks, "identities per point", 8)


def fibres():
    counts = Counter()
    slopes = (F(-3), F(-1), F(-2, 3), F(1, 3), F(3, 4), F(1), F(5, 2))
    for c in slopes:
        A = 1+c*c
        branches = defaultdict(set)
        for a, b in product(range(-6, 7), repeat=2):
            L, offset = b*b-a*a, c*(a-b)
            pole = -offset/A
            assert A*(A*pole*pole-2*c*b*pole+L) == L
            if not L:
                # This is a genuine common zero of numerator and denominator.
                for x in (F(-3), F(0), F(5, 7)):
                    assert radius(c, a, x) == radius(c, b, x-pole)
                counts["degenerate labels"] += 1
                continue
            # A monic backward branch polynomial specifies a and b^2.
            key = (2*c*a/A, (c*c*a*a-L)/(A*A))
            if not key[1]:
                assert key[0]
                counts["labels with one zero branch"] += 1
            branches[key].add((a, b))
            for d in (F(h, 2) for h in range(-20, 21) if h):
                s, t = (d-offset)/A, (L/d-offset)/A
                x = (A*s*s-2*c*b*s+L)/(2*d)
                assert (A*t*t-2*c*b*t+L)/(2*(A*t+offset)) == x
                assert radius(c, a, x) == radius(c, b, x-s) == radius(c, b, x-t)
                assert s+t == 2*(c*b+A*x)/A
                assert s*t == (L-2*c*(a-b)*x)/A
                assert (c*a+A*x)**2-L == (A*(s-t)/2)**2
                assert (s == t) == (d*d == L)
                counts["double roots" if s == t else "distinct roots"] += 1
        assert all(len({(a, b*b) for a, b in values}) == 1
                   for values in branches.values())
        counts["branch polynomials"] += len(branches)
    assert min(counts.values()) and len(counts) == 5
    print("rational fibres", dict(counts))


def positive(x):
    return max(0, x)


def compare(left, right):
    l, m = left
    r, n = right
    assert l+m == r+n
    assert abs(r-l) <= sum(map(positive, (l, m, r, n)))
    # Stronger check. The negative parts are monotone in the same height
    # order. Thus l-r is between the two signed positive-part differences.
    lo, hi = sorted((positive(l)-positive(r), positive(n)-positive(m)))
    assert lo <= l-r <= hi


def passes(pair, side, cutoff):
    # Drop all padding exclusions. Only the single integral side is tested
    # in the mixed case. Fix the same chosen side for integral pairs.
    if max(pair) < 0:
        return True
    if min(pair) < 0:
        return max(pair) < cutoff
    return pair[side] < cutoff


def abstract_orders():
    # u,v = w(c+i),w(c-i), h = w(beta). Allow independent u,v even if
    # incompatible with a field. Allow all nonnegative orders through 6.
    def allowed(t):
        return (t,) if t < 0 else range(7)

    domain = range(-6, 7)
    cases = checks = forced = 0
    witnessed = set()
    for u, v in product(domain, repeat=2):
        groups = defaultdict(set)
        for h in domain:
            for l, m in product(allowed(u+h), allowed(v+h)):
                assert l == min(0, u+h)+positive(l)
                assert m == min(0, v+h)+positive(m)
                # Explicit inverse of the two negative parts from their sum.
                total = min(l, 0)+min(m, 0)
                assert 2*min(l, 0) == max(2*total, min(0, total+u-v))
                groups[l+m].add((l, m))
                cases += 1
        for pairs in groups.values():
            for left, right in product(pairs, repeat=2):
                compare(left, right)
                checks += 1
            for side in (0, 1):
                for cutoff in range(1, 6):
                    kept = [pair for pair in pairs if passes(pair, side, cutoff)]
                    assert len(kept) <= 2*cutoff-1
                    if cutoff == 1 and kept:
                        assert len(kept) == 1
                        forced += 1
                        l, m = kept[0]
                        witnessed.add((min(l, m) < 0, max(l, m) < 0))
    assert len(witnessed) == 3
    print("abstract order cases", cases, "same-sum allocation pairs", checks,
          "nonempty forced groups", forced)


def order(z, pi):
    # Exact order by division by the Gaussian prime pi after clearing the
    # rational denominators. Each factor p in the denominator costs one.
    x, y = z
    a, b = pi
    p = a*a+b*b
    den = lcm(x.denominator, y.denominator)
    r, s = int(x*den), int(y*den)
    assert r or s
    w = 0
    while den % p == 0:
        den //= p
        w -= 1
    while True:
        j, k = r*a+s*b, s*a-r*b
        if j % p or k % p:
            return w
        r, s = j//p, k//p
        w += 1


def gaussian():
    counts = Counter()
    for j, k in ((2, 1), (3, 2), (4, 1), (5, 2)):
        p = j*j+k*k
        # Include slopes with positive and negative local offsets, in
        # particular c^2+1 divisible by p^2.
        root = next(x for x in range(p*p) if (x*x+1) % (p*p) == 0)
        slopes = (F(1), F(-1), F(1, p), F(-2, p*p), F(root), F(-root))
        # Rotations (j+ik)/(j-ik) change the orders by +/-1. In contrast
        # (1+ip)/(1-ip) is a unit and permits both orders to be negative.
        rotations = [(F(j*j-k*k, p), F(2*j*k, p), 1),
                     (F(1-p*p, 1+p*p), F(2*p, 1+p*p), 0)]
        for c, a, b, (t, u, change) in product(slopes, range(-7, 8), range(-7, 8), rotations):
            assert t*t+u*u == 1
            beta = ((t-c*u)*a-b)/((1+c*c)*u)
            gamma = u*a+(t+c*u)*beta
            if not beta or not gamma or beta == gamma:
                continue
            r = radius(c, a, beta)
            assert r == radius(c, b, gamma)
            assert t*(a+c*beta)-u*beta == b+c*gamma
            counts["equal radii"] += 1
            for pi in ((j, k), (j, -k)):
                arms = []
                for idx, h in ((a, beta), (b, gamma)):
                    pair = tuple(order((idx+c*h, sign*h), pi) for sign in (1, -1))
                    assert sum(pair) == order((r, 0), pi)
                    for w, sign in zip(pair, (1, -1)):
                        shift = order((c, sign), pi)+order((h, 0), pi)
                        assert w == min(0, shift)+positive(w)
                    arms.append(pair)
                    counts["mixed"] += min(pair) < 0 <= max(pair)
                    counts["both negative"] += max(pair) < 0
                compare(*arms)
                assert abs(arms[0][0]-arms[1][0]) == change
                for side in (0, 1):
                    if all(passes(pair, side, 1) for pair in arms):
                        assert arms[0] == arms[1]
                        counts["forced allocations"] += 1
                counts["changed allocations"] += change
    assert all(counts[k] > 0 for k in ("mixed", "both negative"))
    print("Gaussian split-prime fixtures", dict(counts))


if __name__ == "__main__":
    polynomials()
    fibres()
    abstract_orders()
    gaussian()
    print("PASS")
