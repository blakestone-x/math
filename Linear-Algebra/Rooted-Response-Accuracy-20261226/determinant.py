"""Exact finite tests for the connected determinant transform.

Run with python3 determinant.py. All arithmetic is integral or rational.
Principal minors and a rank-one determinant update give the polynomial
transform. Signed permutation pairs independently give its kernels.
Direct solves at fixed loads supply interpolation data. The recovered
Laurent coefficients are tested against matrix powers on every subset.
These tests concern finite identities only, with no stability guarantee.
"""

from fractions import Fraction as R
from itertools import permutations

# Polynomials in t, constant term first, with trailing zeros suppressed.
ZERO, ONE = (), (1,)
LOADS = (R(2), R(0), R(1, 3), R(7, 5), R(3), R(8))


def trim(p):
    while p and not p[-1]:
        p.pop()
    return tuple(p)


def add(p, q, sign=1):
    out = list(p) + [0] * max(0, len(q)-len(p))
    for j, b in enumerate(q):
        out[j] += sign*b
    return trim(out)


def mul(p, q):
    if not p or not q:
        return ZERO
    out = [0] * (len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return trim(out)


def value(p, x):
    y = 0
    for c in reversed(p):
        y = y*x+c
    return y


def interpolate(xs, ys):
    """Accumulate Newton interpolants by adding one node at a time."""
    p, basis = ZERO, ONE
    for x, y in zip(xs, ys):
        c = R(y-value(p, x), value(basis, x))
        p = add(p, mul((c,), basis))
        basis = mul(basis, (-x, 1))
    return p


def subsets(U):
    V = U
    while True:
        yield V
        if not V:
            return
        V = (V-1) & U


def indices(U):
    return [i for i in range(U.bit_length()) if U & (1 << i)]


def determinant(A):
    """Exact determinant of a positive definite matrix by row elimination."""
    rows = [list(row) for row in A]
    d = 1
    for k, pivot in enumerate(rows):
        assert pivot[k] > 0
        d *= pivot[k]
        for i in range(k+1, len(rows)):
            c = R(rows[i][k], pivot[k])
            for j in range(k+1, len(rows)):
                rows[i][j] -= c*pivot[j]
    return d


def determinants(H, g):
    """det(H_U+tI) and det(H_U+g_U g_U^T+tI) by principal minors."""
    polys = []
    for update in (0, 1):
        minors, table = {}, {}
        for U in range(1 << len(g)):
            ids = indices(U)
            minors[U] = determinant([[H[i][j]+update*g[i]*g[j] for j in ids]
                                    for i in ids])
            coeff = [0] * (len(ids)+1)
            for V in subsets(U):
                coeff[len(ids)-V.bit_count()] += minors[V]
            table[U] = tuple(coeff)
        polys.append(table)
    return polys


def gain(H, g, U, t):
    """Direct Gauss-Jordan solve, independent of the determinant update."""
    ids = indices(U)
    rows = [[H[i][j]+(t if i == j else 0) for j in ids]+[g[i]] for i in ids]
    for k, pivot in enumerate(rows):
        a = pivot[k]
        assert a > 0
        pivot[:] = [R(x, a) for x in pivot]
        for i, row in enumerate(rows):
            if i != k:
                c = row[k]
                row[:] = [x-c*y for x, y in zip(row, pivot)]
    return sum(g[i]*row[-1] for i, row in zip(ids, rows))


def convolve(A, B, U):
    out = ZERO
    for W in subsets(U):
        out = add(out, mul(A[W], B[U ^ W]))
    return out


def inverse(P):
    assert P[0] == ONE
    inv = {0: ONE}
    for U in range(1, len(P)):
        inv[U] = ZERO
        inv[U] = add(ZERO, convolve(P, inv, U), -1)
        assert convolve(P, inv, U) == ZERO
    return inv


def kernel(P, inv, U, V):
    out = ZERO
    for Z in subsets(U ^ V):
        W = V | Z
        out = add(out, mul(P[W], inv[U ^ W]))
    return out


def leibniz(H, ids):
    """Signed product for each permutation, including all fixed points."""
    for image in permutations(ids):
        inversions = sum(a > b for k, b in enumerate(image) for a in image[:k])
        term = ((-1)**inversions,)
        for i, j in zip(ids, image):
            term = mul(term, (H[i][i], 1) if i == j else (H[i][j],))
        if term:
            yield image, term


def components(ids, sigma, tau):
    """Connected components of the union of two permutations, as masks."""
    groups = {i: 1 << i for i in ids}
    for image in (sigma, tau):
        for i, j in zip(ids, image):
            merged = groups[i] | groups[j]
            for k in ids:
                if merged & (1 << k):
                    groups[k] = merged
    return frozenset(groups.values())


def connected_kernels(H, K, U):
    """No use of convolution, polynomial division, or Möbius inversion."""
    ids = indices(U)
    grouped = {}
    right = list(leibniz(K, ids))
    for sigma, a in leibniz(H, ids):
        for tau, b in right:
            blocks = components(ids, sigma, tau)
            grouped[blocks] = add(grouped.get(blocks, ZERO), mul(a, b))
    out = {}
    for V in subsets(U):
        out[V] = ZERO
        for blocks, p in grouped.items():
            if all(block & V for block in blocks):
                out[V] = add(out[V], p)
    return out


def fixed_load_transform(H, g, K, h, P, inv, C, t):
    """Compute each F_U(t) solely from solves and P, inv at that load."""
    data = {}
    for U in P:
        delta = gain(H, g, U, t) - gain(K, h, U, t)
        data[U] = value(P[U], t)*delta
        assert data[U] == value(C[U], t)
    return {U: sum(data[W]*value(inv[U ^ W], t) for W in subsets(U)) for U in P}


def reverse(p, d):
    """Coefficients of s^d p(1/s), where s=1/t."""
    assert len(p) <= d+1
    return (0,) * (d+1-len(p)) + p[::-1]


def recover(P, Q, interpolants, order):
    """Recover coefficients of s^0 through s^order by increasing support."""
    result = {}
    for U in sorted(P, key=int.bit_count):
        d = 2*U.bit_count()
        rhs = reverse(interpolants[U], d)
        for V in subsets(U):
            if V != U:
                rhs = add(rhs, mul(reverse(Q[U, V], d), result[V]), -1)
        den = reverse(P[U], d)
        assert den[0] == 1
        series = []
        for k in range(order+1):
            c = rhs[k] if k < len(rhs) else 0
            c -= sum(den[j]*series[k-j] for j in range(1, min(k, d)+1))
            series.append(c)
        assert not any(series[:max(1, d//2)])
        result[U] = tuple(series)
    return result


def moments(H, g, U, order):
    """Direct quadratic powers of the principal block, starting at H^0."""
    ids = indices(U)
    y = [g[i] for i in ids]
    out = []
    for _ in range(order):
        out.append(sum(g[i]*a for i, a in zip(ids, y)))
        y = [sum(H[i][j]*a for j, a in zip(ids, y)) for i in ids]
    return out


def check(name, H, g, K, h):
    n = len(g)
    order = n+1  # Also check the first power beyond j=n-1.
    assert n+1 <= len(LOADS)
    for A, v in ((H, g), (K, h)):
        assert len(A) == len(v) == n and sum(x*x for x in v) == 1
        assert all(tuple(row) == col for row, col in zip(A, zip(*A)))
    D, Dg = determinants(H, g)
    E, Eh = determinants(K, h)
    P = {U: mul(D[U], E[U]) for U in D}
    # det(A+gg^T)=det(A)(1+f) cancels the two constant 1 terms.
    C = {U: add(mul(Dg[U], E[U]), mul(Eh[U], D[U]), -1) for U in D}
    inv = inverse(P)
    Q, F = {}, {}
    tight = 0
    for U in P:
        u = U.bit_count()
        signed = connected_kernels(H, K, U)
        for V in subsets(U):
            q = kernel(P, inv, U, V)
            assert q == signed[V]
            Q[U, V] = q
            if V == U:
                assert q == P[U] and len(q)-1 == 2*u
            elif V:
                bound = u+V.bit_count()-1
                assert len(q)-1 <= bound
                tight += (len(q)-1 == bound)
            else:
                assert q == ZERO
        F[U] = convolve(C, inv, U)
        assert len(F[U])-1 <= u
    assert len(Q) == 3**n
    # Only u+1 of the preassigned loads are used on a support of size u.
    data = [fixed_load_transform(H, g, K, h, P, inv, C, x) for x in LOADS[:n+1]]
    interpolants = {}
    for U in P:
        count = U.bit_count()+1
        interp = interpolate(LOADS[:count], [a[U] for a in data[:count]])
        assert interp == F[U]
        interpolants[U] = interp
    M = recover(P, Q, interpolants, order)
    target = {}
    for U in P:
        a, b = moments(H, g, U, order), moments(K, h, U, order)
        target[U] = [x-y for x, y in zip(a, b)]
        for j in range(order):
            direct = sum((-1)**(U.bit_count()-V.bit_count())*target[V][j]
                         for V in subsets(U))
            assert M[U][j+1] == (-1)**j*direct
            assert sum(M[V][j+1] for V in subsets(U)) == (-1)**j*target[U][j]
    top = (1 << n)-1
    if name == "dense":
        assert tight and len(F[top])-1 == n
        assert any(x > 0 for x in target[top]) and any(x < 0 for x in target[top])
    if name == "diagonal":
        assert all(not q for (U, V), q in Q.items() if U != V)
        assert all(not p for U, p in F.items() if U.bit_count() > 1)
    if name == "switching":
        assert all(not p for p in F.values()) and not any(map(any, M.values()))
    if name == "path":
        # Only the complete path joins the two signed endpoints. The
        # first surviving walks go straight from one endpoint to the
        # other, once in each direction. Flipping doubles their effect.
        assert sum(map(bool, F.values())) == 1
        assert not any(M[top][:n]) and M[top][n] == R(48, 25)
    print(f"{name} n={n}, kernels={len(Q)}, tight proper bounds={tight}, "
          f"nonzero transforms={sum(map(bool, F.values()))}, "
          f"Laurent coefficients={len(M)*order}")


def spd(edges, shift):
    """A symmetric strictly diagonally dominant integer matrix."""
    n = len(edges)
    return [[edges[i][j] if i != j else shift+sum(map(abs, edges[i]))
             for j in range(n)] for i in range(n)]


def main():
    H = spd([[0, 2, -1, 3, 1], [2, 0, 1, -2, 1], [-1, 1, 0, 4, -3],
             [3, -2, 4, 0, -2], [1, 1, -3, -2, 0]], 2)
    K = spd([[0, -1, 3, -1, 2], [-1, 0, 2, 1, -2], [3, 2, 0, -1, -1],
             [-1, 1, -1, 0, 3], [2, -2, -1, 3, 0]], 3)
    g = [R(i, 7) for i in (1, -2, 2, 2, -6)]
    h = [R(i, 7) for i in (-1, -2, -6, 2, 2)]
    check("dense", H, g, K, h)
    path = spd([[int(abs(i-j) == 1) for j in range(5)] for i in range(5)], 2)
    endpoints = [R(3, 5), 0, 0, 0, R(4, 5)]
    flipped = endpoints[:-1]+[-endpoints[-1]]
    check("path", path, endpoints, path, flipped)
    diagonal = [[(i+1)*int(i == j) for j in range(4)] for i in range(4)]
    a = [R(i, 65) for i in (48, 36, 24, 7)]
    check("diagonal", diagonal, a, diagonal, a[::-1])
    signs = [-1, 1, 1, -1]
    block = [row[:4] for row in H[:4]]
    switch = [[x*signs[i]*signs[j] for j, x in enumerate(row)] for i, row in enumerate(block)]
    check("switching", block, a, switch, [x*y for x, y in zip(a, signs)])
    print("PASS")


if __name__ == "__main__":
    main()
