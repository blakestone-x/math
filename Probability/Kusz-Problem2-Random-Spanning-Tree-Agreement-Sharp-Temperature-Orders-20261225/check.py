from fractions import Fraction as F
import random,itertools,math
rng=random.Random(251225)
def solve(A,b):
 A=[list(map(F,row))+[F(x)] for row,x in zip(A,b)];n=len(A)
 for j in range(n):
  k=next(k for k in range(j,n) if A[k][j]); A[j],A[k]=A[k],A[j]
  h=A[j][j];A[j]=[x/h for x in A[j]]
  for k in range(n):
   if k!=j:
    h=A[k][j];A[k]=[x-h*y for x,y in zip(A[k],A[j])]
 return [row[-1] for row in A]
def path(T,a,b):
 Q=[(a,[])];seen={a}
 for u,P in Q:
  if u==b:return P
  for x in T[u]:
   if x not in seen:seen.add(x);Q.append((x,P+[tuple(sorted((u,x)))]))
 raise AssertionError
steps=0
for _ in range(500):
 n=rng.randrange(3,9);edges=list(itertools.combinations(range(n),2));rng.shuffle(edges)
 rank={e:i for i,e in enumerate(edges)};w={e:F(1,2**i) for e,i in rank.items()}
 s=rng.randrange(n);W={s};T=[[] for _ in range(n)]
 while len(W)<n:
  cut=[e for e in edges if len(set(e)&W)==1];g=min(cut,key=rank.get);x=next(v for v in g if v in W)
  P=path(T,s,x)+[g]
  assert all(rank[f]<=rank[g] for f in P)
  V=sorted(W);K=len(V)
  def matrix(onlygood):
   return [[sum(w[tuple(sorted((v,z)))] for z in range(n) if z!=v and (z in W or not onlygood or tuple(sorted((v,z)))==g)) if v==u else -w[tuple(sorted((v,u)))] for u in V] for v in V]
  h=[int(v==s) for v in V]; voltage=solve(matrix(False),h);voltage0=solve(matrix(True),h)
  wrong=sum(w[e]*voltage[V.index(next(v for v in e if v in W))] for e in cut if e!=g)
  R=sum(w[e]/w[f] for e in cut if e!=g for f in P)
  hazard=sum(w[e]*voltage0[V.index(next(v for v in e if v in W))] for e in cut if e!=g)
  assert 0<=wrong<=R and 0<=hazard<=R
  q=w[g]*voltage[V.index(x)]
  assert q==1-wrong
  assert float(q)+1e-12>= math.exp(-float(R))
  steps+=1
  a,b=g;T[a].append(b);T[b].append(a);s=next(v for v in g if v not in W);W.add(s)
print('PASS exact electrical/Prim steps',steps)
