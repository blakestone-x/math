# Sharp operator entropy bounds on every compact real spectrum

**28 December 2026** · [Operator and trace class Lipschitz functions on the plane](Plane/README.md). Proposed answers to [Aleksandrov–Peller §4](https://arxiv.org/pdf/2402.09843v1#page=7). One compactly supported real $C^1$ function is uniformly Lipschitz in every Schatten norm $1\le p\le2$ but fails the operator norm estimate on every disk about zero. Includes the sharp reverse inclusion, an exact two-symbol characterization, finite tests in Gohberg–Krein ideals and a local criterion for compact normals. [Manuscript](Plane/paper.pdf) · [Internal reviews](Plane/reviews/README.md) · [Fifteen supporting Lean results](Plane/formal/README.md) · [Handoff](Plane/HANDOFF.md)

[Sharp operator perturbation bounds on every compact Euclidean spectrum](Plane/README.md). One Lipschitz function works at every scale and rank budget $N\ge2$ on every prescribed commuting selfadjoint tuple with that spectrum. The proposed sharp order is $h(1+\log\min\{N,P(E,h)\})$ in each fixed dimension. Includes ordinary perturbations of normal operators and sharp Schatten commutator ratios for $p\ge2$.

**27 December 2026 · proposed theorems**

[Paper](paper.pdf) · [Source](paper.tex) · [Two finite matrix tests](finite.tex) · [One function for all scales](scales.tex) · [Farforovskaya's question](sources.tex) · [Literature and independent derivation](reviews/ap-entropy-lit.md) · [Proof audit](reviews/entropy-audit.md) · [Second derivation](reviews/ap-realset-independent.md)

## The result

Take **any** compact real set $E$ with at least two points. Let $P(E,h)$ be the largest number of points separated by distances at least $h$. We propose that the sharp cost of applying a scalar $1$-Lipschitz function to selfadjoint matrices of size $N\ge2$ with spectra in $E$ and operator norm distance at most $h$ is, up to absolute factors,

$$h(1+\log\min(N,P(E,h)))\qquad (0<h\le\operatorname{diam} E).$$

One increasing function with all secant slopes between $1/3$ and $1$ works for all sizes and scales on that set. Even if we fix any selfadjoint operator with spectrum exactly $E$, the same order can be realized by rotating it in at most $N$ dimensions. The same function gives the sharp dependence of the commutator bound in Schatten norms on the exponent and the cardinality of $E$.

The upper entropy estimate is [Aleksandrov–Peller Theorem 11.5](https://arxiv.org/abs/1104.3553v1). Extremizing over the spectrum would allow us to choose a convenient arrangement of points. Here we must handle the least favorable arrangement.

## Proof and comparison

The ultrametric skeleton theorem gives a large subset in which every interval between extreme points contains a gap comparable to its length. Assign independent signs to the slopes in those gaps. Haar functions recover the contribution of splits with two children of comparable size. A compressed Hilbert transform along paths in the tree supplies the missing entropy when many splits remove a small fraction of the points. To obtain a simultaneous function, write derivative data on successively shorter intervals. Later changes perturb each earlier multiplier by bounded norm.

[Farforovskaya's 1994 paper](https://doi.org/10.4064/-30-1-147-159) already describes the signed block matrices of a binary tree. Section 4 gives a two-dimensional counterexample to her §3 Problem 1 as printed. Allowing changes of eigenbasis yields an exact extremal formula for each real symmetric increment. Its upper half follows by ordering independent exponential clocks on the gaps. The approximation used for the lower half is anticipated by her paper.

## Verification and next question

Run `latexmk -pdf -halt-on-error -outdir=/tmp/entropy paper.tex` in this directory. The arguments are on paper. The [Lean proof for the interval](../formal/README.md) does not cover this extension. The internal reports use somewhat different selections of the separated subset and different ways to keep all scales. Earlier Russian sources are incompletely covered, and historical priority remains uncertain.

For a compact planar spectrum the two coordinate commutators must both be small to implement rotations by a skew generator. As a first test, on a lacunary sequence of $n$ complex points pass to points with phases in one arc of width $1/\log n$. This keeps order $n/\log n$ points. The adjoint commutator then differs from a scalar multiple of the direct one by a multiplier with small entries. An absolute row sum of order $\log n$ suffices for that error. On a branching tree one cannot assume such a common direction at every scale. The [new argument](Plane/HANDOFF.md) combines a binary invariant with a matrix recursion on the paths.
