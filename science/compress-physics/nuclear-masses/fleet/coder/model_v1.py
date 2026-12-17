"""Liquid drop refit online + Garvey-Kelson style neighbour stencils on its residuals,
coded with a self-calibrating scale mixture.

code(mu, A, c) is the reusable part: it takes any mean `mu`, the mass number and a
hashable context `c` (here: which stencils were available) and returns the mixture.
The spread is the running rms of A * error in that context, shrunk towards the rms
over all contexts while the context has few samples.  learn(x) feeds it the outcome."""
import numpy as np

rows = []
vals = []
S = {0: [9e8, 1]}
last = [0, 1, 0]
G = ("1323011122", "2021121001"), ("011112", "022220", "130211"), ("01", "12")


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (A - 2 * Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5]


def learn(x):
    for j in 0, last[2]:
        S[j][0] += ((x - last[0]) * last[1]) ** 2
        S[j][1] += 1


def code(mu, A, c):
    last[:] = mu, A, c
    a = S.setdefault(c, [0, 0])
    s = ((a[0] + S[0][0] / S[0][1]) / (a[1] + 1)) ** 0.5 / A
    return mu, [(2, s / 2), (6, s), (1, 2.5 * s), (.1, 8 * s)]


def predict(Z, N, sigma, known):
    for k in list(known)[len(vals):]:
        rows.append(feats(*k))
        vals.append(known[k])
        learn(known[k])
    mu = 8000.0 * (Z + N)
    c = 1
    if len(vals) > 11:
        coef = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]

        def r(z, n):
            return known[z, n] - np.dot(coef, feats(z, n))
        mu = np.dot(coef, feats(Z, N))
        for g in G:
            e = []
            for t in g:
                try:
                    e.append(sum((1 - i % 4) * r(Z - int(t[i]), N + int(t[i + 1]) - 2)
                                 for i in range(0, len(t), 2)))
                except KeyError:
                    pass
            if e:
                mu += sum(e) / len(e)
                c = g, len(e)
                break
    return code(mu, Z + N, c)
