from itertools import combinations
import numpy as np
from math import comb
cases=[(n,p) for n in range(3,7) for p in (2,3,5,7,11)]+[(7,3)]
for n,p in cases:
 k=n-1; s=(-1)**k; m=2*n-1
 B=[sum(1<<u for u in S) for S in combinations(range(m),k)]
 b=np.array(B,np.int64); N=len(B)
 A=(b[:,None]&b[None,:]==0).astype(np.int16)
 A=(-s*A)%p; A[np.arange(N),np.arange(N)]=(A[np.arange(N),np.arange(N)]+1)%p
 C=np.column_stack([A,np.ones(N,np.int16)]); rank=0
 for j in range(N):
  piv=np.flatnonzero(C[rank:,j])
  if not len(piv):continue
  i=rank+int(piv[0]); C[[i,rank]]=C[[rank,i]]; C[rank,j:]=(C[rank,j:]*pow(int(C[rank,j]),-1,p))%p
  ix=np.flatnonzero(C[rank+1:,j])+rank+1
  C[ix,j:]=(C[ix,j:]-C[ix,j:j+1]*C[rank,j:])%p
  rank+=1
  if rank==N:break
 consistency=not np.any(C[rank:,-1])
 pred=not(n%2 and p%2 and (n-1)%p==0)
 assert consistency==pred,(n,p,rank,consistency,pred)
 print(n,p,N,rank,consistency,flush=True)
print('PASS',len(cases))
