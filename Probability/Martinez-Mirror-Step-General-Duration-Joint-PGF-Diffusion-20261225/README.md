# Martinez mirror-step gambler's ruin: exact duration, joint PGF and diffusive limit

**Status:** candidate full answer to the explicitly remaining duration question, plus joint generating function and limiting diffusion law. Two fresh internal cold mathematical audits passed. Not externally peer-reviewed or Lean-verified. Priority provisional.

For the asymmetric random walk with ordinary left/right and mirror-reflection steps, an exact expected absorption duration is expressed using the winning probability and a quadratic harmonic correction, including vanishing left or right probability. A joint transform of duration and endpoint is given by the two-root formula, and the rescaled duration has a Brownian exit limit with the stated effective diffusivity. Independent matrix/transform checks corroborate the closed forms.

- [Paper PDF](proof.pdf) · [Typeset LaTeX](proof.tex) · [Exact audited source](audited.tex)
- [Cold audit 1, 1,998 transform comparisons](audit-predual.md) · [Cold audit 2](audit-taranenko.md)
- [Original Martinez paper §5](https://arxiv.org/abs/2412.07667v1)

The general winning-probability theorem was previously formalized by TrureTuring; that prior result explicitly left duration open, and is not claimed as new. No claim for the excluded pure mirror case b=1.
