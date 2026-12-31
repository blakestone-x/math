import itertools,math
import numpy as np

def projective(p,d):
    return np.array([ (0,)*i+(1,)+tail for i in range(d+1) for tail in itertools.product(range(p),repeat=d-i)],dtype=np.int64)

def rank(A,p):
    A=A.copy()%p
    r=0
    for c in range(A.shape[1]):
        idx=np.flatnonzero(A[r:,c])
        if not len(idx): continue
        k=r+int(idx[0]); A[[k,r]]=A[[r,k]]
        A[r,:]=(A[r,:]*pow(int(A[r,c]),-1,p))%p
        A[r+1:,:]=(A[r+1:,:]-A[r+1:,c,None]*A[r,:])%p
        r+=1
        if r==A.shape[0]:break
    return r
for p,d in [(3,k) for k in range(1,6)]+[(5,k) for k in range(1,5)]+[(7,k) for k in range(1,4)]:
    pts=projective(p,d); n=len(pts); A=(pts@pts.T%p==0).astype(np.int64)
    aug=np.vstack([A,np.ones(n,dtype=np.int64)])
    r2=rank(aug,2);rp=rank(aug,p)
    assert n==(p**(d+1)-1)//(p-1)
    assert r2==n
    assert rp==1+math.comb(d+p-1,p-1)
    print(p,d,n,r2,rp,(r2+1)//2,((p-1)*rp+p-1)//p,flush=True)
