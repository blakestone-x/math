"""Liquid drop refit online, with every decoded mirror pair entered as a
weighted (x3) difference row so that the fit carries exact charge-symmetry information
(Coulomb displacement and neutron-hydrogen difference).  Residuals are predicted
from decoded neighbours by a regression learned online; a proton-rich nuclide is
predicted from the residual of its mirror."""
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
E = [[3e4], [3e4], [3e4]]
L = []


def predict(Z, N, s, K):
    if L:
        a, b = k = L[0]
        R.append(f(a, b))
        V.append(K[k])
        if (b, a) in K:
            R.append(3 * (f(a, b) - f(b, a)))
            V.append(3 * (K[k] - K[b, a]))
    c = lstsq(R, V)[0] * (len(V) > 12)

    def r(a, b):
        return K[a, b] - c @ f(a, b)

    if L:
        k, x, m, t = L
        X.append(x)
        Y.append(r(*k))
        E[t].append(K[k] - m)
    q = [(Z + a, N + b) for a in range(-2, 2) for b in range(-2, 2) if 3 * b + 4 * a < 0]
    g = [r(*k) for k in q if k in K]
    m = sum(g) / len(g) if g else 0
    x = [r(*k) if k in K else m for k in q]
    m = x @ (lstsq(X[-80:], Y[-80:])[0] * (len(Y) > 30))
    t = len(g) > 9
    if (N, Z) in K:
        t = 2
        m = r(N, Z)
    m += c @ f(Z, N)
    L[:] = (Z, N), x, m, t
    g = E[t][-12:]
    s = (sum(a * a for a in g) / len(g)) ** .5
    return m, [(.9, s), (.1, 5 * s)]
