"""Local prediction: online liquid-drop fit, then every mixed difference built from a
few backward steps is applied to the residuals of neighbours already decoded.  The
estimates are combined with weights from their recent squared errors."""
import numpy as np

D = (0, -1), (-1, 0), (-1, 1), (-1, -1), (0, -2), (-2, 0)
E = []
for m in range(64):
    t = {(0, 0): -1}
    for i in range(6):
        if m >> i & 1:
            for (a, b), c in list(t.items()):
                k = a + D[i][0], b + D[i][1]
                t[k] = t.get(k, 0) - c
    E.append(t)
V = [1e6] * 64
C = [1.0] * 64
Q = [1.0, 1.0, 0.0, 1.0]
rows = [[0.0] * 6]
vals = [0.0]
last = []


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (A - 2 * Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5]


def predict(Z, N, sigma, known):
    for k in list(known)[len(vals) - 1:]:
        rows.append(feats(*k))
        vals.append(known[k])
        for j, e in last:
            V[j] = V[j] * .98 + (vals[-1] - e) ** 2
            C[j] = C[j] * .98 + 1
        Q[0] = Q[0] * .98 + (vals[-1] - Q[2]) ** 2 / Q[3]
        Q[1] = Q[1] * .98 + 1
    co = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]
    W = {(0, 0): 0}
    for a in range(-5, 1):
        for b in range(-4, 2):
            k = Z + a, N + b
            if k in known:
                W[a, b] = known[k] - co @ feats(*k)
    base = co @ feats(Z, N)
    last[:] = []
    num = den = 0
    best = 1e99
    for j, t in enumerate(E):
        if all(k in W for k in t if t[k]):
            e = base + sum(t[k] * W[k] for k in t if t[k])
            last.append((j, e))
            w = (C[j] / V[j]) ** 2
            num += w * e
            den += w
            best = min(best, V[j] / C[j])
    mu = num / den
    Q[2] = mu
    Q[3] = best
    s = (Q[0] / Q[1] * best) ** .5
    return mu, [(0.9, s), (0.1, 5 * s)]
