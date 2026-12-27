# Moving-root degree fluctuations in dynamic scale-free percolation: exact spatial covariance, critical logarithmic hierarchy, and joint temporal functional limits

Independently internally audited mathematical theorem, priority provisional; see both audit receipts. Source Hazra–Kriukov–Mandjes–Otto, *Degree fluctuations in the dense regime of dynamic scale-free percolation*, arXiv:2612.41422v1 posted Dec24 2026, direct current PDF https://arxiv.org/pdf/2612.41422 (31 physical pages). Abstract and p2 explicitly restrict to the origin in a growing ball; §2 specifies common rate-μ global graph refresh versus independent rate-one edge resampling with fixed labels (latter normalization Remark2.2). Theorems3.2/3.5 pp9–10 already prove the scalar functional CLTs conditional on the root label, including Gaussian decomposition; Example4.1 pp11–12 gives Pareto constants in the strict dense regime. Those scalar limits, the finite-mean transition and variance split are direct prior, not new claims. Here we derive exact joint limits at arbitrary finitely many distinct moving deterministic roots, including covariances at macroscopic separation in the strict dense regime and logarithmic-scale separation at the dense/sparse boundary. The latter makes the surviving static Gaussian correlation hierarchical. This is complementary to the finite-box extreme-degree manuscript, not an explicit source conjecture or separate named solution. Direct search for joint moving-root/covariance results and live blakestone-x/math exact source ID found no relevant distinct earlier result; priority provisional. The general source P2/P3 theorem can also yield scalar boundary cases by plugging the radial integrals below, so no novelty is assigned to the one-root boundary CLT.

## 1. Setup and full finite-dimensional spatial theorem

Fix dimension d≥1 and λ, α, τ>0. Vertex labels W are iid Pareto P(W>w)=w^-τ for w≥1. Conditional labels, each unordered edge {x,y} is Bernoulli with probability
 p(x,y)=1−exp(−λ W_x W_y/|x−y|^α).
At time zero this holds in either source model. Model I refreshes the entire graph (labels and edges) at independent common rate-μ Poisson epochs, including epoch0 initial draw. Model II keeps all labels fixed and independently refreshes each edge's Bernoulli state at rate1, so its conditional stationary covariance at lag h is p(1−p)e^-h.

Consider k≥1 fixed distinct deterministic vertices x_1(u),...,x_k(u) in Z^d (distinct for each u, may vary arbitrarily with real u→∞). Let D_{i,u}(t) count actual edges from x_i(u) to vertices at Euclidean distance at most u, excluding itself. Denote root labels w_i(t). Set g(a)=E[1−exp(−aW)], f_w(r)=g(λw/r^α). Use exact source centering m_u(w_i(t))=Σ_{0<|y|≤u} f_{w_i(t)}(|y|); not the leading asymptotic mean. Put
 b=α min(τ,1),  ℓ=1 if τ=1, otherwise0,
 H(u)=∫_1^u r^{d−1−b}(log r)^ℓ dr,  A_u=ν_d H(u),
 C(w)=Γ(1−τ)(λw)^τ if τ<1; αλw if τ=1; (τ/(τ−1))λw if τ>1.
Here ν_d=surface area of the Euclidean unit sphere. Assume b≤d, exactly the dense regime for these parameters; H→∞. For b<d, H∼u^{d−b}(log u)^ℓ/(d−b). For b=d, H=(log u)^{ℓ+1}/(ℓ+1). Define
 X_{i,u}(t)=[D_{i,u}(t)−m_u(w_i(t))]/sqrt(A_u).

For Model II, condition on the entire finite vector of root labels being w=(w_i) (regular conditional or deterministic assignment of those labels, others iid). Denote q_τ=2−2^τ when τ<1 and 0 otherwise. Dynamic covariance coefficients are
 D_i=(1−q_τ) C(w_i);
 static diagonal coefficients L_ii=q_τ C(w_i).
The limiting static covariance L_ij for i≠j is as follows.

(A) τ≥1: L_ij=0 without any separation assumption.

(B) τ<1 and b<d: assume each scaled separation |x_i(u)−x_j(u)|/u→s_ij∈[0,∞] (∞ allowed). If s_ij≥2, L_ij=0. Otherwise choose any two points a_i,a_j∈R^d at distance s_ij. Define on the intersection E=B(a_i,1)∩B(a_j,1), away from centers,
 h_i(z)=λw_i |z−a_i|^-α, h_j(z)=λw_j |z−a_j|^-α.
Then
 L_ij = [(d−b) Γ(1−τ)/ν_d] ∫_E [h_i(z)^τ+h_j(z)^τ−(h_i(z)+h_j(z))^τ] dz.       (1)
The integral is rotationally invariant and finite even at s_ij=0; integrand positive almost everywhere on E of positive volume. At s_ij=0 it equals
 Γ(1−τ) λ^τ [w_i^τ+w_j^τ−(w_i+w_j)^τ].       (2)

(C) τ<1 and b=d: assume the clipped logarithmic separation exponent converges,
 γ_ij = lim min(1, log(1+|x_i(u)−x_j(u)|)/log u) ∈[0,1].
Then
 L_ij = (1−γ_ij) Γ(1−τ) λ^τ [w_i^τ+w_j^τ−(w_i+w_j)^τ].        (3)
In particular subpolynomial separation preserves the entire frozen covariance, any power u^γ with 0<γ<1 keeps fraction 1−γ, and separations u^{1−o(1)} or greater kill it. Formula (3) does not require convergence of directions or Euclidean separation divided by u.

Under the corresponding assumptions, conditionally on w, in D([0,T],R^k) with J1 topology,
 (X_{i,u})_i ⇒ (G_i + sqrt(D_i) O_i(t))_i,                          (4)
where G is a centered Gaussian vector with covariance L, and the O_i are iid stationary unit-variance OU processes, Cov(O_i(s),O_i(t))=e^-|s−t|, independent of G. Thus the exact conditional lag covariance is L_ij+1_{i=j} D_i e^-h. All off-diagonal temporal correlations come from the frozen environmental Gaussian. The convergence is joint with the root labels (unconditionally their law is iid Pareto for each u); conditional-on-root-label statements mean regular conditional laws, not almost-sure convergence across moving u environments. In particular when unconditional second moments diverge one should interpret the Gaussian mixture, not assert a finite unconditional covariance.

For Model I, let w^{(n)} be iid Pareto k-vectors, independent of a rate-μ Poisson process J. Conditional on these vectors let Z^{(n)} be independent centered Gaussian k-vectors with covariance L(w^{(n)})+diag(D_i(w^{(n)})). Then joint convergence of centered fluctuation and root-label processes is
 ((w_i(t),X_{i,u}(t)))_i ⇒ ((w_i^{(J(t))}, Z_i^{(J(t))}))_i.       (5)
These are single-process J1 limits in time for any fixed list of moving roots. No full field spatial tightness is asserted; in particular the OU component is spatially independent even when distinct roots are only one lattice step apart.

If separations do not converge in the prescribed sense, every subsequence has a further subsequence where the extended distances or clipped exponents converge, and (4),(5) identify its limit. Hence the formulas cover all covariance cluster points rather than silently imposing one scale.

## 2. Exact scalar tail and mean normalization

The Pareto law and integration by parts yield
 g(a)=a∫_0^∞ e^-ax P(W>x)dx
     =1−e^-a + a^τ ∫_a^∞ e^-v v^-τ dv.
For τ<1 this is asymptotic to Γ(1−τ)a^τ; for τ=1 to a log(1/a); for τ>1 to a EW=τa/(τ−1) by dominated convergence. Thus f_w(r)∼C(w) r^-b(log r)^ℓ. This also shows f_w→0 and gives a bound C'(w)r^-b(log r)^ℓ for sufficiently large r.

We use the elementary lattice radial sum: for b≤d, ℓ=0 or1, any fixed R≥2,
 Σ_{R≤|y|≤u} |y|^-b(log|y|)^ℓ ∼ ν_d H(u).
Indeed the count |Z^d∩B(0,r)|=vol(B_1)r^d+O((1+r)^{d−1}) follows from placing unit cubes. Partial summation converts the main term to ν_d H and the error to O(1+∫_R^u r^{d−2−b}(log r)^ℓ dr+u^{d−1−b}(log u)^ℓ), which is o(H). It also gives, when b=d and ℓ=0, Σ_{R≤|y|≤u}|y|^-d=ν_d log(u/R)+O(1) uniformly 1≤R≤u (bounded lower radii handled separately). For b<d, the same ball bound gives Σ_{|y|≤v,y≠0}|y|^-b≤C(1+v^{d−b}).

Therefore m_u(w)/A_u→C(w). Also Σ f_w(|y|)^2=o(A_u): outside any fixed radius, f_w≤ε and Σ f_w=O(A_u), then let ε↓0. For the conditional edge probability p_w(r,W)=1−exp(−aW),
 E p_w^2=2g(a)−g(2a).
The preceding tail asymptotics give this divided by g(a)→2−2^τ when τ<1, and →0 for τ≥1 (including τ=1 with logarithmic g). Hence its lattice sum/A_u→q_τ C(w). Consequently variance over W of p_w sums to L_ii A_u+o(A_u) and E[p_w(1−p_w)] sums to D_i A_u+o(A_u). This reproduces and extends the direct source constants to equality b=d, with normalization divided by d−b in the strict regime relative to source H in Example4.1.

## 3. Exact cross-covariance: strict dense scale

Remove all edges between the k root vertices from the degree counts, which changes each normalized process by at most k/sqrt(A_u), uniformly time. Also omit their terms from conditional centering when convenient, an error ≤k/sqrt(A_u). This is essential: after removal the root labels enter only as fixed parameters, and distinct neighbor vertices carry independent labels and independent edge indicators/clocks.

For y in both balls (excluding all roots) write a=λw_i/|y−x_i|^α and c=λw_j/|y−x_j|^α. The corresponding common-neighbor label covariance exactly equals
 V(a,c)=g(a)+g(c)−g(a+c)−g(a)g(c).                     (6)
This follows by expanding E[(1−e^-aW)(1−e^-cW)]−g(a)g(c). It is nonnegative by positive association for two increasing functions of the same scalar W (equivalently expectation of differences on independent copies). It is bounded by min(g(a),g(c)), since p_i p_j≤p_i,p_j. There is no additional shared-edge noise since distinct retained unordered pairs are conditionally independent.

If τ≥1, Cauchy–Schwarz bounds the entire covariance sum by sqrt of the product of total single-root label variance sums; each is o(A_u), hence result (A).

For τ<1,b<d, first dispose of Σ g(a)g(c) by Cauchy–Schwarz and scalar square estimates o(A_u), no separation needed. Translate x_i to zero, and if s_ij finite, along any subsequence take a further subsequence x_j−x_i divided by u converging to z_* of norm s_ij. When s_ij>2 eventually no overlap; for finite s_ij≤2 remove scaled δ-neighborhoods of each center. On the remaining points in the two balls, a,c=O(u^-α), and
 u^b [g(a)+g(c)−g(a+c)]
 → Γ(1−τ)[h_i(z)^τ+h_j(z)^τ−(h_i(z)+h_j(z))^τ],
uniformly off the δ-neighborhoods, where z=(y−x_i)/u. This uses g(t)/t^τ→Γ(1−τ) uniformly over 0<t≤Cδu^-α and continuity of h_i,h_j away from centers. The Riemann sums over the intersection converge: indicators are eventually constant away from sphere boundaries and excluded small-ball boundaries, whose δ'-neighborhood volume vanishes as δ'→0; the shifted center z_{*,u}→z_* and lattice counting via unit cubes preserves this bound. If s_ij=2 the intersection has zero volume, giving zero; if ∞, empty for all large u.

The omitted neighborhoods contribute ≤Σ_{|y−x_l|≤δu}g(λw_l/|y−x_l|^α)≤C(1+(δu)^{d−b}) for l=i or j, because the uncentered product E[p_i p_j]=g(a)+g(c)−g(a+c)≤min(g(a),g(c)). The integral omission is likewise bounded by Cδ^{d−b}. Divide by A_u∼ν_d u^{d−b}/(d−b), send δ↓0. Rotational invariance of the resulting integral removes subsequence-direction choices. When s=0, radial integration gives ∫_{B_1}|z|^-b dz=ν_d/(d−b), proving (2). All expressions are exactly nonnegative and strictly positive if overlap has positive volume, since t^τ strictly concave and a,c>0.

## 4. Critical logarithmic scale

Now τ<1 and b=ατ=d, so A_u=ν_d log u. Put D=1+|x_i−x_j|≥2. Again remove products g(a)g(c)=o(A_u). Write E[p_i p_j]=K(a,c)=g(a)+g(c)−g(a+c)≤min(g(a),g(c)).

For all common neighbors the larger of |y−x_i| and |y−x_j| is ≥(D−1)/2≥D/4, so K≤C D^-d. In particular the sum over |y−x_i|≤M D is ≤C(1+M)^d, for each fixed M≥4. This handles even the two singular near-root neighborhoods on logarithmic scale. If D≥u/M, the entire common-neighbor sum is O(M^d) by the same bound; if D≥2u+1 there are no common neighbors other than possible roots already removed.

For D<u/M, separate the annulus
 M D<r_i=|y−x_i|≤u−D.
It lies wholly in both radius-u balls. Its remaining tail part with r_i>u−D has total K≤C u^-d times the O(u^d) count, hence O(1). On the annulus r_j/r_i=1+O(1/M), uniformly. Both a,c→0 uniformly as M→∞ (because D≥2). From the scalar Pareto asymptotic, and continuity of the powers of bounded ratio r_j/r_i,
 K(a,c)=r_i^-d [κ(w_i,w_j)+e_M(y,u)], 
 κ(w_i,w_j)=Γ(1−τ)λ^τ [w_i^τ+w_j^τ−(w_i+w_j)^τ],
 sup |e_M|→0 as M→∞.
The estimate is uniform in u,D since a,c≤C M^-α and ratio is O(1/M) from1. If annulus empty, interpret sum zero. The radial lattice estimate gives, for each fixed M, total annulus mass
 ν_d [log((u−D)/(M D))]_+ + O(1)
 = ν_d [log(u/D)]_+ + O_M(1)
 when D<u/M. In the complementary ranges the same desired main logarithm is bounded by log M, so no asymptotic contribution. Normalize by ν_d log u; errors are ≤sup|e_M|+o_M(1). Send M∞. Formula (3) follows exactly.

The exponent structure is hierarchical, not the macroscopic overlap kernel collapsed onto a point. Define γ_ii=0 and clipped off-diagonal γ as above. Triangular distance inequality implies γ_ij≤max(γ_iℓ,γ_ℓj) for every triple (constant factors disappear on log scale). For t∈[0,1], relation γ_ij≤t is an equivalence relation, nested as t increases. Moreover κ(w_i,w_j) is positive semidefinite for any finite weights: using Γ(1−τ) a^τ=∫_0^∞(1−e^-av)τ v^-τ−1 dv gives
 κ(w_i,w_j)=∫_0^∞(1−e^-λw_i v)(1−e^-λw_j v)τ v^-τ−1 dv.
Hence L in (3), including diagonal, can be realized by independent Gaussian increments for each equivalence class of this hierarchy as t runs in [0,1]: each interval between distinct γ levels has a fixed partition, use independent centered Gaussian vectors with covariance κ within each block multiplied by interval length, zero cross-block, and sum over intervals. Their covariance is exactly κ(w_i,w_j)∫_0^1 1_{γ_ij≤t}dt. This also independently proves PSD and gives a concrete multiscale representation of the frozen environment. For strict b<d the integral in (1) admits the analogous Gaussian-random-measure representation using base intensity (d−b)/ν_d times dz τv^-τ−1 dv and root kernels 1_{|z−a_i|≤1}(1−exp(−λw_i v/|z−a_i|^α)); when all macroscopic root positions jointly converge, this represents their matrix directly. In general PSD is automatic as limit of finite covariance matrices.

## 5. Joint finite-dimensional-time CLT and independence in Model II

Condition on the k root labels w. After removing root-root edges, define static label fluctuation
 G_{i,u}=A_u^-1/2 Σ_{y in ball_i minus roots} [p_{i,y}−f_{w_i}(|y−x_i|)],
where p_{i,y}=1−exp(−λw_i W_y/|y−x_i|^α).
These are sums of independent centered k-vectors indexed by the union of the finitely many balls; each vector norm≤sqrt(k)/sqrt(A_u). Their covariance matrices converge L by §§2–4. Thus by Cramér–Wold and Lindeberg–Feller (including zero-variance directions by Chebyshev), G_u⇒N(0,L).

Let E_{i,u}(t)=A_u^-1/2 Σ_{y in ball_i minus roots} [a_{i,y}(t)−p_{i,y}]. Conditional on ALL labels, the individual edge processes are independent, and for different i the retained edge sets are disjoint. For fixed times t_1,...,t_l, their conditional covariance is diagonal in i and
 Cov(E_{i,u}(t_a),E_{i,u}(t_c)|all labels)
   =V_{i,u} e^-|t_a−t_c|,   V_{i,u}=A_u^-1 Σ p_{i,y}(1−p_{i,y}).
Here E V_{i,u}→D_i and Var V_{i,u}≤A_u^-2 Σ E p_{i,y}=O(A_u^-1), using independence over y and 0≤p(1−p)≤p≤1. Hence V_{i,u}→D_i in probability (at fixed w). Conditional on all labels, contributions to any linear combination of the l k coordinates are uniformly bounded by a fixed const/sqrt(A_u); the sum of conditional variances converges in probability to the desired deterministic variance. To justify conditional characteristic functions directly, each centered bounded summand ξ has
 E[e^{iξ}|labels]=1−E[ξ²|labels]/2+R, |R|≤(sup|ξ|)E[ξ²|labels]/6.
The total remainder tends to zero in probability, as does the log-product square error (largest variance≤C/A_u). The resulting conditional characteristic function tends in probability to that of independent OU coordinates at prescribed times; boundedness by1 makes convergence also L1. Since G_u is measurable with respect to labels, multiply by exp(iθ·G_u) and take expectation. The L1 convergence and G_u CLT give asymptotic independence G and the OU array. This proves all finite-dimensional-time limits exactly. It does not assert the conditional label sum is Gaussian if conditioning on every W and then retaining G_u as random; the independence is a joint annealed statement given the root vector, with the edge CF converging conditionally in probability.

## 6. Vector temporal tightness

For clarity give direct semimartingale proof independent of the source scalar tightness. At fixed root w as above, use filtration including all labels from start. Each retained edge has refresh transition rates 0→1 at p and 1→0 at 1−p. Thus
 E_{i,u}(t)=E_{i,u}(0)−∫_0^t E_{i,u}(s)ds+M_{i,u}(t),
where M starts0 and is a square-integrable martingale with predictable bracket density
 B_{i,u}(s)=A_u^-1 Σ [p_{i,y}(1−a_{i,y}(s−))+(1−p_{i,y})a_{i,y}(s−)].
In particular B≤A_u^-1 Σ(p_{i,y}+a_{i,y}). Its expected supremum over [0,T] is bounded uniformly in u: before any time, Σ a≤Σ a(0)+number of refresh births up to T, counting every refresh outcome1 (even if already1) if convenient, with mean at most T Σ p conditional labels. EΣp=m_u(w)+O(k)=O(A_u), stationarity gives EΣa(0)=EΣp. Thus E sup B≤C_T(w). Initial variance E E_{i,u}(0)^2=E V_{i,u}=O(1). By martingale isometry and Doob, E sup_{s≤T}|M_{i,u}(s)|²=O(1). Gronwall gives E sup|E_{i,u}|²=O(1).

For bounded stopping times σ_u≤T and 0≤δ≤δ0, stopped endpoint σ'=(σ_u+δ)∧T, E|M(σ')−M(σ_u)|²=E∫_{σ_u}^{σ'}B(s)ds≤C δ0; drift difference bounded in L² by δ0² E sup|E|². This establishes Aldous tightness and compact containment for E_{i,u}. Distinct edges have continuous independent Poisson times, so a.s. no simultaneous retained refresh events across the finite union of balls. Therefore the maximum jump norm of vector E_u is at most A_u^-1/2→0. Applying the same bracket and bound componentwise (k fixed) gives vector C-tightness, i.e. every subsequential J1 limit has continuous paths (standard Aldous criterion with vanishing maximum jumps). G_u is a static tight vector. Joint tightness in Euclidean×D follows; adding a constant vector is jointly continuous in J1. Finite-dimensional identification from §5 gives (4). Actual degrees differ uniformly by o(1) from the retained-edge centered process; source centering is exact m_u including roots, also bounded error. Therefore theorem holds in actual model.

For random root vectors W^{(u)}, the law is the same product Pareto for every u and the conditional result holds at each fixed finite w. Joint convergence with root labels follows by applying bounded continuous tests f(w,path) at each w and dominated convergence. No tail moments of root labels are needed for weak convergence.

## 7. Model I and temporal joint renewal

For one static epoch, same root deletion makes the centered degree vector a sum over independent neighbor labels and independent retained Bernoulli edges. Either apply §5 at time0 or direct Lindeberg (each neighbor contributes bounded k-vector, covariance diagonal total C(w_i) and cross L_ij). Conditional on root labels w this gives centered Gaussian vector covariance L+diag D. Integrating over root labels proves joint convergence of the root vector and centered fluctuation mark at one epoch. Different epochs are genuinely iid and independent of the common Poisson J. Thus every deterministic finite number of marks converges jointly to iid copies. Given J on [0,T], there are N+1 marks with N finite a.s.; truncate N above an arbitrary fixed bound (Poisson tail), and for any fixed number of epochs the map assigning marks to the piecewise-constant path at the same distinct jump times is continuous in J1 as marks converge (even uniform path convergence for fixed jump times). Coupling J identically or conditioning on it and using bounded tests yields (5) jointly with the root-label process. This uses the actual global refresh times, not independent clocks for different observed vertices.

## 8. Interpretation, exact scope and priority

The finite-mean τ=1 transition of the source also annihilates ALL cross-root correlations on the principal scale, however close distinct roots are. Below τ=1 the static part is shared spatially, the time-varying part remains independent. In strict dense regime macroscopic overlap controls correlations; at the critical diverging logarithmic degree regime it is the exponent of separation, not Euclidean scaled overlap, that controls them. In particular at ατ=d and τ<1, two fixed distinct roots with equal deterministic label w have conditional covariance q_τ C(w) at all time lags, whereas roots at distance u^γ have exactly fraction 1−γ. At equal times total covariance for each root is C(w); this gives a precise normalized correlation q_τ(1−γ) for equal labels. The hierarchical representation and covariance kernels are the new content of this companion. All proofs finite k; no full spatial distribution-function topology or quenched almost-sure moving-field convergence. No extreme-degree claim here, which is a separate finite-box theorem. No external communications/public edits; independent audits requested.