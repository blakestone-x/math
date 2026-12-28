"""Finite exact diagnostics for thin-squares.md. Python 3.10+, standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt, prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def root(p, k):
    """One compatible lift of i through p^k."""
    r = next(a for a in range(p) if (a*a+1) % p == 0)
    for j in range(1, k):
        m = p**j
        r = next(x for x in range(r, p*m, m) if (x*x+1) % (m*p) == 0)
    return r


def label(x, r, m):
    a, b = x
    return (a+r*b) % m, (a-r*b) % m


def hierarchy():
    # Three pieces have successively more dependent split coordinates.
    # Uniform reference boxes make the likelihood identities exact.
    p, r, size = 5, root(5, 4), 5**4
    ref, act = Counter(), Counter()
    for j, step in enumerate((25, 125, 625)):
        for a, b in product(range(size), repeat=2):
            symbol = j, *label((2000*j+a, step*b), r, size)
            ref[symbol] += 1
            if (a+2*b+3*j) % 11 < 3 or (a-7*j) % 125 == 0:
                act[symbol] += 1

    def project(s, k):
        j, u, v = s
        return j, u % p**k, v % p**k

    def image(hist, k):
        out = Counter()
        for s, n in hist.items():
            out[project(s, k)] += n
        return out

    A = {k: image(act, k) for k in (1, 2, 4)}
    R = {k: image(ref, k) for k in (1, 2, 4)}
    n, N = sum(act.values()), sum(ref.values())
    accepted = Counter()
    ref_lifts, kept_lifts = Counter(), Counter()
    for s, count in ref.items():
        t, v = project(s, 2), project(s, 1)
        # The pointwise product is the exact chain rule before logs.
        if act[s]:
            start = F(A[1][v]*N, R[1][v]*n)
            inc1 = F(A[2][t]*R[1][v], R[2][t]*A[1][v])
            inc2 = F(act[s]*R[2][t], count*A[2][t])
            assert start*inc1*inc2 == F(act[s]*N, count*n)
            if inc2 <= 2:
                accepted[s] = act[s]
        for h in (1, 2):
            key = t, h, s[h]//25
            ref_lifts[key] += count
            kept_lifts[t[1:], h, s[h]//25] += accepted[s]
    for t in R[2]:
        for h, digit in product((1, 2), range(25)):
            assert 25*ref_lifts[t, h, digit] == R[2][t]
    # Forgetting the piece preserves the one-sided density bound.
    coarse = Counter()
    for t, count in A[2].items():
        coarse[t[1:]] += count
    ratios = [F(25*count, coarse[c]) for (c, _, _), count in kept_lifts.items()]
    assert max(ratios) <= 2
    good = sum(accepted.values())
    assert n//2 < good < n
    print("depths 1,2,4 reference symbols", [len(R[k]) for k in (1, 2, 4)],
          "sites", n, "kept", good, "max projected ratio", max(ratios))


def local_lifts():
    # Modulo p the two sides coincide. In one example the lifts coincide
    # too. Only one side per prime is requested in the rotation estimate.
    choices = {}
    for p in (5, 13):
        r = root(p, 2)
        for power in (1, 2):
            pairs = defaultdict(Counter)
            for a, b in product(range(p*p), repeat=2):
                u, v = label((a, p**power*b), r, p*p)
                pairs[u % p, v % p][u//p, v//p] += 1
            assert len(pairs) == p
            for lifts in pairs.values():
                assert len(lifts) == p**(3-power)
                for h in (0, 1):
                    counts = Counter()
                    for t, count in lifts.items():
                        counts[t[h]] += count
                    assert len(counts) == p and len(set(counts.values())) == 1
            choices[p, power] = pairs[0, 0]
    checks = 0
    for a, b, i, j in product((1, 2), (1, 2), (0, 1), (0, 1)):
        counts = Counter()
        for u, w in choices[5, a].items():
            for v, z in choices[13, b].items():
                counts[u[i], v[j]] += w*z
        assert len(counts) == 65 and len(set(counts.values())) == 1
        checks += 1
    print("mixed projections at 5,13", checks, "laws with 65 equal masses")


def projection_test():
    # One auxiliary power, two test primes, different primitive input maps.
    moduli = 25, 13, 17
    den = prod(moduli)
    blocks = (((5, 1), (1, 0), (3, 4)), ((2, 5), (0, 2), (1, 0)))
    images = [set(), set()]
    for alpha in product(*(range(m) for m in moduli)):
        for h, rows in enumerate(blocks):
            xi = tuple(sum(a*(den//m)*r[i] for a, m, r in zip(alpha, moduli, rows))
                       % den for i in (0, 1))
            images[h].add(xi)
    assert all(len(S) == den for S in images)
    print("distinct frequency projections", *(len(S) for S in images))


def rotations():
    k, small = 2, (5, 13)
    Q = prod(p**k for p in small)
    pin = 11, 18
    groups = defaultdict(list)
    limit = 2*49**2
    split = [p for p in range(17, limit+1, 4)
             if all(p % j for j in range(2, isqrt(p)+1))]
    roots = {p: root(p, 2*k) for p in small}
    for a, b in product(range(50), repeat=2):
        x, y = a-pin[0], b-pin[1]
        norm = x*x+y*y
        if not norm or any(0 in label((x, y), roots[p], p**k) for p in small):
            continue
        # At fixed norm the first-side order determines the other.
        record = []
        for p in split:
            if norm % p:
                continue
            j = 0
            val = (x+y*root(p, 3)) % (p**3)
            assert val and p**3 > norm
            while val % p == 0:
                j += 1
                val //= p
            record.append((p, j))
        groups[norm, tuple(record)].append((x, y))

    tally = Counter()
    for (norm, _), vectors in groups.items():
        for (x, y), (z, w) in combinations(vectors, 2):
            a, b = x*z+y*w, x*w-y*z
            g = gcd(norm, a, b)
            a, b, q = a//g, b//g, norm//g
            assert q*q == a*a+b*b and Q % q == 0
            tally[q] += 1
            for p in small:
                r = roots[p]
                power = gcd(q, p**k)
                inv = pow(q//power, -1, p**k)
                for t in (r, -r):
                    num = a+b*t
                    # Exactly one side at a change uses extra input digits.
                    if num % p:
                        u = (x+t*y) % (p**k*power)
                        assert u % power == 0
                        ans = num*(u//power)*inv
                    else:
                        assert num % power == 0
                        ans = (num//power)*((x+t*y) % p**k)*inv
                    assert (ans-z-t*w) % p**k == 0
    assert all(tally[q] for q in (1, 5, 13, 65))
    print("grouped pairs by rotation denominator", dict(sorted(tally.items())))


if __name__ == "__main__":
    hierarchy()
    local_lifts()
    projection_test()
    rotations()
