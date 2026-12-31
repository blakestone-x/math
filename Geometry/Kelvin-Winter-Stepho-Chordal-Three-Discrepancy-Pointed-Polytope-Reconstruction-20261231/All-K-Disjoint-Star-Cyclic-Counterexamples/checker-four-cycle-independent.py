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
K=U*diag(1,2,4)*U.T
P=G+K; Qm=H+K
assert P.rank()==Qm.rank()==7 and P.is_positive_semidefinite and Qm.is_positive_semidefinite
assert P*C==zeros(n,k) and Qm*Cp==zeros(n,k)
for M,X in [(P,C),(Qm,Cp)]:
 v=X*X[:4,:].inv()*ones(4,1)
 ep=min([Q(1)]+[z[i]/(-2*v[i]) for i in range(4,n) if v[i]<0])
 c=z+ep*v
 assert all(x>0 for x in c) and M*c==zeros(n,1)
def sq(M,i,j):return M[i,i]+M[j,j]-2*M[i,j]
pairs=list(combinations(range(n),2))
spokes={(i,a(i)) for i in range(k)}|{(i,b(i)) for i in range(k)}
edges=[(i,j) for i,j in pairs if (i,j) not in spokes]
assert [ij for ij in pairs if sq(P,*ij)!=sq(Qm,*ij)]==sorted(spokes)
assert all(P[i,i]==Qm[i,i] for i in range(n))
count=metric=full=0
for pi in permutations(range(k)):
 for flip in product([0,1],repeat=k):
  sig=list(pi)+[b(pi[i]) if flip[i] else a(pi[i]) for i in range(k)]+[a(pi[i]) if flip[i] else b(pi[i]) for i in range(k)]
  count+=1
  if all(sq(P,i,j)==sq(Qm,sig[i],sig[j]) for i,j in edges):
   metric+=1
   if all(sq(P,i,j)==sq(Qm,sig[i],sig[j]) for i,j in pairs):full+=1
assert (count,metric,full)==(384,1,0)
print('PASS',pv,pvp,'rank',P.rank(),Qm.rank(),'automorphisms',count,metric,full)

