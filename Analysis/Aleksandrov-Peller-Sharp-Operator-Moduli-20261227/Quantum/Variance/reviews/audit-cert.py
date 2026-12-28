"""Independent verification via graph-coordinate coefficients and integer pivots.
Only small exact Gaussian integers and binary64 products below 2^53 before
casting to Python ints. No matrix formulas imported from the main script.
"""
from pathlib import Path
import numpy as np
p,m,k=21,8,3
data=np.loadtxt(Path(__file__).resolve().parents[1] / "certificate.txt",dtype=int)
D0=data.reshape(m,p,2,p).transpose(0,2,1,3)
D=D0[:,0]+1j*D0[:,1]
assert np.array_equal(D,D.conj().transpose(0,2,1)) and not np.any(D[:,:k,:k])
K=np.zeros((m,k,k),dtype=complex)
for j,(a,b) in enumerate(((0,2),(1,2),(0,1))):
    K[2*j,a,b]=K[2*j,b,a]=1
    K[2*j+1,a,b]=1j
    K[2*j+1,b,a]=-1j
K[6,0,0]=K[7,1,1]=1
K[6,2,2]=K[7,2,2]=-1
S=np.zeros((24,p),dtype=complex)
for j in range(3):
    S[6*j+2,j]=1
    S[6*j+5,j]=1j
for t,a in enumerate([l for l in range(24) if l not in (0,5,11,2,8,14)],3):
    S[a,t]=1
    a0,a1,a2=K[a//3,:,a%3]
    S[5,t],S[11,t],S[0,t]=1j*a0, 1j*a1, -a2
R=S.reshape(m,k,p)
assert not np.any((K@R).sum(0))
Y=np.vstack((np.eye(p*k),1j*np.eye(p*k))).reshape(2*p*k,p,k)
L0=R[:,None,:,:]@Y
L0+=L0.conj().transpose(0,1,3,2)
L=k*L0-np.trace(L0,axis1=-1,axis2=-2)[...,None,None]*np.eye(k)
def flatten(X):return X.reshape(len(Y),-1)
def gram(U,V):return (flatten(U).conj()@flatten(V).T).real
A=sum(gram(Lj,Lj) for Lj in L)
B=sum(gram(Y,Dj@Y@Kj) for Dj,Kj in zip(D,K))
C=sum(gram(Y@Kj,Y@Kj) for Kj in K)
assert np.array_equal(B,B.T)
for den in [128]:
    Q=(den*den*4096)*A+2*k*k*den*B-2*k*k*4096*C
    assert np.array_equal(Q,Q.astype(int))
    rows=Q.astype(int).tolist()
    old=1
    for i,row in enumerate(rows):
        pivot=row[i]
        assert pivot>0
        for other in rows[i+1:]:
            for j in range(i+1,len(row)):
                v,r=divmod(pivot*other[j]-other[i]*row[j],old)
                assert not r
                other[j]=v
        old=pivot
    print("positive exact pivots",len(rows),"determinant digits",len(str(old)))
