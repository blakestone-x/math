"""Exact finite-field certificates for the moving defect hypersurfaces."""

from math import factorial, prod
from pathlib import Path
import sys

from flint import fq_default_ctx, fq_default_poly_ctx, nmod_mat

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from degree import F, P, interpolate, load_cache, red, t

if not __debug__:
    raise RuntimeError("Enable assertions")

X = red(t)
PATTERNS = {
    100: [2, 2, 7, 7, 97, 97, 544],
    101: [8, 8, 101, 101, 538],
    102: [2, 36, 36, 36, 646],
}


def rows(q, n):
    return [F([0] * j + [int(h((n - j) % P)) for h in q], P) for j in range(3)]


def adjacent(q):
    G = q[0].gcd(q[-1](X - 1))
    assert G.degree() == 593
    assert G.gcd(X.pow_mod(P, G) - X) == 1
    print("G has degree 593 and no roots modulo p")


def endpoints(q):
    total = ram = 0
    print("end 2s m length degree_H ramification (last column omits double endpoints)")
    for reverse in [False, True]:
        data = (
            [(2 * j, 72 - j) for j in range(66, 72)] + [(137, 3), (139, 2), (141, 1)]
            if reverse
            else [(2 * j, j + 1) for j in range(8)] + [(9, 1)]
        )
        for twice, m in data:
            s = twice * pow(2, -1, P) % P
            values = rows(q, s)
            if reverse:
                values = [a.reverse(29) for a in values[::-1]]
            a, b, c = values
            assert all(not (f % X**m) for f in values)
            assert a[m] and b[m] and c.degree() == 29
            # Remove the common power. A single reduced fiber proves birationality.
            u, v, w = [f // X**m for f in values]
            L = u(1) * v - v(1) * u
            M = u(1) * w - w(1) * u
            assert u(1) and M.degree() == 29 - m and L.gcd(M) == X - 1
            lead = q[-1] if reverse else q[0]
            d = (s - 2 * int(reverse)) % P
            double = twice == (139 if reverse else 4)
            assert (not lead.derivative()(d)) == double
            if double:
                assert lead.derivative().derivative()(d)
                assert lead.derivative()((d + (1 if reverse else -1)) % P)
                assert c[m]
            H, rem = divmod(b[m] * c - c[m] * b, X ** (m + 1))
            assert not rem and H.degree() == 28 - m and H[0]
            assert H.gcd(H.derivative()) == H.gcd(b) == H.gcd(a[m] * b - b[m] * a) == 1
            length = m + 2 * int(double)
            contribution = 0 if double else (m - 1) * (28 - m)
            ram += contribution
            total += length
            print(
                "inf" if reverse else "zero", twice, m, length, H.degree(), contribution
            )
    assert (total, ram) == (68, 966)
    print("finite vertical lengths", total, "ramification lower bound", ram)
    print("genus lower bound", 1 + ram // 2 - 378)


def ordered_fiber(q, n):
    a, b, c = rows(q, n)
    a += c  # first chart has full degree 29
    assert a.degree() == 29 and a.gcd(b) == a.gcd(c) == 1

    def value(u):
        A, B, C = a(u), b(u), c(u)
        f, r = divmod(A * b - B * a, X - u)
        g, s = divmod(A * c - C * a, X - u)
        assert A and not r and not s and f.degree() == g.degree() == 28
        return int(f.resultant(g) / A**28)

    poly = interpolate(1, [value(j) for j in range(1, 758)])
    assert poly.degree() == 756 and poly[0]
    assert poly.gcd(poly.derivative()) == poly.gcd(a) == 1
    for j in (1293, 2031):
        assert int(poly(j)) == value(j)
    scalar, factors = poly.factor()
    assert prod(h**m for h, m in factors) * scalar == poly
    assert all(m == 1 for h, m in factors)
    return [h for h, m in factors]


def transitivity(q):
    possible = set(range(1, 379))
    for n, pattern in PATTERNS.items():
        factors = ordered_fiber(q, n)
        degrees = sorted(h.degree() for h in factors)
        assert degrees == pattern
        bits = 1
        for d in degrees:
            bits |= bits << d
        possible = {i for i in possible if (bits >> i) & 1}
        print("t", n, "degrees", *degrees, "possible sizes", sorted(possible))
    assert not possible
    K = next(h for h in factors if h.degree() == 2)
    assert K == F([300956480, 219022968, 1], P)
    print("monic quadratic at t=102, constant first", *K)
    remainder = [X**i % K for i in range(30)]
    shifted = [[a(X - i) for a in q] for i in range(3)]
    U = [
        [sum(a * remainder[i + j][k] for j, a in enumerate(row)) for k in range(2)]
        for i, row in enumerate(shifted)
    ]
    M = [U[i][0] * U[j][1] - U[i][1] * U[j][0] for i, j in [(0, 1), (1, 2), (0, 2)]]
    assert all(h.degree() == 1206 and not h(102) for h in M)
    assert M[0].gcd(M[1]) == X - 102
    print("raw adjacent minors degrees 1206,1206 with gcd t-102")


def symbols(q):
    # All twenty distinct symbol roots split in this quadratic extension.
    L = fq_default_ctx(P, 2)
    B = fq_default_poly_ctx(L)
    coeffs = [B([int(h[603 - i]) for h in q]) for i in range(5)]
    A = coeffs[0]
    roots = A.roots()
    assert A.degree() == 27 and sorted(m for a, m in roots) == [1] * 15 + [2] * 4 + [4]
    total = 0
    for a, m in roots:
        initial = []
        for i in range(m + 1):
            u = coeffs[i]
            for _ in range(m - i):
                assert u(a).is_zero()
                u = u.derivative()
            initial.append(u(a) * pow(factorial(m - i), -1, P))
        H = B(initial)
        assert H.degree() == m and not H[0].is_zero() and H.gcd(H.derivative()).degree() == 0
        total += m * (m + 1)
    assert total == 74
    print("20 squarefree initial forms, infinite vertical lengths", total)

    # Evaluate q and z*q(t-1,z) and their first z-derivatives at each root.
    jets = []
    for h in [q, [F([], P)] + [a(X - 1) for a in q]]:
        v = [B(list(map(int, u))) for u in h]
        data = []
        for a, _ in roots:
            f = g = B([])
            for u in reversed(v):
                g, f = g * a + f, f * a + u
            data.append((f, g))
        jets.append(data)
    count = 0
    for i, (_, m) in enumerate(roots):
        for j, (_, n) in enumerate(roots[: i + 1]):
            k = int(i == j)
            M = jets[0][i][0] * jets[1][j][k] - jets[1][i][0] * jets[0][j][k]
            assert M.degree() == 1206 - m - n and M.gcd(M(B.gen() - 1)).degree() == 0
            count += 1
    assert count == 210
    print(count, "symbol pairs including repetitions have coprime adjacent minors")


def hankel(q, s, d, minors):
    y = [1] + [0] * (d - 2)
    U = []
    for i in range(d + 1):
        h = [0] * i + [int(a((s - i) % P)) for a in q]
        assert not any(h[: 28 - d])
        h = h[28 - d :]
        U.append(h)
        assert h[-1] and len(h) == len(y) + 1
        y.append(-sum(x * b for x, b in zip(y, h)) * pow(h[-1], -1, P) % P)
    C = nmod_mat([y[k : d + k] for k in range(d)], P)
    D = nmod_mat([y[k + 1 : d + 1 + k] for k in range(d)], P)
    assert (int(C.det()), int(D.det())) == minors
    rhs = nmod_mat([[-y[d + i] % P] for i in range(d)], P)
    K = F([int(a[0]) for a in C.solve(rhs).tolist()] + [1], P)
    assert K[0] and K.gcd(F([int(h[603]) for h in q], P)) == 1
    r = [F(h, P) % K for h in U]
    rank = nmod_mat([[int(h[i]) for i in range(d)] for h in r], P).rank()
    assert rank == d - 1
    print("t", s, "f", d, "Hankel minors", *minors, "remainder rank", rank)


def main(path):
    q = list(map(red, load_cache(path)))
    assert P == 1000000009
    print("prime", P)
    adjacent(q)
    endpoints(q)
    transitivity(q)
    symbols(q)
    print("degree constants", 28 * 603 - 68 - 74, 28 * 10, "quadratic", 28 * 623 - 142)
    hankel(q, 7, 20, (803975376, 838269057))
    hankel(q, -1, 28, (998951424, 919366094))


if __name__ == "__main__":
    main(sys.argv[1])
