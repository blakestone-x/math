"""Floating diagnostics for blur.md. Python 3 with NumPy and SciPy.

Use the established certificate centers to measure the actual binned
profiles. A separate quadrature evaluates the order-independent limit.
No numerical result enters the proof. The optional argument selects
the folder containing the cubic paper's two certificate JSON files.
"""
import json
from math import exp, log, pi, sqrt, comb
from pathlib import Path
import sys

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq
from scipy.special import ellipj, ellipkm1, expit

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def mesh(points, order):
    q = np.asarray(points)
    x, w = leggauss(order)
    z = (q[1:, None]+q[:-1, None] + np.diff(q)[:, None]*x)/2
    return z.ravel(), (np.diff(q)[:, None]*w/2).ravel()


def limit(a, order=24):
    # Transform u=e^{-w}, evaluating z*J(z) without subtracting large
    # logarithms near the origin of the original elliptic integral.
    top = max(0., log(a))
    w, weights = mesh(np.linspace(0., top+50, 1+int((top+50)/2)), order)
    base = weights*ellipkm1(np.exp(-2*w))*(2/pi)

    def values(z):
        y = np.sum(expit(np.log(z[:, None])-w) * base[None, :], axis=1)
        b = z <= 1
        phi = np.empty_like(z)
        psi = np.empty_like(z)
        sn, cn, dn, _ = ellipj(y[b]/z[b], z[b]**2)
        phi[b],psi[b] = cn, sn*dn
        sn, cn, dn, _ = ellipj(y[~b], z[~b]**-2)
        phi[~b],psi[~b] = dn, sn*cn/z[~b]
        deficit = 1-phi
        deficit[~b] = sn**2/(z[~b]**2*(1+dn))
        return phi, psi, deficit

    x,wt = mesh([0., min(a,1.)], order)
    _, ps, deficit = values(x)
    A = np.dot(wt, ps)
    C = 2*np.dot(wt*x, deficit)
    if a>1:
        y, wt = mesh(np.linspace(0., top, 2+int(top*2)), order)
        z = np.exp(y)
        _, ps, deficit = values(z)
        A += np.dot(wt*z, ps)
        C += 2*np.dot(wt*z*z, deficit)
    phi, _, deficit = values(np.array([float(a)]))
    C -= a*a*deficit[0]
    return A, 8*A/(3*pi*phi[0]), 2*C/(3*phi[0])


def diagnostics(row, order, bins=None):
    n = row['n']
    scale = 10**82
    c = row['x']+[scale]
    k = 2*abs(c[-2])/scale
    loss = 1-pi*c[-3]/scale
    s = pi*sqrt(n/2)

    def centered(terms):
        # Compute the coefficients after x=1+r by integer arithmetic.
        # Using the unshifted monomial basis near x=1 loses digits.
        return np.array([sum(comb(j,i)*coef for j,coef in terms if j>=i)/scale
                         for i in reversed(range(n+1))])

    m = n//2
    p = centered([(2*i+n%2,c[i]) for i in range(m)]+[(n,scale)])
    q = centered([(2*i,c[m+i]) for i in range(m)])

    def measure(a):
        pts = [0.,a]
        while pts[-1] > 1.:
            pts.append(pts[-1]/2)
        nodes, weights = mesh(sorted(pts),order)
        nodes = np.r_[-nodes,nodes]
        weights = np.r_[weights,weights]

        def integral(shift):
            r = k/2*nodes-shift*loss
            p2, q2 = np.polyval(p,r)**2, np.polyval(q,r)**2
            return np.dot(weights,(p2-q2)/(p2+q2))

        return brentq(integral, 0., 3., xtol=1.e-13)

    if bins is None:
        bins = (.5, 2., 6., sqrt(1.5*s), k**(-.5), .4/k)
    return np.array([measure(a) for a in bins])


def main():
    print('a, A(a), B(a)')
    err = 0.
    for a in (.0001, .5, 1., 2., 6., 10., 100., exp(10.), exp(20.), exp(40.)):
        A, B, C = limit(a)
        v, w, u = limit(a, 36)
        err = max(err, abs(A-v), abs(B-w), abs(C-u))
        assert A>0 and B>0
        print('%14.5g %13.9f %13.9f' % (a, A, B))
    print('maximum limit quadrature discrepancy %.3g' % err)
    assert err < 1.e-8
    folder = Path(__file__).resolve().parent.parent/'2026-12-19-cubic'
    if len(sys.argv)>1:
        folder = Path(sys.argv[1])
    data = {r['n']:r for name in ('boxes.json','boxes9-20.json')
            for r in json.loads((folder/name).read_text())}
    print('measured inward shifts divided by the elliptic loss')
    print('order    a=.5        a=2         a=6        cross       rho=.5      h=.2')
    err = 0.
    measured = {}
    for n in (8, 10, 12, 14, 16, 18, 20):
        x = diagnostics(data[n], 24)
        y = diagnostics(data[n], 40)
        measured[n] = x
        assert min(x)>0
        err = max(err, np.max(abs(x-y)))
        print('%3d  '%n+' '.join('%11.7f'%u for u in x))
    targets = [limit(a)[1] for a in (.5,2.,6.)]+[2/3, 5/6, 1.]
    print('limit'+' '.join('%11.7f'%u for u in targets))
    print('cross = a=sqrt(1.5*s), rho=.5 uses a=1/sqrt(kappa)')
    print('maximum two-grid discrepancy %.3g' % err)
    assert err<1.e-8
    print('absolute errors with correction (6)')
    print('order      a=.5       a=2        a=6      cross      rho=.5')
    for n,x in measured.items():
        s = pi*sqrt(n/2)
        k = 2*abs(data[n]['x'][-1])/10**82
        def predict(a):
            _, B, C = limit(a)
            return ((s+1)*B+C)/(s+.5)
        y = np.array([predict(a) for a in (.5, 2., 6., sqrt(1.5*s), k**(-.5))])
        print('%3d  '%n+' '.join('%10.3g'%u for u in abs(x[:5]-y)))
    assert max(abs(x[:5]-y)) < .01


if __name__=='__main__':
    main()
