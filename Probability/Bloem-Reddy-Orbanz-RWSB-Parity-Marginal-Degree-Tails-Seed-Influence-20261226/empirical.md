# All-walk-law almost-sure empirical power-tail order for size-biased random-walk graph growth

Candidate companion to exact19040B SHA74d1e151efc273dcf0d2f5b212697280cd54d8dd9f7f507a55bf7199a84030e3. Same source Bloem-Reddy–Orbanz arXiv:1612.06404v2, DOI10.1111/rssb.12289. The source's fixed-degree Yule law conditional on vanishing return cannot apply for even-positive P, and its universal marginal formula is disproved in parent. Parent Theorem C nevertheless established annealed empirical survival order for all P. Here we strengthen that to an almost-sure assertion about the actual empirical tail of the actual random graphs, without assuming a limiting degree distribution.

## 1. Statement

Use the source's multigraph RWSB with α∈(0,1), arbitrary fixed walk-length law P on positive integers, and notation a=(2−α)/2, ρ=1/a. Write N_t for number of vertices, d_v(t) for weighted degrees (loop counts two), and µ_t for their empirical probability measure. There are c,C>0 depending only on α such that on one event of probability one, simultaneously for every integer k≥1,

 c k^−ρ ≤ liminf_{t→∞} µ_t([k,∞))
         ≤ limsup_{t→∞} µ_t([k,∞)) ≤ C k^−ρ.                  (1)

As a consequence, on that same event every weak subsequential empirical degree limit (including path-dependent subsequences) has survival tail Θ(k^−ρ), with the same bounds. The empirical measures are pathwise tight since ∫d dµ_t=2t/N_t→2/α a.s. This does not assert exact fixed-k convergence, a local point-mass asymptotic, an exact tail constant, or bounds uniform in growing k=k(t).

The proof uses aggregate cohort moments and concentration, not a fictitious independence between degrees.

## 2. A deterministic-time-cohort moment envelope with almost-sure negligible error

Parent Eq (7), from exact start/terminal stationary marginals and the two-point loop increment, is for an old vertex of degree D at time u:

 E[F_j(D_{u+1})|F_u]=(1+ja/u) F_j(D)
    + [βj(j−1)/(2u)] Q_u(v,v) F_j(D)/(D+1),                 (2)

where F_j(x)=x(x+1)...(x+j−1). For integer j≥1, correction zero when j=1; otherwise nonnegative and at most C_j F_{j−1}(D)/u, with C_j depending on α,j. Parent Eq (8) established the uniform conditional bound at birth time s with degree 1:

 E[F_j(d_v(u)) | F_s]≤C'_j (u/s)^{aj}                        (3)

on its birth event; j=1 exact E d_v(u)=B_1(s,u), where B_j(s,u)=Π_{l=s}^{u−1}(1+ja/l), uniformly comparable to (u/s)^{aj}. All moments j available, no restriction on j; the constants are independent of P and birth history.

Consider terminal times T→∞ and a deterministic cohort birth window [s_1(T),s_2(T)]⊂{2,...,T}, with s_1(T)≥c_0 T for a fixed c_0>0 (which may depend on k below). Cohort members are all vertices born at these integer edge indices. For u≤T let S_j(u)=Σ_{cohort vertices born by u} F_j(d_v(u)), and S_j(s_1−1)=0. Birth probability α is fixed, newborn F_j(1)=j!. Thus conditional expected evolution obeys

 E[S_j(u+1)|F_u]
  = (1+ja/u) S_j(u)+R_j(u)+α j! 1_{u+1∈[s_1,s_2]},           (4)

where R_1=0 and 0≤R_j(u)≤ C_j S_{j−1}(u)/u for j≥2. The aggregate mean is obtained simply by summing the conditional means of all old-vertex terms; dependencies are irrelevant to this expectation.

Let M_{j,u}=S_j(u+1)−E[S_j(u+1)|F_u]. For fixed j and this deterministic sequence of windows, prove

 max_{s_1−1≤v≤T} |Σ_{u=s_1−1}^{v−1} M_{j,u}| = o(T) a.s.      (5)

For j=1 individual increments per edge bounded by 3 (two old endpoints plus possible newborn), hence bounded martingale differences and Azuma maximal inequality suffice, with summable exp(−c η² T) for threshold ηT. For arbitrary fixed j, choose δ>0 with 2δ(j−1)<1, and stop the martingale immediately before any step whose current cohort maximum degree exceeds T^δ. At an unstopped step, each old-vertex degree increases by at most two, at most two existing vertices have an increment, and at most one newborn is incorporated. Since F_j is fixed polynomial, the total cohort-moment increment is at most C_j (1+T^{δ(j−1)}) deterministically (it is a sum of at most two differences F_j(d+2)−F_j(d) plus j!). The conditional expected increment is bounded by the same constant because all possible next edge outcomes satisfy this bound. Thus stopped martingale differences are bounded by twice this quantity. Azuma maximal inequality gives probability at most C exp(−c η² T^{1−2δ(j−1)}) for partial sums exceeding ηT; this is summable.

The probability the stopping ever takes effect by T is at most the probability some cohort degree at T exceeds T^δ, by degree monotonicity. For each possible birth time s≥c_0 T, conditional on its birth use (3) at T with a large integer m, giving E d_v(T)^m≤C_m c_0^{-am}; thus a union/Markov bound over ≤T possible birth times gives probability ≤C_{c_0,m} T^{1−δm}. Choose m with δm>3, making this summable. No condition on realized earlier birth times or cross-vertex independence is needed. Consequently almost surely eventually no stop and the maximal stopped martingale estimate holds for each rational η>0. This proves (5). The estimates concern an array of martingales indexed by terminal T; for each T the window and stopping threshold are deterministic, so ordinary per-row Azuma and Borel–Cantelli apply.

Now define deterministic envelope E_j(u) by zero initial value at u=s_1−1 and recursion

 E_j(u+1)=(1+ja/u)E_j(u)+ C_j E_{j−1}(u)/u
                            +α j! 1_{u+1∈[s_1,s_2]},           (6)

where C_1=0 and omit E_0. On the full-measure event of (5) for each fixed j, uniformly u∈[s_1−1,T],

 S_1(u)=E_1(u)+o(T),    S_j(u)≤E_j(u)+o(T) for j≥2.           (7)

For j=1 solve its linear recurrence from (4) including M_{1,u}. The error at any u is weighted martingale sum whose weights B_1(v+1,u) are nonnegative, nonincreasing in v and uniformly bounded by C(c_0) since v≥s_1−1. Abel summation bounds absolute error by a constant times the maximal partial sum in (5), uniformly u. For induction j≥2, use (4)–(6) and R bound to get difference recursion upper with forcing C_j(S_{j−1}−E_{j−1})/u≤o(T)/u uniformly by induction. Propagation by products B_j(v+1,u) is bounded for fixed c_0, and Σ_{v≥s_1−1}^T 1/v≤C(c_0), so this forcing contributes o(T); noise is handled by the same Abel summation with B_j. This proves the upper in (7). The o(T) errors may depend on the window sequence and on fixed j, not on u.

The deterministic envelope is linear in birth forcings. By the same induction as parent Eq (8), the envelope generated by a unit birth at s with initial F_j(1)=j! is bounded for each j by C''_j (u/s)^{aj}, uniformly s,u. To verify explicitly, use B_j variation of constants; divide by B_j(s,u), and bound each lower-moment forcing by C_j (v/s)^{a(j−1)}/v. The normalized sum then bounded by C Σ_{v=s}^\infty(s/v)^a/v≤C' uniformly s; base j=1 exact B_1. Multiplying the birth forcings by α in (6) and summing gives

 E_1(u)=α Σ_{s=s_1}^{min(s_2,u)} B_1(s,u),
 E_j(u)≤ C_j^* Σ_{s=s_1}^{min(s_2,u)} (u/s)^{aj}.             (8)

These constants depend only on α,j, not c_0 or k. This uniformity across cohort locations is important for the eventual all-k bounds, even though convergence rates in (7) need not be uniform in k.

## 3. Lower empirical tail

Fix integer k≥2. There is c_a>0 with B_1(s,T)≥c_a(T/s)^a uniformly T≥s≥1; decrease it if necessary so c_a≤1. Set h_k=(c_a/(8k))^ρ, H_T=floor(h_k T). Take cohort of births in [floor(H_T/2), H_T] (large T ensures lower endpoint≥2). The hypothesis on s_1/T holds for this fixed k. Let length ℓ_T=s_2−s_1+1 and cohort vertex count n_C(T). The birth process strong law implies n_C(T)=αℓ_T+o(T) a.s., since cumulative birth counts at both deterministic linear times equal α times their indices plus o(T). In particular n_C(T)/T→α h_k/2>0.

For each birth time s in the window B_1(s,T)≥c_a(T/H_T)^a≥8k. Equations (7)–(8) give S_1(T)≥8k αℓ_T+o(T) and hence S_1(T)≥4k n_C(T) for sufficiently large T (the threshold for this may depend on k). Also

 S_2(T) ≤ C_2^* Σ_{s in window}(T/s)^{2a}+o(T)
         ≤ C' k² ℓ_T +o(T) ≤ C'' k² n_C(T)

eventually, with C',C'' depending only on α (since T/s≤C/h_k, and h_k^−2a=(8k/c_a)^2). Lower-order changes from floor operations are absorbed in fixed constants at large T. Moreover S_2≥Σ_cohort d_v² because F_2(d)=d(d+1).

If n_{\ge k} is number of cohort vertices with d_v≥k, their total degree is at least S_1−k n_C≥3k n_C. By Cauchy–Schwarz,

 (3k n_C)^2 ≤ n_{\ge k} Σ_{d_v≥k}d_v² ≤ n_{\ge k} S_2
             ≤ n_{\ge k} C'' k² n_C.

So n_{\ge k}≥c' n_C eventually for a constant independent of k, and dividing by N_T with N_T/T→α gives liminf µ_T([k,∞)) ≥ c' h_k/2=c k^−ρ. For k=1 the left side equals one identically; decrease c if needed.

## 4. Upper empirical tail

Fix integer k≥2 and put H_T=floor(T k^−ρ). Ignore the ≤H_T+1 vertices born through time H_T (the +1 accounts for two vertices at first edge). All later vertices form the cohort [H_T+1,T], again with s_1(T)/T bounded below for fixed k. Choose fixed integer j>ρ. Equations (7)–(8) and aj>1 yield

 S_j(T) ≤ C_j^* Σ_{s=H_T+1}^T (T/s)^{aj}+o(T)
         ≤ C' T^{aj}(H_T)^{1−aj}+o(T)
         ≤ C'' T k^{j−ρ}+o(T).

Here H_T∼T k^−ρ for fixed k, and constants independent of k (use H_T≥(T/2)k^−ρ eventually). Every late vertex of degree ≥k contributes at least k^j to S_j as F_j(d)≥d^j. Thus the total number of all vertices of degree≥k is at most H_T+1 + C'' T k^−ρ+o(T)/k^j. Divide by N_T and take limsup to obtain upper C k^−ρ with C depending only on α. Again k=1 automatic by enlarging C. Countably intersect the full-probability events used for fixed k and the finitely many moment levels; this yields the simultaneous claim (1).

For any weak subsequential empirical limit on the positive integers, the survival indicator 1_{[k,∞)} is bounded continuous in the discrete topology, so both inequalities pass to the limit. Tightness follows by Markov's inequality and the exact mean degree 2t/N_t. Thus every empirical weak limit almost surely has the survival exponent ρ, rather than only an annealed exponent. Full limiting density, constants, and growing-k uniform assertions remain outside this proof.

## Scope

Source arXiv:1612.06404v2 Algorithm1, Theorem3.3 condition(6), Theorem3.4, parent exact source correction and moment identities. This result gives a robust quantitative power-tail theorem even for walk laws for which the stated Yule–Simon hypothesis is false; it concerns size-biased starts only. Source exact tail under its loop-free assumption is credited. The deterministic cohort construction plus high-moment stopped martingale bound is new candidate leverage. Direct prior source/title/return-law checks from parent and additional conventional exact empirical-tail searches are provisional, no external acceptance or accepted erratum claim.