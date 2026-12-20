"""Numerical identities supporting four.md. Requires Python and NumPy.
All test arrays are synthetic. No proof or optimality assertion follows from these checks.
"""
import numpy as np

rng = np.random.default_rng(27291011)

def herm_basis(n):
    rows=[]
    for j in range(n):
        for k in range(j+1,n):
            E=np.zeros((n,n),complex)
            E[j,k]=1
            rows.extend([(E+E.T)/np.sqrt(2),1j*(E-E.T)/np.sqrt(2)])
    for j in range(1,n):
        rows.append(np.diag([1]*j+[-j]+[0]*(n-1-j))/np.sqrt(j*(j+1)))
    return np.asarray(rows)

def close(a,b,tol=1e-10):
    np.testing.assert_allclose(a,b,atol=tol,rtol=tol)

def comm(x,y):
    return x@y-y@x

def lift(a,b,alpha,eta):
    n=len(a)
    eye=np.eye(n)
    s=np.trace(b)/n
    q=b-s*eye
    dot=np.trace(a@q)/n
    return alpha*dot*eye+s*a+eta*((a@q+q@a)/2-dot*eye)

def verify_quantum():
    counter=0
    for n in (2,3,4,5):
        basis=herm_basis(n)
        g=basis.reshape(len(basis),-1)
        close(g.conj()@g.T,np.eye(len(g)))
        swap=np.eye(n*n).reshape(n,n,n,n).transpose(1,0,2,3).reshape(n*n,n*n)
        responses=[]
        for x in basis:
            profile=[]
            for y in basis:
                r=(-1j*comm(swap,np.kron(x,y))).reshape(n,n,n,n).trace(axis1=0,axis2=2)
                close(r,-1j*comm(x,y))
                profile.append(r)
                counter+=1
            responses.append(np.array(profile).ravel())
        r=np.array(responses)
        close(r.conj()@r.T,2*n*np.eye(n*n-1))
        for _ in range(12):
            a,b,c=(np.tensordot(rng.normal(size=len(basis)),basis,axes=1) for _ in range(3))
            alpha,eta=rng.uniform(.1,1.7,2)
            left=lift(a,lift(b,c,alpha,eta),alpha,eta)-lift(b,lift(a,c,alpha,eta),alpha,eta)
            right=(alpha-eta**2)*(np.trace(b@c)*a-np.trace(a@c)*b)/n+eta**2*comm(comm(a,b),c)/4
            close(left,right)
            t=rng.normal()
            z=lift(a,t*np.eye(n)+b,eta*eta,eta)
            u=np.trace(z)/n
            matrix=t*np.eye(n)+eta*b
            close(u*np.eye(n)+eta*(z-u*np.eye(n)),eta*(a@matrix+matrix@a)/2)
    print('Partial-swap responses',counter,'at n=2..5, maximal ranks 3, 8, 15, 24. Jordan identities 48 cases.')

def verify_adjoint():
    for n in (2,3):
        E=herm_basis(n)
        d=len(E)
        # Coordinates orthonormal in the negative Killing form.
        ad=np.array([np.einsum('aij,bji->ab',E,-1j*comm(x,E)).real for x in E])/np.sqrt(2*n)
        close(-np.sum(ad@ad,axis=0),np.eye(d))
        pairs=[(i,j) for i in range(d) for j in range(i+1,d)]
        beta=np.array([ad[i,:,j] for i,j in pairs]).T
        h=len(pairs)
        square=np.eye(d*d)
        wedge=np.array([(square[i*d+j]-square[j*d+i])/np.sqrt(2) for i,j in pairs])
        casimir=np.zeros((h,h))
        for x in ad:
            op=wedge@(np.kron(x,np.eye(d))+np.kron(np.eye(d),x))@wedge.T
            casimir-=op@op
        close(casimir,2*np.eye(h)-2*beta.T@beta)
        assert np.count_nonzero(np.abs(np.linalg.eigvalsh(casimir)-1)<1e-7)==d
    print('Adjoint exterior-square identity and eigenspaces checked at su(2), su(3).')

def verify_counterexamples():
    pauli=[np.eye(2),np.array([[1,0],[0,-1]]),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]])]
    pair=np.array([np.kron(a,b) for a in pauli for b in pauli])
    matrix=np.einsum('aij,bji->ab',pair,-.5j*comm(pair[5],pair))/4
    for d in (3,5,7,9):
        A=np.zeros((d+1,d+1))
        A[2:,2:]=np.kron(np.eye((d-1)//2),np.array([[0,-1],[1,0]]))
        B=np.zeros_like(A)
        B[1,0]=B[0,1]=1
        X=np.kron(A,B)+np.kron(B,A)
        response=X.reshape(d+1,d+1,d+1,d+1)[0,:,1:,:].transpose(1,0,2).reshape(d,-1)
        assert np.linalg.matrix_rank(response)==1
        for _ in range(20):
            def basis():
                w=rng.normal(size=d+1)
                w[:2]=0
                w/=np.linalg.norm(w)
                return np.stack([np.eye(d+1)[0],np.eye(d+1)[1],w,A@w],axis=1)
            W=np.kron(basis(),basis())
            close(W.T@W,np.eye(16))
            close(X@W,W@matrix)
    print('One-axis restricted interactions, rank 1 response and 80 invariant qubit-pair slices in d=3, 5, 7, 9.')

if __name__=='__main__':
    verify_quantum()
    verify_adjoint()
    verify_counterexamples()
