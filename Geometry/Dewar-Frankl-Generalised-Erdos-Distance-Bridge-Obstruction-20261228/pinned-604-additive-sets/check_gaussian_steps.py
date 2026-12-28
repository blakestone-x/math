"""Exact finite diagnostics for gaussian-steps.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def mul(x, y):
    a, b = x
    c, d = y
    return a*c-b*d, a*d+b*c


def power(x, n):
    z = 1, 0
    for _ in range(n):
        z = mul(z, x)
    return z


def bar(x):
    return x[0], -x[1]


def norm(x):
    return mul(x, bar(x))[0]


def projection(pi, exponent):
    # Horizontal residues represent the Gaussian quotient by (pi^exponent).
    q = norm(pi)**exponent
    a, b = power(pi, exponent)
    root = (-a * pow(b, -1, q)) % q
    assert (root*root+1) % q == 0

    def project(z):
        return (z[0] + z[1]*root) % q

    assert project((a, b)) == 0
    assert gcd(project(bar(pi)), q) == 1
    return project


def lift_checks():
    cases = 0
    losses = Counter()
    # The steps include inert numerators and denominators, and powers
    # at both conjugates. Orient so beta carries the expanding side.
    for pi in [(2, 1), (2, -1), (3, 2), (3, -2)]:
        p = norm(pi)
        for r in range(1, 4 if p == 5 else 3):
            beta = power(pi, r)
            q = norm(beta)
            for k in range(3):
                mod = p**(k+r)
                project = projection(pi, k+r)
                # alpha=bar(beta), so q*u=bar(beta)^2.
                b = project(mul(bar(beta), bar(beta)))
                a = (q-b) % mod
                assert gcd(a*b, mod) == 1
                for e, f in product(range(3), repeat=2):
                    gi = mul(power(pi, e), mul(bar(pi), (3, 0)))
                    gj = mul(power(pi, f), (7, 0))
                    i = project(gi)*pow(11, -1, mod) % mod
                    j = project(gj)*pow(3, -1, mod) % mod
                    # Sample the two actual lifts before checking integrality.
                    linear = Counter((a*i*s+b*j*t) % q
                                     for s, t in product(range(q), repeat=2))
                    loss = p**min(r, e, f)
                    assert set(linear) == set(range(0, q, loss))
                    assert set(linear.values()) == {q*loss}
                    losses[loss] += 1
                    for x, y in [(0, 0), (1, 1), (1, 2), (3, 3+p**k)]:
                        c = (a*x+b*y) % mod
                        physical = Counter()
                        haar = Counter()
                        for v in range(q):
                            output = (c+p**k*v) % mod
                            if output % q == 0:
                                digit = output//q
                                physical[digit] += linear[v]
                                haar[digit] += q
                        assert all(physical[u] <= loss*haar[u] for u in physical)
                        if min(e, f) == 0:
                            assert physical == haar
                        cases += 1
    print("lift cases", cases, "indices", dict(sorted(losses.items())))


def congruence_checks():
    # Use two different split prime norms, with possible cancellation
    # separately in the two coefficients of the congruence.
    pi, rho = (2, 1), (3, 2)
    cases = 0
    for beta in [mul(pi, rho), power(pi, 3)]:
        q = norm(beta)
        project = projection(beta, 1)
        alpha = project(bar(beta))
        for x, y in product([(1, 0), pi, rho, mul(pi, rho), power(pi, 2)],
                            repeat=2):
            a, b = -alpha*project(x) % q, alpha*project(y) % q
            common = gcd(a, b, q)
            index = q//common
            hits = Counter((a*s+b*t) % q for s, t in product(range(q), repeat=2))
            assert len(hits) == index and set(hits.values()) == {q*common}
            # For a fixed compatible constant, project to the second
            # input and then count the first-input fibers, as in §5.
            first = Counter(t for s, t in product(range(q), repeat=2)
                            if (a*s+b*t) % q == 0)
            h = gcd(a//common, index)
            assert set(first) == set(range(0, q, h))
            assert set(first.values()) == {common*h}
            if beta == mul(pi, rho) and (x, y) == (pi, rho):
                assert index == q and gcd(a, q) > 1 and gcd(b, q) > 1
            cases += 1
    print("joint Gaussian congruences", cases)

    # A target step beta alone can absorb the full denominator. With
    # the pin step 1, the output is integral exactly when beta divides s.
    M = 41
    per_pin = []
    for r in range(1, 4):
        beta = power(pi, r)
        q = norm(beta)
        project = projection(pi, r)
        grid = list(product(range(M), repeat=2))
        pins = [s for s in grid if project(s) == 0]
        assert pins[0] == (0, 0)
        for s in grid:
            d = mul(s, bar(beta))
            assert (project(d) == 0) == (project(s) == 0)
        assert len(pins) <= 4*(1+Fraction(M*M, q))
        per_pin.append((q, M*M, len(pins)))
    print("denominator, targets at pin zero, eligible pins out of 1681", per_pin)


def colors():
    # A frequent common prime is removed before the independent coloring.
    # Large exponents are data only at the removed prime.
    support = [set(z) for z in [(5,), (5, 13), (5, 17), (5, 29),
                                 (5, 13, 37), (5, 41), (5,), (5, 53)]]
    size = len(support)
    J = max(map(len, support))
    remaining = set.union(*support)
    freq = {p: sum(p in a for a in support) for p in remaining}
    assert sum(bool(a & b) for a, b in product(support, repeat=2))*2 >= size**2
    p = max(freq, key=freq.get)
    assert p == 5 and freq[p]*2*J >= size
    remaining.remove(p)
    residual = [a-{p} for a in support]
    # An empty set takes its own color, encoded by a private negative index.
    sets = [a or {-i-1} for i, a in enumerate(residual)]
    coins = sorted(set.union(*sets))
    disjoint = sum(not a & b for a, b in product(sets, repeat=2))
    expectation = sum((Fraction(1, 2**(len(a)+len(b))) for a, b
                       in product(sets, repeat=2) if not a & b), Fraction())
    observed = []
    for values in product((0, 1), repeat=len(coins)):
        assignment = dict(zip(coins, values))
        red = [i for i, a in enumerate(sets) if all(assignment[j] for j in a)]
        blue = [i for i, a in enumerate(sets) if not any(assignment[j] for j in a)]
        assert all(not residual[i] & residual[j] for i, j in product(red, blue))
        observed.append(len(red)*len(blue))
    assert sum(observed) == expectation*len(observed)
    assert max(observed) >= expectation >= Fraction(disjoint, 2**(2*J))

    # Check the two-color cut lemma on all tables of integer masses
    # through 8 for thresholds of 1, 2, 3 and 4.
    tables = 0
    for a, b, c, d in product(range(9), repeat=4):
        for eta in range(1, 5):
            if min(a+b, c+d, a+c, b+d) < 2*eta:
                continue
            assert max(min(a, d), min(b, c)) >= eta
            tables += 1
    print("colored pairs mean", expectation, "maximum", max(observed),
          "cut tables", tables)


def order_checks():
    counts = Counter()
    for k in range(4):
        for pin, first, second in product([False, True], repeat=3):
            if pin and (first or second):
                continue  # opposite colors have disjoint step support

            def choices(step):
                for a, b in product(range(-k, 7), repeat=2):
                    for test_one in (False, True):
                        if test_one and a >= 0:
                            continue
                        if pin or step:
                            if max(a, b) > 0:
                                continue  # both restrictions (6)
                        elif not test_one:
                            if a > 0 or (a < 0 and b > 0):
                                continue  # ordinary test 2
                        yield a, b, test_one

            for (a, b, test), (c, d, _) in product(choices(first), choices(second)):
                if a+b != c+d or a == c:
                    continue
                assert min(a, c) < 0 and k > 0
                if abs(a-c) == 1 and b > d and not test:
                    assert a < 0 and d < 0
                    counts["second expanding first powers"] += 1
                counts["changed pairs"] += 1
    print("order checks", dict(counts))


def excess_checks():
    # A local minimum may come from the step even at an inert prime
    # or be negative. Test the first-coordinate bound in the split model.
    p, M = 5, 43
    count = 0
    for a, g in product(range(-2, 4), repeat=2):
        base = min(a, g)
        for j in range(1, 5):
            for offset in (1, 2, 7):
                hits = [s for s in range(M)
                        if (p**(a-base)*offset+p**(g-base)*s) % p**j == 0]
                assert len(hits) <= 1+M//p**j
                if a < g:
                    assert not hits
                count += 1
    print("minimum and excess checks", count)


if __name__ == "__main__":
    colors()
    lift_checks()
    congruence_checks()
    order_checks()
    excess_checks()
