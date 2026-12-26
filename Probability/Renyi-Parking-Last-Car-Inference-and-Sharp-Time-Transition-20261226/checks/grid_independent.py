"""Independent order-cone asymptotics and mean raw intensity checks.
Needs NumPy and mpmath.
"""

from fractions import Fraction as F
from itertools import product, permutations
import numpy as np
import math


def test_gap_cases(n):
    V = tuple(range(n))
    masks = range(1, 1 << n)
    adj = tuple((i, i + 1) for i in range(n - 1))
    # Enumerate chronological cones independently of the peak selection rule.
    perms = []
    for order in permutations(V):
        mask = (1 << n) - 1
        peaks = 0
        pending = []
        for x in order:
            pending.append(mask)
            mask ^= 1 << x
            if mask & (5 << x >> 1) == 0:
                peaks |= 1 << x
        perms.append((pending, peaks))
    validated = 0
    for b in product(range(3), repeat=n + 1):
        a = [min(b[i], b[i + 1]) for i in V]
        I = sum((1 << i) for i in V if a[i])
        if not I:
            continue
        coeff = [1 + i % 3 for i in range(n + 1)]
        d = [sum(coeff[j] for j in (i, i + 1) if b[j] == a[i]) for i in V]
        penalties = [5 - coeff[i] if b[i] == 0 else 5 for i in range(1, n)]

        def subset(mask):
            return [i for i in V if mask >> i & 1]

        # Leading power and coefficient of the reciprocal hazard for each pending set.
        field = {}
        for mask in masks:
            sites = subset(mask)
            edges = sum(penalties[i] for i, j in adj if mask >> i & 3 == 3)
            exponent = 0 if edges else min(a[i] for i in sites)
            coefficient = edges + sum(d[i] for i in sites if a[i] == exponent)
            field[mask] = (exponent, F(5, coefficient))
        leading = -1
        c = {}
        for pending, peaks in perms:
            e = sum(field[mask][0] for mask in pending)
            if e < leading:
                continue
            if e > leading:
                leading = e
                c = {}
            prob = math.prod(field[mask][1] for mask in pending)
            c[peaks & I] = c.get(peaks & I, 0) + prob
        # Independently predict the powers from path independent sets.
        weights = {
            S: sum(a[i] for i in subset(S))
            for S in masks
            if S & I == S and S & (S >> 1) == 0
        }
        assert max(weights.values()) == leading
        assert set(c) == {S for S in weights if weights[S] == leading}
        # On the complement of each optimum, check the reduced energy integral.
        for S in c:
            others = [i for i in V if S >> i & 1 == 0]

            def hazard(u):
                return sum(d[i] for i in u if not a[i]) + sum(
                    penalties[i]
                    for i, j in adj
                    if (i in u and j in u)
                    or (i in u and S >> j & 1)
                    or (j in u and S >> i & 1)
                )

            integral = sum(
                math.prod(F(5, hazard(order[j:])) for j in range(len(order)))
                for order in permutations(others)
            )
            assert c[S] == integral * math.prod(F(5, d[i]) for i in subset(S)), (
                b,
                S,
                c[S],
                integral,
            )
        validated += 1
    print(
        "leading exponents and probabilities",
        n,
        validated,
        "of",
        3 ** (n + 1),
        "eligible patterns",
    )


for n in range(1, 7):
    test_gap_cases(n)
# Direct first-split recurrences for the mean intensity, checked against quadrature.
slopes = {}
for k in [2, 3, 5]:
    n = 9000
    A = np.zeros(n + 1)
    A[0] = 1
    sa = sm = 0
    E = np.zeros(n + 1)
    for j in range(k, n + 1):
        q = j - k
        sa += A[q]
        sm += E[q]
        A[j] = sa / (q + 1)
        E[j] = (2 * sm + np.dot(A[: q + 1], A[q::-1])) / (q + 1)
    slopes[k] = 2 * k * (E[n] - E[n // 2]) / n
    print(
        "mesh",
        k,
        "intensity",
        round(E[n] / (n / k), 12),
        "boundary-cancelled",
        round(slopes[k], 12),
        "kinetic",
        round(k * math.exp(-2 * sum(1 / i for i in range(1, k))), 12),
    )
print("dimer target", 1 - 13 * math.exp(-2) / 3)
import mpmath as mp

mp.mp.dps = 30
for k in (2, 3, 5):
    h = mp.harmonic(k - 1)
    P = lambda x: sum(x**i / i for i in range(1, k))
    U = lambda x: (1 - x) * mp.exp(P(x)) + x ** (k - 1) * mp.quad(
        lambda y: mp.exp(P(y)), [0, x]
    )
    m = k * mp.exp(-2 * h) * mp.quad(lambda x: U(x) ** 2, [0, 1])
    assert abs(slopes[k] - float(m)) < 1e-12
    print("quadrature", k, m)
