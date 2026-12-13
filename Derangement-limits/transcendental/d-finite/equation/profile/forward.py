"""Newest-term coefficient for the primitive recurrence at span 70.

Place beside frontier.py. Use Python 3.10+, python-flint 0.9.0, assertions enabled.
"""
from flint import fmpz, fmpz_poly, nmod_mat, nmod_poly
from frontier import operators

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")

P = 1_000_000_009
assert fmpz(P).is_prime()


def red(b):
    return nmod_poly([int(c) % P for c in b], P)


def main():
    U, C, H, J, G = operators()
    # Constant-in-z polynomials are written in the variable t.
    t = fmpz_poly([0, 1])
    L = (t - 2) * (2 * t - 9)
    for i in range(8):
        L *= t - i
    u = fmpz_poly([int(a[0]) for a in U])
    scale, rem = divmod(u, L)
    assert scale.degree() == 0 and not rem and G[0]
    print("U(0,t) factors, G(0) nonzero")
    U, C = list(map(red, U)), list(map(red, C))
    H, J, G, u, L, x = map(red, [H, J, G, u, L, t])
    zero = x * 0
    assert G.degree() == 593 and G[0] and U[-1].degree() == 663
    d, inv, _ = H.xgcd(G)
    assert d == 1
    W = J * inv % G
    V = []
    for a, b in zip(C, U + [zero]):
        v, rem = divmod(a - W * b, G)
        assert not rem
        V.append(v)
    assert V[-1].degree() == 70
    v = nmod_poly([int(a[0]) for a in V], P)
    assert u.degree() == 10 and G[0] * v == u * (x - W[0])
    # x stands for z in w, U, V, a, b and for t in R, u, v, L.
    w = [zero] * 10 + [x**70]
    R = zero
    rows, values = [], []
    for _ in range(593):
        a = w[-1] // V[-1]
        h = [x * f.derivative() + e - a * g for f, e, g in zip(w, [zero] + w, V)]
        b = h[-1] // U[-1]
        w = [f - b * g for f, g in zip(h, U)]
        assert max(f.degree() for f in w) <= 662
        # Keep the constant terms even at the orders omitted in w.
        R = x * R - a[0] * v - b[0] * u
        assert all(R[i] == f[0] for i, f in enumerate(w))
        rows.append([int(w[-1][i]) for i in range(71, 663)])
        values.append(R)

    M = nmod_mat(rows[:-1], P).transpose()
    last = nmod_mat([rows[-1]], P).transpose()
    det = M.det()
    assert det
    print("prime", P, "size", M.nrows(), "determinant", det)
    c = M.solve(-last)
    assert M * c == -last
    newest = -values[-1] - sum(c[i, 0] * values[i] for i in range(592))
    factor, rem = divmod(newest, L)
    assert not rem and factor.degree() == 593
    no_linear = factor.gcd(x.pow_mod(P, factor) - x)
    assert no_linear.degree() == 0
    print("newest and quotient degrees", newest.degree(), factor.degree())
    print("quotient constant and leading residues", factor[0], factor[593])
    print("gcd with t^p-t has degree", no_linear.degree())


if __name__ == "__main__":
    main()
