"""Liquid drop with a Wigner term, |N-Z|/A, for the extra binding at N = Z; its
coefficients are refit by least squares on the nuclides already decoded, so none is
stored.  The residual of each nuclide is predicted from up to eleven decoded
neighbours by a regression learned online on the last 80 decoded nuclides (missing
neighbours are filled with the mean of the present ones).  The spread is the rms of
the last 12 errors among nuclides with the same completeness of neighbourhood."""
from numpy import array
from numpy.linalg import lstsq


def f(Z, N):
    A = Z + N
    return array([Z, N, A ** (2 / 3), Z * (Z - 1) / A ** (1 / 3), (N - Z) ** 2 / A,
                  (1 - Z % 2 - N % 2) / A ** .5, abs(N - Z) / A])


R = [0 * f(1, 1)]
V = [0]
X = [[0] * 11]
Y = [0]
E = [[3e4], [3e4]]
L = []


def predict(Z, N, s, K):
    if L:
        k, x, m, t = L
        R.append(f(*k))
        V.append(K[k])
    c = lstsq(R, V)[0] * (len(V) > 12)

    def r(a, b):
        return K[a, b] - c @ f(a, b)

    if L:
        X.append(x)
        Y.append(r(*k))
        E[t].append(K[k] - m)
    q = [(Z + a, N + b) for a in range(-2, 2) for b in range(-2, 2) if 3 * b + 4 * a < 0]
    g = [r(*k) for k in q if k in K]
    m = sum(g) / len(g) if g else 0
    x = [r(*k) if k in K else m for k in q]
    m = c @ f(Z, N) + x @ (lstsq(X[-80:], Y[-80:])[0] * (len(Y) > 30))
    t = len(g) > 9
    L[:] = (Z, N), x, m, t
    g = E[t][-12:]
    s = (sum(a * a for a in g) / len(g)) ** .5
    return m, [(.9, s), (.1, 5 * s)]
