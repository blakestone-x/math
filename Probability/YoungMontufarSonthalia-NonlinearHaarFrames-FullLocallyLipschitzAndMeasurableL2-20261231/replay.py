"""Illustrative checks of full activations incl discontinuous Gaussian-L2 family.
Requires NumPy, no claim of proof."""
import numpy as np
from math import sqrt, pi, erfc
rng=np.random.default_rng(20261231)
def proj(A):
    u,s,_=np.linalg.svd(A,full_matrices=False)
    r=(s>1e-10).sum()
    return u[:,:r]@u[:,:r].T,r
for n in (128,256,512):
    m=n//2
    O,_=np.linalg.qr(rng.normal(size=(n,m)),mode='reduced')
    X=sqrt(n)*O
    # two orthogonal nonlinear residuals: an even discontinuous threshold and odd sign residual
    p=erfc(1/sqrt(2)); alpha=sqrt(2/pi)
    f=(np.abs(X)>1).astype(float)
    raw=f/sqrt(n); C=(f-p)/sqrt(n*p*(1-p))
    T=(np.sign(X)-alpha*X)/sqrt(n*(1-alpha**2))
    Q,r=proj(C); R,s=proj(T); Qraw,rr=proj(raw)
    # exact rank-one mean shift before common variance scaling
    assert np.linalg.matrix_rank(raw-(f-p)/sqrt(n),tol=1e-9)<=1
    assert abs(np.trace(Q@R)/min(r,s)-.5)<.2
    # raw projection perturbation rank<=2, tolerance
    assert np.linalg.matrix_rank(Q-Qraw,tol=1e-7)<=2
    print(n, 'ranks',r,s,rr,'cos²',round(np.trace(Q@R)/min(r,s),6),'cos⁴',round(np.trace(Q@R@Q@R)/min(r,s),6),'left raw vs centered rank',np.linalg.matrix_rank(Q-Qraw,tol=1e-7))
# Density ratio domination at sphere entry scale
for n in (4,5,8,32,512):
    xsq=np.linspace(0,n*.999999,10000)
    ell=xsq/2+(n-3)/2*np.log1p(-xsq/n)
    assert abs(xsq[np.argmax(ell)]-3)< n/10000+1e-6
    assert ell.max()<=1.5
print('density domination sample maxima pass')
