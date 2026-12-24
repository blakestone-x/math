# Reversible f-Critical Set: optimal quadratic runtime exponent

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Deterministic 2^{O(k²)} polynomial-input algorithm and matching ETH no 2^{o(k²)}poly, even strict threshold connected bipartite diameter-four instances. Improves source prior k^{O(k³)} upper and weaker runtime lower. Source one-step critical-set notion t≤1. He P005017 already proves kernel lower bound and support gadget; explicitly credited, no kernel novelty claim. Distinct max-set-size refinement for grouped SAT and capped residual-demand random separation algorithm.

- [PDF manuscript](paper.pdf) · [final LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen audited source](frozen-audited.tex) · [Source notation delta 1](DELTA-AUDIT-1.md) · [delta 2](DELTA-AUDIT-2.md).

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
