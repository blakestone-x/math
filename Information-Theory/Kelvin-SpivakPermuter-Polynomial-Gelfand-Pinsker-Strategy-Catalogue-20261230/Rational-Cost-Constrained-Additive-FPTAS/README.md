# Rational cost-constrained additive approximation for Gelfand–Pinsker optimization

For fixed output alphabet size and number of expected-cost coordinates, rational channel data with arbitrary rational affine expected-cost constraints admit a deterministic additive-ε algorithm polynomial in input bit length and 1/ε. It detects infeasibility exactly and otherwise returns a rational exactly feasible conditional strategy law and additive estimate.

This builds on the [preceding polynomial common-normal strategy catalogue](https://github.com/blakestone-x/math/tree/ce618d15ef70468ff0c80aec980e80e3da6b078e/Information-Theory/Kelvin-SpivakPermuter-Polynomial-Gelfand-Pinsker-Strategy-Catalogue-20261230). Active-coordinate smoothing avoids inverse tiny-probability dependence, and classical exact rational convex QP plus a fixed-face determinant argument controls projection bit growth. No relative approximation, exact transcendental solution, nonlinear cost constraint, operational coding theorem, or computational benchmark is claimed.

[Compiled proof](manuscript.pdf) ([TeX](manuscript.tex)) · [Verification](VERIFICATION.md).
