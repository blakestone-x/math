"""Exact independent checks of contacts and real affine spanning over C.

No third-party packages. The infinite construction is proved in the paper.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb


def check_selection(n):
    # Individual phase or ratio displacements, centered at their mean.
    base = n + 1
    terms = [base**j for j in range(n)]
    offsets = [n*t - sum(terms) for t in terms]
    bound = 1 + n*max(map(abs, offsets))
    contacts = []
    count = 0
    for multiset in combinations_with_replacement(range(n), n):
        displacement = sum(offsets[i] for i in multiset)
        assert abs(displacement) < bound
        if displacement % bound == 0:
            contacts.append(multiset)
        count += 1
    assert contacts == [tuple(range(n))]
    assert count == comb(2*n-1, n)
    return count


def complex_multiply(z, w):
    a, b = z
    x, y = w
    return a*x-b*y, a*y+b*x


def affine_row(a, b, n):
    # Normalized pure powers in the affine chart Q=1, up to the
    # common coefficient c and binomial scalings. Omit Im(1).
    v = (F(a, a*a+b*b), F(-b, a*a+b*b))
    row = []
    for j in range(n+1):
        row.append(v[0])
        if j != 1:
            row.append(v[1])
        v = complex_multiply(v, (a, b))
    return row


def rank(rows):
    pivots = {}
    for row in rows:
        for j in range(len(row)):
            a = row[j]
            if not a:
                continue
            if j not in pivots:
                pivots[j] = [x/a for x in row]
                break
            row = [x-a*y for x, y in zip(row, pivots[j])]
    return len(pivots)


if __name__ == "__main__":
    for n in range(2, 12):
        count = check_selection(n)
        rows = [affine_row(a, b, n) for a in range(1, n+2)
                for b in range(n+1)]
        r = rank(rows)
        assert r == 2*n+1
        print(f"Degree {n}: {count} multiplicity tests, one contact, "
              f"real affine dimension {r-1}.")
