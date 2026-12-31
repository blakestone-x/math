# Random substitutions with sharp quasipolynomial intermediate complexity

For every integer r≥2, an explicit family of finite constant-length random substitutions has

log p(n) = C (log n)^r + O((log n)^(r−1)),

where C is a positive explicitly adjustable constant. These have zero topological entropy and zero entropy dimension, but complexity grows faster than every polynomial.

The exact inflation counts satisfy a Pascal recurrence. A legal-root argument and a one-highest-type-block upper bound give the matching leading coefficient in the actual two-sided subshift. This supplies sharp examples in the unit-active-radius regime of the general entropy-dimension theorem.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Technical verification](VERIFICATION.md)

**Formal proof:** [Lean 4 exact source quasipolynomial asymptotic](Lean/README.md). The theorem counts actual words in the bi-infinite subshift and proves the exact positive leading coefficient with a uniform O((log n)^(r−1)) error inequality.
