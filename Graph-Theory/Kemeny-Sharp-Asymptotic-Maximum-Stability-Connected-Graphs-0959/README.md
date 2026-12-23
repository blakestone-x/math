# Sharp asymptotic maximum of Kemeny's constant

**Status:** mathematically audited candidate theorem, two independent internal AI proofs reviewed. Not Lean-formalized or externally peer-reviewed. Priority remains provisional.

For every connected simple graph on n ≥ 2 vertices, with the ordinary non-lazy random walk, K(G) ≤ n³/54 + 6n^(5/2). Balanced barbell graphs give the known matching lower leading coefficient, so the global maximum is asymptotic to n³/54. Every sequence achieving that leading coefficient contains two almost-complete induced connected clusters of order n/3+o(n), whose cross-pair distances and effective resistances are uniformly n/3+o(n). A shortest connecting path covers almost all remaining vertices.

The proof gives the sharp leading coefficient and stability, not the exact finite maximizing graph or the conjectured O(n²) remainder. It credits the prior barbell-family lower bound and does not claim priority for that lower bound.

- [Manuscript PDF](paper.pdf) and [LaTeX source](paper.tex)
- [Independent exact audit](COLD-AUDIT.md) and [complementary referee audit](COMPLEMENTARY-AUDIT.md)
- [Prior art and scope](PRIOR-ART.md)
- [Source revision record](REVISION.md)
- [Checksums](SHA256SUMS)

Compile using standard pdfLaTeX (twice); no external data or computational dependencies are needed for the proof. Verify file integrity with `sha256sum -c SHA256SUMS`.
