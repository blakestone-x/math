# Nguyen–Volkov arcsine universality with vanishing reinforcement

**Status:** internally independently audited theorem; priority remains provisional; not externally peer reviewed or Lean-verified.

For every nonconstant nondecreasing nonnegative Lipschitz reinforcement h on [0,1], including weights vanishing on an interval, the urn proportion converges to 1/2 almost surely and position converges weakly to Beta(1/2,1/2). Total urn mass has positive deterministic lower liminf when divided by n. The original h=x result credited; constant or arbitrary nonmonotone reinforcement not included.

- [Manuscript PDF](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [independent audit 2](AUDIT-2.md)

The two independent audits reconstruct the conditional run and martingale arguments. Check packet integrity with `sha256sum -c SHA256SUMS`. Primary literature and bounded prior searches are detailed in the manuscript and audit notes. No external acceptance is claimed.

PDF typesetting: `pdflatex -jobname=paper build-wrapper.tex` twice; wrapper changes paragraph layout only.
