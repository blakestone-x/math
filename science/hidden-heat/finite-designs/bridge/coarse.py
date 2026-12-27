"""An independent cell-centered harmonic finite-volume check, not used in the proof."""
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import spsolve

def solve(r,after,h=np.inf,fields=False):
    a=200*np.ones((16*r,32*r))
    a[14*r:,:4*r]=1
    a[:,3*r:4*r]=1
    a[:r,4*r:]=6
    if after:
        a[10*r:13*r,3*r:4*r]=200
    v=np.arange(a.size).reshape(a.shape)
    i=np.r_[v[:-1,:].ravel(),v[:,:-1].ravel()]
    j=np.r_[v[1:,:].ravel(),v[:,1:].ravel()]
    k=a.ravel()
    t=2/(1/k[i]+1/k[j])
    b=v[0,:]
    A=coo_matrix((np.r_[t,t,-t,-t,1/(.5/k[b]+r/h)],(np.r_[i,j,i,j,b],np.r_[i,j,j,i,b]))).tocsc()
    z=spsolve(A,np.full(a.size,1/r**2))
    assert np.max(np.abs(A@z-1/r**2)) < 1.e-8
    if fields: return a,z.reshape(a.shape)
    return z.max(),z.mean()

if __name__=="__main__":
    print("Steps/unit    Peak before   Peak after     Gain    Mean before   Mean after")
    for r in (1,2,4,8,16):
        u,a=solve(r,False)
        v,b=solve(r,True)
        print(f"{r:10d}  {u:13.6f} {v:12.6f} {100*(v/u-1):7.3f}% {a:12.6f} {b:12.6f}")
