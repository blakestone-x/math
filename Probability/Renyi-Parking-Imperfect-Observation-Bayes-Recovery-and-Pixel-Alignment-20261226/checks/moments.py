"""Second moment identity behind the optimal TV action at a jump.
Test an active vertex with qp_v=sqrt(q), R_v(s)=1/(1+s), z=1.
Here the window 0<u<16 is part of the finite experiment being tested.
"""

import math
import numpy as np
from scipy.integrate import quad


def test(q, seed, n=6000):
    rng = np.random.default_rng(seed)
    beta = math.sqrt(q)
    # Thin a constant rate beta+16 process in each of n triangles.
    counts = rng.poisson((beta + 16) * 16, size=n)
    idx = np.repeat(np.arange(n), counts)
    u = rng.uniform(0, 16, size=len(idx))
    other = u / (1 + u / q)
    mask = rng.uniform(0, beta + 16, size=len(u)) < beta + other
    idx, u, other = idx[mask], u[mask], other[mask]
    e = other / (beta + other)
    h = -np.expm1(-u)
    empty = rng.random(len(h)) < h
    for j in (1, 2, 4):
        logfactor = np.log1p(e * (empty * h ** (j - 1) - 1))
        data = np.exp(np.bincount(idx, weights=logfactor, minlength=n))

        def one(u):
            return u / (1 + u / q) * ((-math.expm1(-u)) ** j - 1)

        def extra(u):
            h = -math.expm1(-u)
            r = u / (1 + u / q)
            return r * r / (beta + r) * (1 - 2 * h**j + h ** (2 * j - 1))

        mean = math.exp(quad(one, 0, 16)[0])
        var = mean**2 * math.expm1(quad(extra, 0, 16)[0])
        print(q, j, *(f"{x:.7f}" for x in (data.mean(), mean, data.var(ddof=1), var)))
        for x, target in ((data, mean), ((data - mean) ** 2, var)):
            assert abs(x.mean() - target) < 6 * x.std(ddof=1) / math.sqrt(n)


if __name__ == "__main__":
    print("q j sampled_mean predicted_mean sampled_variance predicted_variance")
    for q in (25, 100, 400, 1600):
        test(q, 9993 + q)
