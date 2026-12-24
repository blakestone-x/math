# Exact fixed-parameter scheduling of bounded-span resource templates with binary multiplicities

**Status:** exact source has passed two independent internal mathematical audits and supplementary finite checks. Priority remains provisional, not external expert or Lean verification.

A finite reservation-state graph, connected Euler transition-count characterization, and fixed-dimensional integer programming give an exact deterministic FPT makespan algorithm parameterized by resource count and maximum span, plus calendar breakpoints when start calendars are present. Binary multiplicities and binary calendar lengths are supported, including finitely selectable templates, omitted operations, holes, bounded waits/lags, and compressed schedule output. The positive-operation no-wait permutation-flowshop case suggested by Mnich–van Bevern 2018 already follows from earlier no-wait-to-ATSP and many-visits TSP methods; those are credited. The broader resource-template theorem is the distinct contribution. No ordinary flow-shop or unrestricted job-shop claim.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [supplementary replay](REPLAY.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
