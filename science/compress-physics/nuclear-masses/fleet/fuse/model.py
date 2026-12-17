"""Fused entry: a smooth basis refitted by weighted least squares around every target.

Columns: Z, N, Z^2, N^2, ZN, |N-Z|, Z parity, N parity, odd-odd, and |Z-m|, |N-m| for
m = 50, 82, 126 (|Z-126| = 126 - Z doubles as the intercept).  Row weights
(dZ^2 + dN^2 - dZ dN/2 + 5)^-2.2.  Nothing is stored; all coefficients are relearned
from `known` at each call.  Spread: rms of the true online errors made on the decoded
nuclides, weighted by the squares of the same row weights.  numpy's abs is applied to
the list of rows only to turn it into an array (every column is non-negative).
"""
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
        u = (a * a + b * b - a * b / 2 + 5) ** -2.2
        y = u * [K[k] for k in K]
        m = lstsq(X * u[:, None], y)[0] @ x
        k = y - u * P
        s = (k @ k / (u @ u)) ** .5
    R += [x]
    P += [m]
    return m, [(.9, s), (.1, 3 * s), (.003, 3e4)]
