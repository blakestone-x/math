# Near-linear sparse Theta-spanner algorithm with optimal unit-cube weight

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate affirmative answer to Tóth 2024 §7 adaptation option: deterministic O_{d,ε}(n(1+log n)^{2d}) real-RAM graph construction, stretch 1+ε, optimal worst-case unit-cube weight order. Fixed polyhedral range minima and support-direction deficit, no radial nearest neighbor. Not identical SparseYao output or greedy approximation.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.

- [Local floating-point regression](check-local.js) (run `node check-local.js`; checks local geometric premises and margins only, not global graph enumeration or proof).
