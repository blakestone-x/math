#!/usr/bin/env python3
import math,itertools
from functools import reduce
from random import Random
class Field:
 def __init__(self,p,n,poly=None):
  self.p=p;self.n=n;self.q=p**n;self.poly=poly
 def add(self,a,b):
  if self.p==2:return a^b
  r=0;k=1
  for i in range(self.n):r+=((a+b)%self.p)*k;a//=self.p;b//=self.p;k*=self.p
  return r
 def neg(self,a):
  if self.p==2:return a
  r=0;k=1
  for i in range(self.n):r+=(-a%self.p)*k;a//=self.p;k*=self.p
  return r
 def mul(self,a,b):
  p=self.p;n=self.n
  if n==1:return a*b%p
  if p==2:
   r=0
   while b:
    if b&1:r^=a
    b>>=1;a<<=1
    if a&self.q:a^=self.poly
   return r
  r=0
  while b:
   c=b%p;b//=p
   for _ in range(c):r=self.add(r,a)
   a*=p;high=a//self.q;a%=self.q
   if high:
    for _ in range(high):a=self.add(a,self.neg(self.poly%self.q))
  return r
 def pow(self,a,e):
  r=1
  while e:
   if e&1:r=self.mul(r,a)
   e>>=1;a=self.mul(a,a)
  return r
 def inv(self,a):
  assert a
  return self.pow(a,self.q-2)
def poly(a,p):
 if not a:return []
 r=[]
 while a:r.append(a%p);a//=p
 return r
def rem(a,b,p):
 a=list(a)
 while a and len(a)>=len(b):
  c=a[-1]*pow(b[-1],-1,p)%p;s=len(a)-len(b)
  for i,x in enumerate(b):a[i+s]=(a[i+s]-c*x)%p
  while a and a[-1]==0:a.pop()
 return a
def gcd(a,b,p):
 while b:a,b=b,rem(a,b,p)
 return a
def irr(p,n,f):
 F=Field(p,n,f);x=p;a=x
 # all degrees up to floor(n/2), then x^(p^n)=x
 for i in range(1,n+1):
  a=F.pow(a,p)
  if i<=n//2 and len(gcd(poly(F.add(a,F.neg(x)),p),poly(f,p),p))>1:return False
 return a==x
def firstirr(p,n):
 for c in range(1,p**n):
  if c%p and irr(p,n,p**n+c):return p**n+c
 raise AssertionError
def I(d):return tuple(int(i==j) for i in range(d) for j in range(d))
def matmul(A,B,F,d):
 return tuple(reduce(F.add,(F.mul(A[d*i+k],B[d*k+j]) for k in range(d)),0) for i in range(d) for j in range(d))
def matpow(A,n,F,d):
 r=I(d)
 for _ in range(n):r=matmul(r,A,F,d)
 return r
def diagpow(A,exps,t,F,d):
 return tuple(F.mul(A[d*i+j],F.pow(t,(exps[i]-exps[j])%(F.q-1))) for i in range(d) for j in range(d))
def norm(A,F,projective):
 if not projective:return A
 i=F.inv(next(a for a in A if a));return tuple(F.mul(a,i) for a in A)
def witness(A,B,r,F,d,proj):
 Ap=[matpow(A,j,F,d) for j in range(r)];Bp=[matpow(B,j,F,d) for j in range(r)]
 if norm(matpow(A,r,F,d),F,proj)!=I(d) or norm(matpow(B,r,F,d),F,proj)!=I(d):return False
 reps=[I(d)]+[matmul(Bp[e],Ap[t],F,d) for e,t in itertools.product([1,r-1],repeat=2)]
 return len({norm(matmul(matmul(a,w,F,d),b,F,d),F,proj) for w in reps for a in Ap for b in Bp})==5*r*r
def psl2_base(F):
 return (0,F.neg(1),1,F.neg(1))
def psl2_conj(F,A):
 q=F.q
 for a,b,c,d in itertools.product(range(q),repeat=4):
  if F.add(F.mul(a,d),F.neg(F.mul(b,c)))!=1:continue
  G=(a,b,c,d);Gi=(d,F.neg(b),F.neg(c),a);B=matmul(matmul(G,A,F,2),Gi,F,2)
  if witness(A,B,3,F,2,True):return B
def det(M,F,d):
 out=0
 for sig in itertools.permutations(range(d)):
  a=1
  for i in range(d):a=F.mul(a,M[d*i+sig[i]])
  if sum(sig[i]>sig[j] for i in range(d) for j in range(i+1,d))%2:a=F.neg(a)
  out=F.add(out,a)
 return out
def verify():
 # Fixed integral pair valid in every characteristic >=5.
 A=(0,-1,1,-1);B=(-1,-1,1,0);E=I(2)
 def imul(X,Y):return tuple(sum(X[2*i+k]*Y[2*k+j] for k in range(2)) for i in range(2) for j in range(2))
 assert imul(imul(A,A),A)==imul(imul(B,B),B)==E
 assert A[0]*A[3]-A[1]*A[2]==B[0]*B[3]-B[1]*B[2]==1
 Ap=[E,A,imul(A,A)];Bp=[E,B,imul(B,B)]
 reps=[E]+[imul(Bp[i],Ap[j]) for i,j in itertools.product([1,2],repeat=2)]
 W=[imul(imul(a,r),b)for r in reps for a in Ap for b in Bp]
 gs={math.gcd(*(X[i]*Y[j]-X[j]*Y[i] for i,j in itertools.combinations(range(4),2))) for X,Y in itertools.combinations(W,2)}
 assert len(W)==45 and gs=={1,2,3,4,6,8}
 print("PSL2 all characteristic >=5: pair gcd set",sorted(gs))
 # p,n,monic irreducible polynomial base-p code, diagonal-conjugating t or fixed B
 P=[(2,2,7,None,(3,1,0,2)),(2,3,11,2,None),(2,4,19,2,None),(2,5,37,2,None),(2,6,67,2,None),(2,7,131,2,None),(2,8,283,2,None),
    (3,2,10,None,(5,2,6,6)),(3,3,34,3,None),(3,4,86,3,None),(3,5,250,3,None),(3,6,734,3,None),(3,7,2198,3,None),(3,8,6572,3,None)]
 for p,n,f,t,B in P:
  assert irr(p,n,f)
  F=Field(p,n,f); A=psl2_base(F)
  if t is not None:B=diagpow(A,[1,-1],t,F,2)
  assert det(A,F,2)==det(B,F,2)==1 and witness(A,B,3,F,2,True)
  print("PSL2",p,n,"45 distinct")
 A=(1,1,0,1,1,0,1,0,0,1,0,0,1,0,0,0);F2=Field(2,1)
 assert matpow(A,5,F2,4)==I(4) and all(matpow(A,j,F2,4)[3]==matpow(A,j,F2,4)[12]==1 for j in range(1,5))
 U=(1,0,0,0,0,1,0,0,1,0,1,0,1,1,0,1)
 T=tuple(int(i+j==3) for i in range(4)for j in range(4))
 assert matmul(T,U,F2,4)==A
 Z=[(3,11),(5,37),(7,131),(9,515),(11,2053),(13,8219),(15,32771),(17,131081),(19,524327),(21,2097157),(23,8388641),(25,33554441)]
 for n,f in Z:
  assert irr(2,n,f)
  F=Field(2,n,f);theta=2**((n+1)//2)
  B=diagpow(A,[theta+1,1,-1,-theta-1],2,F,4)
  assert det(A,F,4)==det(B,F,4)==1 and witness(A,B,5,F,4,False)
  print("Suzuki",n,"125 distinct")
 assert 2**27-1>2960*(2**14+1)
 F=Field(3,1);A=(1,1,0,0,1,1,0,0,1);B=(2,1,2,2,2,0,2,2,2)
 assert det(A,F,3)==det(B,F,3)==1 and witness(A,B,3,F,3,True)
 print("PSL3(3): 45 distinct")
 print("ALL EXACT CERTIFICATES PASS")
if __name__=="__main__":verify()

