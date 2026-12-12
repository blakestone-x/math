# Fathom proof batch 34: A245212 at dyadic exponents six through eight

For the [second divisor identity](https://oeis.org/A245212), this batch excludes all integers of the form 2^a p^b q^c r^d for a=6,7,8, with p<q<r distinct odd primes and b,c,d positive.

Together with the earlier a=0 through 5 certificates, this proves that **any solution with exactly three distinct odd prime factors must be divisible by 512**. This does not exclude the same family for a≥9 or say anything about solutions with four or more distinct odd prime factors.

- [a=6: complete coverage map](../A245212/v2-six-complete.md), including the resonant smallest prime 7 and both of its final exponent rows.
- [a=7: proof and asserted replay](../A245212/v2-seven-three-odd-prime.md).
- [a=8: proof and asserted replay](../A245212/v2-eight-three-odd-prime.md).

All ten linked Node checkers were independently replayed using exact integer arithmetic. The largest a=6 middle-low check covers 40 exponent rows, 119,037 prime rows, and 167,194,391 screened exponent pairs, with all 258 separate support exceptions excluded. It found no equality.
