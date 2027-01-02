"""Exact certificate verifier; no NumPy, SciPy, floating-point or optimization."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import gzip
import json
import sys
from math import gcd

base = Path(__file__).resolve().parent
orbits_dir = Path(sys.argv[1]) if len(sys.argv) > 1 else base
cert = Path(sys.argv[2]) if len(sys.argv) > 2 else base / 'certificates.jsonl.gz'
assert sha256(cert.read_bytes()).hexdigest() == '71073fdcbfb0b772a98908fb0dcbb82e5fd5fd4be714e757ff2d75ad2e39e21e'
D, N = 8, 64
def symp(a, b):
    return (((a & 7) & (b >> 3)).bit_count() + ((b & 7) & (a >> 3)).bit_count()) % 2

# Build all isotropic subspaces inductively from the zero space.
spaces = {frozenset([0])}
for rank in range(3):
    spaces = {frozenset(L | {a ^ v for v in L})
              for L in spaces for a in range(1, N)
              if a not in L and all(symp(a, v) == 0 for v in L)}
assert len(spaces) == 135
flats = sorted({tuple(sorted(a ^ v for v in L)) for L in spaces for a in range(N)})
assert len(flats) == 1080
for L in flats:
    shifted = {v ^ L[0] for v in L}
    assert len(L) == D and all(symp(a, b) == 0 and (a ^ b) in shifted
                               for a in shifted for b in shifted)

expected = {}
for t, n in enumerate((1, 2, 6, 17, 58, 232, 1005, 4710), 1):
    reps = [tuple(map(int, line.split())) for line in (orbits_dir / f'orbits-{t}.txt').read_text().splitlines()]
    assert len(reps) == n and len(set(reps)) == n
    assert all(len(F) == t and tuple(sorted(set(F))) == F and all(0 < f < N for f in F) for F in reps)
    expected[t] = set(reps)
seen, counts = set(), Counter()
maxden = maxsupport = 0
with gzip.open(cert, 'rt') as stream:
    for line in stream:
        F, entries = json.loads(line)
        F = tuple(F)
        t = len(F)
        assert F in expected[t] and F not in seen
        seen.add(F)
        counts[t] += 1
        assert entries and len({j for j, _, _ in entries}) == len(entries)
        target = [1] * N
        target[0] = D + 1 - t
        for f in F:
            target[f] = 0
        total = [Fraction(0) for i in range(N)]
        for j, a, b in entries:
            assert 0 <= j < len(flats) and a > 0 and b > 0 and gcd(a, b) == 1
            maxden = max(maxden, b)
            for v in flats[j]:
                total[v] += Fraction(a, b)
        maxsupport = max(maxsupport, len(entries))
        assert total == target, F
assert seen == set().union(*expected.values())
print('PASS exact rational incidence identities:', sum(counts.values()), 'orbits; counts', dict(sorted(counts.items())))
print('135 linear Lagrangians; 1080 affine Lagrangians; max support', maxsupport, 'max denominator', maxden)
