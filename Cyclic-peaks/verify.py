"""Check permutations, the coefficient identity, the generating function, and two OEIS tables."""
from collections import Counter
from hashlib import sha256
from itertools import permutations
from math import comb
from pathlib import Path
import sys


def peak_rows(limit):
    row = [1]
    yield row
    for m in range(1, limit):
        row = [(2 + 2*j) * (row[j] if j < len(row) else 0)
               + ((m + 1 - 2*j) * row[j-1] if j > 0 else 0)
               for j in range((m + 2) // 2)]
        yield row


def binomial_integer(a, b):
    if a < 0:
        return (-1)**b * comb(b - a - 1, b)
    return comb(a, b) if b <= a else 0


def coefficient_count(m, k):
    v = 0
    for j in range(1, k + 1):
        h = k - j
        c = sum((-1)**i * comb(m+2, i) * binomial_integer(2*k-2-m, h-i)
                for i in range(min(h, m+2) + 1))
        v += j**m * c
    shift = m - 2*k + 1
    if shift >= 0:
        return v << shift
    assert v % (1 << -shift) == 0
    return v >> -shift


def closed_form(n):
    v = 3**(n+1) - n * 2**(n+2) + 2*n*n - 3
    assert (2**n * v) % 256 == 0
    return 2**n * v // 256


def compare(values, digest, path=None):
    pairs = list(enumerate(values))
    assert sha256("".join(f"{n} {v}\n" for n, v in pairs).encode()).hexdigest() == digest
    if path is not None:
        assert pairs == [tuple(map(int, s.split())) for s in Path(path).read_text().splitlines()
                         if s.strip() and not s.startswith("#")]


def main():
    rows = [[], *peak_rows(201)]  # rows[m] counts permutations on m labels.
    flat = [1, 1]
    for n in range(2, 201):
        flat.extend([0, *(n * v for v in rows[n-1])])
    paths = sys.argv[1:]
    compare(flat, "28cdb167f74e9e9618591c28ec90c49a3726813de0ee46328745be2f4259fc59",
            paths[0] if paths else None)
    compare([closed_form(n) for n in range(20)],
            "f57db18675abab290f818ed7ed8a15529607fa94e614bfa61235db9f01d559db",
            paths[1] if len(paths) > 1 else None)
    tested = 0
    for m in range(1, 41):
        for k in range(1, (m+1)//2 + 3):
            assert coefficient_count(m, k) == (rows[m][k-1] if k <= len(rows[m]) else 0)
            tested += 1
    for n in range(2, 10):
        circle, endpoint = Counter(), Counter()
        for p in permutations(range(n)):
            circle[sum(p[i-1] > p[i] < p[(i+1) % n] for i in range(n))] += 1
            endpoint[sum((i == 0 or p[i-1] < p[i]) and (i+1 == n or p[i+1] < p[i])
                         for i in range(n))] += 1
        assert circle == {k: n*v for k,v in enumerate(rows[n-1], 1)}
        assert endpoint == dict(enumerate(rows[n], 1))
    den = [1]
    for r in (2, 2, 2, 4, 4, 6):
        den = [a - r*b for a,b in zip(den + [0], [0] + den)]
    for n in range(200):
        assert 16*closed_form(n) == (rows[n+1][2] if len(rows[n+1]) > 2 else 0)
        assert sum(c*closed_form(n-i) for i,c in enumerate(den) if i <= n) == {4:1, 5:-3}.get(n, 0)
    print("10,201 cyclic-valley entries agree with the published rows 0 through 200.")
    print("20 endpoint-maxima terms agree with the published table; 200 satisfy the closed form and rational generating function.")
    print(f"{tested} coefficient identities checked; both counting conventions checked by exhaustive permutations through size 9.")


if __name__ == "__main__":
    main()
