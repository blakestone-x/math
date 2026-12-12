"""Exact finite calculation for the two lower-density bounds. Python >= 3.9."""
from collections import Counter
from fractions import Fraction
from math import comb

K, J = 11, 16
M = 3 ** K
PERIOD = 2 * M // 3


def split(x):
    """Return the order and the unit modulo 3 of a positive integer."""
    h = 0
    while x % 3 == 0:
        x //= 3
        h += 1
    return h, (1 if x % 3 == 1 else -1)


def coefficients(n, reverse, cutoff=K):
    """Orders and signed units of the first J+1 endpoint ratios."""
    d, e = divmod(n, 2)
    ratios = [(0, 1)]
    h, u = 0, 1
    for j in range(1, J + 1):
        if reverse:
            top = (d-j+1, d-j+1, 2, 2*d+2*j-1+2*e)
            bottom = (d+j+e, 2*j+e, 2*j+e-1)
        else:
            top = (n-j+1, n-2*j+2, n-2*j+1)
            bottom = (j, j, 2, 2*n-2*j+1)
        for sign, factors in ((1, top), (-1, bottom)):
            for x in factors:
                v, w = split(x)
                if v >= cutoff:
                    return None
                h += sign * v
                u *= w  # each nonzero residue is its own inverse
        ratios.append((h, u))
    return ratios


def passes(ratios):
    if ratios is None:
        return False
    # For valuation v above this maximum the constant is uniquely minimal.
    cap = max((-h) // i for i, (h, _) in enumerate(ratios) if i)
    for v in range(1, cap + 1):
        values = [h + i*v for i, (h, _) in enumerate(ratios)]
        m = min(values)
        for a in (-1, 1):
            residue = sum(u * a**i for i, (_, u) in enumerate(ratios)
                          if values[i] == m)
            if residue % 3 == 0:
                return False
    return True


def good(n):
    return all(passes(coefficients(n, end)) for end in (False, True))


def cross_check():
    for n in range(2*J, 161):
        coeffs = [comb(n, i)**2 * comb(2*n - 2*i, n)
                  for i in range(n//2 + 1)]
        for reverse in (False, True):
            seq = coeffs[::-1] if reverse else coeffs
            h0, u0 = split(seq[0])
            exact = [(h-h0, u*u0) for h, u in map(split, seq[:J+1])]
            assert coefficients(n, reverse) == exact
    print("Direct coefficient checks at both ends for 32 <= n <= 160 passed.")


def main():
    cross_check()
    counts = Counter()
    # Each even residue prime to 3 modulo 2M occurs exactly once.
    # Use a positive representative beyond both endpoint windows.
    for r in range(2, 2*M, 2):
        if r % 3:
            R = r + 2*M
            counts[good(R+2), good(R+3)] += 1
    assert sum(counts.values()) == PERIOD
    assert counts == {(True, True): 55289, (True, False): 18175,
                      (False, True): 757, (False, False): 43877}
    print("Period:", PERIOD)
    for flags in ((True, True), (True, False), (False, True), (False, False)):
        print("Pass +2, +3:", flags, counts[flags])
    # For j=17+2k,18+2k take L_j <= 3+k.
    q = Fraction(1, 3)
    series = 35/(1-q) + 4*q/(1-q)**2
    loss = 3*(1+q**3)*series*q**14
    print("Joint tail loss at most", loss)
    assert loss < Fraction(4, 100000)
    both = counts[True, True]
    for label, total, threshold in (
            ("+2", both+counts[True, False], 622),
            ("+3", both+counts[False, True], 474),
            ("both", both, 468)):
        bound = Fraction(total, PERIOD) - loss
        assert bound > Fraction(threshold, 1000)
        print(label, "lower bound", bound, ">", Fraction(threshold, 1000))
    # Even R prime to 3 account for 1/3 of the positive integers.
    all_n = (Fraction(2*both + counts[True, False]+counts[False, True],
                      PERIOD) - 2*loss)/3
    assert all_n > Fraction(365, 1000)
    print("All indices, no rational root:", all_n, ">", Fraction(365, 1000))


if __name__ == "__main__":
    main()
