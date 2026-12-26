"""Poisson limit for discrete errors. Deterministic quadrature after
replacing clocks farther than .9 from their true vertex by empty atoms.
The omitted-clock probability is at most lambda exp(-.9 q)/q.
"""

from collections import Counter
from fractions import Fraction
from itertools import product
import math
from scipy.integrate import quad

D = Counter((b - a, c - b) for a, b, c in product((0, 1), repeat=3))
D = {v: Fraction(n, 8) for v, n in D.items()}


def competitors(v):
    return [
        (sum(v) - sum(w), pw)
        for w, pw in D.items()
        if w != v and v[0] >= w[0] and v[1] >= w[1]
    ]


coef = sum(pw / k for v in D for k, pw in competitors(v))
assert coef == Fraction(3, 2)
integral = 0.5 * ((2 - 2 * math.log(2)) ** 2 + 4 - math.pi**2 / 3)


def metrics(lam, z):
    q = z * math.sqrt(lam)

    def integrand(u, which):
        s = u / q
        alive = math.exp(-u)
        f = alive / (1 + math.sqrt(-math.expm1(-u)))
        total = 0.0
        for v, pv in D.items():
            p = float(pv)
            w = s * sum(float(a) / (s + k) for k, a in competitors(v))
            e = w / (p + w)
            h = 2 * e * (1 - e) * f
            lg = math.log1p(-e)
            total += (
                (p + w) * h / (1 + math.sqrt(1 - h)),
                w * alive,
                p * alive * lg,
                p * alive * lg * lg,
            )[which]
        return total * lam / q

    hh, tv, mean, var = [
        quad(integrand, 0, min(0.9 * q, 90), args=(j,), epsabs=1e-10)[0]
        for j in range(4)
    ]
    return (
        math.exp(-hh),
        1 - math.exp(-tv),
        mean,
        math.sqrt(var),
        lam * math.exp(-0.9 * q) / q,
    )


if __name__ == "__main__":
    print("coefficient", coef, "integral", round(integral, 12))
    print("z lambda affinity TV_of_reference mean_logW sd_logW omitted_clock_bound")
    for z in (0.5, 1, 2):
        c = float(coef) / z**2
        for lam in (1e4, 1e6, 1e8, 1e10):
            vals = metrics(lam, z)
            print(z, int(lam), *(f"{a:.8g}" for a in vals))
        print(
            z,
            "limit",
            *(
                f"{a:.8g}"
                for a in (math.exp(-c * integral), 1 - math.exp(-c), -c, 0, 0)
            ),
        )
        assert (
            abs(vals[0] - math.exp(-c * integral)) < 0.001
            and abs(vals[1] - (1 - math.exp(-c))) < 0.001
        )
    # Independent finite-lambda prediction for the statistic in atoms.cpp.
    # The square root is the affinity of one specific action. At finite
    # lambda this can differ from optimal Hellinger affinity.
    print("lambda z E_product E_sqrt_product")
    for lam in (100, 400):
        for z in (0.5, 1, 2):

            def rate(x):
                return (
                    lam
                    * x
                    * sum(float(a) / (x + k) for v in D for k, a in competitors(v))
                )

            def pred(power):
                return math.exp(
                    -quad(
                        lambda x: rate(x)
                        * (1 - (-math.expm1(-x * z * math.sqrt(lam))) ** power),
                        0,
                        0.9,
                    )[0]
                )

            print(lam, z, round(pred(1.0), 7), round(pred(0.5), 7))
