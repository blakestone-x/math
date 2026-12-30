# Uniform polynomial lower bound for random-polytope vertex increments

For each fixed dimension $d\ge3$, every full-dimensional compact convex body $K\subset\mathbb R^d$, and every $n\ge d+1$, the convex hull $P_n$ of $n$ independent uniform points in $K$ satisfies

$
\mathbb E f_0(P_{n+1})-\mathbb E f_0(P_n)\ge c_d n^{-1-2/(d+1)},
qquad c_d>0.
$

The constant is explicit and independent of the body and sample size. In dimension three the edge and facet increments satisfy the same exponent with multipliers 3 and 2. This is a **polynomial improvement** of the previous exponential uniform lower bound, a partial answer to Pafis–Tziotziou's explicit Section 8.1 question. The optimal order remains unresolved.

**Primary source and prior work:** [Pafis–Tziotziou, arXiv:2612.45548v1](https://arxiv.org/abs/2612.45548) establish strict monotonicity and the cap moment/kernel estimates on which this proof depends. [Aiger, arXiv:2612.05819v1](https://arxiv.org/abs/2612.05819), [Devillers et al., 2013](https://doi.org/10.1214/ECP.v18-2469), and the [earlier all-dimensional repository manuscript](../Vu-Random-Convex-Polytopes-AllDimensions-Expected-Vertex-Monotonicity-20261227) are credited. No new claim to all-dimensional monotonicity is made.

The new argument upgrades the scalar comparison to a quadratic pointwise cap-centroid deficit, uses an enclosing-ball cap and cone measure to obtain a uniform $s^{1+2/(d+1)}$ integrated deficit, and converts it into the displayed sample-size bound using the positive kernel.

Three independent internal analytic reviews passed the exact proof and constants. No numerical experiment or formal proof is claimed. Priority remains provisional; there has been no external expert review. The result concerns uniform samples, not all log-concave distributions, and makes no general higher-face monotonicity or optimal-rate claim.

Build the standalone manuscript with `pdflatex manuscript.tex` twice.


[Compiled manuscript](manuscript.pdf).