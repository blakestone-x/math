"""Calculate the Bernoulli exponent by enumerating all noise triples.
At q >=1000, clocks at distance >.9 from their true vertex are omitted.
The cost in mean TV is bounded by q exp(-.9 q) at lambda = q^2.
"""

from itertools import product
from collections import defaultdict
from scipy.integrate import quad
import math

I = 0.5 * ((2 - 2 * math.log(2)) ** 2 + 4 - math.pi**2 / 3)


def exponent(q, p):
    law = defaultdict(float)
    for a, b, c in product(range(2), repeat=3):
        n = a + b + c
        law[b - a, c - b] += p**n * (1 - p) ** (3 - n)

    def integrand(u):
        s = u / q
        # Density in the triangle at v from each of the seven vertices.
        # Measure in u is lambda*s/q = u times the density.
        f = math.exp(-u) / (1 + math.sqrt(-math.expm1(-u)))
        val = 0
        for v in law:
            rates = {
                w: prob / (s + sum(v) - sum(w)) if w != v else prob / s
                for w, prob in law.items()
                if w[0] <= v[0] and w[1] <= v[1]
            }
            mass = sum(rates.values())
            deficit = (
                2
                * (rates[v] / mass)
                * sum(wt / mass for w, wt in rates.items() if w != v)
                * f
            )
            val += u * mass * deficit / (1 + math.sqrt(1 - deficit))
        return val

    return quad(
        integrand, 0.0, 90.0, points=[0.001, 0.01, 0.1, 1.0, 10.0], epsabs=1e-11
    )[0]


if __name__ == "__main__":
    # beta=1 transition. Independent evaluation by the limiting profile.
    def integrand(u):
        b = 2 * u / (1 + u) ** 2 * (1 - math.sqrt(-math.expm1(-u)))
        return (1 + u) * b / (1 + math.sqrt(1 - b))

    F1 = quad(integrand, 0.0, 90.0)[0] / I
    print("p=lambda^(-a), q=sqrt(lambda), exponent in units I")
    print("a q=1e3 q=1e6 q=1e12 q=1e24 limit")
    for a, limit in [(1 / 8, 2), (0.25, 1 + F1), (0.375, 1), (0.5, F1), (0.625, 0)]:
        row = [exponent(q, q ** (-2 * a)) / I for q in (1e3, 1e6, 1e12, 1e24)]
        print(a, *(f"{x:.9f}" for x in row + [limit]))
        assert abs(row[-1] - limit) < 1e-4
