"""Smooth basis refitted by weighted least squares around every target (see NOTES.md)."""
from numpy import abs
from numpy.linalg import lstsq
R = []
P = []


def predict(Z, N, s, K):
    global R, P
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z), Z % 2, N % 2, Z * N % 2] + [abs(k - j) for k in (Z, N) for j in (50, 82, 126)]
    m = 0
    s = 1e4
    if P[1:]:
        X = abs(R)
        a, b = (X - x).T[:2]
        u = (a * a + b * b - a * b / 2 + 4) ** -2
        y = u * [K[k] for k in K]
        m = lstsq(X * u[:, None], y)[0] @ x
        k = y - u * P
        s = (k @ k / (u @ u)) ** .5
    R += [x]
    P += [m]
    return m, [(.9, s), (.1, 3 * s), (.003, 3e4)]
