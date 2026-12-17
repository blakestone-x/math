"""Ablation of model.py: the same kriging mean, but the spread ignores the kriging
variance and is the kernel-weighted rms of the errors made on nearby nuclides (the
round-one recipe).  The difference from model.py is what the kernel's own variance buys.
"""
import numpy
X = []
P = []


def predict(Z, N, s, K):
    y = numpy.array(list(K.values()))
    x = [Z, N, Z * Z, Z * N, N * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)]
    T = numpy.array(X + [x]) - x
    a, b = T.T[:2]
    d = a * a + b * b - a * b / 2 + .5
    i = numpy.argsort(d)[:61]
    T = T[i]
    a, b = (T[:, None] - T).T[:2]
    a = a * a + b * b - a * b / 2
    C = a ** 1.5 + 1e5 * (T @ T.T + 1) + (a == 0) * d[i] ** 3 / 10
    a = numpy.linalg.solve(C[1:, 1:], C[1:, 0])
    m = a @ y[i[1:]]
    a = d[:-1] ** -2
    s = (((y - P) ** 2 @ a + 1e-9) / (sum(a) + 1e-9)) ** .5
    X.append(x)
    P.append(m)
    return m, [(0.9, s), (0.1, 3 * s), (0.003, 3e4)]
