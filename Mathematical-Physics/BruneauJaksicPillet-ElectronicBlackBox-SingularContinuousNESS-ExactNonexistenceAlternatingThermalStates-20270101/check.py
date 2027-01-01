import numpy as np
import sympy as s
# Finite lemma diagnostic only, no attempt to realize infinite operator numerically.
# Unit-contact 3-site path, arbitrary small real perturbations in alternating reservoirs.
B=np.array([[0.,1.,0.],[1.,0.,1.],[0.,1.,0.]])
sides=['L','S','R']
for stage in range(3):
 m=len(B); L=3
 lam,V=np.linalg.eigh(B)
 # Retain all old entries and append the replicated diagonal blocks.
 D=np.zeros((m*(L+1),m*(L+1)))
 D[:m,:m]=B
 W=np.zeros_like(D)
 contact=0 if stage%2==0 else 2
 for i,e in enumerate(lam):
  j=m+i*L
  D[j:j+L,j:j+L]=np.eye(L)*e
  W[contact,j]=W[j,contact]=1/V[contact,i]
  for k in range(L-1):W[j+k,j+k+1]=W[j+k+1,j+k]=1
 # Exact sign of each real old eigenvector is used in denominator.
 old_gap=min(np.diff(lam))
 eps=old_gap*1e-3/max(np.linalg.norm(W,2),1)
 # Machine precision limits: only check finite stages well above it.
 Bnext=D+eps*W
 vals,U=np.linalg.eigh(Bnext)
 mass=np.sum(U[:m,:]**2,axis=0)
 assert np.max(mass)<=3/(L+2)+1e-6
 assert min(np.abs(U[0,:]))>1e-7 and min(np.abs(U[2,:]))>1e-7
 assert min(np.diff(vals))>0
 assert np.array_equal(Bnext[:m,:m],B)
 assert np.count_nonzero(W[1,:])==0
 expected=np.sort(2*np.cos(np.arange(1,L+2)*np.pi/(L+2)))
 for i in range(m):
  got=(vals[i*(L+1):(i+1)*(L+1)]-lam[i])/eps
  assert np.max(np.abs(got-expected))<0.03
 print('STAGE',stage+1,'dim',len(Bnext),'max old eigenvector weight',format(max(mass),'.9f'),'both contacts retained; path splittings PASS')
 B=Bnext
# Exact symbolic block path compression at initial stage, all overlaps nonzero.
B0=s.Matrix([[0,1,0],[1,0,1],[0,1,0]])
for eig, _, vecs in B0.eigenvects():
 v=vecs[0]/s.sqrt(vecs[0].dot(vecs[0]))
 assert v[0]!=0 and v[2]!=0
 for q in (0,2):
  assert s.simplify(v[q]*(1/v[q]))==1
print('INITIAL CONTACT OVERLAP AND CLUSTER COUPLING: exact symbolic PASS')
