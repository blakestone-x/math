"""Algebraic/numerical controls for mean-probability and equilibrium covariance papers.
These test finite identities and local Gibbs initial profile, not the limit theorem."""
import sympy as S
import numpy as np
from scipy.linalg import expm
from fractions import Fraction
# exact quadratic semigroup dissipative identity and rank
A=S.Matrix([[0,2,0,0],[-2,0,3,0],[0,-3,0,1],[0,0,-1,0]])
B1=S.zeros(4); B1[0,1]=1;B1[1,0]=-1
B2=S.zeros(4); B2[2,3]=1;B2[3,2]=-1
B=[B1,B2];gamma=S.Rational(3,5)
def comm(M,B):return M*B-B*M
count=0
for k in range(1,7):
 M=S.Matrix(4,4,lambda i,j:S.Rational((i+j+1)*k+(i-j)**2, (i+j+2)*k+1))
 G=comm(M,A)+gamma*sum((comm(comm(M,b),b) for b in B),S.zeros(4))
 assert 2*S.trace(M*G)==-2*gamma*sum(S.trace(comm(M,b)**2) for b in B)
 assert all(comm(M,b).rank()<=4 for b in B)
 count+=1
print('exact commutator dissipation cases',count,'PASS')
# sphere covariance exact via coordinate fourth moments (traceless test)
for N in (1,2,3,7,12):
 d=4*N;R2=2*N
 v2=S.Rational(R2**2,d*(d+2))
 a=[S.Integer(i)-S.Rational(d-1,2) for i in range(d)]
 b=[(i%3)-S.Rational(sum(j%3 for j in range(d)),d) for i in range(d)]
 assert sum(a)==sum(b)==0
 cov=sum(ai*bj*v2*(3 if i==j else 1) for i,ai in enumerate(a) for j,bj in enumerate(b))/N
 assert cov==S.Rational(2,4*N+2)*sum(ai*bi for ai,bi in zip(a,b))
print('exact finite sphere covariance cases 5 PASS')

def mats(n):
 D=np.eye(n)-np.roll(np.eye(n),1,axis=1)
 K=D.T@D+np.eye(n)
 w,v=np.linalg.eigh(K)
 R=(v*w**(-.5))@v.T
 Sqrt=(v*w**.5)@v.T
 # 2 planar components each
 Khalf=np.kron(Sqrt,np.eye(2))
 E=[]
 for i in range(n):
  P=np.zeros((n,n));P[i,i]=1
  Q=.5*R@(D.T@P@D+P)@R
  e=np.zeros((4*n,4*n))
  e[:2*n,:2*n]=np.kron(Q,np.eye(2))
  e[2*n:,2*n:]=np.kron(.5*P,np.eye(2))
  E.append(e)
 return np.asarray(E),Khalf,D,R
err=[]
for n in (12,24,48,96):
 E,Khalf,D,R=mats(n); assert np.max(np.abs(E.sum(0)-np.eye(4*n)/2))<1e-12
 assert np.max(np.abs(np.trace(E,axis1=1,axis2=2)-2))<1e-12
 x=np.arange(n)/n;e0=1+.35*np.cos(2*np.pi*x)+.15*np.sin(4*np.pi*x)
 beta=2/e0; Q=R@(D.T@np.diag(beta)@D+np.diag(beta))@R
 C=np.zeros((4*n,4*n));C[:2*n,:2*n]=np.kron(np.linalg.inv(Q),np.eye(2))
 C[2*n:,2*n:]=np.kron(np.diag(1/beta),np.eye(2))
 profile=np.einsum('ijk,kj->i',E,C)
 err.append(np.max(np.abs(profile-e0)))
 phi=np.sin(2*np.pi*x);psi=1+np.cos(2*np.pi*x)
 Mphi=np.einsum('i,ijk->jk',phi,E);Mpsi=np.einsum('i,ijk->jk',psi,E)
 # exactly trace mean and approximate continuum inner product
 assert abs(np.trace(Mphi)-2*phi.sum())<1e-10
 assert abs(np.trace(Mphi@Mpsi)/n-phi@psi/n)<1e-10
print('local Gibbs profile error N=12,24,48,96:',*[f'{x:.9g}' for x in err])
assert all(err[i+1]<err[i] for i in range(len(err)-1))
# fixed fast history deterministic orthogonality and trace identity
n=8;E,Khalf,_,_=mats(n);A=np.block([[np.zeros((2*n,2*n)),Khalf],[-Khalf,np.zeros((2*n,2*n))]])
rng=np.random.default_rng(4);U=[np.eye(4*n)];theta=rng.uniform(size=n);eps=.03
for t in range(4):
 B=A.copy()
 for i in range(n):
  o=2*n+2*i;v=np.cos(2*np.pi*theta[i])/np.sqrt(eps)
  B[o,o+1]+=v;B[o+1,o]-=v
 U.append(expm(eps*B)@U[-1]);theta=(2*theta)%1
assert all(np.linalg.norm(V.T@V-np.eye(4*n),ord=2)<1e-12 for V in U)
phi=np.cos(2*np.pi*np.arange(n)/n);psi=np.sin(4*np.pi*np.arange(n)/n)
M=np.einsum('i,ijk->jk',phi,E);L=np.einsum('i,ijk->jk',psi,E)
for t in range(1,len(U)):
 for s in range(t):
  rel=U[t]@U[s].T
  a=np.trace((U[t].T@M@U[t])@(U[s].T@L@U[s]))
  b=np.trace(M@rel@L@rel.T)
  assert abs(a-b)<1e-11
print('deterministic finite orthogonality and interval trace identities 10 PASS')
