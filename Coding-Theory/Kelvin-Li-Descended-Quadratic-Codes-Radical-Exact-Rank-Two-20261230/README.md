# Descended quadratic codes: index elimination, radical reduction, and exact rank-two weights

This research note concerns the univariate quadratic-form codes studied in [Xiumei Li, arXiv:2612.41638v1](https://arxiv.org/abs/2612.41638), and their prime-field trace descents.

## Main results

- For every admissible multiplicative subgroup index $N$, all generalized Hamming weights are exactly $1/N$ times their full-group values. In fact the full-group descent is monomially equivalent to the $N$-fold coordinate repetition of the restricted descent.
- A weighted column model expresses the remaining problem as an extremum over additive subspaces. An exact radical reduction eliminates the quadratic kernel for the unprimed code; a one-dimensional optimization gives the corresponding reduction for the primed family.
- The entire unprimed hierarchy is explicitly evaluated for every positive essential rank at most two, covering anisotropic ranks one and two and split rank two, with arbitrary radical and every admissible index.
- Exact low and high levels are given generally for both families.

The formulas assume positive quadratic rank and injective parent message parametrization (automatic for nonzero $Q$ over $q>2$, or over $q=2$ with nonzero polar form). The excluded binary additive case is an elementary simplex/affine evaluation code with smaller actual dimension. No higher-rank or general primed-middle hierarchy is asserted.

## Credit and scope

The codes and descent are due to Xie–Ouyang–Mao (2023). Li's source determines the parent hierarchies, the prime-field descent hierarchy, and the full-group master identity; related bivariate descents are analyzed in [Li–Sha–Sun, arXiv:2512.14073v2](https://arxiv.org/abs/2512.14073). The index-scaling argument is a consequence of its subgroup lemma and classical projective repetition, and low levels follow classical minimum-distance averaging. The substantive additional work here is the exact univariate weighted geometry, radical transfer, and full unprimed rank-at-most-two formulas.

## Reproduction

Run the supplied standard-library Python 3 scripts separately:
```sh
python3 checker-core.py
python3 checker-split.py
```
They enumerate finite-field columns and additive RREF subspaces exactly; the suites have overlapping fixtures and their counts must not be summed. The proofs are analytic and do not depend on enumeration. See `manuscript.pdf`, `manuscript.tex`, and `VERIFICATION.md`.

Priority for the precise additional results is provisional and external peer review has not occurred.