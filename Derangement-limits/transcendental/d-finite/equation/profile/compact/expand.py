"""Regenerate the filtered recurrence and certify its symbol at all roots."""

from argparse import ArgumentParser
from hashlib import sha256
from math import factorial, gcd, prod
from pathlib import Path

from flint import fmpz, fmpz_poly as Poly
from blocks import system, cofactors

X = Poly([0, 1])
DIGEST = "4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"


def interpolate(Y):
    """Consecutive nodes -20, -21, ... . All differences divide exactly."""
    a = []
    z = fmpz(1)
    for i in range(len(Y)):
        q, r = divmod(Y[0], z)
        assert not r
        a.append(q)
        z *= -i - 1
        Y = [b - a1 for a1, b in zip(Y, Y[1:])]
    f = Poly()
    for i in reversed(range(len(a))):
        f = f * (X + i + 20) + a[i]
    return f


def symbol(Q):
    """At each factor g with multiplicity m, test the first m+1 moments."""
    A = [Poly([q[603 - i] for q in Q]) for i in range(5)]
    table = [
        (X**2 - 3 * X + 1, 1, 2 * X + 3),
        (4 * X**2 + 3 * X + 1, 1, X + 1),
        (X**2 + X + 1, 1, 2 * X + 1),
        (X**3 + X**2 + 3 * X - 1, 1, 2 * X + 1),
        (3 * X**6 + 14 * X**4 - 10 * X**3 + 3 * X**2 + 2 * X - 1, 1, 2 * X + 1),
        (4 * X - 1, 2, (2 * X + 3) * (X + 2)),
        (X - 1, 2, (X + 2) * (2 * X + 7)),
        (4 * X**2 - X - 1, 2, (2 * X + 1) * (2 * X + 3)),
        (X + 1, 4, (2 * X + 3) * (2 * X + 5) * (3 * X + 5) * (3 * X + 7)),
    ]
    assert A[0].degree() == 27
    assert A[0] == A[0].content() * prod(g**m for g, m, J in table)
    radical = prod(g for g, m, J in table)
    assert radical.gcd(radical.derivative()).degree() == 0
    print("factor (low first), multiplicity, indicial polynomial (low first)")
    for g, m, J in table:
        for j in range(m + 1):
            # u[i] = coefficient of z^i modulo g of j! times the j-th moment.
            u = [Poly() for _ in range(g.degree())]
            for k in range(j + 1):
                w = A[j - k]
                b = Poly([factorial(j) // factorial(k)])
                for a in range(k):
                    b *= X - a
                    w = -X * w.derivative()
                v, r = divmod(w, g)
                assert w == v * g + r and r.degree() < g.degree()
                for i, f in enumerate(r):
                    u[i] += f * b
            if j < m:
                assert not any(u)
            else:
                scalar = []
                for f in u:
                    q, r = divmod(f, J)
                    assert not r and q.degree() <= 0 and q * J == f
                    scalar.append(q[0])
                assert Poly(scalar).gcd(g).degree() == 0
        assert all(a > 0 for a in J)
        print(list(g), m, list(J))


def primitive(v):
    g = gcd(*map(int, v))
    assert g and v[0]
    if v[0] < 0:
        g = -g
    return [x // g for x in v]


def certify(B, values):
    assert len(values) == 728 and all(len(v) == 28 for v in values)
    F = [interpolate(list(column)) for column in zip(*values)]
    assert all(f.degree() == 678 for f in F)
    g = F[0]
    for f in F[1:]:
        if f % g:
            g = g.gcd(f)
    assert g.degree() == 75
    # Factorization-free sign certificate for positive t >= 74.
    assert all(c > 0 for c in g(X + 74))
    print(
        "samples",
        len(values),
        "cofactor degree",
        F[0].degree(),
        "gcd degree",
        g.degree(),
    )
    print("gcd at 71,72,73 vanishes", *[not g(i) for i in (71, 72, 73)])
    Q = [f // g for f in F]
    assert all(q * g == f and q.degree() == 603 for q, f in zip(Q, F))
    assert Q[0][603] > 0
    h = Poly()
    for q in Q:
        h = h.gcd(q)
        if h == 1:
            break
    assert h == 1
    print("degrees", len(Q), "times 603, maximum bits", max(f.height_bits() for f in Q))
    A = Poly([q[603] for q in Q])
    Z = Poly([q[0] for q in Q])
    assert A.gcd(Z).degree() == 0
    print("lag gcd at powers 603 and 0 is constant")
    for i in [74, 100, 512, 1024]:
        assert [q(i) * g(i) for q in Q] == cofactors(B, i)
    print("holdout minors agree at 74 100 512 1024")
    early = "".join(
        " ".join(map(str, primitive([q(n) for q in Q]))) + "\n" for n in (71, 72, 73)
    )
    assert early == Path(__file__).with_name("early.txt").read_text()
    print("exceptional evaluations 71 72 73 agree")
    symbol(Q)
    return Q


def encode(Q):
    text = "".join(",".join(map(str, q)) + "\n" for q in Q).encode()
    assert sha256(text).hexdigest() == DIGEST
    return text


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--export", type=Path, help="write 28 CSV rows, constant first")
    args = parser.parse_args()
    B = system(certify=True)
    values = [cofactors(B, -20 - i) for i in range(728)]
    Q = certify(B, values)
    text = encode(Q)
    print("expanded bytes", len(text))
    print("SHA256", DIGEST)
    if args.export:
        args.export.write_bytes(text)


if __name__ == "__main__":
    main()
