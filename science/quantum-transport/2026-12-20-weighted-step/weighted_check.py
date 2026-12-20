"""Diagnostics for weighted.md. Python 3, SymPy, NumPy, SciPy.
These test finite gates, not the limit or an error certificate.
"""
import math
import sympy as sp
import numpy as np
from scipy.special import betainc, expit


def algebra(q):
    """Small exact test of numerator division and the sign choice at zero."""
    x,y,t=sp.symbols('x y t')
    r=max(q,1)
    R=1
    D=1
    P=0
    for width,mult in [(1,2*r),(3,4*r)]:
        R*=((x-sp.I*width)/(x+sp.I*width))**(mult//r)
        D*=(y+width**2)**mult
        P+=sp.Rational(mult,r*width)
    A=((2-R-1/R)/(4*x*x))**q if q else (2+R+1/R)/4
    N=sp.Poly(sp.cancel(A*D.subs(y,x*x)),x,domain=sp.QQ)
    assert all(k%2==0 for (k,),c in N.terms())
    N=sum(c*y**(k//2) for (k,),c in N.terms())
    assert sp.degree(N,y)<=sp.degree(D,y)
    assert sp.gcd(N,D)==1 and N.subs(y,0)==P**(2*q)*D.subs(y,0)
    # Exact division, clearing B_0's denominator.
    d=D*N.subs(y,-t*t)-N*D.subs(y,-t*t)
    Q,rem=sp.div(d,y+t*t,y)
    assert rem==0 and sp.degree(Q,y)<sp.degree(D,y)


def kernel(x):
    z=np.exp(-np.abs(x))
    with np.errstate(divide='ignore'):
        return np.log1p(z)-np.where(z<.5,np.log1p(-z),np.log(-np.expm1(-np.abs(x))))


def test(nu,order):
    # All lengths in units of a. Use a fixed padded finite lattice, with
    # a local eight-term lower bound in place of the general mass rule.
    ell=180.
    V=ell/nu+2*math.log(ell)
    q=int((nu+1)//2)
    r=max(q,1)
    n=math.ceil(V/2)
    h=V/n
    S=2*sum(kernel((j+.5)*h) for j in range(4))
    target=lambda v: nu*v+14*np.log(2+v)+12
    m=np.zeros(n+1)
    for j in range(-3,n+4):
        # Each panel [i,i+1] uses j=i-3,...,i+4. Their potential
        # is lowest at midpoint for equal masses. Move ghosts to ends.
        m[np.clip(j,0,n)]+=2*r*math.ceil(target((j+4)*h)/S/(2*r))
    centers=h*np.arange(n+1)
    def psi(v):
        return kernel(v[:,None]-centers)@m
    grid=np.linspace(0,V,2501)
    assert np.min(psi(grid)-target(grid))>-1e-8
    def logB(v):
        p=psi(v)/r
        if q:
            return 2*q*v-q*p-2*q*np.log(-.5*np.expm1(-p))
        return np.log(4.)-p-2*np.log1p(np.exp(-p))
    # The maximum of A(x) is A(0), using the phase derivative bound.
    P=np.dot(m/r,np.exp(-centers))
    pointwise=np.max(logB(grid))+2*q*math.log(P)
    def logA(u):
        z=u[:,None]-centers
        # m/r is even, so replacing arctan(x/gamma) by its distance
        # from the closest multiple of pi/2 leaves squared sine invariant.
        phase=(np.where(z>0,-1.,1.)*np.arctan(np.exp(-np.abs(z))))@(m/r)
        with np.errstate(divide='ignore'):
            if q:
                return 2*q*(np.log(abs(np.sin(phase)))-u)
            return 2*np.log(abs(np.cos(phase)))

    # Discretize the positive loss integral. Below W/2 use v=log(t/a),
    # then t=W sin(theta) in the final panel. The omitted tail v<-85
    # costs O(exp(-61)) for u>=-24 since A B<=1 there.
    X,Y=np.polynomial.legendre.leggauss(order)
    def panels(bounds):
        c,d=bounds[:-1,None],bounds[1:,None]
        return ((c+d+(d-c)*X)/2).ravel(),((d-c)*Y/2).ravel()
    split=V-math.log(2)
    v,y=panels(np.linspace(-85,split,math.ceil(85+split)+1))
    th,w=panels(np.linspace(math.pi/6,math.pi/2,5))
    z=np.r_[v,V+np.log(np.sin(th))]
    wt=np.r_[y/np.sqrt(1-np.exp(2*(v-V))),w/np.sin(th)]
    logwt=np.log(wt*2/math.pi)+logB(z)
    u=np.r_[np.linspace(-24,0,91),np.linspace(0,split,561),
            np.linspace(split,V+25,76)]
    A=logA(u)
    g=np.sqrt(expit(2*(V-u)))
    num=np.empty_like(u)
    for idx in np.array_split(np.arange(len(u)),32):
        diff=abs(z-u[idx,None])
        num[idx]=np.exp(A[idx,None]+logwt-diff-np.log1p(np.exp(-2*diff))).sum(axis=1)
    frac=num/g
    assert np.all((frac>=0)&(frac<=2))
    # One minus the partial binomial compensation times g.
    tail=betainc(math.ceil(4*ell)+1,.5,expit(2*(u-V)))
    error=.5*(tail+(1-tail)*frac)
    mid=(u>=0)&(u<=split)
    scaled=error[mid]*np.exp(nu*u[mid])*(2+u[mid])**12
    return q,pointwise,frac,scaled


if __name__=='__main__':
    for q in range(4):
        algebra(q)
    print("exact division and numerator checks passed for q=0,1,2,3")
    print("nu   q  sampled log(max AB)   max E/g   max scaled error   quadrature discrepancy")
    for nu in [.4,1.,1.7,2.99,3.,4.3,5.,6.5]:
        q,p,e,s=test(nu,24)
        _,_,e2,s2=test(nu,40)
        err=max(abs(e-e2).max(),abs(s-s2).max()/(1+s2.max()))
        print("%4g %d %16.7f %13.9g %15.7g %18.3g"%(nu,q,p,e2.max(),s2.max(),err))
        assert err<1e-8
        if nu==1:
            assert p>1
