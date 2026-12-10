# Fathom proof batch 884: the prime-3 companion to A376466

[Proof and replays](../OEIS/A376466-three-adic/README.md): for every positive multiple N of 3, the A376466 value at N agrees with the value at N/3 modulo 3^(3 v_3(N) − 1). This is outside Bala's stated p≥5 range and complements the [ordinary cubic theorem](Fathom-proof-batch-2026-12-10-883utc.md).

At 3 each aligned harmonic estimate loses one digit, and the proof tracks it through the scaled row and both summation shells. The stronger unqualified cubic modulus already fails at N=3; exact valuations at larger tested depths are evidence, not an all-depth sharpness claim. The Python and independent Newton-basis Node replays passed.
