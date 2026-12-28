"""Optional numerical search for certificate.txt. Run verify.py for the exact test."""
from example import K, k, m, p, real_block, linear_constraints, form, negative_form
import numpy as np
from scipy.linalg import null_space, lstsq


def search():
    L = linear_constraints()
    U = null_space(L)
    indices = np.triu_indices(U.shape[1])
    D = np.zeros((m, p, p), complex)
    cols, coord = [], []
    for j in range(m):
        for a in range(p):
            for b in range(max(a, k), p):
                for z in ([1, 1j] if b > a else [1]):
                    H = np.zeros((p,p), complex)
                    H[a, b], H[b, a] = z, np.conj(z)
                    cols.append((U.T @ real_block(np.kron(H, K[j].T)) @ U)[indices])
                    coord.append((j, a, b, z))
    target = np.eye(U.shape[1])[indices]
    coef = lstsq(np.stack(cols, axis=1), target, cond=1e-9, lapack_driver="gelsy")[0]
    for c, (j, a, b, z) in zip(coef, coord):
        D[j, a, b] += round(c*4096)*z
        D[j, b, a] = np.conj(D[j, a, b])
    test = form(D)/4096
    print("Restriction spectrum", np.linalg.eigvalsh(U.T@test@U)[[0, -1]])
    for b in range(1, 14):
        rho = 2.**-b
        R = L.T@L/k**2+2*rho*test-2*rho*rho*negative_form()
        print(b, np.linalg.eigvalsh(R)[0])
    np.savetxt("certificate.txt", np.concatenate((D.real, D.imag), axis=2).reshape(m*p, -1), fmt="%d")


if __name__ == "__main__":
    search()
