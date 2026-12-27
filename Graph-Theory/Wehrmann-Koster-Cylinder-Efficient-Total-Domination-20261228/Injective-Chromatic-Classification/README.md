# Exact injective chromatic number of every cylinder graph

For height m=2 the answer is 3 iff 3 divides circumference n, otherwise 4. For m≥3 let p=n/gcd(n,2); the answer is 4 iff p is even or m<p, otherwise 5. A parity lift to a king strip and two finite gradient cocycles gives the sharp four-color classification and constructive colorings. Uses the prior published torus upper bound; no claim about graph-square or proper injective coloring. Answers Wehrmann–Koster's third §6 cylinder question, alongside the earlier efficient total domination classification. The total-domatic classification is in the [companion](../Total-Domatic-Classification/README.md). Two cold mathematical/source audits passed; external peer review/priority provisional.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md)

**[Full actual Lean proof](../Actual-Path-Cycle-ETD-Lean/README.md):** the exact IsLeast statement for the actual graph and all m≥2,n≥3, including a new direct constructive 5-color upper independent of the external torus/Brooks result. 60 new checked declarations, 236 combined for all three classifications. Fresh independent compiler/kernel replay passed.
