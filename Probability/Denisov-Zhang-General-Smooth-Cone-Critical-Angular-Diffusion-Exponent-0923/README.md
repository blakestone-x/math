# Spectral exit exponents for critically drifting Markov chains in smooth cones

**Blake Stone — December 23, 2026.**

A multidimensional discrete theorem in the direction identified by Denisov and Zhang, *Markov chains in the domain of attraction of Brownian motion in cones*, JTP 38 (2025), §1.1. It identifies the precise logarithmic escape and survival exponents for bounded-jump lattice Markov chains with inverse-radius angular drift and smoothly direction-dependent uniformly elliptic covariance, in a smooth cone of any dimension (d\ge2). The cone need not be convex.

The unique positive root (p_*) of the angular principal Dirichlet eigenvalue pencil governs the exit-time threshold: all moments of order (s<p_*/2) are finite at every starting point. The survival exponent is exactly (-p_*/2), and the radius-reaching exponent exactly (-p_*), from all sufficiently large starts at fixed positive angular depth. If all ordinary positive and negative coordinate steps have uniformly positive probabilities, the lower estimates extend to every sufficiently large interior start. Moments with (s>p_*/2) diverge at the same starts.

The proof combines strict geometric-mean convexity for the non-self-adjoint angular pencil, controlled annular movement, and discrete Lyapunov barriers. The continuum homogeneous cone exponent itself is a classical object; this work transfers it to a broad discrete family without requiring an invariance principle or a conditioned-path limit.

**Exact scope:** smooth coefficients and smooth genuine spherical domains with an open exterior, bounded ordinary jumps, weak fixed-step coordinate isotropy (stronger ordinary-step condition only for the near-boundary lower bound). No claim at the critical moment, no exact multiplicative survival equivalent, and no resolution of general harmonic-function asymptotics or conditioned diffusion limits. The planar thickened slit endpoint belongs to the separate planar results, not this theorem.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art assessment](PRIOR-ART.md)
- [Anisotropic planar companion](../MMW-Denisov-Zhang-Anisotropic-Angular-Drift-Covariance-Spectral-Exponent-0916)
- [Earlier isotropic planar companion](https://github.com/blakestone-x/math/tree/807ec84b01f397d88426be4bbdad277ce3595971/Probability/MMW-Denisov-Zhang-Angular-Critical-Drift-Spectral-Exponent-0909)
- [Wide-wedge polynomial-tail companion](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Probability/MacPhee-Menshikov-Wade-Wide-Wedge-Polynomial-Exit-Tail-0901)

Reproduce with `pdflatex paper.tex` twice on a standard TeX installation. This is an analytical proof, not a computer-assisted numerical certificate. Verify exact files with `sha256sum -c SHA256SUMS`. Internal independent mathematical review is not external peer review. Novelty assessment remains provisional.
