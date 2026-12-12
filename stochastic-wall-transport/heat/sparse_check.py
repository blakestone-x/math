"""Independent z-space integration and energy integration on the sparse grid."""
import numpy as np
from scipy.integrate import quad
from math import exp,fsum
from sparse import grid, integrate

def smooth(z):
    y=4*z-2
    mid=(y>0)&(y<1)
    out=(y<=0).astype(float)
    s=y[mid]
    out[mid]=1/(1+np.exp(np.clip(1/(1-s)-1/s,-700,700)))
    return out

def cost(k,poly):
    # Use E=integral (f''/k-k f)^2 and the scaled coordinate.
    def integrand(t):
        z=t/k
        if poly: h,h1,h2=(1-z)**2,-2*(1-z),2
        elif z<=.5: h,h1,h2=1.,0.,0.
        elif z>=.75: return 0.
        else:
            x=z-.5
            y=.75-z
            phi=.25/y-.25/x
            if phi>350: return 0.
            h=1/(1+exp(phi))
            phi1=.25*(1/y**2+1/x**2)
            phi2=.5*(1/y**3-1/x**3)
            h1=-h*(1-h)*phi1
            h2=-h*(1-h)*(phi2+(2*h-1)*phi1**2)
        return .5*exp(-2*t)*(h*(2-4*t)+2*h1*t*(2-t)/k+h2*(t/k)**2)**2
    bound=min(60.,k)
    return quad(integrand,0,bound,epsabs=1e-12,epsrel=1e-12,
                points=[a*k for a in [.5,.625,.75] if a*k<bound])[0]

def alternate(p,poly):
    _,_,_,ks=grid(p)
    k=np.array(ks,dtype=float)
    norm=2*fsum(cost(x,poly) for x in set(ks) for _ in range(ks.count(x)))
    b=10.**(2*p)/2
    nodes,weights=np.polynomial.legendre.leggauss(48)
    def field(z):
        chi=(1-z)**2 if poly else smooth(z)
        t=np.minimum(500.,z[:,None]*k[None,:])
        return .5*z*chi**2*np.sum(t**3*np.exp(-2*t),axis=1)
    parts=[]
    hi=.5
    while hi*b>1e-14:
        lo=.5*hi
        z=lo+.5*lo*(1+nodes)
        q=(field(z)+field(1-z))/norm
        parts.append(lo*np.sum(weights/(1/b+q)))
        hi=lo
    return b/fsum(parts)

if __name__=='__main__':
    for p in (3,150):
        for poly in (False,True):
            v=alternate(p,poly)
            err=abs(v/integrate(p,poly)[0]-1)
            print(p,'polynomial' if poly else 'smooth',v,err,flush=True)
            assert err<5e-10
