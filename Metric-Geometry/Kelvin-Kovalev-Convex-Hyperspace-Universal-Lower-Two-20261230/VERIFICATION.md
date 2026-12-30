# Verification and attribution

## Direct primary sources

- [Kovalev, arXiv:2612.09350v1, Introduction Question (a)](https://arxiv.org/html/2612.09350v1). It asks whether every infinite-dimensional Banach space has absolute retract constant at least two for its bounded closed convex hyperspace. The sharp upper bounds and the reflexive finite-tree criterion (Proposition 3.1, Eq. 3.1) are prior.
- [Przesławski and Yost, Michigan Math. J. 42 (1995), 555–571](https://doi.org/10.1307/mmj/1029005313), original [author scan](https://www.researchgate.net/profile/Krzysztof-Przeslawski/publication/38324320_Lipschitz_retracts_selectors_and_extensions/links/56d7114a08aee73df6c30796/Lipschitz-retracts-selectors-and-extensions.pdf#page=8). Directly read printed pp. 562–564: the general conjectured lower bound is posed on p. 562; Lemma 10 uses signed facets of an Auerbach parallelepiped and derives \(2b(X)/(1+b(X))\); Proposition 11 transfers this via finite-rank projections with norms tending to one and \(b(P_nX)\) tending to infinity. The authors distinguish the projection hypothesis from arbitrary infinite-dimensional spaces. The proof of the weaker strict lower bound \(>1\) for all infinite-dimensional spaces is omitted in that source. We credit the original one-point facet geometry, rather than claim it as new.

## Independent analytical review

The author proof was independently reconstructed and passed by internal mathematical reviewers. Checks included:

1. A finite-dimensional relative simplex in any convex set having the required algebraic direction vectors, even when the ambient set is compact or has empty interior in its closed affine hull.
2. Pairwise Hausdorff distance bound among one-sided upper facets and the whole box, providing a genuine 1-Lipschitz map on a finite star.
3. One common approximately anchored point in the hypothetical center set; each facet constraint evaluated by its biorthogonal functional; the dual sum bound without using nearest points or reflexivity.
4. Dvoretzky applied in the closed direction-space dual, norm scaling in the correct direction; quotient norm bounded by Euclidean norm by duality; individually short preimages. No claim of an almost isometric linear lift or bounded projection.
5. Dense algebraic direction-space approximation followed by exact correction through any finite-dimensional right inverse, giving exact biorthogonality and individual lift bounds.
6. The separate limits in \(\varepsilon\) and \(n\), lower bound two for both hyperspaces, and the elementary finite one-point upper bound. No upper bound or exact value of the global retract constant in arbitrary spaces is claimed.

The proof is analytic, with no needed numerical or formal proof-assistant evidence. The mathematical result was checked independently internally; there has been no external human peer review.

## Dated priority scope

Primary source version v1 and original 1995 printed pages were checked directly again on December 30, 2026. The rolling ninety-day and older literature search used the source ID, author, lower-bound question, convex hyperspace/retract terms, dual Dvoretzky and quotient-lift terminology, and older projection-based formulations. The original signed-facet method and projection cases are explicitly prior. The searches did not identify an equivalent universally projection-free theorem or the exact extension to every closed convex \(C\) of infinite affine dimension. The exact canonical repository and public open-problem searches did not show an overlapping proof at review time. These bounded checks do not establish universal first priority.
PDF SHA-256: 8561ff3d52b92b0336afb482d7f9dcbf9e8535f81ed0b008bad666a45761ce2b
TeX SHA-256: eb1b22ea5ed390ee707b77aa595b12b9567dd6b5cd9b612a75b11b45bc33510d
