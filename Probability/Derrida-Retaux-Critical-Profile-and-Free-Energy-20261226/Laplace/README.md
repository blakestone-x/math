# Sharp transport bounds for Laplace inversion and estimation of Poisson mixing laws

**Research draft, 26 December 2026.** [Paper](paper.pdf) · [Editable master](paper.tex) · [Literature and earlier implications](poisson-literature.md) · [Application to critical data](critical-costs.md) · [Handoff](../HANDOFF.md)

## Why the question matters

A population of objects has different unknown event rates. For each object we see just one count with that Poisson rate. How precisely can the population distribution of rates be inferred? A very large rate may be estimated with small relative error and large absolute error. The answer depends on how much the loss penalizes large mistakes. There is an analogous problem of recovering a distribution from very accurate measurements of its Laplace transform. The range of transform arguments that we can measure makes a quantifiable difference.

## Proposed results

Assume $\Pr(\|X\|_1\ge x)\le M x^{-q}$ for $x\ge1$, with $q,M>0$. The dimension is fixed. Given $n$ independent observations from the Poisson mixture, set $T=\log n$. For every $\beta>0$ the minimax expected cost of transporting the true law to its estimate with price $\min(1,\|x-y\|_1^\beta)$ per unit mass has order

$$B(T)=
\begin{cases}
T^{-q}&q<\beta/2,\\
T^{-\beta/2}\log T&q=\beta/2,\\
T^{-\beta/2}&q>\beta/2.
\end{cases}$$

With price $\|x-y\|_1^\beta$ and $q>\beta$ the order is $T^{-\beta/2}$. In particular the expected usual Wasserstein distance of any order $1\le\beta<q$ has order $1/\sqrt{\log n}$. Total variation is inconsistent. The same unrestricted maximum likelihood estimator achieves all these orders with no knowledge of $q$ or $M$. The latent coordinates can be dependent.

For Laplace observations with error $\delta$, set $L=\log(1/\delta)$. The sharp clipped cost remains $B(T)$, now with $T=L$ on a fixed interval bounded away from zero and $T=L/\log L$ for the reciprocal sampling sequences of the paper. The sharp unbounded cost includes an additional $T^{\beta-q}$ term. With data on $[a,1]$, $0\le a\le1/2$, it has order $L^{-\beta/2}+(a/L)^{q-\beta}$ uniformly as $a$ varies. In several coordinates observations are on Cartesian powers of the specified sets.

## How to check the arguments

1. [Upper bounds](upper.tex). Transform errors control total variation after a common randomized smoothing. Binomial probabilities make a nonnegative partition with all exponents available in the data. The spatial resolution near $x$ on the first scale is of order $\sqrt{x/T}+1/T$.
2. [Lower construction](packets.tex) and [tests](negative.tex). A common causal filter applied to many disjoint oscillations keeps their near-orthogonality and localization while suppressing their transforms. A [weighted increment estimate](weighted.tex) for larger powers retains the full logarithm at equality. The unbounded cost for data away from zero also requires a displacement far out in the tail.
3. [Likelihood](npmle.tex) and [statistical comparison](statistical.tex). Couple fitted rates to empirical counts via the score inequality. The conditional generating function is bounded by its Poisson counterpart, even if the population mean is infinite. For the converse the difference of the count generating functions is small together with two derivatives on the full unit circle.
4. [Several coordinates](multivariate.tex). Tensor the smoothing kernel and use a single cutoff on the sum of the coordinates. Constants can depend on dimension.

Build with `latexmk -pdf -halt-on-error paper.tex`. No numerical assumption or computer-assisted inequality is used in these proofs. [Analytic audit](laplace-analysis.md) and [second adversarial review](laplace-discrete.md) include preliminary challenges, checks of earlier versions and later amendments for all positive powers. The second review's early negative-binomial cutoff refers to a superseded proof. Both independently finished the last multivariate likelihood step while that section was under construction. The bounded-test normalization identified in review has been made explicit. These are internal reviews, with authorship overlaps disclosed in the reports. The results have no complete formal verification or outside review.

## Priority and scope

The [comparison](prior.tex) and [detailed report](poisson-literature.md) document substantial overlap for the univariate Wasserstein-one upper rate. Earlier estimates on sorted probability vectors and pointwise Poisson approximation already imply it. The claim worth examining is the joint sharp classification, especially lower bounds at and below the transition, the observation-set dependence and simultaneous attainment. Literature coverage is incomplete. Earlier work on compact support, estimating a smooth density, prediction of the counts and empirical Bayes regret addresses distinct targets. No worldwide priority is asserted.

## What if only a few rates occur locally?

A [second paper](Local/README.md) treats infinitely many sites subject to a uniform local count bound, with arbitrary collisions allowed inside a group. It gives faster rates for the same unrestricted likelihood maximizer and a different sensitivity to the choice of real transform observations.
