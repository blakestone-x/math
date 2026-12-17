E = [[(0, -1)]]
for u in 1, 999, 998, 1000, 2, 1998, 2000, 1, 2, 1996, 999:
    E += [t + [(k - u, -c) for k, c in t] for t in E if len(t) < 5]


def predict(Z, N, s, K, P=[]):
    W = {999 * a + b: K[a, b] for a, b in K}
    k = 999 * Z + N
    W[k] = 0
    g = sorted((len(t), sum(e * W[k + a] for a, e in t)) for t in E if all(k + a in W for a, e in t))
    v = [e for q, e in g if q == g[-1][0]]
    m = v[len(v) // 2]
    u = [((a - Z) ** 2 + (b - N) ** 2 + .5) ** -2.5 for a, b in K]
    s = (sum((c * (K[q] - p) ** 2 for c, q, p in zip(u, K, P)), .1) / sum(u, 1e-9)) ** .5
    P += [m]
    return m, [(.9, s), (.1, 3 * s), (.003, 3e4)]
