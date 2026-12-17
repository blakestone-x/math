from dev import *
from dev5 import D2, MIX0
from dev6 import FL
# local fit + indicator columns for the lines through the target (same Z, same N, same A)
TI = '''import numpy as np
R = []
P = []
S = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [%(F)s]
    y = np.array(list(known.values()))
    m = 0
    s = t = 1e4
    if len(y) > 1:
        X = np.array(R)
        u = %(K)s
        X = np.c_[X, %(I)s]
        c = np.linalg.lstsq(X * u[:, None], y * u, rcond=%(RC)s)[0]
        r = (y - X @ c) * u
        z = ((y - P) / S)[-%(M)s:]
        m = c @ (x + %(J)s)
        t = (r @ r / (u @ u)) ** 0.5 + %(EPS)s
        s = t * (z @ z / len(z)) ** 0.5
    R.append(x)
    S.append(t)
    P.append(m)
    return m, [%(MIX)s]
'''
I3 = 'X[:, 0] == Z, X[:, 1] == N, X[:, 0] + X[:, 1] == A'
I6 = I3 + ', X[:, 0] == Z - 1, X[:, 1] == N - 1, X[:, 0] + X[:, 1] == A - 1'
POLY = ['Z', 'N', 'Z * Z', 'N * N', 'Z * N', 'Z % 2', 'N % 2', 'Z % 2 * (N % 2)', '1']
base = dict(K=D2 + ' ** -1.5', RC='None', M=30, EPS='1', MIX=MIX0)
if __name__ == '__main__':
    for fn, fl in (('poly', POLY), ('ldm', FL)):
        run('i3_' + fn, TI % dict(base, F=', '.join(fl), I=I3, J='[1, 1, 1]'))
        run('i6_' + fn, TI % dict(base, F=', '.join(fl), I=I6, J='[1, 1, 1, 0, 0, 0]'))
    run('i3_poly_q1', TI % dict(base, F=', '.join(POLY), I=I3, J='[1, 1, 1]', K=D2 + ' ** -1'))
    run('i3_poly_q2', TI % dict(base, F=', '.join(POLY), I=I3, J='[1, 1, 1]', K=D2 + ' ** -2'))
