"""Finite checks for approximate.tex. Run with Python, SymPy and NumPy."""
from itertools import combinations
import sympy as sp
import numpy as np


def norm2(X):
    return sp.expand((X.H * X).trace())


def support():
    # A maximal positive graph which first needs subspace iteration.
    B = sp.diag(10, sp.Rational(5, 4), sp.Rational(3, 4))
    A, k = B.H * B, 3
    t = sp.Rational(4, 3)
    S = sp.Matrix([[1, 0], [0, 1], [9, sp.Rational(1, 4)]])
    assert (S.H * (A - t * sp.eye(k)) * S).is_positive_definite
    z = sp.Matrix([-9, -sp.Rational(1, 4), 1])
    assert S.H*z == sp.zeros(2, 1) and norm2(B*z) > 4*norm2(z)
    V = A ** (5*k) * S
    P = V * (V.H * V).inv() * V.H
    I = sp.eye(k)
    assert P * P == P == P.H
    assert (4*I - (I-P)*A*(I-P)).is_positive_semidefinite
    assert (P*A*P - P/2).is_positive_semidefinite
    print("Exact projection check passed.")


def step(gamma):
    n, k, D = 13, 3, 5
    t, b = sp.Rational(9, 16), sp.Rational(3, 4)
    X = sp.eye(n)[:, :k] * sp.diag(1, 1, sp.Rational(5, 4))
    A = [sp.eye(n)] + [sp.zeros(n) for j in range(4)]
    A[1][0,0], A[1][1,1] = b, -b
    A[1][3,2] = A[1][2,3] = sp.Rational(1, 2)
    for a in range(2):
        A[1][4+a,a] = A[1][a,4+a] = gamma
    for j in range(2, D):
        for a in range(k):
            pos = 4 + (j-2)*k + a
            A[j][pos,a] = A[j][a,pos] = 1

    def tl(H):
        return H - sp.eye(k)*H.trace()/k

    def loss(V):
        return sum(norm2(tl(V.H*H*V)) for H in A)/norm2(V)**2

    f, R = loss(X), norm2(X)
    assert 1 <= R < 4
    M = sp.Matrix.hstack(*(H*X for H in A))
    blocks = [tl(X.H*H*X) - int(j == 0)*f*R*sp.eye(k)
              for j, H in enumerate(A)]
    B = sp.Matrix.vstack(*blocks)
    G = M*B
    assert M.rank() == n and B.rank() == 2
    assert norm2(G) < f**3 / (1024*D)
    P = sp.diag(1, 1, 0)
    assert B*P == B and (B.H*B - f**2/(128*D)*P).is_positive_semidefinite
    c = sp.eye(D)[:,2]
    Z = sp.kronecker_product(c, P)
    U = sp.diag(1, -1, 0) * gamma/(b*(1+t))
    Y = sp.zeros(n,k)
    Y[:k, :] = -t * U
    Y[4:7, :] = P
    E = B*U
    assert M.H * Y == Z + E and P*B.H*Z == sp.zeros(k)
    assert norm2(E) <= f*norm2(Y)/8

    def q(W):
        return sp.simplify(sum(
            norm2(tl(X.H*H*W + W.H*H*X)) + 2*(L*W.H*H*W).trace()
            for H,L in zip(A, blocks)) - 4*f*sp.re((X.H*W).trace())**2)

    basis = [(sp.eye(k)[:,a]*sp.eye(k)[a,:],1) for a in range(k)]
    for a, b in combinations(range(k), 2):
        unit = sp.eye(k)[:,a]*sp.eye(k)[b,:]
        basis.extend([(unit+unit.H,sp.S.Half), (sp.I*(unit-unit.H),sp.S.Half)])
    trials = [(sp.I*Y*H*P,weight) for H,weight in basis]
    assert sum(weight*norm2(W) for W,weight in trials) == 2*norm2(Y)
    assert sum(weight*q(W) for W,weight in trials) <= -2*f*norm2(Y)
    W = next(W for W,_ in trials if norm2(W) and q(W) <= -f*norm2(W))
    while norm2(W) > f/(4*D):
        W /= 2
    assert norm2(W) >= f/(16*D)
    assert min(loss(X+W), loss(X-W)) <= f - f**2/(2**11*D)
    print(f"Exact descent passed, n={n}, k={k}, D={D}, gamma={gamma}, f={f}.")


def channels():
    rng = np.random.default_rng(20261228)

    def frame(rows, cols):
        return np.linalg.qr(rng.normal(size=(rows, cols)) +
                            1j*rng.normal(size=(rows, cols)))[0]

    def psqrt(A):
        w, U = np.linalg.eigh(A)
        return (U*np.sqrt(np.where(w < 1e-12, 0., w))) @ U.conj().T

    count = 0
    for e,b,n,k in [(2,5,7,3),(5,2,6,3),(10,2,3,3),(3,10,10,2)]:
        for _ in range(10):
            Q = frame(n,k)
            errors = list(frame(e*b,n).reshape((e,b,n))) + [np.zeros((b,n))]
            W = np.hstack([A@Q for A in errors])
            K = W.conj().T@W
            def blocks(X):
                return X.reshape((e+1,k,e+1,k))
            Lambda = np.trace(blocks(K), axis1=1, axis2=3)/k
            L = np.kron(Lambda,np.eye(k))
            T = psqrt(K)-psqrt(L)
            S = np.trace(blocks(T@T), axis1=0, axis2=2)
            assert np.linalg.norm(S,2) <= np.sqrt(min(e+1,k*b))*np.linalg.norm(K-L)+1e-10
            count += 1
    print(f"Numerical recovery inequality passed on {count} singular Gram examples.")


if __name__ == '__main__':
    support()
    step(sp.S.Zero)
    step(sp.Rational(1, 2**16))
    channels()
