# Universal Airy limit for mean-constrained nonnegative additive noise

For any fixed real signal Z of finite nonzero variance σ² whose negative part satisfies E[Z₋² log(2+Z₋)] < ∞, the least mutual information with its sum with independent nonnegative noise of mean at most m is asymptotic to

$$\frac{8\sigma^2|a_1|^3}{27m^2},$$

where a₁ is the largest negative zero of the Airy function Ai. Every asymptotically optimizing noise law, scaled by m, converges weakly and in first moments to the same mean-one Airy-square density. The theorem includes all bounded-below signals and all signals with some finite 2+η moment, discrete, singular or continuous, and arbitrary competing noise laws. Positive tails need no extra moment beyond the second. The proof establishes the requisite Gamma limit rather than interchanging a pointwise weak-signal approximation with optimization.

The paper also gives the exact asymptotic linear-penalty constant (2σ²)^(1/3)|a₁| and a finite-variance, unbounded-below counterexample for which the variance-only signed extension is false: limsup m² V_Z(m)=∞. The lower bound remains valid for general finite-variance signed signals. The one-sided logarithmic moment is sufficient, not asserted necessary. No finite-budget optimizer for general signals is asserted.

- [Manuscript](paper.tex)
- [Verification](VERIFICATION.md)

This is a structural generalization of the fixed-exponential entropy/Airy theorem. Classical weak-signal Fisher expansions (Ibragimov–Khas'minskii 1972, Prelov–van der Meulen 1993), Verdú's exponential saddle point, covariance-constrained worst-noise theory, and the Airy spectral variational problem are explicitly credited.

Multiple independent internal analytic reviews passed. No external peer review or exhaustive priority claim.

