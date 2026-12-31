import sympy as S
from itertools import combinations,permutations,product
from math import lcm
from collections import Counter
k=5;n=15;q=S.Rational
I=S.eye(k);R=S.zeros(k)
for i in range(k):R[i,(i+1)%k]=1
C=-(I-R/2).inv()*(25*I+q(51,2)*R)
F=-(C+C.T)
assert all(F[:j,:j].det()>0 for j in range(1,6))
e=q(49,101);f=q(52,101);T=e*I+f*(R+R.T)/2
assert all(T[:j,:j].det()>0 for j in range(1,6))
c=S.Matrix([[-1,q(-7,5)],[1,q(-7,5)],[2,q(3,5)],[0,q(8,5)],[-2,q(3,5)]])
z=T.inv()*c;a=(e*I+f*R)*z;b=(e*I+f*R.T)*z
assert (a+b)/2==c
Y=z.col_join(a).col_join(b)
X=C.col_join(I).col_join(-I);W=(-C.T).col_join(I).col_join(-I)
K=S.Matrix([[1,q(1,3)],[q(1,3),2]]);assert K.det()>0
G=X*F.inv()*X.T+Y*K*Y.T;H=W*F.inv()*W.T+Y*K*Y.T
D=H-G;assert G.rank()==H.rank()==7
print('F leading minors',[F[:j,:j].det() for j in range(1,6)],flush=True)
print('T leading minors',[T[:j,:j].det() for j in range(1,6)],flush=True)
assert X[5:,:].col_join(W[5:,:]).rank()==5
for A in [X.row_join(Y),W.row_join(Y)]:
 assert S.ones(1,10)*A[5:,:]==S.zeros(1,7)
 assert A[5:,:].rank()==7
spokes={(i,i+5) for i in range(5)}|{(i,i+10) for i in range(5)}
for i in range(n):
 for j in range(i,n):
  assert bool(D[i,j])==((i,j) in spokes)
  if (i,j) in spokes:assert abs(D[i,j])==1
assert D.rank()==10
# independent 7x7 difference determinant: calculate one null covector by integer cofactors for
# each affinely independent 7-set, then evaluate all 15 point differences.
def det(A):
 A=[r[:] for r in A];z=1;sg=1;n=len(A)
 for j in range(n-1):
  k=next((i for i in range(j,n) if A[i][j]),None)
  if k is None:return 0
  if k!=j:A[k],A[j]=A[j],A[k];sg=-sg
  p=A[j][j]
  for i in range(j+1,n):
   for l in range(j+1,n):A[i][l]=(A[i][l]*p-A[i][j]*A[j][l])//z
   A[i][j]=0
  z=p
 return sg*A[-1][-1]
def graph(Q):
 den=lcm(*[int(x.q) for x in Q]);A=[[int(x*den) for x in Q.row(i)] for i in range(n)];facets=set();checks=0;ind=0
 for ix in combinations(range(n),7):
  v=A[ix[0]];rows=[[A[i][j]-v[j] for j in range(7)] for i in ix[1:]]
  normal=[((-1)**j)*det([r[:j]+r[j+1:] for r in rows]) for j in range(7)]
  if not any(normal):continue
  ind+=1
  vals=[sum((w[j]-v[j])*normal[j] for j in range(7)) for w in A];checks+=n
  if min(vals)<0<max(vals):continue
  if not any(vals):continue
  facets.add(frozenset(i for i,x in enumerate(vals) if x==0))
 def closure(B):
  fs=[s for s in facets if B<=s]
  return set.intersection(*map(set,fs)) if fs else set()
 assert all(closure({i})=={i} for i in range(n))
 E={ij for ij in combinations(range(n),2) if closure(set(ij))==set(ij)}
 assert set(combinations(range(n),2))-E==spokes
 print('facets',len(facets),'independent seven-sets',ind,'affine evaluations',checks,flush=True)
 return E
E=graph(X.row_join(Y));assert E==graph(W.row_join(Y))
A={(i,j):G[i,i]+G[j,j]-2*G[i,j] for i,j in combinations(range(n),2)}
B={(i,j):H[i,i]+H[j,j]-2*H[i,j] for i,j in combinations(range(n),2)}
assert {p for p in A if A[p]!=B[p]}==spokes
cnt=met=full=0
for p in permutations(range(5)):
 for bits in product(range(2),repeat=5):
  mp=list(p)+[p[i]+5+5*bits[i] for i in range(5)]+[p[i]+10-5*bits[i] for i in range(5)]
  cnt+=1
  if all(A[i,j]==B[tuple(sorted((mp[i],mp[j])))] for i,j in E):
   met+=1
   if all(A[i,j]==B[tuple(sorted((mp[i],mp[j])))] for i,j in A):full+=1
assert (cnt,met,full)==(3840,1,0)
print('PASS',cnt,met,full, 'ranks',G.rank(),H.rank(),D.rank(),flush=True)

