"""Algebraic and numerical checks on inverse.md. The numerical scheme is a diagnostic."""
from itertools import product
from math import cosh, sinh, sqrt, pi, tan, log
import numpy as np
from scipy.optimize import brentq

def checks():
    cases=0
    for n in (1,2,3,4):
        vectors=list(product(range(3),repeat=n))
        for y in vectors:
            for z in vectors:
                # Compare differences of (4) to (5) in zero extension.
                def dy(u,j):
                    return (-2*sum(u[j:])-(2*sum(u)+j)*u[j]
                            + sum(u[k]*u[j-1-k] for k in range(j)))
                t=[sum(y[k:])-sum(z[k:]) for k in range(n)]
                a=[i+j for i,j in zip(y,z)]
                # Compare sums through degree 2n so every convolution term enters.
                right=[]
                for j in range(n):
                    lhs=sum(dy(y+(0,)*n,k)-dy(z+(0,)*n,k) for k in range(j,2*n))
                    rhs=(-(j+2)*t[j]-3*sum(t[j+1:])-sum(a)*t[j]
                          +sum(a[i]*t[j-1-i] for i in range(j)))
                    assert lhs==rhs
                    right.append(rhs)
                assert 2*sum(u*v for u,v in zip(t,right))<=-sum(u*u for u in t)
                cases+=1
    print('Exact tail and contraction checks:',cases)

def estimate(K,a,n):
    # Dirichlet energy K/R²+a. Integrate the first n tail equations on
    # the last 24 units of tau to R=1. Free RK4, without the guaranteed
    # projection scheme, to test the equations separately.
    q=2*K/(K+a)
    t0=-log(K+a)
    diag=np.arange(n)+2
    def field(y,t):
        result=-diag*y-3*(np.cumsum(y[::-1])[::-1]-y)-y[0]*y
        result[0]+=K/(4*(1-a*np.exp(t))**3)
        result[1:]+=np.convolve(y[:-1]-y[1:],y)[:n-1]
        return result
    y=np.zeros(n)
    h=1/64
    for i in range(24*64):
        t=t0-24+i*h
        k1=field(y,t)
        k2=field(y+h*k1/2,t+h/2)
        k3=field(y+h*k2/2,t+h/2)
        k4=field(y+h*k3,t+h)
        y+=h*(k1+2*k2+2*k3+k4)/6
    return 1.5+q*(y[0]-1)

def run():
    checks()
    print("V=c/x^2+a, at unit length. c a exact_m0 recovered_8 recovered_20")
    k=brentq(lambda z:tan(z)-z,pi+.1,1.5*pi-.01)
    for c,K in [(0,pi*pi),(2,k*k)]:
        for a in (0,4):
            if not a: exact=1+c/2
            else:
                z=sqrt(a)
                exact=(z*cosh(z)/sinh(z) if not c else
                       z*sinh(z)/(cosh(z)-sinh(z)/z)-1)
            vals=[estimate(K,a,n) for n in (8,20)]
            print(c,a,*[f'{x:.9f}' for x in [exact]+vals])
            assert abs(vals[-1]-exact)<1e-6
    print('Numerical boundary-derivative checks only. No noise guarantee.')

if __name__=='__main__':
    run()
