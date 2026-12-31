"""Reproducible finite-design identities and empirical critical-law illustration."""
import numpy as np
from scipy.linalg import solve, lstsq
rng=np.random.default_rng(241231)

def physical(d,D,r,side,kind):
    n=d+side*D;k=n-r
    X=rng.normal(size=(n+r,d))
    e=rng.normal(size=n+r) if kind=='gaussian' else rng.choice([-1.,1.],size=n+r)
    ia=np.r_[np.arange(k),np.arange(k,k+r)]
    ib=np.r_[np.arange(k),np.arange(k+r,k+2*r)]
    def fit(idx):
        a=X[idx]; b=e[idx]
        return lstsq(a,b,lapack_driver='gelsy')[0]
    w1=fit(ia);w2=fit(ib);T=np.sum((w1-w2)**2)/(2*d)
    # exact identities evaluated in actual coordinates
    if side>0:
        Q,R=np.linalg.qr(X,mode='complete');q=Q[:,:d];z=Q[:,d:];R=R[:d,:]
        xi=z.T@e
        ca=solve(z[k:k+r]@z[k:k+r].T,z[k:k+r]@xi,assume_a='pos')
        cb=solve(z[k+r:k+2*r]@z[k+r:k+2*r].T,z[k+r:k+2*r]@xi,assume_a='pos')
        v=q[k+r:k+2*r].T@cb-q[k:k+r].T@ca
        diff=solve(R,v)
        assert np.allclose(diff,w2-w1,rtol=3e-7,atol=2e-7)
    elif k:
        Q,R=np.linalg.qr(X[:k].T,mode='complete');s=Q[:,:k];u=Q[:,k:]
        ec=s@solve(R[:k,:].T,e[:k])
        v=[]
        for idx in [ia[k:],ib[k:]]:
            g=X[idx]@u;res=e[idx]-X[idx]@ec
            vv=lstsq(g,res,lapack_driver='gelsy')[0]
            v.append(ec+u@vv)
        assert np.allclose(v[0],w1,rtol=3e-7,atol=2e-7)
        assert np.allclose(v[1],w2,rtol=3e-7,atol=2e-7)
    return T

def reference(D,r,size=100000):
    h=D+r
    G=rng.normal(size=(size,2,r,h));xi=rng.normal(size=(size,h))
    z=np.linalg.solve(G@np.swapaxes(G,-1,-2),(G@xi[:,None,:,None]))[...,0]
    return np.sum(z*z,axis=(1,2))/(2*rng.chisquare(h+1,size=size))
qtl=[.25,.5,.75,.9]
for D,r in [(0,1),(3,2)]:
    ref=np.quantile(reference(D,r),qtl)
    print('D,r=',D,r,'reference quantiles',np.round(ref,4),flush=True)
    for d in (30,100):
        for kind in ('gaussian','rademacher'):
            for side in ((-1,1) if D else (-1,)):
                vals=np.array([physical(d,D,r,side,kind) for _ in range(600)])
                q=np.quantile(vals,qtl)
                print(f'd={d} side={side:+} {kind}: quantiles {np.round(q,4)} ratio to limit {np.round(q/ref,3)}',flush=True)
print('All exact finite identity checks passed (7200 fits/pairs checked); empirical quantiles are illustrative, not proofs.')
