"""Numerical diagnostics for roots.md. Requires NumPy, SciPy and mpmath.
Floating arithmetic on the published box centers tests the asymptotics only.
"""
import json
from functools import lru_cache
from math import pi, sqrt, exp, log
from pathlib import Path
import sys
from mpmath import mp
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import ellipj, ellipkm1, ellipk, ellipe, spence

folder=Path(__file__).resolve().parent
if not (folder/'system_eq.py').is_file():
    folder=folder.parent/'2026-12-19-cubic'
sys.path.insert(0,str(folder))
from system_eq import system

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def integrate(fn):
    a,err=quad(fn,0.,1.,epsabs=1e-12,epsrel=1e-12,limit=500)
    assert err<1e-9
    return 2*a/pi


@lru_cache(None)
def J(z):
    return integrate(lambda u: ellipkm1(u*u)/(1+z*u))


def edge(j):
    f=lambda z: z*J(z)-2*j*ellipk(1/z**2)
    z=brentq(f,1.001,exp(pi*sqrt(j)),xtol=1e-14)
    d=integrate(lambda u: ellipkm1(u*u)/(1+z*u)**2)
    d+=2*j/z*(ellipe(z**-2)/(1-z**-2)-ellipk(z**-2))
    assert abs(f(z))<1e-10 and d>0
    return z,d


def angle_prediction(n,j,sign):
    t=pi*sqrt(j)
    r0=exp(t-pi*sqrt(n/2))
    dilog=spence(-sign*r0+0j).real
    return (pi**2/2-4*dilog)/(2*t-4*sign*r0*log(r0)/(1+sign*r0))


def check(row,z1,d1):
    n=row['n']
    _,(P,Q,*_),_=system(n)
    c=[mp.mpf(v)/10**82 for v in row['x']]+[1]
    k=2*abs(c[-2])
    s=mp.pi*mp.sqrt(mp.mpf(n)/2)
    delta=k*(s+1)/mp.pi
    def value(poly,x):
        return mp.fsum(c[i]*x**j for j,i in poly.items())
    def reflect(x):
        p,q=value(P,x),value(Q,x)
        return (p*p-q*q)/(p*p+q*q)
    max_angle=max_edge=0.
    for sign,poly,starts in zip((1,-1),(P,Q),row['roots'][:2]):
        positive=sorted([x for x in starts if x>0], reverse=sign>0)
        assert len(positive)==n//2-(sign<0)
        for j,b in enumerate(positive,1):
            x=mp.findroot(lambda v:value(poly,v),mp.mpf(b)/10**8,solver='newton')
            assert abs(x-mp.mpf(b)/10**8)<mp.mpf('1e-7')
            assert sign*(1-x)>0
            actual=mp.log(abs((1-x)/(1+x)))+s-mp.pi*mp.sqrt(j)
            error=abs(actual-angle_prediction(n,j,sign))
            max_angle=max(max_angle,float(error)*j**1.5)
            if j==1:
                actual=abs(x*x-1)/k
                prediction=z1-sign*z1*delta/d1
                max_edge=max(max_edge,float(abs(actual-prediction)/(k*s)**2))
    x=mp.findroot(reflect,(mp.sqrt(1-k),mp.mpf(1)),solver='bisect',
                  maxsteps=250,verify=False)
    assert abs(reflect(x))<mp.mpf('1e-55')
    half_ratio=float((1-x)/(1-mp.pi*c[-3]))
    half_error=float(abs(1-x-k*k*(s+1)/4)/(k**3*s*s))
    profile_error=0.
    for sign in (-1,1):
        for z in (0.,.21,.77,1.,1.05,1.35,2.,3.5,6.1):
            if z*k>.5:
                continue
            arg=J(z)-sign*float(delta)
            d=ellipj(arg,z*z)[1] if z<=1 else ellipj(z*arg,1/z**2)[2]
            actual=reflect(mp.sqrt(1+sign*k*z))
            error=float(abs(sign*d-actual)/(k*k*s))
            profile_error=max(profile_error,error)
    print(f"{n:2} {max_angle:10.5g} {max_edge:12.6g} {profile_error:12.6g}"
          f" {half_error:12.6g} {half_ratio:12.8f}")
    return max_angle,max_edge,profile_error,half_error,half_ratio


if __name__=='__main__':
    mp.dps=75
    rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
    assert [r['n'] for r in rows]==list(range(2,21))
    for j in range(1,7):
        z,d=edge(j)
        print(f'j={j}  z_j={z:.12g}  D_j={d:.12g}')
    print(' n   angle*    edge shift*   profile*    midpoint*    shift/loss')
    data=[check(r,*edge(1)) for r in rows]
    print('* Absolute errors divided by the corresponding asymptotic error scales')
    print('  Angle tests (1), edge shift tests (9) for j=1, profile tests (7), midpoint tests (8).')
