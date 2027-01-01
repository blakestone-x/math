import itertools
import numpy as np
from fractions import Fraction as F

def Aexact(t):
 n=len(t);p=np.prod(t);A=np.empty((n,n),dtype=object)
 for i in range(n):
  for j in range(n):
   a=F(1);b=F(1)
   for k in range((j-i)%n):a*=t[(i+k)%n]
   for k in range(n-(j-i)%n):b*=t[(j+k)%n]
   A[i,j]=a+b
 Q=np.full((n,n),F(0),dtype=object)
 for i in range(n):
  v=np.full(n,F(0),dtype=object);v[(i+1)%n]+=1;v[i]-=t[i]
  Q+=np.outer(v,v)/(1-t[i]*t[i])
 assert np.array_equal(A@Q,np.eye(n,dtype=int)*(1-p))
 return A,Q,p

def direct(d,t):
 n=len(t);A,Q,p=Aexact(t);A=np.array(A,dtype=float);p=float(p)
 E=((1+(d*d+1)*p)-A)/(d*d); G=A-2*p
 k=d*d;z=np.exp(2j*np.pi/d);out=np.zeros((k,n,n),complex)
 # Weyl W(a,b)=X^a Z^b, W(a,b)W(c,e)=z^(bc)W(a+c,b+e)
 for words in itertools.product(range(k),repeat=n):
  prob=1.;a=b=0
  for w,r in zip(words,t):prob*=float((1-r)/k+r*(w==0));a=(a+w//d)%d;b=(b+w%d)%d
  if prob==0:continue
  v=[]
  for i in range(n):
   x=y=phase=0
   for l in range(n):
    w=words[(i+l)%n];phase+=y*(w//d);x=(x+w//d)%d;y=(y+w%d)%d
   assert (x,y)==(a,b);v.append(z**(phase%d))
  out[a*d+b]+=prob*np.outer(v,np.conj(v))
 expected=np.broadcast_to(G/k,out.shape).copy();expected[0]+=E
 err=np.max(np.abs(expected-out));assert err<1e-12
 return err

maxerr=0
for d,t in [(2,[F(0),F(0)]),(2,[F(-1,3),F(-1,3)]),(2,[F(-1,4),F(1,3),F(1,2)]),(2,[F(1,3),F(0),F(-1,3),F(2,5)]),(3,[F(-1,8),F(1,4),F(1,5)]),(3,[F(-1,8)]*3),(4,[F(-1,15),F(1,5)])]:
 maxerr=max(maxerr,direct(d,t))
print('7 exact cyclic precision identities; max direct Weyl flag-matrix error:',maxerr)
for d in range(2,15):
 a=F(1,d+1);b=F(-1,d*d-1)
 for signed in [False,True]:
  lo=b if signed else F(0);mins=[]
  for n in range(2,d+3):
   for j in range(n+1):
    t=[lo]*j+[a]*(n-j);p=np.prod(t);s=sum((1-r)/(1+r) for r in t)
    if (1+(d+1)**2*p)*s>(d+1)*(1-p):mins.append(n)
  assert min(mins)==(2 if signed and d==2 else d+1 if signed else d+2)
print('Exact rational EB threshold vertices passed for dimensions 2 through 14, both intervals.')
