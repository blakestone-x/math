# Fathom proof batch 1117: uniform Poisson correction for permutation gaps

[Batch 1112](Fathom-proof-batch-2026-12-11-1112utc.md) proved all-orders expansions for fixed position and value gaps. The [new companion](../A110128/uniform-growing-gaps-1117/theorem.md) allows both gaps to vary arbitrarily with the permutation length. The leading joint law is a product of Poisson distributions with exact common mean ((n-r)(n-s)/(n(n-1))). The explicit first signed correction has an (O(n^{-2})) total-variation remainder uniformly over all gaps. It distinguishes the regime where two-edge runs can no longer occur. The uncorrected (O(n^{-1})) error is sharp in general.

The [half-gap calculation](../A110128/uniform-growing-gaps-1117/half.md) identifies the interior cancellation point of the mixed correction and gives the next term at (r=s=n/2). There the uncorrected error is of exact order (n^{-2}), and the second signed correction leaves (O(n^{-3})).

Proofs and exact tests are included. This extends the family containing [A110128](https://oeis.org/A110128); it does not prove its conjectured recurrence.
