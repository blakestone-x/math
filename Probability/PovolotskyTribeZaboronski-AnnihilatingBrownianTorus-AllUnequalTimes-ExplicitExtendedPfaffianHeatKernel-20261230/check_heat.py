"""Check homogeneous heat/difference contraction formula vs Fock."""
import numpy as np
from scipy.linalg import expm
from check_ring import fock,quad,prod
rng=np.random.default_rng(261229569)
maxerr=0;cases=0
for n in range(3,8):
  c,h,num=fock(n); a=[x+y for x,y in zip(c,h)]; d=1<<n
  for sig in (1,-1):
    tau=-sig; L=np.array([int((-1)**s.bit_count()==sig) for s in range(d)])
    R=prod(n,rng.uniform(size=n))*L;w=R.sum()
    r=l=np.full(n,0.5)
    Q=quad(n,r,l,sig,c,h,num)
    H=-np.eye(n)
    for i in range(n):
      H[i,(i-1)%n]+=0.5*(tau if i==0 else 1)
      H[i,(i+1)%n]+=0.5*(tau if i==n-1 else 1)
    # time units arbitrary
    t=0.63;s=0.21
    P=expm((t-s)*H)
    U=expm(s*Q);V=expm(t*Q); Y=U@R
    A=np.array([[L@(a[i]@a[j])@Y/w for j in range(n)]for i in range(n)])
    X=P@A
    S=np.roll(np.eye(n),1,axis=1);S[-1,0]=tau # row i takes j=i+1; check np.roll eye
    delta=S.T  # X_ij right delta i=j+1 with twist
    # right difference: column j uses j+1: X@S^T 
    right=0.5*(X-X@S.T)+P@delta
    left=0.5*(X-S@X)
    both=0.5*(right-S@right)
    for f,g,pred in [(a,a,X),(a,c,right),(c,a,left),(c,c,both)]:
      actual=np.array([[L@(np.linalg.solve(V,f[i]@V)@np.linalg.solve(U,g[j]@U))@R/w for j in range(n)]for i in range(n)])
      err=np.max(np.abs(pred-actual));maxerr=max(maxerr,err);cases+=n*n
      assert err<1e-8,(n,sig,err)
print(cases,maxerr)
