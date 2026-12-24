# Optimal exponent for convex outer approximation with arbitrary adaptive norms

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate answers arXiv2605.14324v2 §7(i),(ii) and convergence aspect of (iv): arbitrary uniformly equivalent adapted norms, nonsmooth endpoints, γ-far selection and batch cuts, Euclidean error O(k^{-2/(q−1)}). SPD single-cut prior credited, no sharp norm-dependence or optimal adaptive strategy claim. Literal H-sequence requires source supporting-halfspace initialization.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.

- [v2 prose delta audit](DELTA-AUDIT.md), H-sequence initialization qualification only.
