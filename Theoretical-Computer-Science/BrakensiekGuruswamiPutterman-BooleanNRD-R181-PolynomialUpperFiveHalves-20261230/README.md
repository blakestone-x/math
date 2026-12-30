# Polynomial improvement for Boolean predicate R181

**Status:** independently audited partial theorem, not a complete classification.

The last unresolved predicate in Brakensiek–Guruswami–Putterman's CP 2026 classification of 400 Boolean arity-four predicates was R181, for which their bounds are Ω(n²) and O(n³). This note improves the upper bound to **O(n^(5/2))**, including general ordered instances with repeated variables. The exact asymptotic order remains open.

The proof separates a conditional relaxation into singleton and repeated first-three-coordinate triples. A real pair-product identity gives sparse equations whose column codegrees are bounded even in the repeated case, after taking label differences. An elementary Gram rank estimate and an exact standard-basis factorization finish the proof.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Exhaustive finite diagnostic](verify.py) and [output](checker.log)

The manuscript also records a weaker, direct link reduction to the source's earlier R299 bound. The design-matrix/rank antecedents and source result are credited explicitly. AI-assisted research; independent expert review is welcome. No claim of a full resolution or first general sparse-rank method is made.
