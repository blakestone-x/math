#!/usr/bin/env python3
"""Exact replay of the counterexample to L1-only reciprocal sewing."""

from fractions import Fraction as Q


def errors(n: int) -> tuple[Q, Q]:
    """A=1; new denominator n^-2 on a set of measure n^-1."""
    delta = Q(1, n)
    denominator = delta * (1 - delta**2)
    reciprocal = delta * (delta**-2 - 1)
    return denominator, reciprocal


for n in (2, 3, 5, 10, 100, 1000):
    den, rec = errors(n)
    assert den == Q(1, n) - Q(1, n**3)
    assert den < Q(1, n)
    assert rec == n - Q(1, n)
    print(f"n={n:4d} denominator_L1={den} reciprocal_L1={rec}")

print("PASS: denominator L1 error tends to zero while reciprocal L1 error diverges")
