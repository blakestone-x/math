# Elasticity of spaces of closed embedded submanifolds

This manuscript proves the conjecture stated in the abstract of [Blohmann–Taho, Tangent Bundles of Spaces of Submanifolds, arXiv:2612.46504v1](https://arxiv.org/abs/2612.46504v1), submitted December 29, 2026: the diffeological space of all closed embedded submanifolds of a fixed dimension is elastic. The theorem holds for the full class of ambient manifolds in the source, including noncompact submanifolds and components that may escape to infinity.

## Result
Let (M) be a Hausdorff second-countable finite-dimensional smooth manifold without boundary and let (0\le d\le\dim M). If (E) is a finite-rank smooth real vector bundle over the Grassmann bundle of (d)-planes in (TM), define (X_E) to consist of closed embedded (d)-submanifolds decorated with smooth sections of (E) along their Gauss maps. Then every (X_E) is elastic in the precise sense of [Blohmann, Definition 4.1](https://arxiv.org/abs/2301.02583v1). With a metric and connection, the tangent bundle is (X_{E\oplus N\oplus E}), and all tangent fiber powers remain in this class. Taking the zero bundle gives the original conjecture.

The proof uses:
- compactwise section replacement of arbitrary multiparameter plots, with a flat reparametrization preserving any prescribed finite jet in the Kan colimit;
- local transverse-disk evaluation probes to distinguish first and mixed second tangent data;
- simultaneous relative realization of normal and decoration velocities, the canonical flip, and closure under all tangent fiber powers.

The source's first tangent theorem, controlled normal geometry and curve replacement, and Blohmann's section-space results are explicitly credited. No E0 claim, arbitrary nonlinear decoration claim, manifold-with-boundary extension, proof-assistant formalization, or external peer acceptance is asserted.

## Verification status
Two independent analytical reviews checked every axiom E1–E5 and the decorated extension. See VERIFICATION.md. The prior review covered the rolling 90 days and older equivalent terminology; no exact matching full proof was identified, but a bounded search cannot establish absolute priority.

[Compiled manuscript](manuscript.pdf) · [Editable TeX](manuscript.tex) · [Verification](VERIFICATION.md).
