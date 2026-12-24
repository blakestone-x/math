# Frozen-boundary heat diffusion: unconditional Gaussian-plus-atoms limit

**Status:** independently internally audited mathematical theorem; priority provisional; not externally peer reviewed or Lean-verified.

This proves Florescu–Ganguly–Peres–Spencer's 2015 Conjectures 1 and 2 in their original deterministic one-dimensional nearest-neighbor frozen-boundary process. It additionally gives functional convergence in W1 for simultaneous particle-count and diffusive-time limits of the specified label-based random model, with no rate relation. The authors' previously conditional profile and Stefan equation are credited; no higher-dimensional or continuum-particle claim.

- [PDF manuscript](paper.pdf) · [LaTeX](paper.tex)
- [Independent mathematical audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Two independent mathematical audits include exact CDF identities and rigorous PDE energy reconstruction. Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF typesetting: `paper-layout.tex` differs from the exact source only by geometry and line-breaking settings; compile `pdflatex -jobname=paper paper-layout.tex` twice.
