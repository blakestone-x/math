from dev import *
from dev5 import D2, MIX0
# final-shape template (no sigma list)
TF = '''import numpy as np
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
        c = np.linalg.lstsq(X * u[:, None], y * u, rcond=%(RC)s)[0]
        r = (y - X @ c) * u
        z = ((y - P) / S)[-%(M)s:]
        m = c @ x
        t = (r @ r / (u @ u)) ** 0.5 + %(EPS)s
        s = t * (z @ z / len(z)) ** 0.5
    R.append(x)
    S.append(t)
    P.append(m)
    return m, [%(MIX)s]
'''
PAIR = ['Z % 2', 'N % 2', 'Z % 2 * (N % 2)']
S1 = ['Z', 'N', 'A ** (2 / 3)', 'Z * Z / A ** (1 / 3)', '(N - Z) ** 2 / A', 'abs(N - Z) / A'] + PAIR
base = dict(K=D2 + ' ** -1.5', RC='None', M=30, EPS='1', MIX=MIX0)
def go(tag, fl, **kw):
    return run(tag, TF % dict(dict(base, **kw), F=', '.join(fl)))
if __name__ == '__main__':
    go('s1', S1)
    go('s2', S1[:5] + PAIR)
    go('s3', S1[:6] + ['A ** (1 / 3)'] + PAIR)
    go('s4', ['Z', 'N', 'Z * Z', 'N * N', 'Z * N', 'abs(N - Z) / A'] + PAIR)
    go('s5', ['Z', 'N', 'A ** (2 / 3)', 'Z * Z / A ** (1 / 3)', 'abs(N - Z) / A'] + PAIR)
    go('s1_q1.25', S1, K=D2 + ' ** -1.25')
    go('s1_q1.75', S1, K=D2 + ' ** -1.75')
    go('s1_M15', S1, M=15)
    go('s1_M60', S1, M=60)
