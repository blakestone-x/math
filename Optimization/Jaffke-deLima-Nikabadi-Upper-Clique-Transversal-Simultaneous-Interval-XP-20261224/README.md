# Upper clique transversals: XP for simultaneous interval and bounded-leaf tree representations

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers XP direction of the 2026 Open Question 2, with weighted optimization and counting of inclusion-minimal clique transversals and a simultaneous subtree extension for supplied bounded-leaf host trees. W[1]-hardness versus FPT remains open. The source anticipated XP; prior interval and clique enumeration work explicitly credited. Bibliographic correction: saturation/maximal clique bound in Beisegel et al. current SWAT/arXiv version is Theorem 5.1, not Lemma 5.1.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Run `node checker.js` for exact interval/tree test comparisons. Verify packet integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source: `paper-layout.tex` adds geometry and line breaking only, with any explicit attribution correction noted below. Compile `pdflatex -jobname=paper paper-layout.tex` twice.

Bibliography-only change in PDF source: two references to Lemma 5.1 corrected to Theorem 5.1, as independently confirmed.
