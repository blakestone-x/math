"""Fusion variant A (kept as a measured dead end): every product of up to three backward
difference operators, applied to the residuals of the local weighted fit and averaged
with online 1/MSE^2 weights.  The trivial stencil is the local fit itself."""
import numpy
E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, -997, 1, 2, 1996:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]
V = [1e7] * 999
R = [[0] * 14]
Y = [0]
G = [0]
P = []


def predict(Z, N, s, K):
    for k in list(K)[-1:]:
        Y.append(K[k])
        for j, e in P:
            V[j] += ((K[k] - e) ** 2 - V[j]) / 20
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - k) for k in (50, 82, 126)] + [abs(Z - k) for k in (50, 82)]
    X = numpy.array(R)
    a, b = (X - x).T[:2]
    u = (a * a + b * b - a * b / 2 + 0.5) ** -1.5
    c = numpy.linalg.lstsq(X * u[:, None], Y * u)[0]
    W = dict(zip(G, Y - X @ c))
    k = 999 * Z + N
    R.append(x)
    G.append(k)
    W[k] = 0
    c = c @ x
    P[:] = []
    u = s = w = 0
    for j, t in enumerate(E):
        if all(k + a in W for a, e in t):
            e = sum(e * W[k + a] for a, e in t)
            P.append((j, e + c))
            a = V[j] ** -2
            u += e * a
            s += a
            w += e * e * a
    e = u / s
    w = s ** -.5 + w / s - e * e
    V[-2] += (w - V[-2]) / 14
    P.append((-1, e + c))
    s = (w * V[-1] / V[-2]) ** .5
    return e + c, [(5, s / 2), (4, s), (1, 4 * s)]
