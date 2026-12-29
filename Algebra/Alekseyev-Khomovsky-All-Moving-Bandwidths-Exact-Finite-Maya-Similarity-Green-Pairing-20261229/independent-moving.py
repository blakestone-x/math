import numpy as np
from itertools import combinations
from math import comb
import random
def main(m,p,P,seed):
 rng=random.Random(seed);d=m+p;n=3*d+5;N=n+2*d+10
 T=np.zeros((N+1,N+1),dtype=np.int64)
 for r in range(1,N+1):
  for s in range(max(1,r-m),min(N,r+p)+1):T[r,s]=rng.randrange(1 if s-r in (-m,p) else 0,P)
 def det(A):
  A=np.array(A,dtype=np.int64).copy()%P; z=1
  for i in range(len(A)):
   q=next((k for k in range(i,len(A)) if A[k,i]),None)
   if q is None:return 0
   if q!=i:A[[q,i]]=A[[i,q]];z=-z
   a=int(A[i,i]);z=z*a%P
   A[i,i:]=A[i,i:]*pow(a,-1,P)%P
   for j in range(i+1,len(A)):
    A[j,i:]=(A[j,i:]-A[j,i]*A[i,i:])%P
  return z%P
 def inv(A):
  A=np.array(A,dtype=np.int64);D=len(A);A=np.concatenate((A.copy()%P,np.eye(D,dtype=np.int64)),axis=1)
  for i in range(D):
   q=next((k for k in range(i,D) if A[k,i]),None);assert q is not None
   if q!=i:A[[q,i]]=A[[i,q]]
   A[i]=A[i]*pow(int(A[i,i]),-1,P)%P
   for j in range(D):
    if j!=i:A[j]=(A[j]-A[j,i]*A[i])%P
  return A[:,D:]
 q=lambda r:int(T[r,r+p])
 def F(a):
  M=np.zeros((d,d),dtype=np.int64)
  M[1:,:-1]=np.eye(d-1,dtype=np.int64)
  M[:,-1]=-T[a+m+1,a+1:a+d+1]*pow(q(a+m+1),-1,P)%P
  return M
 def C(k):
  M=np.zeros((d,d),dtype=np.int64);M[1:,:-1]=np.eye(d-1,dtype=np.int64)
  for j,r in enumerate(range(k+m,k-p,-1)):M[j,-1]=-T[r,k]*pow(q(r),-1,P)%P
  return M
 def H(a):
  return np.array([T[r,a+1:a+d+1]*pow(q(r),-1,P)%P for r in range(a+m,a-p,-1)])
 # Build true finite triangular inverse independently via elimination.
 V=np.eye(N+1,dtype=np.int64)
 for b in range(p+1,N+1):V[1:b+1,b]=T[b-p,1:b+1]*pow(q(b-p),-1,P)%P
 L=inv(V)
 Is=list(combinations(range(d),p));sig=[]
 for j in range(min(m,p)+1):
  for A in combinations(range(1,m+1),j):
   for B in combinations(range(1,p+1),j):sig.append((A,B))
 D=len(Is); assert len(sig)==D
 def cov(a):
  def col(r):
   if r>0:return np.eye(d,dtype=np.int64)[:,r-1]
   # compute backward steps by acting on e_1 in the *reverse* order
   v=np.eye(d,dtype=np.int64)[:,0]
   for t in range(a+r-1,a):pass # use actual product below
   Pm=np.eye(d,dtype=np.int64)
   for t in range(a+r-1,a):Pm=Pm@F(t)%P
   return inv(Pm)[:,0]
  K=np.zeros((D,D),dtype=np.int64);S=np.ones(D,dtype=np.int64)
  Rs=[];Cs=[];M=[]
  Pn=1
  for t in range(1,a+1):Pn=Pn*q(t)%P
  for si,(A,B) in enumerate(sig):
   j=len(A);ell=j+1;Ah=[m+1 if b==1 and 1 in B else b for b in A]
   x=sorted(ell-b for b in B);y=sorted(ell-b for b in Ah);gamma=y+list(range(j+1,j+p+1))
   R=[t for t in range(1,a+j+1) if t not in [a+b for b in x]]
   Cc=[t for t in range(1,a+j+1) if t not in [a+b for b in y]]
   assert len(R)==len(Cc)==a
   Rs.append(tuple(R));Cs.append(tuple(Cc));M.append(det(T[np.ix_(R,Cc)]))
   Bmat=L[np.ix_([a+p+b for b in x],[a+g for g in gamma])]
   Cmat=np.array([col(g) for g in gamma]).T
   for ii,I in enumerate(Is):K[ii,si]=det(np.vstack([Cmat[list(I),:],Bmat]))
   S[si]=(-1)**(sum(x)+sum(y))
   for t in range(a+1,a+j+1):S[si]=S[si]*q(t)%P
   for t in x:S[si]=S[si]*pow(q(a+t),-1,P)%P
  U=np.array([det(L[np.ix_(range(1,p+1),[a+1+i for i in I])]) for I in Is])
  assert np.array_equal(np.array(M)%P,((-1)**(a*p)*Pn*S*(K.T@U))%P),('physical',m,p,P,a)
  rhs=1
  for A,B in sig:
   # determinant formula grouped by B, so iterate B once later
   pass
  for j in range(1,min(m,p)+1):
   for B in combinations(range(1,p+1),j):
    h=m-j+(1 in B)
    for t in range(a-h,a):rhs=rhs*pow(det(F(t)),-comb(m-1,j-1),P)%P
  dk=det(K);assert dk in (rhs,(-rhs)%P) and dk!=0,('det K',m,p,P,a,dk,rhs)
  def comp(A):
   return np.array([[det(A[np.ix_(I,J)]) for J in Is] for I in Is],dtype=np.int64)
  A=comp(H(a))@inv(K.T)%P@np.diag([pow(int(v),-1,P) for v in S])%P
  return A,Rs,Cs,comp
 A,RR,CC,comp=cov(n);Ap,RRp,CCp,_=cov(n+1)
 assert np.array_equal(H(n+1)@F(n).T%P,C(n+1)@H(n)%P),('Green',m,p,P)
 # Laplace along max retained original index, tie row.
 dic={(r,c):i for i,(r,c) in enumerate(zip(RR,CC))}
 Q=np.zeros((D,D),dtype=np.int64)
 for idx,(r,c) in enumerate(zip(RRp,CCp)):
  if r[-1]>=c[-1]:
   for j,s in enumerate(c):
    t=int(T[r[-1],s])
    if t: Q[idx,dic[r[:-1],c[:j]+c[j+1:]]]=((-1)**(n+j)*t)%P
  else:
   for i,s in enumerate(r):
    t=int(T[s,c[-1]])
    if t: Q[idx,dic[r[:i]+r[i+1:],c[:-1]]]=((-1)**(i+n)*t)%P
 assert np.array_equal(Ap@Q%P,((-1)**p*q(n+1)*comp(C(n+1))@A)%P),('full',m,p,P)
 print('PASS',m,p,P,seed,'D',D,flush=True)
if __name__=='__main__':
 for m,p in [(1,1),(1,2),(2,1),(2,2),(2,3),(3,2),(3,3),(1,4),(2,4),(3,4),(1,5),(2,5)]:
  for P in [2,101]:
   main(m,p,P,13738+m*100+p)
