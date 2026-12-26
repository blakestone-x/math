# Exact pointwise logarithmic stationary density tails in generalized run-and-tumble dynamics

Candidate proof companion extending the previously frozen actual-stationary survival tail to the pointwise density. D. S. Dean, S. N. Majumdar and H. Schawe, arXiv:2009.01487, Phys. Rev. E 103, 012130 (2021), Eq.(31)–(33), predict precisely this coefficient using extrapolation of their finite-time large-deviation function. Full credit for the coefficient and physical prediction is given. The proposed contribution is a direct rigorous density-tail proof for the actual limiting stationary law, with no exchange of finite-time and far-tail limits. No separate named-problem count, no first-priority guarantee, no prefactor asymptotic or finite-time LDP improvement.

## Theorem and dependencies

Fix 0<n<1/2. Let S be stationary fair telegraph sign with flip rate 1/2, and W=∫_0^∞ t^(n−1)S(t)dt the L² improper integral. Let p be its continuous entire density from the preceding stationary-density theorem. Put β=1/(1−n), J=2^(β−2)B(1−β/2,(β−1)/2), and C=(β−1)β^(−β/(β−1))J^(−1/(β−1)). Then
lim_{x→∞} x^(−1/n) log p(x) = −C.
By symmetry the same holds as x→−∞. Hence for the stationary source law X_n=(v0(2γ)^(-n)/Γ(n))W, the density logarithmic tail coefficient is exactly b_n in source Eq.(33), as already matched algebraically in the survival-tail companion. The convention log 0=−∞ may be used; the lower bound below actually ensures p(x)>0 for every sufficiently large |x|.

We use the independently auditable exact stationary-density theorem (all derivatives of p bounded by absolute integrability of weighted Fourier transform, existence of exponential moments) and survival-tail companion (log mgf asymptotic and exact survival logarithmic coefficient C) as dependencies. The new lower-bound method reserves a time interval in which one telegraph flip can continuously adjust the integral while all other times supply the large deviation.

## 1. Upper density bound from survival and all-order smoothness

For any integer k≥1 choose a real smooth function ψ supported on [−1,1] satisfying ∫ψ(u)du=1 and ∫u^j ψ(u)du=0 for every j=1,…,k−1. Such a signed kernel exists: multiply a fixed nonnegative bump positive on (−1,1) by a polynomial of degree ≤k−1 and solve the moment linear system, whose Gram matrix is positive definite because the squared norm of any nonzero polynomial with that bump is strictly positive. Let ||p^(k)||∞ be finite as follows from the preceding Fourier theorem.

For 0<h≤1, Taylor's formula with remainder yields
p(x) ≤ |∫ ψ(u)p(x−hu)du| + C_k h^k
≤ ||ψ||∞ h^(-1) P(W≥x−h) + C_k h^k.
The first inequality cancels Taylor orders 1 through k−1 and retains order k bounded uniformly; the second uses p≥0 and support of ψ.

Set T=x^(1/n); the survival companion gives log P(W≥x−h)≤−(C−η)T for all large x, uniformly over 0<h≤1, for every fixed η∈(0,C). Indeed use the bound at x−1, since (x−1)^(1/n)/x^(1/n)→1, with any slightly smaller error first. Choose h=exp[−(C−η)T/(k+1)]. Both terms then have bound constant times exp[−k(C−η)T/(k+1)]. Consequently
limsup x^(−1/n) log p(x) ≤ −(C−η)k/(k+1).
Let k→∞ and η↓0. This proves the desired upper bound without assuming monotonicity or any unimodality in the tails.

## 2. A large-deviation generating function excluding a reserved flip block

Fix ε∈(0,1) and write a=1, b=1+ε, h(s)=s^(n−1), D=∫_a^b h(s)ds>0. For each T≥1 create a subprobability law μ_T of an outside-block integral R_T as follows. Take a stationary sign process S on [0,aT] and retain only samples with S(aT)=+1 (weight 1/2, without renormalizing). Independently take a telegraph process S' from time bT onward, initialized with S'(bT)=−1. Let
R_T=∫_0^{aT} t^(n−1)S(t)dt+∫_{bT}^∞ t^(n−1)S'(t)dt.
The second integral exists in L² and has finite absolute exponential moments: the deterministic-sign law at bT is dominated by twice the stationary conditional mixture, for which the L² and exponential-moment bounds on each tail weight follow from the previous stationary moment proof. In particular finite-tail mgfs converge, by the bound at twice the real tilt giving uniform integrability. μ_T has mass exactly 1/2 and is the product of this weighted first segment and probability second segment, pushed forward by their sum. It depends on ε, suppressed in notation.

We claim, for every fixed real θ,
(1/T) log ∫ exp(θ T^(1−n) y) μ_T(dy) → J_ε(θ)
=∫_{(0,a)∪(b,∞)} Λ(θ h(s))ds,
where Λ(q)=sqrt(1/4+q²)−1/2.
This is an outside-block stationary mgf rate with endpoint sign constraints, not a claim about moment monotonicity of the constrained law.

For detail, change variables t=Ts. The potential on each outside segment becomes T θ h(s)S(Ts), and the rate matrix is TQ for Q symmetric two-state flip generator with diagonal −1/2 and off-diagonal +1/2. The Feynman–Kac matrix is T A(q), A(q)=Q+diag(q,−q). Its largest eigenvalue Λ(q) and positive eigenvector exist for every q∈R. On each compact interval away from zero, the evolution has Euclidean norm upper bound exp(T∫Λ(θ h)) by the differential quadratic norm inequality, irrespective of initial or final vector (fixed norms only contribute finite log constants). This also works on [0,a] because θh locally integrable, approximating near zero by bounded potentials; finite-horizon weighted expectation is dominated by exp(T|θ|∫ h). Endpoint sign restriction means one reads a particular coordinate of the final expectation vector, bounded by its norm. The upper bound on post segment [b,B] is uniform in B up to final vector norm sqrt(2); taking B→∞ for the actual tail mgf is justified by the finite-horizon convergence above. Since ∫ Λ finite near both endpoints (|q| bound near zero and q² bound at infinity), these prove the claimed upper limit for the product of segment mgfs.

For the lower bound on a compact interval [c,d] away from zero, approximate θh by piecewise constants q_j on finitely many subintervals with L¹ error γ. For any sign path, the exponential expectations for the two weights, even with fixed endpoint sign event, differ multiplicatively by at most exp(Tγ), because |S|=1. For the step potential each evolution exp(Tℓ_j A(q_j)) is entrywise nonnegative and maps the positive Perron vector v_j to exp(Tℓ_jΛ(q_j))v_j. For any initial vector with both entries bounded below by a fixed positive constant (or a common explicit scalar factor times such a vector), comparison to v_1 and then consecutive positive eigenvectors gives a lower bound constant times exp(TΣℓ_jΛ(q_j)) times the scalar factor. Reading either final coordinate or total mass preserves a positive constant since v_last is positive. All constants independent of T for fixed partition. Letting γ→0 by continuity achieves rate lower ∫_c^d Λ. This argument for a compact interval does not require nonnegative θ or moment monotonicity.

Apply it to the first segment [0,a] by first skipping [0,c], c∈(0,a). Even under the weighted expectation, the expectation vector at c dominates e^(−T|θ|∫_0^c h) times the unweighted stationary probability vector (1/2,1/2). Indeed the skipped path weight is pointwise bounded below by that exponential factor. Apply compact-interval comparison on [c,a], read the final + coordinate, and send c↓0. The missing lower penalty tends zero since n>0 and the missing Λ integral also tends zero. Thus the first-segment subprobability mgf has rate ∫_0^a Λ.

For post segment [b,∞), the deterministic initial sign − yields a probability vector with one entry initially zero. First skip [b,b+c], paying pathwise exponential lower penalty T|θ|∫_b^(b+c)h. In the unweighted sign process at time b+c, both probabilities are at least 1/4 for all sufficiently large T (the decay of starting-sign bias is e^(−Tc)). So the weighted expectation vector dominates the same penalty factor times a strictly positive vector uniformly in T. Apply compact-interval lower comparison on [b+c,B], reading total mass. To pass to actual infinite post horizon without any monotonicity assumption, condition on the sign and history at BT. The future signed integral has conditional mean
S'(BT)∫_{BT}^∞ t^(n−1)e^{−(t−BT)}dt
whose absolute value is at most (BT)^(n−1), by monotonicity of t^(n−1). This formula follows by conditioning finite truncations and L² convergence. Jensen's inequality gives conditional expectation of the remaining exponential at least exp[−|θ|T^(1−n)(BT)^(n−1)]=exp[−|θ| B^(n−1)], independent of T. Thus the infinite-horizon mgf is at least this positive scalar times the finite one. Send first approximation error to zero, then c↓0, and finally B→∞; skipped start penalty vanishes, Λ tail integrable, and Jensen penalty divided by T vanishes for each fixed B. This proves lower rate ∫_b^∞ Λ and completes the claimed outside-block mgf limit.

## 3. Tilt the outside integral to the target density location

The full uncut integral of Λ(θh) is J |θ|^β by the change of variables s=|θ|^β u and the J evaluation in the survival companion. Hence for θ>0
J_ε(θ)=J θ^β−∫_a^b Λ(θ h(s))ds.
Its derivative exists and equals ∫outside θ h(s)^2/sqrt(1/4+θ²h(s)^2)ds; on any compact positive range of θ dominated convergence is valid using h near zero and a fixed multiple of h² at infinity. It is continuous and strictly increasing: the displayed integrand strictly increases in θ for every s with h(s)>0, and the domain has positive measure. It tends to zero at θ↓0 because it is bounded above by full derivative βJ θ^(β−1); it tends to infinity as θ→∞ because the deleted integral derivative is at most D and full derivative diverges. Thus there is a unique θ_ε>0 with J_ε'(θ_ε)=1. Also
1≤βJ θ_ε^(β−1)≤1+D,
so as ε↓0, θ_ε→θ_*=(βJ)^(-1/(β−1)). The omitted integral is bounded by θ_ε D, tending to zero, hence I_ε:=θ_ε−J_ε(θ_ε)→θ_*−Jθ_*^β=C.

Tilt μ_T by the positive density proportional to exp(θ_ε T^(1−n) y). Its total normalizer is M_T(θ_ε), where log M_T(θ)/T→J_ε(θ) was just proved. For each fixed η>0, exponential Markov bounds under the tilt at θ_ε±small fixed δ show
P_tilt(|R_T/T^n−1|>η)→0.
For example the upper tail exponent divided by T is at most J_ε(θ_ε+δ)−J_ε(θ_ε)−δ(1+η), strictly negative for small δ>0 by derivative equality; lower tail uses θ_ε−δ and analogous bound. This reasoning is valid for the subprobability μ_T because the tilted law is normalized by its own total mass M_T. On the event |R_T/T^n−1|≤η, the tilt factor in the reverse change of measure is bounded below by exp[−θ_ε(1+η)T]. Therefore
liminf_{T→∞} (1/T) log μ_T({|y/T^n−1|≤η}) ≥ −I_ε−θ_ε η.
Take η=D/2>0 fixed for each ε. No local density assumption on the outside integral is needed; only this positive-width exponential concentration estimate.

## 4. One flip makes the adjustment absolutely continuous with explicit lower mass

In the actual telegraph process used to define W, restrict to the event S(aT)=+1 and exactly one flip during (aT,bT). Given the first segment ending +, the single flip occurs with (subprobability) time density (1/2) exp[−(b−a)T/2] ds for s∈(aT,bT), by independent rate-1/2 Poisson increments. The end sign is −, and the subsequent trajectory after bT is an independent process initialized with sign − by the Markov property and independent Poisson increments. Thus the law of the original W restricted to this event is the convolution of μ_T just constructed with the one-flip middle-integral subprobability law k_T(y)dy.

Indeed the middle contribution if flip at s is
m_T(s)=∫_{aT}^s t^(n−1)dt−∫_s^{bT} t^(n−1)dt,
strictly increasing with derivative 2s^(n−1), ranging over (−D T^n,D T^n). Its subprobability density by change of variables satisfies
k_T(y)=(1/4) e^(−ε T/2) [s(y)]^(1−n)
≥(1/4) e^(−ε T/2) (aT)^(1−n)
for every |y|<D T^n; it vanishes outside the closed range (endpoints immaterial). The first-segment sign-event mass is already included in μ_T; no omitted probability factor.

Let x=T^n. For every z with |z−x|<D T^n/4, and every outside value y with |y−x|≤D T^n/2, we have |z−y|<3D T^n/4, strictly inside the range. Thus the convolution density on this entire z interval is at least
(1/4)e^(−ε T/2)(aT)^(1−n) μ_T({|y/T^n−1|≤D/2}).
The full law of W dominates the restricted subprobability law, and W has continuous density p, so this lower bound holds almost everywhere in that open z interval, then by continuity also at the central z=x. This step does not assume convolution density continuity at its endpoints. As x→∞ set T=x^(1/n) and apply the preceding outside-tilt mass lower estimate. The polynomial prefactor has log/T→0. Hence
liminf_{x→∞} x^(−1/n) log p(x)
≥−I_ε−θ_ε D/2−ε/2.
Now let ε↓0: D→0, θ_ε→θ_*, I_ε→C. This proves the desired lower logarithmic bound −C, matching Section 1.

The reserved block is a deterministic interval depending on the far-tail parameter, not a stopping time or assumed independent actual tail event; independence is only between disjoint Poisson time increments conditional on the specified endpoint signs, which was used exactly. Thus the density proof is entirely about the stationary-law limit and does not interpolate the finite-time large-deviation approximation at arguments approaching zero. The resulting b_n for physical position is the already-predicted source coefficient, not a new coefficient. The proof establishes log p(x)∼−b_n|x|^(1/n), not a multiplicative prefactor asymptotic. It makes no additional modality classification.
