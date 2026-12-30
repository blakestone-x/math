# Sampling thresholds and duration profiles for branching genealogies with arbitrary finite-mean offspring

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

A genealogical recording threshold is chosen so that a later uniform sample is unlikely to contain two descendants of the same recorded ancestor. This paper treats every supercritical Markov branching process with finite mean offspring, without a variance, logarithmic-moment, or regular-variation condition.

The worst risk occurs in the infinite-duration limit once the sample size is sufficiently large. A universal beta approximation gives the worst risk to absolute error \(O(1/K)+q^n\), where \(K\) is the sample size, \(n\) the threshold and \(q\) the extinction probability. A second approximation uses a single branching-flow solution to describe the entire duration-dependent risk, again with \(O(1/K)\) error plus an exponentially small feasibility correction when \(K/k\) is sufficiently small. The threshold is determined by the implicit relation \(K B(K/n_*)\to-\log(1-\delta)\), with \(B\) the offspring generating-function deficit.

In the near-finite-mean tail regime \(\Pr(L>t)\sim C/[t(\log t)^{1+\beta}]\), the threshold grows at a stretched-exponential logarithmic scale, and the collision profile changes on a diverging duration scale proportional to \(\log(k/K)\).

This extends [Bruno–Hermange–Trevezas, arXiv:2612.42264v1](https://arxiv.org/abs/2612.42264), §§6–7, and the [December 29 positive-index regular-variation theorem](https://github.com/blakestone-x/math/tree/74f791df/Probability/Bruno-Hermange-Trevezas-HeavyTailGenealogy-SharpRecordingThreshold-20261229). It concerns sampling collision risks, rather than retained-storage central limit theorems.
