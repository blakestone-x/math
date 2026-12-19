"""Full ten-pattern dual numerical search. Run g++ -O3 -march=native -shared -fPIC cells.cpp -o cells.so before use."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
import ctypes as ct,time,sys
import numpy as np
from scipy.optimize import minimize
from scipy.stats import qmc
from pathlib import Path
from multiprocessing import Pool

Q0=1.520925068455
P0=.316346711370
lib=ct.CDLL(str(Path(__file__).with_name('cells.so').resolve()))
ptr=ct.c_void_p
lib.create.argtypes=[ptr,ct.c_int,ptr];lib.create.restype=ptr
lib.release.argtypes=[ptr]
lib.eval.argtypes=[ptr]*5;lib.eval.restype=ct.c_double
p=lambda x:x.ctypes.data if x is not None else None
def grid(y,n):
    # Merge quantiles of all four Fermi profiles and the direct crossing.
    v,a,b,d,e=y
    c=np.array([4*2*v/4,4*a/b,4*d/e,v])
    w=np.array([2.,4/b,4/e,1.])
    r=np.linspace(-1,1,n+1)
    t=np.sinh(4.2*r)
    mesh=np.r_[((w[:,None]*t)-c[:,None]).ravel(),0.]
    return np.unique(mesh)

class model:
    def __init__(self,y,n):
        self.y=np.ascontiguousarray(y,dtype=np.float64)
        self.x=grid(y,n)
        self.m=lib.create(p(self.y),len(self.x),p(self.x))
    def __del__(self):
        lib.release(self.m)
    def eval(self,k):
        k=np.ascontiguousarray(k,dtype=np.float64)
        d=np.empty(5)
        val=lib.eval(self.m,p(k),p(d),None,None)
        return val,d
    def envelope(self,k):
        k=np.ascontiguousarray(k,dtype=np.float64)
        d=np.empty(5);g=np.empty(5);r=np.empty_like(self.x)
        val=lib.eval(self.m,p(k),p(d),p(g),p(r))
        return val,d,g,r
    def solve(self,init=None,it=85):
        v,a,b,d,e=self.y
        if init is None:
            init=[v*.21,v*.16,v*.70,-v*.18,.235]
        return minimize(self.eval,init,method='L-BFGS-B',jac=True,
                       bounds=[(None,None)]*4+[(0,2.)],
                       options={'ftol':2e-13,'gtol':2e-8,'maxiter':it,'maxls':35})

def inputs(n):
    # Eight classes, unconstrained states ordered by their slopes.
    raw=qmc.Sobol(6,seed=507121,scramble=True).random_base2(n)
    v,a,b,d,e=raw[:,:5].T
    j=(raw[:,5]*8).astype(int)
    V=np.where(j<=1,.12+v*6,.65+v*2.1)
    # Extremal and out-of-range probes in physical mu,T or shifted occupation parameters.
    B=np.where(j==0,4*np.exp(-4+8*b),np.where(j==1,.35+9*b,np.where(j==2,2+2*b,np.where(j==3,4+6*b,np.where(j==4,2+2*b,np.where(j==5,3+1.3*b,np.where(j==6,2+2*b,3+1.1*b)))))))
    E=np.where(j==0,4*np.exp(-4+8*e),np.where(j==1,.35+9*e,np.where(j==2,2+2*e,np.where(j==3,1+3*e,np.where(j==4,.2+1.8*e,np.where(j==5,1.7+1*e,np.where(j==6,2+2*e,1.98+.4*e)))))))
    B,E=np.maximum(B,E),np.minimum(B,E)
    A=np.where(j==0,(B/4)*(2*V+6-14*a),np.where(j<=4,V-3+6*a,np.where(j==5,V-.02-a*1.3,np.where(j==6,V+1-2*a,V-.1-a*.65))))
    D=np.where(j==0,(E/4)*(2*V+6-14*d),np.where(j<=4,V-3+6*d,np.where(j==5,V+.01+d*.65,np.where(j==6,V+1-2*d,V+.05+d*.3))))
    return np.c_[j,V,A,B,D,E]

def explore(z):
    idx,*y=z
    m=model(y,42)
    r=m.solve(it=65)
    # Restart high-scoring outliers from a second natural slope-based price.
    if r.fun>.32 and (not r.success or np.linalg.norm(r.jac[:4])>2e-4):
        v,a,b,d,e=y
        init=[v*(b<3),0.,v*(e<3),0.,0.]
        s=m.solve(init,it=110)
        if s.fun<r.fun:r=s
    return [r.fun,idx,*y,*r.x,r.success,np.linalg.norm(r.jac[:4]),r.nfev]

def local(start):
    y=start[2:7].copy();init=[start[7:12].copy()]
    def fun(z,n):
        m=model(z,n)
        r=m.solve(init[0],it=85)
        if np.linalg.norm(r.jac[:4])>1e-5:
            s=m.solve(it=125)
            if s.fun<r.fun:r=s
        init[0]=r.x.copy()
        val,d,g,route=m.envelope(r.x)
        return -val,-g
    for n in (50,112,220):
        s=minimize(lambda z:fun(z,n),y,jac=True,method='L-BFGS-B',
                   bounds=[(.05,8),(-30,30),(.04,300),(-30,30),(.04,300)],
                   options={'maxiter':27,'ftol':1e-10,'gtol':5e-8,'maxls':20})
        y=s.x.copy()
        if -s.fun<.332: break
    m=model(y,700)
    r=m.solve(init[0],it=150)
    val,d,g,route=m.envelope(r.x)
    seq=route[np.r_[True,np.diff(route)!=0]].astype(int)
    path=''.join(map(str,seq))
    return [val,*y,*r.x,np.linalg.norm(d[:4]),np.linalg.norm(g),s.success,path]

if __name__=='__main__':
    if len(sys.argv)==1:
        a=np.loadtxt('stationary.txt')
        y=a[:5]*[1,1,4,1,4]
        for n in [25,42,60,100,150,250,500,1000]:
            m=model(y,n)
            r=m.solve(it=120);v,d,g,t=m.envelope(r.x)
            print(n,v,r.x,d,np.linalg.norm(g),r.nfev,r.success)
    else:
        t=time.time()
        if sys.argv[1]=='scan':
            with Pool(2) as pool:
                vals=np.array(pool.map(explore,inputs(int(sys.argv[2])),chunksize=16))
            vals=vals[vals[:,0].argsort()[::-1]]
            np.save('broad.npy',vals)
            for j in range(8):
                v=vals[vals[:,1]==j]
                print(j,len(v),'ok',v[:,-3].mean(),'top',v[0,:],'good',np.sum(v[:,0]>.33))
        elif sys.argv[1]=='local':
            import csv
            rows=np.load('broad.npy')
            rng=np.random.default_rng(6168)
            starts=[]
            for j in range(8):
                v=rows[rows[:,1]==j]
                starts.extend(v[:3])
                starts.extend(v[rng.integers(3,160,size=3)])
            starts.extend(rows[:240:10])
            with Pool(2) as pool:
                vals=pool.map(local,starts,chunksize=1)
            vals.sort(reverse=True)
            with open('broad-local.csv','w') as out:csv.writer(out).writerows(vals)
            print(len(vals),'starts')
            for r in vals[:5]: print(r)
        print('elapsed',time.time()-t,flush=True)
