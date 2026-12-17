import numpy as np
R = []
P = []
S = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [Z, N, Z * Z, N * N, Z * N, Z % 2, N % 2, Z % 2 * (N % 2), 1]
    y = np.array(list(known.values()))
    m = 0
    s = t = 1e4
    if len(y) > 1:
        X = np.array(R)
        u = ((X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2) ** -1.5
        X = np.c_[X, X[:, 0] == Z, X[:, 1] == N, X[:, 0] + X[:, 1] == A, X[:, 0] == Z - 1, X[:, 1] == N - 1, X[:, 0] + X[:, 1] == A - 1]
        c = np.linalg.lstsq(X * u[:, None], y * u, rcond=None)[0]
        r = (y - X @ c) * u
        z = ((y - P) / S)[-30:]
        m = c @ (x + [1, 1, 1, 0, 0, 0])
        t = (r @ r / (u @ u)) ** 0.5 + 1
        s = t * (z @ z / len(z)) ** 0.5
    R.append(x)
    S.append(t)
    P.append(m)
    return m, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
