"""Test the valuation transfer against binomial coefficients and count deficient primes."""
from collections import Counter
from fractions import Fraction
from math import comb, prod


def smallest_factors(limit):
    spf = list(range(limit + 1))
    for p in range(2, int(limit**0.5) + 1):
        if spf[p] == p:
            for m in range(p*p, limit + 1, p):
                if spf[m] == m:
                    spf[m] = p
    return spf


def factors(n, spf):
    out = Counter()
    while n > 1:
        p = spf[n]
        out[p] += 1
        n //= p
    return out


def valuation(n, p):
    count = 0
    while n % p == 0:
        n //= p
        count += 1
    return count


def carries(n, p):
    carry = total = 0
    while n:
        n, digit = divmod(n, p)
        carry = (2*digit + carry) // p
        total += carry
    return total


def main():
    limit = 50_000
    spf = smallest_factors(limit)
    checks = 0
    for n in range(1, 551):
        central = comb(2*n, n)
        for i in range(min(24, n)):
            for p in factors(n-i, spf):
                if 2*i < p:
                    assert valuation(central, p) == valuation(comb(2*(n-i), n-i), p)
                    checks += 1
    direct = 0
    for n in range(1, 301):
        for w in (1, 2, 3, 5, 8):
            for h in (1, 2, 3, 7):
                if n <= (w-1)*h:
                    continue
                M = prod(n-j*h for j in range(w))
                demand = Counter()
                for j in range(w):
                    demand.update(factors(n-j*h, spf))
                assert (comb(2*n,n) % M == 0) == all(carries(n,p) >= e for p,e in demand.items())
                direct += 1
    # A rational upper bound on the exact width-18 limiting mean at d=7.
    upper7 = 18 * (sum(Fraction(1, 2**(j-1)) * (Fraction(1,j) - Fraction(1,2*j*j)
                        + Fraction(1,3*j**3)) for j in (7, 8)) + Fraction(1, 128*9))
    assert upper7 < Fraction(1,14)
    print(f"{checks} shifted valuation identities checked on exact binomial coefficients.")
    print(f"{direct} dilated-window carry tests agree with integer divisibility.")
    print(f"Certified width-18 bound at d=7: {upper7} < 1/14.")
    demand = Counter()
    old = []
    total = Counter()
    for n in range(1, limit):
        fact = factors(n, spf)
        demand.update(fact)
        old.append(fact)
        if len(old) > 18:
            demand.subtract(old.pop(0))
            demand = +demand
        if n >= 18:
            for p,e in demand.items():
                if p*p <= limit and carries(n,p) < e:
                    for d in (2, 3, 4, 5, 7):
                        if p**d <= limit:
                            total[d] += 1
    print(f"Finite example, X={limit}, width 18. Deficient-prime totals, counted with multiplicity:")
    print(dict(sorted(total.items())))


if __name__ == "__main__":
    main()
