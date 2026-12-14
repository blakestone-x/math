"""Small exact checks for ramified quadratic places; Python 3.10+, stdlib."""
from collections import Counter
from itertools import combinations, product


def val(a, p):
    if a == 0:
        return 1000  # larger than all finite input valuations below
    j = 0
    while a % p == 0:
        a //= p
        j += 1
    return j


def norm_model(p):
    # pi^2=p, N(pi)=-p. The leading digit comes from the smaller valuation.
    parity = Counter()
    for a, b in product(range(-96, 97), repeat=2):
        if not (a or b):
            continue
        j = min(2*val(a, p), 2*val(b, p)+1)
        n = a*a-p*b*b
        assert n and val(n, p) == j
        leading = (a if j % 2 == 0 else b) // p**(j//2)
        assert leading % p and n % (-p)**j == 0
        assert (n // (-p)**j - leading**2) % p == 0
        parity[j % 2] += 1
    print("integer norm", p, parity[0], parity[1])


def check_digits(p, poly=None):
    # With poly=(a,b), represent the field with u^2=a+bu.
    if poly is None:
        digits = [(i, 0) for i in range(p)]
        a = b = 0
    else:
        a, b = poly
        assert all((x*x-a-b*x) % p for x in range(p))  # irreducible quadratic
        digits = list(product(range(p), repeat=2))

    def square(x, y):
        return ((x*x+a*y*y) % p, (2*x*y+b*y*y) % p)

    colors = Counter()
    degrees = {}
    for (x, y), (r, s) in combinations(digits, 2):
        c = square(x-r, y-s)
        assert c != (0, 0) and c == square(r-x, s-y)
        colors[c] += 1
        degree = degrees.setdefault(c, Counter())
        degree[x, y] += 1
        degree[r, s] += 1
    highest = max(max(d.values()) for d in degrees.values())
    assert highest <= 2 and max(colors.values()) <= len(digits)
    print("full field", len(digits), len(colors), highest, max(colors.values()))


def groups():
    # In F3 all nonzero differences square to 1; every group is a clique.
    subsets = [tuple(j for j in range(3) if mask >> j & 1) for mask in range(8)]
    tested = acyclic = 0
    for family in product(subsets, repeat=5):
        sizes = [len(s) for s in family]
        n = sum(sizes)
        if n < 5 or max(sizes) < 2:
            continue
        tested += 1
        edges = sum(k*(k-1)//2 for k in sizes)
        assert edges <= n
        if all(k < 3 for k in sizes):
            acyclic += 1
            assert 2*edges <= n
    print("F3 grouped", tested, acyclic)


for prime in (2, 3, 5, 7, 11):
    norm_model(prime)
    check_digits(prime)
for data in ((2, (1, 1)), (3, (2, 0)), (5, (2, 0)), (7, (3, 0))):
    check_digits(*data)
groups()
