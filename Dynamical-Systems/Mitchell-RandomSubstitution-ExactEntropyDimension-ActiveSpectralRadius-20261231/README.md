# Exact entropy dimension of constant-length random substitutions

For every finite constant-length random substitution, the complexity exponent is the logarithm (base substitution length k) of the largest Perron root among reproduction matrices restricted to letters that can reach a genuinely branching rule.

- If 1 < ρ < k, complexity is stretched exponential with exact power log_k ρ; the upper logarithm has at most a polylogarithmic multiplier.
- If ρ = 1, complexity has a quasipolynomial upper bound and entropy dimension zero.
- If ρ = 0, complexity is at most linear.
- If ρ = k, ordinary topological entropy is positive.

No primitivity, compatibility, recognizability or legal-source assumption is needed. The exponent is algebraically computable. This addresses the complexity-growth issue in Mitchell §5, independently of the prior entropy computation theorem.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Technical verification](VERIFICATION.md)

**Sharp dimension-zero family:** [Quasipolynomial intermediate growth with exact logarithmic-power asymptotics](../Mitchell-RandomSubstitution-QuasipolynomialIntermediateGrowth-SharpLogPowerFamilies-20261231/README.md), realizing every integer logarithmic power ≥2.
