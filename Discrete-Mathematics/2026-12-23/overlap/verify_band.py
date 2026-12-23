"""Replay balanced partitions. Python 3 standard library only.

Usage: python3 verify_band.py w.txt 96
Format: n claimed_maximum binary_word (the first bit labels integer 1).
The optional second argument sets the end of the required contiguous range.
"""
from collections import Counter
from pathlib import Path
import sys


def known_values():
    # A393584, https://oeis.org/A393584, retrieved 2026-12-23.
    values = dict(enumerate((
        1, 1, 2, 2, 3, 3, 3, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 8,
        8, 8, 9, 9, 10, 10, 10, 11, 11, 11, 12, 12, 13, 13, 13
    ), start=1))
    # Orakwue, https://oeis.org/A393584/a393584.txt
    values.update({35: 14, 37: 15, 38: 15, 43: 17, 48: 19, 53: 21, 61: 24})
    # Lo v1.7.0, https://doi.org/10.5281/zenodo.25455738
    values.update({41: 16, 46: 18, 50: 20, 51: 20, 58: 23,
                   69: 27, 71: 28, 74: 29, 79: 31, 92: 36})
    # flash631, https://github.com/Okidoki9903/unsolved-science/pull/3700
    values.update({34: 14, 42: 17, 63: 25})
    return values


def envelope(last):
    # Compare only to these sources and three explicitly specified operations.
    # U(n+1) <= U(n)+1 by appending 10, U(n-1) <= U(n)+1 by deleting
    # endpoints and flipping one bit if needed, U(kn) <= k U(n) by
    # repeating each bit k times. Close to a fixed point.
    known = known_values()
    limit = 2 * max(last, max(known))
    U = [known.get(i, i) for i in range(limit+1)]
    while True:
        old = U.copy()
        for n in range(1, limit+1):
            U[n] = min(U[n], U[n-1]+1)
            if n < limit:
                U[n] = min(U[n], U[n+1]+1)
            for k in range(2, limit//n+1):
                U[k*n] = min(U[k*n], k * U[n])
        if U == old:
            return U


def check(path, last):
    rows = {}
    for row in path.read_text().splitlines():
        nn, tt, bits = row.split()
        n, t = int(nn), int(tt)
        if n <= 0 or n in rows or len(bits) != 2*n or set(bits) != {'0', '1'}:
            raise ValueError(f"invalid row for n={n}")
        A = [i for i, b in enumerate(bits, 1) if b == '1']
        B = [i for i, b in enumerate(bits, 1) if b == '0']
        if len(A) != n or len(B) != n:
            raise ValueError(f"unbalanced row for n={n}")
        counts = Counter(a - b for a in A for b in B)
        if max(counts.values()) != t:
            raise ValueError(f"incorrect maximum at n={n}")
        if t > (38058*n + 99999)//100000 + 1:
            raise ValueError(f"outside the additive-one band at n={n}")
        rows[n] = t
    if not rows:
        raise ValueError("empty file")
    if last is None:
        last = 0
        while last + 1 in rows:
            last += 1
    missing = set(range(1, last+1)) - set(rows)
    if missing:
        raise ValueError(f"missing rows: {sorted(missing)}")
    U = envelope(max(rows))
    improvements = [(n, U[n], t) for n, t in sorted(rows.items()) if t < U[n]]
    print(f"Checked {len(rows)} rows including every n from 1 through {last}.")
    print("Strictly below the specified envelope (n, envelope, witnessed upper bound)")
    print(improvements)


if __name__ == '__main__':
    check(Path(sys.argv[1]) if len(sys.argv)>1 else Path("w.txt"),
          int(sys.argv[2]) if len(sys.argv)>2 else None)
