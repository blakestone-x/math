# Periodic zero-dimensional persistence laws of separated self-similar samples

**Status:** exact manuscript passed two independent internal mathematical audits, including the original source scope. Novelty remains provisional; no external peer review or Lean verification.

Adams et al. [arXiv:1808.01079v4, §6.3](https://arxiv.org/abs/1808.01079) observed a periodic family of rescaled degree-zero persistence distributions for a separated Sierpiński triangle. This proof establishes an explicit Poisson-series limiting law, distinct phase limits precisely modulo powers of three under the stated triangle assumptions, and almost-sure uniform empirical CDF convergence. The hierarchical MST method extends to equidistributed equal-ratio self-similar measures under the specified gap condition. Earlier total-persistence oscillations are credited and distinguished. No higher-degree persistence or absolutely continuous sampling conjecture is claimed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

The supplemental exact cross-distance checker (`python check.py`) and its `REPLAY.txt` are not needed for the analytical proof. Build the PDF with `pdflatex -jobname=paper -interaction=nonstopmode -halt-on-error build-wrapper.tex` twice; the wrapper changes only the layout parameter, not the audited source.
