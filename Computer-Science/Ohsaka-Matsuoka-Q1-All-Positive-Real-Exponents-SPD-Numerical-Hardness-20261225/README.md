# Ohsaka–Matsuoka Q1: all positive real determinant-power exponents

**Status:** candidate complete classification of the positive-exponent numerical Q1 in the stated oracle model. Two fresh independent cold mathematical audits and an additional reviewer with disclosed conceptual contribution passed; director reconstruction also passed. Not externally peer-reviewed or Lean-verified. Priority provisional.

For every fixed real exponent p > 0 other than p = 1, evaluating the determinant-power normalizer to polynomially requested binary precision is #P-hard, and even fixed unit **absolute** error is #P-hard on strictly positive, strictly diagonally dominant symmetric positive definite integer matrices. p = 1 is exactly computable in polynomial time. Precision hardness persists for rational SPD kernels near identity or with 0 < A < I.

This is the positive-real-exponent answer to [Ohsaka–Matsuoka Q1](https://arxiv.org/abs/2111.14148), in an explicit oracle-relative numerical model, including the source's p = 3 and p = 1.1 and irrational exponents. The fixed exponent is calibrated using scalar queries to the same oracle, so its digits are not assumed as free input. The proof is a polynomial-bit Turing reduction with final integer rounding. It does **not** establish fixed-factor relative approximation hardness, ordinary #P-membership for noninteger outputs, or hardness for symbolic exact-output representations that cannot provide numerical precision efficiently. On bounded rational domains only the precision statement is made.

- [Paper PDF](paper.pdf) · [Typeset LaTeX](paper.tex) · [Exact audited manuscript](manuscript.md)
- [Independent cold audit 1](audit-jb.md) · [Independent cold audit 2](audit-taranenko2.md) · [Additional review with disclosed contribution](audit-taranenko3.md)
- [Positive rational exponent companion and standalone checker](../Ohsaka-Matsuoka-Q1-All-Positive-Rational-Exponents-SPD-Precision-Hardness-20261225/README.md)
- [Integer exact #P-completeness companion](../Ohsaka-Matsuoka-Q1-All-Integer-Determinant-Power-Normalizer-SPD-Counting-Hardness-20261225/README.md)

The earlier p=2 hardness (Gurvits/Barvinok), directed fermionant hardness (Mertens–Moore for parameters >2 via directed planar medial line graphs, and symmetric planar parity at 2), and prior relative approximation work are credited. The rational and integer companions establish earlier subcases or distinct exact-output statements; do not count them as multiple independent resolutions of Q1.
