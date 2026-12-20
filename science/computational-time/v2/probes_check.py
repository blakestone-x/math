"""Exact finite checks of the spectrum-wise destructive-probe bound in probes.md.

Each spectrum is represented by integer numerators over three. Every probability
averaged over permutations has common denominator 3**k * factorial(r).
Occupancies are sorted because a basis permutation does not affect their average.
"""

from itertools import combinations, combinations_with_replacement, permutations
from math import comb, factorial, prod


def partitions(total, length, minimum=0):
    """List nondecreasing occupancy tuples, including zero counts."""
    if length == 1:
        if total >= minimum:
            yield (total,)
        return
    for value in range(minimum, total // length + 1):
        for rest in partitions(total - value, length - 1, value):
            yield (value,) + rest


def check():
    if not __debug__:
        raise RuntimeError("Enable assertions to run this check.")
    lower_bounds = minima = noise_curves = 0
    for r in range(1, 6):
        for k in range(1, 2*r + 3):
            q, s = divmod(k, r)
            for x in combinations_with_replacement(range(4), r):
                # Product of q full determinant blocks and one partial block.
                target = (prod(x)**q * sum(prod(t) for t in combinations(x, s))
                          * (factorial(r) // comb(r, s)))
                observed = []
                for m in partitions(k, r):
                    # Repeated eigenvalues retain their full permutation multiplicity.
                    value = sum(prod(a**b for a, b in zip(z, m))
                                for z in permutations(x))
                    assert value >= target, (x, m, value, target)
                    observed.append(value)
                    lower_bounds += 1
                assert min(observed) == target, (r, k, x)
                minima += 1
                if x[1:] == (3,) * (r-1):
                    # Noisiest spectrum under the promise lambda_min <= eta/3.
                    eta = x[0]
                    assert (target * 3*r ==
                            factorial(r) * eta**q * (3*r-(3-eta)*s) * 3**(k-q))
                    noise_curves += 1
    print(f"Probe checks passed for {lower_bounds} orbit lower bounds, "
          f"{minima} exact minima and {noise_curves} noise-curve values.")


if __name__ == "__main__":
    check()
