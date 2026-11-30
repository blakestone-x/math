"""Exact coefficients and direct permutation counts. Optional OEIS b-file argument."""
from hashlib import sha256
from itertools import permutations
from math import comb, exp, factorial, pi, sqrt
from pathlib import Path
import sys

TABLE_SHA = "dc07846c12c9104589da38323fbac51a9e73ea64ca0ddb222e2596fbe1bfc47c"


def coefficients(m, limit):
    # EGF coefficient polynomials in u, in ascending degree.
    powers = [[(-1) ** k * comb(p, k) for k in range(p + 1)]
              for p in range(limit // m + 1)]
    rows = []
    for n in range(limit + 1):
        row = [0] * (n // m + 1)
        if n % m == 0:
            row[:] = powers[n // m]
        for l in range(1, n + 1):
            p, residue = divmod(l, m)
            if residue not in (0, 1):
                continue
            scale = comb(n, l) * (1 if residue == 1 else -1)
            for i, a in enumerate(powers[p]):
                for k, b in enumerate(rows[n - l]):
                    row[i + k] += scale * a * b
        while len(row) > 1 and row[-1] == 0:
            row.pop()
        assert sum(row) == factorial(n)
        assert all(a > 0 for a in row)
        rows.append(row)
    return rows


def direct(n, m):
    result = [0] * (max(0, (n - 1) // m) + 1)
    for perm in permutations(range(n)):
        signs = ''.join('U' if a < b else 'D' for a, b in zip(perm, perm[1:]))
        # The word starts with its only U, so its occurrences do not overlap.
        result[signs.count('U' + 'D' * (m - 1))] += 1
    return result


def main():
    rows = coefficients(3, 125)
    entries = [v for row in rows for v in row]
    text = ''.join(f'{i} {v}\n' for i, v in enumerate(entries))
    assert sha256(text.encode()).hexdigest() == TABLE_SHA
    if len(sys.argv) > 1:
        pairs = [tuple(map(int, line.split())) for line in Path(sys.argv[1]).read_text().splitlines()
                 if line.strip() and not line.lstrip().startswith('#')]
        assert pairs == list(enumerate(entries))
    for m in (2, 3, 4, 5):
        small = coefficients(m, 9)
        for n in range(10):
            assert small[n] == direct(n, m)
    rho = 2 * pi / (3 * sqrt(3))
    c0 = (1 + exp(pi / sqrt(3))) / (3 * rho)
    gamma = (c0 - 1) / 3
    g2 = (4 * c0 + (1 - 3 * rho) * c0 ** 2 - 3) / 9
    listed = [1.9665095122712383, 0.6335500498606750, 0.10205535828170995,
              0.010959719395280218, 0.0008827227539468261]
    for k, value in enumerate(listed):
        assert abs(c0 * gamma ** k / factorial(k) / value - 1) < 1e-13
    print(f"All {len(entries)} published terms agree, rows 0 through 125.")
    print("All 40 rows for m = 2, 3, 4, 5 and n = 0,...,9 agree with exhaustive permutation counts.")
    print(f"First five published constants agree; square-root correction exponent = {g2/(2*gamma**2):.12f} t^2.")


if __name__ == '__main__':
    main()
