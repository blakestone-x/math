# Verification

Two independent nonauthor analytic checks passed on 2026-12-31.

- Root reviewer independently checked clopen descent, source finite-product max formula, finite Gröbner witnesses lifting in the absolutely flat quotient (including killing vanishing higher coefficients), simultaneous all-degree dominance, eventual max of finite Hilbert polynomials, additive ordinary length, and polynomial-variable filtration.
- Fresh reviewer independently reconstructed the same, checking no finite presentation/Noetherian hypothesis is used for global kernels; localization over a zero-dimensional reduced ring is a field; cumulative local Hilbert polynomial degree zero still has positive constant; the variable extension quotient is already local; and nonradical extension uses source radical invariance only for size. No mathematical corrections required.

**Source and exact prior**
- [Jiang arXiv:2612.47833v1](https://arxiv.org/html/2612.47833v1): Definition 3.2 ordinary powers, Remark 3.6 generator-power comparison, Proposition 3.7 radical invariance, Lemma 6.5 finite-product maximum formula (proof applies to arbitrary rings), Question 4.1(1),(2),(4).
- Stacks [092F](https://stacks.math.columbia.edu/tag/092F) absolutely flat zero-dimensional spectra, [00EE](https://stacks.math.columbia.edu/tag/00EE) clopen-idempotent correspondence, [00J9](https://stacks.math.columbia.edu/tag/00J9) nil-ideal idempotent lifting. Standard field-fiber Gröbner/Hilbert theory credited.
- Original finite-characteristic local-global and completion predecessor commit 900ac675; no duplication claimed.
- Focused exact source and rolling-90/older prior searches found no nonNoetherian zero-dimensional theorem giving a fixed finite family dominating all graded Hilbert functions. Unpublished Hochster–Jiang reference not accessible; external priority provisional.
- Current canonical source ID already contains our earlier finite-characteristic theorem by design. The present proof is the separately scoped arbitrary-characteristic zero-dimensional exact length and eventual polynomial theorem.

No computational proof, Lean formalization, or external peer review is asserted.

