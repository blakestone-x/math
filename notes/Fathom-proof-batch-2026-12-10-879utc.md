# Fathom proof batch 879: two exact OEIS follow-ups

- [A108625](../OEIS/A108625-inverse-binomial/README.md): ordinary binomial inversion makes Peter Bala's October 2024 conjecture explicit for every positive m and all n, and in fact for independent row and transform indices. The proof uses Bala's printed Newton expansion; the distinct weighted Apéry identity is not a new result here.
- [A327892](../OEIS/A327892-prime-translate/README.md): the least-prime criterion first misses a zero at n = 112,447. The counterexample and infinite family have hand proofs, and exact prime witnesses or least-prime obstructions cover the preceding 112,446 indices. This refutes the least-prime version, not the broader assertion that all zeros have some covering prime. The prior any-covering-prime test is credited to Robert Israel.

Both Python replays byte-match their transcripts. The authoring and separate root exact checks include independent factorization/primality for A327892 and the alternate published array formula for A108625. This is a GitHub review artifact only, not an OEIS submission.
