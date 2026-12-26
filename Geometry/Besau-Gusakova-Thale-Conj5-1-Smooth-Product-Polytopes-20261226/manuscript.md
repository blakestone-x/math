# Smooth products: full face and missing-volume growth, Conjecture 5.1 under standard C² positive-curvature hypothesis

Independently internally audited theorem, 26 Dec 2026. Two exact mathematical audits passed on frozen source SHA256 0e16e4fd2eea1ffcc0782986b23f46ae0c08072ee4714ebb3e56aa027ed22dd9. Separate companion to cold block-beta proof [private source locator omitted] No external review; priority provisional.

## Statement and exact source

Besau–Gusakova–Thäle, *Random polytopes in convex bodies: Bridging the gap between extremal containers*, arXiv:2411.19163v1, https://arxiv.org/html/2411.19163v1 §5 Conjecture5.1: replace each Euclidean ball factor by a convex body of same volume, with twice differentiable boundary of positive Gaussian curvature everywhere, and conjecture all face expectations and missing-volume have same orders as uniform product-of-balls model. Following source §5 explicit suggestion, compare caps to inner/outer tangent balls. We establish that comparison inside affine Blaschke–Petkantschin facet integral, and an elementary local cap lower bound for vertices.

Fix m≥1, d_i≥1, d=Σ d_i≥2. For each i let K_i⊂R^{d_i} be compact convex body with nonempty interior. For d_i≥2 assume C² boundary with positive Gaussian curvature everywhere (the standard C²_+ smooth positive-curvature class); for d_i=1 arbitrary interval. Normalize Vol_{d_i}(K_i)=Vol(B_2^{d_i}) as source; arbitrary positive fixed volumes can be normalized by invertible block scaling without affecting face counts/orders and only constant scaling of volume. Put K=∏K_i, Z=∏B_2^{d_i}, D=max_i d_i, q=# indices d_i=D. For P_n(K) convex hull of n iid uniform points,
    E f_j(P_n(K)) ≍ n^{(D−1)/(D+1)} (log n)^{q−1},    0≤j≤d−1,
    Vol(K)− E Vol(P_n(K)) ≍ n^{−2/(D+1)} (log n)^{q−1}.
Thus complete order assertion of Conj5.1 on standard C²_+ factors (including the intended smooth class and 1D intervals), with all face and expected missing-volume orders matching the reference Z of source Theorem1.1 β=0 and Cor1.2. If the wording “twice differentiable” is intended in a weaker non-C² pointwise sense without uniform curvature/local graph control, that additional regularity class is not claimed. No need or claim of asymptotic constants, β-smooth generalization or negative-β facets.

## 1. Uniform tangent inner and outer balls

For each factor d_i≥2, C² compact convex boundary with positive Gaussian curvature implies all principal curvatures positive and uniformly bounded above and below. Indeed convexity gives nonnegative principal curvatures; positivity of their product implies strict positivity; continuity and compactness give uniform bounds. Boundary contains no line segment (a segment would give zero normal curvature at an interior point), hence every supporting hyperplane has unique contact point. For each support point x with outward unit normal v, choose tangent coordinates z∈v^⊥, t=⟨y−x,v⟩, so locally boundary is t=−g_x(z), g_x(0)=0, ∇g_x(0)=0, and K locally lies on lower side t≤−g_x(z). Uniform graph cylinders ||z||≤η, |t|≤η and constants 0<c<C with
    c||z||²≤g_x(z)≤C||z||²
follow by C² local graph theorem, upper/lower curvature bounds and compactness (shrink coordinate cylinders uniformly; in these tangent coordinates Hessian at0 is positive definite with uniform bounds, continuity on finite compact atlas transfers those to all sufficiently small z). This also gives local one-sided containment of the cylinder portion below graph.

Inner ball: choose r≤min(η/2,1/(2C)). All points of closed ball B(x−r v,r) have ||z||≤r, t∈[-2r,0] and t≤−r+√(r²−||z||²)≤−||z||²/(2r)≤−g_x(z), hence lie in K. Outer ball: want B(x−R v,R)⊃K, equivalent to ||y−x||²≤2R⟨x−y,v⟩ for all y∈K. For nearby y put b=−t≥g_x(z)≥c||z||² and b≤diam K, so ||y−x||²=||z||²+b²≤(c^-1+diam K)b. For y beyond a fixed sufficiently small neighborhood of x, the quotient b/||y−x||² has positive minimum by compactness of pairs (x,y) with separation at least fixed η' and uniqueness of supporting contact (strict convexity); normal is continuous. Choose finite R large enough. Thus uniform radii r,R at every support point for each factor. In d_i=1 choose inner/outer tangent intervals of respective half-length≤/≥ original interval half-length. Decrease r to common min across factors and ≤1, increase R to common max and ≥1; inclusion preserved because tangent balls of increasing radii are nested along normal. All constants depend only on fixed factors.

## 2. Facet upper bound via affine Blaschke–Petkantschin

Denote V=Vol_d(Z)=Vol_d(K)>0. For u∈S^{d−1} decompose into blocks u_i, write w_i=||u_i||, v_i=u_i/w_i if nonzero and choose arbitrary unit v_i otherwise. Let x_i be support point of K_i in direction v_i (for intervals corresponding endpoint). Then h_K(u)=Σ_i w_i⟨v_i,x_i⟩; zero blocks irrelevant. For fixed u take product inner A_u=∏B(x_i−rv_i,r) and outer B_u=∏B(x_i−Rv_i,R). Both touch the same supporting hyperplane ⟨u,y⟩=h_K(u) and A_u⊂K⊂B_u. As sets they are translated rZ and RZ respectively (translations depend on u only).

For body L and orientation u, hyperplane H(u,s)={⟨u,y⟩=s}, define cap fraction p_L(u,h)=Vol(L∩{⟨u,y⟩≥h_L(u)−h})/Vol(L) at height h≥0, and
    J_L(u,h)= ∫_{(L∩H(u,h_L(u)−h))^d} Vol_{d−1}(conv(y_1,...,y_d)) dσ_H(y_1)...dσ_H(y_d).
Here σ_H=(d−1)-dimensional Lebesgue measure on H; empty section gives zero. For positive constants radii and shifts, cap volume of scaled translated L multiplies by radius^d and cap height argument divides by radius; J multiplies by radius^{(d−1)d+(d−1)}=radius^{d²−1}. Nonnegative integrands ensure monotonicity of cap volume and J under inclusion at fixed hyperplane orientation/offset. Hence for all u,h:
    p_K(u,h)≥r^d p_Z(u,h/r)≥r^d p_Z(u,h/R),
    J_K(u,h)≤R^{d²−1} J_Z(u,h/R).
The second inequality in cap expression uses r≤R and monotone cap fraction in h; volume denominators same V. For heights beyond width cap fraction1 and section zero, conventions consistent.

For n≥d+1, by continuous uniform density almost surely full dimension and simplicial, each d-tuple spans hyperplane, and defines facet exactly if all other n−d points lie on either side. The affine Blaschke–Petkantschin formula (classical, used also in source §2/§4.1) for integration over d-tuples gives
    E f_{d−1}(P_n(L)) = c_d binom(n,d) Vol(L)^(-d)
         ∫_{S^{d−1}}∫_0^∞ (1−p_L(u,h))^{n−d} J_L(u,h) dh du
with c_d>0 depending only on d/normalization. To see orientation: conditional facet indicator is sum of both side probabilities (disjoint a.s. n>d), and integrating both choices of unit normal covers both terms with a constant orientation factor. Recenter offset s=h_L(u)−h (Jacobian dh=|ds|), section empty outside h between0 and width. No origin assumption needed. Standard affine BP Jacobian is proportional to simplex (d−1)-volume, which is exactly J factor. We only need constants, not exact c_d.

Applying comparisons then t=h/R gives
    E f_{d−1}(P_n(K)) ≤ C binom(n,d) V^(-d) ∫ du ∫_0∞(1−a p_Z(u,t))^{n−d}J_Z(u,t)dt,
a=r^d∈(0,1], and C=c_d R^{d²}. Split p=p_Z≤1/2 vs >1/2. On first, choose n'=d+floor(a(n−d)/2), eventually ≥d+1 and n'∼an/2. Since −log(1−p)≤2p for p≤1/2,
    (1−a p)^{n−d}≤e^(-a(n−d)p)≤(1−p)^{n'−d}.
On second region first factor ≤e^(-a(n−d)/2). Integral of J_Z over u,t finite: width in all directions ≤diam Z, section (d−1)-volume bounded above by that of (d−1)-ball radius diam Z, simplex volume similarly bounded, so J uniformly bounded on finite t interval. Therefore
    E f_{d−1}(P_n(K)) ≤ C (binom(n,d)/binom(n',d)) E f_{d−1}(P_{n'}(Z))
                        + O(n^d e^(-a(n−d)/2)).
The binomial ratio bounded by model constant since n'∼an/2. Source Theorem1.1 with β=0 applies to Z and yields upper bound O(n^{(D−1)/(D+1)} (log n)^{q−1}). This is the key facet extension; no generalized weighted density estimate required.

## 3. Matching lower bound for vertices

For each block interior x_i∈K_i put δ_i=distance to boundary>0, choose a nearest boundary point b_i. Smoothness implies x_i=b_i−δ_i v_i for outward unit normal v_i: minimize squared distance over smooth boundary, first derivative tangent zero, and inward sign from convexity. In d_i=1 choose nearest endpoint; same identity. Uniqueness of nearest point not needed. For all y_i∈K_i define deficit D_i(y_i)=⟨v_i,b_i−y_i⟩≥0. Consider full halfspace through x with outward weighted block direction v_i/δ_i. It imposes Σ_i D_i(y_i)/δ_i ≤m, so intersection K lies in product of block caps of heights mδ_i. Outer tangent ball bound gives block cap volume ≤C_i (mδ_i)^{(d_i+1)/2} uniformly: true for small heights by integrating cross-section radius ≤√(2Rh), for larger heights by bounded ball volume (absorb fixed R). Divide by V to get for probability cap mass an upper bound C T(x), T=Π δ_i^{a_i}, a_i=(d_i+1)/2. This holds for any interior x, even far from boundary. If none of other sample points lie in chosen closed cap, x exposed; conditional vertex probability ≥(1−C T)^{n−1} when C T<1. In particular T≤1/(2Cn) yields positive absolute lower constant. Hyperplane boundary has Lebesgue measure zero. No selection measurability issue in lower probability: for each fixed x there exists such cap, yielding same deterministic lower bound as function of continuous δ_i.

For uniform independent blocks, each δ_i has a density bounded below by positive constant on interval (0,ε_i) of sufficiently small distances: normal collar map (b,t)↦b−t v(b) is injective for small t by smooth tubular neighborhood of compact C² hypersurface, and Jacobian Π principal(1−tκ_j) bounded away from zero and infinity; integrate boundary surface area and normalize by body volume. For intervals density exactly constant near0. It suffices even to restrict to a single smooth boundary patch with positive surface measure and uniform tubular injectivity, so global collar theorem not essential.

Let I={i:d_i=D} of size q, a=(D+1)/2. All δ_i bounded above by diam K_i, so T≤C' Π_{i∈I}δ_i^a. Choose common ε>0 so each δ_i for i∈I has density≥c on (0,ε). Integrate joint deficit density over region δ_i=ε u_i, 0<u_i<1, with Π u_i≤b=(t/(C' ε^{a q}))^{1/a} (b small). Its volume is
    Vol{u∈[0,1]^q:Πu_i≤b}= b Σ_{j=0}^{q−1}(log(1/b))^j/j!,
by substitution −log u_i, independent standard exponential variables and gamma tail (elementary repeated integration). Therefore P(T≤t)≥c t^{1/a}(log(1/t))^{q−1} for sufficiently small t. Combine with above conditional empty-cap event:
    E f_0(P_n(K)) = n P(X_1 is exposed/extreme) ≥ c n P(T≤1/(2Cn))
       ≥ c n^{1−1/a}(log n)^{q−1}.
Here extreme event probability equals vertex fraction by exchangeability and distinct points a.s.; exposing lower bound suffices. Since 1−1/a=(D−1)/(D+1), desired growth lower obtained. No local enclosure upper needed because facet comparison already supplies upper for vertices/faces.

## 4. All faces and missing volume

Uniform continuous samples yield full-dimensional simplicial hull a.s. n≥d+1 (every d+1 points affine independent except zero probability determinant condition). Every j-dimensional face belongs to at least one simplicial facet, hence f_j≤binom(d,j+1) f_{d−1}. Conversely each vertex lies in a j-face of some facet and each j-face has exactly j+1 vertices, so f_j≥f_0/(j+1). Matching facet upper and vertex lower prove all claimed face orders. Efron's identity for independent uniform samples gives
    Vol(K)−E Vol(P_n(K))=Vol(K) E f_0(P_{n+1}(K))/(n+1),
since conditioned on first n points, probability last point outside their hull equals relative missing volume, and exchangeability identifies last-point vertex probability. This proves missing-volume order. Source normalization V fixed makes comparison directly with Z; even without equal volumes only constant ratios change.

## 5. Scope and prior

The specific conjecture and tangent ball suggestion are explicitly in source §5 Conj5.1, with previously immediate ellipsoid case by affine invariance. The present injection of tangent cap comparisons into entire BP section-simplex integral and effective sample-size comparison proves the smooth product assertion without needing explicit cap-section formulas. The classical BP identity and tubular neighborhood/curvature are prior tools, source Thm1.1 for ball product uniform facet order credited; no first-proof claim. The elementary cap vertex lower is independent of BP. This is not a result for merely convex nonsmooth factors or non-C² curvature assumptions interpreted pointwise, and no extension of source negative-β facet conjecture. Conventional exact-title and source-author screening found no matching proof, but priority remains provisional; direct archive gates unavailable and no bypass. No Lean or external proof review asserted.

## Source-dependency qualification
The independent audit notes a missing factorial in the tied-rate exact constant of source Lemma 2.4(2). The audit supplies a corrected elementary exponential-convolution proof which preserves the two-sided asymptotic order needed here. We use the stated order in source Theorem 1.1, not the erroneous exact constant, and have not independently re-proved the entire source facet theorem or claimed an accepted erratum. See independent audit.

## Companion dependency update
The independently audited companion paper on Conjecture 5.4 proves the same facet order for all beta parameters >−1 by weighted economic cap covering, without relying on the source facet theorem. Its beta=0 specialization supplies the reference ball-product facet order used here; the original proof and prior credit are retained.
