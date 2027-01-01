# Exact two moving comparisons remain necessary with first-column adaptation

This theorem answers the unrestricted, first-column-only moving-location question in the supplement to Elena Boguslavskaya's *Testing independence from one pair of paths*, arXiv:2612.50788v1, **negatively for its specified fixed-B randomized permutation-rank test**.

There is one explicit finite family of 24 dependent bivariate Lévy increment laws with identical full-support integer first and second marginals, both of infinite variance, such that every first-column-only adaptive single-frequency selector (even with auxiliary randomness independent of the data and all permutation/tie draws) fails consistency at one fixed family member along a subsequence. Combining this new lower bound with the source Theorem 5.2 upper bound gives an exact minimum uniform list size of **two**, even allowing first-column adaptation, at fixed duration δ, finite B, and 1/(B+1) ≤ α < 1.

The proof:
- Periodic Cauchy jumps give a finite same-marginal family whose hidden population frequency sets cover the entire torus.
- A regular heavy lattice floor controls conditional adaptive means by a summable weighted count bound.
- Lacunary discrete-Laplace jumps provide an all-frequency *empirical* variance lower bound along a common subsequence through singleton-pair concentration. Real-or-imaginary conditional permutation CLT remains valid even for arbitrarily tiny nonzero phases.
- Large-large hidden locations use the conditional mean bound. Ultrasmall second frequencies use an independent truncated-axis comparator; ultrasmall first frequencies use joint top-row total variation smoothing, reapplication of the selector, and an observed-only independent comparator with the common sample-mean correction controlled.
- A finite-family pigeonhole and conditional permutation lower tails force bounded-away-from-zero nonrejection probability.

Source Theorem 5.2 already uses continuous Cauchy cancellation and a Laplace-mixture noise law tailored to a prescribed deterministic subsequence. Those are explicitly credited; the new family is fixed before every selector. Earlier single-point inconsistency literature is adjacent and credited. No claim of other-test, growing-B, both-column-adaptive impossibility or quantitative finite-sample rates.

Prior immutable companion proofs:
- [Deterministic fourth-moment impossibility](https://github.com/blakestone-x/math/tree/2de7a1b2aec86661447bc7fabbddac05f23d86fb/Probability/Kelvin-Boguslavskaya-Vector-Block-Levy-Independence-Exact-Fourier-Budgets-Convex-Quotient-20270101/All-Deterministic-Moving-Single-Frequencies-Fourth-Moment-Inconsistency)
- [Positive first-column result, finite variance or nonatomic first marginal](https://github.com/blakestone-x/math/tree/3f012bae139de137999cda7e8d08202f73b5d684/Probability/Kelvin-Boguslavskaya-Vector-Block-Levy-Independence-Exact-Fourier-Budgets-Convex-Quotient-20270101/First-Column-Adaptive-Frequency-Finite-Variance-or-Nonatomic-Consistency)

The two positive subclasses are unaffected because the new counterexample has atomic, infinite-variance first marginal. The preceding private torus-interior and polynomial-localization lemmas are superseded by this full all-frequency argument and are not separate results.


[Compiled paper](paper.pdf).

Optional supplementary exact diagnostic: run `python checker.py`; it checks finite torus coverage and permutation projection identities, not the limiting theorem.
