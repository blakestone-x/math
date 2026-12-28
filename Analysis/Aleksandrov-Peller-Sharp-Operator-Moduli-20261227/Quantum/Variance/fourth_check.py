"""A stationary four-plane with a semidefinite Hessian and strict fourth-order descent."""
from pathlib import Path
import numpy as np
import sympy as sp


def check():
    rows = np.loadtxt(Path(__file__).with_name("flat.txt"), dtype=np.int64)
    assert rows.shape == (27, 18) and np.max(np.abs(rows)) <= 660
    D = (rows[:, :9]+1j*rows[:, 9:]).reshape(3, 9, 9)
    assert np.array_equal(D, D.conj().transpose(0, 2, 1))
    K = np.zeros((3, 4, 4), complex)
    K[0,0,0], K[0,1,1] = 1, -1
    K[1,0,1] = K[1,1,0] = 1
    K[2,0,1], K[2,1,0] = -1j, 1j
    H = np.hstack(K)[:3]
    H[2,2] = H[2,4] = 1
    S = np.vstack((-np.diag([1,-1,1])@H[:,3:], np.eye(9)))
    assert not np.any(H@S)
    S = S.reshape(3,4,9)
    # Top blocks K/32, upper right S, lower blocks D/256.
    # Small Gaussian integers in binary64. Scale quadratic by 16*32*256.
    Y = np.vstack([np.eye(36), 1j*np.eye(36)]).reshape(72,9,4)
    C = S[:,None]@Y
    C = C + C.conj().transpose((0,1,3,2))
    C = 4*C - np.eye(4)*np.trace(C,axis1=2,axis2=3)[:,:,None,None]
    C = C.transpose(1,0,2,3).reshape(72,-1)
    L = np.vstack([C.real.T,C.imag.T]).astype(np.int64)
    blocks = sum(np.kron(d,a.T)-8*np.kron(np.eye(9),(a@a).T) for d,a in zip(D,K))
    T = np.block([[blocks.real,-blocks.imag],[blocks.imag,blocks.real]]).astype(np.int64)
    R = 32*256*(L.T@L)+32*T
    assert np.array_equal(R,R.T)
    coeffs = (-sp.Matrix(R.tolist())).charpoly().all_coeffs()
    assert all(c>0 for c in coeffs[:-9]) and all(c==0 for c in coeffs[-9:])
    print("D=4, k=4, n=13. Hessian inertia (positive, zero, negative): 63, 9, 0.")

    # Independent series calculation in the actual graph using the Gram inverse.
    def exact(X):
        return sp.Matrix(X.real.astype(int).tolist())+sp.I*sp.Matrix(X.imag.astype(int).tolist())

    rho = sp.Rational(1,32)
    K = [exact(a) for a in K]
    S = [exact(a) for a in S]
    D = [exact(a)/256 for a in D]
    W = sp.zeros(9,2)
    W[4,0], W[3,1] = 1,-1
    x = (W.H*D[0]*W)[0,0]/2
    assert x == sp.Rational(77,512)
    P = sp.zeros(9,2)
    P[5:7,:] = -x*K[2][:2,:2]*K[0][:2,:2]
    V = sp.zeros(9,2)
    for j in range(3):
        target = int(j==0)*x*sp.eye(2)-W.H*D[j]*W/2
        if j==0:
            assert target[0,:] == sp.zeros(1,2)
            V[0,:] = target[1,:]
        else:
            V[4*j-1:4*j+1,:] = target
    X = [sp.eye(13)[:,:4], sp.zeros(4).col_join(sp.zeros(9,2).row_join(W)),
         sp.zeros(4).col_join(P.row_join(V))]
    zero = sp.zeros(4)
    def moment(A):
        return [sum((X[i].H*A*X[j] for i in range(3) for j in range(3) if i+j==h),
                    zero).expand() for h in range(5)]

    gram = moment(sp.eye(13))
    inv = [sp.eye(4)]
    for h in range(1,5):
        inv.append(-sum((gram[i]*inv[h-i] for i in range(1,h+1)), zero))
    loss = [0]*5
    for a,b,d in zip(K,S,D):
        M = moment((rho*a).row_join(b).col_join(b.H.row_join(d)))
        B = [sum((inv[i]*M[h-i] for i in range(h+1)),zero).expand() for h in range(5)]
        for h in range(5):
            for i in range(h+1):
                j = h-i
                loss[h] += (B[i]*B[j]).trace()-B[i].trace()*B[j].trace()/4
    loss = [sp.simplify(c) for c in loss]
    assert loss[0]>0 and loss[1:4]==[0,0,0] and loss[4]<0
    print("Exact graph loss through degree four:",loss)


if __name__ == "__main__":
    check()
