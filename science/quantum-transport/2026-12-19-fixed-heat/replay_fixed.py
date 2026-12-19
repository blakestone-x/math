"""Independent finite-mode replay of the rational cascade in fixed.md."""
from itertools import product
import numpy as np
from scipy.optimize import root
from scipy.special import expit

V=1.552
bands=[(-32,.179,[(0,2),(1,3)]),(1.434,5.28,[(2,1)]),(.179,18,[(0,3)])]
start=np.array([1.2262418,.8684756,1.6957268,.528113])


def build(x):
    # On the real line the omitted spectral factors supply a common phase.
    P=np.tile(np.eye(4,dtype=complex),(len(x),1,1))
    for L,R,pairs in bands:
        y=(2*x-L-R)/(R-L)
        u=(y*y-1)/(y*y+1)
        # Normalize after each update to avoid underflow.
        A=B=np.ones(len(x))
        for j in range(24):
            A=A*(u+2.**(-j))**2
            B=B*(u-2.**(-j))**2
            norm=np.hypot(A,B)
            A,B=A/norm,B/norm
        G=1j*np.eye(4)
        for i,j in pairs:
            G[i,i]=1j/np.sqrt(2)
            G[j,j]=-1j/np.sqrt(2)
            G[i,j]=1/np.sqrt(2)
            G[j,i]=-1/np.sqrt(2)
        P=P@(np.eye(4)*A[:,None,None]+G*B[:,None,None])
    S=P@P.transpose(0,2,1)
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<2e-13
    assert np.max(abs(S-S.transpose(0,2,1)))<2e-13
    return abs(S)**2


def compute(order):
    endpoints=[-120.,120.,-20.,-12.,-6.,-4.,-2.,0.,2.,4.,6.,12.,20.,40.]
    for L,R,_ in bands:
        h=(R-L)*2.**np.arange(-36,0)
        for z in L,R:
            endpoints.extend((z,*list(z+h),*list(z-h)))
    y,w=np.polynomial.legendre.leggauss(order)
    splits=np.unique(endpoints)
    half=np.diff(splits)[:,None]/2
    x=(splits[:-1,None]+half*(1+y)).ravel()
    wt=(half*w).ravel()
    T=build(x)
    def flow(params,ks):
        a,b,c,d=params
        temp=np.array([2,1/b,1/d,1])
        f=expit(-np.array([V,a,c,V])-x[:,None]/temp)
        j=np.sum(T*(f[:,:,None]-f[:,None,:]),axis=2)
        charges=wt@j
        heat=(wt*(x+2*V))@j
        for (i,l),K in zip(((0,2),(2,1),(1,3)),ks):
            q=K*(temp[i]-temp[l])
            heat[i]+=q
            heat[l]-=q
        assert abs(charges.sum())<1e-12 and abs(heat.sum())<1e-12
        return np.r_[charges[1:3],heat[1:3],V*charges[0],heat[0]]
    results=[]
    for ks in product((0,.05),repeat=3):
        fit=root(lambda u:flow(u,ks)[:4],start,tol=1e-11)
        out=flow(fit.x,ks)
        assert np.max(abs(out[:4]))<1e-11
        assert np.all(abs(fit.x-start)<[.0183,.0096,.0069,.00183])
        assert .35481<out[4]<.37071 and 1.46399<out[5]<1.52040
        results.append(out[4:])
    return np.array(results)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Use assertions")
    coarse=compute(16)
    fine=compute(32)
    assert np.max(abs(coarse-fine))<1e-10
    print("P,Q at zero leaks",*fine[0])
    print("P,Q at all three leaks .05",*fine[-1])
    print("P,Q minima over eight corners",*fine.min(axis=0))
    print("P,Q maxima over eight corners",*fine.max(axis=0))
    print("Maximum 16 vs 32-point difference",np.max(abs(coarse-fine)))
