"""Exact finite checks of the fractional-part certificate and a p_c enclosure.

Uses only Python's standard library. Arity is four and the active leaf value
is one half. The tilted weights are integers times the common denominator
because 4**(k/2) is 2**k. No asymptotic claim is checked by this computation.
"""

from fractions import Fraction


def square(prob):
    out = [0] * (2 * len(prob) - 1)
    for k, x in enumerate(prob):
        out[2*k] += x*x
        for j in range(k):
            out[k+j] += 2*x*prob[j]
    return out


def statistics(prob):
    # Numerators of g, 2 B and 2 J with the common denominator suppressed.
    tilted = [x << k for k, x in enumerate(prob)]
    g = sum(tilted)
    b = sum((3*k-2)*x for k, x in enumerate(tilted))
    j = sum(tilted[1::2])
    # Check the separate formula involving the ceiling.
    upper = sum((6*((k+1)//2)*(1 << k) - 2*(4**((k+1)//2)))*x
                for k, x in enumerate(prob))
    assert b+j == upper
    return g, b, j


def iterate(p, n):
    denominator = p.denominator
    prob = [denominator-p.numerator, p.numerator]
    g, b, j = statistics(prob)
    for _ in range(n):
        sums = square(square(prob))
        denominator **= 4
        assert sum(sums) == denominator
        nxt = [sum(sums[:3])] + sums[3:]
        ng, nb, nj = statistics(nxt)
        # Only an input sum of one half gives a nonzero clipping correction.
        assert 2*(nb-g**3*b) == sums[1] == 4*prob[0]**3*prob[1]
        assert nb+nj <= g**3*(b+j)
        prob, g, b, j = nxt, ng, nb, nj
    return b, b+j


def endpoint(n, upper, bits):
    lo, hi = Fraction(0), Fraction(1)
    for _ in range(bits):
        mid = (lo+hi)/2
        b, bj = iterate(mid, n)
        if upper:
            if b > 0:
                hi = mid
            else:
                lo = mid
        else:
            if bj < 0:
                lo = mid
            else:
                hi = mid
    return hi if upper else lo


if __name__ == '__main__':
    lower, upper = Fraction(0), Fraction(1)
    print('m = 4, active leaf value = 1/2, dyadic grid step = 2^(-16)')
    for n in range(6):
        lo = endpoint(n, False, 16)
        hi = endpoint(n, True, 16)
        assert lower <= lo < hi <= upper
        assert iterate(lo, n)[1] < 0 and iterate(hi, n)[0] > 0
        print(f'depth {n}     {lo} < p_c < {hi}')
        lower, upper = lo, hi
