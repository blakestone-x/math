"""Exact table and cycle checks for OEIS A246073. Optionally pass b246073.txt."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import permutations
from math import comb, factorial, prod
from pathlib import Path
import sys

TABLE_SHA = "0d29d52b761d4b7d1156875b4d2db22fc72d927b9258b310b4e5c22b0abbf7f3"


def marked_count(size, exponent, marked):
    """Separate the labels in cycles of good lengths from the complementary labels."""
    lengths = [d for d in range(1, size + 1) if exponent % d == 0]
    good, signed, bad = [1], [1], [1]
    facts = [factorial(i) for i in range(size + 1)]
    for m in range(1, size + 1):
        # good and signed have EGFs exp(+/- sum z^d/d). Bad has EGF signed/(1-z).
        choices = [(m - d, facts[m - 1] // facts[m - d]) for d in lengths if d <= m]
        good.append(sum(w * good[i] for i, w in choices))
        signed.append(-sum(w * signed[i] for i, w in choices))
        bad.append(m * bad[-1] + signed[-1])
    return sum(comb(size - marked, g - marked) * good[g] * bad[size - g]
               for g in range(marked, size + 1))


def fixed_prefix(perm, exponent):
    for i in range(len(perm)):
        j = i
        for _ in range(exponent):
            j = perm[j]
        if i != j:
            return i
    return len(perm)


def unit_fractions(total, slots, minimum=1):
    if slots == 0:
        if total == 0:
            yield ()
        return
    if total <= 0:
        return
    for d in range(max(minimum, (total.denominator + total.numerator - 1) // total.numerator),
                   int(slots / total) + 1):
        for rest in unit_fractions(total - Fraction(1, d), slots - 1, d):
            yield (d, *rest)


def weight(ds):
    return Fraction(prod(ds), prod(factorial(c) for c in Counter(ds).values()))


def main():
    table = [marked_count(2 * n, n, n) for n in range(234)]
    canonical = "".join(f"{i} {v}\n" for i, v in enumerate(table))
    assert sha256(canonical.encode()).hexdigest() == TABLE_SHA
    if len(sys.argv) > 1:
        rows = [tuple(map(int, line.split())) for line in Path(sys.argv[1]).read_text().splitlines()
                if line.strip() and not line.startswith("#")]
        assert rows == list(enumerate(table))
    checks = 0
    for size in range(1, 9):
        for exponent in range(1, 7):
            hist = Counter(fixed_prefix(p, exponent) for p in permutations(range(size)))
            for b in range(size + 1):
                assert marked_count(size, exponent, b) == sum(v for i, v in hist.items() if i >= b)
                checks += 1
    families = {j: {ds: weight(ds) for ds in unit_fractions(Fraction(2), j)}
                for j in range(2, 5)}
    assert families == {2: {(1, 1): Fraction(1, 2)}, 3: {(1, 2, 2): 2},
                        4: {(2, 2, 2, 2): Fraction(2, 3), (1, 3, 3, 3): Fraction(9, 2),
                            (1, 2, 4, 4): 16, (1, 2, 3, 6): 36}}
    print("234 published counts agree, indices 0 through 233.")
    print(f"{checks} marked-count checks agree with exhaustive permutations on up to 8 labels.")
    print("All 6 unit-fraction types and weights through four cycles agree.")


if __name__ == "__main__":
    main()
