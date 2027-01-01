"""Diagnostic only: exact block spectra and singular log-mass formulas in float arithmetic."""
import numpy as np
from scipy.linalg import eigvals, svdvals
from scipy.optimize import minimize_scalar

eps=.65
a=lambda t:1+eps*t/2
c=lambda t:1-eps*t/2
b=lambda t:0.
q=lambda t:np.sqrt(a(t)*c(t))
m=lambda t:.5*np.log(c(t)/a(t))
def s(t,E):
    qq=q(t)
    return np.arccosh(np.maximum(1.,(abs(E-2*qq)+abs(E+2*qq))/(4*qq)))
def rate(t,E,mu):
    return np.maximum(abs(mu-m(t))-s(t,E),0.)
def block(n,t,mu=0.):
    return np.diag(np.full(n-1,a(t)*np.exp(mu)),1)+np.diag(np.full(n-1,c(t)*np.exp(-mu)),-1)
nx,ny=6,7
pts=[(i,j) for i in range(nx) for j in range(ny)]; idx={p:i for i,p in enumerate(pts)}
T=np.zeros((len(pts),len(pts)))
for p,k in idx.items():
    for dx,dy,v in [(1,0,1),(-1,0,1),(1,1,eps/2),(1,-1,eps/2),(-1,1,-eps/2),(-1,-1,-eps/2)]:
        r=(p[0]+dx,p[1]+dy)
        if r in idx: T[idx[r],k]=v
actual=eigvals(T)
tt=2*np.cos(np.arange(1,ny+1)*np.pi/(ny+1))
expected=np.sort(np.ravel(2*q(tt[:,None])*np.cos(np.arange(1,nx+1)*np.pi/(nx+1))))
assert np.max(abs(actual.imag))<1e-9
assert np.max(abs(np.sort(actual.real)-expected))<1e-9
print("Finite rectangle eigenvalues:", nx,ny, "max error", np.max(abs(np.sort(actual.real)-expected)))
E=.17+.23j
for n in (16,32,48):
    ts=np.linspace(-2,2,21)
    err=[]; second=[]
    for mu in (-.1,0.,.1):
        for t in ts:
            # Use inverse norm, which avoids roundoff in extremely small direct singular values.
            L=block(n,t,mu)-E*np.eye(n)
            sig=svdvals(np.linalg.inv(L))
            err.append(abs(np.log(sig[0])/n-rate(t,E,mu)))
            second.append(n/sig[1])
    print("n",n,"max absolute exponent error",max(err),"min n*s2",min(second))
tbig=2*np.cos((np.arange(100000)+.5)*np.pi/100000)
potential=np.mean(np.log(q(tbig))+s(tbig,E))
gauge=minimize_scalar(lambda u: np.mean(rate(tbig,E,u)),bounds=(-2,2),method='bounded')
assert abs(gauge.x)<1e-4
print("Gap at E",E,"optimal gauge",gauge.x,"gap",gauge.fun)
for n in (12,24,36):
    ts=2*np.cos(np.arange(1,41)*np.pi/41)
    # Sum of log determinants exactly from real finite eigenvalues, then remove least singular.
    logs=[]; removed=[]
    for t in ts:
        logs.append(np.mean(np.log(abs(2*q(t)*np.cos(np.arange(1,n+1)*np.pi/(n+1))-E))))
        removed.append(np.log(svdvals(np.linalg.inv(block(n,t)-E*np.eye(n)))[0])/n)
    print("n",n,"det potential",np.mean(logs),"removed rate",np.mean(removed),
          "remaining",np.mean(logs)+np.mean(removed),"limit",potential+gauge.fun)
