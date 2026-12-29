# Linear growth of absolute Lipschitz retract constants of symmetric powers

Kovalev [arXiv:2610.10976v2](https://arxiv.org/abs/2610.10976), Question 6.2, asks in particular whether the absolute Lipschitz retract constants of the bottleneck symmetric powers of ell-infinity can be uniformly bounded in the number Q of points. The answer is no: every real normed space of dimension at least two has lower bound Q/2, so the known 3Q−2 upper has the correct linear order for ell-infinity of dimension at least two. The numerical optimal constant is not determined.

A general metric winding obstruction proves the bound. A periodic loop with a 1-Lipschitz planar projection that stays radius r from the origin and winds nontrivially, of length L, yields lower bound 4Qr/L. Rotating a multiset through one slot produces a short loop whose product of angular phases retains nonzero winding. A hypothetical small-Lipschitz extension across a Kuratowski cone would null-homotope it without any projected strand crossing the origin. An Auerbach pair and Hahn–Banach give L=8 and r=1 in any normed space of real dimension at least two.

[Paper](manuscript.pdf) · [TeX](manuscript.tex).

Prior: Kovalev's Theorem 1.1 gives the upper, and his earlier finite-subset-space work provides a linear lower in a different Hausdorff model. He [WRS-P002207-v1](https://worldresearchstate.com/research/papers/WRS-P002207/v/1/) solves the adjacent antipodal quotient question, not the growing multiplicity-bearing symmetric powers. Two hard independent audits; provisional priority gate clear. No external peer review or precise constant claim.

[Lean cyclic sampling core](lean/README.md): eight declarations independently compiled and imported. The full topological obstruction remains audited prose.
