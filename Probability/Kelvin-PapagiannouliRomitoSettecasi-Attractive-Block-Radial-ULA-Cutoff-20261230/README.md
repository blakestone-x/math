# Deterministic-start cutoff for attractive block-radial unadjusted Langevin algorithms

This manuscript proves a nonlinear subclass of Conjecture 5.1 in [Papagiannouli–Romito–Settecasi, arXiv:2612.45645v1](https://arxiv.org/abs/2612.45645).

For a smooth strongly convex potential depending on the radii of any orthogonal block decomposition, suppose mixed radial derivatives between distinct blocks are nonpositive. Then the unadjusted Langevin chain, with step size h≤1/(2β), exhibits total-variation cutoff from every deterministic start if its condition number κ=β/α=o(log d).

This covers globally radial nonlinear models, arbitrary products of even one-dimensional factors, products of radial blocks, and genuinely interacting attractive block-radial potentials. Both the number and dimensions of the blocks can vary arbitrarily. The result concerns the actual biased ULA invariant distribution, not the continuous-time target.

The proof retains a quantitative stationary energy deficit via a monotone radial coupling, and uses reflection dominance for arbitrary-start mean separation. Combining two tests gives TV→1 at floor(log d/(32βh)), uniformly over starts. The source's mixing-window theorem then yields cutoff. No optimal cutoff location/profile or full arbitrary-potential conjecture is claimed, and no projected or stochastic-gradient algorithm result is asserted.

The Gaussian, quasi-isotropic and sufficiently remote-start cases, the mixing-window theorem and Poincaré/test mechanism are source prior. Classical stochastic ordering of noncentral Gaussian norms is credited. Broader continuous-time curved-diffusion and proximal-sampler results are distinguished.

Two independent internal mathematical reviews passed. External specialist review and priority remain open. [Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md).

## Companion: arbitrary blocks and nonseparable force perturbations

[Full proof and verification](Arbitrary-Blocks-Nonseparable-Force-Perturbations/README.md). A distinct perturbative class establishes cutoff to the actual biased invariant without requiring global attraction. The full general conjecture remains outside scope.
