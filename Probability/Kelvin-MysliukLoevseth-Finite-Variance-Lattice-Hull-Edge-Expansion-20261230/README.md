# Second-order edge count of planar lattice-walk hulls under finite covariance

For every centered iid planar lattice walk with positive-definite finite covariance, the expected convex-hull edge count is

$
\mathbb E V_n=2\log n+C+K/\sqrt n+o(n^{-1/2}),\qquad K>0.
$

The directional constants are explicit and absolutely convergent. The theorem permits arbitrary unbounded support, including finite second moment with infinite third absolute moment, as well as periodic laws.

## Prior and new scope

- A. O. Mysliuk, [arXiv:2612.14143v1](https://arxiv.org/abs/2612.14143v1), established the exact edge-count identity without general position and the leading square-lattice asymptotic.
- Z. Loevseth, [Hexagon:2612.09516v1](https://hexagonmath.org/pdf/2612.09516v1), established the same constants and a stronger expansion including the logarithmic order for centered finite-support generating laws. The marked excursion identities are also prior.
- The contribution here is removal of the finite-support and all higher-moment requirements for the first correction, by uniform finite-covariance heat bounds and dominated convolution tails. No claim is made for the logarithmic correction under the broader hypotheses.

The proof is analytic. No numerical or formal verification is claimed. Two independent internal nonauthor analytic reviews passed. No external peer review or unconditional priority claim.

- `manuscript.tex`: complete theorem, proof and references.
- `manuscript.pdf`: compiled proof.
- `VERIFICATION.md`: verification status and scope.