"""Reallocate a fixed budget among a small deterministic set of radii.
This is an illustrative finite design, not an optimization over all modes."""
from math import log, exp, fsum
import numpy as np
from scipy.optimize import minimize
from scipy.integrate import quad
from sparse import grid
from sparse_check import cost
from heat import one, evaluate, logarithmic_cutoff
import json

def radii(p):
    count=len(set(grid(p)[-1]))
    K=max(6,logarithmic_cutoff(p)//100)
    return np.unique(np.rint(np.geomspace(5,K,count)).astype(np.int64))

def optimize(p,ks):
    B=10.**p
    b=B*B/2
    # Composite Gauss rule in log wall distance, degree 31 per unit panel.
    x,y=np.polynomial.legendre.leggauss(16)
    u=(np.arange(int(log(b))+40)[:,None]+.5+.5*x).ravel()
    z=np.exp(-u)/2
    quadrature=np.tile(y,len(z)//len(x))*z
    k=ks[None,:].astype(float)
    def vertical(z):
        t=z[:,None]*k
        return .5*z[:,None]*(1-z[:,None])**4*t**3*np.exp(-2*t)
    mat=(vertical(z)+vertical(1-z))/np.array([one(float(j))*j for j in ks])
    def fun(w):
        a=1/(1/b+mat@w)
        return np.dot(quadrature,a),-mat.T@(quadrature*a*a)
    w0=np.ones(len(ks))/len(ks)
    scale=fun(w0)[0]
    def obj(w):
        v,g=fun(w)
        return v/scale,g/scale
    fit=minimize(obj,w0,jac=True,bounds=[(0,1)]*len(ks),method='SLSQP',
        constraints={'type':'eq','fun':lambda w: w.sum()-1,'jac':lambda w:np.ones_like(w)},
        options={'ftol':1e-14,'maxiter':400})
    assert fit.success,fit.message
    w=np.maximum(fit.x,0)
    w/=w.sum()
    v,g=fun(w)
    # Convex tangent gap on the finite quadrature approximation only.
    gap=(np.dot(w,g)-g.min())/v
    # Direct resistance in z recomputing energies via a different integrand.
    norm=[2*cost(int(j),True) for j in ks]
    def integrand(z):
        def val(r,j):
            t=r*j
            return .5*r*(1-r)**4*t**3*exp(-2*t)
        r=fsum(a*(val(z,float(j))+val(1-z,float(j)))/c for j,a,c in zip(ks,w,norm))
        return 2/(1/b+r)
    pts=[2.**(-i) for i in range(2,int(log(b)/log(2))+18)]
    val=quad(integrand,0,.5,points=pts,epsabs=1e-8,epsrel=1e-11,limit=500)[0]
    assert abs(v/val-1)<1e-9
    return {'p':p, 'k':[int(j) for j in ks], 'energy_shares':w.tolist(),
            'Nu':b/v, 'second_integral_relative_difference':abs(v/val-1),
            'finite_quadrature_relative_tangent_gap':float(gap)}
if __name__=='__main__':
    results=[]
    for p in (2,3,5,6,7,10):
        r=optimize(p,radii(p))
        results.append(r)
        print(p,len(r['k']),r['Nu'],r['second_integral_relative_difference'],
              r['finite_quadrature_relative_tangent_gap'])
    with open("weighted-designs.json","w") as f: json.dump(results,f,indent=2)
