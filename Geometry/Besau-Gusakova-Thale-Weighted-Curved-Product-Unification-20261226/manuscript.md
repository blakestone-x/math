# Product bodies with curved factors and power-type densities: sharp depth, all faces and missing mass orders

Independently internally audited extension of the Besau–Gusakova–Thäle product-polytope program, 26 Dec 2026. Three exact mathematical audits passed on audited source SHA256 f73813333a112fe471f6291f546d059dc3bc4a8d7850584f0c1368df7d4d737a. Not Lean-formalized or externally reviewed. Priority unresolved. This is a unification of the earlier internally audited product-ball negative-beta and uniform curved-product constructions, not three additional named conjecture resolutions.

## 1. Statement

Let K=K_1×...×K_m in R^d, d_i=dim K_i≥1, sum d_i=d. Each K_i is a fixed compact convex body with nonempty interior, with C² boundary and strictly positive principal curvatures if d_i≥2; for d_i=1 it is a nondegenerate interval. Let D_i(x_i)=dist(x_i,∂K_i). For fixed real β_i>−1 suppose a probability measure μ on K has Lebesgue density f satisfying, almost everywhere in int K,
 
    c ∏ D_i(x_i)^β_i ≤ f(x) ≤ C ∏ D_i(x_i)^β_i,

for constants 0<c≤C<∞. Independence of the blocks is not required. Choose δ_0>0 sufficiently small depending only on the bodies, at most 1, fix δ_i(x)=min(D_i(x_i),δ_0), and define

    a_i=β_i+(d_i+1)/2>0,
    T(x)=∏δ_i(x)^a_i,
    r=min_i (β_i+1)/a_i,
    q=#{i:(β_i+1)/a_i=r}.

All comparisons below have constants depending on fixed bodies, exponents, density comparison constants and dimensions, never n or x. The halfspace depth with respect to μ satisfies

    depth_μ(x)=inf_{H closed halfspace, x∈H} μ(H∩K) ≍ T(x)                 (1)

for every interior x. For iid samples X_1,...,X_n of law μ, P_n=conv{X_1,...,X_n}, as n→∞,

    E f_j(P_n) ≍ n^(1−r)(log n)^(q−1),  0≤j≤d−1.                        (2)

More generally let ν be any finite measure of density comparable to ∏D_i^γ_i on int K, with γ_i>−1 (upper/lower positive constants). Set

    s=min_i (γ_i+1)/a_i,
    b=#{i:(γ_i+1)/a_i=s}.

Then

    ν{x:depth_μ(x)≤t} ≍ t^s (log(1/t))^(b−1)  as t↓0;                  (3)
    E ν(K\P_n) ≍ n^(-s)(log n)^(b−1).                                  (4)

Thus weighted missed sampling mass takes γ=β, ordinary missed volume γ=0. In particular r≤1, but s need not be ≤1; no artificial truncation of the volume exponent is needed. For d=1 necessarily m=1, r=1 and E f_0=2 for n≥2, consistent with (2). The estimates hold without asymptotic equality constants or smoothness of the sampling density itself.

## 2. Uniform one-block geometry

We give details to avoid incorrect use of pointwise density comparison for negative β in patches reaching the boundary. Fix one body L of dimension k, let D be its boundary distance, and q its unique support point in direction u (when k=1 choose the relevant endpoint). For k≥2, positive principal curvatures and compact C² boundary give uniform constants 0<c_g<C_g, ρ>0, such that around q, coordinates y=q+v−s u with v⊥u represent the boundary by s=g_q(v), |v|<ρ, interior s>g_q(v), and

    c_g |v|² ≤ g_q(v) ≤ C_g |v|²,
    |∇g_q(v)|≤C_g' |v|.

Indeed the tangent Hessian at v=0 is the second fundamental form with positive minimum and finite maximum on compact boundary. Finite C² coordinate neighborhoods and uniform continuity, after orthogonal recentering, give one common small radius and the bounds by Taylor's integral formula. The slab in question may be shrunk uniformly so it contains no other sheets of ∂L. For s>g_q(v) inside this neighborhood, with |v| and s sufficiently small, distance to ∂L is comparable to s−g_q(v): the upper bound is the vertical distance; for the lower bound the graph is uniformly Lipschitz, so vertical gap ≤sqrt(1+Lip(g)^2) times the distance to a graph point, while any boundary point outside the chart has distance bounded below by a uniform positive constant. Shrink the working neighborhood so that the vertical gap is less than this constant. For k=1 take v=0 and g=0 with distance equal to s near the endpoint.

Uniformly for all q,u and y∈L, put H_u(y)=u·(q−y). Then

    H_u(y) ≥ c_* ||y−q||².                                            (5)

Locally this follows from H=s≥g_q(v)≥c_g|v|² and s bounded, hence s≥c'(|v|²+s²). Away from q it follows by compactness of pairs (q,y) with distance ≥a fixed positive radius: strict convexity implies each supporting plane meets L only in q. Strict convexity here follows from the local positive Hessian, since any boundary segment would contradict it at a relative interior point of the segment. Compactness and continuity of the normal map give the uniform positive minimum of H_u away from q. For intervals (5) follows directly from bounded diameter.

For α>−1, the unnormalized one-block measure η_α(dy)=D(y)^αdy is finite and nonzero. For any u and h>0,

    η_α{H_u≤h} ≍ min(h,1)^(α+(k+1)/2).                                (6)

For small h, (5) places the cap entirely in the above uniform chart. For v with g_q(v)≤h, its vertical thickness is h−g_q(v). Integrating the comparable distance power gives exactly a constant times (h−g_q(v))^(α+1)/(α+1), with both comparability directions valid also when α<0. For the upper bound, integrate over |v|≤sqrt(h/c_g), using α+1>0 and thickness ≤h. For the lower bound, restrict to |v|≤sqrt(h/(2C_g)), for which thickness ≥h/2. The exponent is α+1+(k−1)/2. For k=1 use a one-dimensional integral from 0 to h. Finiteness of η_α follows from a finite cover of the boundary charts integrating the same vertical power; bounded interior contributes finite mass. For h≥h_0 (fixed small positive) the uniform lower bound at h_0 and finite total mass give (6).

Choose δ_0 smaller than the common graph scale and the radius of a tubular collar for every factor, with 2δ_0 still in the collar. We recall explicit facts about this collar. The normal map (q,t)↦q−t u(q), for 0≤t≤2δ_0, is injective, its image is the inner collar, and there D=t and q is the nearest boundary point. The local derivative in tangent directions is I−t S_q, where S_q is the shape operator; choose δ_0 small so its singular values are between 1/2 and 2. The inverse function theorem gives local injectivity and regularity uniformly via compactness. Global injectivity for all sufficiently small t follows by contradiction: if collisions approached t=0, their boundary points would approach the same point, contradicting local injectivity on a chart. A nearest boundary point exists by compactness; for interior y its minimizing displacement is normal and inward (first variation, or the endpoint for an interval), so for D≤2δ_0 the collar coordinates are precisely nearest point and depth. The collar Jacobian is bounded above and below by positive constants. Both q(y) and u(q(y)) are Lipschitz on the closed inner collar 0≤D≤δ_0: local inverse charts have uniformly bounded derivatives, and pairs separated by a fixed positive distance are controlled by compact diameter. The interval version uses two disjoint endpoint collars and the same bounds. No regularity across the medial axis is used.

## 3. Local full-dimensional ellipsoids

For an interior x in a factor choose a nearest q, write u=u(q), D=D(x), δ=min(D,δ_0); if x lies outside the collar this choice need not be unique, and any choice suffices. Define the symmetric positive matrix A_x by eigenvalue δ along u and √δ on u^⊥. For product x take the block diagonal A_x. Let E_x(a)=x+A_x B_d(a) for a Euclidean open ball of radius a. There is an a_*>0 such that for all interior x and 0<a≤a_*, E_x(a)⊂int K, and in this ellipsoid each D_i(y_i) is comparable to δ_i(x).

Proof for one block: if D≤δ_0, x=q−D u. For y∈E_x(a), its chart coordinates satisfy |v|≤a√δ and |s−δ|≤aδ. Then s−g_q(v) lies between (1−a−C_ga²)δ and (1+a)δ. Choose a_* so the lower coefficient exceeds 1/2 and the chart remains valid for all δ≤δ_0. The distance comparison in §2 applies. If D≥δ_0, ||y−x||≤a√δ_0; choose also a_*≤√δ_0/2. Then the ball is inside L by the defining distance and 1-Lipschitz property of D, and D(y)∈[δ_0/2,diam L]. This is comparable to δ_0. The product ellipsoid projects into the one-block ellipsoids, proving the claim. For all fixed a≤a_*,

    μ(E_x(a)) ≍ T(x).                                                  (7)

Indeed the Jacobian det A_x=∏δ_i^((d_i+1)/2), and the density is comparable to ∏δ_i^β_i throughout. Constants may depend on a. The same lower bound applies to the image x+A_x V of any fixed positive-volume measurable subset V of B_d(a_*).

Equation (1), lower bound: any halfspace containing x contains at least half the Lebesgue volume of E_x(a*) under the affine coordinates (shift its plane to x if necessary). The pointwise density estimate gives a uniform lower mass cT(x).

Equation (1), upper bound: choose nearest boundary support q_i,u_i, D_i=actual distance, including deep factors. The cap containing x on its plane defined by sum_i H_{u_i}(y_i)/D_i≤m has mass at most C∏ η_{β_i}{H_{u_i}≤mD_i} ≤C'T(x) by (6); min(mD_i,1) is comparable to clipped δ_i. Hence depth ≍T.

## 4. Distribution of T and occupancy estimate

With the product reference measure ⊗η_{γ_i} normalized per factor, each δ_i has a positive atom at δ_0 from the deep interior (choose δ_0 smaller than inradius), and on (0,δ_0) density comparable to δ_i^γ_i by collar coordinates and bounded Jacobian. Thus W_i=−a_i log(δ_i/δ_0) has an atom at zero and continuous density comparable on w>0 to exp(−s_i w), s_i=(γ_i+1)/a_i. The variables W_i are independent under this reference measure, and ν is comparable to that product measure without needing independence itself. Let s=min s_i, b number of minima. The convolution of b positive-part densities is bounded both ways by constants times w^(b−1)e^(−s w) (simplex integral). Allowing any subset of zero atoms adds only lower polynomial powers and, if all zero, an atom at zero. The sum of remaining variables has a finite exponential moment at s, because all their rates exceed s. For w≥1, the convolution tail estimate follows by conditioning on that remaining sum V: on V≤w, the minimal-rate sum tail is bounded by C(1+w)^(b−1)e^(−s(w−V)); on V>w, Markov at s yields ≤E[e^(sV)]e^(−sw). Lower bound restrict V=0, which has positive probability, and all b minimal variables positive; integrate their density over [w,w+1]. Consequently ν{T≤t}≍t^s(log(1/t))^(b−1) for t small. Multiplying by fixed factors in (1) gives (3).

For c>0 fixed, this distribution implies

    ∫exp(−cn T(x))ν(dx) ≍ n^(−s)(log n)^(b−1).                         (8)

Lower bound T≤1/n. For upper use shells (2^j/n,2^(j+1)/n] j≥0 and T≤1/n; shell bound ≤C e^(−c2^j)(2^(j+1)/n)^s(1+log n)^(b−1), with same bound using total mass when threshold exceeds a fixed small constant. The exponential-series sum converges.

For each interior x, a deterministic cap through x furnished in §3 has μ-mass ≤C T(x). If T≤c_0/n with c_0 chosen fixed small, probability no sample in the cap is ≥a positive constant; all samples then strictly on the opposite side, so x∉P_n. Conversely choose a regular d-simplex centered at 0, with vertices within B_d(a*/2), and fixed small disjoint open balls around these vertices inside B_d(a*). Any tuple selecting one point from each ball has origin in the interior of its convex hull, by continuity of barycentric coordinates around the strict positive barycentric values. Their x+A_x images each have μ mass ≥cT(x), by §3. Thus the probability x∉P_n is at most (d+1)e^(−cnT(x)) by a union bound for missing one of the d+1 images. Integrating over ν and using (8) and the small-depth lower bound proves (4).

By exchangeability and absolute continuity, the Efron identity E f_0(P_n)=n E μ(K\P_{n−1}) is exact: a sample point is a vertex if and only if it is outside the convex hull of all other points, almost surely (distinct points; any accidental affine dependence up to d+1 points has probability zero). This proves (2) for j=0.

## 5. Cap witnesses for facets (weighted economic covering)

The key step does not use any Blaschke–Petkantschin formula or a pre-existing facet theorem. For a nonzero linear functional in R^d, write block coefficients w_iu_i, w_i≥0, ||u_i||=1 (choose arbitrary u_i when w_i=0), normalize sum w_i=1. A positive-height cap C_h of K is 

    C_h={y∈K: ∑ w_i H_{u_i}(y_i) ≤ h}.

Let δ_i=min(h/(4m w_i),δ_0) for w_i>0 and δ_i=δ_0 otherwise. Set x_i=q_i−δ_i u_i. They are in the collar, hence δ_i(x)=δ_i; moreover ∑w_iδ_i≤h/4, including zero weights. The cap contains the full small ellipsoid E_x(a*) by linearity, since H_{u_i}(y_i)≤(1+a*)δ_i in it, and a*≤1. In fact for any y∈K∩(x+A_x B_closed(1)) one has ∑w_i H_{u_i}(y_i)≤h/2. Thus that whole clipped enlargement is strictly inside the cap.

We need an outer enlargement, with the convention that a big cap in one factor is harmless when δ_i=δ_0. If δ_i<δ_0, cap membership gives H_{u_i}(y_i)≤h/w_i=4mδ_i, hence the normal offset from x_i is at most (4m+1)δ_i and the tangent offset at most C√δ_i by (5). If δ_i=δ_0 (including zero weight), entire K_i lies in a fixed enlargement because δ_0 fixed and body bounded. Thus there is L independent of cap with

    C_h⊂F_x(L),  F_x(L)=(x+A_x B_closed(L))∩K.

For every collar center x (all δ_i=D_i≤δ_0) and every fixed L>0, 

    μ(F_x(L))≤C_L T(x).                                                 (9)

Indeed the enlarged set in each block lies in H_{u_i}≤(1+L)δ_i, then (6) and density comparison yield (9). This argument integrates across the boundary and works for negative β. In particular μ(C_h)≍T(x) by (7) and (9).

We now make these witnesses countable. For collar centers x,y with E_x(ε)∩E_y(ε) nonempty, where 0<ε≤a*, the distance comparison in §3 implies ratios δ_i(y)/δ_i(x) bounded above and below by uniform constants (use the common point; the bounds from §3 may be taken uniform over ε≤a*). Also

    ||x_i−y_i||≤ε(√δ_i(x)+√δ_i(y))≤C ε√δ_i(x),

so the Lipschitz normal map on the collar gives ||u_i(x)−u_i(y)||≤C'ε√δ_i(x). Consequently the operator norms of A_x^-1 A_y and A_y^-1 A_x are bounded by M uniformly. To verify this explicitly in a block, decompose a unit v into its normal and tangential parts relative to u_y. The normal part of A_y v relative to u_x is bounded by δ_y+√δ_y ||u_y−u_x||≤C δ_x, and the tangential part has length ≤δ_y+√δ_y≤C√δ_x. Dividing by the respective eigenvalues of A_x bounds the norm; interchange x,y for the reverse. The block diagonal product has norm the maximum over blocks. If z lies in the intersecting ellipsoids then

    ||A_x^-1(y−x)||≤(1+M)ε.

Fix ε>0 after M is bounded, with (1+2M)ε<1 and ε≤a*. It follows that E_y(ε)⊂x+A_x B(1). Also F_x(L)⊂F_y(L'), where L'=(1+M)ε+ML. Thus for the cap mapped to x and any collar y with intersecting witness ellipsoid, E_y(ε) lies strictly inside the cap, and all cap points lie in F_y(L'). These are the two properties needed for independent sample counting.

For each integer j≥0 set t_j=2^(−j) and consider collar centers with T in (t_j/2,t_j]. Choose a maximal pairwise-disjoint family of small E_y(ε) centered in this shell. A finite maximal family exists by greedy choice: (7) gives each a mass at least c t_j, so after at most floor(1/(ct_j)) choices no additional disjoint patch can be added. Empty shells yield empty families. For each chosen patch, every point inside has T≤C t_j by §3, so the family Y_j satisfies

    |Y_j|≤ν_μ{T≤C t_j}/(c t_j)≤C' t_j^(r−1)(1+j)^(q−1),               (10)

where ν_μ means μ; the distribution bound in §4 applies with γ=β, and constants absorb the finitely many large t_j. Every positive-height cap has a constructed center in some shell (T≤1 since δ_0≤1), so maximality supplies a selected y in that shell with intersecting ellipsoid. Therefore there is a countable deterministic family of pairs (E_y,F_y), one finite family per shell, such that every cap C_h has

    E_y⊂strict interior of its defining halfspace, E_y⊂C_h⊂F_y,
    μ(E_y)≥c t_j, μ(F_y)≤C t_j,
    |Y_j| bounded by (10).

The ellipsoids are open and F_y closed relative to K; their measurable choices need not depend measurably on cap parameters since the families are fixed once and for all. This is a weighted cap-witness covering with large enlargements controlled under negative boundary densities.

## 6. Facet count and all faces

For n≥d+1, P_n is full-dimensional and simplicial almost surely by absolute continuity. Every facet has exactly d sample vertices. Orient its supporting plane outward from P_n and take the closed cap cut off from K, containing those d vertices on its plane and no other samples on or above it. The height is strictly positive because those vertices are in int K. By §5 it has a witness pair (E_y,F_y) with all d facet vertices in F_y and all remaining n−d samples outside E_y (indeed selected points also avoid E_y, but we do not need this extra restriction). A fixed d-subset of samples determines at most one facet (its affine span specifies the plane); therefore the number of facets is bounded by the sum over all d-subsets and all witnesses of indicators of this relaxed event. Measurability is immediate since the witness family is countable. Independence and Tonelli yield

    E f_{d−1}(P_n)
      ≤ binom(n,d) ∑_j |Y_j| (C t_j)^d (1−c t_j)^(n−d)
      ≤ C' n^d ∑_{j≥0} t_j^(d+r−1)(1+j)^(q−1)e^(−c' n t_j).

The constants can be chosen c≤1, and n−d≥n/2 for n large. Put p=d+r−1>0 (also d=1). If J=floor(log_2 n), then t_J≈1/n. Terms with j≥J are bounded by n^(−p)(1+J)^(q−1) times the summable sequence 2^(−p(j−J))(1+j−J)^(q−1). Terms j<J are bounded by the same factor times C 2^(p(J−j))e^(−c''2^(J−j)), also summable. Hence E f_{d−1}≤C n^(1−r)(log n)^(q−1).

For a simplicial d-polytope each vertex is contained in some j-face, each j-face has exactly j+1 vertices, and each j-face is contained in at least one facet. A facet has exactly binom(d,j+1) j-faces. Therefore f_0/(j+1)≤f_j≤binom(d,j+1) f_{d−1}, proving all (2) via the vertex lower bound. This also works in dimension one (facets and vertices are endpoints). The proof is complete.

## 7. Scope and literature

- B. Besau, A. Gusakova, C. Thäle, “Random polytopes in convex bodies: Bridging the gap between extremal containers,” arXiv:2411.19163, https://arxiv.org/abs/2411.19163. Its Theorem 1.1 gives expected facets for block beta bodies in the nonnegative regime; §5 Conj.5.1 concerns replacement of Euclidean balls by smooth positively curved factors, Conj.5.2 expected face numbers, Conj.5.4 negative beta parameters. Their source and earlier internally audited proofs receive full credit; this theorem simultaneously extends the geometry and density, permits bounded multiplicative dependence between blocks, and treats arbitrary comparably power-weighted test measures. It specializes to those three questions, not three new resolutions. We do not claim all convex products, curvature vanishing or non-C² factors, exact asymptotic constants, or arbitrary dependent density.
- I. Bárány and D. G. Larman, “Convex bodies, economic cap coverings, random polytopes,” Mathematika 35 (1988), 274–291. Classical economic cap covering motivates the cap-witness strategy. The present direct local packing proof handles specifically product curvature and power singularities and does not invoke an unverified weighted covering theorem. Classical smooth single-body and uniform polytopal rates are not new in themselves.
- Conventional indexed searches on 2026-12-26 for random polytopes, product smooth convex bodies, weighted boundary-distance density, expected facets and economic cap covering found the BGT source and classical related literature, not this full statement. Internal GitHub source-ID search returned no results at the moment queried, but the three predecessor results are being published and credited. Direct external proof-archive priority gate not completed. Thus no assertion of first proof or definitive novelty; three exact independent mathematical audits completed.
