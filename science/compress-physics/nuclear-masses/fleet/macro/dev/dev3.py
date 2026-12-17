from dev import *
import numpy as np, math
# locally weighted fit, spread = weighted in-sample rms, recalibrated online by recent z-scores
TZ = '''import numpy as np
R = []
P = []
S = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [%(F)s]
    y = np.array(list(known.values()))
    R.append(x)
    m = 0
    s = 1e4
    if len(y) > 1:
        X = np.array(R[:-1])
        u = %(K)s
        c = np.linalg.lstsq(X * u[:, None], y * u, rcond=%(RC)s)[0]
        r = (y - X @ c) * u
        z = ((y - P) / S)[-%(M)s:]
        m = c @ x
        s = (r @ r / (u @ u)) ** 0.5 + %(EPS)s
        S.append(s)
        s *= (z @ z / len(z)) ** 0.5
    else:
        S.append(s)
    P.append(m)
    return m, [%(MIX)s]
'''
D2 = '((X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2)'
MIX0 = '(0.9, s), (0.1, 4 * s), (0.01, 3e4)'

def zdump(tag):
    p = L + '/fleet/macro/model_%s.py' % tag
    src = open(p).read()
    mod = check.load_model(src, p)
    rows = check.load_data()
    known = {}
    zs = []
    for z, n, x, sg in rows:
        mu, comps = check._components(mod.predict(z, n, sg, known))
        zs.append((x - mu) / math.hypot(comps[0][1], sg))
        known[(z, n)] = x
    zs = np.abs(np.array(zs))
    qs = [0.1, 0.25, 0.5, 0.75, 0.9, 0.95, 0.99, 0.999]
    print('   |z| quantiles', ' '.join('%.2f:%.2f' % (q, np.quantile(zs, q)) for q in qs))

if __name__ == '__main__':
    for F, fn in ((F6, '6'), (FB, 'B')):
        for q in ('1', '1.5', '2'):
            for M in (30, 100):
                t = 'z%s_q%s_M%d' % (fn, q, M)
                run(t, TZ % dict(F=F % (), K=D2 + ' ** -%s' % q, RC='None', M=M, EPS='1', MIX=MIX0))
    zdump('zB_q1.5_M30')
