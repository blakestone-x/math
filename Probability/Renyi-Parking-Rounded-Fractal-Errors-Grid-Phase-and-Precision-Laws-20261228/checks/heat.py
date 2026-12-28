"""Independent computations of the heat and list sides.
For Q(t)=sum b_i exp(-a_i t) the heat calculation uses a Gaussian integral.
The list side includes Laguerre inversion in rational arithmetic.
"""
from fractions import Fraction as F
from math import sqrt, exp, log, comb, pi
import numpy as np
from scipy.integrate import quad
from scipy.special import i0e, i1e, gammainc, j1

def ratio_mixture(r,c,limit):
    d=[sum(b*c**j/(a+c)**(j+1) for a,b in r) for j in range(limit)]
    norm=sum(b*v/(a+u) for a,b in r for u,v in r)
    heat=sum(b*v/(a+u+a*u/c) for a,b in r for u,v in r)
    direct=sum(c*di**2 for di in d)
    rem=sum(b*v/(a+u+a*u/c)*(c*c/((c+a)*(c+u)))**limit for a,b in r for u,v in r)
    assert heat==direct+rem
    co=[sum(F(comb(j,k)*(-2)**k)*d[k] for k in range(j+1)) for j in range(limit)]
    inverse=2*c*sum(z*z for z in co)
    pred=sum(b*v/(a+u)*(((a-c)*(u-c))/((a+c)*(u+c)))**limit for a,b in r for u,v in r)
    assert norm==inverse+pred
    return tuple(float(x/norm) for x in (heat,direct,inverse))

def block_Q(c):
    # Unit disk indicator under heat time 1/(4c).
    # Average area of intersection of two unit disks with Gaussian separation.
    overlap=lambda r: (2*np.arccos(r/2)-r*sqrt(max(0.,4-r*r))/2)/pi
    heat=quad(lambda v: exp(-v)*overlap(sqrt(v/c)),0,min(50,4*c),
              epsabs=2.e-12, epsrel=2.e-12)[0]
    n=int(c+20*sqrt(c)+200)
    d=gammainc(np.arange(1,n+1),c)/c
    rank=c*np.sum(d*d)
    skellam=1-i0e(2*c)-i1e(2*c)
    assert max(abs(heat-rank),abs(skellam-rank))<1e-10
    return heat,rank,skellam

def slow_Q(c):
    # Q=1/(1+t). d_j = E[1/(c+T)], T shape j+1, unit gamma.
    # Its positive exponential mixture gives a second integral for the heat norm.
    # Fourier transform squared integrated analytically in the Gaussian mixture.
    def pair(u):
        x=u*u/c
        f=1+x/(4*u)
        return exp(-u)*(np.arctanh(sqrt((f-1)/f))/sqrt((f-1)*f) if f>1 else 1.)
    heat=quad(pair,0,60,epsabs=1.e-12,epsrel=1.e-12)[0]
    # Forward recurrence j*d_j=1-c*d_(j-1) is stable here for c<=1.
    d=quad(lambda t: exp(-t)/(c+t),0,60,epsabs=1.e-12,epsrel=1.e-12)[0]
    d0=d
    ss=d*d
    for j in range(1,100001):
        d=(1-c*d)/j
        ss+=d*d
    assert -.0000000001<heat-c*ss<c/100000+1e-10
    return heat,c*ss,c*d0*d0/heat

if __name__=='__main__':
    print('Exponential mixture, exact rational identities through 32 ranks')
    print('c heat 32-rank-fraction 32-Laguerre-fraction')
    mix=[(F(1,3),F(1,2)),(F(1),F(3,10)),(F(7,2),F(1,5))]
    prev=0.
    for c in (F(1,20),F(1,5),F(1,2),F(1),F(2),F(5),F(20)):
        vals=ratio_mixture(mix,c,32)
        assert vals[0]>prev
        prev=vals[0]
        assert abs(ratio_mixture([(F(1),F(1))],c,8)[0]-2*c/(1+2*c))<1e-14
        print(c,*(f"{v:.10f}" for v in vals))
    print('Indicator of [0,1], disk overlap / Poisson ranks / Skellam')
    prev=0.
    for c in (.001,.01,.1,1.,10.,100.,1000.):
        vals=block_Q(c)
        assert vals[0]>prev
        prev=vals[0]
        print(c,*(f"{v:.10f}" for v in vals))
    print('Q=1/(1+t), Gaussian mixture / partial ranks / fraction from first rank')
    prev=0.
    for c in (1e-9,1e-6,1e-3,.1,1):
        vals=slow_Q(c)
        assert vals[0]>prev
        prev=vals[0]
        print(c,*(f"{v:.10f}" for v in vals))
