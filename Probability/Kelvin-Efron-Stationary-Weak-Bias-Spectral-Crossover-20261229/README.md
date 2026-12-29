# Weak-bias spectral crossover for stationary Efron randomization

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Sharp stationary finite-window covariance eigenvalue behavior for the Efron biased-coin design as the bias δ=2p−1 approaches zero, including arbitrary rates and every fixed descending eigenvalue rank.

In the critical/subcritical regime mδ²→κ∈[0,∞), the appropriately rescaled eigenvalue gaps converge to the compact zero-exterior nonlocal operator with Fourier multiplier Kκ(ξ)=½(Re√(κ−2iξ)−√κ); κ=0 gives a half-power fractional symbol. If mδ²→∞ while δ→0, the rescaled eigenvalue gaps converge to π²j²/4.

The proof uses the exact Catalan symbol and a recovery filter that controls the opposite-frequency singularity, even for superexponentially small positive bias. [Li–Deng, arXiv:2612.43321v1](https://arxiv.org/abs/2612.43321) fixed-bias result and classical model credited. Two independent audits passed. Run `node checker.js` for exact rational diagnostics. No growing rank or unified uniform remainder claimed.