# Sharp regularity boundary for fixed finite extrapolation

A same-source companion to the affine correction of the ICLR 2026 cubic stationary-bias claim (arXiv:2604.10373v1 and survey arXiv:2612.42798v1, Question 9). For Lipschitz-only scalar strongly convex two-component costs, the signed and unsigned first-order stationary bias coefficient can fail to exist, and two-level Richardson leaves order-linear bias. This example includes the effective O(gamma²) centered additive noise of the source Algorithm 1.

For every fixed finite choice of positive scales and weights summing to one, and every derivative Hölder regularity alpha in [0,1], there are scalar examples whose extrapolated bias is not o(gamma^(1+alpha)). For alpha>0 ordinary two-level Richardson attains the matching universal upper bound in the stated global Lipschitz / locally C^{1,alpha} / radial monotonicity class. At alpha=1 this means C^{1,1}, not C².

Scope: fixed n,d, ordinary unperturbed reshuffling for the general theorem, invariant means and not variance or finite-time convergence. No claims for adaptive choices, an increasing number of scales, general noisy Hölder classes or a literal epoch noise of standard deviation O(gamma). Classical Richardson and the related i.i.d. and linear-SA prior are credited.

- [Manuscript](manuscript.pdf) ([TeX](manuscript.tex))
- [Verification](VERIFICATION.md)

