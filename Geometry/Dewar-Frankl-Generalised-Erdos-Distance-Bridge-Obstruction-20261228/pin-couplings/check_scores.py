"""Exact certificates for scores.md. Python 3.10+.

The laws are built from feasible score candidates, then verified by the
supporting linear functional. This permits rational interior optimizers.
No numerical logarithms, approximate optimization or random trials.
"""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction as F
from functools import lru_cache
from itertools import accumulate, permutations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def dot(v, w):
    return sum(a*b for a, b in zip(v, w, strict=True))


@lru_cache(None)
def ranks(p):
    raw = [F(1, 1+isqrt(j**3-1)) for j in range(1, p+1)]
    total = sum(raw)
    return tuple(x/total for x in raw)


def candidate(d, h):
    return tuple((1-d-d*d/4)/len(h)+d*a for a in h)


@dataclass(frozen=True)
class Score:
    f: tuple
    w: tuple
    d: F
    h: tuple

    def shift(self, amount):
        def rotate(v):
            return v[-amount:]+v[:-amount]
        return Score(rotate(self.f), rotate(self.w), self.d, rotate(self.h))


def certify(s):
    # The h optimum is the sorted permutation, possibly averaged on
    # ties. The one-variable derivative certifies the d optimum. Together
    # these imply (1) for the whole family by the concavity of log.
    p = len(s.f)
    b = ranks(p)
    assert b[0] >= F(1, 3)
    assert sum(s.f) == sum(s.h) == 1 and min(s.f) >= 0
    assert 0 <= s.d <= F(1, 2) and s.w == candidate(s.d, s.h)
    assert min(s.w) >= F(7, 16*p) and sum(s.w) == 1-s.d**2/4
    assert all(a <= 6*w for a, w in zip(s.f, s.w))
    h = sorted(s.h, reverse=True)
    assert all(a <= c for a, c in zip(accumulate(h), accumulate(b)))
    v = tuple(a/w for a, w in zip(s.f, s.w))
    q = dot(sorted(v, reverse=True), b)
    assert q == dot(v, s.h)
    slope = q-(1+s.d/2)*sum(v)/p
    assert slope <= 0 or s.d == F(1, 2)
    assert slope >= 0 or not s.d
    return v


def make(p, d, cut, mix=False, endpoint=False):
    # The normal v=f/w takes two values. Vary its contrast to force
    # stationarity in d. Averaging reversed ranks within each tie block
    # gives examples not at vertices of the permuted weight polytope.
    b = ranks(p)
    permuted = b[:cut][::-1]+b[cut:][::-1]
    h = tuple((x+y)/2 for x, y in zip(b, permuted)) if mix else b
    w = candidate(d, h)
    excess = sum(h[:cut])-(1+d/2)*cut/p
    assert excess > 0
    if endpoint:
        assert d == F(1, 2)
        v = tuple(F(j < cut) for j in range(p))
    else:
        v = tuple(1+(d/2)/excess*(j < cut) for j in range(p))
    total = dot(v, w)
    s = Score(tuple(a*b/total for a, b in zip(v, w)), w, d, h)
    certify(s)
    return s


def uniform(p):
    s = Score((F(1, p),)*p, (F(1, p),)*p, F(0), ranks(p))
    certify(s)
    return s


def family(p):
    yield uniform(p)
    for cut in (1, p//3):
        for d, mix in product((F(1, 48), F(1, 8), F(1, 4), F(1, 2)), (False, True)):
            yield make(p, d, cut, mix)
    yield make(p, F(1, 2), 1, endpoint=True)


def check_optimizers():
    counts = Counter()
    levels = [F(0), F(1, 24), F(1, 8), F(1, 4), F(1, 2)]
    for p in (5, 13, 29, 53):
        b = ranks(p)
        for s in family(p):
            v = certify(s)
            counts["certificates"] += 1
            counts["interior"] += 0 < s.d < F(1, 2)
            rivals = permutations(b) if p == 5 else (b, b[::-1])
            for h in rivals:
                for d in levels:
                    lhs = dot(v, candidate(d, h))
                    bound = 1-(s.d-d)**2*sum(v)/(4*p)
                    assert lhs <= bound
                    counts["competitors"] += 1
                    counts["sharp with unequal parameters"] += lhs == bound and d != s.d
            # (2) with a conservative constant. Compare scores by taking
            # powers of their rational weights. Verify also the order
            # statistic in the proof when d>1/24.
            for i in range(p):
                if not s.f[i]:
                    continue
                tail = [j for j in range(p) if s.w[j]**2 <= s.w[i]]
                a = p-len(tail)
                mass = sum(s.f[j] for j in tail)
                assert s.f[i]**4 <= 432**4*s.w[i]*mass**4
                if s.d > F(1, 24):
                    assert sum(s.h[j]*v[j] for j in tail) >= b[a]*v[i]
                    assert b[a]**4*18**4 >= s.w[i]**3
                counts["tail tests"] += 1
                counts["proper tails"] += a > 0
    print("optimization", dict(counts))


def near(p, s):
    delta = sum(abs(a-F(1, p)) for a in s.f)
    return p*delta**10 <= 1


def good(p, w):
    return p*w <= 1 or p*(p*w-1)**100 <= 1


def couple(first, second, point=False, reverse=False):
    # A deterministic transport with the desired marginals. It is usually
    # neither a product nor a permutation graph.
    p = len(first.f)
    assert near(p, first)
    if point:
        assert p*(2*(1-max(second.f)))**10 <= 1 and max(second.f) > F(3, 4)
    else:
        assert near(p, second)
    support = {}
    f, g = list(first.f), list(second.f)
    i, j = 0, 0
    while i < p and j < p:
        k = p-1-j if reverse else j
        amount = min(f[i], g[k])
        if amount:
            support[i, k] = amount
            f[i] -= amount
            g[k] -= amount
        i += not f[i]
        j += not g[k]
    assert sum(support.values()) == 1
    assert all(sum(c for x, c in support.items() if x[0] == i) == first.f[i]
               for i in range(p))
    assert all(sum(c for x, c in support.items() if x[1] == i) == second.f[i]
               for i in range(p))
    flags = {(i, j) for i, j in support
             if good(p, first.w[i]) and
             (second.f[j] == max(second.f) if point else good(p, second.w[j]))}
    mass = sum(support[x] for x in flags)
    assert mass
    law = tuple(sum((support[x] for x in flags if x[0] == i), F(0))/mass
                for i in range(p))
    return (first, second), support, flags, mass, law


def point(p, offset):
    # A concentrated law with a positive tail and the maximum d.
    h = ranks(p)
    d = F(1, 2)
    w = candidate(d, h)
    total = sum(w)+40*w[0]
    s = Score(tuple((41 if j == 0 else 1)*v/total for j, v in enumerate(w)),
              w, d, h).shift(offset)
    certify(s)
    return s


def clip(p, value):
    return F(1) if value == 1 else min(F(1), F(p-1, p)/(1-value))


def kernel(p, left, right, x, y):
    if x not in left[2] or y not in right[2]:
        return F(1)
    if x[0] == y[0]:
        return F(0)
    return F(p, p-1)*clip(p, left[4][y[0]])*clip(p, right[4][x[0]])


def sides(p, left, right, y, row, counts):
    # Witness (4) with nonidentity affine maps, in particular rotations
    # acting on the two sides by inverse multipliers.
    laws, weights, flags, m, law = left
    A = law[y[0]]
    b = min(A, F(1, p))
    for j in (0, 1):
        s = laws[j]
        flat = near(p, s)
        base = sum(a/w for a, w in zip(s.f, s.w))/p
        if flat:
            eta = max(F(0), max(p*s.w[x[j]]-1 for x in flags))
            assert p*eta**100 <= 1
            tau = sum(abs(a-F(1, p)) for a in s.f)
            assert base >= 1-F(16, 7)*tau
            assert base <= 1-base*s.d**2/4
            bad = [i for i, w in enumerate(s.w) if not good(p, w)]
            assert sum(s.f[i] for i in bad) <= F(len(bad), p)+tau/2
            excess = sum(max(F(0), w-F(1, p)) for w in s.w)
            assert F(len(bad), p)**100 <= p*excess**100 and excess <= s.d
        for u in (2, p-1):
            v = u if j == 0 else pow(u, -1, p)
            perm = tuple(((1-v)*x+v*y[j]) % p for x in range(p))
            assert len(set(perm)) == p
            # A rival concentrated on digit zero, a rival whose
            # pullback equals w, and one uniform competitor.
            rivals = [(F(1, 2), candidate(F(1, 2), ranks(p))),
                      (s.d, tuple(s.w[perm.index(i)] for i in range(p))),
                      (F(0), (F(1, p),)*p)]
            for d, w in rivals:
                ratio = tuple(w[perm[i]]/s.w[i] for i in range(p))
                mean = dot(s.f, ratio)
                clipped = sum(a*row[x]*ratio[x[j]] for x, a in weights.items())
                assert mean <= 1-base*(d-s.d)**2/4
                counts["clipped ratios"] += 1
                counts["clipping raised mean"] += clipped > mean
                assert clipped <= 1 or p*(p*(clipped-1))**100 <= 1
                if y not in right[2]:
                    assert clipped == mean
                elif not flat:
                    assert len({ratio[x[j]] for x in flags}) == 1
                    assert clipped <= mean
                    counts["concentrated rows"] += 1
                else:
                    low = (1-d-d*d/4)/(1+eta)
                    assert all(ratio[x[j]] >= low for x in flags)
                    assert clipped-mean <= (b*mean-m*A*low)/(1-b)
                    # 1-low <= eta + (9/8)d. Complete the square in
                    # d-d_x after subtracting base*(d-d_x)^2/4.
                    bound = (1-m+eta+F(9, 8)*s.d)/(p-1)
                    bound += F(9, 8)**2/((p-1)**2*base)
                    assert clipped <= 1+bound
                    counts["compensated rows"] += 1


@lru_cache(None)
def upper_root(q):
    # Upper rational approximation to the 128th root, rounded upward
    # at every square root. Verify the final bound with integer powers.
    scale = 1 << 20
    t = (q.numerator*scale+q.denominator-1)//q.denominator
    for _ in range(7):
        t = isqrt(t*scale-1)+1
    assert t**128*q.denominator >= q.numerator*scale**128
    return F(t, scale)


def values(laws, support, ref):
    # Both reference entries are log(ref). Bound exp(j_X) on both
    # branches of psi. For a >= 3 it equals a. Otherwise the lower
    # bound uses log(a) >= 2(a-1)/(a+1) and exp(v^2) >= 1+v^2.
    result = {}
    for x in support:
        v = tuple(1/s.w[x[i]] for i, s in enumerate(laws))
        a = max(max(v)/ref, ref/min(v))
        low = a if a >= 3 else 1+(2*(a-1)/(a+1))**2
        assert 1 <= low <= a
        result[x] = v, low, a
    return result


def drift(p, left, right, entries, counts):
    # A finite instance of (5) with theta=1/64, tau=1/2, A=log(B).
    for ref, B in product((1, p, 5*p), (6, 12)):
        vx = values(left[0], left[1], ref)
        vy = values(right[0], right[1], ref)
        weighted = ordinary = total = F(0)
        for x, y, weight, k in entries:
            a, lx, ax = vx[x]
            b, ly, by = vy[y]
            counts["quadratic branch cells"] += 1 < ax <= 2
            factor = F(1)
            budget = ax*by
            for i in (0, 1):
                if x[i] != y[i]:
                    continue
                t = max(a[i], b[i])
                if min(t, budget) >= B:
                    factor *= min(t, budget)
                    counts["agreements capped by J"] += lx*ly >= B and budget < t and k > 0
            counts["possibly charged cells"] += factor > 1
            # Use the upper bound on exp(J) for positive charges,
            # and the lower one for the negative drift term.
            q = factor**2/(lx*ly)
            counts["positive exponent cells"] += q > 1 and k > 0 and lx*ly == budget
            high = upper_root(q)
            ordinary += weight*high
            weighted += weight*k*high
            total += weight*k
        assert ordinary < 1 and weighted < total
        counts["drift inequalities"] += 2


def check_couplings():
    counts = Counter()
    for p in (13, 17):
        s = make(p, F(1, 4), 1)
        t = make(p, F(1, 8), p//3, mix=True)
        pairs = [
            couple(s, t.shift(1)),
            couple(t, s.shift(3), reverse=True),
            couple(s.shift(1), point(p, 3), point=True),
        ]
        for left, right in product(pairs, repeat=2):
            assert len(left[1]) > p  # genuine coupling
            assert left[3] < 1
            entries = []
            for y in right[1]:
                row = {x: kernel(p, left, right, x, y) for x in left[1]}
                assert all(k == kernel(p, right, left, y, x) for x, k in row.items())
                row_mass = sum(left[1][x]*k for x, k in row.items())
                assert F(1, 2) <= row_mass <= 1
                entries.extend((x, y, left[1][x]*right[1][y], k)
                               for x, k in row.items())
                sides(p, left, right, y, row, counts)
            total = sum(weight*k for x, y, weight, k in entries)
            assert p*(p*(1-total))**25 <= 1
            counts["kernel means"] += 1
            drift(p, left, right, entries, counts)
    assert all(counts.values())
    print("coupled laws", dict(counts))


if __name__ == "__main__":
    check_optimizers()
    check_couplings()
