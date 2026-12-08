# Fathom proof batch 40: every odd multiplier at the Franel tie

The [machine-checked classification](../Franel-dyadic-transfer/odd-multiplier-root.md) gives a unique odd 2-adic root d* ≡ 5 (mod 8) for each dyadic Pascal row with q≥3 at the tie exponent m=2^q−3q+2. The first differing bit k between any positive odd multiplier d and d* determines the exact valuation of F_q(1+2^m d): it is 2^q−1+k.

This proves all odd-multiplier valuations at the tie, extending the special multiplier d=1 from review 37. It does not address arbitrary Pascal rows or odd primes. Both new modules independently rebuilt in stock Lean against the 36-module review-37 chain, with standard axioms only.

An independent Python diagnostic passed 294 exact modular checks for q=3…8; it is not a proof premise.
