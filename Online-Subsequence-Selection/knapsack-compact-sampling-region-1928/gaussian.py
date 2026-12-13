#!/usr/bin/env python3
"""Independent continuum-kernel checks at finite parameter values.

Scale distance by sqrt(c), point mass by gamma*sqrt(c), potential by
gamma*c/sqrt(2*pi). Thus K(0)=1, background=1, mean=sqrt(pi/2).
This is an analytic enclosure diagnostic, not an optimization proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

S=10**180
def ceildiv(a,b): return -((-a)//b)

def atan(q,n=140):
    s=sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))
    return s,s+F(1,(2*n+1)*q**(2*n+1))

def sroot(t): return isqrt(S*S*t.numerator//t.denominator)
a,b=atan(5)
c,d=atan(239)
cl=sroot(8*a-2*d)
ch=sroot(8*b-2*c)+1
assert ch-cl<=2

@lru_cache(None)
def data(x):
    x=F(x)
    assert 0<=x<=14
    w=x*x/2
    p,q=w.numerator,w.denominator
    tl=th=S
    el=eh=il=ih=S
    # Alternating lower partial sum to order 499, upper through 500;
    # uniformly decreasing term magnitudes from that point onward.
    for i in range(1,501):
        tl=tl*p//(i*q)
        th=ceildiv(th*p,i*q)
        if i%2:
            el-=th; eh-=tl
            il-=ceildiv(th,2*i+1); ih-=tl//(2*i+1)
        else:
            if i<500:
                el+=tl; il+=tl//(2*i+1)
            eh+=th; ih+=ceildiv(th,2*i+1)
    # il,ih enclose S*int_0^1 exp(-x^2 t^2/2) dt.
    E=F(el,S),F(eh,S)
    Q=(cl-x*ih)/S,(ch-x*il)/S
    K=E[0]-x*Q[1],E[1]-x*Q[0]
    I=((1+x*x)*Q[0]-x*E[1])/2,((1+x*x)*Q[1]-x*E[0])/2
    for l,r in (E,Q,K,I):
        assert 0<l<=r and (r-l)*10**65<l
    return E,Q,K,I

def E(x):return data(abs(x))[0]
def Q(x):return data(x)[1]
def K(x):return data(abs(x))[2]
def I(x):return data(x)[3]

def checks():
    cases=large=heights=0
    for R in (F(1,2),F(3,4),F(1),F(5,4),F(3,2)):
      for J in range(5,13):
        Sval=lambda x,i:(K(x-R)[i]+K(x+R)[i])/2
        al=(K(R)[0]-Sval(J,1))/(1-K(J)[0])
        ah=(K(R)[1]-Sval(J,0))/(1-K(J)[1])
        assert 0<al<=ah<K(R)[0]
        zl=K(R)[0]-ah
        zh=K(R)[1]-al
        assert 0<zl<=zh
        for i in range(1,8*J+5):
            x=F(i,8)
            l=Sval(x,0)-ah*K(x)[1]
            h=Sval(x,1)-al*K(x)[0]
            assert 0<l<=h
            if x<J: assert l>zh
            if x>J: assert h<zl
            if x==J:assert l<=zh and h>=zl
            heights+=1
        eta=F(1,8)
        delta=F(1,32)
        X=J-eta
        # For r in [R-delta,R], |t|<=delta and x>=X:
        # Q(x-t)/Q(x-r) <= exp(-(r-t)(2x-r-t)/2).
        # Substitute the uniform lower bounds in the exponent.
        w=(R-2*delta)*(2*X-R-delta)/2
        ratio=1/(1+w+w*w/2+w**3/6)
        assert w>0 and ah*ratio<F(1,4) # H_x<0, |Y_t|<1
        assert K(X-R+delta)[0]/2-ah*K(X-delta)[1]>zh
        assert K(R)[0]>(K(J-R)[1]+K(J+R)[1])/2
        assert I(J-R)[0]>2*K(R)[1]*I(J)[1]
        for h in range(2,J+1):
            # Coefficients of R-r and t^2 in the lower bound for
            # B(r,t)-B(R,0), after cancelling the reflected tail.
            assert (h-2*eta)*Q(R)[0]>K(X-R)[1]
            assert (h-2*eta)*E(R+delta)[0]/2>2*ah*Q(X-delta)[1]
            L=h*K(R)[0]+I(J-R)[0]+I(J+R)[0]
            if L>F(ch,S):large+=1
            cases+=1
    return cases,large,heights

if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    print("parameter triples / above-mean samples / clipped-height probes:",checks())
    print("Independent finite Gaussian enclosure diagnostics: PASS")
