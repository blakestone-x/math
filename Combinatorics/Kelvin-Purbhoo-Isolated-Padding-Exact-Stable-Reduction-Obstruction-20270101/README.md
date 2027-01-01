# Purbhoo exact stable-reduction obstruction with arbitrary isolated padding

Two results about the stable-polynomial reduction strategy for disjoint marked forest edges:

1. **No exact solution even with unbounded isolated padding.** Purbhoo's [Remark 8.5](https://arxiv.org/html/2612.21051v1) proposes enlarging the terminal matrix by adding isolated labels that remain singleton in all tested partitions. For arbitrary finite padding, arbitrary complex rank-one PSD pencil directions, and arbitrary real-linear stability-preserving comparison maps, the four-coordinate obstruction still applies. The fixed auxiliary block drops out of the rank-one perturbation argument.
2. **Uniform strict gap in the positive multiaffine-output subclass.** If the map sends each input monomial of allowable degree to a nonnegative-coefficient bivariate multiaffine polynomial, its approximate comparison factor is bounded away from 1 by some absolute positive epsilon, uniformly in the number of pencil variables and padding labels. No explicit numerical value of epsilon is asserted.

The original four-terminal exact obstruction and abstract rank-affine block identity are prior work of [AFTD OP-3677](https://rainwangphy.github.io/aftd-platform/blog/2026-12-15-op-3677/). We reconstruct that argument for completeness and transfer it to arbitrary isolated columns. The strict-gap result follows by a fixed four-dimensional perturbation and finite-dimensional polynomial compactness.

**Scope:** These results concern the reduction strategy, not the actual forest measure. No forest negative-correlation conjecture is disproved; no improved actual forest factor is claimed. Leake–Li's November 2026 4/3 factor and stronger component bound are explicitly credited. Approximate reductions outside the stated positive-output class and weaker graph-specific stability hypotheses are not excluded.

See paper.tex / paper.pdf and VERIFICATION.md. The proof is analytic; no numerical checker is needed.
