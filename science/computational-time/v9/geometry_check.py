"""Test known geodesic balls via the inverse evolution alone. No fitted input profiles."""
from math import pi, exp, sin, cos, sinh, cosh, log
import numpy as np
from scipy.special import jv
from scipy.optimize import brentq
from scipy.integrate import quad

def recover(K, a, b, N=36, rate=128):
    # t=log R. Prescribed E=K+a*R^2. Return r at t=b.
    diag=np.arange(N)+2
    def slope(t,Y):
        E=K+a*exp(2*t)
        q=2*K/E
        F=-diag*Y-3*(np.cumsum(Y[::-1])[::-1]-Y)-Y[0]*Y
        F[0]+=E/q**2
        F[1:]+=np.convolve(Y[:-1]-Y[1:],Y)[:N-1]
        return q*F
    h=1/rate
    Y=np.zeros(N)
    for j in range(18*rate):
        t=b-18+j*h
        u=slope(t,Y)
        v=slope(t+h/2,Y+h*u/2)
        z=slope(t+h/2,Y+h*v/2)
        y=slope(t+h,Y+h*z)
        Y+=h*(u+2*v+2*z+y)/6
    E=K+a*exp(2*b)
    q=2*K/E
    return q*(Y[0]-.5)+a*exp(2*b)/E

def main():
    print('Euclidean dimension, c_n, recovered r, absolute error')
    for n in range(2,7):
        nu=(n-2)/2
        K=brentq(lambda x:jv(nu,x),nu+2,nu+3.8)**2
        r=recover(K,0,0)
        print(n,f'{K:.9f} {r:.9f} {abs(r-nu):.2e}')
        assert abs(r-nu)<1.e-7
    print('Three-dimensional model, R, target and recovered x*fprime/f')
    for label,a,f,df in [('sphere',-1,sin,cos),('hyperbolic',1,sinh,cosh)]:
        for R in [.25,1.,2.]:
            exact=R*df(R)/f(R)
            got=recover(pi*pi,a,log(R))+.5
            print(label,R,f'{exact:.9f} {got:.9f}')
            assert abs(exact-got)<2e-6
    # In dimension three use the two ground problems of dimensions three and five.
    # The true f and k are not inputs to the inverse here, only the data K+a*R².
    K5=brentq(lambda x:jv(1.5,x),4,5)**2
    def flat(n,K,a,R):
        t=log(R)
        h=0.001
        rm,r,rp=(recover(K,a,t+j*h,rate=192) for j in [-1,0,1])
        return ((rp-rm)/(2*h)+r*r-((n-2)/2)**2)/R**2
    print('Two spectral curves. R, reconstructed warping function, reference')
    for R in [.5,1.,2.]:
        Q0=flat(3,pi*pi,0,R)
        Q1=flat(5,K5,4,R)
        f=(R**(-2)+(Q1-Q0)/2)**(-.5)
        ref=R/(1+2*R*R)**.5
        print(f'{R:.2f} {f:.9f} {ref:.9f}')
        assert abs(f-ref)<1.e-5
    # In Section 5, change variables to y=pi exp(-t) in the residual norm.
    a=0.4
    rem=lambda y:pi*abs(-y*y*sin(y)+a*(sin(y)-y*cos(y)))/y
    val=quad(rem,0,pi,epsabs=1e-11,epsrel=1e-11)[0]
    print(f'Cylinder derivative, a={a}, residual L1/pi² by quadrature {val/pi**2:.8f}')
    assert val<.9*pi*pi
    print('Numerical reference cases only. The proof of strict contraction does not use quadrature.')

if __name__=='__main__':
    main()
