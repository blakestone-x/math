# Generalized elephant walks: random ODE phase at every interior supercritical root

Companion manuscript, 26 December 2026. The main paper, *Generalized elephant random walks: transience, atomless limits and boundary rates*, gives the weaker-regularity answer to Open Problem 2.10. This companion gives a stronger unified statement for C¹ rules. The mathematical arguments in this companion passed separate independent internal cold audits, including reconstruction of the signed shadowing and antichain arguments. This is not an external peer-review or formal Lean-verification claim. Priority is provisional.

## Abstract

For generalized elephant random walks with a unique interior downcrossing fixed point and a locally C¹ transition rule of slope η∈(1/2,1], we prove that the signed deviation eventually has a fixed nonzero sign. An exact inverse integral of the deterministic restoring drift equals log n plus a finite, atomless random phase, up to a vanishing error. Exponentially accurate pathwise ODE shadowing is combined with strict separation of monotone coupled histories and Sperner's antichain inequality. The result handles the critical derivative η=1, arbitrarily flat C¹ drift, and every interior limiting speed. For η<1 it yields the power-scale exponent, and under a local Hölder derivative it yields a nonzero atomless normalized limit.

## 1. Main theorem and source

Use the source Maulik–Roy–Sadhukhan, Asymptotic Properties of Generalized Elephant Random Walks, arXiv:2406.19383v2, 17 May 2026, https://arxiv.org/pdf/2406.19383v2, §2.4 Theorem 2.2 and Open Problems 2.10, 2.12, 2.13, as in the main manuscript. Let V_n count positive steps, and conditional on F_n let
    V_{n+1}=V_n+B_{n+1}, P(B_{n+1}=1|F_n)=h(V_n/n),
where h:[0,1]→[ε0,1−ε0] for some ε0>0 as in source (2.9), and the first-step bias is in (0,1). Assume the exact source Theorem 2.2 hypotheses, giving unique interior fixed point y0 and strict downcrossing, hence V_n/n→y0 a.s. Suppose h is C¹ on some neighborhood of y0, and η=h'(y0)∈(1/2,1]. Define signed deviation z_n=V_n/n−y0. For σ∈{−1,1}, define for small u>0
    F_σ(u)=u−σ(h(y0+σu)−y0).
Then F_σ(u)>0, F_σ(0)=0, F_σ'(0)=1−η. Choose a deterministic u_*>0 sufficiently small in the neighborhood, and define
    H_σ(u)=∫_u^{u_*} dt/F_σ(t).
For all u>0 small this is well-defined, strictly decreasing, and tends to +∞ as u→0 (because F_σ(u)≤C u).

Theorem. Almost surely there is an eventual sign σ∈{−1,1} for which z_n is nonzero and has sign σ for all sufficiently large n, and a finite real random phase C such that
    H_σ(|z_n|)=log n+C+o(1).                                  (1)
For every σ and every real l,
    P(eventual sign=σ, C=l)=0.                               (2)
In particular the phase is atomless conditional on either sign of positive probability. This gives the exact implicit asymptotic rate up to a random, atomless time shift, valid for all interior roots, not only y0=1/2, and all supercritical η∈(1/2,1], including the full C¹ boundary η=1. We do not assert the same for merely differentiable h with unbounded or discontinuous near-root derivative.

Consequences:
(a) For η<1, H_σ(u)~(1−η)^−1 log(1/u), hence log|S_n−(2y0−1)n|/log n→η a.s. If h is twice differentiable at y0, then H_σ(u)−(1−η)^−1 log(1/u) converges to a finite deterministic constant (since F_σ(u)=(1−η)u+O(u²)), recovering the finite nonzero limit and its atomlessness. The same is true for any local Hölder derivative at y0 with positive exponent; the source twice-differentiability case not requiring C¹ on a full neighborhood is already covered in the main manuscript.
(b) At η=1, if F_σ(u)~c_σ u^{k_σ}, c_σ>0, k_σ>1, then |z_n|~[(k_σ−1)c_σ log n]^−1/(k_σ−1) on that sign event. More general flat drifts are covered by the exact inverse integral. For S_n−s0 n=2n z_n multiply the count deviation by 2.
(c) For y0=1/2 this implies transience under C¹; the main manuscript proves the entire source 2.10 without C¹ by a different radial comparison. This appendix supplies stronger rates and phases at all roots, including C¹ rules too irregular for fixed power normalization in the case η<1.

## 2. Exponentially accurate signed ODE shadowing, before excluding equilibrium

The following construction applies pathwise to the original walk, and to any modified walk satisfying the same conditions from a deterministic initial time/state. Let
    F(z)=z−(h(y0+z)−y0)
on a neighborhood (−δ,δ). This is C¹, F(0)=0, F'(0)=1−η=:λ∈[0,1/2), and satisfies zF(z)>0 for z≠0 in that neighborhood by downcrossing. Fix deterministic numbers λ<ℓ<c<1/2, take δ small enough that |F'(z)|≤ℓ on [−δ,δ], and extend F globally by constants at the two endpoints. The extension is globally Lipschitz with constant ℓ, and equals the original inside [−δ,δ]. For any sign, F_σ(u)=σF(σu) there.

Define ξ_{n+1}=B_{n+1}−h(V_n/n), a martingale difference bounded by one. The signed recursion is exactly
    z_{n+1}=z_n+[−F(z_n)+ξ_{n+1}]/(n+1)                      (3)
once z_n lies in the neighborhood, as happens eventually a.s. Here ξ is defined for all n without stopping. The series of martingale differences ξ_{k+1}/(k+1) converges a.s. and in L²; its tail
    T_n=∑_{k≥n} ξ_{k+1}/(k+1)
is O(n^−c) a.s. For precision, for each j the L² maximal bound of the martingale starting at 2^j has expectation of squared maximum O(2^−j), including its terminal value. Thus the probability that any tail starting at k≥2^j exceeds 2^(−jc) is O(2^(−j(1−2c))); Borel–Cantelli yields the assertion (a harmless constant factor covers difference between tail and maximum of partial sums).

Put w_n=z_n+T_n and t_n=∑_{j=1}^n1/j=log n+γ+o(1). Equation (3) gives exactly, eventually,
    w_{n+1}=w_n−F(z_n)/(n+1).
Linearly interpolate w_n at times t_n to produce w(t). It tends to zero a.s. because z_n→0, and satisfies a.e. on [t_n,t_{n+1}] the derivative w'=-F(z_n). Since |w(t)−z_n|≤|T_n|+sup|F|/(n+1)=O(e^−ct), globally Lipschitzness gives
    |w'(t)+F(w(t))|≤K e^−ct                                 (4)
for sufficiently large t, with K pathwise finite.

Fix such a path. For T>t0 large, solve x_T'=-F(x_T) with x_T(T)=w(T), backwards using the globally Lipschitz extension. Backwards Gronwall gives for t0≤t≤T
    |x_T(t)−w(t)|≤∫_t^T e^(ℓ(s−t)) K e^−cs ds
                 ≤ K e^−ct/(c−ℓ).
For T'>T, at time T the two solutions x_{T'},x_T differ by at most K e^−cT/(c−ℓ). The Lipschitz backwards flow propagates this to differences at t≤T bounded by K e^(ℓ(T−t)−cT)/(c−ℓ). Hence x_T converges locally uniformly to an actual solution x of x'=-F(x) on [t0,∞), by the integral equation. It satisfies x(t)→0 and
    |z_n−x(t_n)|=O(e^−ct_n)=O(n^−c).                         (5)
The solution is unique among solutions with this accuracy against w(t) for all sufficiently large t: two distinct solutions would have a difference at least its positive value at any common earlier time times e^−ℓ(t−t0), by the backwards Lipschitz bound applied from t to t0. Such a lower bound contradicts O(e^−ct) because c>ℓ. Uniqueness of the ODE also implies either x is identically zero for all large t or never zero and has a fixed sign. If nonzero, since x(t)→0 it lies inside the unextended F neighborhood eventually, and |F(x)|≤ℓ|x| gives
    |x(t)|≥K_1 e^−ℓt
with K_1>0 pathwise. Thus (5) implies z_n of same eventual sign. For this case H_σ(|x(t)|)'=1; moreover
    (d/dt)log F_σ(|x(t)|)=−F_σ'(|x(t)|)≥−ℓ,
so F_σ(|x(t)|)≥K_2 e^−ℓt with K_2>0. Since |z_n−x(t_n)|=O(e^−ct_n), Lipschitzness gives F_σ bounded below by half F_σ(|x(t_n)|) on the interval between the two magnitudes for large n. Consequently
    |H_σ(|z_n|)−H_σ(|x(t_n)|)|=O(e^−(c−ℓ)t_n)=o(1).
Therefore (1) follows for nonzero shadow, with C being γ plus the constant in H_σ(|x(t)|)=t+constant.

We must still prove the shadow is nonzero a.s.; merely tracking an ODE does not show that, since the equilibrium trajectory is also a valid solution. The next section rules it out without assuming a priori polynomial escape, including for moving centers y0≠1/2.

## 3. Strict separation of coupled histories at slower-than-error scale

First modify h globally to a monotone H by keeping h on a sufficiently small closed interval I around y0 where h'(y)>a>0, and extending constant at endpoints. The extension is continuous nondecreasing Lipschitz with a finite constant B, remains bounded away from zero and one, and retains unique interior fixed point and strict downcrossing as explained and verified in the main manuscript. It is a valid source model by expressing H=(1−p')+(2p'−1) f' for p' sufficiently close to one and f' valued in [0,1]. Thus source Theorem 2.2 applies from every deterministic legal initial state/time, by conditioning the usual uniformly elliptic first-step model on that state of positive probability. It preserves the same near-root F and choice of δ,ℓ,c above. Work with H for now, and use the same future iid uniforms for count walks from two strictly ordered states V^1_N<V^2_N at deterministic N. Their difference D_n≥1 is nondecreasing, increases by one with conditional probability
    P_n=H(V^2_n/n)−H(V^1_n/n).
By global Lipschitzness 0≤P_n≤B D_n/n; by both count ratios converging a.s. to y0 and the local derivative bounds, P_n≥a D_n/n eventually and
    P_n=(η+o(1))D_n/n                                        (6)
a.s. (uniformly between the two actual ratios by continuity of h'). Let Y_n=log D_n, whose increments are Bernoulli(P_n) times log(1+1/D_n). Their conditional variance is ≤B/(nD_n)≤B/n, and the conditional mean is eventually ≥a/(2n) since D log(1+1/D)≥1/2 for D≥1. The martingale part of Y_n divided by log n tends to zero a.s., via L² convergence of centered increments weighted by 1/log(n+1) and Kronecker's lemma. Hence D_n≥n^(a/3) eventually. The unweighted martingale part then converges a.s. because its predictable conditional variance sum is finite a.s.; localization by this cumulative variance justifies the martingale convergence precisely as in the main manuscript. With (6) and expansion of log(1+1/D),
    E[Y_{n+1}−Y_n|F_n]=(η+o(1))/n + O(1/(nD_n)).
The last term is summable; harmonic averaging of the o(1) factor gives o(log n). We conclude
    lim log D_n/log n = η a.s.                               (7)
For every ε>0 in particular D_n/n≥n^(−(1−η+ε)) eventually a.s. Choose ε sufficiently small that 1−η+ε<c. This shows D_n/n is NOT O(n^−c). The assertion does not depend on what distribution either signed deviation has. It holds from any fixed pair of legal states and any deterministic N, under iid future uniforms.

For such two coupled walks, their signed deviations differ by D_n/n. By (5), each has an exact signed shadow with error O(n^−c). If they had the same shadow trajectory eventually, they would have signed difference O(n^−c), contradicting (7). In particular they cannot both track the equilibrium trajectory x=0. Also if they have the same eventual sign and identical phase C in (1), their two nonzero shadows coincide for all large t: the same function H_σ is strictly decreasing and gives H_σ(|x_i(t)|)=t+C−γ, hence exact equality. This too contradicts (7). The separation assertion applies equally to negative or positive signed histories and requires no parity comparison or centered state integer geometry.

## 4. Antichain argument for absence of zero shadow and phase atoms

Start a single modified H-walk from any deterministic legal state v at time N. Choose ε_1>0 below the common ellipticity bound and below 1/2. Generate iid uniforms by the forced-bit construction from the main manuscript: mark independently with probability 2ε_1; on marked times choose independent fair bit (bit1 produces U in (0,ε_1), always B=1; bit0 produces U in (1−ε_1,1), always B=0), and otherwise choose U in middle interval. Within-interval uniform positions independent, irrelevant for forced bits. Over first m steps condition on forced indicators, nonforced uniforms, irrelevant within-interval positions, and the entire future after N+m. Then F_m marked bits are independent fair choices, and F_m~Binomial(m,2ε_1) before conditioning.

For any two comparable distinct assignments of these F_m bits, the nondecreasing H preserves ordered paths driven by common uniforms at all equal-bit or middle steps; at the first changed forced position the count difference increases from nonnegative to positive. Further changed forced bits only increase it. Thus two strict ordered states at N+m result. With ordinary iid future uniforms, (7) holds almost surely simultaneously for all possible such legal-state pairs. Also the shadow construction applies almost surely to each future state. To be explicit, for fixed m the finite state pairs at N+m all enjoy these probability-one properties by conditioning on the finite histories (or directly by deterministic restart), then intersect finitely many events in the iid future. Therefore the assertion remains simultaneous for all forced assignments for almost every conditioned randomness. The count positions before N+m need not have obeyed local derivative assumptions; global monotonicity already gives ordering.

We can define the class E_0 directly from path observable z_n=O(n^−c), which is equivalent to zero shadow by (5) and the lower bound on any nonzero shadow. For each σ and l define E_{σ,l} as paths with eventual sign σ and H_σ(|z_n|)−log n→l. These are measurable since they are countable limit/inequality events. The shadow construction shows almost surely exactly one of E_0 or the union of phase classes occurs, with a unique realized sign and phase. On each conditioned sample with simultaneous separation, the bit vectors producing E_0 form an antichain, because two distinct comparable assignments cannot both have zero shadow by (7). The same holds for the vectors producing any fixed E_{σ,l}, because equal sign and phase force equal shadows, also prohibited by (7). Thus Sperner's theorem and fair bits give
    P(E_0) ≤ E[2^−F_m binom(F_m,floor(F_m/2))],
    P(E_{σ,l}) ≤ E[2^−F_m binom(F_m,floor(F_m/2))].
As m→∞ the same infinite indicator sequence has F_m→∞ almost surely, the central coefficient ratio tends zero, and dominated convergence yields zero. This proves absence of equilibrium shadow and phase atoms for H from every legal state at every deterministic time.

Finally transfer to original h. Use common count-update uniforms throughout. For each deterministic N and each legal state v at N construct the modified H-walk from that state with the original future uniforms, whose law from that state is precisely the deterministic restart model just proved. For almost every path original V_n/n→y0 and lies in I for all n≥some integer N. Then modified H started at its actual v=V_N coincides with it for all n≥N, by equality of transition rules on I and induction. Its z_n, and phase observable H_σ(|z_n|)−log n, are exactly the same because time indices have not been shifted. Thus any original E_0 or E_{σ,l} is contained, up to null sets, in a countable union over deterministic N,v of the corresponding null events for H. This proves (1),(2) completely. No conditioning of a future path event as if it were a stopping time occurs.

## 5. Explicit consequences and attribution

If λ=1−η>0, F_σ(u)/u→λ, so by integration between (λ±ε)u one obtains H_σ(u)~λ^−1 log(1/u). Equation (1) yields log|z_n|/log n→−λ. If F_σ(u)=λ u+O(u^(1+δ_0)) for δ_0>0, then
    1/F_σ(u)−1/(λu)=O(u^(δ_0−1))
is absolutely integrable near zero, and H_σ(u)=λ^−1 log(1/u)+K_σ+o(1) for deterministic K_σ. Therefore n^λ|z_n|→exp(λ(K_σ−C))∈(0,∞), so n^−η(S_n−s0n)→2σ exp(λ(K_σ−C)), a strictly monotone transform of atomless phase on each sign and hence atomless. This recovers the source twice differentiable case when C¹ also holds. The main theorem already covers the exact source condition without requiring full-neighborhood continuous derivative. At η=1 finite-order asymptotics of F_σ give H_σ(u)~[c_σ(k_σ−1)]^−1 u^(1−k_σ) by integrating two-sided asymptotic bounds, hence stated logarithmic rate. An arbitrary flat F_σ can instead be inverted directly, with an additive phase error o(1).

The primary source is arXiv:2406.19383v2 as cited in §1. Conventional literature screening as of 26 December 2026 is documented in the companion main paper; broader specialist archives were not exhaustively checked. No first-priority claim is made. The general ODE tracking mechanism is classical: M. Benaïm, A dynamical system approach to stochastic approximations, SIAM J. Control Optim. 34 (1996), DOI 10.1137/S0363012993253534, establishes asymptotic forward-shadowing under suitable gains. No novelty claim for that method. The appendix provides a direct complete one-dimensional exponential shadow proof so that the required error scale and exact phase are explicit, and crucially uses strict ordered coupling and Boolean antichains to exclude equilibrium shadow and all phase atoms. This last argument is mathematical rather than a numerical fit. It is distinct from the unrelated two-memory-channel arXiv:2609.06641 and classical linear ERW distribution theorems discussed in main. No independent source-priority determination is offered. This is a strengthening within one research program, not a separate claimed conjecture resolution. No external peer review or formal proof assistant verification is asserted.
