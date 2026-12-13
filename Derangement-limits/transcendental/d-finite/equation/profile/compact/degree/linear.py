"""Exact adjacent-row identities and modular certificate for the linear locus."""

from hashlib import sha256
from math import prod
from sys import argv

from degree import P, R, Z, F, red, t, load_cache, interpolate


def adjacent(Q):
    L = (2 * t - 9) * (t - 2) * prod(t - i for i in range(8))
    M = (
        384
        * (2 * t - 135)
        * (2 * t - 137) ** 2
        * (2 * t - 139)
        * prod(t - i for i in range(65, 71))
    )
    G, rem = divmod(Q[0], L)
    assert not rem and G.degree() == 593
    S = [a(t - 1) for a in Q]
    assert S[-1] == G * M
    # Q_0(t-1) q(t,z) - q_1(t) z q(t-1,z) vanishes modulo G.
    U = S[0]
    for a, b in zip(Q + [Z()], [Z()] + S):
        assert not (a * U - Q[1] * b) % G
    g = red(G)
    assert g.degree() == 593 and g.gcd(red(U)) == 1
    assert g.gcd(red(Q[-1])) == g.gcd(red(S[-2])) == g.gcd(g.derivative()) == 1
    assert all(g(i) for i in range(8)) and g(139 * pow(2, -1, P) % P)
    print("G degree", G.degree(), "endpoint identities and 29 exact congruences OK")
    print("mod", P, "G squarefree, coprime to q0(t-1), q27(t), q26(t-1)")
    q100 = red(Z([h(100) for h in Q]))
    h100 = red(Z([0] + [h(99) for h in Q]))
    assert q100.degree() == 27 and h100.degree() == 28 and q100.gcd(h100) == 1
    print("q(100,z) and z*q(99,z) coprime, degrees 27 and 28")
    return G, S


def specials(Q):
    # Homogeneous evaluation at i/2 with denominator 2^603.
    def orders(i):
        h = Z([sum((a[j] * i**j) << (603 - j) for j in range(604)) for a in Q])
        return next(k for k, x in enumerate(h) if x), 27 - h.degree()

    low = [orders(2 * i)[0] for i in range(8)]
    high = [orders(2 * i)[1] for i in range(64, 70)]
    half = [orders(i)[1] for i in [133, 135, 137]]
    assert (
        low == list(range(1, 9)) and high == list(range(6, 0, -1)) and half == [3, 2, 1]
    )
    print("orders at z=0, t=0..7", *low)
    print("orders at infinity, t=64..69", *high)
    print("orders at infinity, t=66.5,67.5,68.5", *half)
    A = Z([a[603] for a in Q])
    factors = A.factor()[1]
    assert sorted((f.degree(), m) for f, m in factors) == [
        (1, 2),
        (1, 2),
        (1, 4),
        (2, 1),
        (2, 1),
        (2, 1),
        (2, 2),
        (3, 1),
        (6, 1),
    ]
    C = Z([1])
    for f, m in factors:
        C *= f ** (m * (m + 1))
        for j in range(m):
            assert not Z([a[603 - j] for a in Q]) % f ** (m - j)
    assert C.degree() == 74 and red(C).degree() == 74
    print("symbol loss in resultant", C.degree(), "verified all top coefficient orders")
    return red(A), red(C)


def locus(Q, S, G, A, C):
    q, s = list(map(red, Q)), list(map(red, S))
    g = red(G)
    g *= pow(int(g[593]), -1, P)
    assert g[593] == 1

    def value(i):
        a, b = F([], P), F([], P)
        for h, k in zip(reversed(q), reversed(s)):
            a = a * i + h
            b = b * i + k
        assert a.degree() == b.degree() == 603
        # With the monic g, Res(g,b) = Res(g,b mod g).
        return int(a.resultant(b)), int(g.resultant(b % g))

    n = 2 * 27 * 603 + 1
    data = [value(i) for i in range(10, 10 + n)]
    U = interpolate(10, [u for u, b in data])
    B = interpolate(10, [b for u, b in data[: 26 * 593 + 1]])
    for i in [40, 24908, 50001, 99101]:
        assert (int(U(i)), int(B(i))) == value(i)
    assert U.degree() == 32543 and B.degree() == 15418
    assert B.gcd(A) == 1 and B[0] and A.degree() == 27 and A[0]
    print("interpolation nodes", n, 26 * 593 + 1, "plus checks at 40 24908 50001 99101")
    print("degrees of resultant and denominator", U.degree(), B.degree())
    E, rem = divmod(U, B * C * red(t) ** 29)
    assert not rem and E.degree() == 17022 and E[0]
    assert E.gcd(E.derivative()) == E.gcd(A * red(R) * B) == 1
    assert red(R).degree() == 43 and R[0]
    E *= pow(int(E[17022]), -1, P)
    assert E[17022] == 1
    x = red(t)
    assert E.gcd(x.pow_mod(P, E) - x) == 1
    print("no roots in F_p, hence no rational exceptional roots")
    print("normalized degree", E.degree(), "squarefree and coprime to z A R B")
    data = (",".join(map(str, E)) + "\n").encode()
    print("monic modular exceptional polynomial CSV SHA256", sha256(data).hexdigest())
    return E


def main(cache):
    Q = load_cache(cache)
    G, S = adjacent(Q)
    A, C = specials(Q)
    locus(Q, S, G, A, C)


if __name__ == "__main__":
    assert len(argv) == 2
    main(argv[1])
