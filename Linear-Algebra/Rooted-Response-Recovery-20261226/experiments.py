"""Numerical checks of the sharp witnesses and the large-n construction.

Uses NumPy. No random data are needed for the path or cluster experiments.
"""
from itertools import combinations, product
from math import atan2, comb, cos, pi, sin, sqrt
import numpy as np

from cutoff import inverse_diameter

A, B = 1., 4.


def jacobi(N):
    """Build the reciprocal extremizer with N+1 alternating spectral nodes.

    For the classical reciprocal approximant the error in the cosine
    parameter is proportional to Re[exp(i*(N-1)*theta)*(z+q)/(1+q*z)]
    with z=exp(i*theta), q=(sqrt(B)-sqrt(A))/(sqrt(B)+sqrt(A)).
    Its strictly increasing phase ranges from 0 to N*pi.
    """
    q = (sqrt(B)-sqrt(A))/(sqrt(B)+sqrt(A))
    def phase(t):
        return (N-1)*t + atan2((1-q*q)*sin(t), (1+q*q)*cos(t)+2*q)

    nodes = [1.]
    for i in range(1, N):
        lo, hi = 0., pi
        for _ in range(60):
            t = (lo+hi)/2
            if phase(t) < i*pi:
                lo = t
            else:
                hi = t
        nodes.append(cos((lo+hi)/2))
    nodes.append(-1.)
    z = np.array(nodes[::-1])
    x = (A+B)/2 + (B-A)*z/2
    weights = 1 / abs(np.prod(x[:, None]-x[None, :]+np.eye(N+1), axis=1))
    V = np.polynomial.chebyshev.chebvander(z, N)
    U, R = np.linalg.qr(np.sqrt(weights[:, None]/weights.sum())*V)
    U *= np.sign(R.diagonal())
    J = U.T @ (x[:, None]*U)
    assert np.max(abs(J-J[::-1, ::-1])) < 2e-12
    assert np.max(abs(np.tril(J, -2))) < 2e-12
    assert np.all(J.diagonal(1) > 0)
    # Remove off-path roundoff and enforce reversal symmetry.
    J = (J+J[::-1, ::-1])/2
    return np.diag(J.diagonal()) + np.diag(J.diagonal(1), 1) + np.diag(J.diagonal(1), -1)


def fold(r, m):
    """m=2 is the invisible-edge limit. m>=3 is a cycle."""
    N = 2*r + m - 2
    J = jacobi(N)
    E = np.eye(N+1)
    models = []
    for sign in (1, -1):
        if r == 0:
            H, g = J, (E[0]+sign*E[-1])/sqrt(2)
        else:
            U = np.column_stack([(E[i]+sign*E[N-i])/sqrt(2) for i in range(r)] +
                                list(E[r:N-r+1]))
            H, g = U.T @ J @ U, np.eye(r+m-1)[0]
        eig = np.linalg.eigvalsh(H)
        assert eig[0] >= A - 1e-12 and eig[-1] <= B + 1e-12
        models.append((H, g))
    return models


def gain(H, g, s, t):
    x = g[list(s)]
    return x @ np.linalg.solve(H[np.ix_(s, s)] + np.diag(t), x)


def test_folds():
    count = panels = 0
    local_error = full_error = 0.
    for N in range(1, 11):
        for r in range(N//2+1):
            m = N - 2*r + 2
            pair = fold(r, m)
            n = len(pair[0][1])
            for size in range(1, n):
                for s in combinations(range(n), size):
                    for loads in [np.zeros(size), (1+np.array(s))/5]:
                        x, y = [gain(H, g, s, loads) for H, g in pair]
                        local_error = max(local_error, abs(x-y))
                        panels += 1
            x, y = [g @ np.linalg.solve(H, g) for H, g in pair]
            full_error = max(full_error, abs(abs(x-y)-inverse_diameter(N+2, A, B)))
            count += 1
    assert local_error < 1e-12 and full_error < 1e-12
    print("Folded pairs:", count, "proper-subset comparisons:", panels)
    print("All local differences and sharp inverse-gap errors below 1e-12")


def test_clusters():
    # Cluster symmetry reduces every subset to three counts. Only the
    # normalized constant direction in each selected cluster contributes.
    r, k = 2, 6
    J = jacobi(r)
    c = (A+B)/2
    e = np.eye(r+1)
    vectors = [(e[0]+s*e[-1])/sqrt(2) for s in (1, -1)]
    expected = inverse_diameter(r+2, A, B)
    assert abs(abs(sum(s*(g @ np.linalg.solve(J, g))
                       for s, g in zip((1, -1), vectors))) - expected) < 1e-13
    print("Three clusters, full gap %.6f, all panels up to 6 at zero load" % expected)
    print("  n       max absolute     max relative    abs / q^3   rel / q^2")
    for m in (8, 16, 32, 64, 128, 256, 512):
        mx_abs = mx_rel = 0.
        for counts in product(range(k+1), repeat=3):
            if not 0 < sum(counts) <= k:
                continue
            D = np.diag(np.sqrt(np.asarray(counts)/m))
            local_H = c*np.eye(3)+D @ (J-c*np.eye(3)) @ D
            x, y = [(D@g) @ np.linalg.solve(local_H, D@g) for g in vectors]
            diff = abs(x-y)
            mx_abs = max(mx_abs, diff)
            if max(x, y):
                mx_rel = max(mx_rel, diff/max(x, y))
        q = k/(3*m)
        print(f"{3*m:4d}     {mx_abs:13.6e}    {mx_rel:13.6e}   "
              f"{mx_abs/q**3:9.6f}   {mx_rel/q**2:9.6f}")
        assert 0.001 < mx_abs/q**3 < 1 and 0.001 < mx_rel/q**2 < 1


def test_block_moments():
    rng = np.random.default_rng(20261226)
    n = 30
    Q, _ = np.linalg.qr(rng.normal(size=(n, n)))
    C = Q @ np.diag(np.linspace(0., 1-A/B, n)) @ Q.T
    g = rng.normal(size=n)
    g /= np.linalg.norm(g)
    count = 0
    for block_count in range(3, 9):
        blocks = np.array_split(np.arange(n), block_count)
        for r in range(1, min(5, block_count)+1):
            recovered = np.zeros(r)
            for size in range(1, r+1):
                # Collect coefficients in the inclusion-exclusion sum.
                factor = sum((-1)**(h-size)*comb(block_count-size, h-size)
                             for h in range(size, r+1))
                for group in combinations(blocks, size):
                    S = np.concatenate(group)
                    M, v = C[np.ix_(S, S)], g[S]
                    for j in range(r):
                        recovered[j] += factor*(g[S] @ v)
                        v = M @ v
            for j in range(r):
                assert abs(recovered[j] - g @ np.linalg.matrix_power(C, j) @ g) < 1e-11
                count += 1
    print("Block moment comparisons:", count)


if __name__ == "__main__":
    test_folds()
    test_clusters()
    test_block_moments()
    print("PASS")
