"""Sparse exact checks for the distance-decreasing second cover.

Rows are binary polynomials in x held as integers. Dictionary keys (j,k,l)
represent z^j y^k w^l. The final syndrome is computed in the full ring.
A specialization at x=y=omega and z=1 retains the w axis to test that the
witness is not a boundary. These checks do not prove minimum distances.
"""

from math import gcd


def check(s, h):
    q = 2**s
    t = q + 1
    L = 3 * (q * (q*q - 1) + 1)
    b = h & -h
    r = h // b
    assert s >= 3 and s % 2 and b >= 2 and gcd(r*L, q*q-1) == 3
    mask = (1 << t) - 1

    def rotate(row, a):
        a %= t
        return ((row << a) & mask) | (row >> (t-a))

    def times(terms, f, into=None):
        # XOR polynomial 'terms' times f into a new or supplied dictionary.
        result = {} if into is None else into
        for a, j, k, l in terms:
            for (u, v, w), row in f.items():
                key = (u ^ j, (v+k) % (r*L), (w+l) % b)
                val = result.get(key, 0) ^ rotate(row, a)
                if val:
                    result[key] = val
                else:
                    result.pop(key, None)
        return result

    def value(f):
        # In F_4[C_b], omega^0, omega^1, omega^2 are 01, 10, 11.
        classes = [sum(1 << j for j in range(i, t, 3)) for i in range(3)]
        out = [0]*b
        for (_, k, j), row in f.items():
            for i, subgroup in enumerate(classes):
                if (row & subgroup).bit_count() % 2:
                    out[j] ^= (1, 2, 3)[(i+k) % 3]
        return out

    def weight(f):
        return sum(row.bit_count() for row in f.values())

    # Geometric series in (1+x)y and its square.
    F, F2 = {}, {}
    c, c2 = 1, 1
    for k in range(t):
        F[0, k, 0] = c
        F2[0, 2*k, 0] = c2
        c ^= rotate(c, 1)
        c2 ^= rotate(c2, 2)
    assert weight(F) == weight(F2) == 3**s + 2
    one = {(0, 0, 0): 1}
    S = [(0, 0, 0, j) for j in range(b)]        # delta^(b-1)
    T = [(0, i, 0, j) for i in range(2)
         for j in range(0, b, 2)]               # epsilon delta^(b-2)
    xyt, y = [(1, 0, t, 0)], [(0, 0, 1, 0)]
    D = times(xyt, one, times(y, F))
    E = times(xyt, F, times(y, F2))
    V = times(T, D, times(S, one))
    U = times(T, E, times(S, F))

    A = [(0, 0, 0, 0), (0, 1, 1, 0), (1, 0, 1, 0)]
    B = [(0, 0, 0, 1), (1, 1, t, 0), (t-1, 0, t, 0)]
    assert times(A, U) == times(B, V)
    assert value(times(A, one)) == [0]*b
    assert value(V) == [1]*b
    witness = weight(U) + weight(V)
    assert witness == b*(10 * 3**(s-1) + 9)
    assert witness <= b*(4 * weight(F) + 2)
    lower = t*(t-2)//3
    print(f's={s}, h={h}, n={2*t*L}, intermediate lower bound={lower}, '
          f'final witness={witness}, final bound={b*(4*weight(F)+2)}')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled")
    for s, h in ((3, 2), (3, 4), (3, 8), (5, 2), (7, 6), (7, 10),
                 (9, 2), (11, 2), (13, 2)):
        check(s, h)
