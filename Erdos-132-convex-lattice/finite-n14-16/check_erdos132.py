"""Exact small-case checks for the accompanying Erdős–Pach #132 proof.

Requires Python 3.8+; no packages or floating-point arithmetic.
Classification inputs: Appendix proof cites Amit–Claude v3, Thms 1, 16, 22.
This script checks the new consequences, not the classification itself.
"""
from collections import Counter
from itertools import combinations
from math import comb


def norm(a, b):
    return a*a + a*b + b*b


H = {(a,b) for a in range(-2,3) for b in range(-2,3) if norm(a,b) in (0,1,3)}
E1 = H | {(-2,0), (-2,2), (0,-2)}
E2 = H | {(-2,0), (0,2), (2,-2)}
F = (H - {(-1,-1), (-2,1)}) | {(2,0), (0,2), (-2,2), (2,1)}
D = (1,3,4,7,9,12,13)


def spectrum(points):
    return Counter(norm(a-c, b-d) for (a,b),(c,d) in combinations(points, 2))


def subsets(points, n):
    return combinations(sorted(points), n)


def rare(spec, n):
    return sum(1 <= m <= n for m in spec.values())


def cyclic_profile(m, omitted=(), center=False):
    keep = sorted(set(range(m)) - set(omitted))
    profile = Counter(min(j-i, m-(j-i)) for i,j in combinations(keep, 2))
    if center:
        # Only use m=13: the radius coincides with no chord (6 ∤ 13).
        assert m == 13
        profile[0] = len(keep)
    return profile


S = {14: [cyclic_profile(14),cyclic_profile(15,(0,)),cyclic_profile(13,center=True)],
     15: [cyclic_profile(15)], 16: []}
for n, bases in [(14,(E1,E2,F)),(15,(E1,E2,F)),(16,(E1,E2))]:
    cases = [spectrum(p) for base in bases for p in subsets(base,n)]
    assert all(tuple(sorted(x)) == D and sum(x.values()) == comb(n,2) for x in cases)
    S[n].extend(cases)
    print(f"n={n}: {len(cases)} lattice subsets counted with repetitions; "
          f"minimum rare count across {len(S[n])} checks = {min(rare(s,n) for s in S[n])}")
    assert min(rare(s,n) for s in S[n]) >= 3
    for base in bases:
        print(f"  {('E1' if base == E1 else 'E2' if base == E2 else 'F')}: "
              f"{tuple(spectrum(base)[d] for d in D)}")


# For these n, pair counting already forces at least two rare distances if m >= 9.
for n in (14,15,16):
    assert 8*(n+1) > comb(n,2)
# For n=14, it forces at least three rare distances if m >= 8.
assert 6*15 + 2 > comb(14,2)
# For n=15, it forces at least two if m >= 8.
assert 7*16 > comb(15,2)
# If n=16, m=8 and there is only one rare distance, its profile is uniquely determined.
assert 7*17 + 1 == comb(16,2)
assert all(max(s.values()) > 17 for s in S[15][1:])
assert max(S[15][0].values()) == 15
print("Checks passed; only the regular 15-gon fits either endpoint deletion at n=16.")
witness = next(p for p in subsets(E1,14) if rare(spectrum(p),14) == 3)
print("Sharpness at n=14:", witness, tuple(spectrum(witness)[d] for d in D))
