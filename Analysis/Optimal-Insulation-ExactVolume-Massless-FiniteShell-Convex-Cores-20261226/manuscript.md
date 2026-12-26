# Exact-volume finite insulation: uniform arbitrary-shell lower bound and thin-limit optimum on convex cores

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [geometry-audit.md](geometry-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 eed6f88585a8698290e66ee209f155e5344e0d64c4f8197c8e1dde31e7c8253c. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). Author-corrected editorial source normalization, original audited proof 15310 bytes SHA37157191; mathematical proof unchanged. Both independent receipts require these source corrections.

Candidate companion 26 December 2026 to the Huang–Li–Li/BBN planar disk counterexample, its explicit algebraic ellipse addendum, and Della Pietra–Oliva critical Robin program. Same research program, not a separate named-solve count. The extension is mathematical for the **massless-layer model**, not a real device or a full heat-capacity two-phase eigenvalue.

Model normalization and primary-source scope. We define and prove the **explicit unhalved variational massless-layer model** below. It is motivated by the finite Robin thin-layer model of Della Pietra–Oliva, *Some remarks on optimal insulation with Robin boundary conditions*, Calc. Var. 64:151 (2025), DOI10.1007/s00526-025-03009-2 [PDF](https://d-nb.info/1374268240/34), but is not the literal printed finite quotient of that article. On printed p4 Eq(4) its core gradient coefficient is 1, shell gradient coefficient ε/2 and outer boundary coefficient β/2, with denominator ∫core v². Its listed PDE Eq(5) on p5 instead has unhalved conductivity ε in the interface flux, a harmonic shell, and outer condition ∂νv+βv=0. For the unhalved variational numerator used here, the natural outer Robin condition is ε∂νv+βv=0, and interface flux is ∂ν(inner)=ε∂ν(outer), with core-only denominator and harmonic shell. The literal Eq(4), listed Eq(5), and unhalved thin quotient Eq(6) are therefore not all consistent under one common normalization. We do not silently identify them or claim a theorem for their literal finite Eq(4)/(5), nor an accepted erratum. Their earlier forced-energy form (after multiplying all quadratic coefficients by 2) and displayed thin model Eq(6) and (7) motivate precisely our normalization; fixed-profile thin reduction is prior. Literal printed Eq(4) can itself be covered by a parameter change, not by identification: set contrast a=ε/2, Robin parameter β'=β/2, and normalized mass m'=2m so the same physical shell volume εm=a m'. Our theorem then yields exact lower bound and optimized limit λ_(2m,β/2); for an original h of mass m its thin coefficient is β/[2(1+βh)]. This differs from literal printed Eq(6). In the classical Dirichlet case, Huang–Li–Li arXiv2011.00291 p3 preceding Eq(1.8) actually describes a time-dependent shell heat equation, not a harmonic shell. We cite HLL only for its exact reduced classical thin model Eq(1.8), not for our finite massless model. The full heat-capacity normal-shell model is addressed in a separate companion; no theorem about arbitrary finite full-capacity shells is implied. Bartels–Buttazzo–Keller arXiv2410.16050 §2 Eq(4)–(5) indeed describes a harmonic massless Dirichlet shell in the forced-energy model and Eq(6) the thin eigenvalue. Distinct contribution here: uniform lower bound for the model explicitly defined below and arbitrary smooth enclosing shells at exact finite physical volume, and convergence of optimized infima without uniform thickness/derivative restrictions.

## 1. Exact model and theorem

Let K⊂R^d, d≥2, be a bounded open convex core with C∞ boundary. Fix normalized insulation mass m>0 and contrast ε>0. Let A be any bounded open set with C∞ boundary containing closure(K) in its interior, and satisfying |A\K̄|=εm exactly. It may have nonconvex outer boundary and cavities or protrusions; no normal graph, radial thickness bound, diameter bound, or uniform regularity across A is imposed. One may restrict A connected without changing our infimum limit because upper recovery shells are connected.

For β∈(0,∞) define the finite massless-layer variational decay value

L_(ε,β)(K,A)=inf_{U∈H¹(A), ∫_K U²=1} [∫_K |∇U|²+ε∫_(A\K̄)|∇U|²+β∫_∂A U²].

For β=∞ define it with U∈H_0¹(A) and omit outer boundary term. Thus no shell L² mass in denominator; this is precisely the unhalved model defined here, with the source normalization distinctions above. The corresponding optimized finite value `L̂_(ε,β)(K,m)` is inf over all such A.

Let the optimized thin-limit value be

λ_(m,β)(K)=inf_{u∈H¹(K), ∫u²=1, h≥0, ∫_∂K h=m}
[∫_K|∇u|²+∫_∂K u²/(β^-1+h)].

At β=∞ interpret β^-1=0, u²/h infinite where h=0,u≠0 and zero where both vanish; reducing over h then gives the usual boundary term (∫|u|)²/m.

**Theorem.** For every fixed ε>0, every admissible smooth shell A, every β∈(0,∞], the exact lower bound holds:
L_(ε,β)(K,A)≥λ_(m,β)(K).   (1)
Moreover for every such β and fixed m,
lim_(ε↓0) L̂_(ε,β)(K,m)=λ_(m,β)(K).   (2)
The limsup is achieved by positive smooth normal-graph shell competitors with exact volume εm. No uniform bounds on arbitrary minimizing sequences' thicknesses are needed because (1) is uniform on the entire shell class. We do not claim existence of a minimizing outer domain for each ε, strong convergence of optimal geometries, or a full Γ-limit on the space of arbitrary outer domains; only an exact inequality and optimal value limit.

A consequence of (1)–(2) is: if two fixed smooth convex cores K1,K2 with equal volume satisfy strict thin inequality λ_(m,β)(K1)<λ_(m,β)(K2), then for all sufficiently small positive ε, one smooth normal-graph coating of K1 of exact volume εm has finite-layer value strictly below that of **every** smooth enclosing coating of K2 of the same exact volume and coefficient. Applying the explicitly audited planar HLL ellipse separation at m=1001m0/1000 to β=∞ yields a genuine finite-thickness domain comparison in the massless model for the equal-area ellipse axis ratio √(23/21) and disk; it beats every smooth disk shell, not just uniform annuli. Likewise finite β supercritical comparisons follow from the corresponding Robin thin strict pairs. No prediction for a particular material or thickness scale unless independently quantified; no experiment or hardware validation.

## 2. Global normal coordinates and measurable first exits

Let ν(y) be exterior unit normal at y∈∂K. For a C∞ convex core K, exterior normal coordinates Ψ(y,s)=y+sν(y), s>0, are a global smooth diffeomorphism from ∂K×(0,∞) onto R^d\K̄. Indeed every exterior x has a unique nearest point in the closed convex set K̄, lying on its smooth boundary; x−y is a positive normal at y. Conversely the support-plane property gives that y uniquely minimizes distance from y+sν(y) to K̄. The tangential derivative factors are I+s S_y with S_y the nonnegative shape operator (sphere convention), and each factor invertible. The volume Jacobian
J(y,s)=∏_(i=1)^(d−1)(1+s κ_i(y))≥1.
This holds with zero curvatures as well; no strict convexity needed. The nearest-point map Π=projection onto K̄ is globally 1-Lipschitz: variational inequalities for two projected points y,z imply |y−z|²≤(x−x')·(y−z), so Lipschitz. On exterior its derivative and smoothness follow from Ψ.

For arbitrary admissible outer A define
τ(y)=inf{s>0: Ψ(y,s)∉ A}.
Since closure(K)⊂A and A bounded, τ is finite and uniformly positive on compact ∂K for that A. The set {τ>r} is open for any r>0 because the compact initial segment [0,r] lies inside A exactly when its minimum distance to A^c is positive; hence τ measurable. The first endpoint e(y)=Ψ(y,τ(y)) lies on ∂A. Subsequent exits/re-entries are irrelevant. The initial segment 0<s<τ(y) lies entirely in shell, and nonoverlap normal coordinates plus J≥1 give

εm=|A\K̄|≥∫_∂K ∫₀^τ J(y,s) ds dS(y)≥∫_∂K τ(y)dS(y).  (3)

The outer surface energy can be projected onto first endpoints even for non-star-shaped A. The smooth map Π:∂A→∂K has tangential Jacobian ≤1 because it is 1-Lipschitz. Its critical values have surface measure zero by Sard's theorem (smooth manifolds of equal dimension). For a regular value y, all its boundary preimages are transverse normal ray contacts because Π's derivative is full rank on their tangent spaces precisely when the ray direction is not tangent to ∂A. In a local patch around a regular first exit, τ is smooth by implicit function theorem and first-exit status persists: the compact portion of the preceding normal segment separated from the endpoint is a positive distance inside A, and transversality gives the unique local crossing. Such local graph patches cover all first exits for almost every y. By the area formula for Π, for any nonnegative integrable boundary function g,
∫_∂A g dS ≥ ∫_∂A g J_Π dS
=∫_∂K Σ_(x∈Π^-1(y)∩∂A) g(x) dS(y)
≥∫_∂K g(e(y)) dS(y).  (4)
One can choose g's surface-a.e. representative arbitrarily on null sets, because Lipschitz Π maps surface-null sets to surface-null sets. Regular-value preimages are finite by compactness, though the formula also works with multiplicities in general.

For U∈H¹(A), restriction to these initial normal rays is a.e. absolutely continuous with square-integrable normal derivative and endpoint values agreeing with inner and outer Sobolev traces. To justify with arbitrary A, use a finite local collar of ∂K and countably many normal-coordinate product boxes in the initial-segment open tube plus the local transverse graph patches above. On each, smooth changes of variables are bi-Lipschitz and standard Fubini slicing of H¹, endpoint-trace theorem for Lipschitz graphs apply. Exhaustion and patching give the a.e. assertion, with endpoint trace values compatible across patches. Alternatively smooth approximation in H¹(A) and trace norm, plus area formula (4), pass the one-dimensional inequalities proved first for smooth U. The latter method avoids any use of trace at nontransversal first exits: prove for smooth U by ordinary restriction; convergence of core trace and projected outer trace in L² follows trace theorem and (4), and layer energy converges. For Dirichlet, approximate by C_c∞(A) (outer trace identically zero); for Robin smooth functions on closure dense in H¹(A) since A smooth. Thus (1) can be proved with only the smooth slicing calculation and its continuous extension, as follows.

## 3. Uniform lower inequality

Take first smooth U admissible, normalize its core L² norm1; write f(y)=U(y), z(y)=U(e(y)). In Dirichlet case z=0. Along ray y, normal derivative squared is bounded by full gradient squared; integrating on the initial tube with J≥1 and (4) yields, for finite β,

ε∫_(A\K̄)|∇U|²+β∫_∂A U²
≥∫_∂K [ε∫₀^τ |∂_s U(Ψ(y,s))|² ds+β|z|²] dS(y).

Cauchy on [0,τ] bounds the inner integral below by ε|f−z|²/τ. Minimizing scalar z gives
ε|f−z|²/τ+β|z|² ≥ |f|²/(τ/ε+β^-1),
with equality at z=f/(1+βτ/ε). This is the elementary series-resistance identity. For β=∞ the Dirichlet z=0 gives exactly |f|²/(τ/ε). Set h_A=τ/ε. By (3), its mass ≤m. Increase by a constant to a nonnegative thickness of mass exactly m if needed; boundary coefficient only decreases. Therefore the complete finite energy is at least λ_(m,β)(K), by its definition. No small ε assumption needed. For each A, h_A has uniform positive lower bound and finite upper bound, so its boundary coefficient is bounded and the same inequality passes by smooth H¹ approximation and trace convergence (normalizing by core norm, which converges to1). Inf over U proves (1) and inf over A yields the uniform liminf in (2).

## 4. Exact-volume smooth-shell recovery upper inequality

Fix a smooth core test u on K̄ with ∫_K u²=1 and fixed positive smooth thickness h on ∂K of mass m, general for now. For each ε define hε=sε h where sε is the unique positive scalar satisfying

∫_∂K∫₀^(ε sε h(y)) J(y,t) dt dS(y)=εm.   (5)

Existence/uniqueness because the LHS is continuous strictly increasing from0 to infinity, since J≥1 and h>0. Moreover sε≤1 by J≥1. On 0≤t≤ε max h for ε small, J=1+O(ε) uniformly, so (5) gives sε=1+O(ε), bounded away from0. Thus hε smooth, positive, uniformly bounded derivatives and reciprocals. Define Aε as K together with its open normal coating of thickness εhε and interface; global normal coordinates make this a smooth bounded connected enclosing domain. Its material volume is exactly εm, not only asymptotically.

Set Uε=u on K. On the shell, with t physical normal distance, put in finite β
Uε(Ψ(y,t))=f(y)[1−βt/(ε(1+βhε(y)))], f=trace u.
For β=∞ put Uε=f(y)[1−t/(εhε(y))].
These are the minimizing one-dimensional profiles for unweighted normal energy plus exterior Robin cost, or zero exterior Dirichlet value. They glue continuously to u, belong to H¹(Aε), and Dirichlet variant has zero exterior trace. Core normalization is exact.

The normal derivative is −β f/[ε(1+βhε)] or −f/(εhε), independent of t. Since J=1+O(ε) uniformly, integration gives

ε∫shell |∂_t Uε|²
= ∫_∂K β² f² hε/(1+β hε)² dS+O(ε), finite β,
or ∫ f²/hε +O(ε), Dirichlet.

Tangential derivatives at fixed t are uniformly O(1) because t/ε≤max h, f,h smooth and hε bounded away from0. Physical tangential metric multiplier (I+tS_y)^−1 uniformly bounded since κ_i≥0. Thus tangential energy after multiplying ε and integrating shell volume O(ε) is O(ε²). The outer surface normal-graph Jacobian is
J(y,εhε) sqrt(1+ε²|(I+εhε S_y)^−1 ∇_τ hε|²)=1+O(ε)
uniformly. Its trace in finite β is f/(1+βhε), so outer boundary energy is β∫ f²/(1+βhε)²+O(ε). Combined normal+Robin contributions simplify to β f²/(1+β hε). Hence complete normalized finite test converges (indeed error O(ε) for this fixed smooth u,h) to

∫_K |∇u|²+∫_∂K f²/(β^-1+h).

The Dirichlet formula gives the same conclusion with β^-1=0. Thus limsup of optimized finite value ≤ inf of thin energy over smooth u,h positive of exact mass m.

This latter inf equals unrestricted thin value: in finite β first take any admissible u,h, approximate u strongly H¹ by smooth functions and normalize, bounded boundary multiplier ≤β makes weighted trace energy continuous. Approximate h in L¹ by smooth positive functions of exact mass m (nonnegative mollification/partition plus small positive constant and rescale), choose subsequence pointwise a.e.; with fixed smooth u the coefficient is bounded β and dominated convergence applies. For β=∞ reduce exactly to (∫|f|)²/m by Cauchy, which is continuous under trace L² convergence and admits smooth u approximation. For fixed smooth u choose hδ=m√(f²+δ²)/∫√(f²+δ²), strictly positive smooth; then ∫ f²/hδ→(∫|f|)²/m by dominated convergence (f²/√(f²+δ²)≤|f|). If f=0 identically, any positive h works. This proves the limsup, completes (2), and establishes smooth exact-volume recovery.

## 5. Consequence and source distinctions

Take the planar ellipse and disk with m=(1001/1000)m0 and ratio √(23/21) from the independently frozen explicit witness. The strict thin inequality has a smooth positive trial/coating on ellipse, so by §4 its exact-volume smooth finite recovery eventually has energy strictly less than λ_(m,∞)(disk). By §3 this is below every admissible smooth finite shell on disk. This implication does not require evaluating any optimized finite model or exchanging minimizer limits. Same argument uses fully-coated positive test in finite β critical and supercritical pair.

Older literature: fixed prescribed h thin Γ-limit known Acerbi–Buttazzo 1986 and Della Pietra–Oliva Thm2.1 is stated for their printed quotient (the coefficient caveat above applies); do not claim fixed-profile upper recovery novel. Our fixed-profile convergence for stated normalization is proved directly in §4, independently of that typo/inconsistency. Acampora–Cristoforoni–Nitsch–Trombetti arXiv2305.04078 SIAM J.Math.Anal.56 (2024) 3509–3536 develops first-order Γ-asymptotics for fixed-temperature insulation/forced problem. Antil/Kaltenbach et al. arXiv2503.11903 nonsmooth domains and arXiv2606.14991 FEM concern heat loss, not this eigenvalue order. Cristoforoni–Villone arXiv2607.07218 v1 8 July 2026, Eq(1.1) and p2 explicitly **whole outer domain A L² denominator** and eigenvalue equation −aΔv=λv also in shell, not massless. Their theorem analyzes local variation of outer A for a fixed inner ball; §5.2 recovers thin model. No direct refutation/completion of their full-heat-capacity finite shape problem is claimed; our uniform lower bound fundamentally uses core-only denominator. For arbitrary huge protrusions retaining shell heat capacity, the same argument cannot control the denominator.

Current direct source/related literature search found no matching uniform (1) for arbitrary enclosing smooth shells at exact volume and the consequent optimized-limit (2) in the massless decay model; earlier fixed normal-thickness limits credited, with literal normalization caveat above. Explicit prior checks provisional, no external acceptance. The finite theorem is an exact continuum mathematical model result and not a statement about measured HVAC performance, commercial insulation or real fabricated prototypes.
