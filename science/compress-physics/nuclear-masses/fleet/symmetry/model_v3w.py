"""Liquid drop refit online; residuals predicted from decoded neighbours by a
regression learned online; proton-rich nuclides predicted from their mirror with a
displacement energy that is also fitted online."""
import numpy as np

rows = [[0] * 7]
vals = [0]
X = [[0] * 11]
Y = [0]
P = [[0] * 3]
Q = [0]
E = {}
S = [(a, b) for a in range(-2, 2) for b in range(-2, 2) if 3 * b + 4 * a < 0]
last = []


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (N - Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5, abs(N - Z) / A]


def mirror(Z, N):
    return [Z - N, (Z - N) * (Z + N) ** (2 / 3), (-1) ** Z]


def solve(X, Y, m):
    return np.linalg.lstsq(np.array(X), np.array(Y), rcond=None)[0] * (len(Y) > m)


def predict(Z, N, sigma, known):
    for k in list(known)[len(vals) - 1:]:
        rows.append(feats(*k))
        vals.append(known[k])
        if k[::-1] in known and k[0] > k[1]:
            P.append(mirror(*k))
            Q.append(known[k] - known[k[::-1]])
    coef = solve(rows, vals, 12)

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
    mu = np.dot(coef, feats(Z, N)) + np.dot(solve(X[-400:], Y[-400:], 30), x)
    t = len(g) > 8
    if (N, Z) in known and Z > N:
        t = 2
        mu = known[N, Z] + np.dot(solve(P[-30:], Q[-30:], 3), mirror(Z, N))
    last[:] = (Z, N), x, mu, t
    e = E.get(t, [3e4])[-60:]
    s = (sum(v * v for v in e) / len(e)) ** 0.5
    return mu, [(0.9, s), (0.1, 5 * s)]
