"""Post-simulation diagnostic. The rate is exact on the infinite line.
The creator void approximation has an asymptotic error bound in the paper.
These numerical evaluations and the chosen holdout threshold use floating point."""

from mpmath import mp

mp.dps = 28
c = mp.exp(-2 * mp.euler)


def F(s):
    return c * mp.exp(-2 * mp.e1(s)) / (s * s)


def tiny_rate(y):
    # 2 integral of F(s)*(1-exp(-s*y)). Subtract c/s^2 for s >= 1.
    f = lambda s: -mp.expm1(-s * y)
    return 2 * (
        mp.quad(lambda s: F(s) * f(s), [0, 1])
        + mp.quad(lambda s: (F(s) - c / s**2) * f(s), [1, 3, 10, 100])
        + c * (f(1) + y * mp.e1(y))
    )


B = mp.quad(lambda s: s * F(s), [0, 1]) + mp.quad(
    lambda s: s * F(s) - c / s, [1, 3, 10, 100]
)
print("single gap additive term", mp.nstr(1 - mp.euler + B / c, 12))
print("L, mean gaps, gap heuristic, mean creating cars, corrected heuristic")
for L in (256, 2048, 8192, 10**6, 10**12, 10**100):
    y = 1 / (2 * c * L * mp.log(L))
    mean = L * tiny_rate(y)
    clusters = L * tiny_rate(2 * y) / 2
    print(
        L if L < 10**20 else "10^100",
        *[
            mp.nstr(z, 10)
            for z in (mean, 1 - mp.exp(-mean), clusters, 1 - mp.exp(-clusters))
        ]
    )

y = mp.findroot(
    lambda w: 4096 * tiny_rate(2 * w) / 2 - 1, (mp.mpf("0.000025"), mp.mpf("0.00005"))
)
print(
    "holdout threshold", mp.nstr(y, 18), "mean gaps", mp.nstr(4096 * tiny_rate(y), 12)
)
