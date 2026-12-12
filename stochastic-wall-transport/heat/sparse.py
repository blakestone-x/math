"""Sparse logarithmic grid for both smooth and polynomial wall cutoffs."""
from math import pi, log, exp, fsum, sqrt
from functools import lru_cache
import numpy as np
from scipy.integrate import quad
from scipy.special import expit
from heat import one, evaluate, logarithmic_cutoff
import mpmath as mp

def cutoff(z):
    s=4*z-2
    if s<.001: return 1.,0.,0.
    if s>.999: return 0.,0.,0.
    h=1/s-1/(1-s)
    d=-4*(s**-2+(1-s)**-2)
    dd=32*(s**-3-(1-s)**-3)
    v=expit(h)
    w=expit(-h)
    return v,v*w*d,v*w*(dd+(w-v)*d*d)

@lru_cache(None)
def smooth_energy(k):
    if k>=100: return 1.
    def density(t):
        v,d,dd=cutoff(t/k)
        f=v*t*t
        fp=v*(2*t-t*t)+d*t*t/k
        fpp=v*(2-4*t+t*t)+2*d*(2*t-t*t)/k+dd*t*t/k**2
        return .5*exp(-2*t)*(f*f+2*fp*fp+fpp*fpp)
    return quad(density,0,.75*k,points=[.5*k,.625*k],epsabs=1e-12,epsrel=1e-12,limit=200)[0]

def grid(p):
    with mp.workdps(2*p+40):
        L=mp.log(mp.mpf(10)**(2*p)/2)
        D=L-mp.log(L)
        a=2*mp.pi**2/(mp.log(L)+5*mp.log(mp.log(L)))
        return float(L),float(D),float(a),[int(mp.nint(mp.exp(n*a))) for n in range(int(D/a)+1)]

def integrate(p,polynomial=False,fixed=False):
    L,D,a,ks=grid(p)
    def energy(k):
        return one(k)*k/2 if polynomial else smooth_energy(k)
    S=2*fsum(energy(k) for k in ks)
    radii=np.array(ks,dtype=float)
    def v(z):
        return (1-z)**2 if polynomial else cutoff(z)[0]
    def ratio(z): # sum of unscaled squared profiles divided by distance
        vv=v(z)
        if vv==0: return 0.
        t=z*radii
        t=t[t<60]
        return .5*vv**2*np.sum(t**3*np.exp(-2*t))
    def scaled(u):
        z=.5*exp(-u)
        qz=ratio(z)
        if z>.25 or (polynomial and z>1e-10):
            qz+=(1-z)/z*ratio(1-z)
        return 2/(2*exp(u-L)+qz/S)
    # Half-slab log coordinates. Split the interior into lattice periods.
    splits=sorted({0.,log(2),log(4/3),L+35,*[n*a for n in range(1,len(ks)+1)]})
    if fixed:
        nodes,weights=np.polynomial.legendre.leggauss(40)
        splits=sorted(set(splits+[u for u in range(1,int(L+35))]))
        R=fsum((hi-lo)/2*w*scaled((lo+hi+(hi-lo)*x)/2)
               for lo,hi in zip(splits,splits[1:]) for x,w in zip(nodes,weights))
    else:
        R=quad(scaled,0,L+35,epsabs=1e-10,epsrel=3e-11,points=splits[1:-1],
               limit=2*len(splits)+300)[0]
    return exp(L)/R,len(set(ks)),R/(32*D**2),(R-32*D**2)/L

if __name__=='__main__':
    print("p,radii,leading_count,smooth_Nu,polynomial_Nu,all_Nu,smooth/all,polynomial/all,smooth_scaledR,polynomial_scaledR,smooth_remainder,polynomial_remainder")
    for p in (3,4,6,10,20,40,80,120,150):
        L,D,a,ks=grid(p)
        v,n,r,o=integrate(p)
        w,_,s,j=integrate(p,True)
        ref=evaluate(10.**p,logarithmic_cutoff(p))[0]
        print(f'{p},{n},{L*log(L)/(2*pi*pi):.6g},{v:.9g},{w:.9g},{ref:.9g},{v/ref:.8g},{w/ref:.8g},{r:.8g},{s:.8g},{o:.8g},{j:.8g}',flush=True)
        if p in (3,150):
            for mode,base in [(False,v),(True,w)]:
                err=abs(integrate(p,mode,True)[0]/base-1)
                print('# quadrature difference',p,mode,err,flush=True)
                assert err<1e-9
