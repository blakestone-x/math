"""Ranking proxy for a q by q fractional pixel grid.

The symmetric hexagonal kernel comes from a common uniform position
modulo one. No stochastic walk or parking asymptotic enters the finite
cell masses. The proxy is an expected maximum over independent Poisson
counts. It is not the actual finite-eta Bayes success.
"""
import math
from math import exp, expm1, log, log1p, gamma, sqrt

def G(v):
    return -expm1(-v)/v if v else 1.

def mixed_m(v,b):
    # y=(v-1,b), b>=0, 0<v<=1, b<=1-v.
    if b==0: return v*v/2
    return .5*(v*v*(1+log1p(b/v))+b*v-b*b*log1p(v/b))

def kernel0(x,y):
    return max(0.,1-max(abs(x),abs(y),abs(x+y)))

def mu_quadrature(a,b):
    # Independent numerical integration: uniform fractional origin z.
    # For fixed z and total slack r integrate the admissible first
    # gap over [0,r], then integrate the length divided by r.
    import scipy.integrate as it
    def at_z(z):
        l=max(0.,z+a-1); u=max(0.,z+a)
        L=max(l,z+a+b-1); U=max(0.,z+a+b)
        if L>=U or u<=l: return 0.
        mid=min(U,max(L,u))
        first=(mid-L) - (l*log(mid/L) if l>0 and mid>L else 0.)
        last=(u-l)*log(U/mid) if U>mid else 0.
        return first+last
    knots=sorted(x for x in (-a,1-a,-a-b,1-a-b) if 0<x<1)
    return it.quad(at_z,0.,1.,epsabs=2.e-13,epsrel=2.e-13,points=knots)[0]

def frontier(q,t):
    """All negative quadrant marks plus both mixed edges with sum <= 0.
    Marks with sum > 0 are omitted here. They are included in the separate
    full small-grid check. Entries (zero mass, integrated mass, multiplicity).
    """
    # Coordinates are (i-t)/q. Negative indices range 1-q ... 0.
    for j in range(q):
        u=1-(j+2*t)/q
        if u>0: yield u,u*u/2,j+1
    for i in range(1,q+1):
        v=(i-t)/q
        for j in range(1,q+1-i+int(2*t)):
            b=(j-t)/q
            yield v,mixed_m(v,b),2

def all_cells(q,t):
    for i in range(1-q,q+1):
        for j in range(i,q+1):
            x,y=(i-t)/q,(j-t)/q
            p=kernel0(x,y)
            if p>1.e-14:
                yield p,mu_quadrature(x,y),1 if i==j else 2

def ranked(eta,q,t,full=False):
    cells=list(all_cells(q,t) if full else frontier(q,t))
    if full:
        assert abs(sum(p*k for p,m,k in cells)/q**2-1)<1.e-11
    vals=sorted(((p/m,k*m*eta/q**2) for p,m,k in cells),reverse=True)
    prev=0.; score=0.
    for ratio,cost in vals:
        score+=exp(-prev)*(-expm1(-cost))*ratio/eta
        prev+=cost
        if prev>70: break
    return score

def span(eta,q,t):
    ell=1-(2*t)%1
    mass=0.;score=0.
    for j in range(q):
        u=(j+ell)/q
        cost=eta*u*u/(2*q)
        score+=exp(-mass)*G(cost)*u/q
        mass+=cost
        if mass>70: break
    return score

def branch(eta,q,t):
    v=(1-t)/q
    return 2*(q-1)*v/q**2*G(eta*(q-1)*v*v/q**2*log(1/v)) if q>=2 else 0.

def test():
    import random
    rng=random.Random(8903)
    largest=0.
    for _ in range(150):
        a=rng.random()-1
        b=(rng.random()-.5)*(-a)
        p=kernel0(a,b)
        if p==0: continue
        m=p*p/2 if b<=0 else mixed_m(a+1,b)
        numeric=mu_quadrature(a,b)
        largest=max(largest,abs(m-numeric))
        assert abs(m-numeric)<1.e-10
    print("All active mass quadratures below 1e-10 absolute error")
    print("q t q*max_ratio^-1 (predicted ell/2) full/proxy")
    for q in (1,2,4,11,23):
        for t in (.1,.45,.51,.73,.98):
            full=list(all_cells(q,t))
            assert abs(sum(p*k for p,m,k in full)/q**2-1)<1.e-10
            z=q/max(p/m for p,m,k in full)
            assert abs(z-(1-(2*t)%1)/2)<1.e-8
            print(q,t,f"{z:.7f}",f"{ranked(q**3,q,t,True)/ranked(q**3,q,t):.8f}")
    print("q eta/q^3 t proxy*eta^(2/3) span*eta^(2/3) ratio")
    for q in (8,32,128,384):
        for rho in (.01,1.,100.):
            for t in (.25,.75,.985):
                eta=rho*q**3
                score=ranked(eta,q,t)
                simple=span(eta,q,t)
                print(q,rho,t,f"{score*eta**(2/3):.8f} {simple*eta**(2/3):.8f} {score/simple:.9f}")
    print("continuous constant",f"{6**(2/3)*gamma(2/3)/3:.10f}")
    print("q log10eta V exponents, t=1-qV vs t=.5-qV; proxy ratio and predicted ratio")
    for q in (2,4,12):
        for e in (6,10,14,18):
            eta=10.**e
            for tag,v in [('broad',.5/sqrt(eta)),('window',sqrt(q/(eta*log(eta)))),('narrow',eta**(-.65))]:
                t=1-q*v
                high=ranked(eta,q,t)
                low=ranked(eta,q,t-.5)
                pred=1+branch(eta,q,t)/span(eta,q,t)
                print(q,e,tag,f"{high/low:.8f} {pred:.8f}")
if __name__=='__main__':
    test()
