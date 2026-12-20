# Can the need to wait reveal the shape of time?

Imagine a list of devices with no timestamps or positions. For every pair you get one answer. Could both devices have been called in parallel while preserving their records? From answers like these, how much of the geometry of time could you recover?

**The strongest result of this investigation is a selection rule.** In a broad mathematical model, the geometry of special relativity uniquely minimizes the worst chance that random devices must all run in sequence. Comparing two devices at a time already suffices.

<!-- fig:headline -->

## Where the numbers come from

Assume a finite-dimensional space of possible changes. A closed, convex, pointed cone with nonempty interior specifies which changes are allowed. This makes dependencies transitive and rules out cycles. A window consists of all sites between two comparable endpoints. Sample sites independently and uniformly in a window.

In four dimensions, the highest chance over all subwindows that two random sites need separate rounds is at least 10%. A Lorentz cone attains 10% everywhere. **Every other cone shape has some window above 10%.** Linear changes of coordinates count as the same shape. The analogous optimization holds at every fixed dimension of at least two and every fixed group size.

## What would make this a theory of time?

We would need a physical reason for the universe to favor the least worst-case serialization, an explanation for the observed number of dimensions, and a link between physical clocks and these intervention costs. None follows from the inequality.

> The argument starts with possible dependencies. It recovers a metric conditionally and leaves the ultimate origin of dependencies open. The proofs are research drafts. The numerical experiments use synthetic data. No publication priority or independent peer review is claimed.

# What work cannot be skipped?

Each site accepts a bit from the simulator and returns a bit. It may keep a private record of both. A site's required input is the parity of the bits returned by all its predecessors. In one round, the simulator must commit to every input in that batch before it receives the outputs.

<!-- fig:wedge -->

## A lower bound that survives redesign

Ask each device to generate a fresh fair bit and store it. If the simulator calls a dependent pair together, it must guess a value that has not been returned. Joint inspection of the private records reveals a wrong guess. For a single dependency, the best possible error is one half.

With many sites, guesses may overlap. The exact formula counts independent missing equations. Let A be the binary matrix of required inputs, and let B range over matrices that can use only outputs from earlier batches in the proposed schedule. All ranks here are over the two-element field.

$$
1-\epsilon_r=2^{-k_r},\qquad k_r=\min_{\mathrm{schedule},\,B}\mathrm{rank}(A-B).
$$

The simulator can attain the bound by guessing a uniformly random correction in the image of A minus B. For the converse, condition on the equations already satisfied. Each independent new constraint halves the fraction of unseen bits that still work. This remains true for adaptive scheduling with quantum memory.

**Consequence.** At any error below one half the minimum number of batches equals the longest dependency chain, exactly, on each finite order. A separate argument packs many paths and gives an asymptotic result even for much larger allowed errors.

> The laboratory model counts sequential calls. It gives the simulator free computation between batches. Each lab can be called once, scheduling decisions are classical, and a joint final test of private records is allowed. A computation required to reproduce only a terminal output can have much smaller depth.

# Why the Lorentz cone wins

For a cone K and an interval from zero to x, write P for the probability that two independent uniform sites are comparable. Comparable sites have to be called in sequence. The largest P over interval shapes is the cost to minimize. In dimension D the result is

$$
\sup_{x} P_2(x)\ \geq\ \frac{\Gamma(D)\,\Gamma(1+D/2)}{\Gamma(3D/2)}.
$$

Equality holds exactly for a Lorentz cone up to linear coordinates. The right-hand side is the established flat-spacetime comparison probability. The research claim concerns its role as an extremum over alternative orders.

## The mathematical connection

Cut the cone by a plane to form a bounded cap. For each point X in the cap, let H be the fraction of that cap lying below X. Take a uniform average over the cap. An exact integral identity turns the question about arbitrary windows into a question about this one cut.

$$
\mathrm{weighted\ mean\ of}\ P_2
=\frac{2(D!)^3}{(3D)!\,\mathrm{E}[H^2]}.
$$

To obtain it, write a chain as three allowed increments and integrate their sum with an exponential weight. The integral factors. The denominator counts two points that both precede a third, irrespective of whether those two are comparable.

A sharp rearrangement inequality due to Christ lets us replace the plane section by a ball of the same volume. The expected square in the denominator can only increase, and equality requires an ellipsoid. Taking the cone over an ellipsoid gives exactly a Lorentz cone. Finally, the largest probability is at least its weighted average.

## Why taking the worst window matters

In three dimensions a cone over a square gives 22.50% at the center and 23.91% off center. The Lorentz value is 22.86%. Continuity guarantees a window where this different geometry imitates the Lorentz value exactly. A single window can fool the test.

> Chapters 2 and 4 of the proof volume contain the argument. The same reasoning with higher powers of H gives the corresponding result for every group size. The deficit also bounds how far the section is from an ellipsoid in volume.

# Recovering direction, up to reversal

Erase every arrow. Keep an undirected edge only when the two sites require different rounds. For a sufficiently rich order these edges constrain each other. If two edges meet and their other endpoints are unrelated, both arrows at the meeting point must point inward or both outward. A mixed choice would force a missing third edge by transitivity.

<!-- fig:arrow -->

## How a local rule becomes global

The possible strict pairs form a connected set. Near any such pair, a small sideways displacement supplies a third site that forces neighboring orientations to agree. A dense sample provides the witnesses. Connecting neighborhoods propagates one initial choice to every observed edge.

For any finite set of sites, enough later observations eventually force its entire orientation with probability one. The procedure can tell when it has succeeded. There is no upper bound here on how many additional sites it might need.

In 24 synthetic orders of 512 sites each, the rule oriented all **351,586 comparable pairs** correctly up to reversal. Smaller samples sometimes left several groups of edges disconnected. The experiment used 12 Lorentz and 12 coordinatewise orders in four dimensions.

## The arrow that remains inaccessible

For uniform samples, reflect the entire window through its midpoint. Every required pair cost stays identical. Every direction reverses. The reflected sample is equally probable.

$$
\Pr(\mathrm{correct\ direction\ of\ a\ seed\ edge})=\frac{1}{2}.
$$

This holds for any procedure forced to choose one of the two directions using only the undirected data, even with an infinite sample. It is a direct impossibility result for this model.

> The distinction between a duration and an arrow is testable here. We can recover relative durations while remaining unable to tell which way is future. An asymmetric record, boundary condition or other oriented information would have to supply that distinction.

# A clock that resists shortcuts

In the Lorentz model, put many independently sampled sites in the same window. Let R be the fewest rounds that reproduce the intervening process to a fixed worst-case error. Divide it by the rounds needed in the whole reference window. For uniform samples in dimension at least three, the ratio converges almost surely, uniformly over subwindows.

$$
\frac{R_N(a,b)}{R_N(W)}
\ \longrightarrow\
\sqrt{\frac{(\Delta t)^2-\Vert\Delta\mathbf{x}\Vert^2}
{(\Delta t_W)^2-\Vert\Delta\mathbf{x}_W\Vert^2}}.
$$

The expression is the proper time of the straight path between the endpoints, measured in reference-window units. Coordinates describe the limiting answer. The finite algorithm uses the order.

## Why allowing errors does not erase the clock

For **every fixed error tolerance below one**, the ratio has the same limit. A simulator attempting to save a fixed fraction of the asymptotic rounds runs into many long paths in parallel. It must violate a dependency on each. Enough violations impose independent guesses that the best global error tends to one. Chapter 3 proves this for a single bit in each direction, including the rule that uses only immediate predecessors.

## A concrete quantum example

A separate construction uses qubit filters. Write X for the loss effect of a filter. A strictly more lossy checkpoint Y can be appended exactly when Y minus X is positive definite, assuming invertible surviving maps and a strict contraction for the added step. Write a two-by-two Hermitian difference in the identity and three Pauli matrices.

$$
\det(Y-X)=(\Delta t)^2-\Vert\Delta\mathbf{x}\Vert^2.
$$

This supplies a four-dimensional Lorentz cone from a rule of quantum composition. A four-copy encoding can also carry an unknown qubit through a filter, with a computable probability of surviving. The quantum network has its own round bound.

> For a chain with 1,024 sites and 1,023 perfect qubit links, ten rounds give an optimal error of 1 minus 3.89 × 10^(−62). A known 1,024-outcome terminal measurement can use a ten-step binary tree. The two tasks preserve different records.

# What the experiments actually show

An exact asymptotic inequality does not turn a finite sample into a reliable detector. The most important failed test came from scanning every subwindow with at least 40 interior sites in a 768-site order.

<!-- fig:scan -->

**The empirical ranking reversed.** Searching many small windows favors upward fluctuations. The proof supplies a conservative correction for multiple comparisons. In this sample the bound is too wide to distinguish the two geometries.

## An independent test using predecessor counts

Select the sites with the most successors. Near the lower tip of the window their distribution approaches a planar cap. For each selected site count how many others precede it. Two statistics can be read from these counts.

The first, the probability that a labelled site precedes another, tends to 1 divided by the central binomial coefficient. That identifies dimension. In four dimensions it is 1/70. The second, the probability that two specified sites both precede a third, has a sharp maximum of 2/3465. Only a Lorentz cone attains that maximum.

For 96 Lorentz samples of 65,536 points each, keeping 128 sites gave about 802 such triples per million, well above the limiting 577. A correction for homogeneous cones brought the estimate to 575 with a Monte Carlo standard error of 11. For the orthant the corrected estimate was 441 with standard error 8, against a target of 462. Residual error matters.

## Another route through very rare chains

Eight random sites in a four-dimensional Lorentz interval form one chain with probability about 2.33 × 10^(−15). We can count all overlapping chains in one order. In four dimensions their relative mean-square error tends to zero exactly when sample size divided by the fourth power of chain length tends to infinity as both grow. The proof concerns this estimator.

> The archive preserves successful and unsuccessful runs, including the inversion above. Long-chain extrapolation has a stronger asymptotic rate, but the proof uses sample sizes too large for the reported experiments.

# Curvature without a ruler

Geometry of the order and the density of sampled sites play different roles. If the sites have continuous positive density on a Lorentz window, added sites supply more opportunities for a chain to grow. In the limit the duration between two endpoints is proportional to

$$
\sup_{\gamma}\int_{\gamma}\rho(x)^{1/D}
\sqrt{dt^2-\Vert d\mathbf{x}\Vert^2}.
$$

The supremum is over future-directed causal paths. This is the time separation of a metric that rescales the flat metric locally. The cone can stay the same while clocks change.

## A second role for the 10% number

There is a separate result for an entire diamond with a smooth conformally flat Einstein metric, sampled according to its volume. In that restricted family at fixed dimension, the population probability of a comparable pair determines the whole law of finite orders. In dimension four, its position relative to 10% gives the sign of curvature.

<!-- fig:curvature -->

The theoretical values follow from integration. The samples came from simulated circuits with four feedback loops. The proof reduces the family to a single parameter and shows that the pair probability falls strictly as that parameter increases.

**Different tests answer different questions.** On the full curved window the density can change the observed comparison rate. The shape test in Chapter 2 uses affine-uniform samples, or looks at shrinking regions where the density becomes approximately constant. A high global comparison rate alone cannot distinguish curvature from a different cone.

> This family has constant sectional curvature. The result does not derive the Einstein field equations, general matter coupling, or the geometry of an arbitrary gravitational field. The overall time unit is still free.

# What the result establishes

**A conditional route to relativistic duration.** If the allowable changes form a proper cone, if independent interventions are meaningful, and if the order minimizes the largest probability of enforced serialization at fixed dimension, Lorentz geometry follows. With the specified sampling and error assumptions, least sequential work then supplies its duration ratios.

**A rigorous limit on the claim.** An order of possible influences is already present. The same data admit a static description and, under uniform sampling, a global time reversal. The derivation supplies neither a physical cause of the optimization nor an explanation of experienced passage.

## Where to try to break the argument

The most consequential next challenge is to derive or refute the optimization principle from an independent constraint on physical processes. A candidate theory should predict its cone before the comparison statistics are measured. It should also specify which interventions observers can implement, how their records persist, and what operational measurement plays the role of a clock.

The next experimental challenge is to reduce the power of the verifier. The strongest error bounds permit a final joint check of records spread across many sites. A local observer with restricted access may see a different effective depth. Resolving this would determine how literally the proposed clock can be read from inside a network.

## Guide to the companion proofs

**Chapters 1–7** give reconstruction, the extremal result, one-bit simulation, stability and finite tests. **Chapters 8–12** treat chain probabilities, sample requirements and clocks. **Chapters 13–16** derive quantum link costs, curved clocks and count statistics.

**Chapter 2, Section 7** also connects chain probabilities to a problem about symmetric cones listed in 2021 by Oussi and Wysoczański. A classical beta integral evaluates their volume characteristic. Priority is unresolved.

**Chapters 17–21** investigate reversible interaction separately. Under local tomography, ball-shaped states, sharp directional tests and suitable independent local controls, the proposed proof requires three local state coordinates for reversible correlation generation. This concerns the state of a device. Connecting it to three physical spatial dimensions is a further question.

## Selected mathematical precedents

[1] Christ, A sharpened Riesz–Sobolev inequality, Theorem 6 https://arxiv.org/pdf/1706.02007

[2] Roy, Sinha and Surya, The Discrete Geometry of a Small Causal Diamond https://arxiv.org/abs/1212.0631

[3] Bachmat, Discrete spacetime and its applications https://arxiv.org/abs/gr-qc/0702140

[4] Krumm and Müller, Quantum computation and ball-shaped bits, Appendix B https://arxiv.org/pdf/1804.05736
