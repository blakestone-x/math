"""Independent exact checks from Kurkov's original triangle and the uncombined series coefficients."""

from fractions import Fraction
from math import factorial

def diagonal(limit):
    """T(n,n), 0 <= n <= limit, including the zero column in each row."""
    row = [1]
    yield 1
    for n in range(1, limit + 1):
        new = [0, row[-1]]
        for k in range(2, n + 1):
            new.append(new[-1] + (n - 2) * row[n - k])
        yield new[-1]
        row = new

def valuation(number):
    assert isinstance(number, int) and number > 0
    return (number & -number).bit_length() - 1

def check(limit=256):
    a = list(diagonal(limit))
    for n in range(1, len(a)):
        if n % 2:
            target = 1 + n.bit_count()
        else:
            target = (3, 3, 2, 0, 3, 3, 2, 1)[n // 2 % 8]
        assert n + 1 - valuation(a[n]) == target, n
    b = a[2::2]
    u = [Fraction(value, 4**m) for m, value in enumerate(b)]
    assert all(x.denominator == 1 for x in u)
    for h in range(1, 7):
        mod = 2**h
        residues = [int(x) % mod for x in u]
        period = max(4, mod)
        assert residues[period:] == residues[:-period]
        assert all(residues[q:] != residues[:-q] for q in range(1, period))
    # Ordinary tangent coefficients via differentiation, divided powers for B,D.
    t = [Fraction(), Fraction(1)]
    for i in range(2, len(b)):
        t.append(sum(t[j] * t[i - j] for j in range(1, i)) / (2 * i - 1))
    B = [Fraction(x, factorial(2*m + 1)**2) for m, x in enumerate(b)]
    D = [Fraction(x, factorial(2*m)**2) for m, x in enumerate(b)]
    for m in range(1, len(b)):
        # [x^(2m-1)] LD, with both right-hand series products uncombined.
        lhs = (2*m)**2 * D[m]
        rhs = D[m - 1] + 4*m*B[m - 1]
        rhs += sum(t[m-r]*(4*r+3)*D[r] for r in range(m))
        rhs -= sum(t[m-r-1]*B[r] for r in range(m-1))
        assert lhs == rhs, m
    print(f'Exact checks passed through n={limit}, including {len(b)-1} coefficient identities.')

if __name__ == '__main__':
    check()
