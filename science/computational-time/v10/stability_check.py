"""Synthetic consistency checks for stability.md, without using eigenvalue multiplicities."""
from math import pi, sin, cos, exp
import numpy as np
from scipy.integrate import solve_ivp, quad
from scipy.optimize import brentq
from scipy.special import jv


def peak_sets():
    # A=(1+k*x²)^(-1/2), U=3k/(1+k*x²)^2 give Q_l=l(l+1)k in n=3.
    k, H, eps = 40., 120., 2e-3
    levels=[]
    for l in range(12):
        grid=np.arange(.1,12.1,.1)
        v=jv(l+.5,grid)
        for j in np.flatnonzero(v[:-1]*v[1:]<0):
            z=brentq(lambda x:jv(l+.5,x),grid[j],grid[j+1])
            if z*z<H: levels.append((l,z*z))
    c5=min(c for l,c in levels if l==1)
    radial=np.array([c for l,c in levels if l==0])
    cross=np.sqrt((radial[1:]-c5)/(2*k))
    radii=np.unique(np.r_[np.linspace(0,1,401),cross])
    def observed(R):
        # Erase multiplicity and add bounded error. Rounding collapses exact crossings.
        peaks=np.unique(np.round([min(H,c+l*(l+1)*k*R*R)
                                  for l,c in levels]+[H],10))
        return peaks+.95*eps*np.cos(5*peaks+3*R)
    def track(sets):
        # Entire radial sequence is known for this control case. No angular labels used.
        last=c5
        result=[]
        for peaks in sets:
            near=peaks[np.abs(peaks-last)<1.5]
            outside=near[np.min(abs(near[:,None]-radial),axis=1)>eps]
            if len(outside):
                last=min(outside)
            else:
                last=radial[np.argmin(abs(radial-last))]
            result.append(last)
        return np.array(result)
    est=track([observed(R) for R in radii])
    err=max(abs(est-c5-2*k*radii*radii))
    assert len(cross)==2 and err<=2*eps
    print(f'Unlabelled peak test: {len(radii)} radii, {len(cross)} exact crossings, '
          f'max error {err:.3g} with tolerance {eps:g} per peak.')


def chi(t):
    v=4*t-2
    return exp(1-1/(1-v*v)) if abs(v)<1 else 0.


def shell():
    # n=3, m=1, R=1. Angular potential Q_1=2 h^3 chi((1-x)/h).
    # Q_0 is identically zero by compensating U, A=(1+x² Q_1/2)^(-1/2).
    z0=brentq(lambda z:sin(z)-z*cos(z),pi,1.5*pi,xtol=1e-14)
    def shift(h):
        def endpoint(z):
            r0=1-h
            a=z*r0
            data=(sin(a)/a-cos(a),z*(cos(a)/a-sin(a)/a**2+sin(a)))
            def ode(x,u):
                return [u[1],(2/x**2+2*h**3*chi((1-x)/h)-z*z)*u[0]]
            return solve_ivp(ode,(r0,1),data,rtol=1e-12,atol=1e-14,
                             method='DOP853',max_step=h/64).y[0,-1]
        k=brentq(endpoint,z0-.01,z0+.01,xtol=1e-14)
        return (k-z0)*(k+z0)
    # Normalized boundary derivative squared for the free unit ball is 2*z0².
    limit=4*z0*z0*quad(lambda t:t*t*chi(t),.25,.75,epsabs=1e-13)[0]
    hs=np.array([.16,.12,.08,.06,.04,.03])
    shifts=np.array([shift(h) for h in hs])
    powers=np.diff(np.log(shifts))/np.diff(np.log(hs))
    print('Shell at R=1. Width, angular shift divided by width^6')
    for h,ratio in zip(hs,shifts/hs**6):
        print(f'{h:.2f} {ratio:.5f}')
    print(f'Boundary prediction {limit:.5f}. Last local power {powers[-1]:.4f}.')
    assert min(powers)>5.8 and max(powers)<6.1
    assert abs(shifts[-1]/hs[-1]**6/limit-1)<.01


if __name__=='__main__':
    peak_sets()
    shell()
