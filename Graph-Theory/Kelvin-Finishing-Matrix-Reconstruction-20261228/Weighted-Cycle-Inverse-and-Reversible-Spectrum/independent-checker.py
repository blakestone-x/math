from fractions import Fraction as F
from itertools import product
from math import prod

def forward(p):
 n=len(p);P=[[F(0) for j in range(n)] for i in range(n)]
 for y in range(n):
  row=[(y+i)%n for i in range(1,n)]
  r=[(1-p[i])/p[i] for i in row]
  A=1/sum(prod(r[:k],start=F(1)) for k in range(n-1))
  B=1/sum(prod([1/x for x in r[::-1]][:k],start=F(1)) for k in range(n-1))
  increments=[prod(r[1:k],start=F(1)) for k in range(1,n-1)]
  for i,x in enumerate(row):
   h=sum(increments[:i])/sum(increments)
   P[x][y]=A+(B-A)*h
 return P

def recover(P):
 n=len(P)
 for y in range(n):
  seq=sorted((i for i in range(n) if i!=y),key=lambda i:P[i][y])
  a,*rest=seq;b=seq[-1];A=P[a][y];B=P[b][y]
  if A==B: continue
  p={}
  for j in range(1,n-2):
   x=seq[j];p[x]=(P[x][y]-P[seq[j-1]][y])/(P[seq[j+1]][y]-P[seq[j-1]][y])
  p[a]=A/(A+(1-A)*(P[seq[1]][y]-A)/(B-A))
  p[b]=1-B/(B+(1-B)*(B-P[seq[-2]][y])/(B-A))
  J0=P[y][a]; rr=[p[x]/(1-p[x]) for x in seq[:0:-1]]
  inc=[prod(rr[:k],start=F(1)) for k in range(len(rr))]
  Jb=J0+(1-J0)*inc[0]/sum(inc)
  p[y]=1-J0/Jb
  return [y]+seq,p
 return None

count=0;rows=0;uniform=0
for n in range(3,8):
 for p in product([F(1,3),F(1,2),F(2,3)],repeat=n):
  P=forward(p)
  assert all(sum(row)==1 for row in P)
  out=recover(P)
  if out is None:
   assert set(p)=={F(1,2)}
   uniform+=1
  else:
   seq,q=out
   d=(seq[1]-seq[0])%n
   assert d in [1,n-1]
   assert all((seq[(i+1)%n]-seq[i])%n==d for i in range(n))
   assert all(q[x]==(p[x] if d==1 else 1-p[x]) for x in seq),(n,p,seq,q)
   rows+=n
  count+=1
print(count,'exact p-grid cycle matrices,',rows,'inverse rows,',uniform,'uniform cases PASS')
