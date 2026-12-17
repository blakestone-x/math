"""Single-mean combination of the two experts of model_mix2.py.

The mean is the precision-weighted average of the local fit and the stencil median
(weights spread ** -2, each spread being the kernel-weighted rms of that expert's own
past errors near the target).  The spread of the average is calibrated the same way
from the average's own past errors, and a scale mixture is returned."""
import numpy
E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, -997, 1, 2, 1996:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]
R = []
P = []


def predict(Z, N, s, K):
    W = {999 * a + b: K[a, b] for a, b in K}
    k = 999 * Z + N
    W[k] = 0
    g = sorted((len(t), sum(e * W[k + a] for a, e in t)) for t in E if all(k + a in W for a, e in t))
    v = [e for q, e in g if q == g[-1][0]]
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - q) for q in (50, 82, 126)] + [abs(Z - q) for q in (50, 82)]
    y = numpy.array(list(K.values()))
    m = [0, v[len(v) // 2], 0]
    s = [1e4] * 3
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b - a * b / 2 + .5
        u = d ** -1.5
        m[0] = numpy.linalg.lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2.5
        s = ((y - numpy.array(P).T) ** 2 @ u / sum(u)) ** .5
    a, b, c = s
    m[2] = (m[0] * b * b + m[1] * a * a) / (a * a + b * b)
    R.append(x)
    P.append(m)
    return m[2], [(.9, c), (.1, 3 * c), (.003, 3e4)]
