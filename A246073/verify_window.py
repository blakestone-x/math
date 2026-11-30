"""Exact dyadic-window checks. Run beside verify.py with Python 3."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations_with_replacement, permutations
from math import comb, factorial
from verify import marked_count


def fall(x, k):
    return factorial(x) // factorial(x-k) if x >= k else 0


def occupied_probability(h, n, b, j):
    return Fraction(sum((-1) ** (j-l) * comb(j, l) * fall(l*n, b)
                        for l in range(j+1)), factorial(j)*n**j*fall(h*n, b))


def cycles(perm):
    labels = set(range(len(perm)))
    while labels:
        first = labels.pop()
        cycle = [first]
        x = perm[first]
        while x != first:
            labels.remove(x)
            cycle.append(x)
            x = perm[x]
        yield cycle


@cache
def best(cap, slots, minimum=1):
    """Largest sub-cap sum with nondecreasing denominators, and a witness."""
    # Equal denominators give a strictly feasible starting point at every depth.
    den = max(minimum, slots // cap + 1)
    high = Fraction(slots, den)
    witness = (den,) * slots
    if slots == 1:
        return high, witness
    for first in range(minimum, slots // high + 1):
        term = Fraction(1, first)
        if term >= cap:
            continue
        rest, ds = best(cap-term, slots-1, first)
        if term+rest > high:
            high, witness = term+rest, (first, *ds)
    return high, witness


def main():
    checks = 0
    for h in range(1, 5):
        for n in range(1, 9//h + 1):
            N = h*n
            hist = Counter()
            for perm in permutations(range(N)):
                decomposition = list(cycles(perm))
                sizes = {i: len(c) for c in decomposition for i in c}
                cycle_id = {i: j for j, c in enumerate(decomposition) for i in c}
                touched = set()
                all_n = True
                for b in range(1, N+1):
                    if n % sizes[b-1]:
                        break
                    hist[b, 'good'] += 1
                    touched.add(cycle_id[b-1])
                    all_n &= sizes[b-1] == n
                    if all_n:
                        hist[b, len(touched)] += 1
                if all(n % len(c) == 0 for c in decomposition):
                    hist['all_good'] += 1
            for b in range(1, N+1):
                assert hist[b, 'good'] == marked_count(N, n, b)
                for j in range(1, h+1):
                    assert hist[b, j] == factorial(N) * occupied_probability(h, n, b, j)
                    checks += 1
            assert hist['all_good'] == marked_count(N, n, N)
    target = [(Fraction(1), (1,)), (Fraction(3, 2), (1, 2)),
              (Fraction(11, 6), (1, 2, 3)), (Fraction(83, 42), (1, 2, 3, 7))]
    for j, expected in enumerate(target, 1):
        assert best(Fraction(2), j) == expected
        brute = max(s for ds in combinations_with_replacement(range(1, 19), j)
                    if (s := sum(Fraction(1, d) for d in ds)) < 2)
        assert brute == expected[0]
    print(f"Exact occupied-cycle inclusion-exclusion agrees with {checks} exhaustive counts on up to nine labels.")
    print("All success counts agree with the independent divisor-cycle recurrence.")
    print("For h=2, the sharp deficient sums for j=1,...,4 are 1, 3/2, 11/6, 83/42.")


if __name__ == '__main__':
    main()
