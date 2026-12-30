# Verification

Two independent analytical reviews passed the complete scope: support erasure and exact projection limit, cube odds consistency and finite polynomial test, component rigidity and independence, degree-two Ising field condition, high-clique ratio factorization and common signed slopes, sharp K4 exception. Additional prior directly checked: Wermuth–Marchetti arXiv:1704.01649 Proposition 3, Eq. (8), Appendix B (zero-field Ising regression criterion); Lu–Sun arXiv:2502.20227v1 §5/5.4 (count-valued conditional means); Marchetti–Wermuth arXiv:1510.09072 Proposition 2.5 (ordered triangular zero-intercept). No external peer review claimed.

## Reproducible diagnostics

Run `python3 checker.py` and `python3 independent_cube_checker.py` with standard Python.

Author checker: actual exit 0, 7 compatible models, 400 states, 7,558 forbidden Walsh coefficients, 600 compressed-versus-full random rational comparisons. Includes signed clique sizes 5–7, exceptional K4, path, cycle and disconnected graph.

Independent checker: actual exit 0:
```
4 15625 457 15168 0
5 1024 32 992 0
```
Columns are dimension, candidates, compatible, incompatible, positivity-skipped. This checker uses Fraction arithmetic, direct spanning-cube reconstruction, all upward odds edges, and block finite differences instead of the author's polynomial compatibility test. Every compatible case satisfies graph and applicable signed-clique conditions, and all tested conditional monomial degree bounds. Counts are separate diagnostics, not aggregated as distinct laws. They are not used in the proofs.
