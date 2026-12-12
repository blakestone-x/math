"""Exploratory solve in energy-orthonormal finite elements; no certification."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
import numpy as np
from scipy.linalg import solve_triangular,eigh
from scipy.optimize import minimize
from numpy.polynomial import Legendre,Polynomial
from functools import lru_cache
B=100;b=B*B/2
def bases(p):
    t=Polynomial([0,1])
    return [1-3*t**2+2*t**3,t*(1-t)**2,3*t**2-2*t**3,t**2*(t-1)]+[Legendre.basis(i,domain=[0,1]).integ(2,lbnd=0) for i in range(2,p-1)]
def setup(p,grid):
    global K,W,Q,ids,bs
    n=len(grid)-1
    bs=bases(p)
    x,r=np.polynomial.legendre.leggauss(2*p+2)
    r=r/2;x=(x+1)/2
    V=[]
    ids=[]
    dofs=n*(p-1)-1
    for i,L in enumerate(np.diff(grid)):
        indices=np.r_[np.arange(2*i-2,2*i+2),2*n-1+i*(p-3)+np.arange(p-3)]
        if i==n-1: indices[3]=-1
        scales=np.ones(p+1);scales[[1,3]]=L
        ids.append((indices,scales))
        M=np.zeros((p+1,dofs+2))
        M[np.arange(p+1),indices]=scales
        V.append([np.array([f.deriv(j)(x) for f in bs]).T@M[:,:dofs]/L**j for j in range(3)])
    W=2*np.kron(np.diff(grid),r)
    Q,D,E=np.concatenate(V,axis=1)
    K=np.array([(A.T*W)@A for A in [Q,D,E]])
    basis.cache_clear()
@lru_cache(20)
def basis(m):
    A=K[0]*m+K[1]*2+K[2]/m
    T=solve_triangular(np.linalg.cholesky(A).T,np.eye(len(A)),lower=False)
    return Q@T,T
def eig(m,h=1.):
    M=basis(m)[0]
    d,u=eigh((M.T*(W*h*h))@M,subset_by_index=[M.shape[1]-1]*2)
    return d[0],u[:,0]
def solve(ms,x0):
    fs=[basis(m)[0] for m in ms]
    def cost(x):
        norm=np.linalg.norm(x); x=x.reshape(len(ms),-1)/norm
        U=np.array([f@y for f,y in zip(fs,x)])
        H=1/(1+b*(U*U).sum(axis=0))
        R=W@H
        g=np.array([f.T@(W*H**2*u) for f,u in zip(fs,U)])
        l=(x*g).sum()
        return R, -2*b*(g-l*x).ravel()/norm,H,l
    sol=minimize(lambda x:cost(x)[:2],x0.ravel(),jac=True,method='L-BFGS-B',options={'ftol':1e-15,'gtol':1e-14,'maxiter':500})
    x=sol.x.reshape(len(ms),-1)/np.linalg.norm(sol.x)
    R,grad,h,l=cost(x)
    shares=np.linalg.norm(x,axis=1)**2
    print('nu, lambda, kmax, normgrad',1/R,l,1/np.sqrt(l),np.linalg.norm(grad),flush=True)
    print(list(zip(ms,shares.round(9).tolist())),flush=True)
    return x,h,l,shares
def newton(ms):
    v=np.array([eig(m)[1] for m in ms])
    x,h,l,shares=solve(ms,v)
    F=[basis(m)[0] for m in ms]
    X=x/np.sqrt(shares)[:,None]
    for step in range(10):
        U=np.array([f@y for f,y in zip(F,X)])
        H=1/(1+b*shares@(U*U))
        g=np.array([f.T@(W*H**2*u) for f,u in zip(F,U)])
        e=np.r_[(X-g/l).ravel(),((X*X).sum(axis=1)-1)/2,shares.sum()-1]
        if max(abs(e))<1e-13: break
        M=len(ms);n=F[0].shape[1]
        A=np.zeros((len(e),len(e)))
        for i,(f,u) in enumerate(zip(F,U)):
            sl=slice(i*n,(i+1)*n)
            A[sl,sl]=np.eye(n)-(f.T*(W*H**2/l))@f
            A[M*n+i,sl]=X[i];A[sl,-1]=g[i]/l;A[-1,M*n+i]=1
            R=f.T*(2*b*W*H**3*u/l)
            A[sl,M*n:-1]=R@(U*U).T
            for j,(f2,u2) in enumerate(zip(F,U)):
                A[sl,j*n:(j+1)*n]+=2*shares[j]*(R*u2)@f2
        v=np.linalg.solve(A,e)
        X-=v[:M*n].reshape(M,n);shares-=v[M*n:-1];l*=1-v[-1]
    print('final', step,max(abs(e)),ms,shares,1/(W@H),l)
    return X,shares,H,l
