"""Liquid drop with no stored coefficients: refit by least squares on the nuclides
already decoded, and take the spread from the residuals seen so far."""
import numpy as np

rows = []
vals = []
errs = [3e4]


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (A - 2 * Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5]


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
