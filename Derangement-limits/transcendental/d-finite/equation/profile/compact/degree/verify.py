"""Additional root, filter, and independent series checks."""

from collections import Counter
from math import prod
from random import Random
from sys import argv

from flint import (
    fmpq_poly as Y,
    fmpq_mat,
    fmpz_mod_poly_ctx,
    fq_default_ctx,
    fq_default_poly_ctx,
)

from degree import P, R, Z, load_cache, minimum, red, split, t
import compare


def symbols(Q):
    A = Z([a[603] for a in Q])
    counts = Counter()
    for f, m in red(A).factor()[1]:
        C = fq_default_ctx(modulus=fmpz_mod_poly_ctx(P)(list(map(int, f))))
        B = fq_default_poly_ctx(C)
        a = C.gen()
        assert sum(int(v) * a**i for i, v in enumerate(f)) == 0
        S = B([sum(int(h[j] % P) * a**i for i, h in enumerate(Q)) for j in range(604)])
        assert S.degree() == 603 - m and S.gcd(S(B.gen() - 1)).degree() == 0
        counts[m] += f.degree()
    assert counts == {1: 15, 2: 4, 4: 1}
    print(
        "mod",
        P,
        "all 20 symbol roots: multiplicity, count, gcd degree, residual-linear minimum",
    )
    for m, n in sorted(counts.items()):
        print(m, n, 0, 613 - m)
    return A


def vector(Q, H, n):
    """At one index, use rational arithmetic, independent of polynomial Bareiss."""
    u, D, K = split(H)
    f = K.degree()
    rows = [Y([0] * i + [q(n - u - i) for q in Q]) for i in range(f + 1)]
    if f:
        M = []
        for row in rows:
            b = row % Y(K)
            M.append([b[i] for i in range(f)])
        w = [(-1) ** i * fmpq_mat(M[:i] + M[i + 1 :]).det() for i in range(f + 1)]
    else:
        w = [1]
    S = sum(a * b for a, b in zip(w, rows))
    V, rem = divmod(S, Y(K))
    assert not rem and V.degree() == 27
    out = V * Y(R // D)
    assert out.degree() == 70 - D.degree() and out[0]
    return out


def filters(Q, A):
    cases = [
        ("original", Z([1])),
        ("shift", t**7),
        ("full", R),
        ("one ordinary", t - 2),
        ("linear divisor", t + 1),
        ("quadruple symbol", R * (t + 1)),
        ("double symbol", R * (4 * t - 1)),
        ("partial", (t - 1) ** 4),
        ("repeated", R * (t + 1) ** 3),
        ("mixed", (t + 1) ** 5 * (t - 1) ** 4 * (t - 2) ** 2),
        ("shifted", t**8 * R * (t - 2) ** 3 * (t + 1)),
        ("nonmonic", R * (7 * t**2 - 2 * t + 1) ** 2),
        ("bad leading reduction", R * (P * t - 2)),
        ("bad constant reduction", R * (t - P)),
        ("perturbed constant", (t + 1) ** 3 + 2),
    ]
    rng = Random(151027)
    for j in range(4):
        roots = [rng.randrange(2, 22) for _ in range(j + 2)]
        cases.append(
            ("random " + " ".join(map(str, roots)), prod(t - i for i in roots))
        )
    for f, m in A.factor()[1]:
        cases.append(("symbol " + " ".join(map(str, f)), R * f))
    print("filter | span degree f symbol_loss defect arithmetic")
    for label, H in cases:
        a = minimum(Q, H)
        assert a[4] == 0
        if label in ["one ordinary", "double symbol", "quadruple symbol"]:
            assert a[:-1] == minimum(Q, H, True)[:-1]
        print(label, "|", *a)
    assert minimum(Q, (t + 1) ** 3 + 2)[0] == 70
    assert minimum(Q, R * (t + 1) ** 3)[:2] == (27, 621)
    assert minimum(Q, R * (4 * t - 1))[:2] == (27, 611)
    assert minimum(Q, R * (t + 1))[:2] == (27, 609)
    assert minimum(Q, t + 1)[:2] == (69, 603)
    assert minimum(Q, t - 2)[:2] == (70, 613)
    assert minimum(Q, t**7)[:2] == (70, 603)
    try:
        minimum(Q, Z())
    except ValueError:
        pass
    else:
        raise AssertionError("zero filter accepted")
    print("large filters, degree certificates only")
    for label, H, answer in [
        ("R+1", R + 1, (70, 1033)),
        ("reversed R", Z(list(reversed(list(R)))), (52, 853)),
        ("R-288*z^43", R - R[43] * t**43, (70, 1023)),
        ("R squared", R * R, (27, 1011)),
    ]:
        a = minimum(Q, H)
        print(label, "|", *a)
        assert a[:2] == answer and a[4] == 0
    return cases


def residuals(Q, cases):
    y = compare.algebraic() + compare.elliptic()
    assert y.prec > 1024 and all(y[i].denominator == 1 for i in range(1025))
    d = Z([y[i].numerator for i in range(1025)])
    hits = 0
    for label, H in cases:
        a = H * d
        assert a.degree() >= 1024
        for n in [150, 512, 1024]:
            v = vector(Q, H, n)
            assert sum(c * a[n - j] for j, c in enumerate(v)) == 0
            hits += 1
    n = 512
    H = R * (t + 1) ** 2 * (2 * t - 1)
    a = H * d
    v = vector(Q, H, n)

    def residual(b, w):
        return sum(c * b[n - j] for j, c in enumerate(w))

    assert residual(a, v) == 0
    assert residual((H + 1) * d, v)
    assert residual((H - H[H.degree()] * t ** H.degree()) * d, v)
    assert residual(Z(list(reversed(list(H)))) * d, v)
    assert residual(a, vector(Q, H, n + 1))
    assert residual(a, v + 1)
    print(
        len(cases),
        "filters,",
        hits,
        "rational determinant residuals zero at 150,512,1024",
    )
    print(
        "Detected zero input, perturbed filter, lost term, reversed filter, shifted evaluation, altered lag"
    )


if __name__ == "__main__":
    Q = load_cache(argv[1])
    A = symbols(Q)
    residuals(Q, filters(Q, A))
