# Tóth's integer lattice spanner weight gap: sharp finite-size order

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Complete candidate answer to Tóth 2024 Theorem 2 explicit open gap: W(n,ε)=Θ(n² min(n³,ε^-3/4)) for all n≥2, 0<ε≤1. New adaptive Farey skip routing matches Tóth prior lower. Analytic proof plus exact regression; no greedy or higher-dimensional lattice claim.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Exact finite regression checker](check-regression.js) · [Receipt](CHECK-RECEIPT.md); run `node check-regression.js`. The test is complementary to the analytic proof, not an exhaustive proof over all n and ε.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
