# Exact exponential rates of Steiner and proper two-hop distance labeling

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Source and verification notes](VERIFICATION.md).

For every finite metric with at least two points, the optimal exact ordered-pair two-hop-labeling cost on additive powers has a single-letter exponential rate: the maximum over induced ℓp mask-constrained kernel optimizations. The same finite prescription determines the proper-hub rate. At each fixed p the corresponding weighted rates multiply on additive products; the ordinary rate uses one common maximization parameter. On full-vertex finite weighted trees and their additive products, the two exponential rates coincide. Finite terminal subsets of geometric trees have equality of the arbitrary-Steiner and tight-span exponential rates only.

The arbitrary Steiner and proper/tree components passed two independent internal mathematical audits each. This is a prose proof, not a Lean formalization nor external peer review. The original spectral and crossed-fiber methods and the source line special case are credited. No efficient algorithm, universal maximizer at p=2, arbitrary tight-span rate, or finite-cost equality is asserted.

Primary source: S. Wang, [The Value of Steiner Hubs in Two-Hop Distance Labeling](https://arxiv.org/abs/2611.01106), arXiv:2611.01106v1. Priority of the general extension remains provisional.
