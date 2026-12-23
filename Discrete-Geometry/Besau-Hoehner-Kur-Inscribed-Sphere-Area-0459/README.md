# Sharp inscribed surface-area approximation of the three-dimensional ball

**Status:** complete proof of the dimension-three inscribed vertex-count surface-area limit case of Besau–Hoehner–Kur (Remark 2.1 after Equation 6). Claim-first independent mathematical audit passed. Not external peer review or a Lean formalization.

If S_N is the largest surface area of a convex polytope with at most N vertices contained in the unit 3-ball, this paper proves

    N (4π − S_N) = 20π²/(3√3) + O(N^(-1/3)).

Equivalently, the normalized second intrinsic volume deficit tends to 10π²/(3√3), because V₂ is half the surface area. The theorem is for all large integer vertex budgets, not a subsequence.

The constant itself was known from the classical upper bound and virtual model. The new contribution is sharp attainment by actual convex polytopes, with a quantitative error estimate, using triangular-lattice patches, strict supporting-cap tests and a global seam-area error.

- [PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior art and scope](PRIOR-ART.md)
- [Independent internal audit](AUDIT.md)

This does not claim the unrestricted, facet-count or higher-dimensional intrinsic-volume limit cases.

