"""Exact Fibonacci and greedy-row checks. Use --rebuild to rerun all insertion searches."""
import argparse
from hashlib import sha256
from itertools import combinations, permutations
from math import comb
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
PUBLISHED_14 = (11, 6, 1, 14, 9, 4, 12, 7, 2, 10, 5, 13, 8, 3)
PROFILE_SHA = "6a797e446d4b3f51b9a8f98a3a0aaaacd4a1063c8792392997207fa5617c868b"


def fibonacci(m):
    a, b = 0, 1
    for _ in range(m):
        a, b = b, a + b
    return a


def golden(n):
    # For q>n, every nonzero grid residue moves by less than 1/q in the same direction.
    p, q = 1, 2
    while q <= n:
        p, q = q, p + q
    return tuple(sorted(range(1, n + 1), key=lambda i: (-p*i) % q))


def rotations(word):
    return (word[i:] + word[:i] for i in range(len(word)))


def breadth(word, circular):
    n = len(word)
    return min(abs(word[i]-word[j]) + (min(j-i, n-j+i) if circular else j-i)
               for i in range(n) for j in range(i+1, n))


def pattern_profile(word):
    def shape(seq):
        return tuple(sorted(range(len(seq)), key=seq.__getitem__))
    return tuple(len({shape(sub) for sub in combinations(word, k)})
                 for k in range(1, len(word)+1))


def source_numbers(path):
    return [int(l.split()[1]) for l in path.read_text().splitlines()
            if l.strip() and not l.lstrip().startswith('#')]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rebuild', action='store_true')
    parser.add_argument('--published-words', type=Path)
    parser.add_argument('--published-profiles', type=Path)
    args = parser.parse_args()
    raw = (ROOT/'greedy-rows.txt').read_bytes()
    rows, profiles = [], []
    for n, line in enumerate(raw.decode().splitlines(), 1):
        word, counts = [list(map(int, part.split())) for part in line.split('|')]
        assert word[0] == n and sorted(word[1:]) == list(range(1, n+1))
        assert len(counts) == n
        rows.append(tuple(word[1:]))
        profiles.append(tuple(counts))
    if args.rebuild:
        with tempfile.TemporaryDirectory() as tmp:
            exe = Path(tmp)/'greedy'
            subprocess.run([os.environ.get('CXX', 'c++'), '-O3', '-std=c++17',
                            str(ROOT/'greedy.cpp'), '-o', str(exe)], check=True)
            assert subprocess.check_output([str(exe), str(len(rows))]) == raw
    for n in range(1, 11):
        assert pattern_profile(rows[n-1]) == profiles[n-1]
    entries = [a for p in profiles[:13] for a in p]
    canonical = ''.join(f'{i} {v}\n' for i, v in enumerate(entries, 1))
    assert sha256(canonical.encode()).hexdigest() == PROFILE_SHA
    if args.published_profiles:
        assert entries == source_numbers(args.published_profiles)
    if args.published_words:
        data = source_numbers(args.published_words)
        assert len(data) == 105
        for n in range(1, 15):
            published = tuple(data[n*(n-1)//2:n*(n+1)//2])
            assert pattern_profile(published) == profiles[n-1]
            assert (published in rotations(golden(n))) == (n<=13)
        assert published == PUBLISHED_14
    for n in range(7, len(rows)+1):
        assert profiles[n-1][n-3] == comb(n, 2)
        assert breadth(rows[n-1], False) >= 4
    assert sum(pattern_profile(PUBLISHED_14)) == 8076
    assert max(sum(pattern_profile(r)) for r in rotations(golden(14))) == 7990
    assert PUBLISHED_14 not in rotations(golden(14))
    assert PUBLISHED_14 not in rotations(golden(14)[::-1])
    for m in range(4, 17):
        q = fibonacci(m)
        expected = fibonacci(m//2) + fibonacci((m+1)//2)
        order = golden(q)
        assert breadth(order, True) == expected
        if q <= 89:
            assert all(breadth(r, False) == expected for r in rotations(order))
    for n in range(8, 101):
        assert breadth(golden(n), True) >= 4
    tests = 0
    for n in range(3, 9):
        for tail in permutations(range(2, n+1)):
            w = (1,) + tail
            old = breadth(w, True)
            for k in (1, 2):
                if old < k+2 or n <= k*(k+1):
                    continue
                good = sum(breadth(w[:i]+(n+1,)+w[i:], True)>=k+2 for i in range(n))
                assert good >= n-k*(k+1)
                tests += 1
    print(f"The literal insertion search has {len(rows)} rows; its first 91 profile entries match the published table.")
    print(f"All two-deletion counts at lengths 7 through {len(rows)} attain the binomial bound.")
    print("Length 14: printed greedy score 8076; best golden-rotation score 7990.")
    print("Fibonacci breadth agrees through length 987; all cuts tested through Fibonacci length 89.")
    print(f"The insertion count bound holds in {tests} qualifying small-circle tests.")


if __name__ == '__main__':
    main()
