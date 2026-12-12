"""Independent cubic rank check by point evaluation, not symbolic expansion."""
from itertools import combinations,combinations_with_replacement
import json, sys
from math import gcd
p=10007
assert all(p%d for d in range(2,101))
N=12; E=list(combinations(range(N),2)); A=7; ids=[i for i in range(N) if i!=A]
triples=list(combinations(range(11),3)); points=[]
for I in combinations_with_replacement(range(8),3):
 v=[0]*8
 for k in I:v[k]+=1
 points.append(v)
assert len(points)==120
def determinant(M,r,c):
 a,b,c0=M[r[0]][c[0]],M[r[0]][c[1]],M[r[0]][c[2]]
 d,e,f=M[r[1]][c[0]],M[r[1]][c[1]],M[r[1]][c[2]]
 g,h,i=M[r[2]][c[0]],M[r[2]][c[1]],M[r[2]][c[2]]
 return (a*(e*i-f*h)-b*(d*i-f*g)+c0*(d*h-e*g))%p
def audit(lab):
 R=[[0]*N for _ in range(N)]
 for (a,b),r in zip(E,lab):assert 1<=r<=8;R[a][b]=R[b][a]=r
 mats=[]
 for x in points:
  t=[0]+x
  mats.append([[t[R[A][i]]+t[R[A][j]]-t[R[i][j]] for j in ids] for i in ids])
 B={}
 K=len(triples); tot=K*K; step=1723
 assert gcd(step,tot)==1
 for it in range(tot):
  t=(113+step*it)%tot
  i,j=divmod(t,K)
  v=[determinant(M,triples[i],triples[j]) for M in mats]
  for k in range(120):
   if not v[k]:continue
   if k not in B:
    q=pow(v[k],-1,p); B[k]=[x*q%p for x in v]
    break
   q=v[k];r=B[k]
   for l in range(k,120):v[l]=(v[l]-q*r[l])%p
  if len(B)==120:return it+1
 raise AssertionError(len(B))
if len(sys.argv)>1:
 fin=open(sys.argv[1])
else:fin=sys.stdin
L=[tuple(json.loads(x[6:])) for x in fin if x.startswith('LABEL ')]
assert len(L)==13 and len(set(L))==9
for i,row in enumerate(sorted(set(L))):print(i,120,audit(row),flush=True)
