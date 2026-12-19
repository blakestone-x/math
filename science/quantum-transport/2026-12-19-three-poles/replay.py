"""Floating-point replay. Independent of the certificate, with NumPy and SciPy."""
import json
from pathlib import Path
from itertools import product
import numpy as np
from scipy.optimize import root
from scipy.special import expit


def fields(grid,gate,errors,rho,eta,sigma,noise):
    # Build the two branches directly from the upper and lower roots.
    p,z,g=gate
    if not p:
        return np.ones_like(grid),np.zeros_like(grid)
    roots=np.roots(np.poly(p)+1j*g*np.poly(z))
    a,b=roots.real,abs(roots.imag)
    n=len(p)
    a=a+b*rho*errors[:n]
    b=b*(1+rho*errors[n:2*n])
    branches=[]
    for sign in (1,-1):
        sel=sign*roots.imag>0
        phase=sign*(np.arctan(g)+eta*errors[-1]+sigma*noise)
        dx=grid[:,None]-a[sel]
        branches.append(np.exp(1j*phase)*np.prod((dx-1j*b[sel])/(dx+1j*b[sel]),axis=1))
    u,v=branches
    return (u-v)/(2j),(u+v)/2


def sample(x,row,err,noise):
    n=2*len(row["s"][0])+1
    pars=(row["rho"],row["phase"],row["sigma"])
    a,b=fields(x,row["w"],err[n:],*pars,noise)
    c,d=fields(x,row["s"],err[:n],*pars,noise)
    # H,A,B,C
    M=np.zeros((len(x),4,4),complex)
    M[:,0,3]=M[:,3,0]=1.
    M[:,1,1],M[:,2,2]=b,-b
    M[:,1,2]=M[:,2,1]=a
    R=np.tile(np.eye(4,dtype=complex),(len(x),1,1))
    R[:,2,2]=R[:,3,3]=d
    R[:,2,3],R[:,3,2]=c,-c
    S=R@M@R.transpose(0,2,1)
    assert np.max(abs(S-S.transpose(0,2,1)))<1e-12
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(4)))<1e-12
    T=abs(S)**2
    if noise==0 and not err.any():
        def power(gate):
            p,z,g=gate
            if not p:
                return np.ones_like(x)
            a=g*np.prod(x[:,None]-z,axis=1)
            b=np.prod(x[:,None]-p,axis=1)
            return a*a/(a*a+b*b)
        s,w=power(row["s"]),power(row["w"])
        theory=np.array([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])
        assert np.max(abs(T[:,[0,0,1,1,2],[2,3,2,3,3]].T-theory))<1e-10
    return T


def mesh(row,n):
    knots=[-110.,110.,0.,2.,-2.,-4.,-8.,-20.,-40.,4.,8.,20.,40.]
    for group in row["root_centers"]:
        for x,y in group:
            knots.extend(x+y*np.array([-4,-2,-1,0,1,2,4]))
    cuts=np.unique(np.clip(knots,-110,110))
    nodes,weights=np.polynomial.legendre.leggauss(n)
    half=np.diff(cuts)[:,None]/2
    return (cuts[:-1,None]+half*(nodes+1)).ravel(),(half*weights).ravel()


def replay(row,n,trials):
    x,wt=mesh(row,n)
    v=row["v"]
    E=x+2*v
    y=np.array(row["center"])
    f=np.empty((4,len(x)))
    f[0]=expit(-E/2)
    f[3]=expit(v-E)
    swap=np.eye(4)[[1,0,3,2]]
    out=[]
    for trial,err in enumerate(trials):
        if trial==0:
            T=sample(x,row,err,0)
        else:
            # Correlated two-point noise, with opposite signs in the two branches.
            T=(sample(x,row,err,1)+sample(x,row,err,-1))/2
            T=(1-row["extra"])*T+row["extra"]*swap
        lap=np.eye(4)-T
        M=np.einsum("xm,xij->mijx",np.stack((wt,wt*E),axis=-1),lap)
        def flow(z,K):
            a,b,c,d=z
            f[1]=expit(a+b*x)
            f[2]=expit(c+d*x)
            temp=[2.,-1/b,-1/d,1.]
            charge,heat=np.einsum("mijx,jx->mi",M,f)
            for k,(i,j) in zip(K,[(0,2),(2,1),(1,3)]):
                q=k*(temp[i]-temp[j])
                heat[i]+=q
                heat[j]-=q
            assert max(abs(charge.sum()),abs(heat.sum()))<1e-9
            return np.r_[charge[1:3],heat[1:3],v*charge[0],heat[0]]
        for K in product((0,.05),repeat=3):
            z=root(lambda z:flow(z,K)[:4],y,tol=1e-10).x
            sol=flow(z,K)
            assert np.max(abs(sol[:4]))<1e-9
            assert np.all(abs(z-y)<row["radius"])
            assert 0<sol[4]<.5*sol[5]
            net=.999*sol[4]-.0001
            total=sol[5]+.0004
            assert net>row["net"] and total<row["heat"]
            out.append([net,total])
    return np.array(out)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    seed=20261219
    rng=np.random.default_rng(seed)
    cases=0
    for row in json.loads(Path(__file__).with_name("inputs.json").read_text()):
        dim=sum(2*len(g[0])+1 for g in (row["s"],row["w"]) if g[0])
        if dim==7:
            signs=np.array(list(product((-1,1),repeat=7)))
        else:
            signs=rng.choice([-1,1],size=(24,dim))
        trials=np.vstack((np.zeros(dim),signs))
        lo=replay(row,18,trials)
        hi=replay(row,32,trials)
        change=np.max(abs(lo-hi))
        print("v",row["v"],"cases",len(hi),"nominal at K=0",hi[0],
              "min net",hi[:,0].min(),"max heat",hi[:,1].max(),"grid change",change,flush=True)
        assert change<1e-8
        cases+=len(hi)
    print("seed",seed,"total cases",cases)
