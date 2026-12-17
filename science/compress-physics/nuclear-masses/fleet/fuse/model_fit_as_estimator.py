"""Fusion variant B (kept as a measured dead end): the local weighted fit entered as one
more estimator (slot -3) in the 1/MSE^2-weighted average of difference stencils."""
from numpy import array
from numpy.linalg import lstsq
E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, -997, 1, 2, 1996:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]
V = [1e7] * 999
W = {}
P = []
R = []


def predict(Z, N, s, K):
    for k in list(K)[-1:]:
        W[999 * k[0] + k[1]] = K[k]
        for j, e in P:
            V[j] += ((K[k] - e) ** 2 - V[j]) / 20
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z * N % 2] + [abs(k - j) for k in (Z, N) for j in (50, 82, 126)]
    P[:] = []
    if R[1:]:
        X = array(R)
        a, b = (X - x).T[:2]
        u = (a * a + b * b - a * b / 2 + .5) ** -1.5
        P.append((-3, lstsq(X * u[:, None], array([K[k] for k in K]) * u)[0] @ x))
    R.append(x)
    k = 999 * Z + N
    W[k] = 0
    for j, t in enumerate(E):
        if all(k + a in W for a, e in t):
            P.append((j, sum(e * W[k + a] for a, e in t)))
    u = s = w = 0
    for j, e in P:
        c = V[j] ** -2
        u += e * c
        s += c
        w += e * e * c
    e = u / s
    w = s ** -.5 + w / s - e * e
    V[-2] += (w - V[-2]) / 14
    P.append((-1, e))
    s = (w * V[-1] / V[-2]) ** .5
    return e, [(5, s / 2), (4, s), (1, 4 * s)]
