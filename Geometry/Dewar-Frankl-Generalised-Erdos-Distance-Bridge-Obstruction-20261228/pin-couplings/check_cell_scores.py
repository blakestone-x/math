"""Exact finite diagnostics for cell-scores.md. Python 3.10+, assertions on.

For rho=m/(m+1), represent an entry z by its rational mth root r.
Then z^b=r^(m+1). All comparisons with N^rho use integer powers.
"""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Run without -O")


def nonnegative(a, b, n, m):
    """Exact sign test for a + b*n^(m/(m+1))."""
    if b == 0:
        return a >= 0
    if b > 0:
        return a >= 0 or b**(m+1)*n**m >= (-a)**(m+1)
    return a > 0 and a**(m+1) >= (-b)**(m+1)*n**m


def functional(n, m, roots):
    # F_C = a + d*n^rho. Entries missing from roots have value zero.
    b = F(m+1, m)
    a = d = F(0)
    low = min(roots) if len(roots) == n else F(0)
    for r in roots:
        if n*r**(m+1) <= 1:
            a += r**(m+1)
        else:
            a += (1-b)/n
            d += b*r**m/n
    return a, d-low**m/10


def cells(p, k, m, law):
    # Only nonempty cells are required. All other constraints read 0 <= .9.
    out = {}
    for j in range(k+1):
        bins = defaultdict(list)
        for i, r in law.items():
            assert 0 <= i < p**k and r > 0
            bins[i % p**j].append(r)
        for a, roots in bins.items():
            out[j, a] = functional(p**(k-j), m, roots)
    return out


def feasible(p, k, m, law):
    assert sum(r**(m+1) for r in law.values()) <= 1
    vals = cells(p, k, m, law)
    for (j, _), (a, b) in vals.items():
        assert nonnegative(F(9, 10)-a, -b, p**(k-j), m)
    return vals


def perturbations():
    increases = direct = constraints = 0
    for p, k, m in ((5, 2, 1), (5, 37, 1), (13, 4, 1),
                    (5, 3, 2), (5, 8, 3), (13, 51, 7)):
        b = F(m+1, m)
        assert (10*b/9)**(m+1) <= p
        digits = m+1
        # Uniform on one cell, or on one atom. Include a nonsaturated
        # example and perturb both inside and outside the original cell.
        base = {0: F(1)}
        laws = [base, {0: F(1, 2), 1: F(1, 2), p: F(1, 4)}]
        if p**digits <= 1000:
            laws.append({j*p**(k-digits): F(1, p) for j in range(p**digits)})
        for law in laws:
            old = feasible(p, k, m, law)
            for i, h in product((0, 1, p**(k-1)), (F(1, 97), F(2, 3), F(2))):
                a = law.get(i, F(0))
                r = a+h
                delta = r**(m+1)-a**(m+1)
                scale = 1/(1+10*delta/9)
                assert 0 < scale < 1 and scale*(F(9, 10)+delta) == F(9, 10)
                assert scale*(1+delta) <= 1
                changed = {**law, i: r}
                for key, (x, y) in cells(p, k, m, changed).items():
                    n = p**(k-key[0])
                    u, v = old.get(key, (0, 0))
                    assert nonnegative(delta+u-x, v-y, n, m)
                    # Upper bound from convexity after scaling the vector.
                    assert nonnegative(F(9, 10)-scale*x, -scale*y, n, m)
                    constraints += 1
                if m == 1:
                    feasible(p, k, m, {j: scale*z for j, z in changed.items()})
                    direct += 1
                increases += 1
    print("one-entry perturbations", increases, "cell increments", constraints,
          "direct rescaling checks", direct)


def raw_tilt():
    # For a uniform input with one digit excluded, the naive competitor
    # is uniform on the survivors. The clipped expectation is
    # (p/(p-1))^rho > 1+rho/p. Check by clearing the radical.
    # For the constrained scores, uniform z is optimal for both laws.
    # Indeed avg z' (normalized) <= 1-(1-min)/(10b) by the tangent at 1.
    # Removing mass q <= 1/(10b) from the uniform law and renormalizing
    # leaves a mean <=1. This certifies the directional derivative.
    examples = 0
    for p, m in product((29, 101, 1009), (1, 2, 3, 7, 15)):
        b, rho = F(m+1, m), F(m, m+1)
        assert (10*b/9)**(m+1) <= p
        assert F(p, p-1)**m > (1+rho/p)**(m+1)
        q = F(1, p)
        assert q <= 1/(10*b)
        for low in (F(0), F(1, 4), F(9, 10), F(1)):
            top = (1-(1-low)/(10*b)-q*low)/(1-q)
            assert top <= 1
        # No excess after clipping with the common optimizer.
        assert (1-q)*F(p, p-1) == 1
        examples += 1
    print("raw tilt counterexamples", examples, "repaired means all 1")


def optimizers(p):
    # Certified examples at rho=1/2 on a p^2 cell. Return (f,z).
    n = p*p
    u = [F(1, n)]*n
    uniform = [F(1, p)]*n
    yield u, uniform
    if p >= 20:
        yield [F(1, n-p) if i % p else F(0) for i in range(n)], uniform
    for gap in (F(1, 100), F(1, 10)):
        # Active cell constraint, slack norm. The low part includes
        # complete first-digit fibers. Let l=1-gap, h=1+rise be the
        # normalized values. Choose h to make F_C exactly 9/10.
        count = (p//2)*p
        q = F(count, n)
        rise = ((2*q-F(1, 10))*gap-q*gap**2)/(2*(1-q))
        assert rise > 0
        low, high = 1-gap, 1+rise
        assert q*low**2+(1-q)*(2*high-1)-low/10 == F(9, 10)
        assert q*low**2+(1-q)*high**2 < 1
        norm = [low if i % p < p//2 else high for i in range(n)]
        # The tangent to F_C averages the min over tied low entries.
        # Its coefficients are proportional to these positive numbers.
        # Taking f proportional to z times that tangent certifies
        # E_f z'/z <= 1 for any feasible z', by convexity.
        tan = [2*x-1/(10*q) if x == low else F(2) for x in norm]
        assert min(tan) > 0 and tan.count(2*low-1/(10*q)) == count
        masses = [x*y for x, y in zip(norm, tan)]
        total = sum(masses)
        yield [x/total for x in masses], [x/p for x in norm]


def test_optimizers(p):
    results = list(optimizers(p))
    for f, z in results:
        assert sum(f) == 1 and len(f) == p*p
        assert all(a <= F(20, 9)*b*b for a, b in zip(f, z))
        # Same optimizer in a very deep cell. Ancestor constraints
        # also hold, so the supporting tangent still gives a certificate.
        for k in (2, 9):
            feasible(p, k, 1, {i*p**(k-2): x for i, x in enumerate(z)})
        mean, low = sum(z)/p, min(z)*p
        assert mean <= 1 and low >= 1-20*(1-mean)
        tv = sum(abs(a-F(1, p*p)) for a in f)
        assert tv**10*p <= 1
        assert mean >= (1-tv/2)**2
        assert (max(z)*p-1)**100*p <= 1
    return results


def clipped_transfer():
    counts = Counter()
    for p in (5, 13, 29):
        n = p*p
        laws = test_optimizers(p)
        counts["optimized laws"] += len(laws)
        for (f, z), (_, h) in product(laws, repeat=2):
            # Affine competitors including different digit positions.
            for k, shift in ((1, 0), (2, p//2+1)):
                w = [h[(k*i+shift) % n] for i in range(n)]
                contrib = [a*b/c for a, b, c in zip(f, w, z)]
                mu = sum(contrib)
                assert mu <= 1
                residual = [max(F(0), a-F(1, n)) for a in f]
                error = sum(a*b/c for a, b, c in zip(residual, w, z))
                assert error**2 <= F(20, 9)*sum(residual)
                mean = sum(w)/p
                assert mu <= mean/(min(z)*p)+error
                if mu > 1-F(1, p):
                    assert mean >= (1-F(1, p)-error)*(min(z)*p)
                    counts["high means"] += 1
                floor = max(F(0), 1-20*(1-mean))/(max(z)*p)
                assert all(b >= floor*c for b, c in zip(w, z))

                # Try the same digit, another correlated digit, and an
                # auxiliary core flag. These are direct tests of the
                # row estimate given its conditional-law hypotheses.
                for other, flag in ((False, False), (True, False), (True, True)):
                    a = [F(0)]*p
                    zsum = [F(0)]*p
                    for i in range(n):
                        if flag and i % (2*p) == 0:
                            continue
                        digit = i//p if other else i % p
                        a[digit] += f[i]
                        zsum[digit] += contrib[i]
                    mass, core_sum = sum(a), sum(zsum)
                    assert mass > 0 and core_sum <= 1
                    a = [x/mass for x in a]
                    b = [F(1, p)]*p
                    if flag:
                        b[0] += F(1, 5*p)
                        b[-1] -= F(1, 5*p)

                    def clip(x):
                        return F(1) if x == 1 else min(F(1), F(p-1, p)/(1-x))

                    mult = [clip(x) for x in b]
                    for j in range(p):
                        row = [mult[i]*clip(a[j])*F(p, p-1)*(i != j)
                               for i in range(p)]
                        actual = mu-core_sum+sum(x*y for x, y in zip(row, zsum))
                        assert sum(x*y for x, y in zip(row, a)) <= 1
                        b0 = min(a[j], F(1, p))
                        assert actual-mu <= (b0*core_sum-a[j]*mass*floor)/(1-b0)
                        assert actual <= 1+(1-mass*floor)/(p-1)
                        if mu <= 1-F(1, p):
                            assert actual <= 1
                        counts["transfers"] += 1
                        counts["above one"] += actual > 1
    assert counts["above one"] and counts["high means"]
    print("clipping", dict(counts))


def rotations():
    p, k = 5, 2
    n = p**k
    laws = list(optimizers(p))
    bound = F(20, 9)
    counts = Counter()
    for (f, z), (_, h) in product(laws, repeat=2):
        for u in range(n):
            deg = gcd(u, n)
            for y in (0, 1, 17):
                mean = sum(f[i]*h[(u*i+y) % n]/z[i] for i in range(n))
                assert mean**2 <= bound*deg
                if deg == 1:
                    assert mean <= 1
                counts["singular" if deg > 1 else "permutation"] += 1

        for fixed_pin, r, fixed in product((False, True), (1, 2, 3, 31), (0, 1, 6)):
            e = p**r
            # Full input coordinates coincide on the two sides. Expand
            # by 2/e on one, contract by e/2 on the other. For either
            # fixed label, each allowed full expanding output costs 1/e
            # on the free lifts, including r>k.
            total = F(0)
            for i, mass in enumerate(f):
                x, y = (fixed, i) if fixed_pin else (i, fixed)
                contracted = (x+e*pow(2, -1, n)*(y-x)) % n
                contraction = (h[contracted]/z[i])**2/(e**(1+int(fixed_pin)))
                outputs = [a for a in range(n) if (e*(a-x)-2*(y-x)) % n == 0]
                assert len(outputs) == gcd(n, e)*int((x-y) % gcd(n, e) == 0)
                for a in outputs:
                    # exp(-G) for the scores multiplied by b=2.
                    expansion = (h[a]/z[i])**2
                    total += mass*max(F(1, e), expansion, contraction)/e
                    counts["lift values"] += 1
            assert total <= (1+2*bound)/e
            counts["changes"] += 1
            counts["beyond k"] += r > k
    print("rotation bounds", dict(counts))


if __name__ == "__main__":
    perturbations()
    raw_tilt()
    clipped_transfer()
    rotations()
