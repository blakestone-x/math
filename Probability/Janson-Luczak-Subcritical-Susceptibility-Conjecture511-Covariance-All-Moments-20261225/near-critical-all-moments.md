# Janson–Łuczak: all moments up to the subcritical critical window

**Status.** Two independent internal mathematical/source audits passed; specialist priority provisional. This is a companion extending the existing public fixed-density proof, not a new resolution of their Conjecture 5.11. Their original CLT and exact covariance asymptotics are prior. No publication or first-priority claim.

## 1. Source and result

Svante Janson and Malwina J. Łuczak, *Susceptibility in subcritical random graphs*, J. Math. Phys. 49 (2008) 125207, DOI 10.1063/1.3013579, https://arxiv.org/abs/0806.0252, author journal PDF https://www2.math.uu.se/~svantejs/papers/sj218-JMP.pdf. Their exponentially timed ER graph has independent edge clocks of rate one, and S_k(t)=sum of kth powers of component sizes, k≥2. Write e(t)=1−nt>0. Their Theorem 3.4 and §7 give polynomials p_k(x) with degree 2k−3, p_k(1)=1, and p_k(1/e)=E T^{k−1} for Borel total progeny T with Poisson(nt) offspring. Their (3.2) is the component-merger drift; Lemma 5.3 and §5 derive weighted martingale CLTs, Thm 6.1 exact covariance polynomial nP_{k,l}(1/e) plus error O(nt/e^{2k+2l}), where P_{k,l}=p_{k+l}−p_{k+1}p_{l+1}/x. Original Conj 5.11 asks equality of the CLT and actual covariance polynomials. Their §5 expressly only suggests a fixed-density fourth moment bound, not the uniform near-critical result below. The source display of Thm 5.10 contains known notation typos; use intended n scaling and corrected polynomial from §6.

**Material internal prior:** current live math repository exact source search 0806.0252 retrieved Probability/Janson-Luczak-Subcritical-Susceptibility-Conjecture511-Covariance-All-Moments-20261225, which already proves full Conj 5.11 and fixed-density all-order mixed moments by edge-reveal martingales; its AUDIT-1 explicitly says no near-critical all-moment claim. We credit that existing proof and do not duplicate its named result. Current source search also finds Fang–Zhou–Deng FK Ising work, distinct. Current conventional focused search on barely subcritical all moments of S_k finds only the 2008 source and other models, not an exact uniform result. Specialist comprehensive direct registry gate remains necessary for any external novelty assertion; none is made here.

**Theorem.** Fix real p≥1 and integer k≥2. Uniformly over n≥2 and t∈[0,1/n) such that n e(t)^3≥1 and n²t≥1,

||S_k(t)−n p_k(e(t)^−1)||_p ≤ C_{k,p} √(n² t) e(t)^{−2k+3/2}.       (1)

If one omits n²t≥1, replace √(n²t) by 1+√(n²t). For every sequence with n²t→∞ and n e³→∞, the centered vectors at their own diagonal scales √(n²t)e^{−2k+3/2} are uniformly bounded in EVERY fixed moment, and hence all mixed moments converge along every distributionally convergent subsequence to the corresponding Gaussian mixed moments. In particular the source CLT holds in moment sense uniformly through all its subcritical regimes, including e→0 arbitrarily slowly above n^−1/3. No statement inside the critical window or about varying k,p. The deterministic mean differs from actual E S_k by O(nt e^{−2k}) (indeed source mean bound and below), which is o(√(n²t)e^{−2k+3/2}) under the stated asymptotic conditions.

Near-critical e→0, normalization √n e^{−2k+3/2} is equivalent. Exact limiting cross-covariance then is the leading coefficient of P_{k,l}, namely (2(k+l)−5)!! − (2k−3)!!(2l−3)!!, since source p_j has leading coefficient (2j−5)!! (with (−1)!!=1). For nt→a∈(0,1), normalized diagonal scale above gives limit e^{2k+2l−3}P_{k,l}(1/e)/a. For nt→0, the limit covariance is (2^k−2)(2^l−2)/2, consistent with leading independent edge count. The sparse endpoint Gaussian assertion also has elementary proof below.

## 2. Raw multi-component moments

Let e=1−nt, n e³≥1. For every integer r≥2 and integer m≥1,
||S_r(t)||_m ≤ C_{r,m} n e^{−(2r−3)}.       (2)

Indeed let S_{r1,...,ra} sum ordered distinct components with products of powers r_i≥2. Choose one root in each component, converting the product to vertex-root weights |C|^{r_i−1}. Expose complete components sequentially, with known absent boundary edges; the unexposed induced graph is independent ER of same edge probability. A fixed-root component is stochastically dominated by a Poisson(nt) GW total progeny: BFS offspring at each step are Binomial(number unseen,1−exp(−t)), dominated by independent Poisson(nt) using independent Poisson(t) counts per possible edge. Thus E S_{r1,...,ra}≤n^a ∏ C_{r_i}e^{−(2r_i−3)}. The Borel moment bound follows from source §7 or Borel tail P(T=j)≤C j^−3/2 exp(−c e² j) for nt≥1/2 (Stirling and log(1−e)+e≤−e²/2); nt≤1/2 is dominated by Poisson(1/2) total progeny. Expand S_r^m by partition of repeated component indices; a block of size b replaces exponent r by br. The term with a blocks is bounded by C n^a e^{−(2rm−3a)}, no bigger than C n^m e^{−(2rm−3m)} because (n e³)^{a−m}≤1. This proves (2).

## 3. Weighted compensated martingales

The generator drift at time t is
V_k = (1/2) Σ_{l=1}^{k−1} binom(k,l) (S_{l+1} S_{k+1−l} − S_{k+2}).      (3)

A merger of distinct component sizes a,b has rate ab and jump Δ_k=(a+b)^k−a^k−b^k. Let M_k=S_k−n−∫V_k, and weighted compensated martingale W_k(t)=∫_0^t e(u)^k dM_k(u), where e=1−nu. For every integer m≥1,

||sup_{u≤t}|W_k(u)||_{2m} ≤ C_{k,m} √n e(t)^{−k+3/2},        (4)

provided n e³≥1. For t≤1/(2n) sharpen RHS to C(√(n²t)+(n²t)^{1/(2m)}), bounded by C√(n²t) if n² t≥1.

To prove (4), Δ_k≤C ab(a+b)^{k−2}. For even j≥2,
ab (Δ_k)^j ≤ C[a^{j+1} b^{j(k−1)+1}+b^{j+1} a^{j(k−1)+1}].
Thus predictable rate of weighted jth jump powers is at most
C e(u)^{kj} S_{j+1}(u) S_{j(k−1)+1}(u).      (5)
Using Hölder and (2), its L^r norm is O(n² e(u)^{−kj+2}) for all fixed finite r≥1. Integrate j=2 via Minkowski:
||<W_k>_t||_m ≤ C n e(t)^{−2k+3}.
Expected total j=2m jump-power sum likewise ≤ C n e(t)^{−2mk+3}. The standard compensated jump-martingale moment inequality (Burkholder–Rosenthal, or BDG followed by predictable-compensator inequality for increasing optional quadratic variation) bounds E sup |W_k|^{2m} by C_m[E <W_k>_t^m+E Σ|ΔW_k|^{2m}]. The second term is at most C[n e(t)^{−2k+3}]^m because n e³≥1. This proves (4). If e≥1/2, use direct length t in (5), yielding bracket moment norm O(n²t) and jump moment sum O(n²t), proving the sharpened estimate. The same arguments apply to stopped W_k, because the indicators can only reduce positive compensators.

For completeness the stated jump inequality can be derived for these finite pure-jump compensated martingales without any extra model assumption. Expand (M_-+ΔM)^{2m}−M_-^{2m}−2m M_-^{2m−1}ΔM. Bound each term by C(|M_-|^{2m−2}|ΔM|²+|ΔM|^{2m}) via Young; expectation of compensated generator drift gives E|M_t|^{2m}≤ C E[sup|M|^{2m−2}<M>_t+Σ|ΔM|^{2m}]. Doob and Hölder–Young absorb half of E sup |M|^{2m}. All integrands bounded for each fixed finite n and t, so no localization issue.

## 4. Nonlinear S2 control with polynomially small failure

Set a_k(u)=n p_k(e(u)^−1), y_k(u)=e(u)^k(S_k(u)−a_k(u)); y_k(0)=0. The deterministic mean field ODE a_k'=(1/2) Σ binom(k,l) a_{l+1} a_{k+1−l} follows either source (3.19) or the Borel moment recursion in §7; a_2=n/e. From (3), exactly
y_2(t)=W_2(t)+∫_0^t [e(u)^−2 y_2(u)^2−e(u)^2 S_4(u)]du.      (6)

Fix 0<η<1/4, and stop at τ=inf{u: |y_2(u)|>η n e(u)}. This is a stopping time and an overshoot causes no difficulty because the drift integral uses pre-stop values (a single epoch has Lebesgue measure zero). Before τ, e^-2 y_2²≤η n e^-1 |y_2|. For p≥1, let F_p(t)=||sup_{u≤t}|y_2(u∧τ)||_p. By (2), (4), Minkowski and (6),
F_p(t) ≤ C√n e(t)^−1/2 + η n∫_0^t e(u)^−1 F_p(u)du.      (7)
Indeed the negative drift integral norm ≤C∫ n e^-3 du ≤C e(t)^−2≤C√n e(t)^−1/2. Choose an even moment order≥p for (4). For nonnegative g(t), if F≤g+∫aF with a≥0 integrable, standard inhomogeneous Gronwall yields F(t)≤g(t)+∫_0^t a(u)g(u) exp(∫_u^t a)du. Here exp(∫_u^t ηn/e)= (e(u)/e(t))^η; since η<1/2 the integral yields C√n e(t)^−1/2. Thus
F_p(t)≤C_p√n e(t)^−1/2.      (8)

On each dyadic e-interval [2^−j,2^{−j+1}] traversed by time t, an occurrence of τ there implies stopped supremum before its lower endpoint (or t for last interval) at least η n times the lower e. Apply (8) and Markov at that endpoint. The bound is C_q(n e_j³)^−q/2. Geometric summation over dyadic endpoints from e≈1 down to e(t) gives, for arbitrary L≥1,
P(τ≤t)≤C_L(n e(t)^3)^−L.       (9)
All interval endpoints used obey n e³≥1, including truncated last interval. At t≤1/(2n) no dyadic decomposition needed; sharpen (7) with g(u)=C(√(n²u)+(n²u)^{1/(2m)}+nu), then on [0,t] bounded Gronwall factor ≤2^η. For n²t≥1, F_p(t)≤C_p√(n²t). For n²t<1, bound by a constant. The early failure probability is even smaller: for n²t≥1, P(τ≤t)≤C_q (√(n²t)/n)^q≤C_q n^{−q/2}; for t even earlier use C_q n^−q. This sparse-domain stronger failure bound is used in §6.

## 5. Triangular higher-power induction

For k≥3, the two terms in (3) with factors S_2 S_k have combined coefficient k. Their expansion about a_2,a_k cancels derivative of e^k times y_k through k a_2 = k n/e. The exact resulting equation is

y_k(t)=W_k(t)+∫_0^t [k e^−2 y_2 y_k + Σ_{j<k} b_{k,j}(u)y_j + Σ_{a,b<k; a+b=k+2} c_{k,a,b}e^−2 y_a y_b − (2^{k−1}−1)e^k S_{k+2}]du.       (10)

Here j≥2, c are fixed binomial constants, and |b_{k,j}(u)|≤C_k n e(u)^{−k−1+j}. This includes k e^{k−2}a_k y_2 in b_{k,2}; all coefficients are deterministic. To see the bound for any linear term indexed a+b=k+2, its coefficient is e^{k−b}a_a≤C n e^{k−b−(2a−3)}=C n e^{−k−1+b}. The nonlinear coefficient is e^{k−a−b}=e^−2. The subtraction coefficient sums to (2^k−2)/2.

Stop (10) at the SAME τ from §4. By induction for all moment orders, F_{j,p}(t):=||sup_{u≤t}|y_j(u∧τ)||_p ≤ C√n e(t)^{−j+3/2}. Then Minkowski handles all lower linear terms using
∫_0^t n e^{−k−1+j} √n e^{−j+3/2}du≤C√n e(t)^{−k+3/2}.
Each lower nonlinear term is bounded using Hölder at order 2p:
∫_0^t e^−2 n e^{−a−b+3}du≤ C e(t)^−k ≤ C√n e(t)^{−k+3/2}.
The final S_{k+2} subtraction is likewise ≤C e(t)^−k by (2). The highest-order product before τ is ≤kη n e^−1 |y_k|. Thus
F_{k,p}(t) ≤ C√n e(t)^{−k+3/2} + kη n∫_0^t e(u)^−1 F_{k,p}(u)du.
Since η<1/4 entails kη<k−3/2 for all k≥2, explicit inhomogeneous Gronwall as in (7) yields
F_{k,p}(t) ≤ C_{k,p}√n e(t)^{−k+3/2}.       (11)

For e≥1/2 and n²t≥1, repeat induction on [0,t] with stopped norms bounded by C(1+√(n²u))≤C√(n²t). Direct integrals of lower linear terms ≤C nt√(n²t)≤C√(n²t); lower nonlinear integrals ≤C t n²t = C (nt)^2 ≤ C; raw subtraction integral ≤C nt ≤C. Bounded Gronwall factor 2^{kη}. Thus sharpen (11) to C√(n²t) uniformly early. If n²t<1 use C throughout.

## 6. Remove stopping, and convergence of normalized moments

By (2) and deterministic a_k, ||y_k(t)||_{2p} ≤ C n e(t)^{−k+3}. By Hölder and (9),
||y_k(t) 1_{τ≤t}||_p ≤ C n e(t)^{−k+3}(n e(t)^3)^−L/(2p).
Its ratio to √n e(t)^−k+3/2 is C(n e³)^{1/2−L/(2p)}. Choose L≥p. For e≥1/2 use the sparse endpoint bound P(τ≤t)≤C_q n^−q/2 with q arbitrarily large; then bad-event norm ≤C n^{1−q/(4p)}≤C. Combine with stopped bounds to obtain (1): for nt≥1/2, √(n²t) is comparable to √n; for smaller nt, sharpened bound established explicitly.

This reasoning works for arbitrarily large fixed p; therefore uniformly normalized products are uniformly integrable by Hölder. Also actual mean bias is O(nt/e^{2k}) from source (or from expectation of (6),(10) and triangular induction), divided by target √(n²t)e^{−2k+3/2} gives O(√t/e^{3/2})≤ O((ne³)^−1/2). So both centerings equivalent. Existing source joint CLT (§5) plus exact covariance polynomial established by internal fixed-density result give all mixed moment limits along any nt→a∈(0,1]; covariance constants stated above follow by polynomial evaluation and leading coefficients. At a=0 direct proof: the transformed martingale W_k−(2^k−2)M_E, where M_E is centered total arrived-edge count martingale (edge clocks stop after arrival), has quadratic variation expected O(n²t·nt) plus O(n²t·(nt)^2) from weight e^k−1. Indeed merger of two singleton components increments 2^k−2, and any edge incident to a non-singleton has rate sum controlled by n times total non-singleton weighted mass, E≤C n²nt; BFS domination by Poisson(nt) for nt≤1/2 gives E[T^r1_{T≥2}]≤C_r nt from Borel law, and sequential disjoint exploration bounds the two-component contribution. Rates of intra-component arrivals are also covered by this bound (all in non-singletons). Martingale isometry gives L² difference o(n√t). The drift of y_k in (6),(10) is also o(n√t): on the whole un-stopped process the proven moment bounds give linear contributions O(nt·(1+n√t)), nonlinear O(t(1+n²t)), diagonal subtraction O(nt), all o(n√t) as nt→0 and n²t→∞; for early u with n²u<1 use the established additive bound. The compensated total edge arrivals M_E differ from terminal binomial count minus mean by negligible L² relative n√t: conditional arrival intensity is N−E(u), N=binom(n,2), and centered terminal E(t)−EE(t)=∫ exp(−(t−u))dM_E(u). Thus difference is L² ≤ t√(N t), negligible. Binomial CLT now yields common Gaussian with covariance (2^k−2)(2^l−2)/2 for normalization n√t. As e≈1 this is exactly (1)'s target. UI proves all moments.

**Interpretation.** The nonlinear stopping estimate turns the old fixed-density moment trick into uniform all finite orders until the true critical scale n e³≈1. This is a distinct quantitative strengthening of the existing Conj5.11 solution, not a new named conjecture claim. All constants depend on fixed moments and k only. The critical window (non-Gaussian) and varying k are outside scope.
