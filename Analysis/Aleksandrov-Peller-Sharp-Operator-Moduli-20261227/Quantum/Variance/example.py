"""Data for the rank-three strict minimum. All arrays hold small Gaussian integers."""
import numpy as np

k, m, p = 3, 8, 21
N = 2*p*k
I = np.eye(k, dtype=complex)
E = lambda i, j: np.outer(I[i], I[j])
K = []
for a, b in ((0, 2), (1, 2), (0, 1)):
    K.extend([E(a, b)+E(b, a), 1j*(E(a, b)-E(b, a))])
K.extend([E(0, 0)-E(2, 2), E(1, 1)-E(2, 2)])
K = np.array(K)


def left_blocks():
    # An integral basis of the kernel of the horizontal stack of K_j,
    # starting with the three prescribed code vectors.
    H = np.hstack(K)
    U = np.zeros((m*k, k), complex)
    for j in range(k):
        U[2*j*k+2, j] = 1
        U[(2*j+1)*k+2, j] = 1j
    piv = [5, 11, 0]
    J = np.eye(m*k)[:, piv]
    assert np.array_equal(H@J, np.diag([1j, 1j, 1]))
    R = np.eye(m*k)-J@np.diag([-1j, -1j, 1])@H
    S = np.hstack([U, np.delete(R, piv+[2, 8, 14], axis=1)])
    assert S.shape == (m*k, p) and not np.any(H@S)
    return S.reshape(m, k, p)


def real_block(A):
    return np.block([[A.real, -A.imag], [A.imag, A.real]])


def linear_constraints():
    S = left_blocks()
    vec = np.vstack([np.eye(p*k), 1j*np.eye(p*k)]).reshape(N, p, k)
    V = S[:, None, :, :] @ vec
    W = V + V.conj().transpose(0, 1, 3, 2)
    W = k*W - np.trace(W, axis1=2, axis2=3)[:, :, None, None]*I
    W = W.transpose(1, 0, 2, 3).reshape(N, -1)
    return np.vstack([W.real.T, W.imag.T]).astype(int)


def form(D):
    return real_block(sum(np.kron(C, A.T) for C, A in zip(D, K))).astype(int)


def negative_form():
    return real_block(np.kron(np.eye(p), sum(A@A for A in K).T)).astype(int)
