# Sharp ℓ₁ distortion and isometry for mixtures of partition diversities

**Status:** internally audited analytic theorem; no external peer review or formal verification.

A nonnegative finite mixture of partition diversities, each with at most m blocks, admits a pair-preserving ℓ₁ embedding of distortion at most m(m−1)/(2 floor(m²/4)). The bound is best possible in the class; exact isometry holds if and only if every positive-weight partition has at most two blocks, equivalently every triple satisfies the ℓ₁ half-perimeter identity. The proof also gives exact finite-support and approximate dimension bounds.

Bryant–Tupper's 2016 symmetric cut basis already gives the discrete-diversity endpoint ratio; their 2017 work explicitly clarifies that arbitrary partition diversities need not be ℓ₁. We credit both, and claim neither a newly discovered erratum nor first priority for the constant. The scope is transfer to arbitrary nonnegative mixtures, pair preservation and exact isometry criterion, not all diversities.

- [Complete manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and exact checker](VERIFICATION.md)
