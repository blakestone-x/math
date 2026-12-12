"""A second exhaustion by ordered bases and a divisibility bound. Python 3.9+."""
from itertools import permutations
from math import prod


def powers(p, numerator, denominator):
    """Generate (e,H,sigma,U) for (p-1)(e+1) < numerator/denominator."""
    e, power, h, s = 1, 1, 1, 1
    while (p-1)*(e+1)*denominator < numerator:
        power *= p
        h += (e+1)*power
        s += power
        yield e, h, s, (e+1)*power
        e += 1


def exhaust(primes):
    A, D = prod(primes), prod(p - 1 for p in primes)
    pairs, tests = 0, 0
    for i, j, k in permutations(primes):
        for a, ha, sa, da in powers(i, 3*A, A-2*D):
            B, E = ha*j*k, da*(j-1)*(k-1)
            if B <= 2*E:
                continue
            for b, hb, sb, db in powers(j, 2*B, B-2*E):
                pairs += 1
                H, S, U = ha*hb, sa*sb, da*db
                diff = H-(k-1)*S
                if diff == 0:
                    raise ArithmeticError(("zero difference", i, a, j, b, k))
                # Equality implies k**c divides diff. Check every c up to
                # this valuation with the original divisor sums.
                c, power, hc, sc = 0, 1, 1, 1
                while diff % k == 0:
                    tests += 1
                    diff //= k
                    c += 1
                    power *= k
                    hc += (c+1)*power
                    sc += power
                    if H*hc + S*sc == 2*U*(c+1)*power:
                        raise ArithmeticError(("equality", i, a, j, b, k, c))
    print(primes, "ordered exponent pairs", pairs, "direct tests", tests)
    return pairs, tests


if __name__ == "__main__":
    results = [exhaust((3, 5, p)) for p in (7, 11, 13)]
    print("Totals", sum(x for x, _ in results), sum(y for _, y in results))
    print("No equality.")
