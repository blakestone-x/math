"""Exact certificate and dimension diagnostics. Use Python with NumPy and SymPy."""
from pathlib import Path
from math import isqrt
import numpy as np
from sympy import Matrix
from example import k, m, p, K, N, left_blocks, linear_constraints, form, negative_form


def certificate():
    # Line order j,a. First 21 fields give real parts in row a, then imaginary parts.
    # All complex128 operations use small Gaussian integers. The larger products
    # in the Hessian use integer arrays or symbolic integers.
    data = np.loadtxt(Path(__file__).with_name("certificate.txt"), dtype=np.int64)
    assert data.shape == (m*p, 2*p) and np.max(np.abs(data)) < 2**18
    D = (data[:, :p]+1j*data[:, p:]).reshape(m, p, p)
    assert np.array_equal(D, D.conj().transpose(0, 2, 1))
    assert not D[:, :k, :k].any()
    S = left_blocks()
    assert np.max(np.abs(S)) <= 2 and np.max(np.abs(K)) <= 1
    assert np.array_equal(K, K.conj().transpose(0, 2, 1))
    flat = K.reshape(m, -1)
    assert Matrix((flat@flat.conj().T).real.astype(int).tolist()).rank() == m
    assert not np.trace(K, axis1=1, axis2=2).any()
    assert not sum(A@B for A, B in zip(K, S)).any()
    assert np.trace(negative_form()) > 0
    # ρ=1/128, complementary blocks D/4096. Multiply quadratic by 9*128*4096.
    L = linear_constraints()
    assert np.max(np.abs(L)) <= 24
    R = 128*4096*(L.T@L)+2*k*k*(form(D)-32*negative_form())
    assert R.shape == (N, N) and np.array_equal(R, R.T)
    # A real symmetric matrix is positive definite iff det(xI+R)
    # has strictly positive coefficients (all its roots are real).
    coeffs = (-Matrix(R.tolist())).charpoly().all_coeffs()
    assert len(coeffs) == N+1 and min(coeffs) > 0
    print("D=9, k=3, n=24. Code, independence, stationarity verified.")
    print("Positive definite quadratic coefficient. Positive coefficients of det(xI+R):",
          len(coeffs))

    # Surjectivity at the code even using only directions perpendicular to both
    # designated planes. Reduction modulo a prime suffices.
    w = (p-k)*k
    V = np.vstack([np.eye(w), 1j*np.eye(w)]).reshape(2*w, p-k, k)
    cross = D[:, None, :k, k:] @ V
    Z = cross + cross.conj().transpose(0, 1, 3, 2)
    Z = k*Z - np.trace(Z, axis1=2, axis2=3)[:, :, None, None]*np.eye(k)
    Z = Z.transpose(1, 0, 2, 3).reshape(2*w, -1)
    J = np.hstack((Z.real, Z.imag)).astype(np.int64) % 65537
    rank = 0
    for row in J:
        if row.any():
            r = np.flatnonzero(row)[0]
            row = row*pow(int(row[r]), -1, 65537) % 65537
            J[:] = (J-J[:, r, None]*row) % 65537
            rank += 1
    assert rank == m*(k*k-1)
    print("Rank of the derivative at the code modulo 65537:", rank)


def dimensions():
    tested = 0
    for D in range(9, 4097):
        h = isqrt(D)
        m = D-1
        for k in range(3, h+5):
            b = (D+k*k+2*k-1)//(2*k) if k <= h else (D+h-1)//h
            if k == h+1 and D <= k*k-2:
                b = min(k, b)
            assert b < D and 2*k+m <= D*(k-1)+1
            assert 2*k+k*((m+1)//2) <= D*(k-1)+1
            s = b-1
            for r in range(2, min(k, s)+1):
                basic = D > r*(2*s-r)
                cross = r < k and ((k > s and m >= r*s) or m >= r*s+s-r)
                edge = r == s and ((r < k and r*r-r <= m <= r*r-2)
                                   or (r == k and m == k*k-2))
                assert basic or cross or edge
                if edge and r > 2:
                    assert D > (r-1)**2
            if k <= h:
                assert 0 <= b-k <= D-k*k <= 2*k*(b-k)
            elif b == (D+h-1)//h:
                assert 0 <= b-h <= D-h*h <= h*(b-h)
            else:
                d = k*k-m
                assert k >= 4 and 3 <= d <= k and b == k
                e = (d-(1 if d%2 else 2))//2
                clique = (1+isqrt(1+8*e))//2
                extra = e-clique*(clique-1)//2
                assert 0 <= extra < clique and clique+int(extra>0) <= k-2
            tested += 1
    print("Dimension pairs checked:", tested)


if __name__ == "__main__":
    certificate()
    from fourth_check import check
    check()
    import runpy
    from pathlib import Path
    runpy.run_path(str(Path(__file__).with_name("nine_check.py")))
    from cyclic_check import check as cyclic_inertia
    cyclic_inertia()
    dimensions()
    runpy.run_path(str(Path(__file__).with_name("tube_cups.py")))
    runpy.run_path(str(Path(__file__).with_name("meridians.py")))
    runpy.run_path(str(Path(__file__).with_name("transport.py")))
    runpy.run_path(str(Path(__file__).with_name("link_check.py")))
