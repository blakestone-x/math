# A degree-independent multiplicity obstruction for Lehmer Borwein multiples

No signed-ternary power series with constant coefficient 1 has a sixth-order zero anywhere on [0.8501,0.8502]. Since this interval contains the reciprocal of Lehmer's Salem root, the maximum root multiplicity in Borwein polynomials is either four or five, with four guaranteed by the classical Bombieri–Vaaler theorem.

An explicit continuous-coefficient degree-100 polynomial has a sixfold zero at the same algebraic root while every nonconstant coefficient has magnitude less than 0.889. The obstruction is genuinely discrete, not a continuous coefficient inequality.

- [Manuscript](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact certificate](certificate.json)
- [Verifier](check.py)
- [Verifier output](check.out)
- [Verification](VERIFICATION.md)

The source is [El Otmani–Idris–Sac-Épée, arXiv:2611.18323](https://arxiv.org/abs/2611.18323). Earlier continuous multiple-root theory and height-one existence are credited. The fifth-power question remains open in this work.

[Lean formalization of the complete finite numerical certificate](Lean/ExactCertificate/README.md).
