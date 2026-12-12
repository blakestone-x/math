"""Finite mode heat transport. Python 3, numpy, scipy. Run python heat.py."""
from math import exp, expm1, log, fsum, factorial, comb, sqrt
from functools import lru_cache
from scipy.integrate import quad
from scipy.special import digamma, zeta
from numpy import euler_gamma
from decimal import Decimal, localcontext

def energy_density(k,z):
    p=z*z*(1-z)**2
    d=2*z*(1-z)*(1-2*z)
    dd=2-12*z+12*z*z
    return exp(-2*k*z)*((k*k*p)**2+2*(k*(d-k*p))**2+(dd-2*k*d+k*k*p)**2)

@lru_cache(None)
def one(k):
    # Single wall, unscaled. Integrate directly at low k to avoid cancellation.
    if k<16:
        return quad(lambda z: energy_density(k,z),0,1,epsabs=1e-14)[0]
    t=1/k
    return t*(2+t*(-12+t*(48+t*(-108+t*108))))-exp(-2*k)*t*(2+t*(12+t*(48+t*(108+t*108))))

def energy(K):
    E=fsum(one(k) for k in range(1,min(15,K)+1))
    if K>=16:
        x=float(K+1)
        E+=2*(digamma(x)-digamma(16.))
        E+=fsum(c*(zeta(j,16.)-zeta(j,x)) for j,c in enumerate((-12,48,-108,108),2))
        E-=fsum(exp(-2*k)*(2/k+12/k**2+48/k**3+108/k**4+108/k**5)
                for k in range(16,min(K,40)+1))
    return 2*E

def profile(K,single=False):
    # Return z^4 sum k² exp(-2kz) for one wall.
    if single:
        return lambda z: z*z*(K*z)**2*exp(-2*K*z)
    if K<=32:
        return lambda z: z*z*fsum((k*z)**2*exp(-2*k*z) for k in range(1,K+1))
    # mu[j]=sum_{k=1}^K (k/K)^j / K by a telescoping binomial identity.
    inv=1/K
    mu=[1.]
    for j in range(1,21):
        mu.append(((1+inv)**(j+1)-inv**(j+1))/(j+1)-fsum(comb(j+1,i)*mu[i]*inv**(j-i) for i in range(j))/(j+1))
    coeff=[mu[i+2]/factorial(i) for i in range(19)]
    def wall(z):
        x=2*z
        y=K*x
        if y<1:
            a=0.
            for c in reversed(coeff): a=c-y*a
            return z*(y*.5)**3*a
        h=-expm1(-x)
        r=exp(-x)
        num=r*(1+r)
        if y<60:
            w=K*h
            num-=exp(-y)*(w*w*r+2*w*r+num)
        return z*(z/h)**3*num
    return wall

def evaluate(B,K,single=False,tol=2e-11):
    E=2*one(K) if single else energy(K)
    A2=B*B/E
    wall=profile(K,single)
    # u=-log(2z). Integrate A²/Nu, keeping the long logarithmic plateau O(1).
    def integrand(u):
        z=.5*exp(-u)
        D=.5*((1-z)**4*wall(z)+z**4*wall(1-z))
        return 2*(A2*z)/(1+A2*D)
    end=max(45.,log(A2)+45)
    pts=sorted(set(p for u in [0,log(K),log(A2),.25*log(A2)+.5*log(K)]
                   for p in [u-8,u,u+8] if 0<p<end))
    res,err=quad(integrand,0,end,points=pts,epsabs=tol,epsrel=tol,limit=500)
    return A2/res, (err+exp(log(A2)-end))/res, E

def direct(B,K):
    E=2*fsum(quad(lambda z:energy_density(k,z),0,1,epsabs=1e-14)[0] for k in range(1,K+1))
    def resistance(z):
        D=fsum((k*z*z*(1-z)**2*exp(-k*w))**2 for w in (z,1-z) for k in range(1,K+1))
        return 1/(1+.5*B*B/E*D)
    return 1/quad(resistance,0,1,epsabs=1e-13,epsrel=1e-12,limit=500)[0],E

def check():
    for B,K in [(2,4),(10,43),(16,256),(1e4,128)]:
        v,err,E=evaluate(B,K)
        d,H=direct(B,K)
        print("direct",B,K,"relative differences Nu, E",v/d-1,E/H-1)
        assert max(abs(v/d-1),abs(E/H-1))<1e-10

def logarithmic_cutoff(p):
    with localcontext() as ctx:
        ctx.prec=2*p+50
        return int(Decimal(10)**(2*p)/(p*Decimal(10).ln()))

def table():
    print('log10_B,cutoff,Nu,Nu_over_prediction,quad_relative_estimate,energy')
    for p in [1,2,3,4,6,10,20,40,80,120,150]:
        B=10.**p
        for label,K in [('B^2',10**(2*p)),('B^2/logB',logarithmic_cutoff(p))]:
            v,e,H=evaluate(B,K)
            print(f'{p},{label},{v:.12g},{(v/B/B)*(256*log(B)**2):.12g},{e:.3g},{H:.12g}')
    print('log10_B,k_of_best_single_1_to_128,best_Nu,Nu_k1')
    for p in [1,2,3,4,6,10,20]:
        B=10.**p
        values=[evaluate(B,k,True)[0] for k in range(1,129)]
        print(f'{p},{1+values.index(max(values))},{max(values):.12g},{values[0]:.12g}')

if __name__=='__main__':
    check()
    table()
