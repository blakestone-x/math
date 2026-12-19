"""Independent numerical challenge of fixed gates. No imports from certificate/replay."""
from itertools import product, combinations
from pathlib import Path
import json, sys
import numpy as np
from scipy.special import expit, roots_legendre
import mpmath as mp

data=json.loads(Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('inputs.json')).read_text())
pairs=np.array(list(combinations(range(4),2)))
i,j=pairs.T
D=np.eye(4)[i]-np.eye(4)[j]
isleak=np.array([False,True,False,True,True,False])
masks=np.array([m for m in product([0,1],repeat=6) if np.all(np.abs(D).T@np.array(m)<=1)])
assert len(masks)==10
mp.mp.dps=60
v0=mp.findroot(lambda v:mp.log(1+mp.exp(-v))-v/(1+mp.exp(v)),1)
P0=v0*mp.log(1+mp.exp(-v0))
Q0=2*P0-3*mp.polylog(2,-mp.exp(-v0))
print('direct',mp.nstr(P0,24),mp.nstr(Q0,24))

class Device:
 def __init__(self,row,n):
  self.row=row; self.v=row['v']
  self.rc=np.array(row['center']);self.h=np.array(row['radius'])
  self.X=np.array(row['Y'])
  cuts=np.unique(np.r_[np.arange(-12,12.01,.25),np.arange(-32,33,1.),np.arange(-120,121,4.)])
  z,w=roots_legendre(n)
  dx=np.diff(cuts)[:,None]/2
  self.x=(cuts[:-1,None]+dx*(1+z)).ravel()
  self.mid=np.repeat(cuts[:-1]+dx.ravel(),n)
  self.w=(dx*w).ravel()
  self.angles=[];self.count=3
  for key,group in zip(['s','w'],row['root_centers']):
   P,Z,g=row[key]
   if not P:continue
   # Recover roots as arbitrary-precision solutions rather than trusting the disks.
   def value(roots,x):return mp.fprod(x-mp.mpf(str(t)) for t in roots)
   found=[]
   for a,b in group:
    root=mp.findroot(lambda x:value(P,x)+1j*mp.mpf(str(g))*value(Z,x),mp.mpc(str(a),str(b)))
    assert abs(root-mp.mpc(str(a),str(b)))<mp.mpf('1e-9')
    found.append(complex(root))
   r=np.array(found)
   angle=np.arctan2(g*np.prod(self.x[:,None]-Z,axis=1),np.prod(self.x[:,None]-P,axis=1))
   self.angles.append((angle,r))
   self.count+=2*len(P)+1
  self.Y=np.zeros((6,4,2));self.Y[:,1:3,:]=self.X.reshape(6,2,2)
  self.Y[4:,0,:]=[[self.v,0],[2*self.v,1]]
 def law(self,d):
  pos=3
  phases=[]
  for nominal,r in self.angles:
   b=abs(r.imag)
   k=len(r)
   step=self.row['rho']*b*(-d[pos:pos+k]+1j*d[pos+k:pos+2*k])
   change=np.angle(1+step/(self.x[:,None]-r.real+1j*b))
   delta=self.row['phase']*d[pos+2*k]-change@np.sign(r.imag)
   phases.append(nominal+delta)
   pos+=2*k+1
  return phases
 def probabilities(self,angles):
  s=np.sin(angles[0])**2
  w=np.sin(angles[1])**2 if len(angles)>1 else 1
  return np.array([np.zeros_like(s),s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])
 def states(self,y,x):
  return expit(np.array([-self.v-.5*x,y[0]+y[1]*x,y[2]+y[3]*x,-self.v-x]))
 def flow(self,y,t,d,jac=False):
  f=self.states(y,self.x)
  temps=np.array([2.,-1/y[1],-1/y[3],1.])
  K=np.zeros(6);K[isleak]=.025*(1+d[:3])
  a=t*self.w
  mat=a*(f[i]-f[j])
  result=np.c_[D.T@mat.sum(axis=1),D.T@(mat@self.x+K*(D@temps))]
  assert np.max(abs(result.sum(axis=0)))<2e-13
  if not jac:return result
  J=np.empty((4,2,4))
  for k in (1,2):
   J0=a*D[:,k,None]*(f[k]*(1-f[k]))
   for m in (0,1):
    J1=J0*self.x**m
    J[:,0,2*k+m-2]=D.T@J1.sum(axis=1)
    J[:,1,2*k+m-2]=D.T@(J1@self.x+m*K*D[:,k]*temps[k]**2)
  return result,J
 def adjusted(self,d):
  t=self.probabilities(self.law(d))
  return np.einsum('kij,ij->k',self.Y,self.flow(self.rc,t,d))
 def solve(self,d,which,sign):
  phases=self.law(d)
  # Skew noise has zero mean and variance sigma^2 in each half-phase.
  eps=self.row['sigma']
  t=sum(weight*self.probabilities([a+eps*shift*(1 if k==0 else sign) for k,a in enumerate(phases)]) for shift,weight in [(7.,.02),(-1/7.,.98)])
  # Choose the best symmetric permutation independently on each cell, based on the row.
  f=self.states(self.rc,self.mid)
  p=D@self.Y[which]
  signed=sign*(p[:,0,None]+p[:,1,None]*self.mid)*(f[i]-f[j])
  mix=masks[np.argmax(masks@signed,axis=0)].T
  t=(1-self.row['extra'])*t+self.row['extra']*mix
  y=self.rc.copy()
  for _ in range(6):
   raw,J=self.flow(y,t,d,True)
   y-=np.linalg.solve(J[1:3].reshape(4,4),raw[1:3].ravel())
  raw=self.flow(y,t,d)
  assert np.max(abs(raw[1:3]))<5e-13
  power=self.v*raw[0,0]; heat=raw[0,1]+2*power+.0004
  net=.999*power-.0001
  rad=np.max(abs(y-self.rc)/self.h)
  assert net>self.row['net'] and heat<self.row['heat']
  assert net/heat>self.row['efficiency'] and net/float(P0)>1+self.row['gain']
  assert rad<.92
  worst=0; eigen=1e6
  for vertex in product((-1,1),repeat=4):
   _,J=self.flow(self.rc+self.h*np.array(vertex),t,d,True)
   A=J[1:3].reshape(4,4)
   eigen=min(eigen,np.linalg.eigvalsh((A+A.T)*.5)[0])
   worst=max(worst,np.max(abs(self.X[:4]@A-np.eye(4))@self.h/self.h))
  assert worst<.24 and eigen>.1
  return net,heat,rad,worst,eigen
 def stress(self):
  h=1e-4
  jac=np.array([(self.adjusted(d)-self.adjusted(-d))/(2*h) for d in h*np.eye(self.count)]).T
  return np.array([self.solve(sign*np.sign(grad),which,sign) for which,grad in enumerate(jac) for sign in (-1,1)])

for k,row in enumerate(data):
 lo=Device(row,14).stress()
 hi=Device(row,28).stress()
 delta=np.max(abs(hi-lo))
 print(k,'min net, max heat, max radius fraction, max contraction, min eigenvalue, grid difference',*np.r_[hi.min(axis=0)[0],hi.max(axis=0)[1:4],hi.min(axis=0)[4],delta],flush=True)
 assert delta<1e-8
