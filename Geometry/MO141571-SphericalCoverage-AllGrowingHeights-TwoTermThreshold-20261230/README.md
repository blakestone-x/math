# The two-term full-coverage threshold for random spherical caps

For independent uniform points on the unit sphere, write `S_d(t)` for a cap's normalized area, `lambda=n S_d(t)`, and `kappa=t sqrt(d/(1-t^2))`. Whenever `kappa -> infinity`, the transition from noncoverage to full coverage lies at

`lambda = (d-1)(log kappa + log log kappa) + O(d)`,

with an absolute error constant. This includes fixed heights, arbitrarily slowly growing standardized heights, and heights approaching one arbitrarily fast. For fixed height the threshold is `(d/2) log d + d log log d + O_t(d)`.

The proof combines the earlier exact facet formula with a weighted second moment whose polynomial tilt cancels the first angular harmonic exactly. This addresses the asymptotic fixed-radius containment question [MathOverflow 141571](https://mathoverflow.net/questions/141571). The Gaussian negative-perceptron leading double-limit threshold and weighted second-moment method of Montanari–Zhong–Zhou are prior work. Bounded standardized heights and an exact limiting distribution are not addressed.

[Manuscript (PDF)](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

