# Ohsaka–Matsuoka Q4: a representation-specific exact-output obstruction on treewidth-one SPD kernels

**Status:** two independent internal mathematical audits passed; not externally peer-reviewed or Lean-verified. Priority provisional.

For every fixed positive noninteger rational exponent p=a/b, an explicit family of positive definite integer matrices with star support (treewidth one) has fractional determinant-power normalizers whose algebraic degree grows doubly exponentially in the matrix dimension. This rules out polynomial-time exact output (and hence treewidth-only FPT) in the explicitly listed minimal/annihilating polynomial, explicit sparse exponent, and ordinary algebraic-expression or arithmetic-circuit representation models. The precise claims and their assumptions are in the paper.

- [Paper PDF](paper.pdf) · [Exact audited Markdown](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-predual.md) · [Cold audit 2](audit-geometry.md)
- [Original Q4](https://arxiv.org/abs/2111.14148) and source §2.4

The original rational RAM model does not specify arbitrary fractional exact-output formats. This theorem is a **representation-specific obstruction**, not hardness of numerical approximation at bounded treewidth or impossibility of every conceivable compressed representation. No unconditional claim that source Q4 is false in all interpretations.
