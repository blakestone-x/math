"""Exact finite diagnostics for the weighted splitting argument. Python 3.10+."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import isqrt, lcm

stats = Counter()


def prime(n):
    return n >= 2 and all(n % j for j in range(2, isqrt(n) + 1))


def exponent(d, p):
    count = 0
    while d % p == 0:
        d //= p
        count += 1
    return count


def qualifies(k, s, p):
    # k/s >= p^(-9/8)/16, exactly.
    return (16*k)**8 * p**9 >= s**8


def check_weights(k, s, p):
    assert 0 < k < s and qualifies(k, s, p)
    t = Fraction(k, s)
    w = Fraction((p-2)**2, p*p) if p >= 2**56 else Fraction(1)
    # The fourth and eighth powers below eliminate p^(1/4), p^(1/8).
    assert p*t**4 >= (1-(1-t)*w)**4                 # Z >= 1
    assert ((1-t)*w)**8 <= (16*t)**8 * p**9        # q_-/p <= 16 p^(-1/8) q_+
    stats["local weight inequalities"] += 1


def check_tree(family, H, L, start, descending):
    assert all(H < 2*d <= 2*H for d in family) and L**10 >= H**3
    primes = sorted((p for p in range(2, 2*L+1) if prime(p)), reverse=descending)
    cols = {d: {i for i in range(start, start+L*H) if i % d == 0} for d in family}

    def visit(D, V, A, low):
        assert A <= H and all(d % A == 0 for d in D)
        # Rebuild the surviving multiples from the original columns.
        for d in D:
            assert V & cols[d] == {x for x in cols[d] if all((x//d) % p for p in low)}
        common = 1
        for p in primes:
            h = min(exponent(d, p) for d in D)
            common *= p**h
            power = p**(h+1)
            upper = {d for d in D if d % power == 0}
            if qualifies(len(upper), len(D), p):
                assert p not in low and A*p <= H
                check_weights(len(upper), len(D), p)
                highcols = {x for x in V if x % power == 0}
                if A % p == 0:
                    stats["repeated high choices"] += 1
                visit(upper, highcols, A*p, low)
                visit(D-upper, V-highcols, A, low | {p})
                return

        stats["terminal families"] += 1
        assert common % A == 0
        survivors = {d for d in D if all((d//common) % p for p in primes)}
        stats["terminal deletions"] += len(D) - len(survivors)
        assert len(survivors)*2 >= len(D)
        for d in survivors:
            q = d//common
            factors = 0
            for k in range(2, q+1):
                while q % k == 0:
                    assert k > 2*L and prime(k)
                    factors += 1
                    q //= k
            assert q == 1 and factors <= 3
        for d, e in combinations(survivors, 2):
            assert lcm(d, e) >= L*H
            stats["pairs of surviving moduli"] += 1

    visit(set(family), set.union(*cols.values()), 1, set())
    stats["trees"] += 1


def main():
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    for H in range(1, 17):
        all_d = list(range(H//2+1, H+1))
        for size in range(1, len(all_d)+1):
            for D in combinations(all_d, size):
                for L in (3, 5, 9):
                    for order in (True, False):
                        check_tree(D, H, L, -10**16 + 19 if order else -17, order)
    # A terminal node with one infrequent valuation above the minimum.
    D = [302] + [p for p in range(301, 601) if prime(p)]
    for order in (True, False):
        check_tree(D, 600, 9, 10001, order)
    # Test the weight algebra just at the split threshold and just outside it.
    # The inequalities are numerical for all p >= 2, so primality is immaterial.
    for p in (2, 3, 101, 2**56-1, 2**56, 2**56+1, 10**100+37):
        s = p**2 * 100
        lo, hi = 0, s
        while hi-lo > 1:
            mid = (lo+hi)//2
            if qualifies(mid, s, p):
                hi = mid
            else:
                lo = mid
        assert not qualifies(lo, s, p)
        for k in (hi, s//2, s-1):
            check_weights(k, s, p)
    assert stats["terminal deletions"] and stats["repeated high choices"]
    for name in sorted(stats):
        print(name, stats[name])
    print("All finite checks passed.")


if __name__ == "__main__":
    main()
