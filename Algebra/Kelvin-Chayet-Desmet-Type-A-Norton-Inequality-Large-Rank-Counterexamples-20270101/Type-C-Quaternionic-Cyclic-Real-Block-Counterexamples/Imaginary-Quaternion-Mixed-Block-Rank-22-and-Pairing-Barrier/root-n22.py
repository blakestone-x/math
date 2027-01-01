from collections import defaultdict
from itertools import product,combinations
from fractions import Fraction as F
Q=[[(0,1),(1,1),(2,1),(3,1)],[(1,1),(0,-1),(3,1),(2,-1)],[(2,1),(3,-1),(0,-1),(1,1)],[(3,1),(2,1),(1,-1),(0,-1)]]
L=[[[0]*4 for _ in range(4)] for _ in range(4)]
R=[[0]*4 for _ in range(4)]
for u,j in product(range(4),repeat=2):
 i,sg=Q[u][j];L[u][i][j]=sg
for v,w in product(range(4),range(1,4)):
 i,sg=Q[v][w];R[i][v]+=sg
P=[(0,1,2,3),(0,2,1,3),(0,3,1,2)]
K={}
for I in product(range(4),repeat=4):
 v=6*L[0][I[0]][I[1]]*L[0][I[2]][I[3]]
 for p,u,w in product((1,2),range(4),range(4)):
  v+=R[u][w]*L[u][I[P[p][0]]][I[P[p][1]]]*L[w][I[P[p][2]]][I[P[p][3]]]
 if v:K[I]=v
def canon(I):
 if len(set(I))<len(I):return None,0
 return tuple(sorted(I)),(-1)**sum(a>b for k,a in enumerate(I) for b in I[k+1:])
def add(A,B):
 for k,v in B.items():A[k]+=v
def wedge(A,B):
 W=defaultdict(int)
 for I,x in A.items():
  for J,y in B.items():
   k,sg=canon(I+J)
   if sg:W[k]+=x*y*sg
 return {k:v for k,v in W.items() if v}
def T(a,b,u):
 T=defaultdict(int)
 for i,j in product(range(4),repeat=2):
  if L[u][i][j]:
   k,sg=canon((4*a+i,4*b+j));T[k]+=sg*L[u][i][j]
 return T
def small(s,a,b):
 Z=defaultdict(int)
 for u in [0,1]:add(Z,wedge(T(s,a,u),T(a,b,u)))
 return {k:v for k,v in Z.items() if v}
def form(axes):
 return {tuple(4*a+i for a,i in zip(axes,I)):v for I,v in K.items()}
def bucket(P,s):
 B=defaultdict(lambda:defaultdict(int))
 for ids,v in P.items():
  for J in combinations(range(4),s):
   key=tuple(ids[j] for j in J);ret=tuple(x for j,x in enumerate(ids) if j not in J)
   sign=(-1)**sum(j-k for k,j in enumerate(J));B[key][ret]+=v*sign
 return B
def multiply(A,B):
 sym=defaultdict(F);ext=defaultdict(F)
 a,b=bucket(A,3),bucket(B,3)
 for key in a.keys()&b.keys():
  for i,x in a[key].items():
   for j,y in b[key].items():
    u,v=i[0],j[0];sym[u,v]+=F(x*y,2);sym[v,u]+=F(x*y,2)
 a,b=bucket(A,2),bucket(B,2)
 for key in a.keys()&b.keys():
  for I,x in a[key].items():
   for J,y in b[key].items():
    k,sg=canon(I+J)
    if sg:ext[k]-=F(sg*x*y,2)
 return sym,ext
def dot(A,B,f=1):
 return f*sum(A[k]*B[k] for k in A.keys()&B.keys())
def metrics(X,Y):
 XX=multiply(X,X);YY=multiply(Y,Y);XY=multiply(X,Y)
 return (dot(XX[0],YY[0]),dot(XX[1],YY[1],4)),(dot(XY[0],XY[0]),dot(XY[1],XY[1],4))
X=form((0,2,3,4));Y=form((1,2,3,4));a,b=metrics(X,Y)
Sx=small(0,5,6);Sy=small(1,5,6);a2,b2=metrics(Sx,Sy)
print('R=',R,'K monomials',len(K),'norm',sum(v*v for v in K.values()),'large square',a,'large mixed',b)
print('Small monomials',len(Sx),'norm',sum(v*v for v in Sx.values()),'small square',a2,'small mixed',b2)
XX=defaultdict(int);YY=defaultdict(int)
for j in range(6):
 axes=(2+3*j,3+3*j,4+3*j);add(XX,form((0,)+axes));add(YY,form((1,)+axes))
add(XX,small(0,20,21));add(YY,small(1,20,21))
aa,bb=metrics(XX,YY)
print('Full 22-axis',len(XX),aa,bb,'net',sum(aa)-sum(bb))
assert sum(aa)-sum(bb)==-27104
