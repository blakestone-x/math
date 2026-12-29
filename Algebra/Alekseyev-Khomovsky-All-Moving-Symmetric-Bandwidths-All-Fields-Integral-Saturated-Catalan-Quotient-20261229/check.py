from itertools import combinations
from math import comb
import numpy as np
import sympy as S
from sympy.polys.matrices import DomainMatrix
from sympy.polys.matrices.normalforms import smith_normal_decomp
from random import Random

def rank_mod(A,p):
 A=A.copy()%p;r=0
 for j in range(A.shape[1]):
  z=next((k for k in range(r,len(A)) if A[k,j]),None)
  if z is None:continue
  A[[r,z]]=A[[z,r]];A[r]=A[r]*pow(int(A[r,j]),-1,p)%p
  for k in range(r+1,len(A)):
   if A[k,j]:A[k]=(A[k]-A[k,j]*A[r])%p
  r+=1
  if r==len(A):break
 return r

def arr(M):return np.array(M.tolist(),dtype=np.int64)

def wedge_insert(a,items):
 if len(set(items))!=len(items):return
 j=sum(items[l]>items[k] for l in range(len(items)) for k in range(l+1,len(items)))
 return tuple(sorted(items)),(-1)**j*a

def test(m):
 d=2*m;I=list(combinations(range(d),m));D=len(I); idx={a:j for j,a in enumerate(I)};r=comb(d,m-2) if m>=2 else 0
 if r:
  L=np.zeros((D,r),dtype=np.int64)
  for j,J in enumerate(combinations(range(d),m-2)):
   for k in range(m):
    w=wedge_insert(1,(k,k+m)+J)
    if w:L[idx[w[0]],j]+=w[1]
  M=DomainMatrix.from_Matrix(S.Matrix(L.tolist())).convert_to(S.ZZ)
  Dm,Um,Vm=smith_normal_decomp(M)
  U=Um.to_Matrix(); Ui=U.inv();u=arr(U);ui=arr(Ui); assert np.array_equal(u@L@arr(Vm.to_Matrix()),arr(Dm.to_Matrix()))
 else:L=np.zeros((D,0),dtype=np.int64);u=ui=np.eye(D,dtype=np.int64)
 P=u[r:];C=ui[:,:r];Jj=ui[:,r:]; assert np.array_equal(P@Jj,np.eye(D-r,dtype=np.int64)); assert np.all(P@C==0)
 # Principal coordinate functional annihilates the saturated subspace as an integer identity.
 assert np.all(C[idx[tuple(range(m))]]==0)
 rng=Random(1338+m)
 for p in [2,3,5,101]:
  assert rank_mod(C,p)==r; assert rank_mod(P,p)==D-r
  directions=[np.eye(d,dtype=np.int64)[i] for i in range(d)]
  directions += [np.array([rng.randrange(p) for _ in range(d)],dtype=np.int64) for k in range(12)]
  for a in directions:
   t=rng.randrange(1,p);f=np.concatenate((-a[m:],a[:m])) # B(a,v)=sum a_x v_y - a_y v_x
   W=np.eye(D,dtype=np.int64)
   for j,J in enumerate(I):
    for k,i in enumerate(J):
     for h in range(d):
      if not a[h] or not f[i]:continue
      q=wedge_insert(t*f[i]*a[h],J[:k]+(h,)+J[k+1:])
      if q:W[idx[q[0]],j]+=q[1]
   W%=p
   assert np.all(P@W@C%p==0)
   H=P@W@Jj%p; assert rank_mod(H,p)==D-r
   assert np.all((P@W-H@P)%p==0)
  print('PASS width',m,'field',p,'raw-rank',rank_mod(L,p),'saturated-rank',r,'quotient',D-r,flush=True)
for m in range(1,5):test(m)
