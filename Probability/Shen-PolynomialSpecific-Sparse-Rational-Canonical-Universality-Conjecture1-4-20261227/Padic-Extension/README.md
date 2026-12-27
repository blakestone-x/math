# Polynomial-specific sharp p-adic sparse universality

**Status:** Two independent internal mathematical/source audits passed. Historical priority and external review remain provisional; no full Lean claim.

This [companion theorem](paper.md) extends the fixed-family finite-field conjecture proof to finite Z_p[t]-module targets. It obtains the polynomial-dependent threshold n d alpha_n−log n→+∞ for fixed polynomial cokernels with minimum residual irreducible degree d, as well as weak local root-count universality on clopen high-residue-degree domains. It establishes additive-offset obstructions as specified, not convergence of expected root counts or growing-target uniformity.

The December 9, 2026 [Shen p-adic source](https://arxiv.org/abs/2612.14187v1) proves the uniform additive threshold; that result and the existing resultant/moment identification and Haar laws are credited. The new mechanism lifts the information-set argument through p-adic module layers and uses Pontryagin Fourier duality; no free-module assumption is needed. [Audit A](audit-a.md), [Audit B](audit-b.md). Root verified exact editorial quantifier change: for each fixed offset C one may choose the counterexample domain U depending on C, not a single fixed domain for all C. Proof unchanged. Author publications and AI-drafts pages were checked as recorded in the parent priority checkpoint; no matching earlier degree-specific result surfaced, but search coverage and priority are not settled.

## Subsequent formal p-power layer component

The [actual quotient-layer information-set lift Lean proof](Formal-Layers/README.md) passed an independent pinned fresh replay of 26 named declarations. The finite p-group algebra is formalized under the indicated layer injectivity premises; the probabilistic theorem remains prose.
