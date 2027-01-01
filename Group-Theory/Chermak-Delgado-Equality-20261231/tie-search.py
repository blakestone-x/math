"""Scan the scores in Theorem 7.1 using exact integer arithmetic.

This is a check on the numerical optimization, conditional on that theorem.
It does not enumerate groups or compute a Chermak-Delgado lattice.
"""
from math import isqrt, prod


def scores(factors):
    divisors = prod(a + 1 for _, a in factors)
    for p, a in factors:
        if a < 2:
            continue
        if a == 2:
            deficit, total = p + 2, p + 3
        elif (p, a) == (2, 3):
            deficit, total = 1, 6
        else:
            deficit, total = (a - 2) * (p + 1), (a - 1) * (p + 1) + 2
        yield deficit + (divisors // (a + 1) - 1) * total, p


def ties(limit):
    least = list(range(limit + 1))
    for p in range(2, isqrt(limit) + 1):
        if least[p] == p:
            for q in range(p * p, limit + 1, p):
                if least[q] == q:
                    least[q] = p
    for n in range(2, limit + 1):
        factors, m = [], n
        while m > 1:
            p, a = least[m], 0
            while m % p == 0:
                a += 1
                m //= p
            factors.append((p, a))
        if sum(a >= 2 for _, a in factors) < 2:
            continue
        options = sorted(scores(factors))
        winners = [p for d, p in options if d == options[0][0]]
        if len(winners) >= 2:
            yield n, factors, options[0][0], winners


if __name__ == "__main__":
    for result in ties(1_000_000):
        print(*result)
