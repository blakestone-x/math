"""Replay rational-six.md and solve balanced finite-width examples."""
from fractions import Fraction as F
from math import factorial, sqrt, pi, tanh
from pathlib import Path
from functools import cache
import json

import numpy as np
from scipy.optimize import brentq, root

if not __debug__:
    raise RuntimeError("Tests require assertions enabled")


def witness():
    e = F(1, 100)
    D = 2-3*e
    s = [F(0), e, 2*e, F(1)]
    r = [F(0), e**2, -e**2, F(0)]
    edges = [(0,3),(0,1),(0,2),(1,3),(2,3),(1,2)]
    caps = [354,20,78,355,348,8]
    q = [F(1,2), F(1,3), F(2,3), (1-e)/D, (1-2*e)/D, -1/(3*D)]
    particles = [F(0)]*4
    moment = [F(0)]*4
    crossings = set()
    for ((i,j), cap, x) in zip(edges,caps,q):
        slope = s[j]-s[i]
        z = (r[i]-r[j])/slope
        X = 3+(1+s[i])*z+r[i]
        crossings.add(z)
        assert slope > 0 and 1-abs(X-3)/2 > 0
        assert slope*abs(x)**3 < (F(cap,1000)*(1-abs(X-3)/2))**2
        particles[i] += x
        particles[j] -= x
        moment[i] += x*z
        moment[j] -= x*z
    assert len(crossings) == 6 and not any(moment)
    assert particles == [F(3,2),0,0,F(-3,2)] and sum(caps)<1166
    for x,b in [(F(3),20),(F(13,4),25)]:
        assert sum(x**j/factorial(j) for j in range(12))>b
    # pi > 3.14 by Machin's identity and first alternating bounds.
    assert 16*(F(1,5)-F(1,5)**3/3)-4*F(1,239)>F(314,100)
    assert F(1415,1000)**2>2
    ratio = F(41,42)*F(3,2)**3/F(1166,1000)**2*3*F(314,100)/(8*F(1415,1000))
    assert ratio>F(2016,1000)
    print(f"PASS exact arithmetic: coefficient / K* > {ratio} > 2.016")
    return np.array(edges), *[np.array(x, float) for x in (s,r,q)]


def fweight(x):
    return .25/np.cosh(x/2)**2


edges, s, r, q = witness()
ii, jj = edges.T
slope = s[jj]-s[ii]
z0 = (r[ii]-r[jj])/slope
X = 3+(1+s[ii])*z0+r[ii]
M0 = 3*pi/(4*sqrt(2))
h0 = np.sqrt(np.abs(q)/(slope*fweight(X)*M0))
vstar = brentq(lambda x:x*tanh(x/2)-3,3.,4.)
Kstar = 9/4*vstar**3*fweight(vstar)
B = sum(np.sqrt(slope/fweight(X))*np.abs(q)**1.5)
R2 = 3*pi/(8*sqrt(2))
limit = R2 * (9/4)*27*(3/2)**3/B**2/Kstar


@cache
def quadrature(t, n):
    # z=g(E-6), normalized crossing scale t h. Integrate all six tails.
    steps = np.r_[0., 2.**np.arange(-1, 1+int(np.ceil(np.log2(130/t))))]
    offsets = t*h0[:,None]*np.r_[-steps[::-1],steps]
    panels = np.unique(np.clip((z0[:,None]+offsets).ravel(), -110., 110.))
    a, weights = np.polynomial.legendre.leggauss(n)
    half = np.diff(panels)/2
    z = ((panels[:-1]+half)[:,None]+half[:,None]*a).ravel()
    wt = (half[:,None]*weights).ravel()
    logit = 3 + (1+s)*z[:,None]+r
    # Avoid subtracting nearly identical occupations or logits.
    affinity = slope*(z[:,None]-z0)
    df = np.sinh(affinity/2)/(
        2*np.cosh(logit[:,ii]/2)*np.cosh(logit[:,jj]/2))
    return z, df*wt[:,None]/t**2, affinity/t


def compute(t, n, factors, *, verify=False):
    z, df, affinity = quadrature(t,n)
    widths = t*h0*np.r_[1.,factors,1.]
    P = np.tile(np.eye(4,dtype=complex),(len(z),1,1))
    for k,(i,j) in enumerate(edges):
        x = (z-z0[k])/widths[k]-np.sign(q[k])
        den = (x*x-1+1j*sqrt(2)*x)[:,None]
        a = P[:,:,i].copy()
        b = P[:,:,j].copy()
        re = (x*x)[:,None]
        P[:,:,i] = ((re+1j/sqrt(2))*a-b/sqrt(2))/den
        P[:,:,j] = (a/sqrt(2)+(re-1j/sqrt(2))*b)/den
    S = P @ P.transpose(0,2,1)
    if verify:
        assert np.max(np.abs(S-S.transpose(0,2,1))) < 3e-14
        assert np.max(np.abs(S @ S.conj().transpose(0,2,1)-np.eye(4))) < 3e-14
    flow = np.abs(S[:,ii,jj])**2*df
    current = flow.sum(axis=0)
    moment = (z[:,None]*flow).sum(axis=0)
    entropy = (affinity*flow).sum(axis=0)
    assert np.all(entropy > 0)
    balances = []
    for k in (1,2):
        sign = (jj==k).astype(int)-(ii==k).astype(int)
        balances.extend((sign@current,100*(sign@moment)))
    return np.array(balances), current[:3].sum(), entropy.sum(), moment[:3].sum()


def measure(t, factors):
    balances,J,ent,hot = compute(t,32,factors,verify=True)
    residual = float(max(abs(balances)))
    assert residual < 3e-9 and abs(hot/(t*ent)-1)<1e-5
    P = 6*t*t*J
    Q = 6*(2*t*t*J)+4*t**3*ent
    delta = t*ent/(3*J+t*ent)
    ratio = P/(Kstar*delta**2)
    assert P>0 and Q>0 and delta>0 and ratio>2
    return dict(t=t, factors=list(factors), P=P, Q=Q, delta=delta,
                ratio=ratio, residual=residual)


def main():
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--solve', action='store_true',
                        help='solve widths again and replace cascade.json')
    args = parser.parse_args()
    data = Path(__file__).with_name('cascade.json')
    if args.solve:
        rows = []
        for t in [1e-6,3e-7,1e-7,3e-8,1e-8]:
            opt = root(lambda f:compute(t,18,f)[0],np.ones(4),tol=1e-11)
            assert np.max(abs(opt.fun))<1e-10 and min(opt.x)>.98
            rows.append(measure(t,opt.x))
        data.write_text(json.dumps(rows,indent=2)+'\n')
    rows = json.loads(data.read_text())
    assert len(rows)==5
    for row in rows:
        result = measure(row['t'],row['factors'])
        for key in ('P','Q','delta','ratio'):
            assert abs(result[key]/row[key]-1)<2e-7
        print(f"t={row['t']:.1e}, P={result['P']:.8g}, Q={result['Q']:.8g}, "
              f"gap={result['delta']:.8g}, ratio={result['ratio']:.8f}, "
              f"residual={result['residual']:.3g}")
    assert abs(rows[-1]['ratio']/limit-1)<1e-5
    print(f'PASS 5 cascades, fixed-state limit {limit:.8f}, '
          f'optimized lower bound {3*R2:.8f}')


if __name__ == '__main__':
    main()
