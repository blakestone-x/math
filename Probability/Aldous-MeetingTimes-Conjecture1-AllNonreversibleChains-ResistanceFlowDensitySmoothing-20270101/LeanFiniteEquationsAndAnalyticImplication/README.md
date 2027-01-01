# Aldous meeting times: finite Poisson equations, exact resistance comparison, and density/killed ODE bounds

Formal companion to [the source manuscript](https://github.com/blakestone-x/math/blob/792e2a5d3f810dc62a30c38a6d4df3e05b9a7fba/Probability/Aldous-MeetingTimes-Conjecture1-AllNonreversibleChains-ResistanceFlowDensitySmoothing-20270101/paper.md), immutable commit 792e2a5d3f810dc62a30c38a6d4df3e05b9a7fba, Git blob 584642ff88d0f6096c807c12a2435ff4730a37db, SHA-256 d2fbd1dd8e114bcb8dda629e5dea7863c38eeadab6bf46992b1be8a3f3acddbb.

The source addresses Conjecture 1 in Aldous (1991), *Meeting times for independent Markov chains*, printed p.187. This Lean companion establishes the complete finite-equation and analytic implication, including the same explicit constants, from the standard finite-state probabilistic identities used in the manuscript. It does not construct a continuous-time stochastic process, prove Dynkin's stopping theorem from a path-space model, or formalize the CTMC Markov-property-to-tail bridge as a probability theorem.

## Actual propositions

For an arbitrary finite vertex type V, the generator is literally `gen q f i = ∑ j, q i j * (f j − f i)`, with nonnegative rates (q i i may be set to 0 without changing the generator), positive stationary masses pi, stationary balance, and total mass one. The conductances are the manuscript's exact symmetric rates `c i j = (pi i*q i j + pi j*q j i)/2`; energy is one half the ordered double sum, equivalent to the manuscript's unordered-edge convention.

- `AldousMeeting.hitting_target_eq` proves equation (7) from stationary balance and the off-target Poisson equations.
- `AldousMeeting.occupation_identity` derives equations (8)–(9) from the actual nonnegative occupation vector, its terminal coordinate zero and expected directed-passage divergence (11), by finite summation against the hitting Poisson equation. `commute_occupation`, `avgFlow_divergence`, `avgFlow_capacity` establish (9), (13) and (14).
- `AldousMeeting.passage_resistance` proves, for every real f and every pair x,y, (f(x)−f(y))² ≤ (N−1)(h(x,y)+h(y,x)) E(f). This is precisely the finite variational inequality in Lemma 2. `all_pair_resistance` derives its uniform 2(N−1)H bound. No stochastic simulation or finite-N extrapolation.
- `AldousMeeting.gen_energy_identity` proves the exact nonreversible Dirichlet identity (2). The actual adjoint rates have the same conductances and stationary law.
- `AldousMeeting.density_oscillation` and `density_square_energy` give (20) and the squared density-energy bound. Here a simpler proof uses E[g²] ≤ max(g) E[g] and min(g) ≤ E[g]=1, equivalent to (20). `density_smoothing` establishes (22) for literal differentiable probability-density curves satisfying the finite adjoint generator equation, using the formally integrated Riccati inequality.
- `AldousMeeting.killed_product_coercive` derives the factor-two coercivity (24) on the actual diagonal-zero subspace from both slices. `killed_gen_energy` identifies the product-killed generator's quadratic form; `killed_ODE_decay` proves the squared-norm version of (25), exp(−4t/R), for differentiable curves satisfying the killed equation.
- `AldousMeeting.ODE_meeting_tail_transfer` combines those results using weighted finite Cauchy–Schwarz, the literal tensor-product densities and killed survival vector. It assumes the ordinary Markov property upper bound on the tail at deterministic burn-in, rather than conditioning on avoidance of earlier meetings.
- `AldousMeeting.exact_tail_and_mean_from_equations` proves the exact upper tail min(1, 3 exp[−2(t−R/4)/R]) and the integrated mean (3/4+log(3)/2)R from these equations and the standard Markov-property upper bound, probability upper bound one and integrable tail.
- `AldousMeeting.NH_mean_bound_from_equations` combines all equations, now with no externally supplied resistance bound, and proves the source's exact coefficient (3/2+log(3))(N−1)H for the integrated survival tail.

## Independent alternate resistance proof

The manuscript removes cycles from the averaged passage flow and decomposes it into simple paths. Here a different direct proof is checked:

1. Summation against an arbitrary binary cut indicator shows any cut separating x,y has energy at least 1/C, where C=h(x,y)+h(y,x), from the antisymmetric unit flow and capacity bound.
2. Sort the finite set of distinct real potential values. Represent the potential, up to a constant, as a nonnegative sum of nested threshold indicators with coefficients the successive gaps.
3. For every ordered edge, all crossed layer differences have the same sign, so the squared total difference is at least the sum of its squared layer differences. The whole energy is bounded below by the sum of gap² times cut energy.
4. Only thresholds between the endpoints contribute to their potential difference, and each of those separates them. Their number is at most N−1, so finite Cauchy–Schwarz gives the exact (N−1) factor.

This avoids a flow decomposition or effective-resistance existence theorem; it proves the variational bound for every potential directly.

## Scope and reproduction

The source's ordinary finite-chain equations, occupation conservation, density/killed forward equations, Markov-property bound and tail integration identity identify the mathematical variables with actual CTMC hitting and meeting times. Those stochastic-process construction and stopping/conditioning facts remain the source manuscript's classical probabilistic bridge; the exact finite algebra, variational, differential and integral estimates are formalized here.

Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The build checks every source hash, compiles eleven modules into fresh output, imports the final module in a separate Lean invocation and compares all 56 theorem-axiom reports.
