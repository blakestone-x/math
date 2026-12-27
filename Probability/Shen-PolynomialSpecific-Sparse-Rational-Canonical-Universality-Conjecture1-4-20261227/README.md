# Polynomial-specific sharp sparse rational canonical universality

**Status:** Two independent internal mathematical/source audits passed. Historical priority and external peer review are not established. No full Lean verification is claimed.

The [proof](paper.md) gives the full fixed-family sufficiency conjectured in Jiahe Shen's [October 19, 2026 v2, Conjecture 1.4](https://arxiv.org/abs/2609.01413v2). For independent, not necessarily identically distributed alpha-balanced entries over any fixed prime field, and any fixed family of irreducible polynomials with minimum degree d, the optimal additive sparsity condition n d alpha_n−log n→+∞ guarantees joint independent Cohen–Lenstra primary partition laws. The d=1 case and sharpness obstruction at bounded additive offset are credited to Shen. The new proof supplies d≥2 sufficiency for all fixed joint families, including arbitrary Jordan lengths.

The core is a Galois-induced packing of information sets for residual graph codes, sequential union-support counting, and exact small-mode Fourier cancellation retaining the module action even under deterministic shifts. Conditional moments then handle non-dense profiles. This resolves a polynomial-dependent universal threshold, not a claim for growing degrees, symmetric matrices, p-adic entries, expectations of root counts or critical-window laws.

[Audit A](audit-a.md), [Audit B](audit-b.md), [source and priority checkpoint](priority-checkpoint.md). Both auditors reconstructed the argument and independently ran finite-field rank diagnostics; those are supplementary checks, not the proof. The author’s current publications and preliminary AI-drafts page were inspected as of December 27, alongside current v2, December 9 follow-on p-adic roots work, exact source/title searches and specialist indexes. No exact competing proposal was identified; this does not settle novelty or external acceptance.

## Subsequent extensions

* The [polynomial-specific p-adic polynomial cokernel and weak root theorem](Padic-Extension/README.md) lifts the fixed-target threshold to p-adic modules and high-residue-degree domains; two independent internal audits passed. No expectation universality claim.
* The [actual Galois residual-code Lean kernel](Formal-Residual/README.md) passed independent pinned local replay of 16 declarations, including rank and triangular information-set injection. The probabilistic theorem remains prose.
