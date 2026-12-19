"""Optional numerical search for new candidates, requiring NumPy 2 and SciPy.

Use an empty output directory, then copy the two certificates and the interval
helper there to check the newly generated data. No optimization convergence
or floating point diagnostic is used for the published proof.
"""
from pathlib import Path
import sys
import json

import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize, root, brentq
from scipy.special import expit

Q = 1.520925068455434

def contact(h,u,m):
 # Optimal z in [h,u/m], solve delta z.
 raw=u/m-h
 lo=np.minimum(raw,0); hi=np.maximum(raw,0)
 d=raw/2
 f=expit(-h); g=expit(h)
 for k in range(9):
  a=g*np.exp(d); b=f*np.exp(-d)
  y=d+a-b+f-g-raw
  low=y<0
  lo=np.where(low,d,lo);hi=np.where(low,hi,d)
  new=d-y/(1+a+b)
  d=np.where((new<lo)|(new>hi),(lo+hi)/2,new)
 z=h+d
 delta=np.where(h>0,f-expit(-z),expit(z)-g)
 D=(u-m*z)*delta
 return D,z,delta

def state(x,v,pars,aux=False):
 l,m,s,r=pars
 h=(x+v)/2; p=v-l*(x+v)
 a=contact(h,p-s*x-r,m)
 b=contact(x,-s*x-r,m)
 direct=expit(-h)-expit(-x)
 g=p*direct
 T=a[0]+b[0]
 if aux:return a,b,g
 mask=(T>g)
 G=np.where(mask,T,g)
 M,N=a[2],b[2]
 grad=np.array([-(x+v)*np.where(mask,M,direct),-np.where(mask,a[1]*M+b[1]*N,0),-x*np.where(mask,M+N,0),-np.where(mask,M+N,0)])
 return G,grad
def fit(v,x0=None):
 x=np.linspace(-32,48,801)
 def f(w):
  G,g=state(x,v,w)
  return np.trapezoid(G,x)+w[0]*Q,np.trapezoid(g,x,axis=1)+np.array([Q,0,0,0])
 z=minimize(f,[.1,1,-.7,.3] if x0 is None else x0,jac=True,method='L-BFGS-B',bounds=[(0,.3),(.06,1.9),(-1.2,-.05),(-2,2)],options={'ftol':1e-13,'gtol':1e-7,'maxiter':100})
 return z.x,z.fun
nodes,weights=np.polynomial.legendre.leggauss(20)
def true(v,sig,s=0):
 # roots on [v, v+2] and [v+2, v+60]
 def R(x):
  a,b,g=state(np.array([x]),v,sig,True)
  return (a[0]+b[0]-g)[0]
 return brentq(R,v,v+2),brentq(R,v+2,v+60)
def mesh(a,b,length=1,lower=-38,upper=38):
 low=np.linspace(lower,a,int(np.ceil((a-lower)/length))+1)
 high=np.linspace(b,upper,int(np.ceil((upper-b)/length))+1)
 l=np.r_[low[:-1],high[:-1]]; r=np.r_[low[1:],high[1:]]
 return l,r
def target(v,sig,plan,pr=False,ret=False):
 l,r=plan
 # Two slightly unsaturated H contacts at separated x centers
 i=np.argmin(abs((l+r)/2+4));j=np.argmin(abs((l+r)/2-1))
 mask=np.ones(len(l));mask[[i,j]]=1-1e-6
 x=(l+r)[:,None]/2+(r-l)[:,None]*nodes[None,:]/2
 w=(r-l)[:,None]*weights[None,:]/2
 zl=state(l,v,sig,True)[:2]
 zr=state(r,v,sig,True)[:2]
 z=[(a[1][:,None]*(1-nodes[None,:])+b[1][:,None]*(1+nodes[None,:]))/2 for a,b in zip(zl,zr)]
 def diff(y,z):return np.where(y>0,expit(-y)-expit(-z),expit(z)-expit(y))
 h=(x+v)/2
 H=w*mask[:,None]*diff(h,z[0]); C=w*diff(x,z[1])
 N=(H+C).sum();W=(x*(H+C)).sum()
 R=-(z[0]*H+z[1]*C).sum()
 k=np.argmax(l[1:]-r[:-1]);a,b=r[k],l[k+1]
 dh=lambda x:diff((x+v)/2,x)
 J0=quad(dh,a,b,epsabs=1e-14)[0]
 Q0=quad(lambda x:(x+v)*dh(x),a,b,epsabs=1e-14)[0]
 Q=Q0+((v+x)*H).sum();P=v*(H.sum()+J0)
 if pr:print('power',P,'gain',100*(P/.31634671137-1),'heat',Q,'R',R,'NW',N,W,'weights',i,j,'n',len(l)*2)
 if ret:
  return dict(v=v,control=[int(i),int(j)],bands=[[round(e,11) for e in [l[k],r[k],zl[0][1][k],zr[0][1][k],zl[1][1][k],zr[1][1][k]]] for k in range(len(l))])
 return [N,W,R-1e-7,Q-1.5209249]
def solve(v=2.14,length=.5,lower=-38,upper=38,pr=True):
 sig=fit(v)[0];a,b=true(v,sig)
 for _ in range(4):
  plan=mesh(a,b,length,lower,upper)
  sol=root(lambda t:target(v,t,plan),sig,tol=1e-12)
  sig=sol.x
  a,b=true(v,sig)
 if pr:print(v,sig,a,b,sol.success)
 return target(v,sig,plan,pr,True)
def params():
 nodes=[100*k for k in range(16)]+[1550,1600,1650,1700,1750,1800,1850,1900,1930,1960,1980]+list(range(2000,2321,20))+[2350,2380,2410,2450,2500,2550,2600,2700,2800,2900,3000]+list(range(3100,6001,100))
 start=[.015,.12,-.08,.07]
 for lo,hi in zip(nodes,nodes[1:]):
  v=(lo+hi)/2000
  w,obj=fit(v,start)
  # Force a minimum slope in C if v is tiny.
  if v<.10:w=np.array([.015,.1,-.07,.066])
  start=w
  yield lo,hi,[round(x*10**6) for x in w]

def prices(out):
 seed=[]
 for t in np.linspace(2.06,2.24,7):
  sig=fit(t)[0]
  for i in range(4):
   a,b=true(t,sig)
   plan=mesh(a,b,.2)
   sol=root(lambda w:target(t,w,plan),sig,tol=1e-12)
   sig=sol.x
  seed.append((t,sig))
 coef=np.polynomial.Polynomial
 fits=[coef.fit([t for t,_ in seed],[z[i] for _,z in seed],4) for i in range(4)]
 for lo,hi,pars in params():
  n=100 if 1900<=lo<2410 else 40 if 1650<=lo<2900 else 25
  if lo==2060:
   for x,y,t,g in [(2060,2090,10,160),(2090,2115,5,320),(2115,2165,2,500),(2165,2190,5,320),(2190,2240,10,160)]:
    for k in range(x,y,t):
     print(k,k+t,g,*(round(1e6*f((k+t/2)/1000)) for f in fits),file=out)
  if lo<2060 or lo>=2240:print(lo,hi,n,*pars,file=out)

if __name__=='__main__':
 if len(sys.argv)!=2:
  raise SystemExit("usage: python3 search.py EMPTY_OUTPUT_DIRECTORY")
 out=Path(sys.argv[1])
 out.mkdir(parents=True,exist_ok=True)
 if any(out.iterdir()):
  raise SystemExit("Please select a new or empty directory.")
 for z in [4,3,2,1,.5,.25]:
  design=solve(length=z)
  if z==.5:
   (out/'contacts.json').write_text(json.dumps(design))
 with (out/'prices.txt').open('w') as file:
  prices(file)
