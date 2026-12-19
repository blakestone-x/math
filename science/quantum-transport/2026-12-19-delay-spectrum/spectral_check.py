"""Independent quadrature of the limiting pole heights. Requires SciPy and SymPy.
Finite truncations and floating diagnostics do not enter the analytic proof.
"""
from moments import moments,sp,p
import numpy as np
from scipy.special import ellipk,ellipkm1,expit,roots_legendre
from scipy.optimize import brentq

if not __debug__:
    raise RuntimeError("Enable assertions.")


def heights(n,order):
    # u=exp(-v) in N(Y) from the complex pole analysis.
    pts=np.arange(0,np.pi*np.sqrt(n)+64,2)
    t,w=roots_legendre(order)
    v=(pts[:-1,None]+1+t).ravel()
    base=2/np.pi*ellipkm1(np.exp(-2*v))*np.tile(w,len(pts)-1)
    def root(j):
        def f(y):
            return base@expit(2*(y-v))-(2*j-1)*ellipk(-np.exp(-2*y))
        return np.exp(brentq(f,0,np.pi*np.sqrt(j),xtol=1e-14))
    return np.array([root(j) for j in range(1,n+1)])


if __name__=='__main__':
    count=480
    Y=heights(count,28)
    assert np.min(np.diff(Y))>0
    diff=np.max(np.abs(heights(count,20)/Y-1))
    print(f'{count} heights, two-grid maximum relative difference {diff:.3g}')
    assert diff<1e-11
    print('first five',Y[:5])
    signs=(-1.)**np.arange(count)
    n=12
    m,a=moments(n)
    print(' r       inverse moment   abs error     signed moment    abs error')
    def target(v):
        return float(sp.N(v.subs(p,2/sp.pi),40))
    for j in range(1,n+1):
        value=np.sum(Y**(-j))
        err=abs(value-target(m[j]))
        assert err<1e-12*value
        line=f'{j:2}  {value:19.12g}  {err:9.3g}'
        if j%2:
            alt=signs@Y**(-j)
            err=abs(alt-target(a[j]))
            assert err<1e-12*alt
            line+=f'  {alt:17.12g}  {err:9.3g}'
        print(line)
    e1=e2=0
    for j,y in enumerate(Y[:80]):
        u=Y[1-j%2::2]
        z=np.minimum(y,u)/np.maximum(y,u)
        e1=max(e1,abs(2*np.sum(np.arctanh(z))-.5*np.log(y)))
        e2=max(e2,abs(4*np.sum(y*u/(u**2-y**2))-1))
    print(f'first 80 product/log derivative maximum errors {e1:.3g} {e2:.3g}')
    assert max(e1,e2)<1e-9
    cross=np.sum(1/(Y[::2,None]+Y[None,1::2]))
    print(f'cross parity sum {cross:.16g}')
    assert abs(cross-1/8)<1e-12
    q=np.linspace(0,4000,200)
    f=1/(q[:,None]**2+Y**2)
    H=4*f*Y
    prod=H[:,::2].sum(axis=1)*H[:,1::2].sum(axis=1)
    err=np.max(np.abs(prod/(4*f.sum(axis=1))-1))
    print(f'local delay product maximum relative error {err:.3g}')
    assert err<1e-10
