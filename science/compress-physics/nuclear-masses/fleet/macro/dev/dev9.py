from dev import *
from dev8 import PAIR, S1
# spread = kernel-weighted rms of the genuine (online) errors made on nearby nuclides
TS = '''import numpy as np
R = []
P = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [%(F)s]
    y = np.array(list(known.values()))
    m = 0
    s = 1e4
    if len(y) > 1:
        X = np.array(R)
        d = (X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2
        u = d ** -%(Q)s
        m = np.linalg.lstsq(X * u[:, None], y * u, rcond=None)[0] @ x
        u = d ** -%(QS)s
        s = ((y - P) ** 2 @ u / sum(u)) ** 0.5
    R.append(x)
    P.append(m)
    return m, [%(MIX)s]
'''
MIX0 = '(0.9, s), (0.1, 4 * s), (0.01, 3e4)'
S4 = ['Z', 'N', 'Z * Z', 'N * N', 'Z * N', 'abs(N - Z) / A'] + PAIR
base = dict(Q='1.5', QS='1.0', MIX=MIX0)
def go(tag, fl, **kw):
    return run(tag, TS % dict(dict(base, **kw), F=', '.join(fl)))
if __name__ == '__main__':
    for qs in ('0.5', '1.0', '1.5', '2.0'):
        go('k4_qs' + qs, S4, QS=qs)
    go('k1_qs1.0', S1)
    go('k4_q1.75', S4, Q='1.75')
