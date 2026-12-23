"""Test the parity bounds by enumerating symmetric layers directly."""
from itertools import combinations
from math import gcd


def symmetric(m, c, k=None):
    orbits = [{x, (c-x) % m} for x in range(m) if x <= (c-x) % m]
    single = [u for u in orbits if len(u) == 1]
    double = [u for u in orbits if len(u) == 2]
    for i in range(len(single)+1):
        for fixed in combinations(single, i):
            for j in range(len(double)+1):
                if (k is not None and i+2*j != k) or not i+2*j:
                    continue
                for chosen in combinations(double, j):
                    yield set().union(*fixed, *chosen)


def diffs(m, A):
    return {(i-j) % m for i in A for j in A}


def audit(m, full):
    factors = [r for r in range(2, m+1) if m % r == 0]
    primes = [q for q in factors if not any(q % i == 0 for i in range(2, q))]
    scanned = direct = covers = confined = 0
    for a in range(1, m+1):
        if not full and (m % a or (a+m//a)**2 > 5*m):
            continue
        Bs = [(B, diffs(m, B)) for B in symmetric(m, -1, None if full else m//a)]
        for A in symmetric(m, 0, a):
            U = diffs(m, A)
            for B, V in Bs:
                scanned += 1
                b = len(B)
                if a*b < m or len(U | V) < m:
                    continue
                if a*b == m and len(U & V) > 1:
                    continue
                if len({(i+j) % m for i in A for j in B}) < m:
                    continue
                covers += 1
                fixed = min(gcd(m, *U), gcd(m, *V))  # also test the weaker either-side condition below
                assert fixed == 1
                one = max(gcd(m, *U), gcd(m, *V)) > 1
                if one:
                    confined += 1
                    assert 18*m <= (2*(a+b)+1)**2
                if a*b == m:
                    direct += 1
                    if len(primes) <= 2:
                        assert one
                    assert not (any(gcd(m, u) == 1 for u in U) and
                                any(gcd(m, v) == 1 for v in V))
                for x, y, Z in [(a, b, V), (b, a, U)]:
                    for r in factors:
                        e = sum(z % r != 0 for z in Z)
                        assert 2*m <= x*x+2*x+4*e
                        assert 18*m+12*(x*y-m)+(x-2*y-1)**2 <= (2*(x+y)+1)**2+12*e
    print('all' if full else 'direct screen', m, 'pairs', scanned,
          'covers', covers, 'direct', direct, 'confined', confined, flush=True)


for m in range(2, 16):
    audit(m, True)
for m in range(16, 41):
    audit(m, False)
