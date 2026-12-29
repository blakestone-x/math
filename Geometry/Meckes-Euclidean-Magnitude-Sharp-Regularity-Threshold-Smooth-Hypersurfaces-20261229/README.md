# Sharp integer regularity threshold for Euclidean magnitude of smooth hypersurfaces

**Status:** both proofs independently reconstructed by two mathematical workers. Not externally peer reviewed and not Lean formalized; priority provisional. Substantial AI assistance.

For compact smooth two-sided embedded hypersurfaces without boundary in R^n, smooth normal displacements converging to zero in C^{ceil(n/2)} preserve magnitude. Combined with [our near-isometric sphere counterexamples](https://github.com/blakestone-x/math/tree/bb847b097a3b35fcf1b247685116738edb22b7e1/Geometry/Meckes-Euclidean-Magnitude-Convex-Flattening-and-Smooth-Near-Isometric-Spheres-20261229), this gives the exact integer regularity threshold for spheres for every n≥3.

More generally, all noncritical Hölder exponents are classified in this paper: continuity above exponent n/2; sphere counterexamples below. For even n the smooth endpoint is positive. At the time of this manuscript, the odd n=2m+1 C^{m,1/2} endpoint was open. **Update (29 December):** [the lacunary endpoint companion](../Meckes-Euclidean-Magnitude-Odd-Critical-Holder-Exact-Lacunary-Discontinuity-20261229/README.md) proves a strict gap at that exact endpoint. The settled critical contrast is positive for even n, negative on spheres for odd n. The proof uses standard Sobolev/RKHS magnitude, signed-scale trace extension, and endpoint inverse-diffeomorphism bounds. No assertion for arbitrary metrics or full-dimensional body class.

[Seven-page manuscript](manuscript.pdf) · [TeX](manuscript.tex) · [integer proof](integer-proof.md) · [fractional proof](fractional-proof.md) · [audit](audit.md).
