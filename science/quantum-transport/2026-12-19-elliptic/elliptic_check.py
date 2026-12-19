"""Independent analytic checks and numerical diagnostics for elliptic switch formulas.
Keep this directory beside the 2026-12-19-cubic certificate directory.
Requires mpmath, SciPy, NumPy and SymPy. No numerical check implies a proof.
"""
from pathlib import Path
from math import pi,sqrt,exp,log
import json
import numpy as np
from scipy.special import ellipk,ellipkm1,ellipj
from scipy.integrate import quad
from mpmath import mp
import sympy as sy
import sys
BASE=Path(__file__).resolve().parent.parent/"2026-12-19-cubic"
sys.path.insert(0,str(BASE))
from system_eq import system

if not __debug__:
    raise RuntimeError("Enable assertions.")


def operators():
    m,w=sy.symbols("m w",positive=True)
    k=sy.Function('k')(m)
    change=16*m*m*(1-m)/(2-m)**4
    D=lambda y:sy.diff(y,m)*change/sy.diff(change,m)
    g=sy.sqrt(1-m/2)
    f=g*k
    residual=(D(D(f))-change*(D(D(f))+D(f)/2+3*f/64))/g
    test=m*(1-m)*k.diff(m,2)+(1-2*m)*k.diff(m)-k/4
    assert sy.factor(residual-m*(1-m)*test/(2-m)**2)==0
    p,q=w/(2*(1-w)),3*w/(64*(1-w))
    assert sy.factor(w*p.diff(w)+4*q-2*p*p-11*w/(16*(1-w)))==0
    assert sy.factor(2*w*q.diff(w)-4*p*q-3*w/(32*(1-w)))==0
    print('PASS hypergeometric substitution and symmetric square')


def integrate(f,lo,hi,**kw):
    val,err=quad(f,lo,hi,epsabs=5.e-12,epsrel=2.e-12,limit=500,**kw)
    assert err<1.e-8
    return val


def elliptic(n,row):
    q=mp.exp(-mp.pi*mp.sqrt(mp.mpf(n)/2))
    m=(mp.jtheta(2,0,q)/mp.jtheta(3,0,q))**4
    tau=2*m*mp.sqrt(1-m)/(2-m)**2
    center=mp.mpf(abs(row['x'][-1]))/(10**82)
    assert abs(tau-center)<mp.mpf('0.501e-82')
    k=2*float(tau)
    a,b=sqrt(1-k),sqrt(1+k)
    f=lambda x:ellipkm1((k/(1-x*x))**2)/(1-x*x)
    g=lambda y:ellipk((k/(1+y*y))**2)/(1+y*y)
    A=integrate(f,0,a)
    B=integrate(g,0,np.inf)
    assert abs(2*A/B-(n-1))<1.e-10
    assert abs((1-float(m)/2)*ellipk(float(m))**2-B)<1.e-10
    def profile(x):
        if x<a:
            half=integrate(lambda y:y*y*f(y)/(y+x),0.,a,weight="cauchy",wvar=x)
        else:
            half=integrate(lambda y:y*y*f(y)/(y*y-x*x),0.,a)
        right=integrate(lambda y:y*y*g(y)/(y*y+x*x),0.,np.inf)
        V=(2/(pi*x))*(-2*half+(n-1)*right)
        Z=x*x-1.
        if x<a:
            R=-ellipj(-Z*V,(k/Z)**2)[2]
        elif x<b:
            R=ellipj(k*V,(Z/k)**2)[1]
        else:
            R=ellipj(Z*V,(k/Z)**2)[2]
        return (1-R)/2
    _,(P,Q,D,E,G,J),_=system(n)
    coeff=[mp.mpf(z)/(10**82) for z in row['x']]+[1]
    def certified_at(poly,x):
        return mp.fsum([coeff[i]*mp.mpf(x)**j for j,i in poly.items()])
    def direct(x):
        p,q=[certified_at(poly,x) for poly in (P,Q)]
        return float(q*q/(p*p+q*q))
    error=max(abs(profile(x)-direct(x)) for x in
              (.13*a,.77*a,.95*a, (1+a)/2,1.,(1+b)/2,b*1.02,b*1.27,b*2.1))
    assert error<2.e-9,(n,error)
    R=mp.pi*coeff[J[n-1]]
    s=mp.pi*mp.sqrt(mp.mpf(n)/2)
    ratio=(1-R)/(48*mp.exp(-2*s))
    print(n,'maximum discrepancy',f'{error:.4g}','scaled loss minus s',mp.nstr(ratio-s,12))


if __name__=='__main__':
    operators()
    folder=BASE
    rows=sum([json.loads((folder/file).read_text()) for file in ['boxes.json','boxes9-20.json']],[])
    assert [row['n'] for row in rows]==list(range(2,21))
    mp.dps=125
    for row in rows:
        elliptic(row['n'],row)
