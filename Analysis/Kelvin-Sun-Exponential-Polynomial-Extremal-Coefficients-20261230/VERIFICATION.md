# Verification

30 December 2026. Two independent nonauthor analytic audits passed the exact polynomial-saddle theorem. The source is Jihua Sun, arXiv:2612.46316v1, only version submitted 29 December 2026 09:56:41 UTC. Source Proposition 6.10 supplies the affine exponential result with stronger error and phase-sensitive criterion; Theorem 6.5 supplies the prior linear output-window analysis and compound Poisson method.

Both checks independently verified the reproducing kernel normalization, unique saddle, exact negative-binomial moments, compound Poisson mean and raw second cumulant, polynomial growth scales, near-deficit norm and weighted coefficient bounds, uniform characteristic-function gap and third-order expansion, Gaussian-dominated inner integral and exponential outer tails, and uniform lattice Fourier inversion. They checked both directions of the positive-coefficient near-extremizer criterion and the coefficientwise modulus majorization for the supremum over complex functions. The explicit phase counterexample was derived in the second audit and independently checked: multiplication by $e^{i\pi/m}$ for the monomial case gives zero absolute-coefficient deficit yet exponentially negligible coefficient ratio.

No numerical tests were necessary or performed. No Lean theorem or external referee acceptance claimed.

## Prior art

Source-ID and semantic searches, including the preceding rolling ninety days and older terminology for exponential-polynomial composition, Hardy/Bergman extremal coefficients, and saddle estimates, found no matching fixed polynomial result. Classical compound Poisson Fourier local limit methods, normalized reproducing kernels and negative-binomial formulas are prior; source linear exponential result is explicitly credited. Priority provisional.

Scope: fixed finite degree polynomial with nonnegative coefficients, fixed radius and fixed $\beta>0$; exact asymptotic leading constant, supremum over complex coefficients and stability only for coefficientwise-positive sequences. No arbitrary entire polynomial substitution, arbitrary complex phase classification, optimal finite-$n$ extremizer, output windows, or improved affine error term.