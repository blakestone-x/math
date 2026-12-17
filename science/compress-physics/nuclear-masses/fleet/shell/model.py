"""Smooth liquid-drop fit plus a neighbour stencil, no stored coefficients.

Every coefficient is refit by least squares on the nuclides already decoded.  The
prediction is the fit plus the fit's residuals on already-decoded neighbours, combined
with the first stencil in S whose members are all known (S[0] is the transverse
Garvey-Kelson relation, exact for any f(N) + g(Z) + h(A)).  The error scale is the
root mean square of the last 10 errors made with the same stencil.

Shell terms are deliberately absent: see NOTES.md.  On a pure formula
(model_fit_shell.py) they save about 2,800 data bits, 1,800 net of their code, but
they save nothing once the stencil is in place."""
import numpy as np

rows = []
vals = []
S = [[(-1, 1, 1), (-2, 1, -1), (0, -1, 1), (-1, -1, -1), (-2, 0, 1)], [(0, -1, 1), (-1, 0, 1), (-1, -1, -1)], [(0, -1, 1)], [(-1, 0, 1)]]
errs = [[3e4] for t in S + [0]]
last = [0.0, 0]


def feats(Z, N):
    A = Z + N
    I = abs(N - Z)
    c = A ** (1 / 3)
    return [Z, N, c * c, Z * (Z - 1) / c, I * I / A, (1 - Z % 2 - N % 2) / A ** 0.5, I * I / A / c, 1, I / A]


def predict(Z, N, sigma, known):
    if len(known) > len(vals):
        for k in list(known)[len(vals):]:
            rows.append(feats(*k))
            vals.append(known[k])
            if len(vals) > 1:
                errs[last[1]].append(vals[-1] - last[0])
    j = len(S)
    if len(vals) < 12:
        mu = 8000.0 * (Z + N)
    else:
        coef = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]
        mu = float(np.dot(coef, feats(Z, N)))
        for i, t in enumerate(S):
            if all((Z + a, N + b) in known for a, b, g in t):
                mu += sum(g * (known[Z + a, N + b] - float(np.dot(coef, feats(Z + a, N + b)))) for a, b, g in t)
                j = i
                break
    last[0] = mu
    last[1] = j
    e = errs[j][-10:]
    s = (sum(d * d for d in e) / len(e)) ** 0.5
    return mu, [(0.9, s), (0.1, 5 * s)]
