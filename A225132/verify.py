"""Certify the root and compare the first 1000 coefficients with OEIS A225132."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import sys

M = 1405177106052044382954383665084982310
Q = 10**36
TABLE_SHA = "ab60642d74fa9c096900e9ab941d0989d48d899a41d6989792aaee9d0f6a0b4e"


def product_bounds(x):
    p = (1 + x)**2
    for j in range(1, 8):
        p *= 1 - x**(2**j)
    y = x**256
    return p * (1 - y / (1 - y)), p


def direct_inverse(length):
    bits = [(i + 1).bit_count() % 2 for i in range(length)]
    values = [1]
    for m in range(1, length):
        values.append(-sum(values[m - i] for i in range(1, m + 1) if bits[i]))
    return values


def positive_inverse(length):
    parts = [1] + [0] * (length // 2)
    part = 1
    while part < len(parts):
        for j in range(part, len(parts)):
            parts[j] += parts[j - part]
        part *= 2
    values = []
    for n in range(length):
        twice = 2 * parts[n // 2] + sum(parts[j] * values[n - 2*j + 1]
                                         for j in range(2, (n + 1) // 2 + 1))
        assert twice % 2 == 0
        values.append(twice // 2)
    return values


def main():
    assert product_bounds(Fraction(Q, M))[1] < 1
    assert product_bounds(Fraction(Q, M + 1))[0] > 1
    values = direct_inverse(1000)
    assert positive_inverse(1000) == [(-1)**n * a for n, a in enumerate(values)]
    rows = list(enumerate(values, 1))
    if len(sys.argv) > 1:
        supplied = [tuple(map(int, s.split())) for s in Path(sys.argv[1]).read_text().splitlines()
                    if s.strip() and not s.startswith("#")]
        assert rows == supplied
    assert sha256("".join(f"{i} {v}\n" for i, v in rows).encode()).hexdigest() == TABLE_SHA
    print("Exact rational product bounds enclose |L| between consecutive multiples of 10^-36.")
    print("1.405177106052044382954383665084982310 < |L| < 1.405177106052044382954383665084982311")
    print("Two reciprocal-series algorithms agree with all 1,000 published terms.")


if __name__ == "__main__":
    main()
