"""Check every shipped rational moment with independent real-node quadrature."""
import sys
from pathlib import Path
import numpy as np
from scipy.special import roots_legendre, expit
import check
from integrate import quad,ALL
N,W=roots_legendre(48)
for idx in range(6):
 row=check.load(idx)
 cells=check.zeros(row,check.coeff(row))
 panel=[0]
 n=0; peak=0; worst=0
 for L,R,M in quad(cells,row,panel):
  w=W*float(R-L)/2
  x=N*float(R-L)/2+float((L+R)/2)
  z=np.array([float(a)+float(b)*x for a,b in row['states']])
  fs=expit(-z);fc=expit(z)
  g=fs*fc
  angles=[]
  for key in ('s','w'):
   p,t,k=row[key]
   if len(p):
    A=float(k)*np.prod([x-float(r) for r in t],axis=0)
    B=np.prod([x-float(r) for r in p],axis=0)
    angles.append(np.arctan2(A,B))
   else: angles.append(np.full(x.shape,np.pi/2))
  s,t=[np.sin(a)**2 for a in angles]
  ds,dt=[np.sin(2*a) for a in angles]
  if not row['w'][0]:dt=np.zeros_like(x)
  one=np.ones_like(x)
  U=np.array([s,1-s,1-s,s,s*(1-s)])
  V=np.array([one,one,t,t,1-t])
  dT=np.array([[ds,-ds,-ds*t,ds*t,(1-2*s)*ds*(1-t)],
               [0*ds,0*ds,(1-s)*dt,s*dt,-s*(1-s)*dt]])
  for (name,node,e),moments in M.items():
   i,j=ALL[e]
   if node==-1:
    weight=np.where(z[i]+z[j]<0,fc[j]-fc[i],fs[i]-fs[j])
   else:weight=g[node]
   if name=='one':tval=one
   elif name=='u':tval=U[e]
   elif name=='v':tval=V[e]
   elif name=='t':tval=U[e]*V[e]
   else:
    branch,k=name
    group=row['root_centers'][branch]
    if k==2*len(group):sensitivity=one
    else:
     a,b=group[k//2]
     y=(x-float(a))/float(abs(b))
     sensitivity=(y if k%2 else one)/(1+y*y)
    tval=dT[branch,e]*sensitivity
   for m,exact in enumerate(moments):
    val=((w*weight*tval)*x**m).sum()
    err=abs(val-float(exact)); rel=err/(1e-9*float(R-L)+1e-21)
    peak=max(peak,err); worst=max(worst,rel)
    n+=1
    assert rel<.001,(idx,L,R,name,node,e,m,err,rel)
 print(idx,n,'moments',panel[0],'panels','worst discrepancy',peak,'fraction of allowance',worst,flush=True)
