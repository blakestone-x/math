import numpy
R = []
P = []


def predict(Z, N, sigma, known):
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)]
    y = numpy.array(list(known.values()))
    m = 0
    s = 1e4
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b - a * b / 2
        u = d ** -1.75
        m = numpy.linalg.lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2.5
        s = ((y - P) ** 2 @ u / sum(u)) ** 0.5
    R.append(x)
    P.append(m)
    return m, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
