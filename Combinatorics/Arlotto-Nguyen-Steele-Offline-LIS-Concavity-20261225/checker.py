from fractions import Fraction as Q
from functools import lru_cache
from math import prod, factorial
from itertools import permutations
from random import Random
@lru_cache(None)
def partitions(n,m):
 if n==0:return ((),)
 return tuple((k,)+p for k in range(min(n,m),0,-1) for p in partitions(n-k,k))
@lru_cache(None)
def hooks(p):return prod(p[i]-j+sum(r>j for r in p[i+1:]) for i in range(len(p)) for j in range(p[i]))
@lru_cache(None)
def f(p):return factorial(sum(p))//hooks(p)
@lru_cache(None)
def trans(p):
 out=[]
 for i in range(len(p)+1):
  if i and i<len(p) and p[i-1]==p[i]:continue
  q=list(p)
  if i==len(p):q.append(1)
  else:q[i]+=1
  q=tuple(q);out.append((i,q,Q(hooks(p),hooks(q))))
 return tuple(out)
# Exact path conditional identity for every shape through n=30.
checks=0
for n in range(31):
 for p in partitions(n,n):
  tp=trans(p);assert sum(x[2] for x in tp)==1
  second=[(i,j,z,a*b) for i,q,a in tp for j,z,b in trans(q)]
  for k in range(1,min(6,n+2)+1):
   first=sum(a for i,q,a in tp if i<k)
   nextp=sum(w for i,j,z,w in second if j<k)
   # For a top-k downset, comparable crossing is row k then row k+1, same column.
   boundary=sum(w for i,j,z,w in second if i==k-1 and j==k and (p[k-1] if len(p)>=k else 0)==(p[k] if len(p)>k else 0))
   assert first-nextp==boundary>=0; checks+=1
print('Conditional exact curvature PASS',checks)
# Global formula through n=24 and strictness for k=1..5.
for k in range(1,6):
 B=[sum(Q(f(p)**2*sum(p[:k]),factorial(n)) for p in partitions(n,n)) for n in range(25)]
 for n in range(23):
  v=2*B[n+1]-B[n]-B[n+2];assert v>=0
  if k==1:
   x=Q(0)
   for p in partitions(n,n):
    if (p[0] if p else 0)!=(p[1] if len(p)>1 else 0):continue
    q=list(p)+[0]*max(0,2-len(p));q[0]+=1;q[1]+=1;x+=Q(f(p)*f(tuple(q)),factorial(n+2))
   assert v==x and (v==0)==(n==1)
  else:assert (v>0)==(n>=k-1)
print('Global exact strictness PASS 115 checks')
# Independent finite poset uniform linear-extension test with random order and arbitrary antitone weights.
rng=Random(26); cases=0
for N in range(2,7):
 for trial in range(25):
  c=[[False]*N for _ in range(N)]
  for i in range(N):
   for j in range(i+1,N):c[i][j]=rng.random()<0.3
  for k in range(N):
   for i in range(N):
    for j in range(N):c[i][j]|=c[i][k] and c[k][j]
  w=list(sorted([rng.randrange(10) for _ in range(N)],reverse=True))
  seq=[p for p in permutations(range(N)) if all(not c[j][i] for i0,i in enumerate(p) for j in p[i0+1:])]
  for n in range(N-1):
   l=sum(w[p[n]]-w[p[n+1]] for p in seq);r=sum((w[p[n]]-w[p[n+1]])*c[p[n]][p[n+1]] for p in seq)
   assert l==r>=0;cases+=1
print('General finite poset exact identity PASS',cases)
