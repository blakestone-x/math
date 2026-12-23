"""Sun, seven cosets. Run with python3 sun_check.py. Standard library only."""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations, product
from math import gcd


@lru_cache(None)
def cyclic(moduli):
    """Can one choose disjoint residue classes? Translate the first to zero."""
    def visit(residues):
        i = len(residues)
        if i == len(moduli):
            return True
        return any(
            all((x - y) % gcd(moduli[i], moduli[j])
                for j, y in enumerate(residues))
            and visit(residues + (x,))
            for x in range(moduli[i])
        )
    return visit((0,))


def try_counterexamples():
    # In the integers, gcd 1 forces intersection by CRT.
    for k in range(2, 8):
        trials = hits = 0
        for n in combinations_with_replacement(range(2, 19), k):
            if all(1 < gcd(a, b) < k for a, b in combinations(n, 2)):
                trials += 1
                hits += cyclic(n)
        print(f"Integer case k={k}, moduli 2..18, candidates={trials}, hits={hits}")
    assert not cyclic((6, 6, 6, 6, 6, 12, 18))


def possible_rows(d):
    # One row = one nonpivot slice. The four small labels come first.
    m = d[:4] + (2*d[4], 3*d[5])
    for row in product(range(2), repeat=6):
        s = tuple(sorted(x for x, flag in zip(m, row) if flag))
        # All possible local indices divide 180.
        if not 150 <= sum(180 // x for x in s) <= 180:
            continue
        # Margolis and Schnabel, Theorem B, for every subfamily of at most four.
        if all(cyclic(t) for size in range(2, min(4, len(s)) + 1)
               for t in combinations(s, size)):
            yield row, s


def possible(d):
    rows = [row for row, _ in possible_rows(d)]

    @lru_cache(None)
    def fit(counts, remaining):
        if min(counts) < 0 or max(counts) > remaining:
            return False
        if remaining == 0:
            return True
        return any(fit(tuple(a-b for a, b in zip(counts, row)), remaining-1)
                   for row in rows)
    return fit(d, 5)


def check():
    D = {a + b for a in combinations_with_replacement(range(1, 6), 4)
         for b in product(range(1, 6), repeat=2) if possible(a + b)}
    T = {d for d in D if any(
        all(x+y <= 6 for x, y in zip(d, perm + e[4:]))
        for e in D for perm in permutations(e[:4]))}
    print("Before inversion", sorted(D))
    print("After inversion", sorted(T))
    assert T == {(1, 1, 3, 3, 3, 2), (1, 3, 3, 3, 3, 2),
                 (2, 2, 3, 3, 3, 2), (3, 3, 3, 3, 3, 2)}
    local = {s for d in T for _, s in possible_rows(d)}
    print("Allowed traces", sorted(local))
    assert local == {(1,), (2, 2), (2, 6, 6), (3, 3, 3),
                     (3, 3, 6), (3, 3, 6, 6)}


if __name__ == "__main__":
    try_counterexamples()
    check()
