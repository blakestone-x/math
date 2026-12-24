# Secluded forbidden-subgraph deletion: connected-family dichotomy

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Determines polynomial-time versus NP-complete cases for every fixed finite connected forbidden family; more broadly gives NP-completeness whenever every forbidden member has maximum degree at least two, and additional classes via a private-leaf expansion criterion. Arbitrary disconnected families containing matchings or isolates are not fully classified.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Run `node checker.js` for the exact local star-forest good-copy check. Verify packet integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source `paper-layout.tex` adds paragraph line-break flexibility only. Compile twice with `pdflatex -jobname=paper paper-layout.tex`.
