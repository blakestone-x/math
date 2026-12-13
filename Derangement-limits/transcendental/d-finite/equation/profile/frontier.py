"""Build the two reducing operators and certify all finite boundary ranks.
Python 3.10+ with python-flint 0.9.0, assertions enabled.
"""

from flint import fmpz_poly as Poly, nmod_poly, nmod_mat
from span70 import P, build
from equation import op, eliminate
from exact import F, ctx, z, diff

X = Poly([0, 1])


def uni(f):
    assert all(j == 0 for j in f.degrees()[1:])
    return Poly([int(f[(i, 0, 0, 0)]) for i in range(int(f.degrees()[0]) + 1)])


def multi(a):
    return ctx.from_dict({(i, 0, 0, 0): int(c) for i, c in enumerate(a) if c})


def common(L):
    g = Poly()
    for a in L:
        g = g.gcd(a)
    return g


def euler(A):
    # z^10 (d/dz)^i = z^(10-i) theta (theta-1)...(theta-i+1).
    B = [Poly() for _ in A]
    e = Poly([1])
    for i, f in enumerate(A):
        b = uni(f) * X ** (10 - i)
        for j, c in enumerate(e):
            B[j] += b * c
        e *= X - i
    g = common(B)
    return [b // g for b in B]


def operators():
    rows = op(build())[:11]
    projected = [w[1:] for w in rows]
    A = eliminate(projected)
    assert A[10] and all(
        not sum(c * v for c, v in zip(A, col)) for col in zip(*projected)
    )
    B = euler(A)
    assert len(B) == 11 and B[-1].degree() == 484
    assert max(a.degree() for a in B) == 484 and common(B).degree() == 0
    # Rational output, recomputed in Euler coordinates.
    r = rows[0][0]
    assert r.n.degrees()[0] <= r.d.degrees()[0]
    R = F(0)
    for b in B:
        R += r * multi(b)
        r = z * diff(r)
    D = uni(R.d)
    H, rem = divmod(uni(R.n), X**8)
    assert not rem and H[0] and H.gcd(D).degree() == 0 and D[0]
    assert (H.degree(), D.degree()) == (655, 179)
    U = [b * D for b in B]
    C = [X * b.derivative() + c for b, c in zip(U + [Poly()], [Poly()] + U)]
    J = 8 * H + X * H.derivative()
    G = common([H * c - J * u for c, u in zip(C, U + [Poly()])])
    assert G.degree() == 593 and H.gcd(G).degree() == 0
    assert U[10].degree() == 663
    print(
        "degrees B10 D H G U10",
        B[10].degree(),
        D.degree(),
        H.degree(),
        G.degree(),
        U[10].degree(),
    )
    return U, C, H, J, G


def modular(U, C, H, J, G):
    # Invert H modulo G. Degree checks guarantee the same divisions
    # are legal before and after specialization.
    def red(a):
        return nmod_poly([int(c) % P for c in a], P)

    U, C = list(map(red, U)), list(map(red, C))
    H, J, G = map(red, [H, J, G])
    assert G.degree() == 593 and U[-1].degree() == 663
    d, inverse, _ = H.xgcd(G)
    assert d == 1
    W = (inverse * J) % G
    V = []
    for c, u in zip(C, U + [red(Poly())]):
        v, r = divmod(c - W * u, G)
        assert not r
        V.append(v)
    assert V[-1].degree() == 70 and max(v.degree() for v in V) == 662
    print("degrees V11 max(Vi) mod", P, V[-1].degree(), max(v.degree() for v in V))
    return U, V


def advance(w, U, V):
    # Work modulo the span of z^b theta^j, b<70, j>=11.
    x = nmod_poly([0, 1], P)
    h = w[10] // V[11]
    b = [x * a.derivative() + c - h * d for a, c, d in zip(w, [x * 0] + w, V)]
    l = b[10] // U[10]
    w = [a - l * u for a, u in zip(b, U)]
    assert max(a.degree() for a in w) <= 662
    return w


def ranks(U, V):
    # In each test include theta^(j-10)(z^a theta^10 D0), 70<=a<=s, 11<=j<=m.
    # These are triangular changes from z^a theta^j D0 once lower orders
    # are included. Compute a whole column family using successive theta.
    x = nmod_poly([0, 1], P)
    rows = []
    tests = 0
    print("span order rows columns rank")
    for k in range(1, 297):
        d = 593 // k
        w = [x * 0] * 10 + [x ** (69 + k)]
        part = []
        for _ in range(1, d):
            w = advance(w, U, V)
            part.append([int(c) for c in w[10].coeffs()] + [0] * (663 - len(w[10])))
        rows.append(part)
        if d != 593 // (k + 1):
            R = [r[70 + k :] for group in rows for r in group[: d - 1]]
            M = nmod_mat(R, P)
            rank = M.rank()
            assert M.nrows() == k * (d - 1) == rank and M.ncols() == 593 - k
            print(69 + k, 9 + d, M.nrows(), M.ncols(), rank)
            tests += 1
    assert tests == 46
    print("Full row rank at all", tests, "corners")


if __name__ == "__main__":
    ranks(*modular(*operators()))
