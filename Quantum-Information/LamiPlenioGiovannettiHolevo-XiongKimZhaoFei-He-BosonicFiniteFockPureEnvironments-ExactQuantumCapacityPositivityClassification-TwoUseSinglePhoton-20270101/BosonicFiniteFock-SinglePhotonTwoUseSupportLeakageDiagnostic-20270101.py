"""Independent Fock coefficient and SVD support diagnostic (not a proof)."""
from itertools import product
from math import comb, factorial, sqrt
from fractions import Fraction
import numpy as np

def amp(m,k,T):
    t,r=sqrt(T),sqrt(1-T)
    z=0.
    if k>=1:
        z+=comb(m,k-1)*t**(k-1)*r**(m-k+2)
    if k<=m:
        z-=comb(m,k)*t**(k+1)*r**(m-k)
    return z*sqrt(factorial(k)*factorial(m+1-k)/factorial(m))

def mat(T,sign):
    ind=[(a,b) for a,b in product(range(4),repeat=2) if a+b<=3]
    ix={x:i for i,x in enumerate(ind)}
    A=np.zeros((len(ind),len(ind)))
    for m,c in [((1,0),1/sqrt(2)),((0,1),sign/sqrt(2))]:
        for k in product(range(m[0]+2),range(m[1]+2)):
            ell=tuple(mi+1-ki for mi,ki in zip(m,k))
            A[ix[k],ix[ell]]+=c*amp(m[0],k[0],T)*amp(m[1],k[1],T)
    return A

def leak(T):
    G,H=mat(T,1),mat(T,-1)
    u,s,vh=np.linalg.svd(G,full_matrices=True)
    k=sum(s>1e-12)
    assert abs(np.linalg.norm(G)-1)<1e-13
    assert abs(np.linalg.norm(H)-1)<1e-13
    assert abs(np.sum(G*H))<1e-13
    LB=np.linalg.norm(u[:,k:].T@H)**2
    LE=np.linalg.norm(H@vh[k:].T)**2
    return LB-LE,k

def exact(T):
    R=1-T; b=R-T
    return 2*R*T*b*R*T*(4*b*b+R*T)/((b*b+T*T)*(b*b+R*R))

errs=[]
for t in ["0.0001","0.001","0.01","0.1","0.2","0.3","0.49"]:
    T=Fraction(t)
    y,k=leak(float(T)); z=exact(T)
    assert z>0 and k==6
    err=abs(y-float(z)); errs.append(err)
    assert err<5e-13
    print(f"tau={t:>6} rank={k} SVD={y:.16g} exact={float(z):.16g} abs_err={err:.3g}")
print(f"PASS 7 independent support calculations; maximum abs error {max(errs):.3g}")
