# Exact arrival-moment saturation and attainment in the worst-case GI/GI/1 queue

Independently internally audited dependent companion, 28 December 2026. Primary source J. van Leeuwaarden, arXiv:2612.14595v1 https://arxiv.org/pdf/2612.14595, actual independent i.i.d. nonnegative interarrival and service laws at prescribed moments. Its bounded-core variance-defect and rare-atom restoration Prop3 and §5 Eq27 are prior. Exact parent full weak compactification manuscript:
 VanLeeuwaarden-Daley-Kreinin-Trengove-Chen-Whitt-WorstCase-GIGI1-AllJointMomentLaws-Exact-VarianceEscape-WeakCompactification-AttainedCore-Certified-GlobalApproximation-Review-20261228.md
28803B SHA dba4782d0f8c6b9309e02d237d44f5ccafb537b8467db59dcbcf9d6061824a77; independent cold PASS receipt in preceding audit. Here prove strict arrival-variance budget saturation, exact worst arrival attainment for every fixed service law, and no arrival variance escape in joint optimizing sequences. Classical convex-order monotonicity for GI/GI/1 (Stoyan, see *The effect of variability in the GI/G/s queue*, Cambridge J. Applied Probability, and Stoyan–Stoyan prior cited in queueing literature), and Spitzer mean formula are prior; we use a strict one-step conditional spread, not claim new weak convex ordering.

Mandatory direct recent prior Anonymous EvidencePress DOI10.5281/zenodo.25017923, *Worst-case queueing delay from two moments: exact counterexamples, transition laws and a certified bracket*, complete source https://raw.githubusercontent.com/ipitchford/worst-case-queueing-delay-two-moments/main/manuscript.tex line494 explicitly states the arithmetic nonoptimality corollary does not establish existence of a maximiser; further line574,638 likewise distinguishes suprema and attained laws. Their exact DKT-II disproof, arithmetic obstruction, open-dense failure and benchmark bracket remain prior, not duplicated. This note closes that missing existence question (and all positive-service fixed laws) conditional on exact general compactification parent, while no explicit support shape or finite rational support claimed. Direct current searches for GI/GI/1 worst-case fixed service arrival law maximizer existence compactness and convex ordering found classical monotonicity, numerical finite-support candidates, source and exact EvidencePress prior, not matching unrestricted attainment/saturation theorem. Priority provisional; no external publication or external acceptance.

## 1. Statement

Let nonnegative independent interarrival U and service V each repeat i.i.d. across customers, with fixed m_A=EU>m_S=EV>0 and finite second moments. Let δ=m_A−m_S. For arrival prescribed raw second moment A≥m_A², define compact relaxed class C_A={laws U≥0, EU=m_A, EU²≤A}. For prescribed service second moment B≥m_S², analogously C_B. Let W(U,V) actual stationary Lindley waiting time.

(a) If EU²<A, then for this exact V with positive mean there exists a same-mean U' with EU²<E(U')²≤A and EW(U',V)>EW(U,V), even U' arbitrarily close to U weakly and in W_2 when chosen variance increment arbitrarily small. Thus no relaxed maximizing arrival law can have any slack, at fixed service or in corrected joint core.

(b) For every fixed nonnegative V of positive mean m_S<m_A and finite second moment,
  sup_{EU=m_A, EU²=A} EW(U,V)
  = max_{U∈C_A} EW(U,V)
is attained by some U with exact prescribed second moment A. The set of maximizing arrival laws is nonempty compact in W_2, and every maximizing sequence (including relaxed sequences) has W_2-convergent subsequences whose limits are exact-moment maximizers. No shape, number of atoms, or explicit solution claimed.

(c) In the full joint compactification of parent, corrected objective
  F(U,V)=EW(U,V)+(B−EV²)/(2δ)
attains its maximum on C_A×C_B; EVERY maximizing pair has EU²=A. Thus original exact arrival+service maximization is equivalent to maximum over exact arrival and relaxed corrected service only. All original maximizing sequences, or corrected-core maximizing sequences, have jointly weakly convergent subsequences and their arrival marginals converge along each such subsequence in W_2 to exact second-moment maximizers. In fact the family of squares of arrivals of any such maximizing sequence is uniformly integrable: no arrival variance can escape, though service variance may escape and its exact correction is parent theorem. Joint exact attainment is therefore equivalent to existence of one maximizing core with full service second moment. No claim that service variance is necessarily saturated, or that any joint exact maximizer exists when B>m_S².

(d) The exact fixed-service optimal value and joint worst value S^*(A,B) are strictly increasing as a function of A within [m_A²,∞) (all other moments fixed, m_S>0). No assertion about strict dependence on B.

## 2. Strict localized spread

Positive m_A implies P(U>0)>0. Choose finite 0<a≤b<∞ with P(a≤U≤b)>0. Positive m_S implies P(0<V<L)>0 for all sufficiently large finite L; choose L>b and with this property. On E={a≤U≤b}, independently of V choose conditional randomized replacement Z_U taking 0 or L with probabilities 1−U/L, U/L. It has conditional mean U and conditional second moment L U. With probability η∈(0,1] perform this replacement on E, otherwise keep U; outside E keep U always. Use independent auxiliary randomization for each input/customer. Result U'≥0 with E[U'|U]=U, hence EU'=m_A. Exact second-moment change
  E(U')²−EU² = η E[U(L−U); E] = η c_U,
where 0<c_U<∞ because a>0, b<L and P(E)>0. If slack A−EU²>0, choose η sufficiently small positive that change≤slack. For weak and W_2 approximation as η↓0, coupling directly gives E|U'−U|²=η c_U (martingale conditional mean relation), so W_2→0.

For fixed u∈[a,b] and v∈(0,L), function x↦(v−x)^+ convex with kink strictly between 0,L. Conditional Bernoulli replacement increases expectation strictly:
  E[(v−Z_u)^+]−(v−u)^+=
     u(1−v/L)          if 0<u≤v<L,
     v(1−u/L)          if 0<v≤u<L.
Both expressions strictly positive (agree at u=v); all other v≥0 have nonnegative difference by Jensen. Multiply η>0 on E and integrate over U,V independently. The rectangle E×{0<V<L} has positive probability, so
  E(V−U')^+ > E(V−U)^+.

For n independent increment pairs, couple independent copies of this martingale spread conditional on original U_1,…,U_n and services V_1,…,V_n (services stay independent of spreads). Then conditional expectation of S_n'=Σ(V_i−U_i') equals original S_n. Jensen gives E(S_n')^+≥E(S_n)^+ for every n. Both negative drift W have finite mean by parent Lindley square-truncation argument. Classical Spitzer mean identity 
  EW(U,V)=Σ_(n≥1) (1/n) E(S_n)^+
(valid for iid integrable increments with negative drift and finite second here, by finite-horizon expected maximum identity and monotone convergence)
yields strict inequality since n=1 strictly and all others weakly increase. This is the complete strictness argument, stronger than merely weak convex-order monotonicity. In joint objective service fixed during change, B−EV² constant. Proves (a).

## 3. Attainment and optimizing sequences

By parent theorem, fixed service EW is weak continuous on compact C_A (no arrival second-moment correction), so attains maximum, and exact arrival class dense weakly gives same supremum. Part(a) excludes every slack maximizer, proving exact arrival attainment. Alternatively equality supremum immediately equals attained relaxed value because every relaxed optimizer saturated. This explicitly fills the existence not established by EvidencePress's exact DKT-II counterexample. If A=m_A² family singleton deterministic, trivially saturated. Positive service mean essential: with V=0 identically EW=0 for every arrival law and no strict saturation, though exact-budget optimizers exist.

For any maximizing sequence in C_A, every weak cluster point maximizes by compactness and continuity; all have second moment A. Therefore its second moments converge to A, and more strongly its square family UI. To verify latter, suppose not. Then there are ε>0, subsequence n_j→∞ and R_j→∞ with E[U_(n_j)²; U_(n_j)>R_j]≥ε. Pass to a further weakly convergent subsequence with saturated limit U_*. Choose R so E[min(U_*²,R²)]>A−ε/4. Bounded continuous truncated-square expectation convergence gives for large j E[min(U_(n_j)²,R²)]>A−ε/2. But E U_(n_j)²≤A and tail beyond R_j≥2R contributes at least (1−R²/R_j²)ε to difference EU_(n_j)²−E min(U_(n_j)²,R²), eventually >ε/2, contradiction. Thus square UI. Weak cluster convergence plus second-moment convergence is exactly W_2 convergence, so relative compactness in W_2. Same proof with joint weak compactness and corrected F continuous applies to joint maximizing sequences of parent, and shows all arrival squares UI. Set of fixed-service maximizers closed in W_2 by continuity, hence W_2-compact. Service need not obey analogous property because corrected objective includes negative actual service second term; part(a) cannot be transferred to that penalized coordinate.

Finally for A_2>A_1, take maximizing fixed-service law at A_1, or joint core maximizing pair for A_1,B. Its arrival second moment exactly A_1, hence slack at A_2. Apply (a) to improve without exceeding A_2, with service unchanged. Relaxed maximum at A_2 strictly larger, and by parent equal original exact supremum. This proves (d) including A_1=m_A². No quantitative lower slope or support structure claimed.

## 4. Scope

This is an existence/saturation theorem, not a new closed expression for the extremal value and not another DKT-II disproof. In deterministic service regime it gives actual attainment by some possibly unbounded/irrational-support law, consistent with EvidencePress prior obstruction to rational arithmetic support, not contradiction. No service-budget saturation claim, no operational guarantees or dependent-arrival extension. Two cold audits passed, including one reviewer of the parent who was not author of this companion; see Audit-A.md and Audit-B.md. AI-assisted; no external publication.
