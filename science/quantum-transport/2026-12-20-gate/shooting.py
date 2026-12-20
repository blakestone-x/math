"""Shooting test for case A. Numerical evidence without interval error bounds."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-20-engine-cycle'))
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq, root
from scipy.special import expit
from engine import S,circuit
c=np.pi**2/3

class Device:
    def __init__(self,n):
        th,e,w=2,2.73725848,2.35362e-6
        _,V,gates,seed=circuit(2)
        val=lambda y:y.l/S
        a,ta,b,tb,h=map(val,seed)
        self.s0=np.array([a,ta,b,tb])[:,None]
        self.th=th
        self.h=h
        self.V=val(V)
        self.C=np.array([ta,ta,tb,tb])[:,None]
        self.mult=1e9
        L=np.array([(val(x),val(w),i,j) for x,w,i,j in gates]+[(e,w,2,3)])
        E,W,i,j=L.T
        X,p=np.polynomial.legendre.leggauss(n)
        self.x=(E[:,None]+W[:,None]*X/2).reshape(-1,1)
        self.R=np.repeat(np.eye(4)[i.astype(int)]-np.eye(4)[j.astype(int)],n,axis=0).T
        self.D=self.R*(W[:,None]*p/2).ravel()
    def eval(self,z,tau,kind=0):
        y=self.s0+self.C*z
        E=self.x
        X=(E-y[0::2,None,:])/y[1::2,None,:]
        F=expit(-X)
        H=expit((self.h+tau-E)/self.th)
        C=expit(self.V+tau-E)
        R=self.R
        flux=R[0,:,None]*F[0]+R[1,:,None]*F[1]+R[2,:,None]*H+R[3,:,None]*C
        D=self.D
        if kind==2:
            I=D[2]@flux
            Q=D[2]@((E-self.h-tau)*flux)
            return np.asarray([Q,(self.V-self.h)*I])
        J=-D[:2]@flux
        W=-(D[:2]*E.T)@flux
        dT=(W-y[::2]*J)/(c*y[1::2])
        if kind==0:
            return np.stack([J,dT],axis=1).reshape((4,-1))*self.mult/self.C
        jac=np.zeros((4,4,z.shape[1]))
        for k in range(4):
            ix=k//2
            df=R[ix,:,None]*F[ix]*(1-F[ix])/y[2*ix+1]*self.C[k]
            if k%2:df*=X[ix]
            dj=-D[:2]@df
            dw=-(D[:2]*E.T)@df
            dw=dw-y[::2]*dj
            dw[ix]-=self.C[k]*(c*dT[ix] if k%2 else J[ix])
            jac[::2,k,:]=dj
            jac[1::2,k,:]=dw/(c*y[1::2])
        jac*=self.mult/self.C[:,None,:]
        return jac
    def eq(self,tau):
        g=lambda y:self.eval(y[:,None],tau).ravel()
        df=lambda y:self.eval(y[:,None],tau,1)[:,:,0]
        sol=root(g,np.zeros(4),jac=df)
        if not sol.success and np.max(abs(sol.fun))>1e-9:raise ValueError((tau,sol.message,sol.x,sol.fun))
        output=self.eval(sol.x[:,None],tau,2)[:,0]
        eig=np.linalg.eigvals(df(sol.x))
        return output,sol.x,eig
def run(method,n,tol):
    # Fixed gate, normalized initial state and trial period from collocation.
    g=-.12
    z=np.array([.2178149676015723,-.1420791965458387,1.3298011353320234,-.1411153344538054])
    T=3.21726485772336
    a=z[0]
    v=Device(n)
    def rhs(t,y):
        x=y[:4,None]
        return np.r_[v.eval(x,g).ravel(),(v.eval(x,g,1)[:,:,0]@y[4:20].reshape(4,4)).ravel(),v.eval(x,g,2).ravel()*1e6]
    print(method,'nodes',n,'relative tolerance',tol)
    for i in range(2):
        s=solve_ivp(rhs,[0,T],np.r_[z,np.eye(4).ravel(),[0.,0.]],method=method,rtol=tol,atol=tol*.01,dense_output=True)
        assert s.success
        end=s.y[:,-1]
        M=end[4:20].reshape(4,4)
        dr=end[:4]-z
        print('return discrepancy %.3g'%max(abs(dr)))
        if i==0:
            L=np.zeros((5,5))
            L[:4,:4]=M-np.eye(4)
            L[:4,4]=v.eval(end[:4,None],g).ravel()
            L[4,0]=1
            step=np.linalg.solve(L,np.r_[dr,z[0]-a])
            z-=step[:4]
            T-=step[4]
    Q,P=end[20:]/(1e6*T)
    section=s.sol(np.linspace(0,T,1025))[:4]
    vals=v.eval(section,g,2)
    states=v.s0+v.C*section
    assert min(states[1::2].ravel())>0 and min(vals.ravel())>0
    gate=brentq(lambda t:v.eq(t)[0][0]-Q,.08,.09)
    (q,p),_,e=v.eq(gate)
    assert max(e.real)<0 and abs(q-Q)<1e-17
    print('scaled period %.10f'%T)
    print('initial normalized displacements',z)
    print('absolute eigenvalues',np.sort(abs(np.linalg.eigvals(M)))[::-1])
    print('mean heat %.14g power %.14g'%(Q,P))
    print('sampled power %.11g %.11g'%(min(vals[1]),max(vals[1])))
    print('matched stable shift %.10g power %.14g gain %.8f percent'%(gate,p,100*(P/p-1)))
    for t in [-.2]:
        (q,p),_,e=v.eq(t)
        print('lower heat example',t,'heat %.14g power %.14g largest real part %.9g'%(q,p,max(e.real)))

if __name__=='__main__':
    np.set_printoptions(precision=12)
    run('Radau',14,1e-9)
    run('BDF',10,2e-10)
