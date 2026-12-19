"""Finite delay diagnostics from nominal polynomial centers and certified pole seeds.
Run beside the cubic and geometry releases or give their common parent.
Requires Python with mpmath, NumPy and SciPy.
"""
import json
import sys
from pathlib import Path
from mpmath import mp
import numpy as np
from scipy.optimize import minimize_scalar
from math import pi, sqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")

parent=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent
cubic=parent/'2026-12-19-cubic'
sys.path.insert(0,str(cubic))
from system_eq import system


def test(row,centers):
    n=row['n']
    _,(P,Q,D,E,*_),_=system(n)
    c=[mp.mpf(q)/10**82 for q in row['x']]+[mp.mpf(1)]
    a=[c[D[j]] if j in D else -1j*c[E[j]] for j in reversed(range(n+1))]
    R=mp.pi*c[-3]
    k=2*abs(c[-2])
    def val(poly,z):
        return mp.fsum(c[j]*z**d for d,j in poly.items())
    def deriv(poly,z):
        return mp.fsum(d*c[j]*z**(d-1) for d,j in poly.items() if d)
    poles=[[],[]]    # 0 minus, 1 plus
    for i,(x,y) in enumerate(centers):
        z=mp.findroot(lambda t:mp.polyval(a,t),mp.mpc(x,y)/10**30,solver='newton')
        err=abs(val(P,z)-1j*(-1)**i*val(Q,z))
        assert err<mp.mpf('1e-55'),(n,i,err)
        poles[i%2].append(z)
        if x:
            poles[(i+n+1)%2].append(-mp.conj(z))
    Z=poles[0]+poles[1]
    def dd(x,roots):
        return mp.fsum(2*z.imag/abs(x-z)**2 for z in roots)
    def delay(x):
        return dd(x,poles[0]),dd(x,poles[1])
    errors=[]
    errors.append(abs(mp.fsum(1/(1-z*z) for z in Z)-n))
    for x in map(mp.mpf,['0','.15','.88','.97','1','1.2','2.3']):
        v,w=val(P,x),val(Q,x)
        dv,dw=deriv(P,x),deriv(Q,x)
        lo,hi=delay(x)
        errors.append(abs((x*x-1)*lo*hi-2*x*(v*dv+w*dw)/(v*v+w*w)+2*n))
    errors.append(abs(delay(0)[0]*delay(0)[1]-2*n))
    cos=2*val(P,1)*val(Q,1)/(val(P,1)**2+val(Q,1)**2)
    for i,v in enumerate(delay(1)):
        errors.append(abs(k*v-cos-(-1)**i*2*R/mp.pi))
    # Integrate two Lorentzians directly, avoiding the spectral sum proof.
    mass=mp.fsum(4*mp.pi*(z.imag+w.imag)/abs(z-mp.conj(w))**2 for z in poles[0] for w in poles[1])
    errors.append(abs(mass-mp.pi*sum(delay(1))))
    assert max(errors)<mp.mpf('1e-53'),(n,max(errors))
    return float(k),float(R),poles,float(max(errors))


def observe(n,k,R,poles,rho):
    # Local peaks in the fixed canonical channels near the positive edge.
    roots=[np.array([complex(z) for z in a]) for a in poles]
    def scaled(q):
        x=1+k*q/2
        dm,dp=[np.sum(2*k*z.imag/np.abs(x-z)**2) for z in roots]
        return ((1+rho)*dm+(1-rho)*dp)/2
    sol=minimize_scalar(lambda q:-scaled(q),bounds=(-3,2),method='bounded',
                        options={'xatol':1e-10})
    assert sol.success and -2.99<sol.x<1.99
    s=pi*sqrt(n/2)
    p=2/pi
    eps=k*(s+1)/pi
    c=3*p*p-1+rho*p/3
    b=k*(1+rho*p)/2-(2*p+rho)*eps
    predicted=1+rho*p*R-eps*eps/2+b*b/(2*c)
    return sol.x,b/c,-sol.fun,predicted


if __name__=='__main__':
    mp.dps=100
    rows=sum([json.loads((cubic/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
    centers=json.loads((parent/'2026-12-19-geometry'/'pole_centers.json').read_text())
    assert len(rows)==len(centers)==19
    values=[test(*a) for a in zip(rows,centers)]
    print('orders 2 to 20, maximum absolute finite diagnostic error %.3g'%max(q[-1] for q in values))
    print(' n rho       q        approx      scaled peak      approx          error')
    for n in (14,16,18,20):
        for rho in (0,1,-1):
            q,q0,u,v=observe(n,*values[n-2][:3],rho)
            print(f'{n:2} {rho:2} {q:11.7f} {q0:11.7f} {u:14.10f} {v:14.10f} {abs(u-v):12.4g}')
            if n==20:
                assert abs(q-q0)<.002 and abs(u-v)<1e-7
