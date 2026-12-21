# One eigenvalue at every radius

**20 December 2026 · Release 9 · Proposed proofs for independent review**

[Main manuscript, 24 pages](Inverse-spectrum.pdf) · [Selection speed, 15 pages](Selection-speed.pdf) · [Hidden histories, 17 pages](Hidden-histories.pdf) · [Review checkpoint](../CHECKPOINT-2026-12-20-spectrum.md) · [Diagnostic log](verification.txt)

## Two curves can do what any fixed number of low modes cannot

Our strongest [candidate theorem and counterexample](balls.md#5-two-curves-determine-geometry-and-potential-together) concern a rotationally symmetric space with an unknown smooth radial potential. For every ball centered at its pole, record two numbers.

1. The lowest Dirichlet eigenvalue.
2. The lowest eigenvalue with multiplicity at least two.

Together, the two curves determine the geometry **and** potential. In contrast, for every fixed $m$, there are infinitely many distinct pairs with identical first $m$ ordered eigenvalues at every radius. The examples can have positive sectional curvature and positive bounded potentials. There is no paradox. Finding the first repeated level may require looking arbitrarily far into the spectrum.

The mechanism is angular symmetry. Radial levels are simple. The first degree-one mode has at least two independent angular patterns. It is the first repeated value even at crossings. In dimensions $n$ and $n+2$ the two data sets each reduce to a one-dimensional inverse problem. Subtracting the two recovered potentials gives the metric. The counterexample changes the geometry where all the observed low levels are radial and compensates the radial potential exactly.

## Can the lowest tone distinguish geometry from a potential?

Imagine recording the lowest Dirichlet eigenvalue on every ball centered at one point. You can change the radius continuously, all the way down to zero. You never see the second eigenvalue or an eigenfunction.

The [proposed geometric theorem](balls.md) says that for a smooth complete manifold with a pole, these records can always be matched in two ways in the same dimension $n\ge2$.

- There is a unique smooth rotationally symmetric model with a pole giving the same curve.
- There is a unique smooth radial potential in flat Euclidean space giving the same curve. This conclusion also works if the original curved space carries a smooth potential of either sign.

A pole here is a point from which exponential coordinates cover the manifold without a cut locus. The result also applies locally before the injectivity radius. It does not identify an unrestricted original metric. Even in a class with uniqueness, observing only a closed band of radii bounded away from zero leaves infinitely many possible completions.

For the geometric model the proposed test is simply
$$
 \Lambda(R)>0,\qquad \Lambda'(R)<0,\qquad
 \Lambda(R)-c_n/R^2\ \text{extends smoothly and evenly through zero}.
$$
Here $c_n$ is the Euclidean unit ball's first eigenvalue. In three dimensions the hyperbolic model and the flat ball with constant potential $+1$ both give $\pi^2/R^2+1$. The hard direction is to realize **every** admissible curve. In an ordinary interval with Dirichlet endpoints, arbitrary smooth signed potentials correspond to negative derivative and a smooth remainder after subtracting $\pi^2/R^2$, without the positivity or evenness conditions.

## What to check first

1. [Global inverse theorem](horn.md). Convert the lowest eigenvalue of an ideal one-dimensional horn into a moving pole of its boundary response. After removing it, cumulative tails of the remaining coefficients evolve by a contraction. A bound derived solely from the observations prevents loss of the endpoint condition. At a cylinder a convolution inverse starts a continuation proof of existence. No branching estimates enter this argument.
2. [Return to geometry](balls.md). The delicate step is smoothness at radius zero. Dilate all earlier data together, then use the regular part of the moving pole to recover a point value without evaluating an arbitrary $L^2$ function at a point.
3. [Design experiment](horn-example.md). A prescribed oscillating scaled eigenvalue yields an area profile. Solving the original wave equation with this profile at 32 lengths recovers the target with maximum sampled relative error $1.201\times10^{-9}$ on the finest grid. The two computations use different equations. They share floating-point arithmetic and a grid.
4. [Point defects](measures.md). A jump of the scaled curve's second derivative in log radius gives the strength of a point interaction. [Singular Dirichlet analysis](inverse.md) gives a separate reconstruction for measurable $0\le V(x)\le B/x^2$ and sharp exponent $1/4$ for a specified stability norm on monotone profiles.

![Designed horn, scaled first eigenvalues and forward calculation errors](horn.png)

## How a question about computation led here

The earlier project asks what internal structure is determined by records of growth and delay. For a branching walk that keeps the $N$ rightmost particles, the [proposed spectral formula](spectral.md) identifies the leading speed loss with the lowest eigenvalue of a one-dimensional operator on the interval of length $\log N$. Its potential is a weighted tail of family mass. This suggests asking whether the speed curve determines that tail, which led to the inverse problem above. A [second proof](alternative.md) uses a resolvent and shares the rank restart. The proofs require a centered tilted step of finite positive variance and the other assumptions in the statements.

In particular the two results together imply that the deficit multiplied by $\theta\log^2 N$ has a finite limit exactly when $x^2 F(x)$ does. When this latter quantity is bounded, a continuum of subsequential speed data determines the associated limiting tail profile. One must take the long-time limit for fixed capacity first. This says nothing about whether physical time originates in computation. The branching model assumes generations. The geometry theorem assumes a smooth spatial metric.

**Corrections to release 8.** [Mallein's earlier theorem](literature.md) already gives sufficiency of the vanishing quadratic tail in the overlapping leading-speed case. The [width audit](previous-audit.md) replaces a bounded error claim for unequal widths by an error growing at most linearly with their difference. The estimate still suffices in the regime used there. Earlier versions are preserved.

## Other results and boundaries

- [Exact minimax error](minimax.md) for extrapolation from unlimited records below a fixed capacity, with a proof independent of the spectral asymptotics.
- [One law with many speed exponents](histories.md) and an adaptive decision obstruction even with exact queries at increasing capacities. The finer three-coordinate classification uses the specified estimates from release 8.
- [When observed siblings identify a law](previous-audit.md) for jumps independent within families, with the tie and label conventions explicit.
- [Collective subdivision](quantum.md) for the earlier quantum circuit question. This treats an isolated stage. The adaptive Stone VI conjecture remains open.

## Reproduce the checks

From this directory, using Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and mpmath 1.3.0 in the recorded run, execute

~~~sh
sha256sum -c SHA256SUMS
python3 verify.py
~~~

[Geometry](geometry_check.py) tests dimensions 2–6, constant curvatures, the two-curve inversion and the derivative kernel. [Horn](horn_check.py) tests the design and cutoff. [Defects](defect_check.py) uses 65-digit arithmetic and one-sided samples at known locations. [Inverse](inverse_check.py) checks 7,380 algebraic cases and four numerical inversions. [Splices](histories_check.py), [minimax](minimax_check.py) and [isolated stages](quantum_check.py) use exact finite comparisons. To regenerate the chart run `python3 horn_check.py --plot` with Matplotlib 3.10.8. Small floating-point and image differences can depend on the platform.

All seven programs ran locally. Neither those tests nor internal AI cross-checks establish priority, formal verification or external acceptance. The first manuscript is the best candidate for expert review. No journal or preprint submission is implied.
