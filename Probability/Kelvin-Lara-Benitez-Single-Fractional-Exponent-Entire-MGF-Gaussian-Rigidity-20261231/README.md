# Gaussian characterization from a single fractional absolute-sum profile

Fix any one exponent (0<p<2). If a law has **all exponential moments** and satisfies Cramér's characteristic-function condition, matching the Gaussian absolute moments of its iid partial sums forces it to be Gaussian. Symmetry is not needed.

The key new argument turns the [preceding exact inverse-MGF identity](https://github.com/blakestone-x/math/tree/939d1d18e448be8f57421dc0fa1ef10cf2a1e95a/Probability/LaraBenitez-GaussianAbsoluteSum-AnalyticInverseMGFConstraint-ArithmeticExclusion-20261230) into a zero-free theorem. A complex zero of the entire mgf would force another zero through the continued inverse-branch partner. The partner approaches that zero logarithmically while the original approaches algebraically, contradicting equality of the two mgf values. The existing subGaussian growth bound and zero-freeness imply the mgf is Gaussian.

More strongly, every non-Gaussian centered unit-variance law in this class has a normalized discrepancy asymptotic to c n^(-j), for some nonzero c and integer j≥1. Thus infinitely many exact matches or superpolynomial closeness along a subsequence already force Gaussianity.

This rules out all absolutely continuous examples with all exponential moments, not all absolutely continuous laws or all laws having merely finite ordinary moments. It does not contradict the atomic examples in Lara Benitez or He.

- [Manuscript](manuscript.pdf) ([TeX source](manuscript.tex))
- [Verification](VERIFICATION.md)
- [Lara Benitez, arXiv:2612.20988v1](https://arxiv.org/abs/2612.20988)
- [Preceding two-exponent characterization](https://github.com/blakestone-x/math/tree/939d1d18e448be8f57421dc0fa1ef10cf2a1e95a/Probability/LaraBenitez-GaussianAbsoluteSum-NonID-MomentRigidity-TwoFractionalExponents-20261230)
