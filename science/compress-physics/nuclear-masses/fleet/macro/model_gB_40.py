import numpy as np
R = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A, (N - Z) ** 2 / A ** (4 / 3), Z ** (4 / 3) / A ** (1 / 3), A ** (1 / 3), abs(N - Z) / A, Z % 2 / A ** 0.5, N % 2 / A ** 0.5, Z % 2 * (N % 2) / A]
    y = np.array(list(known.values()))
    R.append(x)
    if len(y) < 2:
        return 8e3 * A, 3e4
    X = np.array(R[:-1])
    c = np.linalg.lstsq(X, y, rcond=None)[0]
    r = (y - X @ c)[-40:]
    s = (r @ r / len(r)) ** 0.5
    return c @ x, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
