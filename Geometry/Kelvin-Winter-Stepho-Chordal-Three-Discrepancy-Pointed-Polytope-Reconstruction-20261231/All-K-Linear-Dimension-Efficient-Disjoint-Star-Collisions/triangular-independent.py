from sympy import Matrix, Rational as Q, zeros, diag, ones
from itertools import permutations,product,combinations
k=4;n=12
# Independent ordering interleaved (m_i,a_i,b_i) then reordered to use author's RREF coordinate ordering.
rho=list(map(Q,['1/20','1/10','1/20','2']))
ell=list(map(Q,['2/25','2/25','1/4','1/4']))
lam=list(map(Q,['1/10','1/10','5','1/125']))
mu=[lam[i]/ell[i]**2 for i in range(k)]
bp=[(rho[(i+1)%k]-ell[i]**2+lam[i]*(1-rho[(i+1)%k]))/(ell[i]**2-rho[i]*rho[(i+1)%k]) for i in range(k)]
be=[rho[i]*bp[i] for i in range(k)]
d=[1+be[i]-lam[i] for i in range(k)]
dp=[1+bp[i]-mu[i] for i in range(k)]
w=[Q(1)]
for i in range(k-1):w.append(w[-1]/(lam[i]*mu[i]))
assert w[-1]/(lam[-1]*mu[-1])==w[0]
p=[w[i]/(be[i]+bp[i]) for i in range(k)]
r=[lam[(i-1)%k]*bp[i]/d[(i-1)%k] for i in range(k)]
assert r==[mu[(i-1)%k]*be[i]/dp[(i-1)%k] for i in range(k)]
m=lambda i:i; a=lambda i:4+i; b=lambda i:8+i
D=zeros(n); C=zeros(n,k); Cp=zeros(n,k)
for i in range(k):
 j=(i+1)%k
 D[m(i),a(i)]=D[a(i),m(i)]=p[i]
 D[m(i),b(i)]=D[b(i),m(i)]=-p[i]*r[i]
 for X,u,v,z in [(C,be,lam,d),(Cp,bp,mu,dp)]:
  X[m(i),i]=1; X[a(i),i]=u[i]; X[m(j),i]=-v[i]; X[b(j),i]=-z[i]
assert D.rank()==8 and C.T*D*Cp==zeros(k)
A=C.T*D*C; Ap=Cp.T*D*Cp
def piv(X):
 ds=[Q(1)]+[X[:i,:i].det() for i in range(1,k+1)]
 return [ds[i+1]/ds[i] for i in range(k)]
pv,pvp=piv(A),piv(-Ap)
assert all(x>0 for x in pv+pvp)
H=D*C*A.inv()*C.T*D
G=-D*Cp*Ap.inv()*Cp.T*D
assert H-G==D and G*C==zeros(n,k) and H*Cp==zeros(n,k)
z=Matrix([0]*4+r+[1]*4)
assert D*z==zeros(n,1)
U=Matrix.hstack(*Matrix.hstack(C,Cp,z).T.nullspace())
assert U.shape==(12,3)
from sympy import ilcm
from math import prod
from itertools import combinations,permutations,product
def intcols(X):
 return X*diag(*[ilcm(*[v.q for v in X[:,j]]) for j in range(X.cols)])
ZU=intcols(U)
v=Matrix([49810205065080757,-17627088510875200,-102399381864189850])
Y=ZU*Matrix([[v[1],v[2]],[-v[0],0],[0,-v[0]]])
P2=G+Y*Y.T; Q2=H+Y*Y.T
assert P2.rank()==Q2.rank()==6 and P2.is_positive_semidefinite and Q2.is_positive_semidefinite and Q2-P2==D
for M,X in [(P2,C),(Q2,Cp)]:
 v=X*X[:4,:].inv()*ones(4,1)
 ep=min([Q(1)]+[z[i]/(-2*v[i]) for i in range(4,n) if v[i]<0])
 c=z+ep*v
 assert all(x>0 for x in c) and M*c==zeros(n,1)
def coords(M):
 return intcols(Matrix.hstack(*M.columnspace()))
def hull(X):
 dim=X.cols; X=Matrix.hstack(ones(n,1),X)
 assert X.rank()==dim+1
 facets=set();exam=0
 for sub in combinations(range(n),dim):
  B=X[list(sub),:]
  ns=B.nullspace()
  if len(ns)!=1:continue
  v=X*ns[0];exam+=1
  if all(t>=0 for t in v) or all(t<=0 for t in v):
   assert any(t!=0 for t in v);facets.add(frozenset(i for i,t in enumerate(v) if t==0))
 def face(S):
  containing=[F for F in facets if S<=F]
  return bool(containing) and set.intersection(*(set(F) for F in containing))==set(S)
 assert all(face({i}) for i in range(n))
 ed={ij for ij in combinations(range(n),2) if face(set(ij))}
 return facets,ed,exam
Pcoord=coords(G);Qcoord=coords(H)
FP,EP,np=hull(Pcoord.row_join(Y));FQ,EQ,nq=hull(Qcoord.row_join(Y))
fp,ep,np0=hull(Pcoord);fq,eq,nq0=hull(Qcoord)
assert len(FP)==len(FQ)==32 and len(fp)==len(fq)==24
missing=set(combinations(range(n),2))-EP
spokes={(i,a(i)) for i in range(k)}|{(i,b(i)) for i in range(k)}
assert EP==EQ and missing==spokes|{(a(2),b(2))}
mid=[(r[i]*Y[a(i),:]+Y[b(i),:])/(1+r[i]) for i in range(k)]
def orient(i,j,l):return Matrix.vstack(mid[j]-mid[i],mid[l]-mid[i]).det()
assert all(orient(*t)<0 for t in [(0,1,3),(0,1,2),(1,3,2),(3,0,2)])
def sq(M,i,j):return M[i,i]+M[j,j]-2*M[i,j]
pairs=list(combinations(range(n),2))
assert {ij for ij in pairs if sq(P2,*ij)!=sq(Q2,*ij)}==spokes
assert all(P2[i,i]==Q2[i,i] for i in range(n))
others=[0,1,3];tri=[2,6,10];metric=full=count=0
for pi in permutations(others):
 for swap in product([0,1],repeat=3):
  for tau in permutations(tri):
   mapp=dict(zip(tri,tau))
   for i,j,s in zip(others,pi,swap):
    mapp[i]=j;mapp[a(i)]=b(j) if s else a(j);mapp[b(i)]=a(j) if s else b(j)
   count+=1
   if all(sq(P2,i,j)==sq(Q2,mapp[i],mapp[j]) for i,j in EP):
    metric+=1
    if all(sq(P2,i,j)==sq(Q2,mapp[i],mapp[j]) for i,j in pairs):full+=1
assert (count,metric,full)==(288,1,0)
print('PASS independent nullspace facets',len(FP),len(FQ),len(fp),len(fq),'full-rank hyperplane tests',np,nq,np0,nq0,'ranks',P2.rank(),Q2.rank(),'mid signs all negative','automorphisms',count,metric,full)

