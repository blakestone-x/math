# Sharp recovery from noisy sparse moments and Gaussian location mixtures

**Research checkpoint and handoff · 26 December 2026**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Prior work](prior.tex) · [Checks](verify.py) · [Project index](../README.md)

[Subsequent work on transport and smooth probability metrics](Rio/README.md) removes the support-size loss in the critical-order comparison. The proof of the present statistical result stands independently.

## The statistical question

A measurement is a hidden signal plus Gaussian noise. Many independent measurements come from the same unknown distribution of signals. If the signals can take at most \(r\) values, how accurately can one recover the distribution itself? The values can be arbitrarily close and their probabilities arbitrarily small. Transportation loss measures how far mass has to move to turn one distribution into the other. Increasing the order \(p\) penalizes moving even a small amount of mass a long way.

For fixed dimension \(k\), support in \([-1,1]^k\), independent standard Gaussian noise with known covariance, \(n\) samples, \(r\ge2\), \(1\le p<\infty\), set
\[
 s=2r-1,\quad D=\max\{d\ge1\text{ integral}:d^d\le n\},\quad
 a=\min(1,s^{s/2}/\sqrt n).
\]
The proposed minimax **expected \(W_p\)** error is, up to constants depending only on dimension,
\[
             \min(1,p/\min(s,D))\,a^{1/\max(s,p)} .
\]
In particular, for \(p=1,\ s\le D\) the rate is \(s^{-1/2}n^{-1/(2s)}\). The dependence on the atom count matters when it grows with the sample size. At larger counts the \(W_1\) rate becomes of order \((\log\log n)/\log n\), also valid for arbitrary mixing distributions on the cube.

In the deterministic version the observations are all raw moments through total degree \(s\) with maximum error \(0<\delta\le1\). The proposed minimax error is
\[
      \min\left(1,\frac{p}{\min(s,1+\log(1/\delta))}\right)
                         \delta^{1/\max(s,p)} .
\]
Each procedure works for every transportation order simultaneously. The moment procedure needs no error level and gives exact recovery at zero noise on rational observations. For \(r=1\) the two rates are \(n^{-1/2}\) and \(\delta\) respectively for every order. The estimate in each experiment can use \(O_k(r^k)\) atoms. The algorithms are polynomial in the input sizes at fixed dimension, including the precision requirements given in the manuscript. Their polynomial degrees are large.

## What was already known

[Wu and Yang](https://arxiv.org/abs/1807.07237v2) give the \(p=1\) small-order lower bound with the same factor \(r^{-1/2}\), the high-order logarithmic rate, and a denoised method of moments. Their displayed small-order upper bound at fixed confidence has factor \(r^{3/2}\). [Doss, Wu, Yang and Zhou](https://arxiv.org/abs/2002.05818v2) obtain sharp rates in growing dimension for fixed atom count. [Wei, Mukherjee and Nguyen](https://arxiv.org/abs/2304.10052v2) give the multivariate critical transport power and a statistical theorem with constants depending on the atom count. [Fan and Li](https://arxiv.org/abs/2207.13008v2) give efficient sparse recovery without separation under projected moment access.

The candidate advances are the joint dependence on \(r,p\) and precision or sample size, and the construction of a positive estimate giving linear error for every smooth test with \(2r-1\) derivatives. The [paper comparison](prior.tex) and [independent literature notes](reviews/sr-transport-lower.md) specify the comparisons. Priority remains open. The results do not address unknown covariance, optimal dependence on growing dimension or recovery of individual labels.

## How to resume

1. [Smooth tests](smooth.tex). Kergin interpolation on a doubled list of true sites gives an error bounded by a constant times the product of squared distances divided by the largest distance. Delete the last derivative at the farthest site. The product can be controlled using polynomially many scalar projections by integration of log projection lengths and a Markov grid.
2. [Positive fit](fit.tex). Compute scalar Gaussian quadratures from approximate positive moment fits. For each projected list form the product above. Their sum after scaling is a single extra function to fit with target zero. Smooth proxies using a root-mean-square denominator prove feasibility for the true law. Interpolating at the projected lists transfers smooth accuracy to these projections of the fitted law. Now use the same proxies on the unknown true lists. This forces the multivariate interpolation error to be small. A plain positive fit to the supplied moments would fail even for two sites.
3. [Exact branch](exact.tex). Tiny perturbations of rational matrices with bounded bit length force exact sign and rank tests. The truncated coordinate multiplications then commute. Their commutator is real skew-adjoint and vanishes on a subspace of codimension at most one. This removes the need to estimate a commutator from approximate kernels. Rejection pays for the precision used in the approximate branch.
4. [Transportation](transport.tex). At the critical order, a single nearest edge at every cut suffices for a capacitated flow. For smaller orders, couple common mass after repeated smoothing and send only the residual to the next scale. The extra factor of \(p/s\) emerges from the distribution of the smoothing moves. The notion of a single estimator for all \(p\) concerns separate expected risks, with no high-probability supremum claimed.
5. [Statistical application](rates.tex). Use Hermite polynomials, a finite discretization and the moment estimator when sufficiently accurate. In the large-order regime ordinary positive moment fitting to a shorter vector suffices. [Lower bounds](lower.tex) isolate mass at a controlled distance by Chebyshev extrapolation. At orders larger than \(s\) use a separate pair whose isolated endpoint has a prescribed small weight.

The [alternate local proof](reviews/sr-plus-local.md), [convex fitting details and a further transport argument](reviews/sr-plus-cube.md), [independent lower bounds](reviews/sr-transport-lower.md), [positive reconstruction review](reviews/sr-review-moments-fit.md) and [rates review](reviews/sr-review-moments-rates.md) are internal work by research agents. Reviewers contributed to parts of the proof. There has been no external peer review.

## Reproduction

Run with TeX Live, Python 3 and SymPy 1.14.0.

~~~sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 -B verify.py | diff -u checks.txt -
~~~

The [transcript](checks.txt) includes 425 exact moment comparisons on four inputs, with algebraic sites, equal coordinates and a gap of \(10^{-10}\). A pair of positive laws has identical moments through degree three but extra test integrals 0 and 3/16. The lower-bound checks use both Chebyshev constructions. These are finite checks of the algebra. The entire optimization, rate proofs and statistical procedure have no executable or end-to-end formal verification.

Next use this local estimator with smooth overlapping partitions in Fourier super-resolution. Investigate whether a smooth discrepancy can control transport at the critical order without **any** support restriction. An idea is to insert one smooth function between the two potentials of transport duality. Also investigate unknown covariance and how high dimension changes the rates. Follow the repository publication instructions, preserving simultaneous work and updating the research record. No external submission or correspondence is authorized.
