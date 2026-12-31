# Complete mixed Gaussian and Poisson cutoff profiles for fixed-block exclusion

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact marked-overlap checker](verify.js)

Companion to the [sharp count-only separation and Gaussian profiles](https://github.com/blakestone-x/math/tree/bdb66b56186d49bd7bb5f42f3aedc76581029784/Probability/Kelvin-Chen-Fixed-Unequal-Block-Exclusion-Exact-Gaussian-Profiles-Sharp-Separation-20261231).

For symmetric exclusion on any fixed number of unequal macroscopic blocks, with differing within-block and between-block exchange speeds, we determine the full configuration profile at the slow cutoff. The microscopic and block modes combine in a way that depends on density and on the expected stationary overlap.

- **Dense:** the squared Gaussian shift is exactly (1−η²)A+η²/ρ, interpolating the block shift A and homogeneous microscopic shift 1/ρ.
- **Sparse, diverging overlap:** the Gaussian shift amplitude is A+R, where R is the microscopic chi-square amplitude.
- **Sparse, finite overlap:** the TV limit is a product-law distance between a slow Gaussian shift and a fast Poisson mean shift; chi-square remains an exponential in A+R.
- **Sparse, vanishing overlap:** a nonzero fast chi-square component can disappear entirely from TV. When that amplitude diverges, TV has a separate exact scale determined by surviving untouched initial sites.

The complete extreme-sparse TV limit is half the sum of the positive-overlap mass and the absolute difference of a Gaussian likelihood weighted by the probability of zero surviving untouched initial sites. This gives an exact TV-only separation threshold, allowing substantially faster inter-block mixing than the stricter chi-square separation criterion. All sparse infinite-amplitude cases are included.

The statements allow **arbitrary deterministic starting configurations**, including zero and saturated block proportions. The proofs combine exact harmonic eigenvalues, finite-population moments, Hermite and Charlier likelihood expansions, and conditional independence of untouched-site counts and slow block fluctuations in total variation.

Chen's original cutoff location/window result and the established homogeneous Bernoulli–Laplace Gaussian/Poisson/coupon-collector profiles are explicitly credited. The distinct contribution is the simultaneous microscopic/block geometry, unequal blocks, every initial allocation, and exact joint TV/chi-square asymptotics. Independent internal analytical audits passed; an exact rational marked-overlap checker confirms 165 cases. External review and publication priority remain provisional.
