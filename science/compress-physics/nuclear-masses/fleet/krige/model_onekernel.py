"""One kernel for both jobs: kriging mean and kriging variance (variant of model_local.py).

For each target the 60 nearest decoded nuclides in (Z, N) are taken.  Their covariance
is a cubic generalised covariance r^3 in an anisotropic metric, plus a vague prior
(variance 1e5) on a small mean function (constant, quadratic in Z and N, a Wigner term
|N-Z|/A, three parity offsets, kinks at five magic numbers), plus a nugget that grows
as the cube of the squared distance from the target, which says that the model is
only locally valid.  The mean and the raw variance q both come from one solve with
that matrix.  The amplitude of the kernel is not stored: q is multiplied by the kernel-weighted mean of the squared
standardised errors (error^2 / q) made on nearby nuclides.
"""
import numpy
X = []
P = []
Q = []


def predict(Z, N, s, K):
    y = numpy.array(list(K.values()))
    x = [Z, N, Z * Z, Z * N, N * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - k) for k in (50, 82, 126)] + [abs(Z - k) for k in (50, 82)]
    T = numpy.array(X + [x]) - x
    a, b = T.T[:2]
    d = a * a + b * b - a * b / 2 + .5
    i = numpy.argsort(d)[:61]
    T = T[i]
    a, b = (T[:, None] - T).T[:2]
    a = a * a + b * b - a * b / 2
    C = a ** 1.5 + 1e5 * (T @ T.T + 1) + (a == 0) * d[i] ** 3 / 10
    b = C[1:, 0]
    a = numpy.linalg.solve(C[1:, 1:], b)
    m = a @ y[i[1:]]
    q = C[0, 0] - a @ b
    a = d[:-1] ** -2
    s = (q * ((y - P) ** 2 / Q @ a + 1e-9) / (sum(a) + 1e-9)) ** .5
    X.append(x)
    P.append(m)
    Q.append(q)
    return m, [(0.9, s), (0.1, 3 * s), (0.003, 3e4)]
