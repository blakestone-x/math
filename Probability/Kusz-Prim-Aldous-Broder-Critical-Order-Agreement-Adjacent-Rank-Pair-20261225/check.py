from fractions import Fraction as F
import itertools,random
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
def comp(n,s,P):
 A=[[] for _ in range(n)]
 for a,b in P:A[a].append(b);A[b].append(a)
 Q=[s];seen={s}
 for u in Q:
  for v in A[u]:
   if v not in seen:seen.add(v);Q.append(v)
 return seen
def good(n,s,P):
 return [(j,frozenset(W)) for j in range(0,len(P)-1,2) if 1<len(W:=comp(n,s,P[:j]))<n-1 and len(set(P[j])&W)==len(set(P[j+1])&W)==1]
def histories(n,s,P):
 rank={e:i for i,e in enumerate(P)};W={s};H={}
 while len(W)<n:
  e=min((e for e in P if len(set(e)&W)==1),key=rank.get)
  H[rank[e]]=(frozenset(W),s)
  s=next(v for v in e if v not in W);W.add(s)
 return H
def factor(n,P,j,W,x):
 rank={e:i for i,e in enumerate(P)};w={e:F(1,2**i) for e,i in rank.items()};V=sorted(W);g=P[j];h=P[j+1]
 y=next(v for v in g if v in W)
 A=[[sum(w[tuple(sorted((v,z)))] for z in range(n) if z!=v and (z in W or tuple(sorted((v,z))) in (g,h))) if v==u else -w[tuple(sorted((v,u)))] for u in V] for v in V]
 volt=solve(A,[int(v==x) for v in V]);return w[g]*volt[V.index(y)]
checks=0;orbits=0
for _ in range(350):
 n=rng.randrange(4,9);P=list(itertools.combinations(range(n),2));rng.shuffle(P);s=rng.randrange(n);G=good(n,s,P)
 if not G:continue
 # cap at four for regression; this does not affect invariance for other pairs
 J=G[:4]
 table={}
 for bits in itertools.product(range(2),repeat=len(J)):
  P2=P[:]
  for (j,W),b in zip(J,bits):
   if b:P2[j],P2[j+1]=P2[j+1],P2[j]
  assert good(n,s,P2)==G
  H=histories(n,s,P2);v=[]
  for j,W in J:
   W0,x=H[j];assert W0==W;v.append(factor(n,P2,j,W,x))
  table[bits]=v;checks+=len(J)
 for bits,fs in table.items():
  for i,p in enumerate(fs):
   b=list(bits);b[i]^=1
   assert p+table[tuple(b)][i]<=F(4,3)
   for k in range(i+1,len(J)):
    b=list(bits);b[k]^=1;assert p==table[tuple(b)][i]
 def product(xs):
  p=F(1)
  for x in xs:p*=x
  return p
 assert sum(product(v) for v in table.values())<=len(table)*F(2,3)**len(J)
 orbits+=1
print('PASS orientation classes',orbits,'exact two-exit factor checks',checks)
