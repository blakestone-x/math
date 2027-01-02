"""Exact arithmetic certificate for generic finite-round LOCC obstruction in C^2⊗C^n.
Gaussian integer pairs, finite-field arithmetic F_101 only; no floating point."""
from itertools import combinations, combinations_with_replacement, product, permutations
P=101
Z=(0,0); O=(1,0); I=(0,1); NI=(0,-1); NO=(-1,0)
W={
 3:[[I,NI,NO,Z,Z,NI],[Z,NI,O,NI,NO,Z],[I,I,O,Z,Z,NI]],
 4:[[NI,I,NI,Z,Z,Z,NO,Z],[NO,NO,O,Z,Z,Z,I,Z],[Z,I,I,NI,Z,O,Z,Z],[Z,Z,Z,NI,NI,NO,Z,NI]],
 5:[[I,Z,Z,Z,Z,Z,NO,O,NI,Z],[Z,NO,Z,NO,Z,I,Z,Z,Z,NO],[Z,Z,NO,Z,O,Z,NO,NO,Z,Z],[Z,NO,Z,I,Z,NI,Z,Z,Z,NI],[NO,Z,NI,Z,NI,Z,Z,Z,NO,Z]]
}
def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def conj(a):return a[0],-a[1]
def thesum(items):
 r=Z
 for x in items:r=add(r,x)
 return r
def phase(a):return (a[0]+10*a[1])%P # i -> 10, 10²=-1 mod101
PAULI=[[[O,Z],[Z,O]],[[Z,O],[O,Z]],[[Z,NI],[I,Z]],[[O,Z],[Z,NO]]]
def bop_basis(n):
 M=[]
 for i in range(n):
  M.append([(i,i,O)])
 for i,j in combinations(range(n),2):
  M.append([(i,j,O),(j,i,O)])
  M.append([(i,j,I),(j,i,NI)])
 return M
def rows(W,p):
 n=len(W);E=bop_basis(n);R=[]
 for i,j in combinations(range(n),2):
  cs=[]
  for e in E:
   cs.append(thesum(mul(mul(conj(W[i][a*n+r]),mul(p[a][b],v)),W[j][b*n+s])
                   for a,b in product(range(2),repeat=2) for r,s,v in e))
  R.append([z[0] for z in cs]);R.append([z[1] for z in cs])
 return R
def rref(M):
 A=[[x%P for x in row] for row in M];r=0;pivot=[]
 for j in range(len(A[0])):
  ii=next((i for i in range(r,len(A)) if A[i][j]),None)
  if ii is None:continue
  A[r],A[ii]=A[ii],A[r];s=pow(A[r][j],-1,P);A[r]=[(s*x)%P for x in A[r]]
  for i in range(len(A)):
   if i==r:continue
   z=A[i][j];A[i]=[(x-z*y)%P for x,y in zip(A[i],A[r])]
  pivot.append(j);r+=1
  if r==len(A):break
 return A,pivot
def determinant(M):
 A=[[x%P for x in row] for row in M];ans=1
 for i in range(len(A)):
  j=next((j for j in range(i,len(A)) if A[j][i]),None)
  if j is None:return 0
  if j!=i:A[i],A[j]=A[j],A[i];ans=-ans
  z=A[i][i];ans=ans*z%P;t=pow(z,-1,P);A[i]=[x*t%P for x in A[i]]
  for j in range(i+1,len(A)):
   z=A[j][i];A[j]=[(x-z*y)%P for x,y in zip(A[j],A[i])]
 return ans%P
def matmul(A,B):
 return [[sum(x*y for x,y in zip(row,col))%P for col in zip(*B)] for row in A]
def certificate(W):
 n=len(W)
 for i,j in product(range(n),repeat=2):
  assert thesum(mul(conj(a),b) for a,b in zip(W[i],W[j]))==((4,0) if i==j else Z)
 C=rows(W,PAULI[0]);A,piv=rref(C);assert len(piv)==n*(n-1)
 dp=determinant([[r[i] for i in piv] for r in C]);assert dp
 free=[i for i in range(n*n) if i not in piv];N=[[0]*n for _ in range(n*n)]
 for j,i in enumerate(free):N[i][j]=1
 for j,i in enumerate(piv):N[i]=[-A[j][k]%P for k in free]
 L0=[matmul(rows(W,p),N) for p in PAULI[1:]]
 L=[[[L0[j][i][k] for k in range(n)] for j in range(3)] for i in range(n*(n-1))]
 mons=list(combinations_with_replacement(range(n),3));mi={x:i for i,x in enumerate(mons)}
 perm=[(p,(-1)**sum(p[i]>p[j] for i,j in combinations(range(3),2))) for p in permutations(range(3))]
 vectors=[];chosen=[];reduced={}
 for rr in combinations(range(len(L)),3):
  coeff=[0]*len(mons)
  for pp,sgn in perm:
   for a,b,c in product(range(n),repeat=3):
    at=mi[tuple(sorted((a,b,c)))]
    coeff[at]+=sgn*L[rr[0]][pp[0]][a]*L[rr[1]][pp[1]][b]*L[rr[2]][pp[2]][c]
  coeff=[x%P for x in coeff];r=coeff.copy()
  for i in sorted(reduced):
   z=r[i];r=[(x-z*y)%P for x,y in zip(r,reduced[i])]
  j=next((j for j,x in enumerate(r) if x),None)
  if j is not None:
   a=pow(r[j],-1,P);reduced[j]=[a*x%P for x in r];vectors.append(coeff);chosen.append(rr)
  if len(reduced)==len(mons):break
 assert len(reduced)==len(mons)
 dc=determinant(vectors);assert dc
 print(n,"scalar rank",len(piv),"pivot determinant",dp,"cubics",len(mons),"minor determinant",dc)
 print("  pivot",piv)
 print("  minor row triples",chosen)
 return dp,dc
def cross(W,V):
 n,m=len(W),len(V)
 # output i,j in column-major, input r,s in column-major
 M=[]
 for j,i in product(range(m),range(n)):
  row=[]
  for s,r in product(range(m),range(n)):
   row.append(phase(add(mul(conj(W[i][r]),V[j][s]),mul(conj(W[i][n+r]),V[j][m+s]))))
  M.append(row)
 return determinant(M)
R={n:certificate(W[n]) for n in (3,4,5)}
assert [R[n][1] for n in (3,4,5)]==[19,9,75],R
C=[[cross(W[a],W[b]) for b in (3,4,5)] for a in (3,4,5)]
assert C==[[49,67,3],[56,62,24],[40,54,6]],C
print("cross determinants:",C)
print("PASS exact orthogonality, scalar ranks, cubic spanning, all nine cross maps")
