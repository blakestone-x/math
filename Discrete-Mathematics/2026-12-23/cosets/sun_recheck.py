"""Independent check for the seven-coset obstruction. Python 3.9 or later."""

from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import gcd, lcm


def residue_masks(m, period):
    """Each possible residue class as a bit set on one common period."""
    return [sum(1 << x for x in range(r, period, m)) for r in range(m)]


@lru_cache(None)
def cyclic(moduli):
    period = lcm(*moduli)
    choices = [residue_masks(m, period) for m in moduli]
    for masks in product(*choices):
        occupied = 0
        for c in masks:
            if occupied & c:
                break
            occupied |= c
        else:
            return True
    return False


@lru_cache(None)
def tests(moduli):
    period = lcm(*moduli)
    length = sum(period // m for m in moduli)
    if period < length or 5 * period > 6 * length:
        return False, False, False
    families = [s for k in range(2, 5) for s in combinations(moduli, k)]
    exact = all(map(cyclic, families))
    weak = all(max(gcd(x, y) for x, y in combinations(s, 2)) >= len(s) for s in families)
    pairs = all(gcd(x, y) > 1 for x, y in combinations(moduli, 2))
    return exact, weak, pairs


def encode(v):
    # Five binary rows can be added with no carry in base six.
    return sum(x * 6**i for i, x in enumerate(v))


def survivors():
    columns = range(6)
    codes = {
        s: sum(6**i for i in s)
        for k in range(1, 7)
        for s in combinations(columns, k)
    }
    results = [{}, {}, {}]
    for d in product(range(1, 6), repeat=6):
        mods = tuple(x * y for x, y in zip(d, (1, 1, 1, 1, 2, 3)))
        rows = [{}, {}, {}]
        for s, code in codes.items():
            m = tuple(sorted(mods[i] for i in s))
            for choices, passes in zip(rows, tests(m)):
                if passes:
                    choices[code] = m
        target = encode(d)
        for before, choices in zip(results, rows):
            if any(sum(five) == target for five in combinations_with_replacement(choices, 5)):
                before[d] = set(choices.values())

    for name, before in zip(("Theorem B", "GCD through four", "Pairs"), results):
        after = {d for d in before if any(all(x + y <= 6 for x, y in zip(d, e)) for e in before)}
        print(name)
        for stage, vectors in (("Before", before), ("After", after)):
            patterns = {tuple(sorted(d[:4])) + d[4:] for d in vectors}
            print(stage, len(vectors), "labelled,", len(patterns), "sorted")
            if name == "Theorem B":
                print(sorted(patterns))
        if name == "Theorem B":
            print("Trace indices", sorted(set.union(*(before[d] for d in after))))


def integer_check(moduli):
    # Build all disjoint unions one modulus at a time.
    period = lcm(*moduli)
    states = {0}
    for m in moduli:
        choices = residue_masks(m, period)
        states = {s | b for s in states for b in choices if (s & b) == 0}
        if not states:
            return False
    return True


if __name__ == "__main__":
    survivors()
    print("k, candidate tuples, hits")
    for k in range(2, 8):
        candidates = [
            n for n in combinations_with_replacement(range(2, 19), k)
            if all(2 <= gcd(x, y) < k for x, y in combinations(n, 2))
        ]
        print(k, len(candidates), sum(map(integer_check, candidates)))
