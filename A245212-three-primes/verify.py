"""Check every odd three-prime support remaining in the A245212 argument.

Python 3.9+. All operations on mathematical data are integer operations.
The exponent 0 is reserved for a limit vertex, never an allowable exponent.
"""
from functools import lru_cache
from itertools import product
from math import prod


@lru_cache(maxsize=None)
def local(p, e):
    """Return H, sigma, D representing h=H/D and s=sigma/D."""
    if e == 0:
        return p, 0, p - 1
    power = p**e
    D = (e + 1) * power
    sigma = (p * power - 1) // (p - 1)
    H = (p * D - sigma) // (p - 1)
    return H, sigma, D


def factors(pairs):
    h, s, d = zip(*(local(p, e) for p, e in pairs))
    return prod(h), prod(s), prod(d)


def last_exponent(primes, lower, i):
    """Solve the affine equation for s, then recover its only possible e."""
    p = primes[i]
    H, S, D = factors((q, lower[j]) for j, q in enumerate(primes) if j != i)
    num = p * H - 2 * (p - 1) * D
    den = H - (p - 1) * S
    if den < 0:
        num, den = -num, -den
    if num <= 0 or den <= 0:
        raise ArithmeticError("expected a strict sign change")
    e = (p * den) // ((p - 1) * num) - 1
    if e < lower[i]:
        return "too small"
    # p**e must divide den since sigma(p**e) is a unit at p.
    if e >= den.bit_length() or den % (p**e):
        return "denominator"
    _, sigma, d = local(p, e)
    if sigma * den == num * d:
        raise ArithmeticError(("equality", primes, lower, i, e))
    return "direct"


def verify(primes):
    # Each coordinate is either the singleton {lower[i]} or the ray
    # {lower[i], lower[i]+1, ...}. Rays have their bit set in mask.
    stack = [((1, 1, 1), 7)]
    counts = dict.fromkeys(["below", "above", "too small", "denominator", "direct"], 0)
    splits = 0
    maxima = [0, 0, 0]

    @lru_cache(maxsize=None)
    def sign(corner):
        H, S, D = factors(zip(primes, corner))
        return (H + S > 2 * D) - (H + S < 2 * D)

    while stack:
        lower, mask = stack.pop()
        maxima = list(map(max, maxima, lower))
        free = [i for i in range(3) if mask & (1 << i)]
        ends = [(e, 0) if i in free else (e,) for i, e in enumerate(lower)]
        signs = {sign(corner) for corner in product(*ends)}
        # Require strict exclusion. A zero at a corner is not discarded.
        if signs == {-1}:
            counts["below"] += 1
        elif signs == {1}:
            counts["above"] += 1
        elif 0 in signs:
            raise ArithmeticError(("zero corner", primes, lower, mask))
        elif len(free) == 1:
            counts[last_exponent(primes, lower, free[0])] += 1
        else:
            i = min(free, key=lambda j: (lower[j] + 1) * (primes[j] - 1))
            higher = list(lower)
            higher[i] += 1
            stack.append((lower, mask ^ (1 << i)))
            stack.append((tuple(higher), mask))
            splits += 1

    if sum(counts.values()) != splits + 1:
        raise ArithmeticError("incomplete binary tree")
    print(primes, "splits", splits, "leaves", splits + 1)
    print("  largest lower endpoints", maxima)
    print("  leaf counts", counts)
    sign.cache_clear()
    return splits + 1


if __name__ == "__main__":
    for p in (3, 5, 7, 11, 13):
        for e in range(1, 41):
            if local(p, e) != (sum((i + 1) * p**i for i in range(e + 1)),
                               sum(p**i for i in range(e + 1)), (e + 1) * p**e):
                raise ArithmeticError("bad local formula")
    total = sum(verify((3, 5, r)) for r in (7, 11, 13))
    print("All", total, "leaves excluded. No equality.")
