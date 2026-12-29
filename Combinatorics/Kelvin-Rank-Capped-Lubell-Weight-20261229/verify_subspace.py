from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
R=Random(292129)
def spanadd(mask,v):
 if (mask>>v)&1:return mask
 return mask|sum(1<<(x^v) for x in range(mask.bit_length()) if (mask>>x)&1)
def run(cols,d,s,h):
 n=len(cols);N=1<<n;V=1<<(d+s);W=(1<<(1<<d))-2
 spans=[1]*N
 for X in range(1,N):
  b=X&-X;i=b.bit_length()-1;spans[X]=spanadd(spans[X^b],cols[i])
 pos=[bool(z&W) for z in spans]
 P=[X for X in range(N) if pos[X] and all(not pos[X^(1<<i)] for i in range(n) if (X>>i)&1)]
 negmax=[X for X in range(N) if not pos[X] and all(pos[X|(1<<i)] for i in range(n) if not (X>>i)&1)]
 K=[X for X in range(N) if not pos[X] and (X.bit_count()==h or X.bit_count()<h and X in negmax)]
 fam=P+[X for X in K if not any(X&Y==X for Y in P)]
 assert all(X.bit_count()<=h for X in fam)
 assert all(not(X&Y==X or X&Y==Y) for i,X in enumerate(fam) for Y in fam[:i])
 assert all(any(X&Y==X or X&Y==Y for Y in fam) for X in range(N))
 for X in P:
  assert X.bit_count()<=s+1
  x=0
  for i in range(n):
   if X>>i&1:x^=cols[i]>>d
  assert x==0
 # direct enumerate retractions f(w,q)=w+map(q)
 count=[0]*N
 for A in product(range(1<<d),repeat=s):
  X=0
  for i,v in enumerate(cols):
   b=v>>d;x=v&((1<<d)-1)
   for k in range(s):
    if b>>k&1:x^=A[k]
   if not x:X|=1<<i
  count[X]+=1
 for X in negmax:
  j=X.bit_count()
  assert count[X]>=1<<(d*max(0,s-j))
 # direct containment h-set retraction count at least 1
 return P,K,fam,negmax,count
D=dict(exhaust=0,sample=0,sets=0,positive=0,negative=0,retractions=0,cap=0)
for d,s,n,h in [(1,1,4,2),(2,1,3,2),(1,2,4,3),(1,0,4,1),(2,0,3,2)]:
 v=1<<(d+s);freqP=[0]*(1<<n);freqK=freqP[:];freqN=freqP[:];sumL=F(0);tot=0
 for cols in product(range(v),repeat=n):
  P,K,Fam,N,C=run(cols,d,s,h)
  for X in P:freqP[X]+=1
  for X in K:freqK[X]+=1
  for X in N:freqN[X]+=1
  sumL+=sum(F(1,comb(n,X.bit_count())) for X in Fam)
  tot+=1;D['exhaust']+=1;D['sets']+=1<<n;D['positive']+=len(P);D['negative']+=len(N);D['retractions']+=1<<(d*s)
 p=F(1,1<<d);q=1-p
 bound=F(s+1,1<<s)*q+sum(p**max(0,j-s)*q**(n-j) for j in range(h))+p**max(0,h-s)
 assert sumL/tot<=bound
 for X in range(1<<n):
  j=X.bit_count()
  assert F(freqP[X],tot)<=q*F(1,1<<s)
  assert F(freqN[X],tot)<=p**max(0,j-s)*q**(n-j)
  if j==h:assert F(freqK[X],tot)<=p**max(0,h-s)
 D['cap']+=1
for _ in range(500):
 n=R.randint(3,7);h=R.randint(1,n);s=R.randrange(min(h,4));d=R.randint(1,3);cols=[R.randrange(1<<(d+s)) for i in range(n)]
 P,K,Fam,N,C=run(cols,d,s,h);D['sample']+=1;D['sets']+=1<<n;D['positive']+=len(P);D['negative']+=len(N);D['retractions']+=1<<(d*s)
print(D)
