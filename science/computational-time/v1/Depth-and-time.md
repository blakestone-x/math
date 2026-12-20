# Can computational depth give rise to time?

**Research note   /   19 December 2026** 

Start with a list of events and the information each needs before it can run. Supply no durations, distances or master clock. What can a creature inside that network infer from its dependencies?

Our answer splits in two. A particular family of networks gives the time dilation of special relativity in one spatial dimension. A small change to the ordering rule produces durations that no Minkowski geometry can fit within any fixed factor, even with extra spatial dimensions. Different clocks can agree in both families. Page 10 tests clocks that travel with an observer.

<!-- FIGURE:overview -->

## The experiment that distinguishes them

Shuffle the events independently in several lists. An event precedes another only if every list agrees. Erase the lists, then count the longest sequence of dependencies between two events. Two lists and three lists have the same clock rule. Their large-scale durations obey different laws.

**Two rankings.** After one calibration, several different ways of counting repeated patterns converge to the same relativistic separation. The agreement survives for fixed routes made of straight segments.

**Three or more rankings.** Four ordered events suffice to expose a contradiction. Repeating the test over overlapping intervals rules out every fixed multiplicative tolerance. This holds even if the candidate geometry may assign any relation to incomparable events.

**Physical interpretation.** Depth alone does not select our spacetime. The special two-list rule already supplies a structure equivalent to light cones in 1+1 dimensions. A theory of nature would still have to derive the ordering rule, three spatial dimensions and the behavior of independent material clocks.

> Working paper with analytical proofs and synthetic experiments. The claims are model-specific and have not been peer reviewed. No priority claim is made.

# The assumptions behind a tick

## Events and dependencies

A finite partial order specifies which events must precede others. We write A < B for strict precedence. A link has no intervening event. For A < B, the interval consists of events strictly between them. Define H(A,B) as the greatest number of links from A to B. This is one plus the largest number of interior events in a chain.

With unit delays, immediately available side inputs and unlimited processors, H is the number of sequential layers needed to execute those dependencies following the starting event. A different circuit can compute the same output with a different depth. That difference matters for physical interpretation.

<!-- FIGURE:fork -->

## The modeling choice that changes the answer

Fix an integer k ≥ 2. On n labeled events choose k independent, uniformly shuffled rankings and retain their common comparisons. The rankings supply neither coordinates to an event nor durations in seconds. The model does supply a direction of dependence, a decomposition into events, the distribution of their order and a choice of what counts as a step.

For analysis we can couple the rankings to n independent uniform points in the k-dimensional unit cube. Sorting each column produces exactly the same distribution of rankings. Every open order interval becomes a box. Its volume V is the product of its side lengths. This is a proof device that also exposes the geometry implicit in the law.

## Competing clocks

Let P be a fixed nonempty finite pattern of dependencies that can occur in this model. A tick requires an induced copy of P. Count the maximum number of disjoint ticks that fit in an interval, with every member of a tick preceding every member of the next. Write this count as M. One event per tick gives ordinary interior height. Two incomparable events per tick require a different observation. A fork followed by a join is another example.

This class deliberately keeps the maximization rule. It does not include every physically possible oscillator. Any operational interpretation must pay for recognizing patterns and retaining records.

# When different clocks agree

**Theorem 1.** Fix k and P as on the preceding page. There is a finite positive constant c depending only on these choices. In the uniform-point coupling the following limit holds almost surely, uniformly over axis-aligned boxes R of volume V(R).

$$
\sup_R \left|\frac{M(R)}{c\,n^{1/k}}-V(R)^{1/k}\right|\ \longrightarrow\ 0 .
$$

The single-event case is classical [1–3]. The proof below adapts standard superadditivity to exact repeated patterns [4]. A copy needs only the specified relations among its members. Intervening unselected events are allowed.

## Proof

**Growth of the mean.** First use a Poisson process of intensity one in a cube of side t. The expected count g(t) is superadditive. Put cubes of sides s and t in succession on the diagonal of the larger cube and concatenate their witnesses. Every tick contributes a point to a chain. Sorting r points by the first coordinate leaves k−1 independent permutations. Each must be increasing. Thus the probability of height at least r is bounded by the expected number of such chains,

$$
t^{kr}/(r!)^k \ \leq\ (et/r)^{kr}.
$$

Summing above twice et gives g(t) = O(t) for large t. A unit cube has a positive chance of realizing P. Fekete's lemma on integers and monotonicity between them give g(t)/t → c in (0,∞).

**Fixed event count.** Couple all samples as prefixes of one independent sequence. Poisson counts of means (1−δ)n and (1+δ)n bracket n except on exponentially unlikely tails. The count M increases under insertion and is bounded by sample size, so the tail contribution to the comparison of means is negligible by Cauchy–Schwarz. Let δ decrease to zero to obtain E[M] ∼ c n^(1/k).

**Concentration.** Deleting one point loses at most one tick. All points outside any single optimal witness have deletion loss zero. For each coordinate the conditional mean minimizes mean squared loss given the others. Applying the Efron–Stein variance bound with the deleted sample as comparison gives

$$
\mathrm{Var}(M)\leq \sum_i \mathrm{E}\left[(M-M_{-i})^2\right]\leq |P|\,\mathrm{E}[M].
$$

Chebyshev's inequality is summable on every geometric subsequence. Monotonicity fills the gaps as the ratios decrease to one. Inside each rational box, accepted points are a uniform sequence, with sample fraction tending to its volume. Intersect the countably many probability-one events. Inner and outer grid boxes then squeeze all boxes uniformly by continuity of the volume power. This proves the theorem.

# From comparisons to relativity

## The shared duration law

For every pair of endpoints with positive coordinate increments, the previous theorem gives the same normalized limiting separation, regardless of which fixed realizable pattern is used.

$$
F_k(A,B)=\left(\prod_{j=1}^k (B_j-A_j)\right)^{1/k}.
$$

This can be stated entirely in terms of observations. Divide a pattern count in an interval by its count over the whole order. The difference from the k-th root of the fraction of events in that interval tends uniformly to zero. The ordinary empirical box counts converge uniformly by the same finite-grid argument. Absolute error is controlled. Relative error on tiny intervals need not be small.

The result holds simultaneously for any fixed finite collection of patterns. Randomly assigning events to different instruments with positive probabilities gives the same conclusion after each instrument calibrates to its own total. Each retained sample has the same ranking law. No independence between the resulting measurements is required.

## Two rankings

In this familiar case [5,6] call the two auxiliary coordinates u and v. The change of variables t = (u+v)/2 and x = (u−v)/2 converts the relation of precedence into the condition Δt > |Δx|. The depth law becomes

$$
F_2=\sqrt{\Delta u\,\Delta v}=\sqrt{(\Delta t)^2-(\Delta x)^2}.
$$

This is inertial time separation with the limiting signal speed set to one. For a fixed ordered list of waypoints, maximize separately over its intervals and add. First take the large-sample limit and then refine the partition of a smooth timelike path. The Riemann sums give

$$
\tau[\gamma]=\int\sqrt{1-(dx/dt)^2}\,dt .
$$

An out-and-back trip at 80% of the limiting speed accumulates 60% of the inertial duration. The cone came from the two comparisons. The square root came from the statistics of chains. The calculation assumes the waypoints. It does not explain what generates the trajectory or how a material clock travels along it.

## Can the instrument run inside the order?

Append a final receiver above every member of a pattern. This changes the finite pattern but preserves the calibrated limit. Each receiver can collect its predecessor histories, enumerate completed copies ending there and keep the largest count obtainable by appending a copy to an earlier compatible record. Induction gives the optimum by its last tick. This uses only past records and a start signal, but may require enormous memory and work. The maximizing history can change. Nothing requires one observer to have traveled along it.

# The four-event test

**Theorem 2.** Let A < B < C < D have images in future timelike order in Minkowski space. For their inertial separations, in any number of spatial dimensions, this ratio cannot exceed one.

$$
Q=\frac{\tau(A,C)^2+\tau(B,D)^2}{\tau(A,D)^2+\tau(B,C)^2}\leq 1 .
$$

**Proof.** Write X, Y and Z for the three successive future timelike displacement vectors. With the time-positive sign convention the denominator minus the numerator is twice the Lorentz inner product of X and Z. In the rest frame of X, this is twice the product of the positive time components. The size of the ambient space never enters the test.

<!-- FIGURE:overlap -->

Three events alone cannot expose this incompatibility. Every strictly positive triple of separations a, b, c with c ≥ a+b can be realized in 1+1 dimensions. Choose two future displacements with proper lengths a and b and relative rapidity whose hyperbolic cosine is (c²−a²−b²)/(2ab). The limiting depth law satisfies that inequality by concavity and homogeneity of the geometric mean. Equality allows collinear displacements.

## A sharp bound for all ranking counts

Replace each squared duration in Q by the same positive power p and evaluate with the limiting law. Over strictly ordered quadruples the exact supremum is

$$
\sup Q_p=\max\left\{1,\ 2^{1-p/k}\right\}.
$$

**Proof.** Rescale the outer box to unit volume. Call the volumes of AC, BD and BC respectively U, V and W. The two larger subboxes overlap exactly in BC, so U+V ≤ 1+W. Write r = p/k. For r ≤ 1, concavity and subadditivity give the inequality below. For r ≥ 1, convexity maximizes the sum at the allowed extremes 1 and W.

$$
U^r+V^r \leq 2^{1-r}(1+W)^r \leq 2^{1-r}(1+W^r)\qquad (r\leq 1).
$$

The next page gives limiting configurations attaining both bounds.

# The ranking rule leaves a measurable trace

## A witness with no coincident events

Use the all-zero and all-one corners for A and D. For 0 < ε < 1/4 take

$$
B=(1/2-\epsilon,\epsilon,\ldots,\epsilon),\qquad C=\mathbf{1}-B .
$$

As ε decreases to zero, the volumes U and V approach one half each and W approaches zero. This gives the larger ratio in Theorem 2 when p < k. For p ≥ k let B approach A with C fixed in the interior. The ratio approaches one. The witness can be contracted and shifted inside any open box. These limiting arguments use strictly ordered configurations throughout.

**The consequence.** The smallest power passing every four-event inequality is exactly k within this family. Ordinary relativistic separation passes at power two. The clock readings for k ≥ 3 fail even when every three-event test succeeds. This detects the number of independent rankings in the model. It does not measure the dimension of arbitrary spacetimes.

## Error tolerance

Suppose all target separations lie between a and b times the respective model values, for a common choice of units and 0 < a ≤ b. The distortion is K = b/a. The Lorentz inequality forces K ≥ √Q for each tested quadruple. If the allowed relative error is η in both directions then

$$
\eta\geq\frac{\sqrt{Q}-1}{\sqrt{Q}+1}\qquad (Q>1).
$$

For three rankings at ε = 0.01 the limiting ratio is 1.175370. At least one duration must change by at least 4.04% on a common relative-error budget (rounded). This statement uses a necessary inequality. Passing it cannot establish existence of an embedding.

## An intrinsic diagnostic

After the events have been selected, the test needs four interval heights and their causal ordering. No rank coordinates, tick units or target embedding are needed to calculate it. In samples one can search over ordered quadruples whose outer height exceeds a fixed positive fraction of the total. Uniform convergence in Theorem 1 controls these ratios because their denominators stay bounded away from zero after normalization. Dense samples approximate each fixed strict witness. For a fraction below one this restricted supremum therefore converges to the same value as above for any fixed p.

> A high ratio on one small interval is weak evidence. Finite samples fluctuate, even when the limiting geometry is exactly relativistic. Test a prespecified scale or study convergence under refinement.

# Why no constant tolerance can fix it

**Theorem 3.** For k ≥ 3, no map to Minkowski space of any finite dimension preserves all forward separations of the limiting law within a fixed multiplicative distortion. Incomparable pairs are unrestricted, unlike a faithful order embedding [7]. The map need not be continuous or linear. For large finite samples and each fixed distortion bound, even some macroscopic separations must fail.

## Proof by overlapping intervals

For m ≥ 2 set δ = m^(−k) and e = 1/5. Use the following endpoints for i from zero through m−1. Each repeated entry fills the last k−1 coordinates.

$$
P_i=\left(\frac{i/m}{1+\delta},\frac{ei}{m},\ldots\right),\qquad
R_i=\left(\frac{(i+1)/m+\delta}{1+\delta},1-e+\frac{e(i+1)}{m},\ldots\right).
$$

For i ≥ 1 the order is strict along P₀, Pᵢ, Rᵢ₋₁, Rᵢ. Apply the four-event inequality and sum. Intermediate outer terms cancel, giving the following requirement on the model durations F if the target map has distortion K.

$$
\sum_{i=0}^{m-1} F(P_i,R_i)^2
\leq K^2\left[F(P_0,R_{m-1})^2+\sum_{i=1}^{m-1} F(P_i,R_{i-1})^2\right].
$$

Each main interval has volume at least (1−e)^(k−1) / (2m). The outer volume is one. Each overlap has volume at most δ. The left side grows at least as a positive constant times m^(1−2/k). The bracket on the right is at most 1+1/m. This is impossible for any fixed K.

## Finite samples and curved targets

For each fixed K choose m giving strict slack. Move the configuration into the open cube and thicken each marker to a small neighborhood. All comparisons and the strict violation persist. With probability tending to one, each neighborhood contains a positive fraction of the sample, and uniform convergence controls all representative choices. Every tuple must fail on some required pair. Averaging over independently selected representatives implies at least a positive constant times n² failed pairs, all of macroscopic height. The constant can be tiny and depends on K and k.

The supplement proves a continuum extension to smooth, strongly causal curved spacetimes [8] using local bounds on the derivative of squared separation. It concerns a single map on an open box. It gives no uniform curvature estimate for changing target manifolds.

# How badly must a finite network fail?

**Theorem 4.** Fix k ≥ 3. For each sampled order let K* be the smallest achievable distortion, taking an infimum over all scales, maps and finite Minkowski target dimensions. Test every comparable pair in its forward direction. Count links in H and allow all relations on incomparable pairs. With probability tending to one, for constants depending only on k,

$$
c_k\frac{n^{1/k}}{(\log n)^{1+1/k}}\leq K_*\leq C_k n^{1/k}.
$$

Therefore the ratio of log K* to log n tends in probability to 1/k. The logarithmic gap is unresolved here. The estimate concerns asymptotic growth. Its constants are not a practical finite-size calibration.

## The mechanism behind the lower bound

Inside a large interval take P < R < Q < S. In a proposed spacetime representation suppose that PQ and RS each last at most W, yet PS lasts at least U. The common segment RQ must make little progress, even when measured in the rest frame of a larger enclosing interval of duration T. Expanding the Lorentz inner products gives

$$
\Delta t_{\rm outer}(R,Q)\leq 2T(W/U)^2.
$$

Three rankings let one arrange a long step in one coordinate while the other two independently make the overlapping intervals thin. Repeating this across k coordinates bounds the time spanned by an inner interval. The nested construction in the supplement uses about log n levels. At every level the two thin intervals have height at most a constant times log n. The combined interval has height at least a constant times the k-th root of (n / log n).

If K is too small, every level contracts the allowed duration by a factor at most exp(−3). At the final level even a single link cannot fit. The proof controls every candidate map at once, including maps chosen after seeing the sample. The upper bound follows by assigning each event its longest past-chain length on a single time axis.

## A limit that must be kept separate

For two rankings the continuum law is exactly flat. Rare short intervals nevertheless force unbounded distortion if every microscopic pair must fit. The supplement gives a lower bound proportional to (log n / log log n)^(1/4). This is why Theorem 1 uses absolute error after normalization.

> Full details of Theorem 4, including the placement rule, probability estimates and frame bounds, are in hinge.md. The independent macroscopic, microscopic and curved-target proofs are in obstructions.md.

# A direct numerical stress test

We fixed the four markers from page 6 at ε = 0.01 and sampled the remaining events. Each interval counted all markers strictly inside it. Every reading uses the same order within a trial. Across 896 trials we compared the ratio of squared link counts with the geometric upper bound one. A separate quadratic algorithm agreed on 7,000 small interval calculations.

<!-- FIGURE:experiments -->

## What the experiment says

At 262,144 unmarked events, the mean for two rankings was 0.9873 with Monte Carlo standard error 0.0034. For three rankings it was 1.1798 with standard error 0.0072. The corresponding analytical limits are 0.9904 and 1.1754. The large-sample predictions follow from the proof. No curve was fitted to these means.

**Finite-size control.** At that size, all 24 three-ranking trials violated the inequality, as did 7 of 24 two-ranking trials. These are exact failures to fit the sampled distances. Treating each as evidence against a continuum limit would give misleading conclusions. The experiment measures one quartet per trial and cannot establish the growth rate in Theorem 4.

## Does dividing a route change the result?

In a separate two-ranking experiment we compared an unconstrained maximum with a maximum required to pass through marks on the diagonal. Both optimizations used the identical augmented order. At 262,144 events, one midpoint reduced the maximum by 0.71% on average. Requiring 512 equal segments reduced it by 12.15%. Each estimate uses 240 trials.

The sparse loss vanishes as a fraction. For a segment count asymptotic to the square root of n, the probability of losing more than 9% tends to one in this marked model. These statements concern alternative maximizations. Logging a single continuous clock more often always leaves its telescoping total unchanged.

# Two clocks that travel together

## A test with no rankings at all

Take any finite network of dependencies. Give every event two independent fair bits, also independent across events. After departure each arrival gives clock A two units if the first bit is one and zero otherwise. Clock B gives two units if the second bit differs from the preceding second bit, starting with a stored zero. B carries one bit of memory. Each device emits a pulse locally. The accumulated record grows with the trip.

On a fixed route both clocks average one unit per link. B’s change indicators are independent fair bits because their cumulative parity recovers its input sequence. Agreement holds even if each next step is chosen from past observations alone. Simultaneous agreement on every possible route is a stronger demand.

<!-- FIGURE:diamonds -->

## Theorem 5. When uniform agreement holds

Consider a family of routes starting at one vertex, with a fixed bound on outgoing links. Each route has between m and Cm links for fixed C. Choose the family independently of the bits. As m grows, the largest absolute difference between clocks, divided by m, goes to zero in probability if and only if the logarithm of the number of routes is o(m).

For both clocks to recover the depth between their endpoints uniformly, a second condition is necessary and sufficient alongside the first. Every route must fall short of its endpoint depth by at most o(m), uniformly. The proof uses a covering argument and a bound for sums of random signs [9]. The supplement carried.md proves the general version without the branching bound.

## A difference that survives averaging

Repeat the split and reunion. On every fixed route both readings divided by depth approach one. Now inspect both A bits at each split and choose the larger. The probability of a one rises to 3/4 at that step and stays 1/2 at reunion. A approaches 1.25 times depth while B approaches depth. Averaging over all 4,096 assignments in the diagram gives 5 and 4 under selection, versus 4 and 4 on a fixed route.

> Reading the alternatives before committing is extra information. This is a counterexample to uniform agreement. It predicts no discrepancy for a traveler who only sees each input on arrival.

# Six checks on the interpretation

## 1    What a clock knows about its past

Two branches of 100 and 50 links meet. A planner can give the long branch unit steps and the short branch double steps. A clock restricted to unlabeled dependency histories must agree at step 49 on both branches. If all links advance at least one tick, the last link of the short branch must jump by at least 51. Appendix 1 proves the sharp general bound. A global timestamp and a record carried on a route answer different questions.

## 2    What specifies the order

Appendix 2 shows how exchangeability, exact consistency under subsampling, two-order realizability and a discrepancy test together force the random two-ranking law. Removing exact consistency allows a small planted chain to dominate depth while all fixed-size suborder statistics converge correctly. This supplies an independent check on the generating assumptions.

## 3    What geometry can be learned

A metric multiplied by a positive function squared and an event density divided by that function to the spacetime dimension give the identical sampled order law. Curvature and clock rates can differ. Appendix 3 constructs a conditional redshift and shows why identifying a separately postulated physical metric requires more input.

## 4    What optimal prediction reveals

For the reversible operation (z,w) → (zw,z) on unit complex numbers, the minimum multiplication depth for j iterations is the base-two logarithm of Fibonacci number j+2 rounded up, under the specified operations. Fixed finite phase sets recur and give zero growth rate at long times. Appendix 4 proves the lower bounds and specifies the assumed precision.

## 5    What a quantum observer can infer

If asynchronous observations may occur after any downward-closed set of gates, one global depth usually leaves multiple possible work transformations. For n independent flips there are 2^n − 1 distinct nonempty subsets at depth one. Appendix 5 derives an exact memory bound and gives a reversible procedure for explicitly recording depth.

## 6    What could falsify the theory

Appendix 6 distinguishes a measurable property of a sampled order from a prediction for laboratory hardware. A physical theory must explain how matter produces records, which microscopic events count, and why two different types of clocks agree after a single calibration.

# What would count as a physical proof?

## The surviving question

Can a law specified entirely on unembedded events generate the observed causal structure, together with at least two independently constructed clocks that recover the same accumulated time on every suitable route? An affirmative answer inside a model would be progress. Connecting the model to nature would require testing its predictions against alternatives.

Three assumptions currently do substantial work. First, directed dependence already supplies an orientation. Second, the distribution of comparisons controls the limiting cone. Third, matching a traveling clock to a maximum over possible histories requires a route selection law. The derivations explain neither a universal rate in seconds nor the subjective passage of a present moment.

## A discriminating next experiment

Replace the two rankings by a generative rule that can be stated using local predecessor records alone. Freeze the rule before selecting probes. Derive two local pulse generators from the rule itself. Replace the independent fair bits of Theorem 5 with signals produced by the network. Let both carry their readings forward without revising an earlier record. Use a single reference interval for calibration.

On held-out routes, test whether disagreements vanish under refinement. Separately estimate the causal cone and dimension. Test the four-event inequality on macroscopic, locally flat regions using inertial separations. Reject a candidate on persistent violations, inconsistent clock ratios or the wrong dimension. A pass leaves open many alternatives. If a static history and an executing process give identical probabilities for every possible record, they also give identical probabilities for any decision based on those records. No internal experiment could then distinguish the two.

## Selected literature

[1] Bollobás & Winkler (1988). The longest chain among random points in Euclidean space. https://doi.org/10.1090/S0002-9939-1988-0943043-6

[2] Bollobás & Brightwell (1991). Box-spaces and random partial orders. https://digitalcommons.memphis.edu/facpubs/4321/

[3] Baik, Deift & Johansson (1999). Longest increasing subsequences and their fluctuations. https://arxiv.org/abs/math/9810105

[4] Albert (2005). Longest subsequences avoiding a pattern, Theorem 2. https://arxiv.org/abs/math/0505485

[5] Brightwell, Henson & Surya (2008). A 2D model of causal set quantum gravity. https://arxiv.org/abs/0706.0375

[6] Surya (2019). The causal set approach to quantum gravity, especially §4.3. https://doi.org/10.1007/s41114-019-0023-1

[7] Felsner, Fishburn & Trotter (1999). Finite three-dimensional partial orders which are not sphere orders. https://doi.org/10.1016/S0012-365X(98)00314-8

[8] Minguzzi (2019). Lorentzian causality theory. https://doi.org/10.1007/s41114-019-0019-x

[9] Bednorz & Latała (2014). On the boundedness of Bernoulli processes, Theorems 2.5 and 2.7. https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n3-p08-p.pdf#page=10
