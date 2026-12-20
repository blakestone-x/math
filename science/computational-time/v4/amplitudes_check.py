"""Check known models, the regularity test, and the sharp anisotropic control."""
from math import exp, factorial
from fractions import Fraction
import numpy as np
from scipy.special import gammainc,betainc
rng=np.random.default_rng(62519362)
def mat(x):return x[...,None]*np.conj(x[...,None,:])
for field in ('real','complex'):
    for r in range(2,6):
        n=r+int(field=='real');m=r*(1+int(field=='complex'));D=r*(r+1)//2 if field=='real' else r*r
        assert 2*D==m*n
        k=1+int(field=='complex')
        assert m-k==n*k-2
        a,b=rng.normal(size=(2,80,r))
        if field=='complex':
            a=a+1j*rng.normal(size=a.shape);b=b+1j*rng.normal(size=b.shape)
        assert np.allclose(mat(a+b)+mat(a-b),2*(mat(a)+mat(b)))
        assert np.allclose(mat(a)*0+mat(a),mat(a).swapaxes(-1,-2).conj())
        # Numerical rank of derivative of the full and single pulse maps
        def vec(y):
            a=y.ravel()
            return np.r_[a.real,a.imag]
        def block(v):
            B=np.eye(r)
            if field=='complex':B=np.vstack((B,1j*B))
            return np.array([vec((mat(v+w)-mat(v-w))/2) for w in B])
        assert np.linalg.matrix_rank(block(a[0]),tol=1e-9)==m-k+1
        assert np.linalg.matrix_rank(np.vstack([block(x) for x in a[:n]]),tol=1e-9)==D
        print('Mixer and derivative ranks:',field,'size',r,'n',n,'input',m,'output',D)
# Exact exponent and bilinear-obstruction arithmetic for a finite range of inputs.
kept=[]
for n in range(2,17):
    for m in range(2,151):
        if n*m%2:continue
        D=n*m//2
        for k in range(1,m):
            q=m-k
            if n*q!=2*(D-1)-q:continue
            if k>=2 and (k%2 or q%2):continue
            if k>=3 and (k%4 or q%4):continue
            kept.append((n,m,k))
assert sorted(kept)==sorted([(n,n-1,1) for n in range(3,17)]+[(n,2*n,2) for n in range(2,17)])
print('Arithmetic survivors at n<=16,m<=150:',len(kept),'all real or complex')
# Independent circular Gaussian labels. Test a two-pulse complex qubit
# and a one-pulse-short real matrix construction at the same thresholds.
N=240000
def trial(cplx,n):
    z=rng.normal(size=(N,n,2))
    if cplx:z=z+1j*rng.normal(size=z.shape)
    z/=np.sqrt(2)
    x=mat(z).sum(1)
    t=x.trace(axis1=1,axis2=2).real
    base=(t<=2).mean()
    for a,b,c in [(0,0,0),(.4,.4,0),(.6,.2,.2),(.8,0,0)]:
        mask=(x[:,0,0].real>=a)&(x[:,1,1].real>=b)&((x[:,0,0].real-a)*(x[:,1,1].real-b)>=np.abs(x[:,0,1]-c)**2)
        f=(t[mask]-a-b<=2).mean()
        print('field',('complex' if cplx else 'real'),'n',n,'charge',(a,b,c),'survival %.6f residual %.6f count %d'%(mask.mean(),f,mask.sum()))
        if (cplx and n==2) or (not cplx and n==3):
            assert abs(mask.mean()-exp(-a-b))<.006
            assert abs(f-gammainc(4 if cplx else 3,2))<.009
        elif a==b and a>0:assert abs(f-base)>.025
    if cplx:
        # Two-by-two determinant versus the Minkowski quadratic form.
        h=(x[:,0,0].real-x[:,1,1].real)/2
        assert np.max(abs(np.linalg.det(x)-(t*t/4-h*h-np.abs(x[:,0,1])**2)))<1e-10
for f,n in [(True,2),(False,3),(False,2)]:trial(f,n)
# For the one-sided control, near the south ray the height fraction of
# the z components is Beta(2j,2). Uniform cone volume gives Beta(j+1,j+1).
for j in (1,2,3,6):
    def ratio(t):return betainc(2*j,2,t)/betainc(j+1,j+1,t)
    obs=np.log10(ratio(1e-6)/ratio(1e-7))
    assert abs(obs-(j-1))<1e-4
    print('dimension',2*j+2,'south cap probability/volume exponent',round(obs,6))
print('Amplitude checks passed')
