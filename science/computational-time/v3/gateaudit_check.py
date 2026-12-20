"""Small independent checks of gateaudit.md and realtype.md, NumPy only.
Examples and index signs are checked, not the full representation theorem.
"""
from itertools import combinations, product
import numpy as np

def close(x,y):
    assert np.max(np.abs(np.asarray(x)-np.asarray(y))) < 2e-10

def skew(n):
    Q=np.eye(n,dtype=int)
    return np.array([np.outer(Q[i],Q[j])-np.outer(Q[j],Q[i])
                     for i,j in combinations(range(n),2)])
def bracket(a,b): return a@b-b@a

def form(n):
    data=[(1,2,3)]
    if n==7:
        data += [(1,4,5),(1,7,6),(2,4,6),(2,5,7),(3,4,7),(3,6,5)]
    a=np.zeros((n,n,n),dtype=int)
    for x,y,z in data:
        for i,j,k in ((x,y,z),(y,z,x),(z,x,y)):
            a[i-1,k-1,j-1]=1
            a[i-1,j-1,k-1]=-1
    return a

def trace_checks(n):
    a=form(n)
    tau=np.sum(a[0]**2)
    assert np.array_equal(np.einsum('ijk,ljk->il',a,a),tau*np.eye(n))
    # Lie algebra preserving the alternating form. Rows of columns
    # give [Z,a_v]-a_(Zv) for every skew basis Z.
    sk=skew(n)
    eq=np.stack([(bracket(z,a)-np.einsum('ij,ikl->jkl',z,a)).ravel()
                 for z in sk],axis=1)
    _,s,vt=np.linalg.svd(eq,full_matrices=False)
    zz=np.einsum('ij,jkl->ikl',vt[s<1e-10],sk)
    assert len(zz)=={3:3,7:14}[n]
    for i,j in product(range(n),repeat=2):
        b=bracket(a[i],a[j])
        close(np.einsum('kij,ij->k',zz,b),tau*zz[:,j,i])
        assert b[j,i]==np.sum(a[i,:,j]**2)
    # Binary relation t[a_i,a_j]+sF_ij=0. A nonzero t requires
    # s/t = tau/2 and s/t = tau/(d-1), so compare exactly.
    assert (tau*(n-1)==tau*2)==(n==3)
    print(f'd={n}, derivation dimension {len(zz)}, required ratios {tau}/2 and {tau}/{n-1}')

def bianchi_checks(zs,d):
    gram=np.einsum('aij,bij->ab',zs,zs)
    close(gram,np.eye(len(zs)))
    c=len(zs)/d
    close(-sum(z@z for z in zs),c*np.eye(d))
    for t in skew(d):
        p=sum(z*np.sum(z*t) for z in zs)
        close(sum(z@t@z for z in zs),-.5*p)
        close(-sum(bracket(z,bracket(z,t)) for z in zs),2*c*t-p)
    print(f'Bianchi and double bracket identities, d={d}, algebra dimension {len(zs)}')

def test():
    trace_checks(3)
    trace_checks(7)
    bianchi_checks(skew(3)/np.sqrt(2),3)
    # SO(3) on the five-dimensional traceless symmetric matrices.
    basis=[np.diag([1.,-1,0])/np.sqrt(2),np.diag([1.,1,-2])/np.sqrt(6)]
    basis.extend(abs(z)/np.sqrt(2) for z in skew(3))
    v=np.array(basis)
    zs=np.array([np.einsum('aij,bij->ab',v,bracket(z,v)) for z in skew(3)])
    zs=zs/np.linalg.norm(zs,axis=(1,2))[:,None,None]
    bianchi_checks(zs,5)
    eq=np.vstack([np.kron(z,np.eye(5))-np.kron(np.eye(5),z.T) for z in zs])
    assert np.linalg.matrix_rank(eq,tol=1e-10)==24
    print('Five-dimensional commutant rank test passed')
if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable Python assertions for this check.')
    test()
