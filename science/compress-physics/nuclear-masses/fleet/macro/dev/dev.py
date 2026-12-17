"""Dev driver: writes a model variant and scores it with the official checker."""
import os, sys
os.environ.setdefault("OMP_NUM_THREADS", "1")
L = '/home/user/math/science/compress-physics/nuclear-masses'
sys.path.insert(0, L + '/checker')
import check

def run(tag, src, detail=None):
    p = L + '/fleet/macro/model_%s.py' % tag
    open(p, 'w').write(src)
    try:
        check.static_check(src)
        r = check.score(p, detail)
        print('%-14s total %9.1f prog %5d data %9.1f rms %8.1f med %7.1f sec %5.1f' % (
            tag, r['total_bits'], r['program_bits'], r['data_bits'], r['rms_keV'],
            r['median_abs_keV'], r['seconds']), flush=True)
        return r['total_bits']
    except Exception as e:
        print(tag, 'ERR', type(e).__name__, e, flush=True)

# global fit, spread from the last M in-sample residuals
TG = '''import numpy as np
R = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [%(F)s]
    y = np.array(list(known.values()))
    R.append(x)
    if len(y) < 2:
        return 8e3 * A, 3e4
    X = np.array(R[:-1])
    c = np.linalg.lstsq(X, y, rcond=None)[0]
    r = (y - X @ c)[-%(M)s:]
    s = (r @ r / len(r)) ** 0.5
    return c @ x, [(0.9, s), (0.1, 4 * s), (0.01, 3e4)]
'''
# locally weighted fit
TL = '''import numpy as np
R = []


def predict(Z, N, sigma, known):
    A = Z + N
    x = [%(F)s]
    y = np.array(list(known.values()))
    R.append(x)
    if len(y) < 2:
        return 8e3 * A, 3e4
    X = np.array(R[:-1])
    u = %(K)s
    c = np.linalg.lstsq(X * u[:, None], y * u, rcond=%(RC)s)[0]
    r = (y - X @ c) * u
    s = (r @ r / (u @ u)) ** 0.5
    return c @ x, [(0.9, %(S1)s * s), (0.1, %(S2)s * s), (0.01, 3e4)]
'''
F6 = 'Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A, (1 - Z %% 2 - N %% 2) / A ** 0.5'
FB = ('Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A, (N - Z) ** 2 / A ** (4 / 3), '
      'Z ** (4 / 3) / A ** (1 / 3), A ** (1 / 3), abs(N - Z) / A, Z %% 2 / A ** 0.5, N %% 2 / A ** 0.5, '
      'Z %% 2 * (N %% 2) / A')
if __name__ == '__main__':
    run('g6_200', TG % dict(F=F6 % (), M=200))
    run('g6_40', TG % dict(F=F6 % (), M=40))
    run('gB_40', TG % dict(F=FB % (), M=40))
    K1 = '((X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2) ** -0.5'
    run('l6_p1', TL % dict(F=F6 % (), K=K1, RC='None', S1=1, S2=4))
    run('lB_p1', TL % dict(F=FB % (), K=K1, RC='None', S1=1, S2=4))
