# Deleted-neighbor hypercube walks retain the exact cutoff location

For every bijective neighbor permutation without a reciprocal pair, deleting the directed arcs from the lazy cube walk retains uniform stationarity and total-variation cutoff at (N/2) log N with an O(N) window. The argument couples with ordinary refresh to maintain bounded expected Hamming defect, then repairs discrepancies by a second coupling. This covers arbitrary directed Hamilton cycles and disjoint nonreciprocal neighbor cycles, not merely balanced Hamilton cycles.

The same authors' 2018 O(N log N) order theorem is already known and credited; this is a sharp location/window improvement rather than a first order resolution.

[Proof](Proof.md) · [Independent worker audit](Audit-A.md) · [Coordinating independent check](Audit-B.md) · [Full time-varying cutoff profile](Exact-Time-Varying-Profile/README.md). Internally audited, priority provisional, no security or PRNG claim.
