"""Optional high-voltage direct-contact surplus diagnostic.

Uses NumPy and SciPy. The leading support comparison is evaluated at fixed
limiting prices for H=2, C=1, q=0.5. The large tilted integral is rescaled
before computation. No rigorous quadrature error bound is attempted.
"""
import numpy as np
from scipy.special import expit,roots_legendre
from scipy.optimize import root,brentq
from scipy.integrate import quad

q=.5
H=2
C=1
x,w=roots_legendre(48)
t=np.arange(0,72,1)
x=(t[:,None]+.5+.5*x).ravel()
w=np.tile(w,len(t))


def contact(t):
    # Integral over positive arguments doubled by symmetry.
    u=t*x
    lo,hi=np.minimum(u,0),np.maximum(u,0)
    a,b=expit(-x),expit(x)
    for _ in range(62):
        ell=(lo+hi)/2
        h=ell+b*np.expm1(ell)-a*np.expm1(-ell)
        lo,hi=np.where(h<=u,ell,lo),np.where(h<=u,hi,ell)
    j=(a-expit(-x-ell))*w
    return x@j,ell@j


def equations(y):
    t,s,p=y
    h,r=contact(t)
    c,u=contact(s)
    return [4*h-q,c-p+q,2*r+u+p-q/2]


def surplus(V,a,b):
    k=b*H/C-1
    hstar=b*V/(H*b-C)
    L=np.log((a-1)*hstar)
    assert L>1
    # y=w_C-h and xi=y+1+log L. Work only near the predicted direct band.
    def scaled(xi):
        y=xi-1-np.log(L)
        h=hstar+y/k
        c=(h+y)/b
        assert c>h
        u=(a-1)*h
        assert u>y
        # Optimize the two logits using displacements relative to h and w_C.
        ell=np.log(u)
        f=expit(-h)
        for _ in range(24):
            ell=np.log((u-ell+1-2*f+f*np.exp(-ell))/expit(h))
        U=np.exp((b-1)*c)
        W=np.exp(-b*c)
        tau=0.
        for _ in range(6):
            tau=(W*np.exp(-1-tau)-U*np.exp(1+tau)-2*U*W)/(1+U*W)
        # e^h times the exact direct minus sum-of-contacts support.
        cold=(1+tau)*(np.exp(-y-1-tau)*expit(h+y+1+tau)-np.exp(h-c)*expit(c))
        common=(ell-y)*expit(h)+(u-ell)*np.exp(-ell)*expit(h+ell)
        return common-(u-y)*np.exp(h-c)*expit(c)-cold

    def simple(xi):
        return -L*np.expm1(-xi)+np.log(L)+2-xi

    def integral(f):
        left=brentq(f,-5,0)
        right=brentq(f,0,L+np.log(L)+4)
        return quad(lambda z:f(z)*np.exp(-z/k),left,right,
                    epsabs=1e-11,epsrel=1e-12,limit=200)[0]

    exact=integral(scaled)
    refined=integral(simple)
    lead=L*k*k/(1+k)
    return exact/lead,(exact/refined-1)*V


if __name__=='__main__':
    a,b,p=root(equations,[.08,-.14,.218],tol=1e-12).x
    assert max(abs(np.asarray(equations((a,b,p)))))<1e-12
    a+=1
    b+=1
    print('Limiting prices at q=0.5, H=2, C=1')
    print(f'alpha={a:.11f} beta={b:.11f} p_infty={p:.11f}')
    print('Target is the direct support surplus at these prices, not a power subtraction.')
    print('log10 V   surplus / leading term       V*(surplus / refined term - 1)')
    for j in (3,4,5,6,7,8,9,10,20,50,100,200):
        lead,err=surplus(10.**j,a,b)
        tail=f'{err:17.8f}' if j<=9 else '               --'
        print(f'{j:7d}       {lead:14.9f}                {tail}')
