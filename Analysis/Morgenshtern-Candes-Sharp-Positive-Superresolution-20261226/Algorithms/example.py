"""A real, single-block numerical version of the LP. Python 3, NumPy, SciPy.
The experimental small instances use a supplied noise penalty and floating point.
Run with --full-size to also try a larger instance in the theorem's cutoff range.
"""
import sys
import numpy as np
import scipy
from scipy import sparse as sp
from scipy.optimize import linprog

def modes(n,j):
    phase=2*np.pi*np.outer(np.arange(1,j+1),np.arange(n))/n
    return np.vstack([np.ones(n),np.sqrt(2)*np.cos(phase),
                      np.sqrt(2)*np.sin(phase)])/np.sqrt(n)

def recover(y, f, r, kappa, delta):
    n=len(y)
    T=f/r
    rho=(1-1/kappa)/8
    b=int(rho*T)
    M=int((1-4*rho)*T/2)+b
    d=r*M
    m=d+b
    assert 2*f<n and m+d<=f
    # Column order: candidate, v, U, W, A. U and W are flattened in row order.
    # Each matrix variable multiplies the full difference matrix on the right.
    eye=sp.eye(n,format='csr')
    forward=eye[np.roll(np.arange(n),-1),:] - eye
    diffs=[eye]
    for l in range(1,r):
        diffs.append(forward@diffs[-1]*(n/(l*T)))
    D=sp.vstack(diffs,format="csr")
    bdim=r*n*n
    def blank(k,l):
        return sp.csr_matrix((k,l))
    # Real Fourier coordinates, orthonormal at the grid points
    low=sp.csr_matrix(modes(n,m))
    high=sp.csr_matrix(modes(n,(n-1)//2)[2*m+1:])
    if n%2==0:
        high=sp.vstack([high,(-1.)**np.arange(n)/np.sqrt(n)],format='csr')
    left=sp.csr_matrix(modes(n,d))
    h=high.shape[0]*n
    p=left.shape[0]*n
    diag=sp.csr_matrix((np.ones(n),(np.arange(n)*(n+1),np.arange(n))),
                       shape=(n*n,n))
    rows=[
        sp.hstack([low,-low,blank(2*m+1,2*bdim)]),
        sp.hstack([blank(h,2*n),sp.kron(high,D.T),blank(h,bdim)]),
        sp.hstack([sp.kron(left,eye)@diag,blank(p,n),
                   -sp.kron(left@sp.diags(y),D.T),-sp.kron(left,D.T)])]
    rhs=np.r_[low@y,np.zeros(h+p)]
    A=sp.vstack(rows,format='csr')
    # Split all signed coordinates except the candidate into +/-.
    eq=sp.hstack([A[:,:n],A[:,n:],-A[:,n:],blank(len(rhs),1)],format='csr')
    sums=sp.hstack([blank(n,n),sp.kron(eye,np.ones((1,r*n))),blank(n,bdim)])
    ub=sp.hstack([blank(n,n),sums,sums,-np.ones((n,1))],format='csr')
    penalty=np.r_[np.ones(n),np.zeros(bdim),np.ones(bdim)]
    cost=np.r_[np.zeros(n),penalty,penalty,delta]
    obj=linprog(cost, A_ub=ub,b_ub=np.zeros(n),A_eq=eq,b_eq=rhs,
                bounds=[(None,None)]*n+[(0,None)]*(len(cost)-n),
                method="highs",options={'presolve':True})
    assert obj.success,obj.message
    violation=max(np.max(np.abs(eq@obj.x-rhs)), np.max(ub@obj.x),0)
    assert violation<5e-6
    return obj.x[:n],obj.fun,violation


def demo(n,f,r,loc,amp):
    mu=np.zeros(n)
    mu[loc]=amp
    B=modes(n,f)
    clean=B.T@(B@mu)
    z=np.sin(2*np.pi*np.arange(n)*2/n)+0.4*np.cos(2*np.pi*np.arange(n)*5/n)
    z=z/np.linalg.norm(z,1)
    print(f'N={n} f={f} r={r} kappa=4 grid positions={loc} masses={amp}')
    for budget in [1e-3,1e-5]:
        fit,val,viol=recover(clean+budget*z,f,r,4,budget)
        diff=np.linalg.norm(fit-mu,1)
        print(f'noise={budget:g}  LP={val:.7g}  row error={viol:.3g}  '
              f'direct error={diff:.6g}  gain={diff/budget:.6g}',flush=True)

if __name__=="__main__":
    print("NumPy",np.__version__,"SciPy",scipy.__version__)
    demo(17,6,1,[3],[1])
    demo(21,8,2,[3,4],[1,-.9])
    if "--full-size" in sys.argv:
        demo(47,22,1,[3,21],[1,-.9])
