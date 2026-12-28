# Mariani–Trevisan Question 3: both concave-cost rate conjectures fail, corrected sharp phases and Gaussian Hölder-dual limit

Two independent mathematical audits passed. **Prior attribution:** the noncritical Gaussian limit is a direct consequence of Deo's 2023 Besov Donsker theorem; the distinct critical-rate result is the √T log T bound. See Question3-Deo-Prior.md before interpreting novelty. Source Mauro Mariani and Dario Trevisan, *Wasserstein Asymptotics for Brownian Motion on the Flat Torus and Brownian Interlacements*, SPA 183 (2025), 104595, DOI10.1016/j.spa.2025.104595, latest arXiv2307.10325v2 https://arxiv.org/html/2307.10325v2 §1.3 (3), source Eqs(1.9),(1.10) lines126–137 explicitly conjecture, with non-normalized cost, order T^{1−p/2} if d≤2 and 0<p<1 or d=3 and 1/2<p<1, respectively sqrt(T log T) if d=3,p=1/2. Neither predicted order is correct. This is a distinct source question from the aforementioned sharp-interlacement-constant Question 1. The proof below uses no interlacement limit and instead exploits the snowflake metric dual for concave costs. Source convex p≥1 Eq(1.8) is already prior and left unchanged.

## 1. Statement and normalization

Let B be stationary Brownian motion on the unit d-torus (generator L=(1/2)Δ, source §3.1 Eq3.2). Put μ_T=∫_0^T δ_{B_s}ds and η_T=μ_T−Tdx. Write C_p(T)=W^p_{𝕋^d}(μ_T)=inf_{π∈Π(μ_T,Tdx)}∫d(x,y)^p dπ, exactly source non-normalized total mass cost, not the pth power of a normalized metric at mass one with no mass factor. For every 0<p<1:
* if d=1 or 2 (all such p), or d=3 and p>1/2, there exists κ_{d,p}∈(0,∞) such that E C_p(T)~κ_{d,p} sqrt T as T→∞. Moreover C_p(T)/sqrt T converges in distribution to a nonnegative Gaussian-field norm described below, and its first moment converges. Thus source Eq(1.9)'s exponent 1−p/2 is strictly too large.
* if d=3,p=1/2, there are constants 0<c<C<∞ with c sqrt T log T ≤ E C_{1/2}(T)≤ C sqrt T log T for large T. This is larger by factor sqrt(log T) than source Eq(1.10). No exact critical leading constant or law is asserted.
Together with the concave sharp-constant source Question 1 companion for d=3,p<1/2 and d≥4 0<p<1, these cover the entire fixed-p concave-power dimension phase. At d=4 all p<1 are already within Question 1. Neither source Question 2 nor Question 4 is asserted here.

The limiting constant and law in the first regime: G=(-L)^−1 on mean-zero real functions. Let Z be centered Gaussian generalized random field with Z(1)=0 and covariance E[Z(f)Z(g)]=2⟨f−∫f,G(g−∫g)⟩. Equivalently, a mean-zero Gaussian free field with amplification sqrt(2) in the generator convention. It extends as a random continuous linear functional on p-Hölder functions modulo constants in precisely the summable regimes used here. Define
 K_{d,p}=sup{Z(f): f real, |f(x)−f(y)|≤d(x,y)^p}, κ_{d,p}=EK_{d,p}.
Then C_p(T)/sqrt T ⇒ K_{d,p}, and E limit as above. This is an exact probabilistic characterization, not closed numerical constant. The covariance normalization is checked by the Poisson martingale argument below.

## 2. Deterministic dyadic Hölder estimates

For 0<p<1, d(x,y)^p is a metric (subadditivity). Kantorovich–Rubinstein duality on this compact metric gives
 C_p(T)=||η_T||_{p,*}:=sup_{[f]_p≤1} η_T(f),
 [f]_p=sup_{x≠y}|f(x)−f(y)|/d(x,y)^p.                    (2.1)
For any finite signed measure η of total zero, this is a norm; f can have fixed zero mean or fixed value at one point. Use half-open standard dyadic cubes Q_{j,k} of side r_j=2^{-j} in the unit coordinate torus, j≥0. For f continuous write f_j the piecewise constant cell averages on the level-j cubes. For each j≥1, f_j−f_{j−1} constant on each child cube, sup norm ≤C_d r_j^p [f]_p, as the parent diameter ≤2sqrt(d) r_j (use flat distance ≤ Euclidean). Uniform convergence f_j→f for Hölder f and definite total variation of η give pathwise
 ||η||_{p,*} ≤ C_{d,p}∑_{j≥1} r_j^p∑_k |η(Q_{j,k})|.     (2.2)
Let Π_Jη be signed measure with constant density η(Q_{J,k})/|Q_{J,k}| on each level J cube, so Π_Jη(f)=η(f_J), and total zero. Telescoping from J shows
 ||η−Π_Jη||_{p,*} ≤ C_{d,p}∑_{j>J} r_j^p∑_k |η(Q_{j,k})|. (2.3)
These inequalities are equivalent to elementary hierarchical balancing for a snowflake metric, and are not claimed as new. They avoid a false convex-cost comparison to an L² transport displacement.

For the lower critical bound we use a complementary deterministic inequality for smooth local tests. Fix a nonzero smooth real ψ compactly supported in (0,1)^d with ∫ψ=0, and at scale j place ψ_{j,k}(x)=ψ((x−a_{j,k})/r_j) on each cell (zero elsewhere). For arbitrary signs ε_{j,k}∈[−1,1], F_j=∑_k ε_{j,k}ψ_{j,k} is smooth on the torus, with uniform sup bound C and Lipschitz constant C/r_j, since supports are disjoint, vanish near their boundaries and derivative sup bounded. For arbitrary finite scale set I the sum f=∑_{j∈I} r_j^p F_j satisfies uniform [f]_p≤C_{d,p,ψ}. Indeed for δ=d(x,y), use |F_j(x)−F_j(y)|≤C min(1,δ/r_j), split at r_j=δ, sum the two geometric series (0<p<1). No factor number of scales. Choosing each ε_{j,k}=sign η(ψ_{j,k}) in dual test (measurable, arbitrary zero signs), get
 ||η||_{p,*}≥c_{d,p,ψ}∑_{j∈I} r_j^p∑_k |η(ψ_{j,k})|.     (2.4)
The signs can be chosen after seeing η because (2.1) is a supremum for each realization. No probabilistic independence across cubes or scales is required.

## 3. Brownian cell fluctuation upper bound and sharp expectation orders

For bounded real f mean zero, stationarity and self-adjoint heat semigroup give
 Var[∫_0^T f(B_s)ds]=2∫_0^T (T−t)⟨f,P_t f⟩dt ≤ 2T⟨f,Gf⟩.
The covariance kernel integrand nonnegative spectrally, and G positive on mean-zero space. G convolution on the flat torus has zero constant mode and kernel K_d(z) with absolute bound C for d=1; C(1+|log dist(z,0)|) for d=2; C(1+dist(z,0)^{2−d}) for d≥3. To see this directly use K_d=∫_0^∞(p_t(z)−1)dt, with Gaussian periodized heat kernel for t≤1 and exponential Fourier bound for t≥1; integrating t^{-d/2} exp(−dist²/(2t)) yields the stated singularities. Gradient bound |∇K_d(z)|≤C(1+dist^{1−d}) for d≥2 follows by differentiating the same periodized heat kernel with bound C t^{-(d+1)/2} exp(−dist²/(Ct)) and integrating. No singularity issues in convolution with bounded test in d≥2 since locally integrable. This is the classical torus Green estimate.

For f_Q=1_Q−|Q|, zero constant mode implies ⟨f_Q,G f_Q⟩=∫_{Q×Q} K_d(x−y)dxdy. Local cube size r (coarsest levels harmless) yields upper C r² in d=1, C r^4(1+log(1/r)) in d=2, and C r^{d+2} for d≥3, by integrating the above singularity over a ball of radius Cr and multiplying r^d. Therefore uniformly for all T≥1 and dyadic cubes,
 E|η_T(Q)| ≤ C sqrt T times r, r² sqrt(1+log(1/r)), r^{(d+2)/2} respectively.      (3.1)
Also E|η_T(Q)|≤2T r^d directly because both nonnegative masses have expectation T r^d. At a fixed scale ∑_k over r^{-d} cells, expectation of the absolute cell sum is bounded by min(2T, C sqrt T a_d(r)) where
 a_1(r)=1, a_2(r)=sqrt(1+log(1/r)), a_d(r)=r^{-(d−2)/2} if d≥3.
Then (2.2) gives E C_p(T)≤C sqrt T whenever ∑_j r_j^p a_d(r_j)<∞, namely all p>0 for d=1,2, and p>1/2 for d=3 (more generally p>(d−2)/2). For d3,p=.5 sum the first floor(log_2 T)+1 scales with first bound from (3.1), each O(sqrt T). Remaining scales r≤1/T use 2T∑r^.5≤C sqrt T. This proves upper C sqrt T log T. The absolute expected question already refutes Eq(1.9); below establish exact limit and critical lower.

## 4. Critical multiscale lower: uniform fourth moment and no hidden logarithm

Take d=3 and p=1/2. For each scaled bump ψ_{j,k}=f at side r, centered exactly, let A=η_T(f)=∫_0^T f(B_s)ds, g=G f. Uniformly for j≥1,
 ∫ f² = c_ψ r³, ⟨f,−Lf⟩=c'_ψ r, λ_* >0 torus spectral gap.
By spectral Cauchy–Schwarz ⟨f,G f⟩≥(∫f²)²/⟨f,−Lf⟩≥c r^5. The exact variance integral can be evaluated eigenvalue-wise: for eigenvalue λ≥λ_*,
 ∫_0^T (T−t)e^-λt dt = T/λ−(1−e^-λT)/λ² ≥ T/(2λ) for T≥2/λ_*.
Hence E A²≥c T r^5 uniformly all scales at those times. Upper E A²≤CTr^5 from Green convolution, as for cells. The same Green estimates give
 ||g||_∞≤Cr², ||∇g||_∞≤Cr, ∫|∇g|²=2⟨f,Gf⟩≤Cr^5.       (4.1)
For uniform convolution sup bounds, if x inside or within Cr of support integrate singular |x−y|^-1 or ^-2 over radius Cr; if farther, bound by r³(dist(x,supp f)^-1+1) or corresponding squared inverse, again O(r²) or O(r). Thus constants independent of r,k. Smoothness of f yields smooth g, so Itô's formula applies without regularization.

Let w=|∇g|². From (4.1), ||w||∞≤Cr² and ∫w≤Cr^5. Mean-zero Green convolution Gw (i.e. G of w−∫w) obeys ||Gw||∞≤Cr^4: for |x−y|≤r use sup w and integrate kernel singularity, obtaining Cr²·r²; for outside r use total mass times sup |K_3|≤Cr^-1, yielding Cr^4. Thus ⟨w−∫w,G(w−∫w)⟩=∫w Gw≤Cr^9.

By Itô, A=g(B_0)−g(B_T)+M_T with M_T=∫_0^T ∇g(B_s)·dW_s, quadratic variation ∫_0^T w(B_s)ds. Brownian martingale Burkholder–Davis–Gundy and stationary covariance formula just used give
 E A^4≤C(||g||∞^4+E⟨M⟩_T²)
 ≤C(r^8+T²r^10+Tr^9).                                 (4.2)
Indeed E⟨M⟩²=(T∫w)^2+Var∫_0^T w(B_s)ds, variance ≤2T⟨w−∫w,G(w−∫w)⟩. Whenever Tr≥1, both r^8 and Tr^9 ≤T²r^10. Hölder interpolation ||A||₂≤||A||₁^{1/3}||A||₄^{2/3} (or Paley–Zygmund on A²) now gives
 E|A|≥(E A²)^{3/2}/(E A^4)^{1/2}≥c sqrt T r^{5/2}, uniformly for Tr≥1.    (4.3)
This is a genuine small-ball-scale lower, not just a fixed-mode CLT used at moving r. There is no independence requirement.

Apply (2.4) with I all j≥1 satisfying r_j≥1/T, cardinal floor(log_2 T) (one endpoint inconsequential). For p=.5, expected contribution at each scale ≥ c r^.5 r^-3 sqrt T r^2.5=c sqrt T. Therefore E C_{1/2}(T)≥c sqrt T log T, completing the two-sided order. The source conjectured smaller order sqrt(T logT), not a mere unspecified log power.

## 5. Exact Gaussian Hölder-dual limit in the summable regimes

Take d≤2,0<p<1 or d=3,1/2<p<1. Put X_T=η_T/sqrt T. For any fixed finite family of bounded deterministic tests, its evaluations converge jointly to Gaussian Z with covariance above. Here is a self-contained Brownian proof sufficient for cell indicators. For smooth mean-zero f, g=Gf, Itô yields X_T(f)=M_T/sqrt T+O(||g||∞/sqrt T). Stationary torus Brownian is ergodic (heat spectral gap). Martingale quadratic covariation divided by T converges a.s. to ∫∇g_i·∇g_j=2⟨f_i,Gf_j⟩, by the ergodic theorem. Continuous martingale CLT gives joint normal convergence by linear combinations. General bounded L² tests follow from smooth L² approximation, using uniform T variance control E|X_T(f−f_n)|²≤2||G||_{2→2}||f−f_n||₂² and covariance continuity. Subtract constants, which X_T vanishes on exactly. This includes all dyadic cell indicators and boundaries of zero deterministic volume. Construct the Gaussian process consistently on all such tests (e.g. use an isonormal process on mean-zero L² composed with sqrt(2G)); Z(1)=0. Then the dyadic field Π_JZ is the signed measure constant density on each cell with mass Z(1_Q), consistent across levels by linearity. On every cell, E|Z(1_Q)|≤C r^d a_d(r) by the same Green covariance bound. For H>J, applying finite telescoping to the projections or directly sup over tests gives
 E||Π_H Z−Π_J Z||_{p,*} ≤ C∑_{j>J} r_j^p a_d(r_j)→0.      (5.1)
Indeed Π_H Z(f)−Π_JZ(f)=∑_{J<j≤H} Z(f_j−f_{j−1}), and those are piecewise constant tests. The series of expected norms of successive differences is finite; hence the random signed measures Π_JZ converge both a.s. and L¹ in the norm completion of the space of finite signed measures of total zero. This completion embeds isometrically into the Banach dual of p-Hölder functions modulo constants (each norm-Cauchy sequence converges uniformly on the Hölder unit ball). It is separable on this random limit support since each dyadic projection finite-dimensional. Call the limiting functional Z there. On smooth or p-Hölder f, evaluations agree with the isonormal field Z(f): piecewise averages f_J converge uniformly hence in L², so Z(f_J)→Z(f) in Gaussian L² and also a.s. along the dual norm limit. We need not assert a signed Radon-measure density or a pointwise random function for Z.

For actual X_T, (2.3),(3.1) give the uniform approximation
 sup_{T≥1} E||X_T−Π_J X_T||_{p,*} ≤ C∑_{j>J} r_j^p a_d(r_j)→0.      (5.2)
At each fixed J, finite-dimensional CLT for the cells gives Π_J X_T⇒Π_J Z in its finite-dimensional normed vector space. Moreover E||Π_J X_T||_{p,*}→E||Π_J Z||_{p,*}: the norm bounded by a fixed constant times the finite sum absolute cell masses and their second moments uniformly bounded by covariance estimate, so uniform integrability. Combining fixed J convergence and (5.1),(5.2) via bounded Lipschitz tests and first-moment approximation gives ||X_T||_{p,*}⇒||Z||_{p,*} and E||X_T||_{p,*}→E||Z||_{p,*}. This establishes the normalization in §1. The limit is finite by (5.1), positive in expectation because for any smooth nonconstant f with [f]_p≤1 there is nondegenerate normal Z(f) and ||Z||≥|Z(f)|. Thus κ_{d,p}>0. We claim no critical limit or all-moment convergence here.

## 6. Scope and priority

Source exact Eq(1.9) and (1.10) are printed conjectures in latest arXiv2307.10325v2, not merely numerical approximations. Its source Eq(1.8) uses p≥1, citing Huesmann–Mattesini–Trevisan arXiv2205.01025, who expressly handle p≥1 and are not contradicted. Classical ingredients KR duality on snowflake metric, dyadic discrepancy upper estimates, Hölder multiscale test construction, Green estimates, stationary Poisson martingale CLT and BDG are individually known; no first general wavelet/KR principle claimed. The new source-level content is the corrected sharp concave phase, especially the additional log exponent at d3,p=.5 and exact Gaussian Hölder-dual constant/distribution away from boundary, if priority verified.

Conventional current searches exact authors, concave occupation, half-power critical and Hölder dual returned the original source, p≥1 fractional BM and unrelated results, no exact Q3 resolution observed. Domain-targeted WRS/Diderot/AIProofWatch/Hexagon/LTS searches yielded no exact match. Prior lane directly checked WRS and Diderot exact source title/ID and broad aliases for Q1; same family and direct prior Hexagon2611.01214v1 concerns p≥1 interlacement cube matching in d≥5, no low-dimensional torus concave rate. Request separate current exact low-dimensional alias screen before release. Existing repo gate previously exact source ID/title no internal match before this program; recheck live because other agents may publish Q1 first. No external priority or human acceptance certified. No public edits. 
