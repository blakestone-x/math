"""Finite consistency checks for Sections 2--5. No asymptotic claim is inferred."""
from collections import Counter
from itertools import combinations, product
from math import lcm


def verify(test):
    if not test:
        raise AssertionError("finite check failed")


def valuation(d, p):
    h = 0
    while d % p == 0:
        d //= p
        h += 1
    return h


def subsets(values):
    for k in range(1, len(values)+1):
        yield from combinations(values, k)


def check_tree(family, H, L, start, counts):
    primes = [p for p in range(2, 2*L+1) if all(p % q for q in range(2, p))]
    full = {d: set(range(-(-start//d)*d, start+H*L, d)) for d in family}
    initial = set().union(*full.values())
    for A in full.values():
        verify(len(A) >= L)

    def visit(D, V, low):
        # Small instances use normal stops. No comparison involving a
        # fractional power or floating-point rounding is needed.
        verify(len(family) < len(D)*L**6)
        for p in primes:
            h = min(valuation(d, p) for d in D)
            power = p**(h+1)
            high = {d for d in D if d % power == 0}
            if (100*len(high))**4 * p**5 >= len(D)**4:
                counts['splits'] += 1
                verify(high and high < D and p not in low)
                vals = {x for x in V if x % power == 0}
                visit(high, vals, low)
                visit(D-high, V-vals, low | {p})
                return

        counts['leaves'] += 1
        verify(all(len({valuation(d, p) for d in D}) == 1 for p in primes))
        for d, e in combinations(D, 2):
            verify(lcm(d, e) >= H*L)

        good = {}
        for d in D:
            good[d] = {x for x in sorted(full[d])[:L] if all((x//d) % p for p in low)}
            verify(good[d] <= V)
        # Count the paths directly, and then by the encoded triples.
        triples = set()
        direct = 0
        for d, e in product(D, repeat=2):
            for u in good[d] & good[e]:
                for x in good[e]:
                    w = 2*x-u
                    if w in good[e] and w != u:
                        direct += 1
                        triples.add((d, x, w))
        verify(len(triples) == direct)
        counts['paths'] += direct
        admissible = energy = 0
        for d in D:
            m = Counter(x % d for x in V)
            admissible += sum(t*m[(2*c) % d] for c, t in m.items())
            energy += sum(t*t for t in m.values())
        verify(direct <= admissible and admissible**2 <= 2*energy**2)
        verify(energy <= len(D)*len(V) + len(V)*(len(V)-1))

    visit(set(family), initial, set())
    counts['trees'] += 1


def check_matching(divisors, start, K):
    right = range(start, start+K*max(divisors))
    options = {d: {x for x in right if x % d == 0} for d in divisors}
    match = {}

    def augment(d, seen):
        for x in options[d]:
            if x not in seen:
                seen.add(x)
                if x not in match or augment(match[x], seen):
                    match[x] = d
                    return True
        return False

    for d in divisors:
        augment(d, set())
    n = len(divisors)
    minimum = min([n] + [n-len(S)+len(set().union(*(options[d] for d in S)))
                          for S in subsets(divisors)])
    verify(len(match) == minimum)


def main():
    counts = Counter()
    starts = (-10**35+7, -13, -1, 0, 1, 9, 10**35-3)
    for H in range(1, 11):
        for D in subsets(tuple(range(H//2+1, H+1))):
            for L, start in product((2, 3, 5, 8, 11), starts):
                check_tree(D, H, L, start, counts)

    # Large divisors are handled without building the whole ambient interval.
    scale = 10**120 + 1234567
    H = scale*60
    D = (H,) + tuple(scale*i for i in (31, 35, 39, 42, 47, 48, 52, 57))
    for L in (2, 5, 7, 13, 19):
        for start in (-H*L//3, 10**250+7, -10**250):
            check_tree(D, H, L, start, counts)
    matches = 0
    for D in subsets(tuple(range(1, 8))):
        for K, start in product((1, 2, 3), starts):
            check_matching(D, start, K)
            matches += 1

    for key in ('trees', 'splits', 'leaves', 'paths'):
        print(key, counts[key])
    print('matching comparisons', matches)
    print('All finite checks passed.')


if __name__ == '__main__':
    main()
