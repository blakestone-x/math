# Block-beta polytopes: sharp vertex and weighted wet-part orders, all face numbers in Conjecture 5.2

Independently internally audited mathematical theorem, 26 Dec 2026 UTC. Two independent exact mathematical audits passed on frozen source SHA256 7a2bd67551380967a1bb422e0d0fbadb57411dd46950925d7c872e96f00fe09d. No first-priority or external peer-review claim.

## 1. Primary source, question and scope

Florian Besau, Anna Gusakova and Christoph Thäle, *Random polytopes in convex bodies: Bridging the gap between extremal containers*, arXiv:2411.19163v1 (28 November 2024), https://arxiv.org/html/2411.19163v1; DOI 10.48550/arXiv.2411.19163. Current arXiv abstract shows a single v1. Source Theorem 1.1 fixes d≥2, m between 1 and d, positive integer block dimensions d_i summing to d and parameters β_i≥0, and establishes the expected facet growth. Source Corollary 1.2 proves all face growth for uniform points and, more generally, upper-half face dimensions for β_i≥0. Source §5 Conjecture 5.2 explicitly asks whether all lower-dimensional expected face numbers have the same order as expected facets for general block parameters in that regime. Source §5 Conjecture 5.4 separately asks for the facet and corollary extension to all β_i>−1. Our result answers all of 5.2 (β_i≥0), and directly proves the vertex result and weighted missed-mass order for all β_i>−1. We do not prove general negative-β facet growth in d≥4. In d=2,3 the known simplicial face identities give all faces for negative β as well. We also give the simple Poissonization implication requested in source Conjecture 5.7.

Fix independent blocks X_i in unit Euclidean balls B_i=B_2^{d_i} with probability densities proportional to (1−||x_i||²)^{β_i} for β_i>−1; let X=(X_1,...,X_m), μ its product law, K=∏ B_i, and P_n convex hull of n independent points with this law. Define
 a_i=β_i+(d_i+1)/2 > 0,
 k_i=(d_i+β_i)/(1+β_i) ≥ 1,
 r_i=(β_i+1)/a_i=2/(k_i+1)>0,
 r=min_i r_i, s=#{i:r_i=r}, k*=max_i k_i.
All constants below may depend on the fixed d_i,β_i. Write g(n)=n^{1−r}(ln n)^{s−1} for n≥2 (equivalently n^{(k*−1)/(k*+1)}(ln n)^{#k*−1}).

Define halfspace depth τ(x)=inf_{u∈S^{d−1}} μ({y:u·y≥u·x}); also weighted wet function W(t)=μ({x:τ(x)≤t}). For x∈K set δ_i(x)=1−||x_i||∈[0,1], T(x)=∏ δ_i(x)^{a_i}.

**Theorem A (all β_i>−1).** Uniformly in x∈K,
 c T(x)≤τ(x)≤C T(x).                                                (1)
Consequently W(t)≍t^r(ln(1/t))^{s−1} as t↓0. Also, directly without any facet theorem,
 E f_0(P_n)≍g(n),   E μ(K∖P_n)≍g(n)/n.                            (2)
Also define r_vol=min_i 1/a_i and s_vol=#{i:1/a_i=r_vol}. Then ordinary Lebesgue missing volume satisfies
 E Vol_d(K∖P_n)≍n^{−r_vol}(ln n)^{s_vol−1}.                        (3a)
In particular d Vol_d(K)−E T_{1,1}(P_n) has the same order. These are two-sided asymptotic orders, not exact leading constants. The ordinary volume estimate supplies the general-β expected-volume deficit mentioned in source Open Problem 5.5, but not the general T-functional question.

**Theorem B.** Under the source range β_i≥0, for every j=0,...,d−1, E f_j(P_n)≍g(n), answering Conjecture 5.2 in full using source Theorem1.1 only for the upper bound on facets. In d=2,3, the same all-face conclusion holds for all β_i>−1 independently of that source facet theorem. Thus this establishes the expected vertex part of the separate Conjecture 5.4 in all dimensions; in low dimension the expected face order too, but no general negative-β facet assertion.

**Corollary C (source Conjecture5.7).** If N_n is independent Poisson(n), then E f_j(P_{N_n})≍g(n) in every regime where corresponding fixed-n face estimate has just been stated. In particular source Conjecture5.7 for expected facets in its β_i≥0 range follows. This is a straightforward consequence of deterministic sample-size estimates, not a new deep technique or separate claimed major discovery.

## 2. Single block cap masses

For a unit direction u in block dimension D≥1, projection S=u·Y of its beta law has density c_{D,β}(1−s²)^{β+(D−1)/2} on (−1,1). For D≥2 this follows by writing y=su+v, v⊥u, integrating v over (D−1)-ball of radius sqrt(1−s²), and rescaling; D=1 is directly the original density. The exponent b=β+(D−1)/2>-1, so for 0<h≤1,
 C(h):=P(1−S≤h)=c∫_0^h t^b(2−t)^b dt≍h^{b+1}=h^{β+(D+1)/2}.   (3)
Constants uniform in direction and h. For h≥1 cap mass at most1, and for 1≤h≤2 it is at least1/2 by symmetry. Define C(h)=1 for h≥2 and C(0)=0. For any fixed m≥1 and δ∈[0,1], this gives C(δ)≥c δ^a and C(mδ)≤C' δ^a, using (3) for mδ≤1 and 1≤m^a δ^a for mδ≥1. This handles arbitrary negative β>-1, including a near zero in one dimension.

## 3. Exact comparability of depth to product boundary deficits

If any δ_i=0, a supporting hyperplane in that block through x has cap mass0, so both sides of (1) zero. Otherwise each δ_i>0, including δ_i=1 if x_i=0. Consider arbitrary direction u∈S^{d−1} decomposed by blocks u^{(i)}=w_i u_i with w_i≥0, ||u_i||=1, arbitrarily choosing u_i when w_i=0. At least one w_i>0. Cap through x is
 Σ_i w_i(1−u_i·y_i)≤Σ_i w_i(1−u_i·x_i).                           (4)
The threshold on right is ≥Σ_i w_i δ_i because u_i·x_i≤||x_i||. Thus the product event 1−u_i·Y_i≤δ_i for every i implies (4), regardless of zero weights. By independence and (3), every such cap has mass at least c∏ δ_i^{a_i}. Taking inf gives lower bound.

For upper bound choose u_i radial aligned with x_i (any direction when x_i=0) and unnormalized weights w_i=1/δ_i, then normalize the combined direction; this does not change cap. Its threshold is Σ w_i δ_i=m. Every term on left nonnegative (unit support), hence cap is contained in product 1−u_i·y_i≤mδ_i for every block. By (3) and its all-height extension mass ≤C∏ δ_i^{a_i}. This is an explicit cap through x, not just an infimum attainment assertion. Thus (1) holds uniformly. Measurability of τ follows from continuity of halfspace probabilities in x,u for absolutely continuous μ and compact direction sphere, or countable dense directional infimum. This proves a global geometric depth estimate, not merely cap asymptotics near one selected boundary stratum.

## 4. Product-deficit distribution and logarithmic ties

For a random X_i, δ_i=1−||X_i|| has density on (0,1)
 f_i(δ)=c_i (1−δ)^{d_i−1} δ^{β_i}(2−δ)^{β_i}.                   (5)
This is the radial polar-coordinate formula (in dimension1 use two signs). For Z_i=−a_i ln δ_i≥0, change variables to obtain density
 h_i(z)=c_i/a_i·(1−e^{−z/a_i})^{d_i−1}(2−e^{−z/a_i})^{β_i} e^{−r_i z}.
Therefore h_i(z)≤C_i e^{−r_i z} for all z≥0, and h_i(z)≥c_i' e^{−r_i z} for z≥1. All Z_i independent. For tied minimum rates r_i=r, their sum V has density bounded above by C e^{−r z} z^{s−1}/(s−1)! by convolution over nonnegative coordinates, and below by c e^{−r z}(z−s)^{s−1}/(s−1)! for z≥s by restricting every summand ≥1. When s=1 the statement is interpreted directly from h_i. Thus for large u,
 P(V≥u)≍e^{−r u} u^{s−1};
 the upper bound holds for all u≥0 in form C e^{−r u}(1+u)^{s−1} (integrate exponential polynomial).
Let B be sum of remaining Z_i, independent of V. If none, B=0. Otherwise by strict exponent gap its exponential moment E e^{(r+η)B}<∞ for some η>0. Lower bound P(V+B≥u)≥P(V≥u). Upper split B≤u and B>u: first ≤C e^{−r u}(1+u)^{s−1}E e^{rB}; second ≤E e^{(r+η)B}e^{−(r+η)u}. This proves
 P(T(X)≤t)=P(Σ Z_i≥ln(1/t))≍t^r(ln(1/t))^{s−1} (t↓0).           (6)
Multiplying t by any fixed positive constant preserves this order. Since {T≤t/C}⊂{τ≤t}⊂{T≤t/c}, (1) implies claimed W(t). This derivation includes single-block case, multiple tied blocks, and unequal negative parameters. No interchange of nonuniform asymptotic series is used.

A useful Laplace bound, for any fixed b>0, is
 E e^{−b n T(X)}≍ n^{−r}(ln n)^{s−1}.                             (7)
Lower bound by event T≤1/n. Upper from Stieltjes integration by parts with F(t)=P(T≤t):
 E e^{−b n T}=e^{−bn}+bn ∫_0^1 e^{−bn t}F(t)dt.
By (6) and F≤1, F(t)≤C t^r(1+|ln t|)^{s−1} for all t∈(0,1]. With v=bn t, bound the integral by C'(bn)^−r(1+ln(bn))^{s−1} ∫_0^∞e^{−v}v^r(1+|ln v|)^{s−1}dv, finite as r>0. This proves (7).

## 5. Matching upper and lower probability of being a vertex, all β>-1

Condition on a sampled point X=x in the interior of K (full measure). The explicit cap constructed in §3 has mass≤CT(x). All n−1 other points outside the closed cap makes x a strictly exposed vertex, because they have strictly smaller projection. For T(x)≤1/(Cn) this conditional event has probability≥(1−1/n)^{n−1}≥e^{−1} for n≥2. Thus by (6), E f_0(P_n)≥c n·n^−r(ln n)^{s−1}. Exchangeability and no repeated observations justify counting vertices by sum of indicators.

For matching upper build a robust local simplex around x. For each block choose radial direction u_i aligned with x_i, arbitrary when zero, so x_i=(1−δ_i)u_i. Take a linear map L_{i,x}: radial coordinate a scales by δ_i, tangential coordinates b⊥u_i scale by sqrtδ_i. Thus in normalized coordinates a u_i+b,
 y_i=x_i+δ_i a u_i+sqrtδ_i b.
For |a|≤η, ||b||≤η with η=1/8,
 1−||y_i||²=δ_i[(2−δ_i)−2(1−δ_i)a−δ_i a²−||b||²].
The square bracket lies in [1−2η−2η²,2+2η], hence between absolute positive constants uniformly in 0<δ_i≤1. In dimension1 omit b; at x_i=0 formula still holds. Therefore small fixed normalized neighborhoods map strictly inside B_i, and throughout them block density is between positive constants times δ_i^{β_i}, even if β_i negative. The determinant of L_{i,x} is δ_i(sqrtδ_i)^{d_i−1}=δ_i^{(d_i+1)/2}. Thus on any fixed-shape positive-volume subset of normalized coordinates inside this box, μ mass after applying full product L_x and translation by x is bounded below by a constant times T(x), with constants independent of x.

More explicitly choose d+1 vertices p_j of a small regular d-simplex centered at zero contained in the normalized Euclidean ball of radius η/2, and pairwise disjoint small open balls B(p_j,ε) within radius η. Choose ε sufficiently small that for **every** choice q_j∈B(p_j,ε), 0 is strictly interior to conv(q_0,...,q_d). Such ε exists by continuity of determinant and positive barycentric coordinates at the original affinely independent centered simplex (inverse matrix remains continuous). Use any orthonormal block coordinate system; Euclidean radius≤η ensures all required |a_i| and ||b_i||≤η. Then sets A_{j,x}=x+L_x B(p_j,ε) are disjoint, inside K, and each has μ(A_{j,x})≥c T(x). Any sample point from each A_{j,x} makes x an interior point of the convex hull of these d+1 points, since L_x invertible. Hence x cannot be a vertex. Thus conditional probability that x is a vertex is bounded above by
 Σ_{j=0}^d P(no other point in A_{j,x})≤(d+1)e^{−c(n−1)T(x)}.      (8)
This argument is purely local, with constants independent of x. No relation between density and boundedness outside these neighborhoods is required. Integrating (8) and applying (7) proves upper bound E f_0(P_n)≤C g(n), for every β_i>−1. This also means the matching vertex order is independent of the source facet theorem and is not affected by potential issues with its more intricate asymptotic integral reductions.

For weighted missed mass, by exchangeability and μ absolutely continuous,
 E f_0(P_{n+1})=(n+1)P(X_{n+1} is vertex of P_{n+1})
             =(n+1)P(X_{n+1}∉P_n)
             =(n+1)E μ(K∖P_n).
The geometric equivalence holds for distinct samples; a new point outside a convex hull strictly separated from it becomes a vertex, whereas a point inside is not a new vertex except coincidences, probability zero. This is the usual Efron identity. Equation (2) follows for weighted missed mass; when β_i=0 it is proportional to volume, already known from source Corollary1.2.

## 5a. Ordinary Lebesgue missing volume for all sampling parameters

For a fixed test point x in the interior of K, the same two events from §5, now using all n independent sample points, bound P(x∉P_n) below by a positive constant on {T(x)≤1/(Cn)} and above by (d+1)exp(−cnT(x)). Indeed empty cap strictly separates x from every sample point and their hull, while hitting all the enclosing neighborhoods puts x in the interior of their hull. The lower probability (1−1/n)^n≥1/4 for n≥2. The density of an independently uniform Lebesgue test point U in K is the product beta law with all parameters zero, although the exponent a_i in T(U) still depends on the possibly negative sampling β_i. Repeat §4 using (5) with β=0 in the *test-point* density, replacing r_i=(β_i+1)/a_i by 1/a_i. Its log-transformed density has upper C exp(−z/a_i) and lower c exp(−z/a_i) for z≥1; identical convolution and Laplace estimates yield
 P(T(U)≤t)≍t^{r_vol}(ln 1/t)^{s_vol−1},
 E exp(−cn T(U))≍n^{−r_vol}(ln n)^{s_vol−1}.
All exponents positive, no requirement r_vol≤1. Integrate the fixed-point enclosure bounds against uniform U and multiply by Vol_d(K). Fubini exactly gives E Vol_d(K∖P_n). This proves (3a) independently of all facet results. In β=0 case r_vol=r, s_vol=s and this recovers the known source Corollary1.2 volume order. For arbitrary β_i>−1 this is distinct from the weighted missed-mass Efron result unless parameters coincide appropriately.

To connect with source Open Problem5.5, define T_{1,1}(P)=Σ_{F facet}dist(0,aff F) Vol_{d−1}(F). On the event 0 lies in the interior of P_n, decomposition into pyramids gives T_{1,1}(P_n)=d Vol_d(P_n). This event has complement probability O(e^{−cn}): use the d+1 fixed enclosing neighborhoods from §5 at x=0, of positive μ mass. Both T_{1,1} and d Vol_d(P_n) on the exceptional event are bounded by O((1+n)^d), because K bounded, each facet simplicial almost surely for n≥d+1, its (d−1)-volume and distance to origin uniformly bounded, and at most binom(n,d) facets. Thus |E T_{1,1}(P_n)−d E Vol_d(P_n)|=O(n^d e^{−cn}), negligible versus (3a). Hence d Vol_d(K)−E T_{1,1}(P_n) has the asserted two-sided positive order. This addresses the volume-deficit instance motivating source OP5.5, not general (a,b), surface-area deficit, or the exact constant.

## 6. All face numbers and Poissonization

For n≥d+1 the polytope P_n is full-dimensional and simplicial almost surely by absolute continuity: each fixed (d+1)-tuple affine dependence is a polynomial determinant zero set and hence null, and there are finitely many tuples. Thus every j-face has j+1 vertices, every vertex belongs to at least one j-face for each j (extend a flag from vertex to a facet), and every proper j-face is contained in at least one facet. Counting vertex/face and face/facet incidences yields deterministically
 f_0(P_n)/(j+1)≤f_j(P_n)≤binom(d,j+1) f_{d−1}(P_n)              (9)
for each j=0,...,d−1. For the lower bound the count is (j+1)f_j≥f_0; for the upper each facet is a simplex with exactly binom(d,j+1) j-faces. This avoids needing the more general deterministic Hinman/Bárány inequality mentioned by source. In β_i≥0 range, source Theorem1.1 gives f_{d−1} expectation of order g(n), while our (2) supplies matching lower order. Thus all j have same order, proving Conjecture5.2. In d=2, f_1=f_0; in d=3 simplicial Euler and 3 f_2=2 f_1 give f_2=2f_0−4 and f_1=3f_0−6. Since g(n)→∞ when d≥2 (either some d_i≥2 and r<1, or all d_i=1 and s=m=d≥2), this proves all face orders in d=2,3 for arbitrary β_i>−1. General d≥4 negative β upper facet order remains open here; (9) still gives lower bounds for all faces.

For N_n∼Poisson(n), conditional on N_n=k use the fixed-k result. Near n, g(k)≍g(n) uniformly for k∈[n/2,2n]; Poisson Chernoff gives probability→1 of that interval and probability outside at most 2e^{−c n}. On the exceptional range, use deterministic f_j(P_k)≤C_d(1+k)^d for all k, including any convention for lower-dimensional samples k≤d. Poisson moments E(1+N_n)^{2d}=O((1+n)^{2d}) by finite factorial-moment expansion. Cauchy–Schwarz thus bounds tail contribution by O(n^d e^{−c'n})=o(g(n)). Both upper and lower E f_j(P_{N_n})≍g(n) follow. More generally, if a fixed-k asymptotic exact constant times g(k) is later independently proved, the same concentration at k/n→1 and these tail estimates transfer it to Poisson(n). We claim only the available order here. This gives source Conjecture5.7 as an immediate implication of its own fixed-n theorem, not independent priority for the elementary Poissonization argument.

## 7. Prior art and limits

Precisely credit source Theorem1.1 for β_i≥0 facet order, Corollary1.2 for uniform all-face result, and source §3 meta-cap geometry and block projection density. Efron (1965) Biometrika52:331–343 is classical. Our proof adds a simple global two-sided product formula for halfspace depth and a matching local anisotropic simplex construction for vertex probability, valid even with unbounded densities β_i∈(−1,0). These combine with source facet theorem to answer §5 Conj5.2. We use only the source theorem's stated two-sided order, not the exact asymptotic coefficients of auxiliary product-integral Lemma2.4; no independent reproof of all source upper-facet arguments claimed. Prior conventional searches exact source ID, names, block-beta face Conjecture5.2 and weighted wet/vertex growth on 2026-12-26 returned original paper and derivative discussions, no equivalent proof found. Root current default-branch GitHub source-ID and all authors search zero. No denied archives or rerouting. Priority provisional; exact primary proof can be scrutinized separately. No all-β higher-dimensional facet solution, no leading constants Open5.3, only the volume-deficit instance of T-functional Open5.5, no general (a,b) order, no variance/CLT Open5.6, no independent resolution of smooth product-body Conj5.1. No external review or Lean claim.

## Companion dependency update
The independently audited companion paper on Conjecture 5.4 proves the same facet order for all beta parameters >−1 by weighted economic cap covering, without relying on the source facet theorem. Its beta=0 specialization supplies the reference ball-product facet order used here; the original proof and prior credit are retained.
