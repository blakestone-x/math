"""Liquid drop refit online; residuals predicted from decoded neighbours by a
regression learned online; proton-rich nuclides predicted from their mirror."""
import numpy as np

rows = []
vals = []
X = []
Y = []
E = {}
S = [(a, b) for a in range(-2, 2) for b in range(-2, 2) if 3 * b + 4 * a < 0]
last = []


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (N - Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5]


def predict(Z, N, sigma, known):
    for k in list(known)[len(vals):]:
        rows.append(feats(*k))
        vals.append(known[k])
    coef = np.zeros(6)
    if len(vals) > 11:
        coef = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]

    def r(z, n):
        return known[z, n] - np.dot(coef, feats(z, n))

    if last:
        k, x, m, t = last
        X.append(x)
        Y.append(r(*k))
        E.setdefault(t, []).append(known[k] - m)
    g = [r(Z + a, N + b) for a, b in S if (Z + a, N + b) in known]
    mean = sum(g) / len(g) if g else 0
    x = [r(Z + a, N + b) if (Z + a, N + b) in known else mean for a, b in S]
    w = np.ones(len(S)) / len(S)
    if len(Y) > 30:
        w = np.linalg.lstsq(np.array(X[-400:]), np.array(Y[-400:]), rcond=None)[0]
    mu = np.dot(coef, feats(Z, N)) + np.dot(w, x)
    t = len(g) > 8
    q = [((z + n) ** (2 / 3), (known[k] - known[n, z]) / (z - n))
         for k in known for z, n in [k] if z > n and (n, z) in known]
    if (N, Z) in known and Z > N and len(q) > 2:
        t = 2
        mu = known[N, Z] + (Z - N) * np.polyval(np.polyfit(*zip(*q[-200:]), 1), (Z + N) ** (2 / 3))
    last[:] = (Z, N), x, mu, t
    e = E.get(t, [3e4])[-60:]
    s = (sum(v * v for v in e) / len(e)) ** 0.5
    return mu, [(0.9, s), (0.1, 5 * s)]
