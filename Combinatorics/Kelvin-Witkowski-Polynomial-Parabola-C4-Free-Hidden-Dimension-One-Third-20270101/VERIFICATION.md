# Verification

Analytic proof establishes all odd finite-field parameters satisfying 2d+1≤q, exact regularity, exclusion of C4 by polynomial square differences, and an explicit realizer of size at most 2q(2d+1)+2 by base groups and evaluation-block lifting. The all-size asymptotic follows from Bertrand's postulate, floor bounds and isolated padding. The separate coordinate-square graph criterion gives sharp degree |V|³≤qN for intersecting-code hosts by an information-set argument. This is not an upper bound on hidden dimension.

Prior source directly checked: Witkowski arXiv:2612.49316v1, Theorem 1.3, Theorem 3.2 and Section 7 Problem 2; companion arXiv:2612.49318v1. Cilleruelo arXiv:1003.3576v2 Section 2.1 Example 1 and Randriambololona arXiv:1312.0022 Example 1.6 and Sections 1.9–1.10 explicitly attribute standard Sidon and code material; no claim of novelty for these principles or Witkowski's counting method.

Run `node checker.js` to reproduce the finite diagnostic. Actual author V8 execution and independent root node execution agree exactly. Across (q,d)=(3,0),(3,1),(5,1), the script checks 787 base cross pairs, 9,824,755 polynomial/evaluated lifted-coordinate cross-pair incidences, 80,339 edges and 946,275 distinct B-neighbor pairs by A (no repeated pairs). All A row degrees matched. This does not calculate hidden dimension or prove all-parameter statements; the analytic proof does that using the prior counting theorem. No Lean formalization.

Two independent analytic reviews passed all propositions and the all-size theorem, including the coordinate-code degree barrier. The proof is not formally mechanized.

