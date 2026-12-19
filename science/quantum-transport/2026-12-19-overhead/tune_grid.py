"""Optional floating-point search for the twelve edited edge locations.

Requires NumPy and SciPy. The certified construction uses the explicit
coordinates of check_grid.py regardless of optimizer or platform version.
"""
import numpy as np
from scipy.optimize import minimize

def objective(first, report=False):
    v=np.pi*np.sqrt(2*np.arange(1,401)/3)
    v[:12]=first
    limit=24
    edges=np.r_[np.arange(-22,1),np.sort(v[v<limit]),limit]
    x,w=np.polynomial.legendre.leggauss(26)
    t=(edges[:-1,None]+edges[1:,None])/2+(edges[1:,None]-edges[:-1,None])*x/2
    wt=(w*(edges[1:,None]-edges[:-1,None])/2).reshape(-1)
    t=t.reshape(-1)
    mat=t[:,None]-v
    e=np.prod(np.tanh(mat/2),axis=1)**2
    W=e/(1+e)
    I=wt@(W*np.exp(2*t))
    dI=(-2*wt*W*(1-W)*np.exp(2*t))@(1/np.sinh(mat[:,:12]))
    target=np.arange(.5,np.count_nonzero(v<limit),2)*np.pi
    z=np.interp(target/np.pi,np.arange(1,len(v)+1),np.sort(v))
    for step in range(15):
        diff=z[:,None]-v
        h=2*np.arctan(np.exp(diff)).sum(1)
        dr=(1/np.cosh(diff)).sum(1)
        dz=(h-target)/dr
        z-=np.clip(dz,-1,1)
        if max(abs(dz))<1e-10:break
    assert max(abs(dz))<1e-7
    A=np.exp(-z).sum()
    dA=-(np.exp(-z)/dr)@(1/np.cosh(diff[:,:12]))
    C=24*A*A*I
    gradient=24*A*(2*I*dA+A*dI)
    if report:print('estimated C',C,'I',I,'A',A,'gradient norm',np.linalg.norm(gradient))
    return C,gradient

if __name__=='__main__':
    start=np.pi*np.sqrt(2*np.arange(1,13)/3)
    print('Floating-point search with a truncated edge and a finite quadrature.')
    objective(start,True)
    out=minimize(objective,start,jac=True,method='L-BFGS-B',
                 options={'gtol':1e-14,'ftol':1e-15,'maxiter':1000,'maxcor':40})
    objective(out.x,True)
    print('Optimized locations',np.sort(out.x))
