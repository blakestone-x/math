"""Exact finite tests for fibers.md. Python 3.10+ with assertions.

Scores are represented by S=exp(t). The checks using only f S <= 6
include rational surrogates. The 5^2 examples also use certified
optimizers from check_scores.py. No floating-point computations.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import gcd
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Use assertions")

scores = run_path(str(Path(__file__).with_name("check_scores.py")))
C, L, T = 2, 2, 4  # fiber constant, support exponent, score exponent


def surrogate(f, p):
    # w=(f+5/p^3)/6 on this support. The resulting S=1/w is bounded
    # independently of the depth even at extremely rare values.
    return {x: (a, 6/(a+F(5, p**3))) for x, a in f.items()}


def brush(p, k, m):
    # d first digits, each of mass 1/d. The first digit zero supports
    # many atoms. All the remaining digits have a single atom apiece.
    d = (m+1)//2
    size = m-d+1
    f = {j*p**(k-1): F(1, size*d) for j in range(size)}
    f.update({j: F(1, d) for j in range(1, d)})
    return f


def family(p, k):
    q = p**k
    step = p**(k-1)
    yield {0: (F(1), F(1))}
    # Condition A only. Put almost all of the mass at one atom.
    f = {i+j*step: F(1, p**30) for i, j in product(range(p), range(2))}
    f[0] += 1-sum(f.values())
    yield surrogate(f, p)
    # Condition B with m<p. Include two different support sizes.
    for m in ((p+1)//2, p-1):
        g = brush(p, k, m)
        yield {x: (a, 1/a) for x, a in g.items()}
    # Larger B with m=p^2. Each digit has mass 1/p, with most of
    # that mass on one atom, regardless of the size of the support.
    h = {i+j*step: F(1, p**30) for i, j in product(range(p), repeat=2)}
    for i in range(p):
        h[i] = F(1, p)-(p-1)*F(1, p**30)
    assert max(h.values())*len(h) > p-1
    yield surrogate(h, p)
    if q == 25:
        for s in (scores["uniform"](q), scores["make"](q, F(1, 8), q//3, mix=True)):
            scores["certify"](s)
            yield {x: (s.f[x], 1/s.w[x]) for x in range(q)}


def conditions(p, k, law):
    assert sum(f for f, s in law.values()) == 1
    assert sum(1/s for f, s in law.values()) <= 1
    digits, masses = Counter(), Counter()
    for x, (f, s) in law.items():
        assert 0 <= x < p**k and 0 < f and 1 <= s <= p**T and f*s <= 6
        digits[x % p] += 1
        masses[x % p] += f
    m = len(law)
    thin = max(digits.values()) <= C
    spread = m <= p**L and max(masses.values()) <= F(C, min(m, p))
    assert thin or spread
    return thin, spread


@lru_cache(None)
def series(p, k, order, s):
    # order is the agreement depth truncated at k. At equality the
    # indicator persists for all higher powers. Sum that tail exactly.
    h = max(k, T)
    terms = [min(1, s/p**r) for r in range(1, h+1) if r <= order or order == k]
    total = sum(terms, F(0))
    if order == k:
        total += s/(p**h*(p-1))
    assert total <= s/(p-1)
    assert total <= T+F(1, p-1)
    return total


def euler(p, k, f, g, cf, cg, counts):
    # Condition on an arbitrary pair of past histories. The next
    # symbols have independent laws f,g. Test both orientations.
    mean = moment = F(0)
    rows, cols = Counter(), Counter()
    for x, (a, sx) in f.items():
        for y, (b, sy) in g.items():
            if (x-y) % p:
                continue
            order = 1
            while order < k and (x-y) % p**(order+1) == 0:
                order += 1
            s = min(sx, sy)
            inc = series(p, k, order, s)
            rows[x] += b*inc
            cols[y] += a*inc
            mean += a*b*inc
            moment += a*b*(2*inc+inc**2)
            counts["equal labels"] += order == k
            counts["partial agreements"] += order < k
            counts["unequal scores"] += sx != sy
    bound = 6*C*F(1, p-1)
    if cf[0] or cg[0]:
        if cf[0]:
            assert max(cols.values()) <= bound
        if cg[0]:
            assert max(rows.values()) <= bound
        counts["thin"] += 1
    if cf[1] and cg[1]:
        lo, hi = sorted((len(f), len(g)))
        if hi >= p:
            # Integrating the wider law alone suffices.
            wide = rows if len(g) == hi else cols
            assert max(wide.values()) <= (T+F(1, p-1))*C/p
            counts["wide"] += 1
        else:
            # Use the score of the smaller support even when it is
            # larger than the pointwise minimum on some agreements.
            assert mean <= bound*lo/hi
            counts["narrow"] += 1
    assert mean <= bound and moment <= (2+T+F(1, p-1))*bound
    counts["Euler factors"] += 1


def increments():
    counts = Counter()
    for p, k in ((5, 2), (5, 3), (5, 8), (13, 2), (13, 5)):
        laws = [(f, conditions(p, k, f)) for f in family(p, k)]
        assert any(a and not b for f, (a, b) in laws)
        assert any(b and not a for f, (a, b) in laws)
        for (f, cf), (g, cg) in product(laws, repeat=2):
            euler(p, k, f, g, cf, cg, counts)
    assert all(counts.values())
    print("independent draws", dict(counts))


def overlaps():
    # A proper nontrivial additive coset lies above one first digit.
    # Group its overlaps by that digit and every possible finer depth.
    counts = Counter()
    for p, k in ((5, 2), (5, 8), (13, 5)):
        for f in family(p, k):
            thin, spread = conditions(p, k, f)
            for j in range(1, k):
                bins = Counter()
                for x, (a, s) in f.items():
                    bins[x % p**j] += min(a, F(1, p**(k-j)))
                if thin:
                    assert max(bins.values()) <= F(C, p)
                if spread:
                    bound = F(1, 2) if 2*len(f) < p else F(2*C, p)
                    assert max(bins.values()) <= bound
                counts["positive coset overlaps"] += len(bins)
    print("stability", dict(counts))


def minimum_test():
    # Even for genuine optimizers, taking the larger score can cost
    # order p^(-2/3) in the first term. Check the scalar inequalities
    # of the following certificate without forming p^2 weights.
    for p in (13, 101, 1009, 10009):
        d = next(d for d in range(1, p) if d**3 >= p**2)
        f = brush(p, 2, 2*d)
        assert 2*d < p and sum(f.values()) == 1
        digits = Counter()
        for i, a in f.items():
            digits[i % p] += a
        assert max(digits.values()) == F(C, len(f)) == F(1, d)
        # By strict concavity at fixed mixing parameter and symmetry,
        # w is constant on the d-1 head symbols and separately on the
        # d+1 tail symbols in digit zero. The head normal v=f/w is at
        # least (d-1)/d. If the tail normal is at least this, then
        # w_tail <= f_tail / ((d-1)/d). Otherwise the maximizing
        # permutations put all head weights first, giving
        # w_tail <= 1/p^2 + 1/(2 ceil(d^1.5)). Both are <= 1/p.
        assert f[0]*d/(d-1) <= F(1, p)
        assert F(1, p**2)+F(1, 2*p) <= F(1, p)
        # The other input is the atom at zero with S <= 6. On the
        # agreement event the tail has S >= p by the two bounds.
        print("first term p", p, "minimum at most", 6*digits[0]/p,
              "maximum", digits[0])


def score_bounds():
    # Sparse genuine optimizers, with positive weights on many absent
    # symbols. Verify (2) and the first-digit tail in (3) at all score
    # thresholds in the support, using nu=1/(4T).
    counts = Counter()
    for p, k in ((5, 3), (13, 2)):
        q = p**k
        for m in range(1, min(q//12, 2*p)+1):
            score = scores["make"](q, F(1, 2), m, mix=True, endpoint=True)
            law = {x: (score.f[x], 1/score.w[x]) for x in range(q) if score.f[x]}
            assert len(law) == m and conditions(p, k, law)[0]
            assert max(s for a, s in law.values())**2 <= 72**2*m**3
            counts["sparse optimizers"] += 1
            for t in {s for a, s in law.values()}:
                tail = sum(a for a, s in law.values() if s**(2*T) >= t)
                for i in range(p):
                    mass = sum(a for x, (a, s) in law.items() if x % p == i and s >= t)
                    assert t*mass**(4*T) <= (2*tail)**(4*T)
                    counts["nonempty digit tails"] += bool(mass)
    print("full residue scores", dict(counts))


def prescribed_outputs(p, k, r, a, x, y):
    # z = x + a (y-x)/p^r. The two coefficients of lifted inputs
    # in the numerator are units. Hold either lift fixed.
    q, e = p**k, p**r
    base = (e-a)*x+a*y
    g = gcd(q, e)
    if (x-y) % g:
        return set()
    step = q//g
    start = 0 if step == 1 else (base//g)*pow(e//g, -1, step) % step
    return set(range(start, q, step))


def lifts():
    counts = Counter()
    for p, k in ((5, 1), (5, 2), (5, 3), (13, 2)):
        q = p**k
        labels = sorted({0, 1, p % q, q//p, q-1})
        for r in (*range(1, k+2), 3*k+11):
            e = p**r
            for a, x, y in product((1, p+2), labels, labels):
                outputs = prescribed_outputs(p, k, r, a, x, y)
                assert len(outputs) == p**min(r, k)*int((x-y) % p**min(r, k) == 0)
                for c, d in ((e-a, a), (a, e-a)):
                    # Freeze the lift with coefficient d, vary the other.
                    base = (e-a)*x+a*y+q*d*(e//2)
                    if e <= 5000:
                        observed = Counter()
                        for i in range(e):
                            num = base+q*c*i
                            if num % e == 0:
                                observed[num//e % q] += 1
                        assert set(observed) == outputs
                        assert all(count == 1 for count in observed.values())
                        counts["enumerated lift laws"] += 1
                    # At arbitrarily larger powers invert modulo p^r
                    # directly. Every admissible prescribed full output
                    # occurs for one of the p^r possible lifts.
                    inverse = pow(c, -1, e)
                    for z in range(q):
                        rhs = e*z-base
                        assert (rhs % q == 0) == (z in outputs)
                        if rhs % q == 0:
                            i = (rhs//q)*inverse % e
                            assert (base+q*c*i-e*z) % (q*e) == 0
                            counts["legal outputs"] += 1
                        else:
                            counts["impossible outputs"] += 1
                    counts["large power rows"] += e > 5000
    print("prescribed lifts", dict(counts))


def singular():
    # Full residue output while y is fixed. The image is one coset
    # modulo p^s where s=min(k,v_p(1-u)).
    counts = Counter()
    examples = (scores["uniform"](25), scores["make"](25, F(1, 8), 8, mix=True),
                scores["make"](25, F(1, 2), 1),
                scores["make"](25, F(1, 2), 1, endpoint=True))
    for p, k in ((5, 1), (5, 2), (5, 3), (13, 2)):
        q = p**k
        for u in range(1, q):
            if u % p == 0:
                continue
            mult = gcd(1-u, q)
            for y in (0, 1, q//p, q-1):
                z = [((1-u)*x+u*y) % q for x in range(q)]
                observed = Counter(z)
                assert set(observed) == set(range(y % mult, q, mult))
                assert all(n == mult for n in observed.values())
                assert len({((1-u)*y+u*x) % q for x in range(q)}) == q
                counts["affine rows"] += 1
                counts["singular nonconstant"] += 1 < mult < q
                counts["constant"] += mult == q
                if q == 25:
                    other = pow(u, -1, q)
                    z2 = [((1-other)*x+other*y) % q for x in range(q)]
                    for s, w in product(examples, repeat=2):
                        mean = sum(s.f[x]*w.w[z[x]]/s.w[x] for x in range(q))
                        assert mean <= mult
                        counts["score ratios"] += 1
                        if mult == 1:
                            continue
                        # Couple both input coordinates by equality.
                        # Test the amount recovered above a singularity
                        # and the resulting thresholded, capped loss.
                        cost = F(0)
                        for x, fx in enumerate(s.f):
                            r1 = w.w[z[x]]/s.w[x]
                            r2 = w.w[z2[x]]/s.w[x]
                            phi = (2+r1+r2)/4  # exp(Phi)
                            recovered = max(F(1), phi/mult)
                            counts["positive recoveries"] += fx > 0 and recovered > 1
                            cost += fx*recovered
                            d = max(r1, r2)
                            for b in (3, 5, 23):
                                loss = min(mult, d) if d >= b else F(1)
                                assert phi/recovered <= b*loss
                                rounded = next(j for j in range(T+1) if p**j >= loss)
                                assert p**rounded <= mult and rounded <= T
                        assert cost <= 2
                        counts["recovered means"] += 1
    assert all(counts.values())
    print("affine multiplicities", dict(counts))

def penalty(sx, sz, e, b):
    # e=p^r and b=exp(B). Return exp(g_z) with the cutoff and cap.
    return F(1) if sz < b*sx else min(F(e), sz/sx)


def discounts():
    # Test (4) before taking the geometric sum and each direction
    # of the one-fixed-label integral. All sums use prescribed outputs.
    p, k = 5, 2
    laws = list(family(p, k))
    counts = Counter()
    choices = ((1, 4, 5), (4, 1, 4), (2, 6, 1), (0, 3, 6), (6, 5, 6))
    for i, j, l in choices:
        f, g, h = laws[i], laws[j], laws[l]
        for b, r in product((3, 5, 23), (1, 2, 3, 11)):
            e = p**r
            fixed_x, fixed_y = Counter(), Counter()
            for x, (fx, sx) in f.items():
                for y, (fy, sy) in g.items():
                    out = prescribed_outputs(p, k, r, 2, x, y)
                    total = F(0)
                    a = max(F(1), sx/sy)  # exp(a_pi)
                    for z in out & h.keys():
                        sz = h[z][1]
                        gain = penalty(sx, sz, e, b)
                        counts["capped"] += gain == e
                        counts["intermediate"] += 1 < gain < e
                        counts["below cutoff"] += gain == 1
                        if gain != e:
                            assert 1/gain <= b*sx/sz
                        # Thresholding is monotone, so the same maximum
                        # identity holds even at a jump or saturation.
                        assert max(gain, penalty(sy, sz, e, b)) == penalty(min(sx, sy), sz, e, b)
                        total += 1/(e*gain)
                    assert total <= 1
                    agree = int((x-y) % p**min(k, r) == 0)
                    assert total/a <= agree*(1+b)*min(1, min(sx, sy)/e)
                    fixed_y[y] += fx*total
                    fixed_x[x] += fy*total/a
                    counts["two fixed"] += 1
                    counts["nonzero with extra tilt"] += a > 1 and total > 0
            assert max(fixed_y.values()) <= F(1+6*b, e)
            assert max(fixed_x.values()) <= F(1+6*b, e)
            counts["one fixed"] += len(f)+len(g)
    assert all(counts.values())
    print("discounted lift integrals", dict(counts))


if __name__ == "__main__":
    increments()
    overlaps()
    minimum_test()
    score_bounds()
    lifts()
    singular()
    discounts()
