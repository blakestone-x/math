"""Adversarial complex-multiplicity checks of the NH scalar–vector formula.
These numerical tests are supplementary; the proof is analytical.
"""
import numpy as np
from scipy.linalg import solve_sylvester, null_space
from scipy.integrate import quad
rng=np.random.default_rng(1739)
def herm(a):return (a+a.conj().T)/2
def pd(k):
 R=rng.normal(size=(k,k))+1j*rng.normal(size=(k,k))
 return herm(R@R.conj().T)+.2*np.eye(k)
def case(n,s,v):
 A,B=pd(s),pd(v); z=np.trace(A).real+n*np.trace(B).real; A/=z;B/=z
 C=rng.normal(size=(s,v))+1j*rng.normal(size=(s,v))
 C*=.4*min(np.linalg.eigvalsh(A)[0],np.linalg.eigvalsh(B)[0])/(n*np.linalg.norm(C,2))
 dim=s+n*v; G0=np.zeros((dim,dim),complex);G0[:s,:s]=A;G0[s:,s:]=np.kron(B,np.eye(n))
 G=[]
 for i in range(n):
  Gi=np.zeros_like(G0);Gi[:s,s:]=np.kron(C,np.eye(n)[i:i+1]);Gi[s:,:s]=Gi[:s,s:].conj().T;G.append(Gi)
  for sign in [-1,1]:assert np.linalg.eigvalsh(G0+sign*n*Gi)[0]>-1e-12
 D=solve_sylvester(A,n*B,2*C)
 q=np.trace(A@D@D.conj().T).real+n*np.trace(B@D.conj().T@D).real-4*np.trace(C.conj().T@D).real
 aa,U=np.linalg.eigh(A);bb,V=np.linalg.eigh(B); CC=U.conj().T@C@V
 formula=-4*np.sum(np.abs(CC)**2/(aa[:,None]+n*bb[None,:]))
 assert abs(q-formula)<1e-11
 # Explicit analytic optimizer of NH relaxation.
 alpha=D@D.conj().T;beta=n/(n+2)*D.conj().T@D;gamma=beta
 X=[];L=[]
 for i in range(n):
  Xi=np.zeros_like(G0);Xi[:s,s:]=np.kron(D,np.eye(n)[i:i+1]);Xi[s:,:s]=Xi[:s,s:].conj().T;X.append(Xi)
  row=[]
  for j in range(n):
   Lij=np.zeros_like(G0);Lij[:s,:s]=(i==j)*alpha
   sym=np.outer(np.eye(n)[i],np.eye(n)[j])+np.outer(np.eye(n)[j],np.eye(n)[i])
   Lij[s:,s:]=(i==j)*np.kron(beta,np.eye(n))+np.kron(gamma,sym);row.append(Lij)
  L.append(row)
 Xc=np.vstack(X);LL=np.block(L)
 assert np.linalg.eigvalsh(herm(LL-Xc@Xc.conj().T))[0]>-1e-10
 sdp=(sum(np.trace(G0@L[i][i])-2*np.trace(G[i]@X[i]) for i in range(n))/n).real
 assert abs(sdp-formula)<1e-11
 # Real projective simplex in each complex SVD-paired block.
 u=np.sqrt((n+1)/n)*null_space(np.ones((1,n+1))).T
 U,dd,Vh=np.linalg.svd(D,full_matrices=True)
 V=Vh.conj().T; effects=[]; reports=[]
 for j,d in enumerate(dd):
  for l in range(n+1):
   psi=np.concatenate([U[:,j],np.sqrt(n)*np.kron(V[:,j],u[:,l])])/np.sqrt(n+1)
   M=np.outer(psi,psi.conj());r=np.sqrt(n)*d*u[:,l]
   post=np.array([np.trace(Gi@M).real for Gi in G])/np.trace(G0@M).real
   assert np.linalg.norm(post-r)<1e-10
   effects.append(M);reports.append(r)
 for j in range(len(dd),s):
  psi=np.concatenate([U[:,j],np.zeros(n*v)]);effects.append(np.outer(psi,psi.conj()));reports.append(np.zeros(n))
 for j in range(len(dd),v):
  for i in range(n):
   psi=np.concatenate([np.zeros(s),np.kron(V[:,j],np.eye(n)[i])]);effects.append(np.outer(psi,psi.conj()));reports.append(np.zeros(n))
 assert np.linalg.norm(sum(effects)-np.eye(dim))<1e-10
 assert np.linalg.norm(np.array([np.trace(a@b) for a in effects for b in effects]).reshape(dim,dim)-np.eye(dim))<1e-10
 risk=sum((np.dot(r,r)*np.trace(G0@M).real-2*sum(r[i]*np.trace(G[i]@M).real for i in range(n)))/n for M,r in zip(effects,reports))
 assert abs(risk-formula)<1e-11
 return abs(risk-formula)
err=0
for n in [2,3,4,5]:
 for s,v in [(1,1),(2,3),(3,2),(3,3)]:
  for _ in range(5):err=max(err,case(n,s,v))
print('80 full-rank finite-prior complex-multiplicity models verified; max error=',err)
R=np.pi/4;c=quad(lambda r:r**3*np.sin(r)*np.cos(r),0,R)[0]/R**3
a=3/R**3*quad(lambda r:r*r*np.cos(r)**2,0,R)[0];b=(1-a)/3
print('Source single-use noiseless R=pi/4:')
print('a,b,c:',a,b,c)
print('NH,physical:',R*R/5-4*c*c)
print('SLD:',R*R/5-4*c*c/(a+b))
print('ratio:',(R*R/5-4*c*c)/(R*R/5-4*c*c/(a+b)))
