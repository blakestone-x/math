#!/usr/bin/env python3
"""Exact, standard-library verifier for the displayed 16-vertex strict fixture.

No graph search.  Verifies ordinary B, binary D and its pointed quotient K,
both characteristic polynomials and rank sequences, integer tau(B), and a
looped rational Gram-square-root certificate for that same leave.
"""
from collections import Counter

N = 16
EDGES = [
    (4, 9), (11, 15), (7, 15), (10, 15), (11, 12), (2, 5),
    (0, 14), (3, 4), (3, 10), (0, 8), (9, 14), (4, 12),
    (7, 13), (5, 14), (1, 6), (0, 1), (3, 13), (10, 11),
    (1, 5), (2, 7), (6, 8), (6, 13), (2, 12), (8, 9),
]


def binary_rank(rows, n):
    a = list(rows)
    r = 0
    for j in range(n):
        i = next((i for i in range(r, len(a)) if (a[i] >> j) & 1), None)
        if i is None:
            continue
        a[i], a[r] = a[r], a[i]
        for k in range(r + 1, len(a)):
            if (a[k] >> j) & 1:
                a[k] ^= a[r]
        r += 1
    return r


def binary_product(a, b):
    out = []
    for row in a:
        ans = 0
        while row:
            j = (row & -row).bit_length() - 1
            ans ^= b[j]
            row ^= 1 << j
        out.append(ans)
    return out


def binary_apply(a, x):
    return sum((((r & x).bit_count() & 1) << i) for i, r in enumerate(a))


def power_ranks(a):
    n = len(a)
    z = [1 << i for i in range(n)]
    ranks = [n]
    for _ in range(n + 1):
        z = binary_product(z, a)
        ranks.append(binary_rank(z, n))
        if ranks[-1] == ranks[-2]:
            return ranks
    raise AssertionError("rank sequence failed to stabilize")


def pointed_quotient(d):
    """Basis e_i+e_last, i<n-2, for even vectors modulo all-ones."""
    n = len(d)
    rows = [0] * (n - 2)
    for i in range(n - 2):
        y = binary_apply(d, (1 << i) | (1 << (n - 1)))
        assert y.bit_count() % 2 == 0
        if (y >> (n - 2)) & 1:
            y ^= (1 << n) - 1
        for j in range(n - 2):
            if (y >> j) & 1:
                rows[j] |= 1 << i
    return rows


# Polynomials over F2 represented by coefficient bit masks.
def p_mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        a <<= 1
        b >>= 1
    return z


def p_divrem(a, b):
    assert b
    q = 0
    while a and a.bit_length() >= b.bit_length():
        s = a.bit_length() - b.bit_length()
        q ^= 1 << s
        a ^= b << s
    return q, a


def p_div_exact(a, b):
    q, r = p_divrem(a, b)
    assert r == 0
    return q


def p_det(a):
    """Fraction-free determinant over F2[t]."""
    a = [r[:] for r in a]
    prev = 1
    n = len(a)
    for i in range(n - 1):
        if not a[i][i]:
            j = next((j for j in range(i + 1, n) if a[j][i]), None)
            if j is None:
                return 0
            a[i], a[j] = a[j], a[i]  # signs are equal over F2
        pivot = a[i][i]
        for j in range(i + 1, n):
            for k in range(i + 1, n):
                a[j][k] = p_div_exact(
                    p_mul(pivot, a[j][k]) ^ p_mul(a[j][i], a[i][k]), prev
                )
        for j in range(i + 1, n):
            a[j][i] = 0
        prev = pivot
    return a[-1][-1]


def characteristic(a):
    n = len(a)
    return p_det([
        [((a[i] >> j) & 1) ^ (2 if i == j else 0) for j in range(n)]
        for i in range(n)
    ])


def p_str(a):
    return "+".join(
        "1" if i == 0 else ("t" if i == 1 else f"t^{i}")
        for i in range(a.bit_length() - 1, -1, -1)
        if (a >> i) & 1
    ) or "0"


def int_det(a):
    """Fraction-free exact integer determinant."""
    a = [r[:] for r in a]
    prev = 1
    sign = 1
    n = len(a)
    for i in range(n - 1):
        if a[i][i] == 0:
            j = next((j for j in range(i + 1, n) if a[j][i] != 0), None)
            if j is None:
                return 0
            a[i], a[j] = a[j], a[i]
            sign = -sign
        pivot = a[i][i]
        for j in range(i + 1, n):
            for k in range(i + 1, n):
                value = pivot * a[j][k] - a[j][i] * a[i][k]
                assert value % prev == 0
                a[j][k] = value // prev
        for j in range(i + 1, n):
            a[j][i] = 0
        prev = pivot
    return sign * a[-1][-1]


def zero_halves(ranks):
    """Halved zero-primary elementary-divisor multiset, from power ranks."""
    result = []
    for j in range(1, len(ranks) - 1):
        m = ranks[j - 1] - 2 * ranks[j] + ranks[j + 1]
        assert m >= 0 and m % 2 == 0
        result.extend([j] * (m // 2))
    return result


def pairable(sizes):
    counts = Counter(sizes)
    for j in range(max(counts, default=1), 1, -1):
        if counts[j] % 2:
            if counts[j - 1] == 0:
                return False
            counts[j - 1] -= 1
    return True


def main():
    b = [0] * N
    assert len(EDGES) == 24
    for i, j in EDGES:
        assert 0 <= i < N and 0 <= j < N and i != j
        assert not ((b[i] >> j) & 1)
        b[i] |= 1 << j
        b[j] |= 1 << i
    assert [row.bit_count() for row in b] == [3] * N
    triangles = [
        (i, j, k)
        for i in range(N) for j in range(i + 1, N)
        for k in range(j + 1, N)
        if (b[i] >> j) & 1 and (b[i] >> k) & 1 and (b[j] >> k) & 1
    ]
    assert triangles == [(10, 11, 15)]
    c = (1 << N) - 1
    seen = 1
    while True:
        new = seen
        for i in range(N):
            if (seen >> i) & 1:
                new |= b[i]
        if new == seen:
            break
        seen = new
    assert seen == c

    d = [b[i] ^ c ^ (1 << i) for i in range(N)]
    assert binary_apply(d, c) == 0
    k = pointed_quotient(d)
    ranks_d, ranks_k = power_ranks(d), power_ranks(k)
    assert ranks_d == [16, 12, 10, 10]
    assert ranks_k == [14, 12, 10, 10]
    augmented = binary_rank(d + [c], N)
    assert augmented == 13
    p = (1 << 5) | (1 << 2) | 1
    assert p_divrem(p, 2)[1] != 0
    assert p_divrem(p, 3)[1] != 0
    # No linear factor and no irreducible quadratic -> irreducible of degree 5.
    assert p_divrem(p, 7)[1] == 1
    char_d, char_k = characteristic(d), characteristic(k)
    assert char_d == (p_mul(p, p) << 6)
    assert char_k == (p_mul(p, p) << 4)
    half_d, half_k = zero_halves(ranks_d), zero_halves(ranks_k)
    assert half_d == [1, 2] and pairable(half_d)
    assert half_k == [2] and not pairable(half_k)
    # The nonzero primary has total exponent two, and alternate-form
    # multiplicities are even: both elementary divisors are p^1.
    # Its halved list [1] passes for D and K.

    lap_cofactor = [
        [3 if i == j else -((b[i] >> j) & 1) for j in range(N - 1)]
        for i in range(N - 1)
    ]
    tau = int_det(lap_cofactor)
    assert tau == 158404 == 398**2

    # The SAME leave has an integer symmetric zero-one looped root.
    # Its diagonal is nonzero, so it is NOT a graph host and no
    # rational trace-zero root assertion follows. Invertibility and
    # P^2=3I+J-B certify rational Gram congruence to the identity.
    support = [
        [0, 3, 7, 12], [2, 4, 8, 15], [1, 12, 14, 15], [0, 9, 13, 15],
        [1, 7, 8, 10], [5, 7, 9, 11], [6, 9, 10, 12], [0, 4, 5, 10],
        [1, 4, 11, 13], [3, 5, 6, 15], [4, 6, 7, 14], [5, 8, 12, 13],
        [0, 2, 6, 11], [3, 8, 11, 14], [2, 10, 13, 14], [1, 2, 3, 9],
    ]
    pmask = [sum(1 << j for j in r) for r in support]
    assert all(p.bit_count() == 4 for p in pmask)
    loops = [i for i in range(N) if (pmask[i] >> i) & 1]
    assert loops == [0, 5, 6, 14]
    for i in range(N):
        for j in range(N):
            assert ((pmask[i] >> j) & 1) == ((pmask[j] >> i) & 1)
            expected = (3 if i == j else 0) + 1 - ((b[i] >> j) & 1)
            assert (pmask[i] & pmask[j]).bit_count() == expected
    detp = int_det([[(pmask[i] >> j) & 1 for j in range(N)] for i in range(N)])
    assert detp == 6368 and detp**2 == N**2 * tau

    print("Connected cubic leave, unique triangle:", triangles[0])
    print("D power ranks:", ranks_d, "augmented rank:", augmented)
    print("K power ranks:", ranks_k)
    print("char D:", p_str(char_d), "char K:", p_str(char_k))
    print("Zero-primary half lists:", half_d, half_k)
    print("Unpointed criterion PASS, pointed quotient FAIL")
    print("Kirchhoff tree count:", tau, "=398^2")
    print("Looped Gram root det:", detp, "loops:", loops, "P^2=3I+J-B")
    print("All exact checks PASS; this excludes a leave, not an order.")


if __name__ == "__main__":
    main()

