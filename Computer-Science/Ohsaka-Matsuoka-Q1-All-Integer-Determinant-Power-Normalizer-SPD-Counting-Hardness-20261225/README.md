# Ohsaka–Matsuoka Q1: exact counting hardness for every integer DPP exponent

**Status:** two independent internal cold mathematical audits passed, plus separate exact modular tests and director reconstruction. This is not Lean-verified or externally peer-reviewed. Priority remains provisional.

For each fixed integer p ≥ 2, evaluating the exponentiated determinant partition function Z_p(A) exactly is #P-complete (polynomial-time Turing reductions), even when the input is a symmetric positive definite integer matrix with strictly positive entries and strict row diagonal dominance. Exact hardness persists for rational symmetric kernels arbitrarily near the identity and for 0 < A < I in the Loewner order. The p = 1 case is polynomial time. The p = 2 case was known through Gurvits/Barvinok; this proof covers the explicitly open p = 3, all larger odd integers, and strengthens prior even-exponent hardness results.

This answers the integer-exponent portion of [Ohsaka–Matsuoka Q1, section 9](https://arxiv.org/abs/2111.14148). It **does not** address fractional p (including p = 1.1), approximation or modular hardness. No practical inference speed claim follows.

- [Paper PDF](paper.pdf) · [Typeset LaTeX](paper.tex) · [Exact audited manuscript](manuscript.md)
- [Independent audit 1](audit-predual.md) · [Independent audit 2 and exact test records](audit-taranenko.md)
- [Earlier p = 2 hardness, Barvinok citing Gurvits](https://arxiv.org/abs/1806.05105v2)

The reduction uses paired symmetric selector gadgets, a root-of-unity phase filter on each edge, exact nonvanishing local factors and polynomial interpolation into the promised domain. All matrix queries are real symmetric positive definite; the complex root is only an exact post-interpolation specialization. The audit independently enumerates local and global gadget determinants modulo 97.
