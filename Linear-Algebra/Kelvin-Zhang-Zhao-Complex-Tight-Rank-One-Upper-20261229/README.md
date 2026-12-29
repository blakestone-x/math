# The exact Zhang–Zhao four-matrix bound for complex tight rank-one frames

**Status:** independently internally audited theorem; not external peer review.

For rank-at-most-one PSD quadruples summing exactly to I, maximum of M=A(BC+CB)D+D(BC+CB)A at fixed S=A+D spectrum s≥t in dimension 2 is s(s−t)[s(1−s)+t(1−t)]/4. Dimension-wise constants n1 1/64, n2 prior mirror lower value now proved upper for complex full tight rank-one class, n3 1/27, n4 zero, n>4 impossible. No global/arbitrary rank d2 claim.

[Eriksson Dec20 AIRR v1](https://airr.science/papers/ARR-2026-0JEZEW1E9Q914RDM/versions/v1/): Theorem 1 already exact global coefficient, Theorem 2(b) already computes same mirror lower and optimized value, Theorem 3 already +1/27 witness. New scope is matching complex upper within stated tight rank-one class. Zhao arXiv:2612.13728 source, Zhang and Ercan related prior credited.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [verification](VERIFICATION.md) · [exact reproduction](check.py) · [output](check-output.txt). Additional [rational frame audit](audit-check.js) and [output](audit-check-output.txt). Python checker requires SymPy.

Run `python check.py`. Finite checks support, not establish, the mathematical argument.
