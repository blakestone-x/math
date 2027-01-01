# Verification

## Source check and scope
- Gao–Kitaev–Li–Li, arXiv:2610.08865v1, directly inspected Section 5 and source tables. The source itself states that fourteen distribution-equivalence classes remain to enumerate. The result here is a structural classification and exact coefficient algorithm, not fourteen separately simplified closed forms.
- Gallot–Lhote–Nguyễn arXiv:2501.10270v1 Theorem 34 and Corollary 33 were directly checked; latest v5 (Nov. 26, 2026) directly checked Corollary 3.12 and Theorem 3.13, with the same bounded-fiber MSO map and computable bound. This prior is essential, not claimed as new.
- Older Albert–Atkinson, Brignall–Huczynska–Vatter, classical MSO/tree automata, Filiot marked queries, and recent Jelínek–Opler and Marström–Räty adjacent logical-enumeration papers are credited. The search was scoped to the source title, exact ID, mesh/separable distribution, MSO tree query growth and related enumeration terms across rolling 90 days and older literature; no absolute novelty guarantee is asserted.
- Canonical overlap gate at main f86a1f306: research index #1110 and relevant Combinatorics, Discrete-Mathematics and Algebraic-Combinatorics paths had no matching source or theorem; the Kitaev–Qiu–Xu boxed-permutation lane is distinct.

## Independent analytical checks
Two nonauthor internal reviews (formal and flagship) independently reconstructed and passed all theorem scopes A–E: the exact integer growth criterion and bounded fiber coloring, formal specialization plus P-recursive factorial-power bound, unique canonical substitutions and mesh interpretation, all incident mask cases and count 116/396, polynomial state-vector recurrence and bit complexity, fixed slices/residues/moments. The flagship review directly checked the source GLN finite-to-one theorem. Its separate checker also tested all permutations through size seven.

## Exact diagnostic replay
Author V8 checker output:
- Canonical separable permutation counts at n=1,...,8: [1,2,6,22,90,394,1806,8558].
- 8,616,168 exact linear upper-bound comparisons for individual mesh patterns on those permutations.
- 11,600 individual cross-pair witnesses in two monotone blocks, all quadratic masks for both underlying permutations, n=2,...,8.
- 116 quadratic cases per underlying permutation, 396 linear cases, zero failures.

Independent V8 checker output:
- All permutations n≤7: 4,683,096 linear mask comparisons.
- All 232 quadratic patterns, n=2,...,16: 3,480 constructed two-block tests.
- Exact result {"classes":[[116,396],[116,396]],"checks":4683096,"crossChecks":3480}; zero failures.

Both checkers are included as supporting diagnostics, not proofs of unbounded statements. No Lean formalization or external referee acceptance is claimed.
