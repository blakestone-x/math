"""Liquid drop refit online, plus Garvey-Kelson style neighbour stencils applied to its
residuals, coded with a self-calibrating scale mixture.

code(mu, A, c) is the reusable part.  It takes any mean `mu`, the mass number and a
hashable context `c` (here: the stencils that were available) and returns the mixture.
The spread is the running rms of A * error in that context, started from one
pseudo-sample; predict() feeds it each outcome through `last`.

A stencil is a string of digit pairs "zn": the neighbour (Z - z, N + n - 2), with
alternating signs +, -, +, ..."""
from numpy.linalg import lstsq

rows = []
vals = []
S = {}
last = [0, 0, 0]
G = ("1323011122", "2021121001"), ("011112",), ("01", "12")


def feats(Z, N):
    A = Z + N
    return [Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (N - Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** 0.5]


def code(mu, A, c):
    k = S.setdefault(c, [1e9, 1])
    last[:] = mu, A, k
    s = (k[0] / k[1]) ** 0.5 / A
    return mu, [(4, .8 * s), (1, 2 * s)]


def predict(Z, N, s, known):
    for k in list(known)[len(vals):]:
        rows.append(feats(*k))
        vals.append(known[k])
        last[2][0] += ((known[k] - last[0]) * last[1]) ** 2
        last[2][1] += 1
    mu = 8e3 * (Z + N)
    c = ""
    if vals:
        coef = lstsq(rows, vals, None)[0]

        def r(Z, N):
            return known[Z, N] - coef @ feats(Z, N)
        mu = coef @ feats(Z, N)
        for k in G:
            e = []
            for t in k:
                try:
                    e.append(sum((1 - i % 4) * r(Z - int(t[i]), N + int(t[i + 1]) - 2)
                                 for i in range(0, len(t), 2)))
                    c += t
                except KeyError:
                    pass
            if e:
                mu += sum(e) / len(e)
                break
    return code(mu, Z + N, c)
