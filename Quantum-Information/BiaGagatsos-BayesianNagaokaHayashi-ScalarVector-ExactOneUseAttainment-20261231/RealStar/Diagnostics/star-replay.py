import numpy as np
from scipy.linalg import eigh
rng=np.random.default_rng(1729)
max_err=0.
for n in [1,2,3,5]:
 for m in [1,2,4,6]:
  for rank in [1,min(n,m)]:
   for _ in range(3):
    a=.35; R=rng.normal(size=(m,m));B=R@R.T+.2*np.eye(m);B*=.65/np.trace(B)
    X=rng.normal(size=(n,rank))@rng.normal(size=(rank,m))
    # Construct the Fuchs–Caves eigenbasis, using SVD to avoid round-off
    # on zero eigenvalues of X^T X.
    bb,V=eigh(B); Bs=(V*np.sqrt(bb))@V.T; Bi=(V/np.sqrt(bb))@V.T
    U,S,Vh=np.linalg.svd(X@Bs,full_matrices=False)
    Hroot=(Vh.T*S)@Vh; K=Bi@Hroot@Bi; kk,v=eigh((K+K.T)/2)
    p=np.linalg.norm(X@v,axis=0)**2;b=np.einsum('ij,ij->j',v,B@v)
    q=np.sqrt(p*b);q[p<1e-20*np.max(p)]=0.;F=q.sum();s=np.sqrt(q/F)
    effects=[];reports=[]
    for j in range(m):
      if s[j]>0:
       for sign in [-1,1]:
        w=np.r_[s[j],sign*v[:,j]];effects.append(np.outer(w,w)/2);reports.append(sign*X@v[:,j]/s[j])
      else:
       w=np.r_[0,v[:,j]];effects.append(np.outer(w,w));reports.append(np.zeros(n))
    assert np.linalg.norm(sum(effects)-np.eye(m+1))<1e-9
    XX=np.array([sum(r[i]*E for r,E in zip(reports,effects)) for i in range(n)])
    assert np.linalg.norm(XX[:,0,1:]-X)<1e-8
    assert np.linalg.norm(XX[:,1:,0]-X)<1e-8
    G0=np.zeros((m+1,m+1));G0[0,0]=a;G0[1:,1:]=B
    pc=sum(np.dot(r,r)*np.trace(G0@E) for r,E in zip(reports,effects))
    formula=a*np.sum(X**2)+np.sum(S)**2
    max_err=max(max_err,abs(pc-formula)/(1+abs(formula)))
    # Actual physical L from the paired POVM, used for the witness.
    T=np.block([[sum(r[i]*r[j]*E[1:,1:] for r,E in zip(reports,effects)) for j in range(n)] for i in range(n)])
    Z=np.kron(np.eye(n),Bs);Tt=Z@T@Z
    wt=(X@Bs).reshape(-1)
    assert np.linalg.eigvalsh((Tt-np.outer(wt,wt)+(Tt-np.outer(wt,wt)).T)/2)[0]>-1e-7
    om=sum(np.outer(U[:,j],Vh[j]) for j in range(rank)).reshape(-1)
    assert abs(om@Tt@om-np.sum(S)**2)<1e-6
    assert abs(np.trace(Tt)-np.sum(S)**2)<1e-6
print('96 arbitrary real star first-moment samples, n=1/2/3/5, m=1/2/4/6, including rank deficiency: POVM, moment and nuclear witness checks passed.')
print('max normalized cost difference',max_err)
