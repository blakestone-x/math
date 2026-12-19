"""Floating diagnostic of the repeated-pole and tapered constructions. NumPy only."""
from math import log,pi,exp,sqrt,ceil
import numpy as np


def repeated(m):
    # Both integrands are trigonometric polynomials after cancellation.
    l=ceil(m**(1/3))
    d=m-2+2*l
    j=np.arange(m)
    a=np.sin(j*pi/m)*sqrt(2/m)
    coeff=np.fft.irfft(abs(np.fft.rfft(a,2*m))**2,2*m)[:m-1]
    k=j[1:-1]
    coeff[1:]*=np.sin(pi*k/2)/(pi*k)
    coeff[0]*=.5
    N=2*d+2
    theta=np.arange(N)*2*pi/N
    profile=N*np.fft.irfft(coeff,N)
    assert profile.max()<=1+1e-11 and profile.min()>-1e-11
    u=np.sin(theta/2)**2
    J=np.polynomial.polynomial.polyval(u,np.ones(l))
    M0=pi*np.mean((1-u)*J**2*profile)
    M2=pi*np.mean(u*J**2*profile)
    D=2*d*sqrt(3*M2/M0)
    loss=1-M0/(2*sqrt(3*M2/M0))
    print(m,2*d,format(loss*m**2,'.8f'),format(loss*D**2,'.8f'))
    return loss*m**2


def factors(T):
    a=sqrt(T)-1
    def H(v):
        w=min(v,a)
        return (v*v+2*((1+w)*log(1+w)-w)+(v-w)*log(T))/pi**2
    A=[]
    for j in range(1,int(H(T))+1):
        l,r=0,T
        for _ in range(66):
            v=(l+r)/2
            if H(v)<j:
                l=v
            else:
                r=v
        A.append(exp(r-T))
    A.extend([1.]*ceil((2*T+log(T))/pi**2+2))
    return np.array(A)


def tapered(T):
    A=factors(T)
    d=4*(len(A)+1)
    # Angles from the phase, including every positive-side pole.
    J=np.arange(len(A)+1)
    target=(J+.5)*pi/2
    lo=np.zeros_like(target)
    hi=lo+pi/2
    for _ in range(107):
        t=(lo+hi)/2
        phi=t+np.arctan(np.tan(t[:,None])/A).sum(axis=1)
        lo,hi=np.where(phi<target,t,lo),np.where(phi>=target,t,hi)
    assert np.max(abs(phi-target))<1.e-10
    s=np.sin(t)
    g=2+2*np.sum(A/(s[:,None]**2+(A*np.cos(t)[:,None])**2),axis=1)
    residues=[2*pi*np.sum(np.sin(k*t)/g) for k in (1,3)]
    upper=max((2/s[i::2]).sum()+2*s[1-i::2].sum() for i in (0,1))

    def quad(n):
        # y=exp(-t); the integrand dies at t=0 due to the endpoint copies.
        nodes,w=np.polynomial.legendre.leggauss(n)
        y=np.exp(-(np.arange(T+30)[:,None]+(nodes+1)/2)).ravel()
        weights=np.tile(w/2,T+30)
        p=.5*(np.log1p(y)-np.log1p(-y))
        dx=np.exp(p)*y/(1-y*y)
        r=np.exp(-2*p)*np.prod((y[:,None]-A)/(y[:,None]+A),axis=1)
        W=r*r/(1+r*r)
        excess0=2*np.sum(weights*dx*W*(-np.expm1(-2*p)))
        excess2=2*np.sum(weights*dx*W*(np.expm1(2*p)-np.expm1(-4*p)))
        assert np.max(abs(np.array(residues)-[2+excess0,2/3+excess2]))<2e-12
        spread=sqrt(3*(2/3+excess2)/(2+excess0))
        loss=-np.expm1(1.5*np.log1p(excess0/2)-.5*np.log1p(1.5*excess2))
        return np.array([loss*exp(2*T),upper*spread*exp(-T)])

    u,v=quad(48),quad(88)
    assert np.max(abs(u-v))<1e-8 and np.min(v)>0
    print(T,d,format(v[0],'.8f'),format(v[1],'.8f'))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Assertions required")
    print("m, determinant count, m^2 loss, delay bound squared times loss")
    for m in (32,128,512,2048,8192,32768):
        a=repeated(m)
    assert abs(a-1.5*pi*pi)<.15
    print("T, determinant count, exp(2T) loss, exp(-T) delay bound")
    for T in (4,6,8,10,15,20,25,30,40,50):
        tapered(T)
