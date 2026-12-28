"""Finite checks for the rotating-tree examples. Requires Python 3 and NumPy.

The Haar calculations use exact rationals. The polar, pinching and tensor
calculations use double precision and a fixed seed. No asymptotic conclusion
is drawn from these tests.
"""
from fractions import Fraction as Q
from itertools import product
import math
import os

for variable in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[variable] = "1"

import numpy as np


def active_haar(depth):
    """Trace witness on the collinear subset given by every second bit."""
    n = 2**depth
    rho = Q(1, 400*depth)
    r = [rho**(2*j+1) for j in range(depth)]
    words = list(product((0, 1), repeat=depth))
    x = [sum(a*b for a, b in zip(r, word)) for word in words]
    f = [sum((-1)**(j+1)*r[j]*bit for j, bit in enumerate(word))/2
         for word in words]
    out = [[Q(0)]*n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            level = depth - (i ^ j).bit_length() + 1
            kernel = 1/(n*(x[i]-x[j]))
            assert (x[i]-x[j])*kernel == Q(1, n)
            value = (f[i]-f[j])*kernel
            assert abs(n*value-Q((-1)**level, 2)) <= rho/(1-2*rho)
            assert abs(n*value) <= 1
            out[i][j] = out[j][i] = value

    total = 0
    for level in range(1, depth+1):
        size = n >> (level-1)
        signs = [1]*(size//2)+[-1]*(size//2)
        ideal = Q(size, 2*n)*(-Q((-1)**level, 2) + sum(
            Q((-1)**(level+s), 2**(s+1)) for s in range(1, depth-level+1)))
        assert abs(ideal) >= Q(size, 4*n)
        for start in range(0, n, size):
            value = sum(a*b*out[start+i][start+j] for i, a in enumerate(signs)
                        for j, b in enumerate(signs))/size
            assert abs(value-ideal) <= Q(size, n)*rho/(1-2*rho)
            assert abs(value) >= Q(size, 5*n)
            total += abs(value)
    assert total >= Q(depth, 5)


def planar_haar(h):
    """Operator witness. Check Haar eigenvectors of the leading matrices
    and absolute row sums of the actual commutator errors."""
    n = 2**h
    rho = Q(1, 200*h)
    r = [rho**j for j in range(h)]
    signs = [(-1)**(1+j//2) for j in range(h)]
    axes = [(Q(1), Q(0)), (Q(4, 5), Q(3, 5))]
    # Two coordinates and the same alternating function on every second bit.
    coefficients = [[axes[j % 2][a] for j in range(h)] for a in range(2)]
    coefficients.append([Q(s, 2) for s in signs])
    words = list(product((0, 1), repeat=h))
    values = [[sum(b*t*c for b, t, c in zip(word, r, row)) for word in words]
              for row in coefficients]
    for i in range(n):
        for j in range(i):
            assert (values[2][i]-values[2][j])**2 <= sum(
                (row[i]-row[j])**2 for row in values[:2])

    for a, row in enumerate(values):
        weights = [s*t for s, t in zip(signs, coefficients[a])]
        leading = [[Q(0)]*n for _ in range(n)]
        for i in range(n):
            error = 0
            for j in range(n):
                if i == j:
                    continue
                k = h - (i ^ j).bit_length()
                sibling_average = Q(2**(k+1), n)
                kernel = signs[k]*(2*words[i][k]-1)*sibling_average/r[k]
                leading[i][j] = weights[k]*sibling_average
                error += abs((row[i]-row[j])*kernel-leading[i][j])
            assert error <= 2*h*rho/(1-rho)
            assert sum(leading[i]) == sum(weights)
        if a < 2:
            assert abs(sum(weights)) <= 2
        else:
            assert sum(weights) == Q(h, 2)
        for k in range(h):
            size = n >> k
            lam = -weights[k]+sum(weights[k+1:])
            if a < 2:
                assert abs(lam) <= 5
            for start in range(0, n, size):
                mid, end = start+size//2, start+size
                for i, line in enumerate(leading):
                    sign = int(start <= i < mid) - int(mid <= i < end)
                    assert sum(line[start:mid])-sum(line[mid:end]) == sign*lam


TOL = 2e-8


def adj(a):
    return a.conj().T


def close(a, b):
    np.testing.assert_allclose(a, b, atol=TOL, rtol=TOL)


def norm(a, p):
    """Schatten norm, stacking the components of a matrix column."""
    singular = np.linalg.svd(a.reshape(-1, a.shape[-1]), compute_uv=False)
    return np.linalg.norm(singular, ord=p)


def random_matrix(rng, shape):
    return rng.standard_normal(shape)+1j*rng.standard_normal(shape)


def polar(a):
    left, s, right = np.linalg.svd(a, full_matrices=False)
    return left @ right, s, adj(right)


def polar_cases(rng):
    """Pad by zero columns, including singular and identically zero pinches."""
    n, d = 6, 3
    size = n*d
    group = np.tile(np.arange(n)//2, d)
    mask = group[:, None] == group[None, :]
    count = 0
    for case in ("generic", "zero pinch", "singular", "zero loss", "small loss"):
        c = random_matrix(rng, (size, size))
        c[:, n:] = 0
        if case == "zero pinch":
            c[mask] = 0
        if case == "singular":
            c[:, 1::2] = 0
        if case == "zero loss":
            c[~mask] = 0
        if case == "small loss":
            c[~mask] *= 1e-4
        u, z0, x = polar(c)
        v, y = np.zeros_like(c), np.zeros_like(c)
        b0 = np.empty(size)
        for label in np.unique(group):
            indices = np.flatnonzero(group == label)
            square = np.ix_(indices, indices)
            v[square], b0[indices], y[square] = polar(c[square])
        alpha = adj(y) @ x
        beta = adj(v @ y) @ (u @ x)
        close(adj(beta) @ beta, np.eye(size))
        for p in (1, 1+1e-7, 1.05, 1.5, 2):
            scale = np.linalg.norm(z0, ord=p)
            z, b = z0/scale, b0/scale
            eps = sum(z**p)-sum(b**p)
            close(sum(z**p), 1)
            assert eps >= -TOL
            if case == "zero pinch":
                close(eps, 1)
            if case == "zero loss":
                close(eps, 0)
            # At p=1 the zeroth power equals one even on null spaces.
            cross = z[None, :]*b[:, None]**(p-1)
            coeff = (z[None, :]**p+(p-1)*b[:, None]**p)/p
            pairing = cross*(alpha.conj()*beta).real
            close(pairing.sum(), sum(b**p))
            losses = coeff*(abs(alpha)**2+abs(beta)**2)/2-pairing
            weighted = abs(alpha-beta)**2*z[None, :]**p
            assert np.min(losses-weighted/(4*p)) >= -TOL
            close(losses.sum(), eps/p)
            close(weighted.sum(), np.linalg.norm(((v-u) @ x)*z**(p/2))**2)
            assert weighted.sum() <= 4*eps+TOL
            modulus = (x*z) @ adj(x)
            assert norm(v @ modulus-c/scale, p)**2 <= 4*eps+TOL
            count += 1
    return count


def window(rng, d, h, a, b, p):
    """A reverse pinching window with noncommuting, selfadjoint increments."""
    n, m = 2**h, b-a
    k = math.ceil(m**(2/(d-1)))
    grid = list(product(range(math.ceil(m**(1/(d-1)))), repeat=d-1))
    axes = np.array([[1, *(x/4 for x in y)] for y in grid[:m]], dtype=float)
    axes /= np.linalg.norm(axes, axis=1)[:, None]

    def direction(i):
        return axes[(i-1) % m]

    def pinch(i, t):
        prefix = np.arange(n) >> (h-i)
        return t*(prefix[:, None] == prefix[None, :])

    def difference(i, t):
        return pinch(i-1, t)-pinch(i, t)

    increments = {}
    for i in range(1, h+1):
        raw = random_matrix(rng, (n, n))
        increments[i] = difference(i, raw+adj(raw))
    whole = sum(direction(i)[:, None, None]*t for i, t in increments.items())
    scale = norm(whole, p)
    whole /= scale
    c, c0 = pinch(a, whole), pinch(b, whole)
    eps = norm(c, p)**p - norm(c0, p)**p
    assert eps >= -TOL
    v = np.zeros_like(c)
    block = n >> b
    for start in range(0, n, block):
        loc = slice(start, start+block)
        iso = polar(c0[:, loc, loc].reshape(-1, block))[0]
        v[:, loc, loc] = iso.reshape(d, block, block)
    _, singular, basis = polar(c.reshape(-1, n))
    modulus = (basis*singular) @ adj(basis)
    modulus_p = (basis*singular**p) @ adj(basis)
    f = v @ modulus-c
    assert norm(f, p)**2 <= 4*eps+TOL

    # Explicit words for the first powers. Higher degrees use the small Gram
    # matrix, avoiding the construction of d**j matrices.
    words = [np.eye(n)[None, :, :]]
    for _ in range(3):
        words.append((words[-1][:, None] @ v[None, :]).reshape(-1, n, n))
        flat = words[-1].reshape(-1, n)
        close(adj(flat) @ flat, np.eye(n))

    gram = np.zeros((2*k, n, n), complex)
    errors, left_norms = np.zeros(2*k), np.zeros(2*k)
    compressed = 0
    test = random_matrix(rng, (n, n))
    for i in range(a+1, b+1):
        u = direction(i)
        w = np.tensordot(u, v, axes=1)
        perp = np.linalg.qr(u[:, None], mode="complete")[0][:, 1:]
        z = np.tensordot(perp.T, v, axes=1)
        close(adj(w) @ w+sum(adj(t) @ t for t in z), np.eye(n))
        H = difference(i, modulus)
        B = increments[i]/scale
        L = w @ H-B
        close(v @ H-u[:, None, None]*B, difference(i, f))
        close(w @ H-H @ adj(w), L-adj(L))
        error_terms = [L, adj(L), *(adj(t @ H) for t in z)]
        powers = [np.eye(n)]
        total = 0
        tensor = np.ones(1)
        for j in range(2*k):
            t = powers[-1]
            if j < len(words):
                close(np.tensordot(tensor, words[j], axes=1), t)
                tensor = np.kron(tensor, u)
            gram[j] += adj(t) @ t
            left_norms[j] += norm(t @ test, p)
            err = sum(norm(t @ value, p) for value in error_terms)
            total += err
            errors[j] += err
            powers.append(t @ w)
            assert norm(t @ H, p) <= norm(powers[-1] @ H, p)+err+TOL

        t = powers[k]
        comp = t @ H @ adj(t)
        close(comp, difference(i, t @ modulus @ adj(t)))
        close(powers[2*k] @ H-comp, sum(
            powers[2*k-1-j] @ (L-adj(L)) @ adj(powers[j]) for j in range(k)))
        assert norm(H, p) <= norm(comp, p)+2*total+TOL
        assert norm(t @ modulus @ adj(t), p)**p <= np.trace(
            t @ modulus_p @ adj(t)).real+TOL
        compressed += norm(comp, p)

    for j in range(2*k):
        bound = np.linalg.norm((axes @ axes.T)**j, 2)
        assert np.linalg.norm(gram[j], 2) <= bound+TOL
        assert left_norms[j] <= math.sqrt(m*bound)*norm(test, p)+TOL
        assert errors[j] <= 2*(d+1)*math.sqrt(m*bound)*sum(
            norm(component, p) for component in f)+TOL
        if j == k:
            assert compressed <= 2*m**(1-1/p)*bound**(1/p)+TOL


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    for depth in range(1, 7):
        active_haar(depth)
        planar_haar(depth)
    print("Exact Haar checks passed for both witnesses at depths 1 through 6.")
    generator = np.random.default_rng(20261228)
    print(f"{polar_cases(generator)} normalized polar tests passed, including singular cases.")
    cases = [(2, 3, 0, 2), (2, 5, 1, 4), (3, 5, 1, 4), (4, 4, 0, 3)]
    exponents = (1, 1+1e-7, 1.5, 2)
    for args in cases:
        for exponent in exponents:
            window(generator, *args, exponent)
    print(f"{len(cases)*len(exponents)} tensor and recovery windows passed in dimensions 2, 3 and 4.")
