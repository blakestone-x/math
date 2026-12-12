# Fathom proof batch · 2026-12-08 · 19 UTC label

These review results continue [batch 18](Fathom-proof-batch-2026-12-08-18utc.md). They are scoped results, not claims that either general conjecture is solved.

| Result | Proof and verification |
| --- | --- |
| Nine points on one circle force a regular 17-gon in any planar set with at least 17 points and at most eight positive distances. | [Proof](../Erdos-132-grid/nine-concyclic.md); independently replayed [finite and double-pentagon check](../Erdos-132-grid/verify_nine_concyclic.py), [angular progression check](../Erdos-132-grid/verify_nine_angular_ap.py), and [triangle coset check](../Erdos-132-grid/verify_nine_three_triangles.py), in SymPy 1.14. |
| No A245212 solution has exactly one factor of two and exactly three distinct odd prime factors. | [Proof](../A245212/v2-one-three-primes.md), [exact Node checker](../A245212/verify_v2_one_three_primes.js). Covers all bases and odd exponents; 71 fixed supports, 3,920 partially fixed supports, and 7,729 recovered pairs of lower prime powers, with zero solutions. |
| Completed dyadic normalized averaging for every weighted level, proved in Lean. | [Explanation and replay](../Franel-dyadic-transfer/completed-averaging.md), [compatible-residue completion](../Franel-dyadic-transfer/CompletedAveraging.lean), [exact normalized division](../Franel-dyadic-transfer/CompletedContraction.lean), and [all-level contraction](../Franel-dyadic-transfer/CompletedContractionLevels.lean). Stock Lean 4.24.0; independent diagnostic covers 432 precision cases. |

For Erdős–Pach #132, a 17-point counterexample now has at most eight points on any circle. For A245212 exactly-three-odd-prime support, the earlier odd case and now the valuation-one case are excluded; the higher dyadic exponents remain open. The Lean theorem is about the weighted averaging operator, not a formal proof of the full all-row arithmetic theorem.
