# Exactly which functions admit nonnegative unbiased mean estimators?

**Status:** candidate full disproof and characterization of Jacob–Thiéry's 2015 half-line f-factory conjecture, independently checked by a claim-first mathematical reviewer and the director. Novelty remains provisional, not externally peer-reviewed or Lean-formalized.

The source Annals of Statistics paper (DOI 10.1214/15-AOS1311, arXiv:1309.6473, §3.1) conjectured that nonnegative unbiased estimation from arbitrary nonnegative finite-mean iid inputs was possible only for nonnegative-coefficient power series. A simple counterexample estimates 1−exp(−E X) with an expected two input samples, using a random Poisson truncation and nested thinning. This bounded nonconstant function cannot have such a power series. Beyond the disproof, the theorem gives an exact characterization for half-lines and finite-dimensional nonnegative orthants, and a lower-semicontinuous characterization for compact boxes.

The original paper's monotonicity argument, stopping-word argument, positive exponential construction, and closure under countable nonnegative sums by random truncation are credited as prior. The new candidate is the explicit complement counterexample and precise classification by lower semicontinuity, monotonicity where necessary and support/face polynomial bounds. Measurable existence model only; no oracle-free implementation for arbitrary noncomputable f, finite estimator variance or computational efficiency promise.

- [Exact audited manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Independent mathematical audit](audit-taranenko.md)
- [Director proof/source audit](audit-director.md)
- Reproduce numerical and exact regressions: `python check.py`.

Additional adjacent prior: Paes Leme–Schneider, [Multiparameter Bernoulli Factories](https://arxiv.org/abs/2202.07216), gives a characterization in the bounded Bernoulli-output multivariate setting. The present theorem allows unbounded nonnegative output and lower-semicontinuous targets, so the distinction matters. Standard Bernstein difference/randomization constructions, including Akahira et al. (1992), are also not claimed as new.

More precisely, Paes Leme–Schneider Theorem 3.2 and Lemma 3.7 already use the exact face-monomial form for both f and 1−f and a positive residual recursion to nonnegative polynomial sums for continuous bounded Bernoulli output. Those structural ingredients are prior; the contribution here is the one-sided lower-semicontinuous characterization for finite but unbounded nonnegative output, the unbounded input half-line and orthant construction via clipped means, and the explicit counterexample to the 2015 conjecture.

[Third independent proof audit](audit-recovery.md) confirms the explicit Poisson disproof and general mathematical proof. As that audit notes, the continuous compact-box face condition follows from Paes Leme–Schneider by scaling, and general lower-semicontinuous existence on compact boxes can also be deduced through positive differences using that prior plus countable summation. The additional finite expected input-cost guarantee, arbitrary unbounded half-line/orthant inputs, and explicit negative answer to the 2015 conjecture remain distinct contributions. Their Lemma 3.3 explicitly establishes the face-monomial criterion.
