from fractions import Fraction as Q
from itertools import combinations,product
from math import isqrt,ceil
import random
def connected(n,E):
 s={0}
 for _ in range(n):
  for i,j in E:
   if i in s or j in s:s.update((i,j))
 return len(s)==n
def maxcut(n,E):
 return max(sum(((s>>i)^(s>>j))&1 for i,j in E) for s in range(1<<n))
def orientmax(n,E,w):
 d=[0]*n
 for (i,j),v in zip(E,w):d[i]+=v;d[j]+=v
 best=Q(0)
 for bits in product((0,1),repeat=len(E)):
  b=[0]*n
  for (i,j),v,t in zip(E,w,bits):b[j if t else i]+=v
  best=max(best,sum(Q(z*z,dd) for z,dd in zip(b,d) if dd))
 return best,1<<len(E)
def orderDP(w):
 n=len(w);d=[sum(row) for row in w];F=[Q(0)]*(1<<n)
 for S in range(1,1<<n):
  F[S]=max(F[S^(1<<i)]+sum(w[i][j] for j in range(n) if j!=i and S>>j&1)**2/d[i] for i in range(n) if S>>i&1)
 return F[-1]
def rational_gram(n,E,W):
 m=2*n;eps=Q(1,100*m*m);w=[[Q(0) if i==j else eps for j in range(m)] for i in range(m)]
 for i,j in E:w[i][j]+=1;w[j][i]+=1
 for i in range(n):w[i][i+n]+=W;w[i+n][i]+=W
 d=[sum(row) for row in w];A=[[d[i] if i==j else -w[i][j] for j in range(m-1)] for i in range(m-1)]
 L=[[Q(i==j) for j in range(m-1)] for i in range(m-1)];D=[]
 for k in range(m-1):
  D.append(A[k][k]-sum(L[k][j]**2*D[j] for j in range(k)))
  assert D[-1]>0
  for i in range(k+1,m-1):L[i][k]=(A[i][k]-sum(L[i][j]*L[k][j]*D[j] for j in range(k)))/D[k]
 R=W+n+2;eta=eps/(16*m*m*(R+1));s=1+max(abs(z) for row in L for z in row)
 N=ceil(s/eta)+1
 root=[Q(isqrt((q.numerator*N*N)//q.denominator),N) for q in D]
 assert all(z>0 for z in root)
 C=[[L[i][j]*root[j] for j in range(m-1)] for i in range(m-1)]
 C.append([-sum(C[i][j] for i in range(m-1)) for j in range(m-1)])
 g=[[sum(a*b for a,b in zip(C[i],C[j])) for j in range(m)] for i in range(m)]
 for i in range(m):
  assert sum(g[i])==0
  for j in range(m):
   target=d[i] if i==j else -w[i][j]
   assert abs(g[i][j]-target)<eps/4
   if i!=j:assert g[i][j]<0
 ww=[[Q(0) if i==j else -g[i][j] for j in range(m)] for i in range(m)]
 return ww
rng=random.Random(420);Ngraphs=0;Norient=0;Ndp=0
for n in range(2,6):
 allE=list(combinations(range(n),2));masks=range(1<<len(allE)) if n<5 else rng.sample(range(1<<len(allE)),15)
 for mask in masks:
  E=[e for i,e in enumerate(allE) if mask>>i&1]
  if not connected(n,E):continue
  d=[sum(i in e for e in E) for i in range(n)];W=1+8*sum(x*x for x in d);e0=len(E);u=e0-maxcut(n,E)
  G=E+[(i,i+n) for i in range(n)];M,count=orientmax(2*n,G,[1]*e0+[W]*n);B=e0+n*W
  assert u-Q(1,8)<B-M<=u
  ww=rational_gram(n,E,W);B1=sum(ww[i][j] for i in range(2*n) for j in range(i))
  M1=orderDP(ww);Ndp+=2*n*(1<<(2*n-1))
  assert abs(B1-M1-(B-M))<Q(1,32) and abs(B1-M1-u)<Q(5,32)
  Ngraphs+=1;Norient+=count
print("PASS heavy leaf/rational",Ngraphs,Norient,Ndp)
# Independent exact cubic graph formula, brute orientations/cuts

graphs=[(4,list(combinations(range(4),2))),(6,[(i,j) for i in range(3) for j in range(3,6)])]
for n in (3,4):
 E=[(k*n+i,k*n+(i+1)%n) for k in (0,1) for i in range(n)]+[(i,n+i) for i in range(n)]
 graphs.append((2*n,E))
while len(graphs)<16:
 n=8;stubs=[i for i in range(n) for j in range(3)];rng.shuffle(stubs);E=[tuple(sorted(stubs[i:i+2])) for i in range(0,len(stubs),2)]
 if any(i==j for i,j in E) or len(set(E))!=len(E):continue
 graphs.append((n,E))
z=0
for n,E in graphs:
 B=len(E);M,count=orientmax(n,E,[1]*B)
 assert M==Q(B)-Q(2,3)*(B-maxcut(n,E));z+=count
print("PASS cubic",len(graphs),z)
