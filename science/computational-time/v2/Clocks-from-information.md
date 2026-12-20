# Can information select three dimensions and a clock?

**Research note   /   19 December 2026**

Could the same rules that let a computer correlate two inputs also determine how a clock ticks? We found a model where the answer is yes, and a limit on what its clocks can tell us.

The inputs are possible preparations, measurement outcomes and rules for combining devices. No spatial coordinates, durations or master clock are supplied.

<!-- FIGURE:overview -->

## What each assumption buys

**A pair experiment picks the shape.** One special preparation of two carriers must prevent two yes answers whenever some possible input would make that test fail with certainty. This forces the space of positive measurement outcomes to have a Lorentz cone. Its dimension is still free.

**A reversible interaction picks the dimension.** With local measurements sufficient to characterize joint states, interchangeable pure inputs and a nonclassical ball of states, a gate that creates correlations requires three independent state coordinates for identical carriers. We give a candidate proof of a previously conjectured extension to weaker controls [1,2].

**A circuit supplies the clock.** In a qubit realization, ask which filters can extend each other. Sample checkpoints using random gates. After calibration, the longest chains approach a relativistic time separation. Four probe records reproduce every interval membership statistic on a fixed route exactly. Keeping the full counts produces an obstruction across routes.

> This is a conditional result in a model of information processing. Identifying the order of measurement probabilities with the causal order of events in nature is an additional physical hypothesis. Neither that identification nor the passage of a present moment has been derived.

# How the pair experiment fixes the shape

## No measuring rods required

A binary test x is its list of yes probabilities on all possible preparations. Mixing preparations mixes probabilities linearly. Work in the finite-dimensional space of affine functions on states. Let C consist of functions that are nonnegative everywhere, and let u return one on every state. Assume every function between zero and u can be tested.

Call x blind if some input makes yes impossible. These tests are exactly the boundary of C within the allowed range. For a fixed preparation of a pair, let β(x,y) denote the probability that both tests say yes. Assume separate linearity and symmetrize the arms. Write q(x) = β(x,x) and h(x) = β(u,x). Let ε be the largest double-yes probability over blind tests.

## Theorem 1. A quantitative prediction

For ε < 1/4, the section h = 1 admits Euclidean coordinates centered on u. In coordinates x = tu + z with h(z) = 0, the response and the allowed section obey

$$
q(x)=t^2-|z|^2,\qquad
B_{\sqrt{1-4\epsilon}}\ \subseteq\ \{z:u+z\in C\}\ \subseteq\ B_1 .
$$

At ε = 0 the section is exactly a ball. At 1% uniform error it contains a ball of radius about 0.9798 inside the unit ball. Neither the number of coordinates nor smoothness enters the error estimate.

## Proof in four steps

**1.** Scale any boundary direction to the largest X below u. Its complement Y = u−X is also on the boundary. Put a = q(X), b = q(Y). Both lie between zero and ε.

**2.** Since q(u) = 1, expansion gives 2h(X) = 1+a−b. Thus h is strictly positive on nonzero cone elements and the section h = 1 is compact.

**3.** At every boundary point of that section, q equals 4a/(1+a−b)². This increases in both variables in the stated range, so it is at most 4ε.

**4.** On a ray u+sz in the section, q = 1+s²q(z). It must drop below one at the boundary. Thus −q is positive definite on the directions z and defines the displayed Euclidean norm. The two radius bounds follow at once.

> The premise concerns every blind test and the same pair preparation. A few successful settings cannot establish it. The derivation and its exact error for arbitrary norm balls are in leakage.md.

# Why three coordinates survive

At zero leakage, the dual of the round cone is round, so normalized states form a ball of dimension d. Exclude d = 1, the ordinary classical bit. Let d be at least two. We now ask what a reversible gate can do across several such carriers, called wires.

## Conditions on the computer

**Preparation.** Independent states can be prepared. A reversible control acting on one wire can take any pure input to any other, to arbitrary accuracy. This requires transitivity on the sphere. It need not supply every rotation.

**Readout.** Joint states are determined by all probabilities of simultaneous local tests. Operations on one wire alone cannot signal to others. Reversible gates preserve mixtures and have inverses.

**Interaction.** At least one gate takes a product input to a correlated output. Wire swaps and independent changes of basis cannot achieve this.

## Theorem 2. Candidate resolution of a circuit conjecture

For any finite collection of ball wires of dimensions at least two, if none has dimension three, every such gate is a permutation of equal-dimensional wires followed by individual orthogonal maps. Consequently, for identical wires with a genuine interaction, d must equal three. Ordinary complex qubits realize that possibility.

Masanes and collaborators analyzed two wires [2]. Krumm and Müller proved the arbitrary-wire result for connected gates with all local rotations and proposed weakening that symmetry in Appendix B [1]. Müller later highlighted the seven-dimensional case [8]. Our argument covers transitive controls and allows disconnected gates. It uses the established classification of connected groups acting transitively on spheres.

## The step that closes the exceptional case

A generator describes an infinitesimal reversible change. Positivity forces each local matrix block into a small linear space where normalized trace equals the scalar entry. This identity survives tensor products. The exceptional seven-dimensional symmetry permits a candidate coupling with coefficient S. A commutator isolates its square, forcing

$$
\mathrm{tr}(S^2)=0.
$$

Compactness makes the eigenvalues of S purely imaginary and the matrix diagonalizable. A nonzero S would have strictly negative trace of its square. The contradiction eliminates that coupling. The accompanying proof addresses the other symmetry groups and disconnected gates separately.

> The three coordinates describe a state ball. Their interpretation as spatial directions comes only after the event rule on the next page. The extended gate proof needs external scrutiny.

# How a chain becomes a duration

## The physical assumption to scrutinize

Let possible measurement effects serve as checkpoints. Put A before B if B has higher yes probability on every input, then erase the probabilities. In a quantum circuit this describes when one filter can extend another, as shown on page 6. The extra assumption is to count the possible steps as dependencies. Ordinary measurement theory gives no such requirement.

Draw n events uniformly in the region between zero and u using affine volume. Between two marked events count H, the largest number of successive links in a chain. This is parallel execution depth for unit delays, unlimited processors and available side inputs. Its value is independent of how the event list is sorted.

## Theorem 3. A general limit for dependency clocks

On any closed, pointed, full-dimensional convex cone C of dimension D, with uniform sampling at increasing density ρ, the longest chain between fixed endpoints has a continuous limiting shape T, almost surely as density grows.

$$
\rho^{-1/D}H(A,B)\longrightarrow T(B-A).
$$

The proof also covers a clock that counts the greatest number of successive repetitions of a fixed finite realizable pattern. Every member of one repetition must precede every member of the next. Different patterns can have different calibrations. The convergence controls absolute error uniformly on bounded regions. Earlier random-order results cover important symmetric cases [3].

**Proof idea.** Concatenating witnesses makes the expected count superadditive along a ray. Independent positive linear functionals bound its growth by an ordinary coordinate order. At a boundary ray, choose one functional vanishing there to force zero normalized growth. Deleting one sampled point can cost at most one repetition, and only points on a chosen optimal sequence can matter. This controls fluctuations. Finite grids then squeeze the interval counts.

## Why the pair sensor and the chains agree

At zero leakage the cone is Lorentzian. Linear transformations preserving the future cone and its quadratic form can move any positive interval to a rest interval of the same q. Their volume Jacobian has absolute value one. The sampling intensity and all the pattern comparisons are unchanged. Homogeneity therefore forces

$$
\frac{T(x)}{T(u)}=\sqrt{q(x)}=\sqrt{t^2-|z|^2}.
$$

The geometric expression is now an output. A second device can read the same value using the pair experiment. Their shared dependence on the chosen positive cone remains essential.

# How hard is it to imitate relativity?

## An order test that singles out the geometry

For four ordered events form Q from the measured durations of two overlapping intervals, their full span and their overlap. In the formula below A, B, C and D are event labels. The exponent p is positive. Write T(A,B) for T(B−A).

$$
Q_p=\frac{T(A,C)^p+T(B,D)^p}{T(A,D)^p+T(B,C)^p}.
$$

For every continuous positive homogeneous clock that vanishes on the boundary of its cone, the least possible power passing Q ≤ 1 on every ordered quadruple is at least two. Attaining two forces a Lorentz cone and a Lorentzian clock. This works in every dimension above one.

**Why two?** Take boundary vectors a,b whose sum lies inside. Compute Q using the three successive steps (a,b,a) and then (b,2a,b), understood as limits. The two ratios multiply to 2^(2−p). For p below two, at least one exceeds one.

**Why quadratic?** At power two the test with identical first and last steps gives midpoint convexity of the squared clock along positive directions. On two boundary rays a,b this makes T(b+sa)²/s nondecreasing for s positive. Swapping a and b and using homogeneity makes it nonincreasing. Thus the square is linear along boundary directions. Interpolation and homogeneity make it a single quadratic form, with exactly one positive direction.

## Theorem 4. Even a coarse fit forces the cone

Suppose every finite configuration in one open region can be fitted to Minkowski time within one fixed multiplicative factor. Each fit can use a different nonlinear map, scale and number of spatial coordinates. Test only forward ordered pairs. Then a single linear fit works with the same factor. In particular the source cone must be Lorentzian.

**Proof idea.** Normalize two anchors and take limits of the spatial inner products on a dense sequence. This gives a map into a Hilbert space with one time coordinate. Monotonicity lets us fill gaps. A theorem of Duda [4] gives a point of differentiation. At that point the derivative pulls the target clock back to a quadratic form. The two-sided bounds make it positive inside and zero on the entire boundary, fixing the cone.

> In every other cone, even at fixed coarse tolerance, some positive fraction of macroscopic pairs must fail in sufficiently large random samples. That fraction can be tiny. See distortion.md for the proof and the separate curved-target statement.

# Which circuits can extend each other?

## A rule expressed entirely in gates

Now specialize to ordinary complex quantum circuits. A filter has a surviving output and a loss output. Its surviving amplitude K is a matrix that cannot increase a vector’s length. Two surviving branches differing by an output change of basis have the same continuation options. Write A for the accumulated probability of loss, represented as a measurement effect.

$$
A=I-K_A^\dagger K_A,\qquad K_B=L K_A .
$$

Ask whether one more filter with surviving map L can turn the first surviving branch into the second. For an invertible K at the first checkpoint, solving for L gives

$$
I-L^\dagger L=(K_A^{-1})^\dagger (B-A) K_A^{-1}.
$$

A strictly contractive extension exists exactly when B−A is positive definite. This is the probability order used on page 4. It arises here from the algebra of possible compositions [11]. The arrows indicate which output can feed which input. There is still no elapsed time assigned to them.

## Sampling without a spacetime measure

Prepare a qubit and a clean auxiliary qubit. Draw a uniformly random two-qubit unitary using Haar measure, then split its outputs by the auxiliary result. The loss effect is exactly uniform in the four real matrix entries on the allowed region. This is a known random-measurement theorem [12]. The choice of two output branches of equal size matters.

Each sampled gate gives one checkpoint. A chain from zero to identity can be implemented as a sequence of filters, registering the first tap at which the probe is lost. The surviving maps telescope. The effect for loss between any two checkpoints is their difference.

## The finite record theorem

Send two independent singlet pairs through four copies of the chosen route. For each interval ask just one question. Did all four losses occur inside it? For interval increment E the probability is

$$
\Pr(\mathrm{all\ four\ inside})=(\det E)^2
=\Pr(\mathrm{one\ fresh\ checkpoint\ inside}).
$$

The second equality follows from a change of matrix coordinates. Intersections of intervals on a route are intervals or empty. Inclusion-exclusion therefore gives the same joint law for every window on a fixed route, even before taking a limit. The chosen route must be independent of the fresh checkpoints.

> There is a converse. If a fixed number of simultaneous probes reproduces the interval law this way for every qubit route, the point distribution must be uniform, the number of probes must be four and the input must lie in the total-spin-zero subspace.

# What a single history cannot record

## Keep one more piece of information

Four probes reproduce the interval membership of one random point. Can each checkpoint also carry a single cumulative count of losses, valid whichever route is chosen? For ordinary scalar tests, independent uniform thresholds provide exactly those counts. With quantum tests even the parity of a count can defeat such a description.

<!-- FIGURE:parity -->

Each of four routes goes from zero through one E and one F to the identity. Count how many probes are lost in the middle interval. Give an even count score +1 and an odd count score −1. Write C for its mean, indexed by the two choices. A shared count at each checkpoint would give each one a fixed parity sign on a run. The middle score is the product of its endpoint signs. For four such signs, elementary algebra gives the CHSH bound [13].

$$
S=C_{00}+C_{01}+C_{10}-C_{11}\leq 2.
$$

For the explicit qubit gates in Circuit-records.pdf, the first three correlations are each 0.836211 and the last is 0.240149. The predicted score is **2.268484**. Direct enumeration of 81 labelled outcomes on each of four routes confirms the calculation. No run is discarded. This is a theoretical prediction.

## A classification for finite matrix algebras

Allow any finite direct sum of complex matrix algebras. Require a fixed preparation measured separately on each probe, with all-in-window probabilities matching affine interval volumes. Then a common cumulative count reproduces every route exactly if and only if all the observables commute. Otherwise the supremum discrepancy of the middle count distributions is at least 0.04056 in total variation, using suitably chosen routes.

> The shared description of interval membership survives. The additional count cannot always be assigned independently of which other checkpoints are measured. This result allows contextual simulations and says nothing by itself about a moving present.

# A clock an observer can carry

## The qubit realization

The model with three coordinates has a familiar realization. A binary measurement of a complex two-level system is represented by a Hermitian matrix E between zero and identity. It passes on a state ρ with probability Tr(Eρ). An increase on all states means the matrix difference is positive definite. Expanding in the three Pauli matrices shows where the coordinates enter [5,6].

$$
E=tI+x\sigma_x+y\sigma_y+z\sigma_z,\qquad
\det E=t^2-x^2-y^2-z^2 .
$$

Prepare a pair in the antisymmetric state, the equal superposition of 01 and minus 10. Testing E on both halves gives double-yes probability p = det E. In particular a blind test never passes twice. A scalar test tI gives probability t². The same preparation works for every E.

## Turning coincidence into elapsed time

Let the expected pulse count depend only on p. Require that splitting one straight step into parts leave the total mean unchanged. On scalar steps the resulting nonnegative function of t is additive, hence linear. Setting the gain λ at E = I fixes the mean on all increments at λ√p.

An exact randomized device can generate these pulses [7]. Draw a Poisson number of requests with mean λ. For each, repeat fresh pair measurements until success, emitting one pulse. After failure number j abandon that request without pulsing with probability 1/(2j). The binomial series gives a pulse probability of √p per request. The count is therefore Poisson with the required mean.

## What the device can actually know

On a prescribed sequence of steps its expected reading divided by gain is the sum of local durations. Straight subdivisions leave the entire count distribution unchanged. For a smooth path of increasing effects the sum approaches

$$
\int\sqrt{\dot t^2-\dot x^2-\dot y^2-\dot z^2}\,ds.
$$

Dots are derivatives with respect to an increasing path parameter s. The device needs repeated access to the increment E = B−A. A measurement with three outcomes A, B−A and I−B provides it. Separate black boxes for A and B cannot give an exact finite certificate. At A = B = I/2 every finite sequence of outcomes already has positive probability.

> The construction generates a record along a given path. It still needs a law producing that path and enough resources to repeat the experiment. Its own computation has a cost.

# A link between dimension and query cost

## An integer seen three ways

Replace a two-level quantum system by one with r levels, where r is at least two. Uniform affine sampling of measurement effects gives the normalized depth below. The ambient real dimension is r². These Hermitian geometries have appeared before [5].

$$
T(E)=(\det E)^{1/r}.
$$

Within this family the same integer r answers three questions.

**Order.** What is the smallest power that passes every four-event test? The determinant inequality follows by expanding squared minors of concatenated matrix factors. A diagonal example rules out every smaller power.

**Assembly.** What is the fewest elementary positive directions needed for a sum of positive depth? Each extreme ray contributes only rank one. A full-rank sum requires r, and an eigenbasis supplies them.

**Observation.** How many destructive queries can certify positive depth with zero false positives and nonzero acceptance on the identity? The minimum is r, even with entangled inputs, retained memory and adaptive choices.

## Theorem 5. Optimal error with fewer queries

For k uses, the least possible worst acceptance on blind tests, divided by acceptance on the identity, is

$$
\epsilon_*(k,r)=\max\{0,1-k/r\}.
$$

Follow the branch where all responses are yes. In any basis, at most k basis labels can appear in k query slots. Averaging over which one is omitted shows that a test blind to one basis direction passes at least a fraction 1−k/r as often as the identity for some direction. The normalized antisymmetric preparation attains the bound for k ≤ r. At k = r its all-pass probability is the determinant. The full spectrum-dependent calculation is in probes.md.

## Precision has a price

With access only to a coin of bias p, the exact minimum expected queries to generate a count M of law Poisson(λ√p) is E[⌈M/2⌉]/p for p > 0. Each finite transcript producing m pulses needs at least ⌈m/2⌉ successes because its probability near zero cannot exceed the desired output probability. The supplement constructs a procedure attaining the bound.

Giving the device individual responses and retained quantum references changes the cost [10]. For a fixed positive definite qubit increment split into m equal steps, the expected work for one local Bernoulli pulse per step can fall from quadratic to linear in m. The two interfaces supply different information.

# What the simulation actually measured

We sampled **364 independent networks** of complex two-level measurement effects, using their raw matrix entries and positivity comparisons. The code never used a spacetime distance to compute a chain. A separate algorithm agreed on 2,250 small height calculations.

Two routes connect zero to the identity. One passes through a single diagonal marker with entries 0.9 and 0.1. The other uses four steps pointing in tetrahedral directions. Both should accumulate 60% of the direct time in the continuum. Each route and its direct comparator use the same marked network.

<!-- FIGURE:experiment -->

## A finite-size discrepancy worth keeping

At 131,072 background events, the two-step depth ratio was 0.539 ± 0.010 and the four-step ratio was 0.505 ± 0.013. Errors are one Monte Carlo standard error over 12 trials. Neither reached 0.60. The simulations establish no rate of convergence. Longest chains in these four-dimensional orders are short. A direct chain had only 41 links on average at the largest size.

A second estimator uses counts alone. The fraction of events in an interval approaches the fourth power of its duration, because affine volume scales as the square of the determinant. Taking the fourth root of the pooled mean segment fraction and multiplying by the number of steps gave 0.601 and 0.604. This estimator uses the dimension prediction explicitly.

> The pairwise comparability rate was 0.1004 at the largest size. The exact value from integrating over the matrix entries is 0.1000. This checks the sampler. It supplies no independent evidence that nature is made of these events.

# Where the proposal can fail

## The strongest objection is physical

In a laboratory, the fact that one test passes more often than another on every possible input does not mean one caused the other. The connection to spacetime rests on a rule that promotes those comparisons to dependencies. There is a precise shortcut even when every final click label must be preserved.

**A 1,024-step route can be read in ten rounds.** Split its possible loss labels in half, measure which half, then divide that half again [11,14]. The balanced tree preserves all final joint label statistics. Ten binary decisions are also necessary if only those decisions supply the label. This assumes the route is known in advance and the gates can be redesigned. It leaves open the case of an observer who needs each intermediate result before choosing the next operation.

## Four ways to challenge the result

**1. Break the symmetry proof.** Check the trace identity in dimension seven and the treatment of disconnected gates. Finite matrix checks cannot replace the argument.

**2. Change the elementary unit.** Two independently prepared bits can distinguish four inputs [9]. In general k perfectly distinguishable inputs force at least 1−2/k worst-case double-yes probability on blind tests. Two bits already force at least 50%. The exact pair condition cannot hold at every level of composition.

**3. Vary the dynamics.** A change of event density changes the chain clock. A law for physical motion must account for the density, the route taken, dissipation, readout costs and interactions with other matter. A local ordered cone does not give Einstein’s field equations.

**4. Demand an observable difference.** If a static set of records and a process executing those records give identical probabilities for every internal experiment, then no such experiment distinguishes them. Explaining elapsed duration leaves the existence of a moving present unresolved.

## The next decisive calculation

Give each circuit an internal rule that makes each link on a route necessary to produce a later record. Permit an observer to use only resources created by that circuit. Test whether two routes of equal predicted duration still agree when the observer pays for preparing probes, storing records and waiting for rare outcomes.

A persistent mismatch would rule out that implementation.

> Status on 19 December 2026. Mathematical research draft. The results have received internal checks only. No publication priority, experimental discovery or resolution of the physical nature of time is claimed.

# Evidence and reading guide

## Where to check the proofs

**Dimension.** The accompanying paper on reversible gates gives a short proof of the transitive-control result, followed by an extension to mixed systems. In that extension even three-dimensional auxiliary wires cannot enable reversible correlations involving another ball dimension. The archive includes alternative arguments and exact matrix checks.

**Geometry.** The file leakage.md gives the pair-test proof and the limit imposed by composition. The file depthshape.md proves uniform convergence and the four-event characterization. The files stability.md and distortion.md treat finite error, nonlinear fits, large samples and the local curved-target restriction.

**Records.** Circuit-records.pdf derives extension, uniform sampling, the finite record theorem and the count obstruction. The files probes.md, filters.md and factory.md give the query bounds and pulse algorithms under different forms of measurement access.

**Reproduction.** The archive includes the test programs, sampler, raw trials and a verification script. The simulations illustrate the model. No laboratory observations enter.

## Selected primary literature

[1] Krumm & Müller (2019). Reversible computation with ball state spaces, Theorem 1 and Appendix B. https://arxiv.org/pdf/1804.05736

[2] Masanes, Müller, Pérez-García & Augusiak (2014). Entanglement and the Bloch ball, Table I. https://arxiv.org/pdf/1111.4060

[3] Bollobás & Brightwell (1991). Box-spaces and random partial orders. https://doi.org/10.1090/S0002-9947-1991-0986685-9

[4] Duda (2005 preprint). Cone monotone mappings, Corollary 5.4. https://arxiv.org/pdf/math/0510678#page=10

[5] Brody & Hughston (2004 preprint). Theory of quantum space-time, §§3–4. https://arxiv.org/pdf/gr-qc/0406121

[6] Busch & Schmidt (2008 preprint). Coexistence of qubit effects. https://arxiv.org/abs/0802.4167

[7] Mendo (2018 revision). Bernoulli factories for power series, Theorems 1–2. https://arxiv.org/pdf/1612.08923

[8] Müller (2020 preprint). Probabilistic theories and reconstructions, before §4.3. https://arxiv.org/pdf/2011.01286#page=33

[9] Matsumoto & Kimura (2022 revision). Information storability and state-space asymmetry. https://arxiv.org/abs/1802.01162

[10] Huber (2016). Nearly optimal Bernoulli factories for linear functions. https://arxiv.org/abs/1308.1562

[11] Douglas (1966). Majorization, factorization and range inclusion of operators on Hilbert space. https://doi.org/10.1090/S0002-9939-1966-0203464-1

[12] Heinosaari, Jivulescu & Nechita (2020). Random positive operator valued measures, Cor. 5.14. https://arxiv.org/pdf/1902.04751

[13] Clauser, Horne, Shimony & Holt (1969). Proposed experiment to test local hidden-variable theories. https://doi.org/10.1103/PhysRevLett.23.880

[14] Andersson & Oi (2008). Binary search trees for generalized measurement. https://arxiv.org/abs/0712.2665
