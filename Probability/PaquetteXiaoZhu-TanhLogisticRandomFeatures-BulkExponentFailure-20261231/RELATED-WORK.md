# Source and exact dependency

This note uses the angle-selection and Hermite Gram mechanism of Blake Stone, [The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance](https://github.com/blakestone-x/math/tree/efcf50f3616c5709907c4f65315b2fdbbba4292b/Probability/PaquetteXiaoZhu-NonpolynomialRandomFeatures-SharpLogarithmicBulkSpectralLaw-20261231), exact parent MD SHA256 2c667f2f5427555bf17e9f95e1a45639b3ac80767a3545ce0666b5640982d155.

- Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, [Power-Law Spectrum of the Random Feature Model](https://arxiv.org/abs/2603.14578v2), November 19, 2026, §2.1/Open Question 1/Appendix H; [author 2026 notes](https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html) explicitly pose the ReLU/tanh extension.
- John P. Boyd, [Asymptotic coefficients of Hermite function series](https://doi.org/10.1016/0021-9991(84)90124-4), JCP 54, 382–410 (1984), classical root-exponential Hermite coefficient scale.
- Abhishek Panigrahi, Abhishek Shetty and Navin Goyal, [Effect of Activation Functions on the Training of Overparametrized Neural Nets](https://openreview.net/pdf?id=rkgfdeBYvH), ICLR 2020, Appendix I, related tanh derivative coefficient and Gram methodology in a different neural training kernel.
- MathOverflow [331188](https://mathoverflow.net/questions/331188/hermite-transform-of-tanh) and [342097](https://mathoverflow.net/questions/342097/lower-bound-on-coefficients-in-hermite-transform-of-tanh), and the latter's [December 12, 2026 Left to Solve candidate](https://lefttosolve.com/p/mo-342097).

The new scope is the bulk power exponent −1 for unshifted tanh/logistic under power-law Gaussian input exponent 1<α<2, raw or centered Gram, using compact-variance Hermite estimates and a relative Gram normalization. No first Hermite coefficient result, matching stretched-log upper, α≥2, least-eigenvalue/head law, or trained-network result is claimed.
