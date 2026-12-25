# A fixed strictly convex centrally symmetric body with cubic void growth under translation

Research manuscript, December 25, 2026. The exact preceding v2 proof (26,357 UTF-8 bytes, SHA256 7df48c2089a580b84eeb7ff3a1ccbb2c22210e10cc6f35b4690d7cbad15ff4fb) passed two independent internal mathematical cold audits, reproduced in Edelsbrunner-Pach-Strictly-Convex-Symmetric-Cubic-Voids-Independent-Taranenko2-Cold-Audit-20261225.md and Edelsbrunner-Aronov-Cheong-Dobbins-Goaoc-Strictly-Convex-Cubic-Voids-Independent-Taranenko3-Cold-Audit-20261225.md. The proof is unchanged in this status-only revision. We do **not** claim first solution of the unrestricted centrally symmetric cubic-hole question: Zixuan He [3], WRS-P006608-v1 (December 10, 2026), already proved that using the parabolic collar, reflected slab, tangent segments and maximal rainbow nerve triangles. The original nonsymmetric theorem is Aronov–Cheong–Dobbins–Goaoc [1]. Our proposed distinct strengthening is strict convexity of a single fixed centrally symmetric body, with robust interior three-body intersections and empty four-body intersections. The strict-convexification is performed at countably many mutually disjoint scales to avoid destroying the shrinking geometric separations in the prior tangent construction. No smooth boundary or positive curvature assertion.

## 1. Theorem and precise relationship to prior

A hole here is a bounded connected component of the complement of a finite union of compact bodies in R^3, also called a void. 

**Theorem.** There is a compact, full-dimensional, strictly convex body K=-K in R^3, independent of N, such that for all sufficiently large N there are N distinct translates of K whose union has Θ(N³) holes. More precisely, for N=3m there are three groups A_i,B_j,C_k (each group of m translates) with every three-way intersection A_i∩B_j∩C_k having nonempty interior and with every such triple an inclusion-maximal face of the nerve (no fourth member intersects the triple). The construction yields at least m³−binom(3m,2) bounded voids. In particular all of these rainbow intersections and four-way exclusions persist under sufficiently small perturbations of the translation centers in the finite arrangement.

The general O(N³) bound on holes for unions of arbitrary convex bodies in R^3, via the nerve and Alexander duality, was already established in [1, Corollary 8]. The explicit centrally symmetric version of the longstanding question, e.g. [2], is already resolved by [3] without strict convexity. We strengthen that result; no duplicate first-solution claim. The crucial new ingredient below is separate blocks for different m and a single strictly convex perturbation whose second derivative can be arbitrarily small on each block. Exact tangent faces are only an auxiliary reference; the final strictly convex body has no boundary segments and the rainbow intersections have interior.

## 2. A concave polygonal profile and small chordal cuts

All coordinates are ordered (x,y,z). Define x_k=1−2^{-k}, k≥0 (so x_0=0). Let f_0 on I=[−2,2] be constant0 on [−2,0], piecewise affine interpolation of the values −x_k² on the consecutive segments E_k=[x_{k-1},x_k] for k≥1, continuous at1 with f_0(1)=−1, and affine of slope −2 on [1,2]. This is a continuous concave function with slopes in [−2,0], values in [−3,0]. At each x_k, k≥1, adjacent slopes are strictly decreasing because on E_k the slope is −(x_{k-1}+x_k). For every E_k inside (0,1), its affine extension ℓ_k is an upper supporting line for f_0 and meets the graph precisely on E_k.

For any 0<α<1, let ξ_α be the continuous piecewise affine interpolation of f_0 through the endpoints 0,1 and the points

    x_(α,k)=x_(k−1)+α(x_k−x_(k−1)), k≥1,

extended by f_0 outside [0,1]. It is concave as an interpolation of increasing points along the concave graph; slopes again in [−2,0]. It lies everywhere below f_0. For every k≥2, the only contact ξ_α=f_0 on E_k is at the interior point x_(α,k). Indeed the two neighboring chords each cross one strict corner of f_0, at x_{k-1} or at x_k, so are strictly below f_0 on the portion of E_k away from the chosen interpolation point. This includes the endpoints of E_k. The first E_1 is not used. At 1 the interpolation extends continuously because all nodes accumulate there; outside [0,1] values agree. 

Uniformly on I,

    0 ≤ f_0(x)−ξ_α(x) ≤ 4α.                              (1)

To see this, on each interval on which both are affine, the maximum is at its endpoints; possible positive maxima are at original breakpoints x_k. The next interpolation point x_(α,k+1) is at distance at most α from x_k, and both functions are 2-Lipschitz and agree at that point, so their difference there is at most 4α. Limit points and original endpoints contribute no larger value. 

For each integer m≥1 choose m consecutive E_k with k≥2, using different separated blocks for different m. For definiteness k ranges from b_m to b_m+m−1, where b_1=2 and b_(m+1)=b_m+m+1; one unused edge separates two blocks. Let I_m=[x_(b_m−1),x_(b_m+m−1)]. These are pairwise disjoint closed intervals in [0,1), with positive gaps, accumulating only at1. Label the m selected edges E_(m,k), k=1,...,m, and write e_(m,k) for their midpoints in the x coordinate.

## 3. A globally concave reference roof with prescribed separated z-blocks

Let J_m=[2−2^(−m), 2−(3/4)2^(−m)]⊂(1,2), disjoint closed intervals accumulating only at2. (The leftmost endpoint is 1.5.) In the interior of every J_m choose a nondegenerate closed base interval L_m, with midpoint c_m^z, and m distinct points z_(m,j), j=1,...,m, in the interior of J_m above (strictly larger than) L_m. Choose these all separated by positive distances; a finite evenly spaced choice within the upper half is sufficient. Let Z be the union of all base intervals and all slice points. (Its only accumulation from different blocks is at the unprescribed point 2.) For every slice z_(m,j), its distance d_(m,j) from Z\{z_(m,j)} is strictly positive: finitely many within its own block and a positive distance to other blocks. Set g(z)=−z². Choose distinct α_(m,j)∈(0,1/4) for j=1,...,m in each block so small that 4α_(m,j)<d_(m,j)². Write ξ_(m,j)=ξ_{α_(m,j)}, and x_(m,j,k) for its unique contact in E_(m,k). 

We construct a concave function f on the symmetric rectangle D=[−2,2]×[−3,3] in the (x,z) variables, with prescribed roof slices

    f(x,z)=M+f_0(x)+g(z)      when z∈L_m for any m,
    f(x,z_(m,j))=M+ξ_(m,j)(x)+g(z_(m,j)).                 (2)

Take M=100. Define f on all R² as the infimum of the following affine functions (then restrict to D):

* for each z_0 in any L_m and every affine upper supporting line ℓ of f_0 with slope in [−2,0] touching somewhere in I, the plane M+ℓ(x)+g(z_0)+g'(z_0)(z−z_0);
* for each z_0=z_(m,j) and every affine upper supporting line ℓ of ξ_(m,j) with slope in [−2,0] touching somewhere in I, the plane M+ℓ(x)+g(z_0)+g'(z_0)(z−z_0).

Such support lines exist at every x∈I, including endpoints, by the slopes of the concave profiles and their linear extensions. All plane slopes and intercepts are bounded uniformly: x slopes in [−2,0], z slopes in [−4,0], profile values in [−3,0] at contact points in I and z_0∈[1,2]. Thus f is finite globally, concave (infimum of affine functions), and Lipschitz. On D every plane is at least M−15 because its supporting line is at least −3 there and its z tangent term z_0²−2 z_0 z is at least −12. Using any base support also gives a uniform finite upper bound (e.g. M+20) on D. 

We verify (2) exactly. Every base plane dominates the desired profiles at every prescribed z because ℓ≥f_0≥ξ_(m,j) and the quadratic tangent lies above g. For a plane from slice z_0=z_(m,j), its x-line satisfies ℓ≥ξ_(m,j)≥f_0−4α_(m,j) by (1). At every other prescribed z, the quadratic tangent excess is precisely (z−z_0)²≥d_(m,j)²>4α_(m,j), so this plane lies above all other desired roof slices. At its own z_0 its x-line dominates exactly that prescribed profile. Finally at any prescribed (x,z), one of its own support planes attains the prescribed value, proving equality of the infimum at each such point.

For any real c∈[−30,30], define the reference body

    R_c = {(x,y,z): (x,z)∈D,
                 −f(−x,−z)+c ≤ y ≤ f(x,z)−c}.             (3)

This is compact convex, centrally symmetric by reflection of all coordinates, full-dimensional (roof at least55 throughout D, reflected floor at most−55). These are auxiliary bodies, not yet strictly convex. They vary continuously in Hausdorff distance with c: the vertical intervals at identical (x,z) have endpoints Lipschitz in c and remain nonempty, so d_H(R_c,R_c')≤|c−c'|.

For every E_(m,k), every z_i in the interior of L_m, its roof face in R_c exposed by the base plane

    y=M−c+ℓ_k(x)+g(z_i)+g'(z_i)(z−z_i)

is exactly the segment

    F_(ik,c)={(x,M−c+f_0(x)+g(z_i),z_i): x∈E_(m,k)}.       (4)

The plane is a supporting upper plane by construction. At z=z_i, equality means f_0=ℓ_k, precisely on that edge by strict adjacent slopes. At any z≠z_i, choose another base z_0 in L_m strictly closer to z than z_i is (possible since z_i interior), with the same ℓ_k; the corresponding plane has strictly smaller value by the quadratic tangent excess formula. Hence no tie at any other z, including points outside the prescribed slices or on the sides of D. This establishes the exact entire exposed face.

## 4. A finite reference arrangement in each block, uniform in c

Fix m. Write z_0=c_m^z and choose r_i>0 distinct and sufficiently small for i=1,...,m, with z_i=z_0+r_i in the interior of L_m. All smallness choices below depend on m but will be independent of c. Define three families of translations of R_c by centers

    a_i=(0,−2g(z_i),−2r_i),
    d_k(c)=(2 e_(m,k), 2(M−c+f_0(e_(m,k))), 2 z_0),
    b_j=(0,−g(z_(m,j))−g(z_0)+δ_m, z_0−z_(m,j)),

where δ_m>0 will be small. Write A_i(c)=R_c+a_i, C_k(c)=R_c+d_k(c), and B_j(c)=R_c+b_j. By construction d_k(c)−a_i is twice the midpoint of (4). For any origin-symmetric convex body R with an exposed segment F having midpoint p, the intersection R∩(R+2p) is exactly F: the two bodies are on opposite sides of the supporting plane at p by symmetry, so intersection contained F; each v∈F has 2p−v∈F⊂R, hence v∈R+2p as well. Thus we have the exact tangent intersection

    A_i(c)∩C_k(c) =
       {(x,Y_(ik,c)(x),z_0−r_i): x∈E_(m,k)},
    Y_(ik,c)(x)=M−c+f_0(x)−g(z_i).                        (5)

Choose open subintervals U_(m,j,k) strictly inside E_(m,k) containing x_(m,j,k), pairwise disjoint for different j at each k (the contacts are distinct). By Section2, f_0−ξ_(m,j) is positive on the compact complement E_(m,k)\U_(m,j,k). Let η_m>0 be the minimum of these finitely many positive minima. Choose 0<δ_m<min(1,η_m/4). At r_i=0 the difference between B_j's roof evaluated along the reference contact strip and its y-coordinate is exactly ξ_(m,j)(x)−f_0(x)+δ_m (by (2)), independent of c. For nonzero r_i, relative z of the B_j roof evaluation is z_(m,j)−r_i; by uniform Lipschitz continuity of f and g on D, choose all r_i distinct positive, with 2r_i<min_j(z_(m,j)−z_0), so small that this difference changes by at most δ_m/2, uniformly over all chosen edges x, i,j,k. Also ensure z_(m,j)−r_i∈J_m, as base and slices chosen strictly inside those intervals. Then the B_j roof lies strictly above the strip at x_(m,j,k) by ≥δ_m/2, whereas everywhere outside U_(m,j,k) it lies strictly below. The B_j floor is far below every strip (f−c≥55 globally, |b_j^y|≤9, while Y≥M−30−3), uniformly in c. Thus

    A_i(c)∩B_j(c)∩C_k(c) ≠ ∅

and every point of this intersection has x∈U_(m,j,k). Indeed the point of (5) with x=x_(m,j,k) is a witness strictly between B_j's roof and floor. This establishes the following exclusions for every c∈[−30,30]:

* no additional A_i' intersects a rainbow triple, since (5) for A_i' and C_k has different z;
* no additional C_k' intersects it, since (5) for A_i and C_k' has a distinct E interval, disjoint or meeting E_(m,k) only at an endpoint, and U lies strictly inside the chosen interval;
* no additional B_j' intersects it, since its own neighborhood U_(m,j',k) is disjoint.

In other words every rainbow triple is nonempty and no four-body intersection containing one exists. This proof works for every c in the compact interval with all r_i,δ_m,U chosen independently of c.

Now allow translating every C_k(c) a small common amount down in y (retain x,z), leaving A_i(c),B_j(c) unchanged. There is a positive τ_m such that every forbidden quadruple above remains empty for every c∈[−30,30] and every vertical shift size ≤τ_m. To prove this uniform margin, if shifts→0 and c_l in compact interval gave any forbidden quadruple intersection along a sequence, pass to a subsequence with fixed quadruple (finitely many), c_l→c_*, and its witness points converging in a fixed large bounded region (all reference bodies/translations uniformly bounded). Hausdorff continuity of R_c and continuity of the center translations would give a common point of that forbidden quadruple at c_*, shift0, contradiction. Choose

    0<ε_m< min(τ_m/4, δ_m/8, 1/100).                     (6)

All these choices precede the construction of the single strictly convex body below. In particular no circular dependence on a later affine tangent intercept occurs.

## 5. One strictly convex perturbation, with independently small residual on every block

We now construct a fixed C² strictly convex function ψ on R², separable in x,z, with its affine tangent residual arbitrarily small on every I_m×J_m. Let ψ(x,z)=ψ_x(x)+ψ_z(z), choose continuous functions h_x,h_z:R→[0,1] positive except at the respective accumulation points1,2, with

    h_x ≤ ε_m/10 on I_m,   h_z ≤ ε_m/10 on J_m for all m.

For example take h_x(t)=min(1,|t−1|, inf_m(ε_m/10+dist(t,I_m))) and the analogous formula using 2,J_m for h_z. Each is 1-Lipschitz (infimum of uniformly Lipschitz functions, all finite), zero at its accumulation point, and positive at every other point because all but finitely many intervals lie near their respective accumulation point away from that point, and remaining finitely many terms have positive constants. They have exactly the required upper bounds. Integrate twice with ψ_x(0)=ψ_x'(0)=0, ψ_x''=h_x, and likewise for z. Both are C² strictly convex because their second derivatives are positive on every interval except possibly a single point (derivative strictly increasing). Thus ψ is strictly convex on R². Moreover 0≤ψ_x(t)≤t²/2, |ψ'_x(t)|≤|t| and the same for z, by h∈[0,1]. 

For each m choose a point (x_m,z_m) in I_m×J_m, and write the tangent affine function of ψ there as

    L_m(x,z)=p_m x+q_m z+c_m.

(No confusion with base interval notation L_m in Section3: here L_m(x,z) with arguments is the affine tangent.) Write R_m(x,z)=ψ(x,z)−L_m(x,z). Convexity gives R_m≥0 globally. Since (x_m,z_m)∈[0,1]×[1,2] and derivative bounds above, |p_m|≤1, |q_m|≤2 and |c_m|≤30, using c_m=ψ(x_m,z_m)−p_m x_m−q_m z_m and ψ≥0, ψ≤(x_m²+z_m²)/2. The second derivative bounds on the entire block intervals imply, by one-variable Taylor integral remainder separately in each coordinate,

    0≤R_m(x,z)≤ε_m     on I_m×J_m.                       (7)

Indeed each interval length is at most 2, each second derivative at most ε_m/10, so sum of the two half curvature × squared-length bounds is ≤4ε_m/10<ε_m. These small residuals are simultaneous for the fixed ψ.

Put f^*=f−ψ, a continuous strictly concave function. Define the fixed, final body

    K = {(x,y,z): (x,z)∈D,
                  −f^*(−x,−z)≤y≤f^*(x,z)}
          ∩ {x²/4+z²/9+y²/10^8 ≤1}.                     (8)

The second set is a centered strictly convex ellipsoid with x,z radii 2,3 and y radius10^4. K is compact, convex and origin-symmetric by the roof/floor reflection. It contains a neighborhood of0 since f(0,0)≥85, ψ(0,0)=0 and the other constraints are strict there. It is strictly convex: take any two distinct points of K and any strict convex combination. The combination lies strictly inside the ellipsoid, hence its x,z coordinates are strictly inside D. If their (x,z) coordinates differ, strict concavity of the roof and strict convexity of the reflected floor force the combined y strictly between the two bounds. If their (x,z) coincide, the y coordinates differ and strict combination again lies strictly between the bounds. By continuity all constraints are strict in either case, so the point lies in the interior of K. This gives strict convexity (no nontrivial boundary segment). Note f is not claimed smooth, so this is not a smooth-boundary statement.

For a given m, apply the linear shear 

    S_m(x,y,z)=(x,y+p_m x+q_m z,z).

It preserves central symmetry, all intersection patterns and all homology/void counts, and maps translations to translations. The upper roof of S_m K, where not clipped by the ellipsoid, is exactly

    f(x,z)−ψ(x,z)+p_m x+q_m z=f(x,z)−c_m−R_m(x,z),

and the lower floor is its reflected negative. Since R_m≥0 globally, and x,z coordinates remain in D,

    S_m K ⊂ R_{c_m}.                                    (9)

On the selected block of front coordinates I_m×J_m the upper roof is at most ε_m below the reference roof, and on the reflected block the lower floor is at most ε_m above the reference floor. These statements describe the graph inequalities before the ellipsoid clipping; we verify the ellipsoid is inactive at the witnesses below.

## 6. Strict body preserves all rainbow intersections after a tiny shift

In the sheared system fix m, and use the reference centers a_i,b_j,d_k(c_m) from Section4. For the final family replace R_{c_m} by S_m K and shift every C_k down by 4ε_m in y. Thus write A_i^*=S_m K+a_i, B_j^*=S_m K+b_j, C_k^*=S_m K+d_k(c_m)−(0,4ε_m,0). Their centers are distinct: A_i z coordinates distinct near0, B_j z coordinates distinctly negative in their block, C_k z coordinates 2z_0>0 and x coordinates distinct. The additional smallness condition 2r_i<min_j(z_(m,j)−z_0) imposed in Section4 separates the A_i and B_j z-shifts. By (9), each set is a subset of its corresponding shifted reference body. Since 4ε_m<τ_m, all forbidden quadruple intersections remain empty. Thus it remains only to prove each rainbow triple meets, despite shrinkage that has removed exact tangent segments. 

For each (i,j,k), take the reference point in (5) at x=x_(m,j,k), and lower its y coordinate by 2ε_m, i.e. set

    P_ijk=(x_(m,j,k), Y_(ik,c_m)(x_(m,j,k))−2ε_m, z_0−r_i).

In A_i^* relative coordinates, its (x,z) is (x_(m,j,k), z_i)∈I_m×J_m. Its y coordinate is 2ε_m below the reference roof and the actual graph roof is lowered by at most ε_m by (7), so it is strictly below the actual roof. The floor is far below as all roof values on D are large positive and the centered coordinates here have y near the positive roof. In C_k^* relative coordinates the (x,z) position reflected to the front block is (2e_(m,k)−x_(m,j,k), z_i), still in I_m×J_m because reflection across the selected edge's midpoint preserves that edge. The original strip was on its reference floor before shifting; after downward shift 4ε_m, the witness is 2ε_m above that floor. Its actual floor is raised by at most ε_m, leaving strict interior vertically. Its roof is far above. In B_j^* relative (x,z) the point is (x_(m,j,k), z_(m,j)−r_i)∈I_m×J_m. The unlowered reference point had roof margin ≥δ_m/2, and the residual ≤ε_m and further lowering by 2ε_m preserve strict inequality below the actual roof. The floor remains far below, by the same uniform large-M bound and (7) on front where needed (the reflected floor might have larger residual outside the block, but ψ on D is ≤(2²+3²)/2=6.5 and the affine coefficients/intercepts bounded, so its total change is at most a fixed constant far less than the available large gap). More explicitly, |p_m x+q_m z+c_m|≤2+6+30=38, so R_m≤6.5+38<45 on D; the reflected reference floor is ≤−55 and the actual floor ≤−10, whereas the B_j relative witness y is positive at least (100−30−3−9−1)>50. Similarly both opposite graph bounds in the A,C checks are far from their witnesses by these bounds. Thus all six relevant graph inequalities are strict.

We finally check ellipsoid clipping for these witnesses in each translated sheared body. The relative (x,z) coordinates in A_i,B_j are in I_m×J_m, and in C_k their negatives lie there; hence |x|≤1, |z|≤2. All relative y coordinates are bounded in absolute value by a universal constant, e.g. 300, because f_0,g,M,c_m and translations used above are uniformly bounded. Undoing S_m changes y by at most |p_m x+q_m z|≤5. Thus the ellipsoid quantity is at most 1/4+4/9+305²/10^8<1. The relative witnesses also have (x,z) strictly inside D. All constraints defining K before shear are therefore strict. Each P_ijk is in the interior of every corresponding translate, proving that the rainbow triple has nonempty interior. This verifies the strict-convexified arrangement fully, including both preserved exclusions and actual three-way intersections. Applying S_m^{-1} gives the requisite translates of the one fixed body K (not a body depending on m).

## 7. Cubic number of holes

For a finite family of compact convex bodies, the nerve has a simplex for every nonempty subfamily intersection. The union U has the homotopy type/homology of the nerve by the standard convex-set nerve theorem. One may use the compact-convex formulation exactly as in [1, Lemma7]. The union is compact and locally contractible: at a point of U take a sufficiently small ball avoiding all finitely many bodies not containing that point; intersections of each remaining body with the ball are star-shaped relative to the point, hence their union is also star-shaped. Alexander duality in the one-point compactification S³ gives the number of bounded complementary components as β₂(U), equal to β₂ of the nerve. There is one unbounded complementary component since U is bounded. 

Let W be the rational vector space spanned by the m³ distinct oriented rainbow 2-simplices of the nerve. The boundary map ∂₂ restricted to W has rank at most the number of edges, ≤binom(3m,2), so dim(ker ∂₂∩W)≥m³−binom(3m,2). No rainbow face is contained in any 3-simplex, since every four-way intersection containing one is empty. Thus every element of im ∂₃ has zero rainbow-face coordinates. In particular W∩im ∂₃={0}. All these cycles survive in H₂, so the stated bounded void lower bound follows. The upper bound β₂≤binom(3m,3)=O(m³) is also elementary, and prior [1, Corollary8]. This rank argument does not require controlling any other intersections. 

For arbitrary N let m=floor(N/3); add N−3m extra translates far outside an enclosing ball of the existing arrangement, disjoint from existing bounded complementary components, preserving all those holes. They can be chosen distinct. This gives Θ(N³) bounded holes for all sufficiently large N. Strict interiors of rainbow intersections and compact disjointness of forbidden quadruples imply that the finite arrangement is stable under sufficiently small common bounds on center perturbations (by taking minima over finitely many witnesses and using compactness for the excluded quadruples). The constructed body is fixed, centrally symmetric and strictly convex.

## 8. Priority, source, and scope

[1] B. Aronov, O. Cheong, M.G. Dobbins, X. Goaoc, *The Number of Holes in the Union of Translates of a Convex Set in Three Dimensions*, Discrete & Computational Geometry 57 (2017), arXiv1502.01779, https://arxiv.org/pdf/1502.01779 . Original nonsymmetric single-body cubic theorem, Section4 infinite front/back construction, nerve and Alexander duality Lemma7, Corollary8 upper bound. The polygonal contact arrangement and three-group combinatorial mechanism are credited.

[2] H. Edelsbrunner, J. Pach, *Maximum Betti Numbers of Čech Complexes*, arXiv2310.14801, https://arxiv.org/abs/2310.14801 ; Discrete & Computational Geometry DOI10.1007/s00454-025-00796-5. Its introduction p2 explicitly notes the centrally symmetric cubic-void problem after [1]. Public author-hosted text https://pub.ista.ac.at/~edels/Papers/2026-03-MaxBettiCech.pdf p2. No first priority on the named unconstrained-regularity problem asserted.

[3] Zixuan He, *One centrally symmetric convex body with cubic void growth under translation*, WRS-P006608-v1, December10, 2026, https://worldresearchstate.com/research/papers/WRS-P006608/v/1/ . Direct prior proof inspection identified the same parabolic base collar, reflected slab, tangent segments and maximal rainbow triangle strategy. Specifically it inserts a parabolic collar G(x,z)=γ(x)−z², uses shifted A_i, reflected back C_k supports and B_j contacts, yields m³ maximal triangles. This exact prior invalidates any claim to first symmetric cubic-void theorem. Our reference construction is transparently an alternative roof description of that prior mechanism. The proposed distinct core is the disjoint block strategy and single strict convexification with uniform compact-parameter emptiness margin, which replaces exact tangencies by interior rainbow intersections while retaining all excluded quadruples. No smoothness of the final boundary, algebraic/semialgebraic structure, or positive-curvature claim.

Direct WRS original arXiv1502.01779 and narrow queries zero but broad author search found [3], exact overlapping prior. The primary source [2] original question verified in author-hosted published PDF. Conventional indexed searches for strictly convex body cubic holes/voids under translations surfaced [1] and unrelated material, not the strict strengthening. Supplementary direct WRS over 12,447 works/12,637 versions for strictly convex cubic voids translates, strict convex norm ball cubic holes, and strictly convex centrally symmetric cubic void growth all returned zero. Independent direct inspection of full prior P006608 found only strictly convex parabolic height loss, a literal rectangular domain and planar side faces; it does not claim strict convexity of the body or robust interior rainbow intersections. Priority remains provisional. No machine verification or external expert review; two independent internal mathematical cold reviews passed. Priority remains provisional.

**End reviewed manuscript.**
