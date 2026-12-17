from dev import *
C = '''import numpy
R = []
P = []


def predict(Z, N, sigma, known):
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z %% 2, N %% 2, Z %% 2 * (N %% 2)]%(KN)s
    y = numpy.array(list(known.values()))
    m = 0
    s = 1e4
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b%(AN)s
        u = d ** -1.75
        m = numpy.linalg.lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2.5
        s = ((y - P) ** 2 @ u / sum(u)) ** 0.5
    R.append(x)
    P.append(m)
    return m, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
'''
KN = ' + [abs(N - k) for k in (50, 82, 126)] + [abs(Z - k) for k in (50, 82)]'
run('c_iso', C % dict(KN='', AN=''))
run('c_an', C % dict(KN='', AN=' - a * b / 2'))
run('c_an_kn', C % dict(KN=KN, AN=' - a * b / 2'))
run('c_kn', C % dict(KN=KN, AN=''))
