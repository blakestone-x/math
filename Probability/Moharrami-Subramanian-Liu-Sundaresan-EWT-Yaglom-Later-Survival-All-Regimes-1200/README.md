# Erlang weighted tree: Yaglom and later-survival laws

**Scope:** a candidate complete answer to Open Problem 1 of Moharrami–Subramanian–Liu–Sundaresan, [The Erlang weighted tree](https://arxiv.org/abs/2002.03993), for finite mean potential capacities, including all subcritical and critical conditioning regimes requested there.

This manuscript gives the finite point-measure subcritical Yaglom law, a critical exponential random-measure limit, and precise future-survival conditioning laws for fixed or growing observation and future horizons. In particular the critical ratio of future to current generations produces a continuum of exponential tilts, with the Gamma(2) limit when the future horizon dominates.

It builds on the companion finite-mean giant-component and supercritical growth papers. The proof uses the accepted incoming cost as a reduced type, a uniform compact mean operator spectral decomposition and relative nonlinear estimates, then returns to the original marked tree. Classical multitype Yaglom and Q-process results are prior art; see PRIOR-ART.md.

Two independent internal AI mathematical cold audits passed the exact frozen source (see AUDIT-1.md and AUDIT-2.md). These are not external peer review or a definitive priority determination. PDF compiled twice with pdfLaTeX and visually inspected; SHA256SUMS allows exact byte verification.

Reproduction: run `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in a normal TeX Live installation with standard AMS packages.
