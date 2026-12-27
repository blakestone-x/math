"""Shaped-pulse examples and consistency checks for Sections 11 and 12.

The numerical demo uses a *known reference-subtracted* current. All times are
dimensionless. The proof of the error guarantee uses infinite tails, while
the example cuts the transform at a much smaller error than the input noise.
"""
from math import pi, sqrt, exp, log, erfc, fsum
from fractions import Fraction as Q
from itertools import product
from random import Random
from scipy.integrate import quad

a,b=log(2)/pi,log(1.5)/pi
def drive(t,M):
    """Effective uniform heating at physical time t, read out at time 1."""
    if not 0 <= t < 1:
        return 0.
    s=1-t
    def rho(d):
        return d*exp(-d*d/(4*s))/(2*sqrt(pi)*s**1.5)
    return (1+s)*rho(a)-(.75)**(M+4)*rho(b)

def weight(n,M):
    """Inner-current excess per exchanged index, including factor six."""
    z=n*pi
    def integral(d,linear):
        # Analytic truncated Laplace integral and its negative derivative.
        left=.5*exp(-d*z)*erfc(d/2-z)
        # For z>25 the right term is below double-precision significance here.
        right=0. if z>25 else .5*exp(d*z)*erfc(d/2+z)
        return left+right+linear*d/(2*z)*(left-right)
    return 6*(integral(a,1)-.75**(M+4)*integral(b,0))

def setup(M):
    if not 1<=M<=36:
        raise ValueError("Double-precision demonstration supports M=1..36.")
    w=[weight(j,M) for j in range(1,M+121)]
    thresholds=[.5*fsum(w[i:]) for i in range(M)]
    return w,thresholds

def decode(excess,w,thresholds):
    bits=[]
    for j,threshold in enumerate(thresholds):
        on=excess>threshold
        bits.append(int(on))
        excess-=on*w[j]
    return tuple(bits)

def check():
    if not __debug__: raise RuntimeError('Enable assertions.')
    c=Q(3,4)**4
    q=Q(2,3)
    first=sum(Q(1,2)**j-c*q**j for j in range(1,5))
    after=c*q**5/(1-q)-Q(1,16)
    assert first+after==Q(126,256)
    assert 1-c-first-after==Q(49,256)
    print('Exact scaled residual before the factor six:',1-c-first-after)
    rng=Random(701)
    count=0
    for M in (1,4,8,12,20,28,36):
        w,th=setup(M)
        for j in (1,2,M,M+1,M+3,M+7):
            t=quad(lambda t: 6*drive(t,M)*exp(-(j*pi)**2*(1-t)),
                   0,1,points=[.8,.96,.995,.999,.9999],
                   epsabs=1e-22,epsrel=3e-12,limit=300)[0]
            assert abs(t-w[j-1])<2e-11*2**(-min(j,M)),(M,j,t,w[j-1])
        gap=min(w[j]-fsum(map(abs,w[j+1:])) for j in range(M))
        assert gap>=6*49/256*2**(-M)
        prefixes=(product((0,1),repeat=M) if M<=12 else
                  (tuple(rng.randrange(2) for _ in range(M)) for k in range(4096)))
        # Extreme signed tails include a finite subset and a cofinite subset.
        tails=[fsum(v for v in w[M:] if v>0),fsum(v for v in w[M:] if v<0)]
        for prefix in prefixes:
            r=fsum(v for v,j in zip(w,prefix) if j)
            for tail in tails:
                for sign in [-1,1]:
                    y=r+tail+sign*.499*(2**(-M))
                    assert decode(y,w,th)==prefix,(M,prefix,y)
                    count+=1
        print(f'M={M:2d}  min gap divided by 2^(-M) = {gap*2**M:.6f}')
    print(count,'noisy decodes passed, with quadrature cross-checks.')

if __name__=='__main__':
    check()
