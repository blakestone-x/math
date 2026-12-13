"""Check the all-index and zero-output addendum. Requires frontier.py."""

from flint import fmpz_poly, nmod_poly, nmod_mat
from frontier import advance, operators, modular, build, P

x = nmod_poly([0, 1], P)
zero = x * 0


def all_index(U, V):
    r = build()[0][0][0]
    assert r.n.degrees()[0] == r.d.degrees()[0]
    print(
        "rational limit numerator and denominator",
        r.n.leading_coefficient(),
        r.d.leading_coefficient(),
    )
    print("all indices: span order size determinant")
    rows = []
    tests = 0
    for k in range(1, 298):
        d = 594 // k
        w = [zero] * 10 + [x ** (69 + k)]
        part = []
        for _ in range(1, d):
            w = advance(w, U, V)
            part.append((w[0], w[10]))
        rows.append(part)
        if 594 % k == 0:
            R = [
                [int(a[69 + k])] + [int(b[t]) for t in range(70 + k, 663)]
                for group in rows
                for a, b in group[: d - 1]
            ]
            M = nmod_mat(R, P)
            assert M.nrows() == M.ncols() == 594 - k
            det = int(M.det())
            assert det
            print(69 + k, 9 + d, 594 - k, det)
            tests += 1
    assert tests == 15


def homogeneous(data, U, V):
    u, c, h, j, g = data
    A = []
    for a, b in zip(c, u + [fmpz_poly()]):
        z, r = divmod(h * a - j * b, g)
        assert not r
        A.append(z)
    assert max(a.degree() for a in A) == A[-1].degree() == 725

    def red(a):
        return nmod_poly([int(i) % P for i in a], P)

    H, J, G = map(red, [h, j, g])
    A = list(map(red, A))
    assert H.degree() == 655 and A[-1].degree() == 725
    d, hi, _ = H.xgcd(G)
    assert d == 1
    W = hi * J % G
    K, r = divmod(J - W * H, G)
    assert not r
    d, ki, _ = K.xgcd(H)
    assert d == 1
    F = 8 * K + x * K.derivative()
    L = ki * F % H
    T, r = divmod(F - L * K, H)
    assert not r
    E = [
        x * b.derivative() + a - L * b - T * u
        for b, a, u in zip(V + [zero], [zero] + V, U + [zero, zero])
    ]
    assert E[-1].degree() == 70 and max(e.degree() for e in E) == 724
    assert A == [H * v - K * b for v, b in zip(V, U + [zero])]
    print(
        "degrees H K A11 E12 mod",
        P,
        H.degree(),
        K.degree(),
        A[-1].degree(),
        E[-1].degree(),
    )
    return A, E


def homogeneous_ranks(A, E):
    print("zero output: span order rows columns rank")
    rows = []
    tests = 0
    for k in range(1, 328):
        d = 655 // k
        w = [zero] * 11 + [x ** (69 + k)]
        part = []
        for _ in range(1, d):
            h = w[-1] // E[-1]
            B = [x * a.derivative() + c - h * e for a, c, e in zip(w, [zero] + w, E)]
            l = B[-1] // A[-1]
            w = [a - l * q for a, q in zip(B, A)]
            assert max(a.degree() for a in w) <= 724
            part.append([int(c) for c in w[-1].coeffs()] + [0] * (725 - len(w[-1])))
        rows.append(part)
        if d != 655 // (k + 1):
            M = nmod_mat([b[70 + k :] for group in rows for b in group[: d - 1]], P)
            rank = M.rank()
            assert M.nrows() == k * (d - 1) == rank and M.ncols() == 655 - k
            print(69 + k, 10 + d, rank, M.ncols(), rank)
            tests += 1
    assert tests == 49
    print("All 15 determinants and 49 ranks passed")


if __name__ == "__main__":
    data = operators()
    U, V = modular(*data)
    all_index(U, V)
    homogeneous_ranks(*homogeneous(data, U, V))
