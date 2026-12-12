# Fathom proof batch 39: A245212 at dyadic exponent nine

The [complete a=9 proof](../A245212/v2-nine-three-odd-prime.md) rules out 512 p^b q^c r^d for distinct odd primes p<q<r and positive b,c,d. Together with the a=0 through 8 certificates, any solution to [A245212](https://oeis.org/A245212) with exactly three distinct odd prime factors must be divisible by **1024**. Exponents a≥10 and solutions with more odd prime factors are outside the result.

The hard part was the pairs (11,97) and (11,101), where the limiting expression very nearly equals the target. The [analytic two-tail lemma](../A245212/v2-nine-heavy.md) excludes both large-exponent regions without a prime sieve. The [exact checker](../A245212/verify_v2_nine_three_odd_primes.js) covers 306 remaining near-resonant prefix rows and the separate complement; all final equalities are negative. Run it with Node 18+ (all by default) or with `--phase=near` and `--phase=other` separately.
