"""Numerical Bayes calculation in the rounded Poisson experiment.
All reported decimals here are numerical estimates, not interval enclosures.
"""

import math
import numpy as np
from scipy.special import roots_legendre
from scipy.optimize import brentq


def pmark(s, i, j, theta):
    """Joint rounding probability given s and uniform split. Integrate in phase.
    Phase z is restricted by i+j. The allowed first slack is the intersection
    of (0,s) with (i-theta-z,i+1-theta-z).
    """
    q = i + j - 2 * theta - s
    lo = np.maximum(q, 0)
    hi = np.minimum(q + 1, 1)

    def primitive(z):
        return (np.maximum(z, 0) ** 2 - np.maximum(z - 1, 0) ** 2) * 0.5

    def difference(z):
        return primitive(z + s) - primitive(z)

    value = (difference(hi - i + theta) - difference(lo - i + theta)) / s
    return np.where(hi > lo, np.maximum(0, value), 0)


def law(i, j, theta, order=32):
    lo = max(0.0, i + j - 2 * theta - 1)
    hi = i + j - 2 * theta + 1
    if hi <= 0:
        return None
    breaks = {lo, hi}
    for b in [i - theta, j - theta, i + j - 2 * theta]:
        breaks.update(x for x in (b - 1, b, b + 1) if lo < x < hi)
    a, w = roots_legendre(order)
    a = (a + 1) * 0.5
    w = w * 0.5
    nodes = []
    weights = []
    for l, h in zip(sorted(breaks), sorted(breaks)[1:]):
        if h - l < 1e-11:
            continue
        if l == 0:
            s = h * a**4
            v = 4 * h * w * a**3
        else:
            s = l + (h - l) * a
            v = w * (h - l)
        nodes.extend(s)
        weights.extend(v * pmark(s, i, j, theta))
    s = np.array(nodes)
    p = np.array(weights)
    m = p.sum()
    if m < 1e-13:
        return None
    return s, p / m, m


def setup(theta, cap, order):
    rows = []
    for n in range(cap + 1):
        # Endpoints may be special. All i,j>=2 give identical kernels.
        for i in range(min(n // 2, 2) + 1):
            j = n - i
            result = law(i, j, theta, order)
            if result is None:
                continue
            s, p, m = result
            num = n - 3 if i == 2 else 1 + (j != i)
            assert num >= 1
            rows.append((n, i, j, s, p, num * m))
    # Triangular marginal and total mark mass through cap.
    assert abs(sum(row[-1] for row in rows) - (cap + 0.5 - 2 * theta)) < 1e-8
    return rows


def affinity(theta, cap=256, order=40):
    total = 0.0
    for _, _, _, s, p, m in setup(theta, cap, order):
        a = s[:, None]
        total += m * (1 - math.sqrt(p @ (2 * np.sqrt(a * s) / (a + s)) @ p))
    return total


def functions(rows):
    # Quadrature in log(d*T), using Gauss nodes in short panels.
    a, w = roots_legendre(10)
    z = (np.arange(-16, 22, 2)[:, None] + 1 + a).ravel()
    weights = np.tile(w, 19)
    t = np.exp(z)
    logs = []
    odds = []
    for _, _, _, s, p, m in rows:
        x = s[:, None] * t
        cdf = p @ (-np.expm1(-x))
        logs.append(np.log(np.minimum(cdf, 1)))
        odds.append((p @ (x * np.exp(-x))) / cdf * weights)
    return np.array(logs), np.array(odds)


def estimate(lam, theta, seed=2482, trials=12000, order=36):
    cap = math.ceil(225 / lam + 2 * theta)
    rows = setup(theta, cap, order)
    logs, odds = functions(rows)
    rates = np.array([m for *_, m in rows]) * lam
    ns = np.array([row[0] for row in rows])
    rng = np.random.default_rng(seed)
    results = []
    worst = 0.0
    for j in range(0, trials, 200):
        N = rng.poisson(rates, size=(min(200, trials - j), len(rows)))
        # Probability that one specified point wins, repeated for each type.
        P = np.exp(N @ logs) @ odds.T
        mask = N > 0
        P *= mask
        mass = (P * N).sum(axis=1)
        worst = max(worst, np.max(np.abs(mass - 1)))
        if not (N.sum(axis=1) > 0).all():
            raise ValueError("increase cap")
        opt = P.max(axis=1)
        span = ns[mask.argmax(axis=1)]
        W = N * (ns[None, :] == span[:, None])
        raw = (P * W).sum(axis=1) / W.sum(axis=1)
        results.append(np.column_stack((opt, raw, opt - raw)))
    vals = np.vstack(results)
    assert worst < 2e-5, worst
    return vals.mean(axis=0), vals.std(axis=0, ddof=1) / np.sqrt(trials), worst


def stress():
    # Pairwise probabilities vary smoothly until a reversal is found.
    def favor(theta):
        a, p, _ = law(1, 1, theta, 80)
        b, q, _ = law(0, 2, theta, 80)
        return p @ (b / (a[:, None] + b)) @ q

    root = brentq(lambda x: favor(x) - 0.5, 0.93, 0.99)
    print("11 vs 02, pair equality located near", round(root, 7))
    rows = setup(0.99, 2, 80)
    logs, odds = functions(rows)
    for j in [1, 20, 100, 1000]:
        N = np.array(
            [j if (a, b) == (1, 1) else int((a, b) == (0, 2)) for n, a, b, *_ in rows]
        )
        P = np.exp(N @ logs) @ odds.T
        assert abs(P @ N - 1) < 1e-5
        print(
            "phase .99, number of 11 rivals",
            j,
            "probability for lone 02",
            round(P[-2], 7),
            "per 11",
            round(P[-1], 7),
        )


if __name__ == "__main__":
    stress()
    print("phase, affinity exponent through n=256, n=512")
    for theta in [0, 0.25, 0.49, 0.5, 0.75, 0.99]:
        print(theta, round(affinity(theta), 8), round(affinity(theta, 512), 8))
    print("lambda phase Bayes SE span gain gain_SE max_normalization_error")
    for lam in [1, 4, 25, 100]:
        angles = [0.0, 0.25, 0.5, 0.99]
        if lam >= 4:
            angles.append((1 - 1.585201065244513 / math.sqrt(lam)) / 2)
        for theta in angles:
            mean, se, err = estimate(lam, theta)
            print(
                lam,
                *(f"{x:.7f}" for x in (theta, mean[0], se[0], mean[1], mean[2], se[2])),
                f"{err:.2g}",
                flush=True,
            )
