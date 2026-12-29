# Metric fibrations over normed spaces and modular bases

For the exact metric fibration definition of Leinster, Asao and Kamiyama, every approximately modular metric space has only trivial fibrations. Hyperconvex spaces are included. The property is preserved by dense directed unions and holds for an ℓ1 product exactly when it holds for each factor.

For real ℓ_p(I) with at least two coordinates, all fibrations are trivial if and only if p=1 or p=∞. For complex ℓ_p(I) with at least two coordinates, the exact positive phase is p=∞ only; a singleton complex coordinate always admits a nontrivial fibration. The max product of two geodesic spaces is triviality-preserving whenever each factor either has the property or the other contains an isometric ray; in particular any two nonzero normed factors suffice, even if both have nontrivial fibrations separately.

The Euclidean counterexample uses the explicit homogeneous perturbation F(v)=v_1^3/(2||v||²). In finite dimensions, the translation-invariant scalar ansatz admits a nontrivial fibration precisely when the dual ball has a noncentrally symmetric Minkowski summand. This last criterion does not classify all fibrations over a general normed space.

[Paper](manuscript.pdf) · [TeX](manuscript.tex).

Source [Kamiyama arXiv:2611.14053v2](https://arxiv.org/abs/2611.14053), Question 1.1: geometric conditions for higher-dimensional bases. Source transport criterion, finite-star result and skew-fiber nongeodesic Example 5.1 are prior. Asao's 2025 classification and 2023 sphere observation credited, so no first higher-dimensional nontriviality or first skew-fiber construction claim. Two independent HARD mathematical audits for each component, focused direct prior gate provisionally clear. Scoped Lean replay: 15 declarations, 30 standard-or-fewer axiom reports, verifying selected algebraic/metric core lemmas only, not the full geometric classification. No external peer review or full Lean formalization.

Additional [max-product ray and rectangle Lean core](lean-max/README.md): 12 independent declarations, four rectangle relations axiom-free. Together with the [15 scalar-fibre/median declarations](lean/README.md), the two core packages contain 27 checked declarations, not a full Lean formalization of the classification.

- [All real normed planes: exact parallelogram criterion](AllRealNormedPlanes/README.md). Separate dual-audited companion covers nonsmooth and polygonal norms via classical planar Minkowski surface-area measure; not all dimensions.
