"""Exact modular forest-rank formula and constructive decompositions."""
from itertools import product
from random import Random
from collections import Counter
from functools import lru_cache
rng=Random(26124901)
def tr(M):return [list(z) for z in zip(*M)]
def cat(Ms,n):return [sum((M[i] for M in Ms),[]) for i in range(n)]
def rref(M,p):
 M=[list(z) for z in M];n=len(M[0]) if M else 0;m=len(M);J=[]
 for j in range(n):
  k=next((k for k in range(len(J),m) if M[k][j]%p),None)
  if k is None:continue
  i=len(J);M[i],M[k]=M[k],M[i];v=pow(M[i][j]%p,-1,p);M[i]=[z*v%p for z in M[i]]
  for k in range(m):
   if k!=i:
    v=M[k][j];M[k]=[(a-v*b)%p for a,b in zip(M[k],M[i])]
  J.append(j)
  if len(J)==m:break
 return M,J
def rank(M,p):return len(rref(M,p)[1])
def solve(M,b,p):
 n=len(M[0]);R,J=rref([a+[z] for a,z in zip(M,b)],p)
 if n in J:return None,None
 x=[0]*n
 for i,j in enumerate(J):x[j]=R[i][-1]
 K=[]
 for k in range(n):
  if k not in J:
   z=[0]*n;z[k]=1
   for i,j in enumerate(J):z[j]=-R[i][k]%p
   K.append(z)
 return x,K
def factor(A,p):
 J=rref(A,p)[1];L=[[a[j] for j in J] for a in A]
 R=[solve(L,b,p)[0] for b in tr(A)] if J else [[] for a in A[0]]
 return L,R
def dot(a,b,p):return sum(x*y for x,y in zip(a,b))%p
def plus(a,b,p):return [(x+y)%p for x,y in zip(a,b)]
def evaluate(q,c,a,edges,p,construct=False):
 n=len(q);F=[(i,j,*factor(A,p)) for i,j,A in edges];inc=[[]for _ in q]
 for e,(i,j,L,R) in enumerate(F):inc[i].append((e,L));inc[j].append((e,R))
 bases=[];nulls=[];bad=[];offset={}
 for i in range(n):
  t=0
  for e,M in inc[i]:offset[i,e]=(t,t+len(M[0]));t+=len(M[0])
  M=cat([M for e,M in inc[i]],q[i])
  x,K=solve(M,a[i],p)
  if x is None:bad.append(i);x=[0]*t;K=[]
  bases.append(x);nulls.append(K)
 def scalar(Z):
  return sum(dot(Z[i][slice(*offset[i,e])],Z[j][slice(*offset[j,e])],p) for e,(i,j,L,R) in enumerate(F))%p
 kap=scalar(bases);allK=False;Z=[x[:] for x in bases]
 if not bad:
  # Search nonzero derivative at zero or one neighboring-vertex parameter.
  params=[(i,k) for i in range(n) for k in range(len(nulls[i]))]
  for i,k in params:
   for j,l in [(i,-1)]+[(j,l) for j,l in params if j!=i]:
    Y=[x[:] for x in bases]
    if l>=0:Y[j]=plus(Y[j],nulls[j][l],p)
    C0=scalar(Y);Y[i]=plus(Y[i],nulls[i][k],p);der=(scalar(Y)-C0)%p
    if der:
     allK=True
     Y[i]=plus(Y[i],[z*((c-C0)*pow(der,-1,p)-1) for z in nulls[i][k]],p)
     assert scalar(Y)==c;Z=Y;break
   if allK:break
 ebase=sum(len(L[0]) for i,j,L,R in F)
 value=ebase+len(bad) if bad else ebase+int(not allK and kap!=c)
 if not construct:return value,ebase,len(bad),allK,kap
 terms=[]
 for e,(i,j,L,R) in enumerate(F):
  ui=Z[i][slice(*offset[i,e])];uj=Z[j][slice(*offset[j,e])]
  for k in range(len(L[0])):
   T=[[1]+[0]*q[l] for l in range(n)];T[i]=[uj[k]]+[z[k] for z in L];T[j]=[ui[k]]+[z[k] for z in R];terms.append(T)
 extra=(c-scalar(Z))%p
 if bad:
  for i in bad:
   T=[[1]+[0]*q[l] for l in range(n)];T[i]=[extra]+a[i];extra=0;terms.append(T)
 elif extra:
  T=[[1]+[0]*q[l] for l in range(n)];T[0][0]=extra;terms.append(T)
 assert len(terms)==value
 return value,ebase,len(bad),allK,kap,terms
def elimination(q,c,a,edges,p):
 # Independent exact minimum over all leaf substitutions (small only).
 @lru_cache(None)
 def rec(active,curr,avec):
  if len(active)==1:return int(curr!=0 or any(avec[0]))
  i=next(i for i in active if sum(i in (u,v) and u in active and v in active for u,v,A in edges)<=1)
  ix=active.index(i);x=avec[ix]
  ee=next(((u,v,A) for u,v,A in edges if i in (u,v) and u in active and v in active),None)
  if ee is None:
   rr=int(any(x));j=None
  else:
   u,v,A=ee;j=v if i==u else u;M=tr(A) if i==u else A
   rr=rank([list(x)]+M,p)
  aa=tuple(k for k in active if k!=i)
  best=100000
  for t in product(range(p),repeat=q[i]):
   z=[list(avec[k]) for k in range(len(active)) if k!=ix]
   if j is not None:
    t2=[dot(row,t,p) for row in M];k=aa.index(j);z[k]=plus(z[k],t2,p)
   best=min(best,rr+rec(aa,(curr+dot(x,t,p))%p,tuple(map(tuple,z))))
  return best
 return rec(tuple(range(len(q))),c,tuple(map(tuple,a)))
cnt=Counter()
for p in (2,3,5,7,11):
 for n in (3,4,5):
  for it in range(20):
   b=[rng.choice([v for v in (2,3,4) if v%p]) for i in range(n)];q=[v-1 for v in b];N=1
   for v in b:N=N*v%p
   A=[]
   for j in range(1,n):
    if rng.randrange(5): 
     i=rng.randrange(j);M=[[rng.randrange(p) if rng.randrange(3) else 0 for y in range(q[j])]for x in range(q[i])]
     if rank(M,p):A.append((i,j,M))
   c=rng.randrange(p);a=[[rng.randrange(p) for _ in range(qj)] for qj in q]
   # Generate many feasible distributions to test central criterion.
   if it%2==0:
    a=[[0]*qj for qj in q]
    for i,j,M in A:
     L,R=factor(M,p)
     for k,U in [(i,L),(j,R)]:
      t=[rng.randrange(p) for _ in range(len(U[0]))];a[k]=plus(a[k],[dot(row,t,p)for row in U],p)
   base= evaluate(q,c,a,A,p);cnt['generator cases']+=1
   if p<=3 and n<=4 and max(q)<=2:
    assert elimination(q,c,a,A,p)==base[0];cnt['independent full leaf-shift minimizations']+=1
   for r in (1,2,3):
    lam=[pow(N,s,p) for s in range(r)];sig=sum(lam)%p
    d0=[r*z for z in q];v0=[[(ls*t)%p for ls in lam for t in a_i] for a_i in a]
    AA=[]
    for i,j,M in A:
     D=[[0]*(r*q[j]) for _ in range(r*q[i])]
     for s,ls in enumerate(lam):
      for u in range(q[i]):
       for v in range(q[j]):D[s*q[i]+u][s*q[j]+v]=ls*M[u][v]%p
     AA.append((i,j,D))
    ans=evaluate(d0,sig*c%p,v0,AA,p,True)
    want=r*base[1]+base[2] if base[2] else r*base[1]+int(not base[3] and sig*(c-base[4])%p!=0)
    assert ans[0]==want;cnt['recursive rank checks']+=1;cnt['zero sigma']+=sig==0
    dims=[z+1 for z in d0];total=1
    for z in dims:total*=z
    I=product(*map(range,dims)) if total<=500 else [tuple(rng.randrange(z) for z in dims) for _ in range(150)]
    idx={(i,j):M for i,j,M in AA}
    for ix in I:
     active=[i for i,z in enumerate(ix) if z]
     want=sig*c%p if not active else v0[active[0]][ix[active[0]]-1] if len(active)==1 else idx[tuple(active)][ix[active[0]]-1][ix[active[1]]-1] if tuple(active) in idx else 0
     got=0
     for T in ans[-1]:
      z=1
      for j,k in enumerate(ix):z=z*T[j][k]%p
      got=(got+z)%p
     assert got==want;cnt['rank-decomposition entries']+=1
print('PASS',dict(cnt))
