"""Location mixture of two experts, each with its own mean and its own spread.

Expert 0: least-squares fit of a small smooth basis, refitted around every target with
weights falling with distance in (Z, N).  Expert 1: the median of all generalised
Garvey-Kelson stencil estimates of the highest available order (see model.py).
Each expert's spread is the kernel-weighted rms of its own past errors near the target;
its weight is spread ** -3.  Compare model_avg2.py: same experts, one averaged mean."""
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
    m = [0, v[len(v) // 2]]
    s = [1e4, 1e4]
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b - a * b / 2 + .5
        u = d ** -1.5
        m[0] = numpy.linalg.lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2.5
        s = ((y - numpy.array(P).T) ** 2 @ u / sum(u)) ** .5
    R.append(x)
    P.append(m)
    return [(c * (t / s[0]) ** -3, e, t * f) for e, t in zip(m, s) for c, f in ((.9, 1), (.1, 3))] + [(.003, m[0], 3e4)]
