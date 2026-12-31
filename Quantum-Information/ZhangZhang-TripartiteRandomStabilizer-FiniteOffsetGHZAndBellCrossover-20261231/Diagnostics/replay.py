"""Exact finite graph/crossover identities and high-precision mixture values."""
import itertools,collections,math
from fractions import Fraction as F
from functools import lru_cache
import mpmath as mp

def rank(A):
 if not A:return 0
 rows=[sum(v<<j for j,v in enumerate(a)) for a in A]; piv={}
 for x in rows:
  while x:
   i=x.bit_length()-1
   if i in piv:x^=piv[i]
   else:piv[i]=x;break
 return len(piv)
def transpose(A):return list(map(list,zip(*A))) if A else []
def matmul(A,B):
 return [[sum(x*y for x,y in zip(row,col))%2 for col in zip(*B)] for row in A]
def kernel(A,n):
 out=[];rr=0
 for bits in itertools.product(range(2),repeat=n):
  if any(sum(x*y for x,y in zip(row,bits))%2 for row in A):continue
  if rank(out+[list(bits)])>rr:out.append(list(bits));rr+=1
 return out

num=0; good=collections.defaultdict(collections.Counter)
for a,b,c in [(1,1,1),(1,1,2),(1,2,2),(2,2,2),(2,2,3)]:
 p=a+b; N=p+c; edges=[(i,j) for i in range(N) for j in range(i+1,N) if not (i<a and j<a or a<=i<p and a<=j<p or p<=i and p<=j)]
 for bits in itertools.product(range(2),repeat=len(edges)):
  G=[[0]*N for _ in range(N)]
  for (i,j),bit in zip(edges,bits):G[i][j]=G[j][i]=bit
  M=[r[p:] for r in G[:p]]; D=[r[:p] for r in G[:p]]
  K=kernel(transpose(M),p); k=len(K)
  lA=a-rank(G[:a]);lB=b-rank(G[a:p]);lC=c-rank(G[p:])
  g=N-rank(G)-lA-lB-lC
  restr=matmul(matmul(K,D),transpose(K)) if K else []
  assert g==k-rank(restr)-lA-lB and 0<=g<=k
  assert lC==c-p+k
  assert (k-lA-lB-g)%2==0
  if rank([r[:a] for r in K])==k==rank([r[a:] for r in K]):
   assert lA==lB==0
   good[(a,b,c,k)][g]+=1
  num+=1
@lru_cache(None)
def Q(j):return math.prod(F(2**i-1,2**i) for i in range(1,j+1))
def h(k,g):
 if g<0 or g>k or (k-g)%2:return F(0)
 return F(1,2**(g*(g-1)//2))*Q(k)/(Q(g)*math.prod(F(2**(2*j)-1,2**(2*j)) for j in range(1,(k-g)//2+1)))
for key,ct in good.items():
 for g in range(key[-1]+1):assert F(ct[g],sum(ct.values()))==h(key[-1],g)
print(f'{num} finite labeled tripartite graphs: exact kernel identity and conditional alternating law passed.')
mp.mp.dps=80
def q(n):return mp.fprod(1-mp.mpf(2)**(-j) for j in range(1,n+1))
Qinf=q(400)
def ps(s,k):return mp.mpf(2)**(-k*(k+s))*Qinf/(q(k)*q(k+s)) if k>=max(0,-s) else 0
def hh(k,g):v=h(k,g);return mp.mpf(v.numerator)/v.denominator
for s in range(-6,5):
 probs=[sum(ps(s,k)*hh(k,g) for k in range(max(g,0,-s),32)) for g in range(32)]
 print('s=',s,'mean=',mp.nstr(sum(g*probs[g] for g in range(32)),18),'P0,P1=',mp.nstr(probs[0],18),mp.nstr(probs[1],18))
