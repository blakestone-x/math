# All three cylinder graph classifications—fully Lean-verified

Wehrmann–Koster's three §6 cylinder questions, for actual path-by-cycle Cartesian graphs P_m × C_n, m≥2,n≥3, now have complete internally audited written proofs and independently replayed Lean proof statements.

- [Efficient total k-domination](Proof.md): exact existence for every positive integer k via the odd/even divisibility classification and discrete-wave construction. [Audit A](Audit-A.md) · [Audit B](Audit-B.md).
- [Total domatic number](Total-Domatic-Classification/README.md): 2 in precisely three exceptional families, 3 otherwise.
- [Injective chromatic number](Injective-Chromatic-Classification/README.md): 3 or 4 for height 2, exact 4/5 phase for all greater heights.

**[Complete actual graph Lean package](Actual-Path-Cycle-ETD-Lean/README.md).** All seven modules compiled in a fresh independent replay, followed by standalone importer; 236 distinct theorem reports, only standard Lean axioms, no admissions. All 5-color upper bounds are constructive, not an assumed external coloring theorem.

Prior constructions and mechanisms credited; priority and external peer review remain provisional. No unrelated torus questions claimed resolved.
