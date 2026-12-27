"""Exact finite checks of the combinatorial and CRT steps in sparse-middle.md.

Run with Python 3 and assertions enabled. Toy primes test the incidence
identities only. The script does not certify asymptotic sieve estimates.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import prod

if not __debug__:
    raise SystemExit("Enable assertions.")


def valuation(n, p, cap):
    v = 0
    while v < cap and not n % p:
        n //= p
        v += 1
    return v


def record_truncation():
    # Abstract records with maxima taken jointly over two shifts and two sides.
    primes = (2, 3, 5)
    caps = (2, 1, 1)
    period = prod(p**k for p, k in zip(primes, caps))
    indices = list(product(*(range(k+1) for k in caps)))
    moduli = {idx: prod(p**k for p, k in zip(primes, idx)) for idx in indices}
    assert len(set(moduli.values())) == len(indices)
    shifts = ((0, 0), (7, 3))
    names = Counter()
    seen = Counter()
    total = nontrivial = 0
    for x, y in product(range(period), repeat=2):
        # Allow the two sides to have correlated residues, especially at 2.
        rec = [[valuation((x-r)+s*(y-t), p, cap)
                for r, t in shifts for s in (-1, 1)]
               for p, cap in zip(primes, caps)]
        top = tuple(max(row) for row in rec)
        names[top] += 1
        def event(idx):
            a = [min(v, j) for j, row in zip(idx, rec) for v in row]
            return int((sum(a)+a[3]*a[-2]+a[0]*a[8]) % 5 in (1, 3))
        terms = {}
        for idx in indices:
            value = 0
            for flip in product(*[(0, 1) if j else (0,) for j in idx]):
                value += (-1)**sum(flip)*event(tuple(j-f for j, f in zip(idx, flip)))
            terms[idx] = value
            reaches = all(v >= j for v, j in zip(top, idx))
            seen[idx] += int(reaches)
            assert abs(value) <= reaches*2**sum(j > 0 for j in idx)
        assert sum(terms.values()) == event(caps)
        for cut in (1, 2, 4, 6, 8, 11, 20, 60):
            partial = sum(terms[i] for i in indices if moduli[i] <= cut)
            envelope = sum(prod(1+2*j for j in i) for i in indices
                           if cut < moduli[i] <= cut*max(primes)
                           and all(a >= b for a, b in zip(top, i)))
            assert abs(partial-event(caps)) <= 2*envelope
            total += 1
            nontrivial += int(partial != event(caps))
    for idx in indices:
        bound = prod(min(Q(1), Q(2*len(shifts), p**j)) for p, j in zip(primes, idx))
        assert Q(seen[idx], period**2) <= bound
    print("low states", len(names), "cut checks", total, "nonzero errors", nontrivial)


def support_order():
    # For repeated primes the conditional exposure bound works with ANY
    # order of the copies. Choose the order giving the weighted gain (8).
    primes = (5, 13, 17)
    supports = [s for k in range(1, 4) for s in combinations(primes, k)]
    n = no_singletons = assignments = 0
    for ss in product(supports, repeat=4):
        n += 1
        cnt = Counter(p for s in ss for p in s)
        if 1 in cnt.values():
            continue
        no_singletons += 1
        best = 0
        for order in permutations(range(len(ss))):
            encountered = set()
            gain = 1
            for i in order:
                if max(ss[i]) in encountered:
                    gain *= max(ss[i])
                encountered.update(ss[i])
            best = max(best, gain)
        assert best**2 >= prod(max(s) for s in ss)
        for p, number in cnt.items():
            for use in product((False, True), repeat=number):
                # Let each occurrence beyond the first pay either a new
                # match to an earlier residue or one factor 1/p, after
                # extracting exactly one factor 1/p for the prime itself.
                matches = max(0, sum(use)-1)
                extra_factors = number-sum(use)+int(any(use))-1
                assert matches+extra_factors == number-1
                assert extra_factors >= sum(not b or not any(use[:i])
                                            for i, b in enumerate(use) if i)
                assignments += 1
    print("support tuples", n, "no singleton", no_singletons, "local expansions", assignments)


def centered_moment():
    primes = (2, 3, 5)
    period = prod(primes)
    # Repeated and dependent residues in the sparse shift distribution.
    ys = (0, 2, 5, 6, 10)
    # A product auxiliary event at a prime outside the middle support.
    def weight(x, y):
        return int((x-y) % 7 in (1, 2, 4))
    def g(x, y, p):
        return int((x-y) % p == 0)-Q(1, p)
    supports = ((2, 3), (3, 5), (2, 5))
    # Sum the support expansion directly, then integrate one prime at a time.
    count = 0
    direct = Q()
    independent = Q()
    for ss in product(supports, repeat=3):
        for shift in product(ys, repeat=3):
            a = sum(prod(weight(x, y) for y in shift) for x in range(7))
            b = sum(prod(g(x, y, p) for s, y in zip(ss, shift) for p in s)
                    for x in range(period))
            direct += Q(a*b, 7*period)
            c = prod(sum(prod(g(x, y, p) for s, y in zip(ss, shift) if p in s)
                         for x in range(p)) for p in primes)
            assert b == c
            if any(sum(p in s for s in ss) == 1 for p in primes):
                assert b == 0
            independent += Q(a*c, 7*period)
            count += 1
    average = Q()
    for x in range(period*7):
        total = sum(weight(x, y)*prod(g(x, y, p) for p in s) for y in ys for s in supports)
        average += Q(total**3, period*7)
    assert average == independent == direct
    print("CRT translated terms", count, "mixed moment", direct)


if __name__ == "__main__":
    record_truncation()
    support_order()
    centered_moment()
    print("PASS")
