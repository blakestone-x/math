from itertools import permutations,combinations
from fractions import Fraction as F
import json
P=list(permutations(range(4)))
sg={p:(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4)) for p in P}
def mat(a): return [[a>>(4*i+j)&1 for j in range(4)] for i in range(4)]
def det(A):
 n=len(A);return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))*prod(A[i][p[i]] for i in range(n)) for p in permutations(range(n)))
def prod(xs):
 v=1
 for x in xs:v*=x
 return v
def canon(A):
 vals=[]
 for p in P:
  rows=sorted((sum(row[p[j]]<<j for j in range(4)) for row in A),reverse=True)
  vals.append(sum(rows[i]<<(4*i) for i in range(4)))
 return min(vals)
def rank2(A):
 return all(det([[A[i][j] for j in J] for i in I])==0 for I in combinations(range(4),3) for J in combinations(range(4),3)) and any(det([[A[i][j] for j in J] for i in I])!=0 for I in combinations(range(4),2) for J in combinations(range(4),2))
T=json.load(open('witness-table.json'));orbits={};nq=n2=0
for a in range(1<<16):
 A=mat(a);d=det(A)
 if d:
  nq+=1;n2+=abs(d)%2
  k=canon(A);orbits[k]=orbits.get(k,0)+1
assert len(orbits)==61 and nq==22560 and n2==20160
assert set(orbits)==({int(k) for k in T}|{4680,31710})
entries=mins=0
for k,v in T.items():
 A=mat(int(k));ir=v['ir'];jc=v['jc'];assert sorted(ir)==sorted(jc)==list(range(4))
 B=[[A[i][j] for j in jc] for i in ir];assert B[3][3]==1
 U,V,S,W=([F(*x) for x in v[n]] for n in ['U','V','S','T'])
 X=[[1+U[i]*V[j] if i<3 and j<3 else 1 for j in range(4)] for i in range(4)]
 Y=[[B[i][3]*B[3][j]+S[i]*W[j] if i<3 and j<3 else B[i][j] for j in range(4)] for i in range(4)]
 assert rank2(X) and rank2(Y)
 assert all(X[i][j]*Y[i][j]==B[i][j] for i in range(4) for j in range(4))
 entries+=16;mins+=32
for k in [4680,31710]:
 A=mat(k)
 if k==4680:
  X=[[int(i//2==(3-j)//2) for j in range(4)] for i in range(4)]
  Y=[[int(i%2==(3-j)%2) for j in range(4)] for i in range(4)]
 else:
  X=[[0,1,1,1],[1,0,F(-5,6),F(1,2)],[F(6,5),1,0,F(8,5)],[-2,1,F(8,3),0]]
  Y=[[F(-7,6),1,1,1],[1,F(14,5),F(-6,5),2],[F(5,6),1,F(-7,8),F(5,8)],[F(-1,2),1,F(3,8),F(7,8)]]
 assert rank2(X) and rank2(Y) and all(X[i][j]*Y[i][j]==A[i][j] for i in range(4) for j in range(4))
 entries+=16;mins+=32
print('all masks',65536,'direct canonical classes',len(orbits),'Q',nq,'F2',n2,'product entries',entries,'3x3 minors',mins,'PASS')
