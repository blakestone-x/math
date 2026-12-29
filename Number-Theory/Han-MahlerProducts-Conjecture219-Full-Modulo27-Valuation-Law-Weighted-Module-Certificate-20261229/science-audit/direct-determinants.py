#!/usr/bin/env python3
"""Independent direct determinant valuation sample; needs numpy."""
import numpy as np
rho=[1,-1,0,0,1,3,2]; N=300; M=2*N
c=np.zeros(M,dtype=np.int64); c[0]=1
k=1
while k<M:
 d=np.zeros(M,dtype=np.int64)
 for i,a in enumerate(rho):
  if i*k<M:d[i*k:]+=a*c[:M-i*k]
 c=d%27;k*=3
f=np.r_[0,c]
def det(a):
 a=a.copy();n=len(a);v=1
 for j in range(n):
  z=a[j:,j];ii=np.where(z%3!=0)[0];p=1
  if len(ii)==0:
   ii=np.where(z%9!=0)[0];p=3
   if len(ii)==0:
    ii=np.where(z!=0)[0];p=9
    if len(ii)==0:return 0
  v=v*p%27
  if v==0:return 0
  if p>1:a[j:,j]//=p
  i=j+ii[0]
  if i!=j:a[[i,j]]=a[[j,i]];v=-v%27
  q=int(a[j,j]);v=v*q%27
  inv=pow(q,-1,27)
  if j+1<n:a[j+1:,j+1:]=(a[j+1:,j+1:]-((a[j+1:,j]*inv)%27)[:,None]*a[j,j+1:])%27
 return v
bad=[];vals={0:set(),1:set(),2:set()}
for n in range(2,N+1):
 a=f[np.arange(n)[:,None]+np.arange(n)[None,:]];d=det(a);w=2 if n%27==1 else 1 if n%27 in (10,19) else 0
 vv=3 if d==0 else 2 if d%9==0 else 1 if d%3==0 else 0
 vals[w].add(d)
 if w!=vv:bad.append((n,d,w,vv))
assert not bad
print('N',N,'bad',bad,'residue sets',vals)
