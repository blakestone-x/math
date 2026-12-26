"""Exact finite checks for the two-load third-order argument (second spectral moment).

Use a direct rational linear solve to check the mixed-response identities,
enumerate two independent sign families and test the clipping error bound,
and exhibit a hidden diagonal mismatch invisible to the first load. These
tests do not prove any asymptotic estimate. Python standard library only.
"""
from fractions import Fraction as Q
from itertools import permutations, product
from random import Random

I, X = range(4), range(4, 7)
G = [Q(48, 65), Q(36, 65), Q(24, 65), Q(7, 65)] + [Q(0)] * 3
assert sum(x*x for x in G) == 1
LOADS = (Q(0), Q(1))


def gain(H, g, vertices, t):
    """Gaussian elimination on the original loaded principal block."""
    rows = [[Q(H[i][j]) + (t if i == j else 0) for j in vertices] + [g[i]]
            for i in vertices]
    for k, row in enumerate(rows):
        assert row[k] > 0
        pivot = row[k]
        row[:] = [x / pivot for x in row]
        for l, other in enumerate(rows):
            if l != k:
                c = other[k]
                other[:] = [u - c*v for u, v in zip(other, row)]
    return sum(g[i]*row[-1] for i, row in zip(vertices, rows))


def mixed(H, i, j, x, t):
    """Check both signs and every term in the cleared triple identities."""
    a, b, c = (H[k][k]+t for k in (i, j, x))
    h, z, w = H[i][j], H[i][x], H[j][x]
    gi, gj = G[i], G[j]
    # Only the products of the two normalized couplings are needed.
    v2, vw, w2 = z*z/c, z*w/c, w*w/c
    d = a*b-h*h
    ds = (a-v2)*(b-w2) - (h-vw)**2
    fi, fj, fij, fix, fjx, F = (gain(H, G, panel, t) for panel in
                                [(i,), (j,), (i, j), (i, x), (j, x), (i, j, x)])
    di, dj = fix-fi, fjx-fj
    m = fij-fi-fj
    n = F-fij-di-dj
    assert di == gi**2*v2/(a*(a-v2))
    assert dj == gj**2*w2/(b*(b-w2))
    # R is the gain from adding j to the (i,x) panel, less the singleton.
    ai, aj, cross = a-v2, b-w2, h-vw
    R = F-fix-fj
    assert R == m+n+dj
    assert R == (gj-gi*cross/ai)**2/(aj-cross**2/ai)-gj**2/b
    assert F*ds == fij*d-gi**2*w2-gj**2*v2+2*gi*gj*vw
    assert (2*(gi*gj-h*F)*vw == d*n-h*h*(di+dj)
            - b*(F-fix-fj)*v2 - a*(F-fjx-fi)*w2)
    assert (ds*n == 2*(gi*gj-h*(fij+di+dj))*vw+h*h*(di+dj)
            + b*(m+dj)*v2 + a*(m+di)*w2)
    Uij, Uji = h*gi/gj, h*gj/gi
    assert h*F/(gi*gj) == (aj*Uij+ai*Uji-2*h*cross)/ds
    return n, 2*(1-h*fij/(gi*gj))/d, 1-h*F/(gi*gj)


def masks(T, H):
    """Compare the full expectation to its contraction and clipping bound."""
    signs = [dict(zip(X, word)) for word in product((-1, 1), repeat=len(X))]
    s = {(i, x): H[i][x]/2 for i, x in product(I, X)}
    a = [[sum(s[i, x]*xi[x] for x in X)/G[i] for i in I] for xi in signs]
    norm2 = lambda u: sum((G[i]*u[i])**2 for i in I)
    target = sum(t*s[i, x]*s[j, x]/(G[i]*G[j]) for (i, j, x), t in T.items())
    # K^2 bounds the squared operator norm by the squared Frobenius norm.
    K2 = max(sum((sum(T[i, j, x]*xi[x] for x in X)/(G[i]*G[j]))**2
                 for i, j in permutations(I, 2)) for xi in signs)
    count = len(signs)
    def expectation(v):
        return sum(t*v[r][i]*v[l][j]*xi[x]*eta[x]
                   for r, xi in enumerate(signs) for l, eta in enumerate(signs)
                   for (i, j, x), t in T.items()) / count**2
    assert expectation(a) == target
    assert any(abs(y) > 1 for u in a for y in u)
    for M in (1, 3, 12):
        clip = [[max(Q(-M), min(Q(M), y)) for y in u] for u in a]
        tail = sum(norm2([u[i]-v[i] for i in I]) for u, v in zip(a, clip))/count
        energy = sum(norm2(u) for u in a)/count
        assert (expectation(clip)-target)**2 <= 4*K2*tail*energy


def gram_checks():
    rng = Random(34027)
    trials = 12
    for trial in range(trials):
        def column():
            return [Q(rng.randrange(-5, 6), 4) for _ in range(5)]
        active = [column() for _ in I]
        def matrix():
            vectors = active+[column() for _ in X]
            return [[sum(a*b for a, b in zip(u, v)) + int(i == j)
                     for j, v in enumerate(vectors)] for i, u in enumerate(vectors)]
        H, K = matrix(), matrix()
        T = {}
        for i, j in permutations(I, 2):
            for x in X:
                rows = [mixed(H, i, j, x, t) for t in LOADS]
                other = [mixed(K, i, j, x, t) for t in LOADS]
                for data in (rows, other):
                    for col in (1, 2):
                        assert sum(entry[col]**2 for entry in data) > 0
                T[i, j, x] = rows[0][0]-other[0][0]
        if trial < 3:
            masks(T, H)
    print("Ordered triple and load checks:", trials*4*len(T))
    print("Exact sign expectations: 3 tensors, 64 sign pairs each, 3 clipping levels")


def mismatch():
    """N active, g_i=1/sqrt(N), active H=3I+11^T/N, one hidden x.
    H_ix=c/sqrt(N), H_xx=c^2 for c=2 or 3. Spectra are in [1,12].
    The hidden-weighted discrepancy is 65/N but the H^2 gap is 5.
    """
    for m in range(2, 81):
        N = m*m
        def f(c, t, s):
            fraction = Q(s, N)
            return fraction/(3+t+fraction*(1-Q(c*c, c*c+t)))
        def difference(t, s):
            return f(2, t, s)-f(3, t, s)
        if m <= 8:
            for c in (2, 3):
                H = [[3+Q(1, N), Q(1, N), Q(c, m)],
                     [Q(1, N), 3+Q(1, N), Q(c, m)],
                     [Q(c, m), Q(c, m), Q(c*c)]]
                for t, s in product(LOADS, (1, 2)):
                    assert gain(H, [Q(1, m)]*2+[Q(0)], list(range(s))+[2], t) == f(c, t, s)
        # The compression of H to span(g,e_x) is [4,c;c,c^2].
        # Test its two spectral endpoints using Sylvester's criterion.
        for c in (2, 3):
            assert 3*(c*c-1)-c*c > 0
            assert 8*(12-c*c)-c*c > 0
        nu = N*Q(1,N)*(Q(2,m)**2+Q(3,m)**2)
        assert abs(4-9)*nu == Q(65, N)
        T, Tp = [(N*Q(1, m)*Q(c, m))**2 for c in (2, 3)]
        assert (16+Tp)-(16+T) == 5
        # After summing all i,j, including diagonal terms, the two
        # scalar equations on the exceptional hidden coordinate.
        def residual(t):
            return T-Q(4+t, 9+t)*Tp
        assert residual(0) == 0
        assert (residual(Q(1))-residual(Q(0)))*9*10 == (4-9)*Tp
        assert residual(Q(0))+(4-9)*Tp/9 == T-Tp
        assert all(difference(0, s) == 0 for s in (1, 2, N))
        pair = N*difference(1, 1)
        triple = N*(N-1)*(difference(1, 2)-2*difference(1, 1))
        assert abs(pair) <= Q(1, 160*N)
        assert abs(triple+Q(1, 80)) <= Q(1, 20*N)
        if m in (2, 10, 80):
            print(f"N={N}, weighted diagonal discrepancy={Q(65,N)}, "
                  f"pair sum={pair}, ordered triple sum={triple}")
    print("Hidden mismatch instances: 79. First-load gains coincide, second-load triples separate.")


if __name__ == "__main__":
    gram_checks()
    mismatch()
    print("PASS")
