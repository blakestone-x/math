"""Sharper all-energy peak and uniform comparison using integer Bernstein tests.

Run beside finite.py and witness.json, or pass that directory as the first
argument. Requires Python 3.11+ and the sibling elliptic calculator only.
"""
from fractions import Fraction as F
from math import factorial, isqrt
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError('Enable assertions')
source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
sys.path.insert(0, str(source))
import finite as proof

Z = proof.Z
H = proof.H
eps = F(proof.R,Z)
width_lo = F('1.00104800152449')
width_hi = F('1.00104800152451')


def width(row):
    # Reuse finite.py's disk checks and rational residue estimates.
    proof.bounds()
    P, Q = [0,-row['h'],0,H], [row['c']]
    for a,b in zip(row['a'],row['b'],strict=True):
        P = proof.multiply(P, a-H, H+a)
        Q = proof.multiply(Q, H+b, b-H)
    mass, second = 0,0
    for x,y in row['centers']:
        z = F(x,Z),F(y,Z)
        g = tuple(u-v for u,v in zip(proof.logd(P,z),proof.logd(Q,z)))
        mass += (2 if x else 1)*proof.divide((F(1),F(0)),g)[1]
        second += (2 if x else 1)*proof.divide(proof.times(z,z),g)[1]
    e = F('1e-20')
    assert (8+16*39*10**6)*21*eps < e
    assert mass>e and second>e
    assert width_lo**2 < 3*(second-e)/(mass+e)
    assert 3*(second+e)/(mass-e) < width_hi**2


def mul(p,q):
    out = [0]*(len(p)+len(q)-1)
    for j,a in enumerate(p):
        for k,b in enumerate(q):
            out[j+k] += a*b
    return out


def phases(centers):
    # y=(Z*x)^2. Return the numerator and denominator of the phase
    # derivative with respect to the original unscaled x.
    p,q = [],[1]
    for u,v in centers:
        assert v-proof.R>Z//1000
        if u:
            r = u*u+v*v
            a,b = [4*Z*v*r,4*Z*v],[r*r,2*(v*v-u*u),1]
        else:
            a,b = [2*Z*v],[v*v,1]
        p = [x+y for x,y in zip(mul(p,b),mul(q,a),strict=True)]
        q = mul(q,b)
    return p,q


def certify_positive(coefficients):
    # Compactify via y=Z^2*t/(1-t). Multiply by (1-t)^d*d! to get
    # an integer Bernstein control polygon on [0,1].
    d = len(coefficients)-1
    controls = [a*Z**(2*k)*factorial(k)*factorial(d-k)
                for k,a in enumerate(coefficients)]

    def nodes(b,depth):
        if min(b)>0:
            return 1,depth
        assert depth<96 and b[0]>0 and b[-1]>0
        left,right = [],[]
        for k in range(d+1):
            left.append(b[0]<<(d-k))
            right.append(b[-1]<<(d-k))
            b = [x+y for x,y in zip(b,b[1:])]
        n1,d1 = nodes(left,depth+1)
        n2,d2 = nodes(right[::-1],depth+1)
        return n1+n2,max(d1,d2)

    return nodes(controls,0)


def branch(centers,sign,x,lo,hi):
    p,q = phases(centers)
    # The imaginary part of every actual root and its center exceeds
    # 1/1000, so the total absolute kernel error is bounded uniformly.
    error = 42*10**6*eps
    ceiling = hi/width_hi-error
    coeffs = [ceiling.numerator*b-ceiling.denominator*a
              for a,b in zip(p+[0],q,strict=True)]
    count,depth = certify_positive(coeffs)
    def evaluate(poly):
        return sum(a*(Z*x)**(2*k) for k,a in enumerate(poly))
    assert width_lo*(evaluate(p)/evaluate(q)-error)>lo
    print('A'+sign,'positive Bernstein panels',count,'depth',depth)
    print('normalized peak strictly between',float(lo),'and',float(hi))


def compare(upper):
    proof.benchmark()
    pl,pu = proof.pi_bounds(Z)
    t = pl*isqrt(42*Z*Z)//(2*Z)
    q = F(proof.exponential(t,Z)[1],Z)
    assert 0<q<F(1,6)
    m = 16*q/((1-q*q)*(1+2*q))**4
    assert 0<m<F(1,2)
    K = F('.000606786')
    assert 16*m*m*(1-m)/(2-m)**4<K*K
    assert sum(F(8**i,factorial(i)) for i in range(50))>1/K
    lower = (1-(11*K)**2/2+2*(1-F('1e-6'))*Z/pu)/K
    assert lower>F('2697.15')
    assert upper < F('.6065')*F('2697.15')
    print('power-optimal profile edge exceeds 2697.15 whenever loss is at most one ppm')
    print('PASS over 39.35 percent less peak delay')


if __name__=='__main__':
    row = json.loads((source/'witness.json').read_text())
    width(row)
    upper = F('1635.63758466')
    branch(row['centers'][::2],'-',F('1.00104183731'),F('1635.63758465'),upper)
    branch(row['centers'][1::2],'+',F('1.00097567545'),F('415.42343668'),F('415.42343669'))
    compare(upper)
