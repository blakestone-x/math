# Extreme deterministic starts and uniform macroscopic edge-density equilibration in XIE

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `b559fd2b28e3bcfa9cb012868ef37fd27e1587d4a77ad6e441077a1095639659`. No external peer review or settled priority.
Independently internally audited companion in the same XIE program, no separate solve count. 26 December 2026. Dependency: stationary dynamics exact12099B SHA25b67d7c1e9aa2df98208ea929e964df9690df06aced5be50e43912becbc5138, separately dual audited; main stationary critical law exact20853B SHA70b26901... . Source Dhar–Bassler–Zia arXiv:1605.08517v2, Zia et al. arXiv:1809.00373v1 heuristic soft-wall walk credited. No external priority or mixing-time upper claim.

## 1. Theorem and coupling
Square n×n binary matrices, biased type choice z_n/(1+z_n) for extroverts (addition), 1/(1+z_n) for introverts (deletion), z_n=e^{θ/n²}, θ fixed. Each individual update chooses one uniformly random agent of the chosen type, then one uniformly random admissible neighbor if available, otherwise stays. All agents follow original XIE rule, not elitist variants.

Construct the grand coupling of all starting matrices using a common independent fresh type coin, selected agent, and uniform permutation of its n candidate neighbors at each attempt. Each chain acts on the first admissible neighbor in that permutation. Let X_k(A) denote the edge count for initial A, and f_n^A(t)=X_floor(n⁴t)(A)/n², or linear interpolation as in stationary companion. Write 0,1 for all-empty/full.

(a) Jointly on every finite time interval,
\[
 (f_n^0,f_n^1)\Rightarrow (F_0,F_1)
\]
in continuous uniform topology after interpolation, and J1 for step paths, where F_0,F_1 are the interval [0,1] Skorokhod reflections of a single common Brownian driver \(W(t)+\theta t/2\), with deterministic initial 0,1 respectively.

(b) Jointly with an independent stationary starting matrix (independent of future update randomness), its edge process converges to the same driver reflected from an independent πθ initial variable, where πθ density is proportional to e^{θx} on [0,1].

(c) For every initial A, all coupled times satisfy \(f_n^0\le f_n^A\le f_n^1\), and gap \(f_n^1-f_n^0\) is nonincreasing. Let
\[
 \tau=\inf\{t\ge0:F_0(t)=F_1(t)\}.
\]
Then \(\tau<\infty\) a.s., with exponentially decreasing survival bound (constants may depend θ). For fixed times t,
\[
 \lim_{n\to\infty}\sup_{A,B}
 E\sup_{k\ge\lfloor n^4t\rfloor}|X_k(A)-X_k(B)|/n^2
 = E(F_1(t)-F_0(t))\le P(\tau>t).
\]
Here supremum over deterministic starts attained by extremes; all times k unbounded are on the same grand-coupling probability space. Consequently, with π_{n,θ} denoting the exact stationary law of the normalized edge count and W_1 the first Wasserstein metric on [0,1],
\[
 \limsup_{n\to\infty}\sup_{A}\sup_{k\ge\lfloor n^4t\rfloor}
 W_1(\mathcal L(X_k(A)/n^2),\pi_{n,\theta})
 \le E(F_1(t)-F_0(t)).
\]
The right side tends to zero exponentially as t→infinity. Same bound is valid with πθ replacing π_{n,θ} in the limit. This establishes uniform macroscopic edge-density equilibration on the diffusive n⁴ timescale in Wasserstein distance, not total variation of edge count or full matrix; the latter are separate much stronger statements. The stationary full-matrix TV mixing lower Ωθ(n⁴) in earlier companion remains valid. We do not assert an upper for full-matrix mixing or a complete arbitrary-start trajectory law before coalescence.

## 2. Exact monotonicity and nonexpansion of count differences
For two matrices A⊆B entrywise, a deletion from a specified introvert row chooses the first present neighbor in the common permutation. If the entry deleted from B is present in A, then it is also the first present entry in A, and both delete it. If it is not present in A, deleting it from B cannot destroy A⊆B; if A deletes a different entry or cannot delete, inclusion still holds. Additions dual: if the first missing entry in A is missing in B, it is the first missing entry in B, and both add it. If already present in B, addition to A does not violate containment, regardless of whether B adds another entry or stays. This proves pathwise monotonicity under every agent/permutation realization. The shared permutation implements exactly the uniform admissible choice for each chain marginal.

Moreover if A cannot add, its chosen column is full, hence B also cannot add. Thus during addition the increment in B is at most the increment in A (increments 0 or1); during deletion if B cannot delete, its row is empty, hence A also cannot delete, so deletion magnitude in B is at least deletion magnitude in A. It follows \(0\le X_k(B)-X_k(A)\le X_{k-1}(B)-X_{k-1}(A)\). Any two starts are sandwiched between extremes; the normalized count difference bound is simultaneous over every possible initial configuration and over infinite time. Linear interpolation preserves inequalities.

## 3. Extremal diffusion proof from conditioned stationary starts
Let S^− and S^+ be stationary initial matrices conditioned on X_0/n²≤ε and X_0/n²≥1−ε respectively, fixed 0<ε<1/2. Their conditioning probabilities converge to strictly positive πθ masses by previously proved critical stationary law. They may be sampled independently of each other and of all future update randomness. Couple each to the same grand update sequence as extremes. Since 0⊆S^− and S^+⊆1, monotonicity and nonexpansion give at all times
\[
 0\le f_n^{S^-}-f_n^0\le\epsilon,\qquad
 0\le f_n^1-f_n^{S^+}\le\epsilon .
\]
These inequalities do not require S^-⊆S^+, or any independence of configurations at later times.

Under each conditioned stationary path law, the wrong-wall union event of the prior companion still has probability o(1) for every fixed time T and every fixed tolerance η: conditional probabilities are at most the unconditional probabilities divided by the respective conditioning probability, which is bounded below for fixed ε. Thus the same pathwise approximate-reflection proof compares f_n^{S±} to scalar exact-clamp paths started at their own edge fractions and using only the joint attempted sign process, with uniform discrepancy≤η w.h.p. Scalar clamp maps x↦clip_[0,1](x±n^−2) are increasing and 1-Lipschitz, so these ideal scalar paths differ uniformly by at most ε from the ideal paths started at exact endpoints 0 and1. On the good event,
\[
 \|f_n^0-Y_n^0\|_{[0,T]}\le2\epsilon+\eta,\qquad
 \|f_n^1-Y_n^1\|_{[0,T]}\le2\epsilon+\eta .
\]
For any target tolerance choose ε,η small constants, then take n→∞. Hence both differences tend in probability to zero jointly on [0,T]. No use of near-boundary stationary edge fraction shrinking with n needed. The additional conditioned auxiliary processes can be sampled afresh for each target tolerance; the marginal law of extreme paths and ideal paths does not depend on auxiliaries, so the convergence in probability is well-defined. If the independently sampled unconditioned stationary initial matrix is also included in the same grand coupling, the previous stationary comparison gives its own uniform discrepancy→0 in probability simultaneously.

The joint vector of ideal scalar paths is the continuous interval reflection map applied to the same interpolated attempted-sign walk plus the three respective starting fractions (for stationary only, random). The exact scalar clipping corresponds to piecewise linear Skorokhod paths on the aligned grid. The sign walk converges by triangular Donsker to common drifted Brownian and its joint convergence with stationary initial edge fraction holds by independence. Continuity of reflection yields all asserted joint limits, including step paths by mesh discrepancy ≤n^-2. This proof makes no statement about arbitrary microscopic start with prescribed edge fraction in the interior.

## 4. Brownian flow coalescence and uniform Wasserstein equilibration
For two common-driver interval reflections with initial x≤y, outputs remain ordered and difference nonincreasing. For the extreme pair this follows immediately from uniform convergence of deterministic scalar clamp approximations for any continuous driver: sample its piecewise linear interpolations on partitions with mesh tending zero, clip at grid endpoints, interpolate the actual reflected piecewise-linear path (it may pause within a segment at a wall, but endpoint values are clip). Uniform convergence by continuity of Skorokhod map; pass the ordering and nonexpansion from grid endpoints to all times using continuity of output. Equivalently, the process limit of actual ordered nonincreasing differences has these properties almost surely.

Let V=W+θt/2 starting 0 and \(T_*=\inf\{t:|V(t)|\ge1\}\). If V hits +1, the reflection starting from 0 must have hit upper boundary by this time: if it had not, its upper regulator is zero, hence its value V plus its nonnegative lower regulator is ≥1. At that upper hit the other reflection, ordered above it and bounded by1, coincides. Similarly if V hits −1, the reflection starting from 1 must have hit lower boundary; at such time both coincide at zero. Once coincide they stay equal, either by gap nonincrease or uniqueness of reflection after that time. Thus τ≤T_* a.s. For θ fixed, for a standard normal Z, α=P(|Z+θ/2|>2)>0. On {T_*>m}, successive unit-time increment in V of magnitude>2 guarantees exit by m+1, by continuity and initial V(m)∈(−1,1). Independent increments imply P(T_*>m)≤(1−α)^m for integer m≥0. This gives finite τ and exponential tail, and bounded gap implies E(F1−F0)≤P(τ>t).

At finite n, sup over times k≥k0 of extreme gap equals gap at k0 exactly by nonincrease. Every two chains have absolute count difference dominated by that gap and extremes attain it. Therefore the first claimed equality follows from joint weak convergence at fixed continuous limit time and boundedness. For Wasserstein, add independent stationary S to same grand update sequence. For each A and each k, this provides an admissible coupling of X_k(A)/n² and stationary edge count, with difference ≤ extreme gap at k0 whenever k≥k0. Taking expected difference bounds each W_1, then supremum and n limsup. Since stationary fractions converge weakly on compact [0,1], their W_1 distance to πθ tends zero (bounded first moments automatically). Triangle inequality yields same limiting bound against πθ. No unsupported exchange of limits; statement is explicit limsup_n at fixed macroscopic t, then t→∞. This evidence does not bound unnormalized count or total variation, nor show exact coalescence of matrices in order n⁴.

## 5. Prior scope
This revisits the stationary XIE critical reflected Brownian theorem, proving deterministic empty/full joint scaling and uniform macroscopic Wasserstein convergence from all matrices via exact common-permutation coupling. Earlier soft-wall walk observations in arXiv:1809.00373 are credited. Conventional current source searches by “XIE extreme introvert extrovert monotone coupling reflected Brownian scaling critical dynamics” and “extreme introvert extrovert model coupling mixing time empty full Brownian” should be independently checked before asserting priority; no such claim is made here. Exact source and prior companion retained. No independent peer review, simulation fit, full-TV mixing upper, arbitrary-start trajectory theorem, or physical interpretation asserted.
