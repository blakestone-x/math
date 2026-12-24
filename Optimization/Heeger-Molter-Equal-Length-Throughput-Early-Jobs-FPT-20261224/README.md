# Fixed-parameter tractability of weighted equal-length parallel-machine throughput by the number of early jobs

**Status:** exact manuscript passed three independent internal mathematical audits, with independent finite replays. Priority remains provisional; no external peer review or Lean verification.

This answers the early-job parameter question in Heeger–Molter, STACS 2025, §6: maximize weight of early jobs on identical parallel machines with equal-duration jobs and arbitrary integer release dates and deadlines, parameterized by the number of jobs finishing on time in an optimum. Deterministic color coding gives exact cardinality-capped and exactly-k algorithms; the structural bound K ≤ 3k* removes the need to supply the optimum cardinality. The processing-time parameter and the tardy-job parameter remain separate open directions. Classical color coding and earlier restricted scheduling results are credited. No arbitrary-length weighted generalization is claimed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [audit 3](AUDIT-3.md) | [supplementary author replay](REPLAY.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
