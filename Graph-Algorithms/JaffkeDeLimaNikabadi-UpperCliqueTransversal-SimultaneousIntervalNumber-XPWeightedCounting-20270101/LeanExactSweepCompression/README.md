# Exact private-witness sweep compression for simultaneous interval UCT

[Immutable parent manuscript](https://github.com/blakestone-x/math/blob/3b51349f2bed19361c1a5ce0100692600dcc9a0f/Graph-Algorithms/JaffkeDeLimaNikabadi-UpperCliqueTransversal-SimultaneousIntervalNumber-XPWeightedCounting-20270101/paper.pdf), Theorem 1 and Sections 1–4.

This package verifies the new sweep compression mechanism using literal finite vertex lists and integer interval endpoints:
- actual simultaneous interval adjacency, maximal clique common active segment and whole-type saturation, and exact private-clique characterization for inclusion-minimal transversals;
- both same-type selection order requirements, including an earlier private witness at its assigned occurrence; legal start and expiry guards if the full list and witness flags have their stated actual sweep meanings;
- explicit full active list states with witness bits and compressed top-two/witness-bit states; selection, mark, expiry, and clique operations commute with compression. Expiry simulation requires the actual earliest-end condition on active list members. Sorted right endpoints and previously witnessed tails are preserved by every accepted event;
- actual active-list cardinality equals selected maximal clique intersection, exact capped count, hit test and singleton private-witness update; successful expiry entails that departing selected vertices are witnessed;
- `scan_simulates`, `scans_same_future`, and `scan_accept_iff` verify exact quotient simulation and merged-history acceptance for every legal-expiry event sequence starting with the stated sorted/witness invariant. State cardinality is exactly (2(n+1)^2)^t for t type slots.

The package does not derive every real sweep schedule invariant end-to-end, implement the optimized weighted/counting DP, verify time complexity or formalize the W[1]-hardness reduction. Its checked scope is the literal geometry, private-clique logic and exact state compression mechanism, with the actual-list and legal-expiry assumptions explicitly present. No added axioms.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; build recompiles six modules in a fresh output directory and compares 80 source reports against an independent import-only check.
