"""Symmetry reduction. Compare arrival times using full moments and the limiting drift."""
import numpy as np
from scipy.integrate import quad
from scipy.special import digamma, expit
from scipy.optimize import brentq
pi=np.pi
c=pi*pi/3
h=.25
r=1/np.sqrt(c)
def Q(u):
    return (u*u+1)*(u**4-4*u*u+16)
def pair(x):
    u=x/h
    return 4*((u-1)**2+1)/Q(u),4*((u+1)**2+1)/Q(u)
def incoming(x):
    a,b=pair(x)
    return x*(a*(2*expit(-8-x)-1)+b*(2*expit(8-x)-1))
def integrate(f):
    return quad(f,0,np.inf,epsabs=2.e-14,epsrel=5.e-13,limit=250)[0]
A=integrate(incoming)
C=8*pi*h**3/7
def K(T):
    return np.log(2*pi*T)+digamma(.5+1/(2*pi*T))
k0=np.log(2*pi)+digamma(.5)
roots=h*np.array([-1j,np.sqrt(3)-1j,-np.sqrt(3)-1j])
u=roots/h
res=8*h*(u*u+2)/(2*u*(u**4-4*u*u+16)+(u*u+1)*(4*u**3-8*u))
def I(T):
    return -2*np.real((roots*res)@(digamma(.5+1j*roots/(2*pi*T))-digamma(.5)))
for T in [1,10,100,1000]:
    assert abs(I(T)-integrate(lambda x:x*sum(pair(x))*np.tanh(x/(2*T))))<1.e-12
    assert abs(K(T)-integrate(lambda x:2*x*expit(-x/T)/(1+x*x)))<1.e-12

print("h=.25, leads (-8,1),(8,1), leakage lead (0,1), a=1")
print("A %.12f C %.12f"%(A,C))
print("eta beta predicted_M   scaled time to .50M (full,limit)   to .90M (full,limit)")
for e in [.03,.015,.01,.008]:
    M0=np.exp(A/e+K(1)-k0)
    for eta,beta in [(e,0),(e,2*r*r*e/M0**2),(0,e**4)]:
        def power(T):
            return A+I(T)+eta*(K(1)-K(T))+.5*c*beta*(1-T*T)
        def lead(T):
            return A+C/T+eta*(K(1)-k0-np.log(T))-.5*c*beta*T*T
        M=brentq(lead,1,1.e10)
        S=C/M+eta+.5*c*beta*M*M
        def times(z):
            assert power(M*z)>0
            actual=quad(lambda x:S*x/power(x*M),1/M,z,epsabs=2.e-10,epsrel=2.e-10)[0]
            scaled=quad(lambda x:S*x/lead(x*M),0,z,epsabs=2.e-10,epsrel=2.e-10)[0]
            return actual,scaled
        print('%.3g %.4g %.8g   %.8f %.8f   %.8f %.8f'%
              (eta,beta,M,*times(.5),*times(.9)))
