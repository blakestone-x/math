# How much of the beginning can we see?

**26 December 2026 · Session 5 follow-up · Analytical proof proposal**

[Eight-page paper](recovery.pdf) · [Full proof](recovery.md) · [LaTeX](recovery.tex) · [Rational reconstruction](recover.py) · [Checks](check.py) · [Transcript](checks.txt) · [Earlier classification](../2026-12-26-survival-limits/README.md)

Imagine repeatedly pooling the resources of independent groups, charging one unit, and recording the chance that anything remains. The earlier work shows that survival over all time windows determines a weighted picture of the starting resources. Here we ask how far back that inference can go if we stop observing at a finite time.

## An exact limit to what we can know

Measure time and starting size in the same rescaled units. For a cutoff $T\ge1$, give every starting size at least $T$ the label “$T$ or larger.” The proposed theorem says that **the resulting distribution contains exactly the information in survival on the open interval from zero to $T$**. Moving weight around inside that last group is completely invisible. Changing any of the distribution below it must change some observation before the cutoff.

The word “weight” matters. This is the probability $\mu$ defined in the [paper](recovery.md#local-identification-and-optimal-accuracy), with a specific correction for very small starting sizes. It is an invertible reweighting of the earlier limiting distribution. The theorem addresses limiting survival windows in the critical fixed-arity model. It does not recover raw probabilities at the leaves or provide a rate for replacing a finite tree by a limit.

We measure distance by plotting size $x$ at $x/(1+x)$ on a unit interval and computing the minimum average distance needed to move one distribution onto another. At $T=9$, all hidden sizes occupy the last tenth of the interval. The best estimate places the unknown tail at its midpoint. The worst possible error is exactly **0.05**, dropping to **0.01** if only one fifth of the weighted distribution lies in the tail. No method can do better on that set of indistinguishable observations. These are transport distances, not percentage errors in individual probabilities.

## Getting close with finite, noisy measurements

The second theorem gives a polynomial-time estimator for rational readings. Starting at the last window, it works backwards, subtracting arrivals caused by mergers. Some intermediate estimates can have negative weights. Sorting and clipping the cumulative values restores nonnegativity without multiplying the error at each step. A separate cancellation controls the early times when the total number of arrivals can diverge.

For integer $T$ tending to infinity, at most $T^{13}$ bins and total absolute measurement error at most $T^{-13}$ suffice for worst-case error $1/(2(1+T))+O(T^{-2})$. The leading constant matches the lower bound even for perfect observations. These sufficient requirements are very conservative. No claim is made that the sample count, noise exponent or cubic running time is optimal.

The code takes the starting time, cutoff, list of bin masses and an upper bound on total absolute noise. It returns two distributions in the unit-interval coordinate, one estimating the clipped law and one estimating the full law. The exact calculation uses rational arithmetic. Run the following from this directory with Python 3.10 or later and TeX Live.

~~~sh
python3 check.py | diff -u checks.txt -
pdflatex -halt-on-error recovery.tex
pdflatex -halt-on-error recovery.tex
~~~

## How many readings are necessary?

Even with no noise, $n$ fixed windows leave worst-case error at least $1/(2(n+1))$. The horizon and reading limits apply simultaneously. In particular observing until time 99 permits error 0.005 with complete information, but nine window readings cannot guarantee error below 0.05. The proof chooses smooth mixtures and uses the [topological Radon theorem](https://www.renyi.hu/~barany/cikkek/5.pdf#page=1) to find two disjoint mixtures giving identical readings.

If one can instead process the entire observed time measure and report any $n$ continuous summaries, the larger of the two lower bounds is exactly the infimum. See [Theorem 3](recovery.md#how-much-information-can-a-fixed-number-of-readings-carry). Reporting summaries of the complete record is more permissive than reading only fixed bins.

## What the tests actually show

The checks exhaust 45,360 small cumulative sorting comparisons, compare 75 grid reconstructions against an independently written arrival-coordinate implementation and verify the midpoint calculation on 100 horizons. Some arbitrary arrays stress the code outside the statistical model. These tests verify finite operations only.

For a smooth example, start from the time-one translate of the critical exponential profile. Its tilted density at time $t$ is $4(1+t)^{-2}\exp(-2x/(1+t))$, giving survival density $4/(1+t)^2$. Direct substitution verifies the drift and convolution equation. Its initial probability in our coordinates is proportional to $4xW(x)e^{-2x}\,dx$. With cutoff 2, start $1/32$, 256 bins and alternating errors totaling $0.01$, the approximate clipped transport error was **0.00210**. The comparison integrates the absolute difference of cumulative distributions numerically.

The same algorithm can perform poorly on coarse grids near a singular start. For the unshifted survival density $4/t^2$, the correct input is a unit atom at zero. With cutoff 2, start $1/16$ and 256 bins the clipped error was **0.65957** even with exact readings. This is the endpoint fallback of the estimator when the normalizer is lost at finite resolution. As the start approaches zero a fixed grid can get worse. The tests are not evidence for a uniform practical accuracy at 256 bins.

## Review, attribution and next question

The [earlier classification](https://github.com/blakestone-x/math/blob/be100693232e5b0441565150e9d50934423bf2f3/Breakthrough-Mission/2026-12-26-survival-limits/classification.md) is an explicit dependency. The underlying local equation in the regular case coincides with [Barry Simon's inverse spectral evolution, Theorems 1.4–1.5, (1.28), (6.7) and Theorem 7.1](https://emis.de/ft/50673#page=6) after division of the coalescence density by two. This gives an important precedent for both directions of local recovery. See also [Chen, Dagard, Derrida and Shi (A.2)](https://arxiv.org/pdf/2001.00853#page=22) and [Daudé et al., Algorithm 4.9 and Theorem 5.1](https://arxiv.org/pdf/2402.06321#page=23). The [concurrent cost-law project](https://github.com/blakestone-x/math/tree/9ca06ba31c5810a4313ff01696f67fc884ed6b8a/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226/Control) studies a different inverse problem with geometric offspring and free-energy rates.

Our comparison covered local inverse spectral theory, measure-valued potentials, coalescence equations, discrete survival and recent repository work. We found no matching finite-bin guarantee for the full compactified class, including singular entrance laws. This is a limited search. No worldwide priority or external review is claimed.

Separate AI reviewers examined locality and cancellation. Two independent adversarial reads checked the assembled argument and repeated their checks after the finite search was replaced with the grid algorithm. One review caught an incorrect noise exponent in the earlier sample calculation. In the revised formula $T^3 T^{-13}/(T^{-2})^4=T^{-2}$ and the mesh contribution is $O(T^{-3})$. No outstanding gap was identified in those reviews. The computation and paper build were replayed. Lean and Lake were unavailable, so there is no formal proof or axiom audit.

The next question is whether a near-linear number of actual windows can match the optimal horizon error. The present gap is between a necessary $T-O(1)$ and a sufficient $T^{13}$ for additive $O(T^{-2})$ accuracy. Try to remove the factor from division by a small normalizer in (13), or build pairs that match all the bins yet have large discrepancies after normalization.
