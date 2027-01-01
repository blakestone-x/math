# Exact finite matrix-exponential bridge for Aldous's meeting-time bound

Companion to [Aldous meeting-time manuscript](https://github.com/blakestone-x/math/blob/792e2a5d3f810dc62a30c38a6d4df3e05b9a7fba/Probability/Aldous-MeetingTimes-Conjecture1-AllNonreversibleChains-ResistanceFlowDensitySmoothing-20270101/paper.md), immutable commit 792e2a5d3f810dc62a30c38a6d4df3e05b9a7fba, Git blob 584642ff88d0f6096c807c12a2435ff4730a37db, SHA-256 d2fbd1dd8e114bcb8dda629e5dea7863c38eeadab6bf46992b1be8a3f3acddbb.

The earlier [finite-equation and analytic implication formalization](https://github.com/blakestone-x/math/tree/3bf20d6cf42e8fe2253236d149998dda5f66e172/Probability/Aldous-MeetingTimes-Conjecture1-AllNonreversibleChains-ResistanceFlowDensitySmoothing-20270101/LeanFiniteEquationsAndAnalyticImplication) proved the exact numerical bounds from standard finite Poisson, occupation, forward/killed ODE, and burn-in tail equations. Its 11 source modules (56 theorem reports) are copied byte-identically as dependencies, not claimed again.

This consolidated extension constructs the actual finite transition matrix exponentials and killed single/pair survival vectors, discharging the Poisson inverse, occupation flow, ODE, independence, burn-in Markov upper bound, tail probability upper bound and integrability premises.

## Exact model

For a finite state type V, nonnegative off-diagonal rates q (one may take q(i,i)=0), and stationary mass pi, define the actual rate matrix Q by Q(i,j)=q(i,j)−1_{i=j} ∑k q(i,k). The kernel is literally NormedSpace.exp(t • Q). The two independent chains' generator is the Kronecker sum of Q with identity on the other coordinate. The killed matrix retains the original diagonal entries, suppressing every off-diagonal transition entering or leaving the diagonal in the product state space. This gives the correct killed principal submatrix on the off-diagonal subspace; the diagonal extension is isolated and the survival vector there is zero.

- `matrix_exp_nonneg`, `matrix_exp_mono`, `kernel_shift`, `kernel_nonneg`, `kernel_mono`: actual exponential series, nonnegative powers, diagonal shifts and entrywise dominance for arbitrary real Metzler matrices. The diagonal shift proof is the uniformization identity exp(tA)=exp(−Lt) exp(t(A+L I)).
- `kernel_stochastic`: actual exponential row sums equal one for a conservative rate matrix. `kernel_add` and `kernel_entry_deriv_left/right` prove the semigroup and derivatives.
- `density_forward_ODE`, `density_nonneg`, `density_mean`: the actual normalized row density of the exponential transition kernel solves the literal adjoint ODE, is nonnegative and has total mass one.
- `product_kernel`: the actual Kronecker-sum exponential equals the product of independent one-chain kernels, using commuting lifts, literal matrix power identities and the convergent exponential series.
- `survival_derivative`, `survival_markov_bound`, `survival_nonneg`, `survival_le_one`, `productSurvival_ODE`, `productSurvival_weighted_markov`: actual killed survival vector satisfies the source's killed generator equation, bounds and unconditional burn-in inequality. This comes from the matrix semigroup identity, order preservation and entrywise domination, not a tail bound assumed as an axiom.
- `exact_semigroup_tail` proves the exact tail ≤ min(1,3 exp[−2(t−R/4)/R]) for t≥R/4 from the resistance inequality. `survival_integrable_of_bound` proves actual integrability. `exact_semigroup_mean` proves the integral bound (3/4+log(3)/2)R.
- `NH_semigroup_mean` proves the exact integrated killed-pair survival bound (3/2+log(3))(N−1)H from the standard finite hitting/occupation Poisson equations and stationary balance, with no externally supplied ODE, independence, burn-in Markov inequality or integrability hypothesis.

- `poisson_positive`, `poisson_injective`, `solvePoisson_eq`, `solvePoisson_nonneg`: the finite Dirichlet Poisson inverse exists by directed graph reachability and the maximum principle. `hittingMean` and `green` are explicit inverse solutions; `green_divergence` derives the exact flow conservation identity. No hitting or occupation equations are assumed in the final theorem.
- `single_hitting_integral` proves that the literal single-chain killed survival function is integrable, converges to zero, and integrates exactly to the Poisson hitting mean.
- **`actual_integral_meeting_bound`** states the entire bound in terms of explicit matrix exponential survival integrals. For any finite irreducible rate graph with normalized positive stationary law and at least two vertices, both single and pair killed survival functions are integrable; the maximum H of single integrals is positive and attained; every pair integral is at most (3/2+log 3)(N−1)H. Only the rates, actual irreducibility, stationary law and cardinality assumptions remain.

## Scope

The literal matrix-exponential operators and integrated killed single/pair survival functions are constructed in Lean, including existence and positivity of finite Poisson solutions and all required directed Green flow equations. The final semigroup bound no longer takes those equations as input hypotheses. The interpretation of killed survival as the tail probability of a path-space continuous-time Markov chain remains classical, and no path-space CTMC construction, real-time random clock process or Dynkin stopping theorem is claimed formalized here.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The build checks all source hashes, compiles 24 modules with fresh output and imports the final module in a separate Lean invocation. 162 axiom reports: 106 new and 56 unchanged prior dependencies.