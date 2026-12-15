"""Check same-lattice BB covers by a separate univariate calculation.

Python 3.10+ with no dependencies. We eliminate y using y=1+x in R/(A,B)
for all three k values, check explicit logical witnesses and verify the
coefficient-sector identity behind the 14L lower bound. Large distances
are proved in the text. This script does not enumerate all error supports.
"""


def require(ok, message):
    if not ok:
        raise ValueError(message)


def rem(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def gcd(a, b):
    while b:
        a, b = b, rem(a, b)
    return a


def mul(a, b, f):
    v = 0
    while b:
        bit = b & -b
        v ^= a << (bit.bit_length()-1)
        b ^= bit
    return rem(v, f)


def power(a, k, f):
    v = 1
    while k:
        if k & 1:
            v = mul(v, a, f)
        a = mul(a, a, f)
        k //= 2
    return v


def sector_check():
    # T^6+T+1. Enumerating the powers of T verifies the multiplicative
    # group directly, including irreducibility of the modulus.
    f = 0b1000011
    units = {power(2, i, f) for i in range(63)}
    require(units == set(range(1, 64)) and power(2, 63, f) == 1,
            'field check')
    thirds = [z for z in units if power(z, 3, f) == 1]
    sevenths = [t for t in units if power(t, 7, f) == 1 and t != 1]
    require((len(thirds), len(sevenths)) == (3, 6), 'root counts')
    for z in thirds:
        for t in sevenths:
            c = mul(z, t, f)
            x0 = 1 ^ power(c, 62, f)
            ninth = power(x0, 9, f)
            require(ninth != 1 and power(ninth, 7, f) == 1,
                    'unexpected root order')
            require(1 ^ mul(c, x0, f) ^ c == 0, 'linear equation')
    print('Verified all 18 sectors with t != 1 over GF(64).')


def dimension(L, M, sheets, twist):
    # Eliminate y. Impose x^(3L)=1, (1+x)^(sheets*M)=1 and
    # 1+c*x+c^2*(1+x)=0, c=x^L*(1+x)^(twist*M).
    f = (1 << (3*L)) | 1
    c = mul(1 << L, power(3, twist*M, f), f)
    b = 1 ^ mul(c, 2, f) ^ mul(mul(c, c, f), 3, f)
    g = gcd(gcd(f, 1 ^ power(3, sheets*M, f)), b)
    return 2*(g.bit_length()-1)


def check_pair(L, M, sheets, twist, short):
    ell, m = 3*L, sheets*M
    s = twist*M
    a, b = [(0, 0), (1, 0), (0, 1)], [(0, 0), (L+1, s), (2*L, 2*s+1)]
    for poly in [a, b]:
        require(len({(i % ell, j % M) for i, j in poly}) == 3,
                'terms merge under projection')
    if short:
        u = v = {(i*L, 0) for i in range(3)}
    else:
        v = {((i-i*L) % ell, j*M) for i in range(L) for j in range(sheets)}
        u = {((i+2*L) % ell, j) for i, j in v}
    syndrome = set()
    for poly, word in [(a, u), (b, v)]:
        for p, q in poly:
            for i, j in word:
                syndrome.symmetric_difference_update([((i+p) % ell, (j+q) % m)])
    require(not syndrome, 'nonzero syndrome')
    if short:
        # Nontriviality by evaluation at alpha, 1+alpha in F2[T]/Phi_13.
        f = (1 << 13)-1
        require(power(2, ell, f) == power(3, m, f) == 1, 'period mismatch')
        for support, expected in ((a, 0), (b, 0), (u, 1), (v, 1)):
            value = 0
            for i, j in support:
                value ^= mul(power(2, i, f), power(3, j, f), f)
            require(value == expected, 'short witness evaluation')
    else:
        # Horizontal test after projection t=1, x=omega*X, y=omega^2.
        # F = u+omega*v at this specialization vanishes on boundaries.
        test = [0]*L
        for offset, word in enumerate((u, v)):
            for i, j in word:
                test[i % L] ^= (1, 2, 3)[(offset+i+2*j) % 3]
        require(len(set(test)) == 1 and test[0] != 0, 'horizontal test')
    return len(u)+len(v)


def run(L, M):
    require(M % 117 == 0 and M >= 7*L and M % 7 and M % 2,
            'period assumption')
    results = []
    for sheets, twist, k, w in ((1, 0, 4, 2*L), (7, 0, 28, 6), (7, 1, 4, 14*L)):
        actual = dimension(L, M, sheets, twist)
        weight = check_pair(L, M, sheets, twist, w == 6)
        require(actual == k and weight == w, 'dimension or witness weight')
        results.append((6*L*sheets*M, actual, weight))
    print(f'L={L}, M={M}', *results)


if __name__ == '__main__':
    sector_check()
    print('Each triple gives (n, k, witness weight). Order is base, B0, B1.')
    run(13, 117)
    for j in range(5):
        n = 4**j
        run(13*n, 117*(2*n+1))
