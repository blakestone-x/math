#!/usr/bin/env python3
"""Numerical finite-number check of the exact loss-posterior fringe.

Requires numpy and scipy. This is a diagnostic, not the proof.
"""
import numpy as np
from scipy.special import gammaln, betaln, logsumexp


def log_choose(n, k):
    n = np.asarray(n)
    k = np.asarray(k)
    with np.errstate(invalid="ignore"):
        z = gammaln(n + 1) - gammaln(k + 1) - gammaln(n - k + 1)
    return np.where((k >= 0) & (k <= n), z, -np.inf)


def fringe(N, eta_a, eta_b, grid, prior):
    n = np.arange(N + 1)
    A = (1 - eta_a) / eta_a
    B = (1 - eta_b) / eta_b
    p = np.sqrt(A) / (np.sqrt(A) + np.sqrt(B))
    if prior == "beta":
        a = int(np.ceil(np.sqrt(N)))
        logpi = log_choose(N, n) + betaln(n + a, N - n + a) - betaln(a, a)
    else:
        keep = np.abs(n - N * p) <= N ** 0.75
        logpi = np.where(keep, -np.log(keep.sum()), -np.inf)
    phase = np.exp(1j * np.outer(n, grid / np.sqrt(N)))
    # L_{l,n} and M_{m,n} are log binomial loss probabilities.
    l = np.arange(N + 1)[:, None]
    logL = log_choose(n, l) + l * np.log(1 - eta_a) + (n - l) * np.log(eta_a)
    logM = log_choose(N - n, l) + l * np.log(1 - eta_b) + (N - n - l) * np.log(eta_b)
    result = np.zeros(len(grid))
    total = 0.0
    for l in range(N + 1):
        for m in range(N - l + 1):
            w = logpi + logL[l] + logM[m]
            prob = logsumexp(w)
            if not np.isfinite(prob):
                continue
            Q = np.exp(prob)
            posterior = np.exp(w - prob)
            result += Q * np.abs(posterior @ phase) ** 2
            total += Q
    assert abs(total - 1) < 1e-8
    return result


if __name__ == "__main__":
    for eta_a, eta_b, prior in [(0.8, 0.8, "beta"), (0.85, 0.55, "uniform")]:
        A = (1 - eta_a) / eta_a
        B = (1 - eta_b) / eta_b
        kappa = (np.sqrt(A) + np.sqrt(B)) ** -2
        u0 = np.sqrt(np.log(2) / kappa)
        grid = np.array([0.0, 0.8*u0, u0, 1.2*u0])
        print(f"eta=({eta_a},{eta_b}), prior={prior}, limiting half-width={u0:.5f}")
        print("limiting p:", np.round(np.exp(-kappa * grid**2), 6))
        for N in [32, 64, 128, 256]:
            print("N", N, "p:", np.round(fringe(N, eta_a, eta_b, grid, prior), 6))
