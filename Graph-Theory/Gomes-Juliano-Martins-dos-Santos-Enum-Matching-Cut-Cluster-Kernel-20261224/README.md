# Matching Cut: polynomial-delay enumeration kernel for distance to cluster

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers the specific open problem in Gomes–Juliano–Martins–dos Santos (IPEC 2024) and later Komusiewicz–Majumdar: a polynomial-delay enumeration kernel for all matching-cut edge sets parameterized by vertex-deletion distance to cluster graphs, with O((k+1)^3) vertices and O((k+1)^6) edges. The compression and lifting cover disconnected graphs, empty matching cuts, unique nonempty fibers, avoidance of duplicate edge sets and polynomial delay. Previous decision kernels and other enumeration parameters credited. No claim for multiway cuts, min/max matching cuts or general FPE.

- [PDF manuscript](paper.pdf) · [exact LaTeX](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Exact checker](checker.js) · [replay results](REPLAY.md)

Run `node checker.js`; verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry/line breaking. Compile twice with `pdflatex -jobname=paper paper-layout.tex`.
