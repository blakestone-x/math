"""Liquid drop plus shell terms, no stored coefficients: every coefficient is refit by
least squares on the nuclides already decoded.  Shell terms are built from the numbers
of valence particles (u, w) and holes (v, x) counted from the nearest closed shells."""
import numpy as np

rows = []
vals = []
errs = [3e4]
M = [0, 2, 8, 20, 28, 50, 82, 126, 184]


def sh(n):
    a = max(m for m in M if m <= n)
    return n - a, min(m for m in M if m > n) - n


def feats(Z, N):
    A = Z + N
    I = abs(N - Z)
    c = A ** (1 / 3)
    u, v = sh(Z)
    w, x = sh(N)
    p = u * v / (u + v)
    q = w * x / (w + x)
    return [Z, N, c * c, Z * (Z - 1) / c, I * I / A, (1 - Z % 2 - N % 2) / A ** 0.5,
            I * I / A / c, 1, I, I / A,
            q, p / c, p / c / c, p * q, min(u, v) * min(w, x), u * w]


def predict(Z, N, sigma, known):
    if len(known) > len(vals):
        for k in list(known)[len(vals):]:
            rows.append(feats(*k))
            vals.append(known[k])
            if len(vals) > 1:
                errs.append(vals[-1] - last[0])
    f = feats(Z, N)
    if len(vals) < 12:
        mu = 8000.0 * (Z + N)
    else:
        coef = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]
        mu = float(np.dot(coef, f))
    last[0] = mu
    s = (sum(e * e for e in errs[-200:]) / len(errs[-200:])) ** 0.5
    return mu, [(0.9, s), (0.1, 5 * s)]


last = [0.0]
