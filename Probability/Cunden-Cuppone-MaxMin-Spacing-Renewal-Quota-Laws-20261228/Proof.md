# Boundary and critical-window laws for the max-min spacing of renewal points
Independently internally audited mathematical theorem. No external novelty or acceptance claim.

## 1. Source and precise scope

F. D. Cunden, N. Cuppone, G. Gramegna, P. Vivo, “Maximal Minimal Spacing for Random Points,” J. Stat. Phys. 193 (2026), 118, DOI 10.1007/s10955-026-03680-5, https://arxiv.org/html/2606.04837v2 (published version https://pmc.ncbi.nlm.nih.gov/articles/PMC13522019/). Their §2, Lemma 2.1 and Theorem 3.1 characterize the optimum by i.i.d. threshold-reset cycle lengths. Their §3.2 treats proportional quotas, principally large deviations; §4.2.1 gives exact exponential-gap boundary laws (Gamma and Beta); §7 concluding directions (HTML §7 concluding directions, lines 692–695) explicitly asks about fixed M, fixed N−M, sublinear M, and the critical window for more general gap distributions. We use the source's exact renewal identity as the starting point, not a contribution. We prove a general nonlinear renewal-coordinate critical window, exact sparse normal laws for finite (2+δ) moment and for infinite-mean regularly varying gap laws of index strictly between zero and one, a Gamma law in the near-full fixed-deficit regime for every continuous gap law, and fixed-quota stable-regenerative gap laws and finite-mean stable limits. These are several broad answers to the stated future directions, not a classification of every possible heavy-tail/index-one/intermediate triangular regime.

Direct prior screening, 27 December 2026 UTC: current arXiv v2 HTML and cited published source, targeted exact source/author/title, sublinear quota, random max-min renewal spacing, stable subordinator, and registry-index searches (WRS/certXiv/LTS/AIProofWatch) returned source and classical related renewal extrema, not these general laws. Live GitHub blakestone-x/math search 2606.04837 returned zero files. Classical renewal CLT, elementary and second-order renewal theorems, regularly varying stable-subordinator/inverse-process limits and Mittag-Leffler moments are prior; novelty candidate is their exact translation to the stated optimization and uniform joint quota regimes. Priority remains provisional. Exponential and geometric case formulas and exponential asymptotics in source must be explicitly credited.

## 2. Definitions and exact source identity

Let X_j be i.i.d. strictly positive gaps, P_0=0, P_j=Σ_{i≤j}X_i. For integers 1≤M≤N set
S*_{N,M}=max_{0=i_0<i_1<...<i_M=N} min_j (P_{i_j}−P_{i_{j−1}}).
Define T(s)=min{k≥1:P_k≥s}, U(s)=E T(s), H(s)=U(s)−1=Σ_{k≥1}P(P_k<s), v(s)=Var T(s). By the source Lemma 2.1, greedy earliest threshold crossings exactly decide feasibility, including the fixed right endpoint because any unused remaining positive gaps can be appended to the last successful cycle:
P(S*≥s)=P(Σ_{j=1}^M T_j(s)≤N),                         (1)
where the T_j(s) are independent copies of T(s).

Unless stated otherwise the gap law has no atoms. Each finite sum P_k is then atomless, and S* is a finite max-min of block sums, hence atomless. For each finite s, T(s) has a uniform exponential tail in a neighborhood of s: choose δ>0 with P(X≥δ)>0; to stay below a fixed threshold requires fewer than a fixed number of these Bernoulli successes. This also proves local uniform integrability of every power. Thus H and v are continuous. H is nondecreasing, H(0+)=0, H(∞)=∞. Every h>0 is attained. If H is constant on an interval then every summand CDF is constant there, T(s) has the same distribution throughout it, and no block sum, hence no S*, lies in the interval or at either endpoint with positive probability. Consequently for any deterministic s with H(s)=h, the events H(S*)≥h and S*≥s agree modulo null sets. More precisely if the level set is a singleton this is immediate; otherwise use the left endpoint of the closed level set, and no atom. All transforms below can therefore use any root of a deterministic mean equation. Strict density or differentiability is not assumed for transformed laws.

## 3. Near-full quota, every continuous law

Write r=N−M. Suppose r=o(M), so M→∞. Put a=ess inf X≥0. For s↓a, F(s)=P(X<s)→0. If a>0 then for s<2a, P(P_k<s)=0 for k≥2, so T(s)−1 is Bernoulli(F(s)). If a=0, positivity gives P(P_k<s)≤F(s)^k; uniformly as F↓0, H(s)=F(s)+O(F(s)^2), v(s)=F(s)+O(F(s)^2), and E|T(s)−1−H(s)|^3=O(F(s)). These bounds follow from the tail-sum identity E W^j=Σ_{k≥1}(k^j−(k−1)^j)P(W≥k) for nonnegative integer W=T−1. The same statements hold if s lies in a possible plateau near a.

(A) Fixed r≥0:
M F(S*_{N,M}) ⇒ Gamma(r+1, rate 1).
Indeed for any x>0 choose threshold with F(s)=x/M. Continuity of F suffices, and no S* mass is in an F plateau sufficiently near lower support: if a>0 and s<2a, only single gaps can have values there; if a=0, an F plateau may contain sums, so use the following sandwich rather than a plateau assumption. At thresholds with F(s)=x/M, sum of M independent W=T−1 differs with probability O(M F²)=o(1) from a Bin(M,F) variable by coupling each W with 1_{W≥1}. Equation (1) gives P(S*≥s)→P(Pois(x)≤r). For x±ε thresholds, monotonicity alone sandwiches P(MF(S*)≥x) between tails at x±ε, regardless of plateaus. Let ε↓0. The limit is the Erlang upper tail e^{-x}Σ_{k=0}^r x^k/k!. Equivalently M H(S*) has this law since threshold H= x/M implies F∼x/M. If F(a+y)~c y^β with c,β>0, then (cM)^{1/β}(S*−a)⇒Gamma(r+1,1)^{1/β}. All fixed deficits, including M=N.

(B) Diverging r=o(M):
(M H(S*)−r)/√r ⇒ N(0,1).
For each fixed z choose H(s)=(r+z√r)/M. Such s can be chosen tending to a: for any η>0 H(a+η)>0. Hence F∼H, Mv∼r, and Lyapunov ratio for sum of M centered W is O(M F/(M v)^{3/2})→0. From (1) the tail at this transformed threshold tends 1−Φ(z). H-level event equivalence justified in §2. If moreover r=o(M^{2/3}), then M|H(S*)−F(S*)|/√r=O_P(r^{3/2}/M)=o_P(1), so F replaces H in this CLT. This latter conclusion follows from H(S*)=O_P(r/M) and uniform local bound H−F=O(F²). For a>0, H=F exactly near a, so the restriction r=o(M^{2/3}) is unnecessary. For arbitrary near-full r the H transform is the exact center, accounting for adjacent small-gap merges.

## 4. Interior proportional quotas and the exact critical window

Suppose M/N→θ∈(0,1) and U(s_0)=1/θ. Assume v(s_0)>0. This is automatic for nondegenerate continuous laws with unbounded support, but not for arbitrary bounded gaps; state it explicitly. All s_0 solving the equation have the same T law even if a plateau occurs. Let v_0=v(s_0). Then
(M U(S*)−N)/√(M v_0) ⇒ N(0,1).
For z fixed take s_N solving U(s_N)=N/M+z√(v_0/M). All subsequential limit points satisfy U=1/θ, by monotonicity/local continuity, and s_N stay in a compact subinterval of (0,∞). Hence v(s_N)→v_0, and local uniform exponential tails give Lyapunov. Equation (1) gives result. If U differentiable at a unique s_0 with derivative u_0>0, physical spacing CLT centered s_N^0 solving U=N/M needs local derivative control on a shrinking interval (e.g. U continuously differentiable near s_0): √M u_0(S*−s_N^0)/√v_0 ⇒ N(0,1). Otherwise the nonlinear coordinate is the precise nondegenerate statement; no differentiability or strictness claim hidden.

## 5. Sublinear quota, finite variance and moment

Assume E X=μ∈(0,∞), Var X=σ²∈(0,∞), E X^{2+δ}<∞ for some δ>0. Let M→∞, M=o(N). Then
(M U(S*)−N)/( (σ/μ)√N ) ⇒ N(0,1).                (2)
This covers every sparse sequence regardless of growth rate M. We prove the moment control needed for a triangular CLT, not just invoke a one-cycle weak limit. For s→∞, ordinary inverse-count CLT gives
(T(s)−s/μ)/√s ⇒ N(0,σ²/μ³)
since {T(s)≤k}={P_k≥s} and use k=floor(s/μ+x√s), with the negligible integer correction. In fact the normalized variables have uniformly bounded (2+δ') moments for any 0<δ'<δ (take δ≤1 without loss). For deviations |T−s/μ|>x√s, x≥1 and x√s up to O(s), the relevant sum index k≤C s and difference between s and kμ≥c x√s except an O(1) integer correction; Rosenthal's inequality bounds E|P_k−kμ|^{2+δ}≤C k^{1+δ/2} and Markov gives C x^{−2−δ}. A lower deviation with k≤0 is impossible. Upper deviations beyond a sufficiently large multiple of s have exponential bound C exp(−c k), using E e^{−λ X}<1 and P(P_k<s)≤e^{λ s}(E e^{−λX})^k. Tail integration gives the moment bound. Therefore U(s)~s/μ, U(s)−s/μ=o(√s), v(s)~(σ²/μ³)s, and centered 2+δ' moment ≤C s^{1+δ'/2}.

For each z choose U(s)=N/M+z(σ/μ)√N/M. Then s∼μ N/M→∞, M v(s)∼(σ/μ)^2 N, and Lyapunov ratio O(M^{−δ'/2})→0. Equation (1) proves (2).

Physical-spacing conversion: when a renewal density u(s)=U'(s) exists for sufficiently large s and u(s)→1/μ, choose s_N^0 with U(s_N^0)=N/M. Then
(M/(σ√N))(S*−s_N^0) ⇒ N(0,1).
This needs the derivative convergence, not merely first-order U∼s/μ, because physical windows can shrink. It follows by mean-value comparison uniformly beyond large deterministic thresholds; (2) ensures S*/s_N^0→1 in probability. One sufficient condition is a directly Riemann integrable density for the gap law, using the classical key renewal density theorem, subject to its standard nonarithmetic assumptions (automatically for a density). Alternatively for every nonarithmetic gap law with E X²<∞, the classical second-order renewal expansion U(s)=s/μ+E X²/(2 μ²)+o(1) gives
(M S*−μN+M E X²/(2μ))/(σ√N)⇒N(0,1)
when M=O(√N); the o(1) remainder then contributes o_P(1) after scaling. Centering at μN alone is valid if M=o(√N). For M≫√N use (2) or sufficient derivative conditions instead of silently discarding renewal bias.

## 6. Sublinear quotas, infinite-mean stable gaps of index 0<α<1

Assume tail P(X>s)=s^{−α}ℓ(s), α∈(0,1). Gap law atomless for the transform. Write b(s)=1/P(X>s). Let D_t be the α-stable subordinator normalized by E e^{−λD_t}=exp(−t Γ(1−α)λ^α), and E_α=inf{t:D_t≥1}. Standard domain-of-attraction convergence gives P_{floor(b(s)t)}/s⇒D_t and T(s)/b(s)⇒E_α; at fixed t the latter follows directly from strict continuous stable distribution and the inverse event {T≤k}. Uniform all-moment integrability follows from P(T(s)>k)≤(1−1/b(s))^k, because any one increment ≥s crosses threshold; use no atoms, or replace tail by ≥. For every integer j≥1,
E E_α^j = j!/[Γ(1−α)^j Γ(1+jα)].
For completeness take level x>0 and E_α(x)=inf{t:D_t≥x}; Laplace transform in x of the survival probability equals λ^{−1} exp(−t Γ(1−α)λ^α), by ∫_{D_t}^∞ e^{−λx}dx. Integrate j t^{j−1} dt and invert λ^{−1−jα}; self-similarity E_α(x) law x^α E_α makes the coefficient unique. In particular U(s)~c_α b(s) with c_α=1/[Γ(1−α)Γ(1+α)], and
v(s)/U(s)^2→w_α=2Γ(1+α)^2/Γ(1+2α)−1>0
(the strict variance of E_α). Centered third moment O(U(s)^3). For M→∞, M=o(N), choose U(s)=(N/M)(1+z√(w_α/M)); s→∞; Lyapunov ratio O(M^{−1/2}). Therefore
√M [M U(S*)/N−1] ⇒ N(0,w_α).                     (3)
In particular S*/s_N^0→1 in probability for U(s_N^0)=N/M, by regular variation of U with positive index α. If U differentiable with s U'(s)/U(s)→α, the physical CLT
√M (S*/s_N^0−1)⇒N(0,w_α/α²)
follows by a mean-value argument (or integral of U'/U). Regular variation alone does not imply that stronger local derivative control, so (3) is the all-tail assertion without it.

## 7. Every fixed quota in the stable and finite-mean regimes

(a) For the previous α∈(0,1) law, atomlessness not needed here. Choose a_N with N P(X>a_N)→1. For fixed M≥1 the limit is exact:
S*_{N,M}/a_N ⇒ (E_{α,1}+...+E_{α,M})^{−1/α},       (4)
where the E_{α,j} are iid copies of E_α from §6. For any fixed s>0, T(a_N s)/N⇒s^α E_α, joint independently over the M source cycles. Equation (1) gives limiting tail P(Σ E_α≤s^{−α}). E_α has an atomless law because P(E_α≤t)=P(D_t≥1) is continuous in t>0, and no endpoints carry mass; convolution is atomless. This proves (4). For M=1 the negative power recovers D_1 in law, as a required check.

There is also an exact joint relative law and common coupling of every fixed finite family of quotas. Let R=closure{D_t:0≤t≤1}. For a compact subset A of [0,b] containing 0 and b define Δ_M(A) as the maximal minimum spacing of an ordered M+1 tuple in A including endpoints, allowing repeated points if needed (then min zero). The map is continuous under Hausdorff convergence of A with endpoints: choose corresponding nearest points, preserve their order whenever the achieved minimum is positive, and change each gap by at most twice the maximum location mismatch. The reverse bound follows by compactness of maximizing tuples (including endpoint convergence); thus no nontriviality assumption needed for continuity. The stable functional domain-of-attraction theorem for partial-sum paths gives J1 convergence of P_floor(Nt)/a_N to D_t on [0,1] (classical iid regular variation point-process proof; stable process has no fixed-time jump). Under J1 convergence of monotone càdlàg functions their closed ranges converge in Hausdorff metric because time changes are onto and uniform vertical error controls actual images and their closures. Therefore jointly
(S*_{N,M}/a_N, P_N/a_N, S*_{N,M}/P_N) ⇒ (Δ_M(R), D_1, Δ_M(R)/D_1).
The marginal Δ_M(R) has the law in (4). This establishes the relative-spacing limit as a functional of the stable regenerative range, not as independent of total length; no independence claimed. For M>1 the normalized stable range generally leaves random macroscopic gaps and is not a uniform deterministic interval.

(b) For every finite-mean positive law, any fixed M: S*/N→μ/M a.s., S*/P_N→1/M a.s. In fact deterministic inequality 0≤P_N−M S*≤M max_{1≤i≤N}X_i follows by taking for each equal-division target j P_N/M a nearest available point, e.g. first point to its right, with error in [0,g_N] and strictly ordered as long as g_N<P_N/M. If g_N≥P_N/M then P_N−M S*≤P_N≤M g_N anyway. By SLLN and max X_i/N→0 a.s. this proves claim.

(c) Moreover suppose centered sums obey (P_N−Nμ)/a_N⇒Z, with nondegenerate stable (including normal) limit and a_N regularly varying of index 1/β for β∈(1,2], a_N=o(N), N P(X>εa_N) bounded for each fixed ε>0 (true in stable domains). Then
(M S*−Nμ)/a_N ⇒ Z
for each fixed M, and jointly over finitely many fixed M with the same Z. To improve the crude global maximum bound, for each interior target j P_N/M its crossing index lies within O_P(a_N) of floor(jN/M). Indeed P_floor(jN/M)−μ jN/M=O_P(a_N) by stable norming and tightness, and P_N−μN=O_P(a_N). For any fixed K, sums of floor(K a_N) additional increments to either side of that deterministic index are μ K a_N+o_P(a_N) by the weak law; using K arbitrarily large gives the localization. The crossing gaps in these finitely many deterministic windows of radius K a_N are all o_P(a_N) by union bound: O(K a_N) P(X>εa_N)=o(1). On this high-probability event all crossing errors at equally divided random targets are o_P(a_N), and distinct by P_N/M~μN/M. Adjacent gap errors therefore yield P_N−M S*=o_P(a_N) and the claimed stable limit. For finitely many quotas union bound applies; result does not say relative deficit is o_P(1) unscaled.

## 8. Remaining open scope

The exact renewal-coordinate windows are robust to singular continuous gap CDFs. A complete sparse-quotas classification in finite-mean infinite-variance stable domains for M diverging may have additional phase transitions because the first-passage fluctuations can change from soft-truncated stable to Gaussian depending on the relationship between threshold and gap extremes. Neither that nor the borderline α=1 infinite mean general sparse case is claimed. Fixed relative-spacing second-order deficit for general finite-mean gaps is also distinct. The source exponential laws and source renewal identity are not claimed as new. No higher-dimensional extension attempted.
