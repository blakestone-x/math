# Explicit left-Hammersley stationary law and infinite particle-index memory

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Aldous 2018 drift-jump stationary-law question: bounded-width determinant series for every finite block and certified Poisson truncation; discrete and continuous gaps and locations are not Markov of any finite order. Aldous–Diaconis 1993 gamma mixture, k=2 and qualitative coupling prior credited; explicit quantitative TV. v2 prose clarification only.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Exact finite permutation checker](check-permutations.js) · [receipt](CHECK-RECEIPT.md); `node check-permutations.js`, all permutations through n=9. The analytic theorem is not an extrapolation of these finite checks. Audit 2 includes the exact v2 editorial delta.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
