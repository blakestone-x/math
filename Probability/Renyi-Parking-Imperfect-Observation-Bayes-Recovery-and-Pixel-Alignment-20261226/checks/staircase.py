"""Test every interval and boundary using the finite difference-pair
experiment with all ordered triples. Use log q so small masses do not cause
overflow. q=sqrt(lambda), z=1. Triangle radius .9, q >= exp(30).
The erased true clocks have total probability <=q*exp(-.9*q).
"""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import product, combinations_with_replacement
from math import comb, exp, log, pi, sqrt, expm1
import numpy as np
from scipy.special import expit, logsumexp, roots_legendre
from scipy.integrate import quad

I = ((2 - 2 * log(2)) ** 2 + 4 - pi * pi / 3) / 2
H = [0, 1, 3, 9]
triples = defaultdict(list)
for i, j, k in product(H, repeat=3):
    triples[(j - i, k - j)].append(i + j + k)
Y = list(triples)
dist = np.array(
    [
        [
            sum(v) - sum(w) if v != w and w[0] <= v[0] and w[1] <= v[1] else np.inf
            for w in Y
        ]
        for v in Y
    ]
)


def profile(l):
    def integrand(x):
        p = 2 * l * x / (l + x) ** 2 * exp(-x) / (1 + sqrt(-expm1(-x)))
        return (l + x) * p / (1 + sqrt(1 - p))

    return quad(integrand, 0, 90, epsabs=1e-11)[0] / I


def finite(a, logq, order=80):
    logw = -2 * float(a) * logq
    lp = np.array([logsumexp(logw * np.array(triples[v])) for v in Y])
    lp -= 3 * logsumexp(logw * np.array(H))
    s, weights = roots_legendre(order)
    total = 0
    for l, h in [(0, 0.1), (0.1, 1.0), (1.0, 10.0), (10.0, 90.0)]:
        u = (l + (h - l) * ((s + 1) / 2))[:, None]
        # Total alternative intensity computed from all competing marks.
        other = (1 / (dist[None, :, :] + u[:, :, None] * exp(-logq))) @ np.exp(lp)
        c = u * other
        frac = expit(lp + logq - np.log(np.maximum(c, 1e-300)))
        f = np.exp(-u) / (1 + np.sqrt(-np.expm1(-u)))
        term = 2 * c * frac * f / (1 + np.sqrt(1 - 2 * frac * (1 - frac) * f))
        total += 0.5 * (h - l) * weights @ term.sum(axis=1)
    return total / I


if __name__ == "__main__":
    # Enumerate just the nonconstant multisets for the predicted jumps.
    events = {
        Q(1, 2 * (i + j + k)): k - i
        for i, j, k in combinations_with_replacement(H, 3)
        if i != k
    }
    assert len(events) == comb(len(H) + 2, 3) - len(H) == 16
    print("a location log_q=30 log_q=120 log_q=600 log_q=2400 asymptote")
    last = Q(0)
    worst = 0
    for b in sorted(events) + [Q(1)]:
        for a in [(b + last) / 2, b]:
            if a == 1:
                continue
            val = sum(1 / l for t, l in events.items() if a < t)
            if a == b:
                val += profile(events[b]) / events[b]
            row = [finite(a, x) for x in (30, 120, 600, 2400)]
            worst = max(worst, abs(row[-1] - val))
            assert abs(finite(a, 2400, 128) - row[-1]) < 1e-6
            print(
                a,
                ("boundary" if a == b else "interval"),
                *(f"{x:.8f}" for x in row + [val]),
            )
        last = b
    print("max_abs_error_last_column", f"{worst:.8g}")
    assert worst < 1e-5
