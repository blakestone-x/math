# Second microscopic scale for divergence-regularized quadratic transport

Under Yang's bounded convex-support and positive bounded-density hypotheses, a finite-initial-slope penalty whose shifted derivative belongs to de Haan's class Π has a second Gaussian microscopic scale. At the auxiliary-defined squared scale εA(N), the optimal value has an exact constant, the mean transport excess tends to d/2 after normalization, and every coupling with little-oh fine-scale objective gap has total-variation convergence of its joint rescaled law. The additional precision matters: coarse near-optimality can coexist with distinct fine covariance cH.

- [paper.tex](paper.tex): full mathematical statement and proof.
- [VERIFICATION.md](VERIFICATION.md): source dependencies, review and scope.

Primary: [Yang arXiv:2612.48914v1](https://arxiv.org/html/2612.48914v1), especially Lemmas 3.1 and 3.4 and Theorem 4.1. Classical entropy Gaussian/bias results by Pal and Cardoso–Perelló, González-Sanz and Nutz are explicitly credited. This is not a first entropic Gaussian claim, does not cover arbitrary slowly varying slopes or unbounded supports, and does not assert convergence of arbitrary displacement moments.

## Exact fine-scale effective-volume quantiles

The [companion](volume-README.md) converts the second-scale Gaussian limit into exact superlevel mass/volume profiles and positive effective-volume constants, uniformly on compact sets of target mass fractions. The actual-support/effective-volume ratio diverges for the exact minimizer only. Yang's original coarse mass-volume principle is credited; this is a fine-scale consequence, not a separate foundational solution. [PDF](volume-paper.pdf) · [TeX](volume-paper.tex) · [verification](volume-VERIFICATION.md).
