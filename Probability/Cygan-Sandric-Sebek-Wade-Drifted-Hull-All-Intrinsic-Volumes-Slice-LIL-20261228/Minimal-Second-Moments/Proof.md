# Convex hulls of random walks and their running averages: all intrinsic-volume second moments under only finite increment variance

Internally independently audited proof, 28 December 2026. The two cold mathematical and source audits are linked in README. Same source program as exact 17019B SHA372fa896e4df61041a6f49664b372547a9f58909e7a34476deac6647b30e6e96
Cygan-Sandric-Sebek-Wade-Drifted-RandomWalk-ConvexHull-AllIntrinsicVolumes-Exact-Anisotropic-SliceValuation-CovarianceOnly-Variational-LIL-JointCluster-Companion-20261228.md
whose deterministic slice theorem gives full joint distributional limits in every dimension with drift. Here strengthen those joint laws to convergence of every first and second moment and every cross second moment under only finite second increment moment, both with/without drift, no general-position restriction. No claim for arbitrary higher moments. Source zero-drift distribution law classical Donsker, and weaker moment-convergence assumptions prior explicitly credited below.

Primary prior: Cygan, Sandrić, Šebek, *Convex hulls of stable random walks*, arXiv:2202.12579, https://arxiv.org/pdf/2202.12579 (Electron. J. Probab. 27 (2022), paper 98). Direct PDF pp22–25, Theorems3.9,3.13, Propositions4.1,4.2, Remark4.3: expected and variance asymptotics for intrinsic volumes under general-position and moment E||Z||^(kp) finite, p>1 or p>2 respectively, including drifted intermediate volumes; paper p26 Proposition4.4 gives finite-second Efron–Stein bound for V_1 and explicitly conjectures linear-order variance of V_1 under drift (the finer V_1 scale is separate, not claimed here). Theorem3.11 their exact standard space–time Brownian expected volume formula credited. Wade–Xu arXiv:1408.4560 provides planar moment results under weaker assumptions (not new here), and arXiv:1301.4059 planar drift perimeter fluctuation. Vysotsky–Zaporozhets arXiv1506.07827 Cor3 physical p12 gives finite-n exact expected intrinsic volume wedge sum under GP, known prior; we give an optional moment bound using it after routine smoothing, but main proof requires none of that formula. The new argument is a dimension-by-dimension segment replacement bound and martingale truncation bootstrap upgrading finite second increment moment to exact second-moment convergence in every dimension. Current exact source-ID repo search has neighboring source theorem only, no same minimal-moment theorem, and direct conventional queries for expected/variance intrinsic volumes finite-second moment no GP identified source and planar prior, not same result. Priority provisional, no external publication or external acceptance.

## 1. Exact theorem

Let Z_1,Z_2,… iid in R^d, d≥1 fixed, E||Z||²<∞, with mean µ and covariance Σ not required nonsingular. Write S_i=Σ_(j≤i)Z_j, S_0=0. Let H_n=conv{S_0,…,S_n}, and G_n=conv{0,A_1,…,A_n}, A_i=i^-1 Σ_(j≤i) S_j. For k∈{1,…,d}, set
  s_(n,k)=n^(k/2) if µ=0, and n^((k+1)/2) if µ≠0.
Then all families
  { (V_k(H_n)/s_(n,k))² : n≥1 },    { (V_k(G_n)/s_(n,k))² : n≥1 }
are uniformly integrable. Thus the entire 2d-vector of scaled intrinsic volumes converges jointly in distribution with convergence of all first and second moments and cross products. If µ=0, joint limit is intrinsic-volume vector of conv{Σ^{1/2}B(t)} and conv{g_(Σ^{1/2}B)(t)}, t∈[0,1], with common standard R^d Brownian motion B and averaging operator g(f)(t)=t^-1 ∫_0^t f(s)ds, g(f)(0)=0. If µ≠0, joint limit is the previous slice formula
  ((||µ|| I_k(B_F;Q))_(k=1)^d, (||µ||/2 I_k(g_B_F;Q))_(k=1)^d),
where F=µ⊥, Q=transverse covariance, B_F standard Brownian motion on F (common to both), and
  I_k(f;Q)=∫_0^1 V_(k−1)^F((conv{(t,Q^{1/2}f(t)):0≤t≤1})_x) dx.
Subscript x means section in F at time/longitudinal x. At k=1 value 1, so these two limiting components deterministic. For d=1 V_0({0})=1 as usual. Here all V normalized by standard Steiner formula, independently of ambient embedding.

In particular the normalized variance limits and mixed covariances exist and equal those of corresponding explicit common Brownian functionals, and include degenerate covariance cases. We do not claim asymptotics on a finer scale for deterministic first-order limits.

For raw H_n with nonzero drift, as an explicit normalization check, using prior Cygan–Sandrić–Šebek Theorem3.11 and Kubota slice identity of parent,
  lim E V_k(H_n)/n^((k+1)/2) =
  ||µ|| [2^((k+1)/2) π^((k−1)/2)/(k+1)!] V_(k−1)(Q^{1/2}B_Funit)/κ_(k−1). (A)
Here B_Funit is deterministic unit ball in F, not the Brownian path. This numerical factor is prior Brownian expected volume, not newly discovered. The theorem removes stronger higher moments and GP for this convergence, and covers second moments and running averages under the same minimal assumption.

## 2. Exact segment addition and one-increment replacement bound

For nonempty compact convex K⊂R^d, nonzero vector v, let P_v denote projection onto v⊥. Exact identity for 1≤k≤d:
  V_k(K+[0,v])=V_k(K)+||v|| V_(k−1)^(d−1)(P_v K).      (1)
Indeed, for every r≥0, the fibers of L=K+rB_d along the v-direction are compact intervals (including singletons) or empty. Minkowski addition by [0,v] increases length of each nonempty fiber by ||v||, not altering its projected base. Thus |L+[0,v]|−|L|=||v|| |P_v K+rB_(d−1)|. Comparing coefficients in the exact Steiner polynomials proves (1), including lower-dimensional cases. In d=1 the transverse dimension0 convention gives V_0 nonempty=1. For v=0 difference zero. Translation invariance applies equally to [−v,0]. This is classical extrusion geometry, not a novelty claim.

We only need dimension-dependent bound V_j(P_v K)≤C_d V_j(K), j≥0; classical intrinsic volumes decrease under orthogonal contraction (see *Entropic exercises around the Kneser–Poulsen conjecture*, DOI10.1112/mtk.12210, immediately before/after Cor2.6). To make the proof independent even of that fact, a constant bound follows as follows. For any convex compact C in a Euclidean space dim≤d, choose x_0∈C, and recursively x_i maximizing distance r_i to affine span of x_0,…,x_(i−1); if r_i=0 all remaining zero. Distances r_i nonincreasing. In Gram–Schmidt coordinates e_i about x_0, every x∈C obeys |<x−x_0,e_i>|≤r_i, hence C contained box with side lengths 2r_i (zero outside affine span). Classical box product Steiner polynomial or iteration of (1) gives V_j(box) equal sum of all j-fold products of side lengths. Thus V_j(C)≤2^j binom(d,j) ∏_(i=1)^j r_i. The simplex of first j+1 chosen points has j-volume ∏r_i/j!, and if j exceeds affine dimension both sides zero. Apply to C=P_v K and lift those j+1 points to K. Orthogonal projection cannot increase simplex j-volume (Gram/exterior-power contraction), so V_j(K)≥projected simplex volume by intrinsic-volume monotonicity and agreement on j-simplex. This gives the claimed bound C_d independent of v,K,j (take max over 0≤j≤d, with j=0 trivial). We may use this harmless constant instead of exact projection contraction.

For fixed i≤n, put Z_i=0 leaving all others unchanged, and denote respective hulls H_n^{[i]},G_n^{[i]}. Then raw vertices after index i are translated from deleted version by Z_i, earlier vertices unchanged. Averaged vertices at j≥i are translated by ((j−i+1)/j) Z_i, coefficients in [0,1], earlier vertices unchanged. Both hulls (old/new within either family) therefore satisfy mutual containments K⊂K_del+[0,Z_i] and K_del⊂K+[−Z_i,0]. Additionally projections perpendicular Z_i coincide, since every vertex moves parallel to Z_i. Applying (1) both directions and equality of projections yields
  |V_k(K)−V_k(K_del)|≤||Z_i|| V_(k−1)(P_(Z_i) K_del)
                   ≤C_d ||Z_i|| V_(k−1)(H_n^{[i]}).    (2)
For averaged family use G_n^{[i]}⊂H_n^{[i]}, since every average lies in convex hull of deleted path. Raw deleted hull has exactly the law of H_(n−1): zero step repeats previous vertex and all other n−1 increments retain order. For averaged deleted hull this equality of distribution is not needed (different time weights), only its containment. Both deleted hulls independent of Z_i and an independent copy Z_i'.

Replace Z_i by Z_i' instead of zero, denoting resampled functional F^(i) for either F=V_k(H_n) or F=V_k(G_n). Applying (2) to both walks relative to the same deleted hull yields
  |F−F^(i)|≤C_d (||Z_i||+||Z_i'||) V_(k−1)(H_n^{[i]}),  (3)
whose two factors are independent. This avoids ever taking 2k-th moments of one large increment, the defect of a global bounding-box proof. It is valid for arbitrary orientations, repeated points, ties, and lattice increments.

Finite-n square integrability: H_n⊂Σ_(i=1)^n [0,Z_i], and G_n⊂H_n. For a zonotope, iteration of (1) on projected generating segments gives
  V_k(Σ[0,z_i]) = Σ_(I⊂[n],|I|=k) ||∧_(i∈I) z_i|| ≤ Σ_(I,|I|=k)∏_(i∈I)||z_i||.
Each term square integrable because all i distinct and increments independent; finite sum square integrable by Cauchy–Schwarz. This exact zonotope coefficient formula is elementary induction from (1) and wedge decomposition along the newly added vector. If n<k, both vanish as expected. No bound involving ||Z_i||^(2k) has been made.

## 3. Uniform first-moment bound (optional prior route)

For clarity we record an explicit mean order, though the main martingale proof can instead obtain bounded means from tightness plus bounded variance. Prior Vysotsky–Zaporozhets Cor3 states under general position that 
  E V_k(H_n)= (1/k!) Σ_(j_1+…+j_k≤n,j_i≥1) E||S_(j_1)^(1)∧…∧S_(j_k)^(k)|| /(j_1…j_k),
with independent block copies. The displayed arXiv v1/vlatest Gram subscripts have possible typographical d/k mismatch; the following proof and Cor3 proof describe k vectors exactly. For arbitrary iid finite-second increments, add independent ε standard-Gaussians to each increment. Their laws satisfy GP, continuous hull functional and zonotope bound dominated uniformly ε∈[0,1] by finite products of independent ||Z_i||+||G_i||. Wedge block RHS likewise dominated by products of independent sums of these norms. Dominated convergence for fixed n extends exact expectation formula to all such iid increments. This smoothing is a routine consequence of the prior, not a new finite-n identity claim.

Write block S_j=jµ+W_j centered, E||W_j||²=j E||Z−µ||². Multilinearity of wedge allows at most one drift term (two proportional µ wedge to0). Independence of distinct block copies gives
  E||∧ S_(j_i)^(i)|| ≤ C ∏√j_i    if µ=0,
  E||∧ S_(j_i)^(i)|| ≤ C (1+Σ√j_i) ∏√j_i    if µ≠0.
Divide by ∏j_i and sum over j_i≤n, dropping original simplex constraint. Since Σ_(j≤n) j^-1/2≤2√n and Σ√j_i≤k√n, get E V_k(H_n)≤C s_(n,k), and E V_k(G_n)≤same by containment. This bound does not require evaluating an asymptotic Riemann integral; exact means of limiting variables follow by the new convergence/UI plus prior Brownian constants.

## 4. Inductive square uniform integrability, not just bounded variances

Fix either zero or nonzero drift and use its s_(n,k). For k=0 take V_0=1. If µ=0, s_(n,0)=1; if µ≠0, use s_(n,0)=1 separately (and note √n/s_(n,1)=n^-1/2≤1). We prove UI of squares for all k by induction on k for raw H_n, and concurrently center-of-mass G_n using the same lower raw bound. Include H_0={0}; finite n=1 edge cases have finite moments.

Let X_{n,k}=F/s_(n,k), with F one of the two functionals. Let filtration F_i=σ(Z_1,…,Z_i) for 0≤i≤n and Doob martingale differences
  Δ_(n,i)=E[X_{n,k}|F_i]−E[X_{n,k}|F_(i−1)].
Because resampled X^(i) replaces Z_i by independent copy, E[X^(i)|F_i]=E[X|F_(i−1)], so Δ=E[X−X^(i)|F_i]. By (3) and conditional Jensen,
  √n |Δ_(n,i)|≤E[Y_(n,i)|F_i],
  Y_(n,i)=C_d (||Z_i||+||Z_i'||) √n V_(k−1)(H_n^{[i]})/s_(n,k).        (4)
For µ=0, √n/s_(n,k)=1/n^((k−1)/2); for drift k≥2, equals 1/n^(k/2), matching lower normalization s_(n−1,k−1) up to factor≤1, and k=1 base treated separately. For n=1,k≥2 lower raw H_0 value zero except V_0; all finite edge cases harmless. Induction says lower normalized raw squares UI, hence same for scaled lower factor in (4) uniformly n,i. Upper factor (||Z_i||+||Z_i'||)² fixed distribution integrable, independent of lower factor. Products of independent nonnegative UI families with bounded means are UI: on product>K, split event where either factor>√K, factor expectations separate by independence, and each tail tends to0 uniformly. Therefore {Y_(n,i)²}_all n,i UI.

Conditional expectation preserves square UI uniformly over arbitrary sigma fields. Explicit proof: for nonnegative Y with W=E[Y|F], split Y into ≤a/2 and >a/2 parts. On W>a, W≤2 E[Y 1_{Y>a/2}|F]. Jensen yields
  E[W² 1_{W>a}] ≤4 E[Y² 1_{Y>a/2}].
Together with domination (4), this proves exact uniform tail condition
  sup_(n,i) n E[ Δ_(n,i)² 1_{√n |Δ_(n,i)|>a} ] →0 as a→∞.      (5)
In particular E(Δ²)≤C/n, so martingale orthogonality gives Var(X) uniformly bounded (equivalently Efron–Stein using (3)). Mean bounded already by Section3, or by tightness from the distributional laws and Chebyshev with this variance bound.

Crucial bootstrap from (5): for a fixed a>0 truncate and re-center each difference,
  T_(n,i)=Δ_(n,i)1_{√n|Δ_(n,i)|≤a}−E[Δ_(n,i)1_{√n|Δ_(n,i)|≤a}|F_(i−1)].
This is a martingale difference with |T|≤2a/√n. Azuma–Hoeffding gives a tail for |Σ_i T_(n,i)| uniformly subgaussian in n with parameter depending only on a, because sum of squared ranges bounded by a constant times a². In particular these truncated sum squares are UI uniformly n for each fixed a. The remainder Δ−T is the complementary centered truncated variable, its second moment ≤E[Δ² 1_{√n|Δ|>a}] by conditional variance; different i remainders are still martingale differences and orthogonal. Thus
  sup_n E|Σ_i (Δ_(n,i)−T_(n,i))|² ≤ sup_n Σ_i E[Δ² 1_tail] →0 by (5).
The centered sum X−EX=Σ Δ is uniformly approximable in L² by the truncated sums. UI of squares passes to such uniform L² approximations: for variables U,V, 
  E[U² 1_{|U|>R}] ≤4 E[(U−V)²] + 4 E[V² 1_{|V|>R/2}],
by splitting |V|≤R/2 versus complement and |U|>R. First choose a large for the approximation and then R large for the fixed-a truncated family. Thus centered squares UI. Adding uniformly bounded means preserves square UI by the same elementary tail argument, so X² UI. This closes the induction for raw hull at k and proves the averaged hull case at same k without relying on its lower-order UI. Finite-n square-integrability was established above, so Doob differences and truncations valid from start.

The argument proves UI of squares under finite second moment, stronger than just finitely bounded scaled variances; it is not an application of higher-moment Hölder to correlated coordinate maxima. No fourth or 2k-th moment of increments required. It also gives uniform second-moment bounds for all finite n in both drift regimes. We do not extrapolate to arbitrary p>2, though variants may be possible with corresponding higher moments.

## 5. Distributional transfer and covariance convergence

With µ=0, standard Donsker gives interpolated path S_{⌊nt⌋}/√n with linear interpolation converging to Σ^{1/2}B uniformly in distribution. Hull and running-average map continuous in uniform norm, and discrete-vs-interpolated average error O(1) a.s. by source Appendix A or direct formula in parent. Thus entire vector converges jointly with common Brownian sample. With µ≠0, use parent exact stretch/slice formula and same joint averaged path transfer; it gives exactly stated joint vector. These arguments valid if Σ or Q singular by projecting to covariance range. At µ=0 d=1 ordinary Brownian range and averaged range, at µ≠0 d=1 normalized both deterministic; no singular exceptions.

For a finite vector, UI of every squared coordinate implies UI of its squared Euclidean norm (finite sum); cross products controlled by half sum of operand squares and thus UI. Weak convergence then gives convergence of every first moment, second moment and mixed product (truncate continuous functions, then control tails). Finite moments of Brownian target follow also directly from Gaussian maximal norm; hence covariance matrix converges. If desired this is convergence in order-2 Wasserstein metric for the full vector, by standard weak plus second-moment equivalence. This is joint full second-moment law under exact assumption (M), not a claim of convergence of sample paths on same probability space.

For formula (A), the parent Kubota slice identity and prior Theorem3.11 give expectation of space–time k-volume on each projected transverse L as c_k sqrt det(Q|L) times ||µ|| (c_k as in (A), for k=1 direct). The projected covariance ellipsoid has (k−1)-volume κ_(k−1) sqrt det(Q|L). Kubota average yields (A). This is a closed-form normalization consequence of prior means; source Theorem3.13 gave expectation convergence with stronger conditions; current result covers all finite-second iid including GP failure and provides joint covariance convergence. For zero drift, classical Brownian intrinsic volume expected formulas likewise prior, no new constants claimed. For center-of-mass expectations no general closed form needed for our exact distribution/moment convergence theorem.

Both independent cold mathematical and source audits passed on the frozen mathematical text; see Audit-A.md and Audit-B.md. No external publication; no first Brownian expected-volume or univariate perimeter theorem claim; precise novelty is minimal second-moment threshold for all scaled square UI and coupled hull moment laws.
