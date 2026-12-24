# Linear sparse fixed-accuracy oracle algorithm for all-dimensional partial planted matching

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

All-d extension of source d=1 capped local linear-time algorithm (Theorem 2.4 footnote 2, explicitly credited). Deterministic per-input sparse arithmetic work for fixed accuracy and bounded windows, limiting posterior weights; not exact all-root output, bit complexity or perfect matching.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [v2 prior credit delta](DELTA-AUDIT.md). The proof's companion cross-reference to concentration denotes companion §4 (not §5); underlying theorem unchanged.
- [Audited locality companion](https://github.com/blakestone-x/math/tree/b4352f1a71b06cfa5da08dc03783f6c279060a92/Probability/Fan-Wee-Yang-All-Dimensional-Partial-Planted-Matching-Locality-20261224)

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
