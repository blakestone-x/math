"""Variant kept for merging: the same mixed-difference estimators, applied to the
residuals of a liquid-drop formula refit online (swap in a better smooth formula in f)."""
import numpy

E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, -997:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]
V = [1e6] * 999
X = [[0] * 6]
Y = [0]
G = [0]
P = []


def f(Z, N):
    k = Z + N
    return [Z, N, k ** .67, Z * Z / k ** .33, (N - Z) ** 2 / k, (Z % 2 + N % 2 - 1) / k ** .5]


def predict(Z, N, s, K):
    for k in list(K)[-1:]:
        X.append(f(*k))
        Y.append(K[k])
        G.append(999 * k[0] + k[1])
        for j, e in P:
            V[j] += ((K[k] - e) ** 2 - V[j]) / 14
    c = numpy.linalg.lstsq(X, Y, None)[0]
    W = dict(zip(G, Y - X @ c))
    k = 999 * Z + N
    W[k] = 0
    c = c @ f(Z, N)
    P[:] = []
    u = s = w = 0
    for j, t in enumerate(E):
        if all(k + a in W for a, e in t):
            e = sum(e * W[k + a] for a, e in t)
            P.append((j, e + c))
            u += e / V[j] ** 2
            s += V[j] ** -2
            w += e * e / V[j] ** 2
    e = u / s
    w = s ** -.5 + w / s - e * e
    V[-2] += (w - V[-2]) / 20
    P.append((-1, e + c))
    s = (w * V[-1] / V[-2]) ** .5
    return e + c, [(5, s / 2), (4, s), (1, 5 * s)]
