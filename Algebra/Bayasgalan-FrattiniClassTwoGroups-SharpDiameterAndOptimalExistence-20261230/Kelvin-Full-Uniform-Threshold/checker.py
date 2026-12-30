"""Finite exact algebra diagnostic only: arbitrary small thresholds and complete
pivot corrections, not a test of asymptotic sparse Fourier concentration."""
import random
from collections import Counter
from itertools import product
rng=random.Random(47020)

def add(a,b,p):return tuple((x+y)%p for x,y in zip(a,b))
def sub(a,b,p):return tuple((x-y)%p for x,y in zip(a,b))
def mul(c,a,p):return tuple(c*x%p for x in a)
def solve(cols,target,p):
 # Return coefficients representing target in span, None if impossible.
 n=len(target);m=len(cols)
 A=[[cols[j][i]%p for j in range(m)]+[target[i]%p] for i in range(n)]
 piv=[];h=0
 for j in range(m):
  k=next((k for k in range(h,n) if A[k][j]),None)
  if k is None:continue
  A[h],A[k]=A[k],A[h];a=pow(A[h][j],-1,p);A[h]=[a*x%p for x in A[h]]
  for k in range(n):
   if k!=h and A[k][j]:
    a=A[k][j];A[k]=[(x-a*y)%p for x,y in zip(A[k],A[h])]
  piv.append(j);h+=1
  if h==n:break
 if any(A[k][-1] for k in range(h,n)):return None
 out=[0]*m
 for k,j in enumerate(piv):out[j]=A[k][-1]
 return out
def basis(cols,p,z):
 b=[]
 for c in cols:
  if solve(b,c,p) is None:b.append(c)
 return b
def greedy(rows,columns,B,p,z):
 rem=list(rows);order=[];ranks=[];spans=[[]]
 while rem:
  cand=[]
  for r in rem:
   new=basis(spans[-1]+[B(r,c) for c in columns],p,z)
   cand.append((len(new),r,new))
  dim,r,new=max(cand,key=lambda v:v[0])
  ranks.append(dim-len(spans[-1]));order.append(r);spans.append(new);rem.remove(r)
 assert all(i>=j for i,j in zip(ranks,ranks[1:]))
 return order,ranks,spans

def peel(rows,cols,B,p,z,target,T,stats):
 order,ranks,spans=greedy(rows,cols,B,p,z)
 N=len(spans[-1]);assert solve(spans[-1],target,p) is not None
 h=sum(r>T for r in ranks);Nh=len(spans[h]);assert h*T<=Nh
 old=target;contrib=z
 for i in range(len(order)-1,h-1,-1):
  row=order[i];star=[B(row,c) for c in cols]
  sol=solve(spans[i]+star,target,p);assert sol is not None
  cf=sol[len(spans[i]):]
  for c,v in zip(cf,star):
   part=mul(c,v,p);contrib=add(contrib,part,p);target=sub(target,part,p)
  assert solve(spans[i],target,p) is not None
  stats['low_cells']+=1
 assert add(target,contrib,p)==old
 assert Nh+sum(ranks[h:])==N
 stats['peels']+=1;stats['rank_consumed']+=N-Nh
 return order[:h],target,contrib,Nh

def run(p,a,b,n,T,stats):
 z=(0,)*n;C={(i,j):tuple(rng.randrange(p) for _ in range(n)) for i in range(a) for j in range(b)}
 B=lambda i,j:C[i,j]
 U=list(range(a));V=list(range(b));allb=basis(list(C.values()),p,z);N=len(allb)
 target=z
 for vec in allb:target=add(target,mul(rng.randrange(p),vec,p),p)
 old=target;got=z;lastRank=N;consumed=0
 while U and V:
  olddim=len(U)+len(V)
  U,target,part,N1=peel(U,V,B,p,z,target,T,stats);got=add(got,part,p)
  V,target,part,N2=peel(V,U,lambda j,i:B(i,j),p,z,target,T,stats);got=add(got,part,p)
  assert N2<=N1<=lastRank
  assert len(U)+len(V)<=2*lastRank/T
  consumed+=lastRank-N2;lastRank=N2
  stats['pairs']+=1
  if not N2 or len(U)+len(V)>=olddim:break
 assert add(got,target,p)==old
 assert consumed+lastRank==N
 remaining=basis([B(i,j) for i in U for j in V],p,z)
 assert len(remaining)==lastRank and solve(remaining,target,p) is not None
 stats['fixtures']+=1;stats['original_rank']+=N
stats=Counter()
for p,a,b in product((2,3,5),range(2,7),range(2,7)):
 for n in (2,4,8):
  for T in (1,2,3):
   run(p,a,b,n,T,stats)
print(dict(stats),'exact rectangular greedy residual/transpose/charge PASS')
# Matching MAX lower: finite feasible integer dimension checks only.
lower_cases=0
for d in range(1,101):
 for n in range(d,d*(d+1)//2+1):
  r=n//d;ell=d//r;m=ell*r*(r+1)//2
  assert 1<=r<=d and 0<=d-ell*r<r
  assert m<=n and 0<=d*(d+1)//2-n<=d*(d+1)//2-m
  assert 2*ell*r>=d and 2*d*r>=n
  lower_cases+=1
print(lower_cases,'feasible lower-construction parameter checks PASS')
