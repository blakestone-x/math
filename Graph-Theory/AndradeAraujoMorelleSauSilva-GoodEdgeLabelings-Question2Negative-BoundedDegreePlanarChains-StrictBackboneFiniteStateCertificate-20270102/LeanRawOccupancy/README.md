# Exact occupancy quotient, safe forgetting and raw all-length realization

Parent immutable proof: https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question2Negative-BoundedDegreePlanarChains-StrictBackboneFiniteStateCertificate-20270102/proof.md.

Here a raw state retains a list of separate token patterns, potentially duplicate and empty, with no canonicalization across token identities. The exact relational quotient `OccupancyEq` says the active mask agrees and every nonempty occupied pattern has the same membership status, ignoring multiplicity. All introduce, edge transition, shift and forget operations preserve this quotient, including exact collision/no-collision outcomes. Bit membership and slot arithmetic match the source schedule. The actual `safe_forgetting` theorem says every vertex at index at most t-4 is excluded from either endpoint of every later row t'>t.

`raw_complete_good` proves successful processing of the full arbitrary-multiplicity raw checker for every positive M, using the all-length normalized certificate. This companion checks the pattern-collapse mechanism, not by merely comparing two finite samples. It does not yet identify each raw token with actual temporal graph walks; the generic token-walk and local graph lower bound are separate components.

Build against exact sibling LeanAllLengthStateCertificate with pinned Lean/Mathlib and fresh-import check.
