"""Quadrature of the success probability of the minimum noisy sum.
This is a particular decision, not necessarily optimal at finite scale.
"""

import math
import numpy as np
from scipy.special import ndtr, roots_laguerre, roots_genlaguerre
from scipy.optimize import brentq


def score(lam, normal, n=80):
    # y=1/(winning time), z=(winning rate)/y. Use integral variable
    # u=lambda*H(b) for H the integrated CDF of the error difference.
    if normal:

        def pdf(b):
            return np.exp(-b * b / 4) / (2 * math.sqrt(math.pi))

        def cdf(b):
            return ndtr(b / math.sqrt(2))

        def H(b):
            return b * cdf(b) + 2 * pdf(b)

        def inv(v):
            return brentq(lambda b: H(b) - v, -30.0, v + 4.0)

    else:

        def pdf(b):
            return np.maximum(1 - np.abs(b), 0)

        def cdf(b):
            return np.where(
                b < 0,
                0.5 * np.maximum(b + 1, 0) ** 2,
                1 - 0.5 * np.maximum(1 - b, 0) ** 2,
            )

        def H(b):
            return b + max(1 - b, 0) ** 3 / 6 if b > 0 else max(1 + b, 0) ** 3 / 6

        def inv(v):
            if v < 1 / 6:
                return (6 * v) ** (1 / 3) - 1
            return brentq(lambda b: H(b) - v, -1.0, v + 2.0)

    y, w = roots_laguerre(n)
    z, q = roots_genlaguerre(n, 1.0)
    total = 0.0
    u_nodes, u_weights = (y, w) if normal else roots_genlaguerre(n, -1 / 3)
    for u, weight in zip(u_nodes, u_weights):
        if not normal:
            weight *= u ** (1 / 3)
        b = inv(u / lam)
        correction = y * (cdf(b - y[:, None] * y / lam) @ w)
        numer = pdf(b - y[:, None] * z / lam) @ q
        total += weight * np.dot(w * np.exp(correction), numer) / (lam * cdf(b))
    return total


if __name__ == "__main__":
    print("sensor lambda coarse_asymptote min_sum_score_48 min_sum_score_96 ratio")
    for normal in (False, True):
        for lam in (100, 10000, 1e8, 1e14, 1e22):
            base = (
                math.sqrt(math.log(lam)) / lam
                if normal
                else (6 / lam) ** (2 / 3) * math.gamma(2 / 3) / 3
            )
            a, b = [score(lam, normal, n) for n in (48, 96)]
            print(
                "Gaussian" if normal else "uniform",
                lam,
                *(f"{x:.7g}" for x in (base, a, b, b / base)),
            )
            assert abs(a - b) < 0.02 * base
