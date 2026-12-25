# Ohsaka–Matsuoka Q1: every positive rational exponent other than one

**Status:** three independent internal cold audits passed, plus director reconstruction and independently reproduced exact coefficient/subdivision regressions. Not externally peer-reviewed or Lean-verified. Priority provisional.

For every fixed positive rational exponent p ≠ 1 (including the explicitly requested 11/10), approximation of the determinant-power normalizer to a specified polynomial number of binary accuracy bits is #P-hard, even on symmetric positive definite integer matrices with all entries positive and strict diagonal dominance. Even unit **absolute** error is #P-hard on that class. Precision hardness also holds for rational SPD inputs near the identity or with 0 < A < I.

This answers all positive rational exponents in [Ohsaka–Matsuoka Q1](https://arxiv.org/abs/2111.14148v1) in a polynomial-bit numerical evaluation model. The earlier [integer exact #P-completeness result](../Ohsaka-Matsuoka-Q1-All-Integer-Determinant-Power-Normalizer-SPD-Counting-Hardness-20261225/README.md) is a companion, not a separate rational Q1 resolution. Fractional outputs are generally algebraic, so exact integer-valued #P-membership is not asserted. Arbitrary irrational exponents, fixed-factor relative approximation, other source questions and exact representations without efficient numerical extraction are not addressed here.

- [Paper PDF](paper.pdf) · [LaTeX](paper.tex) · [Exact clarified v2](manuscript.md) · [Original audited v1](v1-audited.md)
- [Audit 1](audit-jb.md) · [Audit 2](audit-taranenko3.md) · [Audit 3](audit-taranenko2.md)
- [Standalone exact modular checker](check.js), run with `node check.js`. Director replay passed 100 coefficient cases and four graph families (five subdivisions each).

The proof uses full-support determinant Taylor coefficients and an odd-subdivision reduction for the symmetric cycle-cover polynomial. Prior exact p=2 hardness (Gurvits/Barvinok), earlier directed fermionant results (including Mertens–Moore's directed planar medial **line-graph** construction for p>2 and undirected parity at p=2), and prior relative approximation results are credited. V2 fixes the output grid and attribution without changing mathematical content.
