# Saffari–Vaughan's all-threshold logarithmic-power obstruction

An affirmative solution of [Forgotten open questions II, Question 7(3)](https://hexagonmath.org/pdf/2612.08091v1), extending Saffari and Vaughan's explicit 1977 conjectural extension.

For every fixed positive power u and every interior threshold α, the fraction of integers s ≤ (log n)^u with fractional part {n/s} below α fails to converge. The same holds for the logarithmically weighted statistic.

More precisely, subsequences attain explicit mixtures of Lebesgue measure with an atom at either endpoint, weighted by Dickman's smooth-number function ρ(u) for the ordinary empirical measure, or its integral mean η(u) for logarithmic weighting. A continuum of other such mixtures is exhibited.

For an arbitrary nondecreasing unbounded cutoff p(n)=o(n), convergence at even one interior threshold requires log p(n)/log log n → ∞. The corresponding necessary lower/upper oscillation bounds are explicit in the finite liminf of that ratio.

The original sufficiency question remains open. These are attained subsequential laws and obstruction bounds, not a classification of all limit laws or exact global extremes.

[Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

## Formal arithmetic component

[Lean 4 residue averaging and covariance](Lean/ResidueAveraging/README.md).
