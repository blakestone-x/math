# Polynomial upper degree tails in the random friend tree

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex)

Bohman–Dubroff–Warnke (arXiv:2612.37642v1, listed December 23, 2026) obtain a logarithmic upper bound on the non-leaf degree tail and suggest polynomial decay. This manuscript derives polynomial tails from their proved inner-tree birth drift:

- Almost surely, normalized inner-vertex degree moments of every order 0 < p < 0.4336 have an explicit deterministic limsup bound, giving eventual polynomial tail bounds **uniformly over all degree thresholds** for each such p.
- At each fixed threshold d, the normalized degree tail has an explicit limsup Gamma(d) Gamma(2+c)/Gamma(d+c), with c=0.4336, asymptotic to Gamma(2+c)d^(-c). This endpoint is simultaneous over fixed integer thresholds but not a uniform increasing-threshold assertion.

The two proofs use a log moment martingale and one-step tail-ratio drift. The exact growth exponent and limiting degree law remain open. The earlier Addario-Berry et al qualitative tail question was already answered by Bohman–Dubroff–Warnke's Lemma 3.

Two independent internal exact cold mathematical audits passed the final source; not human peer-reviewed or Lean-verified. See [prior-work assessment](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md). Reproduce file integrity using sha256sum -c SHA256SUMS. The supplied PDF was compiled with pdflatex and all four pages visually checked.