# Fathom proof batch 889: exact ternary leading digit at every pure depth

[Proof and exact replays](../OEIS/A376466-three-adic-leading-digit/README.md): for every integer e ≥ 1, the difference A376466(3^e) − A376466(3^(e−1)) is congruent to 3^(3e−1) modulo 3^(3e). Thus the exact valuation is 3e−1 on the whole pure-power line, and the leading ternary digit is 1. This strengthens the [prime-3 lower bound](Fathom-proof-batch-2026-12-10-884utc.md) on that line, but does not classify mixed multipliers.

The proof derives a local Cartier digit, the exact ordinary unit shell, the digit of every interior scaled summand, and the distinct endpoint cancellation. The Python replay evaluates signed and positive rows. A separate `node check-independent.cjs` replay uses the A108625 Newton basis to verify 364 local digits, 358 interior summands and every full comparison through e=6. The proofs, not the finite replays, yield all depths. This is a GitHub review artifact, not an OEIS submission.
