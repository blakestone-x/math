# Predetermined eigenpair accuracy: sharp BFGS rate spectrum

A same-source companion to the fixed-tolerance/adaptive theorem. In the optimal-pair BFGS algorithm of [Kumada–Marumo–Takeda](https://arxiv.org/abs/2612.45875v1), prescribed positive eigenpair tolerance bounded by exp(-ak^p), p>0, guarantees an objective residual exp(-Ω(k^{p+2})); an explicit quadratic and admissible inexact pair sequence demonstrate that the power p+2 is sharp for dimension at least three and log(1/ε_k)~ak^p.

For positive nonincreasing prescribed schedules and dimension at least three, a universal doubly exponential guarantee holds **if and only if** log(1/ε_k) eventually dominates an exponential. Sufficiency does not require monotonicity. No universal leading coefficient, nonmonotone necessity, actual Lanczos lower bound, or bounded eigensolve cost is claimed.

Two independent analytical reviews passed. The source's exact and fixed-accuracy results, earlier same-source robust deletion theorem, classical inexact Newton forcing and greedy quasi-Newton rates are credited. See [verification](VERIFICATION.md). [Manuscript](manuscript.pdf) · [Editable source](manuscript.tex).

[Main fixed-tolerance and adaptive theorem](../README.md).
