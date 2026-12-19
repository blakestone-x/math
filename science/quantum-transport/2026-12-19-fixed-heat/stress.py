"""Independent double precision stress tests, not certificate."""
import itertools,numpy as np
from scipy.special import expit
from scipy.optimize import root
from fixed_heat import precondition
Z=np.array(precondition,float)
v=1.552; c=np.array([-1.2262418,-.8684756,-1.6957268,-.528113]);h=np.array([.0183,.0096,.0069,.00183])
# Nodes H,B,A,C. Independent currents H->B, B->A, A->C, H->C.
L,R=np.array([-32,1.434,-32,.179]),np.array([.179,5.28,.179,18])
z,w=np.polynomial.legendre.leggauss(8)
n=96
x=L[:,None]+(R-L)[:,None]*(np.arange(n)[:,None]+(z+1)/2).ravel()/n
wt=(R-L)[:,None]*np.tile(w,n)/(2*n)
base=np.array([0,1,2,0]);tip=np.array([1,2,3,3])
def eval(y,edges,K,grad=False):
    a=np.array([[-v,-.5],y[2:],y[:2],[-v,-1.]])
    temps=-1/a[:,1]
    def f(i):return expit(a[i,0,None]+a[i,1,None]*x)
    tx=f(base);rx=f(tip)
    w=wt*edges
    flow=w*(tx-rx)
    q=np.sum(flow,1)
    e=np.sum(flow*x,1)+K*(temps[base]-temps[tip])
    P=v*(q[0]+q[-1])
    val=np.array([q[2]-q[1],e[2]-e[1],q[1]-q[0],e[1]-e[0],P,e[0]+e[-1]+2*P])
    if not grad:return val
    J=[]
    for xj in [2,1]:
        m=w*(tx*(1-tx)*(base==xj)[:,None]-rx*(1-rx)*(tip==xj)[:,None])
        for i in [0,1]:
            md=m*x**i
            j=np.sum(md,1)
            k=np.sum(md*x,1)+i*K*temps[xj]**2*((base==xj).astype(int)-(tip==xj))
            p=v*(j[0]+j[-1])
            J.append([j[2]-j[1],k[2]-k[1],j[1]-j[0],k[1]-k[0],p,k[0]+k[-1]+2*p])
    J=Z@np.array(J).T
    J[:4]-=np.eye(4)
    return abs(J)@h
cs=list(itertools.product([.98,1],repeat=4))
ks=list(itertools.product([0,.05],repeat=3))
ys=list(itertools.product([-1,1],repeat=4))
rng=np.random.default_rng(4482)
results=[];lips=[]
def check(T,K,Y):
    sol=root(lambda y:eval(y,T,K)[:4],c,tol=1e-11)
    got=eval(sol.x,T,K)
    assert np.max(abs(got[:4]))<1e-11
    d=abs(sol.x-c)/h
    assert np.max(d)<.96
    assert .35481<got[-2]<.37071 and 1.46399<got[-1]<1.52040
    results.append(np.r_[got[-2:],d])
    for y in Y:
        lip=eval(c+h*y,T,K,True)
        lips.append(np.r_[lip[:4]/h,lip[-2:]])
for t,k in itertools.product(cs,ks):
    check(np.array(t)[:,None],np.r_[k,0],ys)
for _ in range(128):
    check(.98+.02*rng.integers(0,2,(4,n)).repeat(8,1),np.r_[rng.uniform(0,.05,3),0],[rng.uniform(-1,1,4)])
print(len(results),len(lips))
print(np.min(results,axis=0),np.max(results,axis=0),np.max(lips,axis=0))
