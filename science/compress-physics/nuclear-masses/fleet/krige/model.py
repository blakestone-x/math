"""Regression kriging in dual form: the round-one local fit read as a Gaussian process.

The process is a linear model with a flat prior on 14 coefficients (quadratic in Z and
N, a Wigner term, three parity offsets, kinks at five magic numbers) plus independent
noise whose variance grows as the cube of the squared distance from the target.  Its
kriging weights are a = pinv(A)' x, with A the rows scaled by 1 / noise deviation: the
mean is a . (scaled masses), exactly the weighted least-squares prediction, and the
kriging variance is q = 0.03 + a . a in units of the noise at the target.  The
amplitude is learned online: q is multiplied by the kernel-weighted mean of
error^2 / q on nearby decoded nuclides.  All decoded nuclides are used, no cut-off.
"""
import numpy
R = []
P = []
Q = []


def predict(Z, N, s, K):
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - k) for k in (50, 82, 126)] + [abs(Z - k) for k in (50, 82)]
    y = numpy.array(list(K.values()))
    m = 0
    s = 1e4
    q = 1
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b - a * b / 2 + 0.5
        u = d ** -1.5
        a = numpy.linalg.pinv(X * u[:, None]).T @ x
        m = a @ (y * u)
        q = 0.03 + a @ a
        u = d ** -2.5
        s = (q * ((y - P) ** 2 / Q @ u) / sum(u)) ** 0.5
    R.append(x)
    P.append(m)
    Q.append(q)
    return m, [(0.9, s), (0.1, 3 * s), (0.003, 3e4)]
