import numpy as np
R = []
P = []
S = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A, (N - Z) ** 2 / A ** (4 / 3), Z ** (4 / 3) / A ** (1 / 3), A ** (1 / 3), abs(N - Z) / A, Z % 2 / A ** 0.5, N % 2 / A ** 0.5, Z % 2 * (N % 2) / A]
    y = np.array(list(known.values()))
    R.append(x)
    m = 0
    s = 1e4
    if len(y) > 1:
        X = np.array(R[:-1])
        u = ((X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2) ** -1.5
        c = np.linalg.lstsq(X * u[:, None], y * u, rcond=None)[0]
        r = (y - X @ c) * u
        z = ((y - P) / S)[-100:]
        m = c @ x
        s = (r @ r / (u @ u)) ** 0.5 + 1
        S.append(s)
        s *= (z @ z / len(z)) ** 0.5
    else:
        S.append(s)
    P.append(m)
    return m, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
