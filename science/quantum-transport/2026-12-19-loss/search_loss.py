"""Optional discovery only. The surrogates here are heuristics, not guarantees."""
from functools import lru_cache
import json
from pathlib import Path
import sys
import numpy as np
from scipy.special import expit
from scipy.optimize import minimize
from scipy.special import roots_legendre

SOURCE=(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/"2026-12-19-three-poles")
reference=json.loads((SOURCE/'inputs.json').read_text())[0]
v0=reference['v']
p0,z0,g0=reference['s']
seed=np.r_[v0,p0,z0,np.log(g0)]
i,j=np.array([(0,2),(0,3),(1,2),(1,3),(2,3),(0,1)]).T
D=np.eye(4)[i]-np.eye(4)[j]
sign=np.array([1,-1,-1,1,0,0])
s0=np.array([0,1,1,0,0,0])
leak=np.array([1,0,1,1,0,0])
@lru_cache(None)
def mesh(m):
 cuts=np.unique(np.r_[np.arange(-96,97,8),np.arange(-28,29,2),np.arange(-10,10.1,.5),np.arange(-2,3.1,.2)])
 z,w=roots_legendre(m)
 dx=np.diff(cuts)[:,None]/2
 x=(cuts[:-1,None]+dx*(1+z)).ravel()
 wt=(dx*w).ravel()
 return x,wt

def unpack(vector):
 return vector[0],vector[1:4],vector[4:7],np.exp(vector[-1])

def props(vector, rho=.01, sigma=.01, mix=.005, eps=.001, floor=.98,
          ripple=0., n=8, radii=False, phase=None, tight=True):
 v,p,z,g=unpack(vector)
 if phase is None:phase=rho
 x,wt=mesh(n)
 deltas=np.roots(np.poly(p)+1j*g*np.poly(z))
 if np.min(abs(deltas.imag))<.15: raise ValueError('narrow')
 A=g*np.prod(x[:,None]-z,axis=1); B=np.prod(x[:,None]-p,axis=1)
 s=A*A/(A*A+B*B); ds=2*A*B/(A*A+B*B)
 T=s0[:,None]+sign[:,None]*s
 delta2=4*mix**2
 epsn=eps/floor; kt=.025/floor
 K=leak*kt
 temp0=np.array(reference['center'])
 def state(y):
  f=expit(np.array([-v-.5*x,y[0]+y[1]*x,y[2]+y[3]*x,-v-x]))
  temps=np.array([2.,-1/y[1],-1/y[3],1.])
  tt=T*wt; d=tt*(f[i]-f[j])
  F=np.c_[D.T@d.sum(axis=1),D.T@(d@x+K*(D@temps))]
  J=np.empty((4,2,4))
  for k in (1,2):
   H=tt*D[:,k,None]*(f[k]*(1-f[k]))
   for m in (0,1):
    h=H*x**m
    J[:,0,2*k+m-2]=D.T@h.sum(axis=1)
    J[:,1,2*k+m-2]=D.T@(h@x+m*K*D[:,k]*temps[k]**2)
  return f,temps,F,J
 y=temp0.copy()
 for _ in range(12):
  f,temps,F,J=state(y)
  if np.max(abs(F[1:3]))<1e-11:break
  y-=np.linalg.solve(J[1:3].reshape(4,4),F[1:3].ravel())
 if np.max(abs(F[1:3]))>=1e-10 or np.min(temps)<1 or np.max(temps)>2:raise ValueError('states')
 H=np.array([[v,0],[2*v,1]])
 PQ=H@F[0]
 C=np.linalg.inv(J[1:3].reshape(4,4))
 Y=np.vstack((C,-H@J[0]@C))
 lines=np.zeros((6,4,2))
 lines[:,1:3,:]=Y.reshape(6,2,2)
 lines[4:,0,:]=H
 c=np.einsum('ep,kpa->kea',D,lines)
 pol=(c[:,:,0,None]+c[:,:,1,None]*x)*wt
 amp=pol*(f[i]-f[j])
 ca=(amp*sign[:,None]).sum(axis=1)
 X=(x[None,:]-deltas.real[:,None])/abs(deltas.imag[:,None])
 L=rho/(1+X*X)
 M=X*L
 rem=(L*rho/(1-1.415*rho)).sum(axis=0)
 ang=phase+np.sum(L+abs(M),axis=0)+rem
 sens=np.vstack((L,M,np.full(len(x),phase)))
 linear=np.sum(abs((ca*ds)@sens.T),axis=1)
 nonlinear=abs(ca)@(abs(ds)*rem+ang**2+sigma**2)
 # default independent absolute error bound, positive sign for HA and BC
 resid=epsn*np.sum(abs(amp[:,:4,:]),axis=(1,2))
 fixed=epsn*.5*np.sum(amp[:,4:,:],axis=(1,2))
 resid+=epsn*.5*np.sum(abs(amp[:,4:,:]),axis=(1,2))
 # common mixing-angle term
 ma=ca@(1-s); mb=-(ca@s)
 mixrad=delta2*np.maximum(abs(ma),abs(mb))
 # leakage
 thermal=np.sum(abs(c[:,:,1]*K*(D@temps)),axis=1)
 slope=(abs(ds)*ang+ang**2+sigma**2+delta2)
 corr=ripple*(np.sum(abs((amp*T).sum(axis=1)),axis=1)+abs(ca)@slope)
 if tight:
  def residual(sign0):
   z=sign0*amp
   t=np.maximum(0,z)
   conflict=np.minimum(t[:,1]+t[:,2],t[:,4]+t[:,5])
   return epsn*(np.sum(abs(z[:,:4]),axis=(1,2))+np.sum(t[:,4:],axis=(1,2))-np.sum(conflict,axis=1))
  spos,sneg=residual(1),residual(-1)
  resid=np.maximum(spos,sneg); fixed=np.zeros(6)
  nonlinear=np.sum((abs(ds)*rem+ang**2+sigma**2)*abs(amp[:,:4]),axis=(1,2))
  corr=ripple*np.sum(abs(amp)*(T+abs(sign[:,None])*slope),axis=(1,2))
 # positive and negative errors on center
 core=linear+nonlinear+thermal+mixrad+resid+corr
 path=np.zeros(6); lj=np.zeros(6)
 if radii:
  epspert=np.abs(sign[:,None])*slope+epsn
  epspert+=ripple*(T+epspert)
  h=core[:4]+abs(fixed[:4])+.0001
  for count in range(8):
   path=np.zeros(6); lj=np.zeros(6)
   for a in (1,2):
    b0,b1=h[2*a-2:2*a]
    t0=temps[a]; tm=1/(1/t0-b1)
    shift=b0+b1*abs(x)
    wt0=abs(pol*D[:,a,None])*f[a]*(1-f[a])
    deriv=np.sum(wt0*epspert,axis=1)
    size=np.sum(wt0*(T+epspert),axis=1)
    leak1=np.sum(abs(c[:,:,1]*K*D[:,a]),axis=1)*b1
    path+=deriv@shift+size@(np.expm1(shift)-shift)+leak1*(2*tm*t0-t0*t0)
    lj+=deriv@shift+size@(shift*np.expm1(shift))+leak1*(2*tm*tm-t0*t0)
   hnew=(core[:4]+abs(fixed[:4])+path[:4])*1.08
   if max(hnew)>.1: raise ValueError('wide')
   h=hnew
 else:h=None
 pwr=(PQ[0]-core[4]-path[4]+fixed[4])*floor*.999-.0001
 heat=(PQ[1]+core[5]+path[5]+fixed[5])*(floor if ripple>0 else 1)+.0004
 return dict(y=y,Y=Y,radii=h,stability=lj[:4]/h if radii else None,roots=deltas,
             gross=PQ,net=pwr,heat=heat,components=np.array([linear,nonlinear,thermal,mixrad,resid,fixed,corr,path]).T)

def display(r):
 print('gross',r['gross'],'surrogate',r['net'],r['heat'],'gain',r['net']/.31634672-1,'widths',r['radii'],'lip',r['stability'],flush=True)
 print(np.round(r['components'][4:],6),flush=True)

def optimize(start=seed,target=1.516,**kwargs):
 scale=np.maximum(abs(start),.8)
 @lru_cache(None)
 def evaluate(y):
  try:
   res=props(np.array(y)*scale,**kwargs)
   return np.array([-res['net'],target-res['heat']])*100
  except Exception:
   return np.array([100.,-100.])
 bounds=np.array([[1.,2.2],[-2,.5],[-5,-.5],[-16,-3],[.1,2.5],[1.,5],[3,14],[-.5,4]])
 res=minimize(lambda y:evaluate(tuple(y))[0],start/scale,bounds=bounds/scale[:,None],
              constraints=[dict(type='ineq',fun=lambda y:evaluate(tuple(y))[1])],
              method='SLSQP',options=dict(ftol=5e-10,maxiter=100))
 result=res.x*scale
 print(res.message,res.nit,'result',result,flush=True)
 opts=kwargs.copy();opts.update(radii=True,n=16)
 display(props(result,**opts))
 return result

if __name__=="__main__":
 rows=json.loads(Path(__file__).with_name("loss.json").read_text())
 for k,row in enumerate(rows):
  norm=row["norm"]
  opts=dict(rho=row["rho"],mix=row["mix"],sigma=row["sigma"],floor=norm,
            ripple=.01/.99 if k<3 else (1-norm)/norm,tight=k<3)
  target=1.515 if k<3 else 1.513 if k<7 else 1.517
  candidate=optimize(seed,target=target,**opts)
  v,p,z,g=unpack(candidate)
  a,b,c=row["s"]
  discrepancy=np.max(np.abs(np.r_[v,p,z,g]-np.r_[row["v"],a,b,c]))
  print("row",k,"largest difference from archived parameter",discrepancy,flush=True)
