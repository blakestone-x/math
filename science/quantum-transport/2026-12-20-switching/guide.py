"""Numerical guide generator for tube.cpp. The interval checker trusts no input values."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"2026-12-20-pulse"))
import numpy as np
from scipy.optimize._numdiff import approx_derivative
from scipy.integrate import solve_ivp
from cycle import flow
P=6
nodes=np.cos(np.arange(P)*np.pi/(P-1))
inv=np.linalg.inv(np.vander(nodes,increasing=True))
def guide(x,v,t,o,step,maxh):
    fn=lambda x:flow(v,x)
    J=lambda x:approx_derivative(fn,x)
    sol=solve_ivp(lambda _,y:fn(y),[0,t],x,method='Radau',rtol=5.e-13,atol=1.e-14,dense_output=True)
    assert sol.success
    start=0;N=0
    while start<t:
        x=sol.sol(start)
        speed=abs(fn(x))/x[[1,1,3,3]]
        h=min(maxh,step/max(max(speed),1.e-25))
        k=max(-9,int(np.floor(np.log2(h))))
        h=min(2.**k,t-start)
        while True:
            x=sol.sol(start+h/2)
            y=sol.sol(start+h/2*(1+nodes)).T
            d=np.array([fn(s) for s in y])
            coef=inv@d*h/2/np.arange(1,P+1)[:,None]
            p=np.vstack([x,coef])
            if np.all(np.sum(np.abs(p[1:])*8.**np.arange(1,7)[:,None],axis=0)<.06*x[[1,1,3,3]]): break
            h*=.5
        V=np.linalg.eig(J(x))[1]
        assert not np.iscomplexobj(V)
        print(v,h,*p.ravel(),*V.ravel(),file=o)
        start+=h;N+=1
    print('guide',v,t,'pieces',N,sol.y[:,-1],flush=True)
    return sol.y[:,-1]
if __name__=='__main__':
    x=np.array([0,2.,0,1.])
    s=.001
    with open('guide.txt','w') as o:
        for v,t,m in [(13,30000,64),(15,16000,64),(13,1500000,512),(9,10000,32),(13,100000,64)]:
            x=guide(x,v,t,o,s,m)
