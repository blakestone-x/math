# The multivariate Hadamard quotient density dichotomy

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

For arbitrary complex polynomial-exponential multi-recurrences with torsion-free generated roots, a positive upper box density of integral quotient values forces the quotient itself to be a multi-recurrence. The alternative is zero density. This treats arbitrary sets of positive upper density, not merely independent Cartesian grids or fixed-coordinate slices.

The key steps are a uniform multi-recurrence zero-density estimate by elementary differencing, a positive-density cone localization of the Corvaja–Zannier Subspace Theorem argument, and a Lang–Weil/CRT sieve eliminating polynomial denominators. Torsion is handled separately on residue classes. This extends the earlier [Cartesian-grid theorem](../NairRout-Necer-MultivariateHadamardQuotient-ExactCartesianGridAndPositiveDensitySlices-20261230) and strengthens Nair–Rout's cofinite polynomial-clearing result, without claiming general nonrecognizable rational series or a quantitative density decay.

Classical Corvaja–Zannier, Lang–Weil, Chebotarev and the Subspace Theorem are essential credited inputs.

[Lean formalization](Lean/HadamardDifference/README.md): uniform quantitative univariate and multivariate polynomial-exponential zero counts, finite tensor slicing, and independence.
