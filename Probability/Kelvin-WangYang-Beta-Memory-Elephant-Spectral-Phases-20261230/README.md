# Exact spectral phases and variance singularities for beta-memory elephant random walks

An exact classification of roots in the closed diffusive half-plane for beta-memory elephant random walks. Covers every single beta density with first parameter greater than 1/2, second parameter positive, and finite products of independent beta variables with each second parameter at least one.

**Source:** Shaochen Wang and Guangyu Yang, [Sampling densities and functional limits for elephant random walks](https://arxiv.org/abs/2612.41078v1), Theorem 2.2, equations (2.9), (2.13), and §3.3. Their positive threshold, single-beta second shape at most 2, and repeated-uniform first thresholds are prior. This manuscript resolves the remaining negative spectral check for second shape greater than 2, classifies every root and crossing for the stated products, and derives the sharp variance divergence and fixed-first-shape large-second-shape threshold asymptotic.

The root count is obtained from a strictly monotone unwrapped gamma-ratio phase. Every root is simple, and boundary equality is handled analytically. The variance calculation uses the source's Gaussian Volterra diffusion theorem; no critical/supercritical limit law or arbitrary fractional-product extension is claimed.

Two nonauthor internal analytic reviews passed. Diagnostic code compares exact rational Routh counts to high-precision threshold predictions; the latter are not interval-certified.

- `manuscript.tex`: standalone proof and references.
- `manuscript.pdf`: compiled manuscript.
- `checker.py`: original diagnostic script (Python 3, mpmath).
- `VERIFICATION.md`: review and reproducibility details.

No external peer review or unconditional priority claim.
