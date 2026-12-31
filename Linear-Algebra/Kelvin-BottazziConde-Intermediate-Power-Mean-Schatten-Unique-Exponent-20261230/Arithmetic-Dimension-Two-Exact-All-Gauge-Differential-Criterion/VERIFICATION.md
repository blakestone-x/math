# Verification and reproducibility

Two independent nonauthor analytical reviewers (prior-recovery and near-term independent) passed the full theorem. They checked the source gauge-generalized Hessian calculation, degenerate derivative cases, elimination of the auxiliary parameter, measure-zero transfer by submersion, and the almost-everywhere-to-global convexity argument. The proof requires only convexity and almost-everywhere second-order Peano expansions of the scalar gauge; no unproved smoothness assumption is used.

## Exact checkers

- `check-hessian.py`: independent derivative construction from quaternion columns and the Euclidean norm reproduces 28 independent Hessian coefficients and all three Schur residual entries by exact symbolic reduction. Actual replay output: `bad [] checks 28`, `schur [] checks 3`.
- `check-factorization.py`: exact symbolic verification of determinant factorization and the two worst-boundary simplifications. Actual replay output: `PASS: determinant factorization, first inequality, second worst-boundary identity`.
- `check-independent.js`: independent rational exact diagnostic of 375 determinant substitutions. Actual replay output: `{ cnt: 375, bad: 0 }`.

Run with Python and SymPy, then Node.js:
```
python check-hessian.py
python check-factorization.py
node check-independent.js
```

These diagnostics support the algebra and do not substitute for the general analytic proof.

## Source and scope
Direct [Bottazzi–Conde arXiv:2612.45539v1](https://arxiv.org/html/2612.45539v1), Lemma 4.8 proves the specialized Schatten Hessian conditions and Theorem 4.9 gives the exact arithmetic Schatten interval. Both are credited. The new result is a criterion for every symmetric gauge, including nonsmooth gauges, reduced to two explicit inequalities in one variable. Current canonical source scope and recursive archive, rolling 90-day and older exact queries and relevant proof registries were checked; no same-scope result located, not absolute priority guarantee. Related arithmetic and superquadratic higher-dimensional rigidity papers remain distinct companions.

## Build
Standalone manuscript compiled twice, five pages, no final warning or overfull box; all five rendered pages visually inspected. No claim of external peer review or machine formalization.


Publisher independently compiled the manuscript twice and inspected all pages; this is typesetting verification, not formal mathematical proof.

Publisher replayed all three exact checkers with the same outputs; overlapping repeated checks not added.
