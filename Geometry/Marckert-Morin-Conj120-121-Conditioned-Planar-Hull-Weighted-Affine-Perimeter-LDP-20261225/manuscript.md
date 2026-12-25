# The planar random convex hull conditioned on any finite vertex/interior ratio: exact variational large deviations, unique maximizer, and Marckert–Morin Conjectures 1.20 and 1.21

Research manuscript, December 25, 2026. The exact preceding proof (30,513 UTF-8 bytes, SHA256 10f0782b40a2bb70fec0ee231fb7aeb87799de60ab2f035e8b2fe034f1355891) passed two independent internal mathematical cold audits documented in Marckert-Morin-Weighted-Planar-Convex-Hull-LDP-Unique-Shape-Director-Independent-Cold-Audit-20261225.md and Marckert-Morin-Conditioned-Hull-LDP-Affine-Perimeter-Independent-Taranenko2-Cold-Audit-20261225.md. This revision updates audit and prior-source documentation only. Exact named questions are those in Marckert and Morin, arXiv2510.26330v1 (October 30, 2025), §1.4, Conjectures 1.20 and 1.21. Their unanchored general-domain conjectures are distinct from their solved bi-pointed triangle theorem. We explicitly build on Bárány's 1999 convex-position probability and tangent-triangle construction, classical affine perimeter facts, and the exact triangular chain counting formula. The new argument uses a global area tilt instead of allocating the interior points among small cells, avoiding the local interior-to-boundary ratios which obstructed the source's proposed approach. No machine verification, external peer review, or settled priority asserted.

## 1. The result

Let K⊂R² be a compact convex body of area 1. Let C(K) denote the space of all nonempty compact convex subsets of K, equipped with the Hausdorff metric, including segments and points. For C∈C(K), write A(C) for area and L(C) for affine perimeter (extended affine surface area in dimension two, zero on lower-dimensional convex sets). The normalization of L is the classical one

    L(C)=∫_{∂C} κ^{1/3} ds

for a smooth strictly positively curved boundary, as in [1] and [2]. It is upper semicontinuous on C(K). Fix λ≥0 and define

    Φ_λ(C)=L(C)^3 A(C)^λ,
    M_λ(K)=max_{C∈C(K)} Φ_λ(C).

At λ=0 use A(C)^0=1, including area-zero sets; these still have zero Φ because L=0. All logarithms are natural, with log 0=−∞. The maximum is positive and finite since K contains a disk and C(K) is compact.

For n≥3 and any nonnegative integers m=m_n with m_n/n→λ, draw n+m independent uniform points in K. Let Q^K_{n,m} be the probability that their convex hull has exactly n vertices; let H̃_{n,m} be that hull and μ_{n,m} its conditional law given exactly n vertices. Define the continuous entropy term (with its endpoint convention)

    B(λ)=(1+λ)log(1+λ)−λlog λ,    B(0)=0.

**Theorem A (full logarithmic asymptotic and limit shape).**

    lim_{n→∞} (log Q^K_{n,m_n}+2n log n)/n
      = log(e²/4) + B(λ) + log M_λ(K).                    (1)

For every λ>0 the maximizer C_λ of Φ_λ is unique, without imposing uniqueness as an additional hypothesis. For λ=0 the uniqueness is Bárány's classical theorem. Under μ_{n,m_n},

    P(d_H(H̃_{n,m_n},C_λ)≥δ)≤exp(−c_δ n)

for every fixed δ>0 and all sufficiently large n (for some c_δ>0 depending on K, λ, δ, unless the event is empty, when it holds trivially). In particular the conditional hull converges in probability to C_λ.

More generally:

**Theorem B (whole-hull LDP).** The laws μ_{n,m_n} satisfy a large deviation principle on C(K), with speed n and good rate function

    I_λ(C)=log M_λ(K)−log Φ_λ(C).                        (2)

Here I_λ(C)=∞ when Φ_λ(C)=0. This means limsup n^{-1} log μ(F)≤−inf_F I_λ for each closed F, and liminf n^{-1} log μ(O)≥−inf_O I_λ for each open O. This LDP, valid for arbitrary convergent sequences m_n/n with finite λ, implies both conditional probability and logarithmic statements of [1, Conjectures 1.20 and 1.21] when m_n=floor(nλ). The uniqueness hypothesis in those conjectures is unnecessary. For λ=0, (1) and qualitative concentration are already [2, Theorems 1–2]; we credit them explicitly, not claim them new.

## 2. Exact reduction to an area tilt

Use Lebesgue measure normalized by |K|=1. Let X=(X₁,...,X_n) be n iid uniform points in K, H=conv(X), and E_n the event that all n points are vertices of H. All random points are distinct, noncollinear in triples almost surely. For a Borel subset D⊂C(K), write

    Z_{n,m}(D)= E[1_{E_n} 1_{H∈D} A(H)^m].

If n+m points have exactly n hull vertices, the identity of the unordered label set of n vertices is unique. Fix one possible such label set. Its n points must be in convex position and all other m points must lie strictly in their convex hull; boundary incidence has probability zero. Conditional on the selected n points, this last probability is exactly A(H)^m by independence and unit-area normalization. Summing the disjoint choices gives

    P(H̃_{n,m}∈D and exactly n vertices)
        = binom(n+m,n) Z_{n,m}(D),                     (3)
    μ_{n,m}(D)=Z_{n,m}(D)/Z_{n,m}(C(K)).

This identity is elementary and consistent with the weight in [1, §5.2]; the important point is to retain the whole-hull power as one factor, without splitting m among boundary triangles.

We prove the following local weighted version of Bárány's logarithmic probability estimate:

    limsup [ log Z_{n,m_n}(F)+2n log n ]/n
        ≤ log(e²/4)+log sup_{C∈F} Φ_λ(C),             (4)
    liminf [ log Z_{n,m_n}(O)+2n log n ]/n
        ≥ log(e²/4)+log sup_{C∈O} Φ_λ(C),             (5)

for closed F and open O, respectively. Empty-set suprema are zero. Equations (1) and (2) then follow by taking the whole space and applying Stirling to the binomial factor. In particular the additional factor exp(nB(λ)+o(n)) is exactly ((λ+1)^{λ+1}/λ^λ)^n for λ>0, the factor in [1, Eq. (1.24)].

## 3. Geometric and affine-perimeter preliminaries

We recall, and properly credit, the following facts from Bárány [2, §§4–5] (and the triangular formula [3]). Let u_i be a cyclic set of ℓ distinct ordered directions on the unit circle, successive gaps at most η<π/4. For any finite sample X in convex position, choose its support point y_i maximizing u_i·x (unique almost surely). Several consecutive labels may select the same point. Let Y be the set of distinct support points and k=|Y|≤ℓ. Write

    P= intersection_i {x: u_i·x≤u_i·y_i},
    J=conv(Y).

We have J⊂H⊂P. For each i, form the tangent triangle T_i bounded by the chord [y_i,y_{i+1}] and the two successive supporting lines, with area v_i. Repeated y_i=y_{i+1} gives a degenerate triangle v_i=0, and indices are cyclic. The following facts are the geometric content of [2, §5, (5.2)]:

* The nondegenerate open tangent triangles are mutually disjoint and outside the interior of J. Every nonanchor vertex of H lies in one of these triangles. This follows also from the ordered boundary of P: its successive supporting facets meeting at an intersection q_i are joined to the anchor points by their segments; P minus J (away from boundaries) is partitioned into the triangles conv(y_i,q_i,y_{i+1}). All constraints are active (each has an anchor in P). An anchor may be at a vertex where adjacent facets meet, in which case the corresponding degeneracy is harmless; intervening normals with the same anchor yield zero triangles. The case of just two distinct anchors gives the two open regions on opposite sides of their segment. The case of a single anchor is impossible for full-dimensional H and an η-net: all vertices would have to satisfy u_i·(x−y)≤0 for every i, forcing x=y.
* In each triangle, conditional on its assigned p_i sample vertices, those vertices must, together with its two anchors, form a convex chain in that triangle. Conversely when each triangle is nondegenerate and all sampled interior points of each form such a chain, the concatenation of the chains and anchors is in convex position: the chain's successive outward supporting directions lie between its two support normals, each successive pair of chains is separated by the common support line through its anchor, and all exterior turning angles have the same sign. For definiteness, this can be checked using the directed edge angles: inside the wedge triangle a convex chain from y_i to y_{i+1} has first through last directed edge angles in the closed interval of the two positive tangents of the supporting lines; the intervals are cyclically consecutive and any endpoint equality occurs only on an edge, an event of Lebesgue measure zero. Thus all edge angles strictly increase cyclically and give a strictly convex polygon, as in the standard triangular-chain decomposition in [2].
* The exact uniform chain probability for p iid points in any nondegenerate triangle with two prescribed vertices is

    t_p=2^p/[p!(p+1)!],    p≥0.                        (6)

This is [2, Eq. (5.3)] from Bárány–Rote–Steiger–Zhang [3]; we use t_0=1, and ignore zero-area triangles unless p=0.

For the upper bound we may integrate over the entire tangent triangles even when they extend outside K. The same geometry works for arbitrary compact K, not only polygonal K: P depends on the sample's support lines, and enlarging from T_i∩K to T_i only increases the unnormalized measure. We do not assume that samples in that enlarged space remain in K.

A further fact from [2, §4, (4.6), (4.10)] is crucial. Replace each chord [y_i,y_{i+1}] by its maximal-affine-length parabola arc inside T_i, tangent to the two support lines at the endpoints. The arcs, with degenerate arcs replaced by straight segments or points, concatenate to a convex body M=M(Y,u) satisfying

    J⊂M⊂P,       L(M)=2Σ_{i=1}^ℓ v_i^{1/3}.          (7)

Indeed the parabolic arc contributes exactly 2v_i^{1/3} to affine length. Convexity of the concatenation follows from the ordered turning angles, just as for the chains above, and corners or straight segments contribute zero. This is exactly Bárány's parabolic replacement used in the proof of (4.10); we do not claim this affine construction as new. For an actual noncollinear sample and sufficiently fine grid the body M may be taken full-dimensional: if J is a segment and P nondegenerate, at least one cap triangle has positive area, hence a nondegenerate parabola cap. In any degenerate case (7) retains the natural zero affine perimeter.

We record an explicit uniform proximity estimate that permits the area tilt to be controlled. Translate coordinates so K⊂RB for some fixed R>0 and B the unit disk. For any nonempty H⊂K, the nearest mesh direction to the radial direction of x∈P implies ||x||≤R/cos η. For any unit u choose u_i with ||u−u_i||≤η. Since the support functions of H and J agree at u_i, and both H,J lie in RB, we obtain

    h_J(u) ≥ h_H(u)−2Rη.

Similarly h_P(u)≤h_H(u)+(R+R/cos η)η, because h_P(u_i)≤h_H(u_i) and h_P is R/cos η-Lipschitz on the unit circle. Thus P,J are each within O_K(η) in Hausdorff distance of H, uniformly over every X and n. Since M lies between J and P, we have

    d_H(M,H)≤ c_K η.                                 (8)

All convex sets involved lie in 2RB when η<π/4. Area is uniformly continuous on the compact space of nonempty convex subsets of 2RB; alternatively the Steiner formula gives a Lipschitz modulus with constant depending on R. Consequently there is ω(η)→0 (depending only on K) with

    |A(M)−A(H)|≤ω(η).                                (9)

We may increase ω(η) to a strictly positive modulus, tending to zero. Also d_H(M,K) is not needed; (8) ensures M⊂K+c_Kη B. These estimates remain valid for skinny or degenerate J; no fixed lower inradius assumption on H is imposed.

Two more standard facts on planar affine perimeter, used below, are:

(i) For a smooth strictly positively curved convex body S, sampling supporting directions on increasingly fine meshes gives

    L(S)=lim_{η→0} 2Σ |T_i(S)|^{1/3},                (10)

where the anchors are the unique support points. This is [2, Eqs. (4.1)–(4.2)], since the maximum chord length tends to zero by continuity.

(ii) Every C∈C(K) with L(C)>0 can be approximated in Hausdorff distance by smooth strictly positively curved bodies S⊂int K with L(S)→L(C). Here is a proof tailored to our needed lower semicontinuity along this approximation (general L is only upper semicontinuous). Put 0∈int K by a coordinate translation. First replace C by (1−ε)C, which lies strictly inside K; the positive separation follows from convexity and a disk rB⊂K, since (1−ε)C+εrB⊂K. Its affine perimeter scales by (1−ε)^{2/3}. For this shrunken body take the support function h on the unit circle, convolve with a smooth nonnegative periodic approximate identity of mass 1 (an average of rotated convex bodies about the origin). Add a sufficiently small positive constant to the convolved support function, corresponding to an additional small disk. The resulting support functions are smooth, converge uniformly to the original h, and their curvature measures h''+h are smooth, strictly positive. Hence they are support functions of smooth strictly positively curved plane bodies S, staying inside int K when sufficiently close. In the plane the surface-area measure is the nonnegative measure h''+h; if its absolutely continuous density is r(θ) then

    L(C)=∫₀^{2π} r(θ)^{2/3} dθ.                      (11)

This is the standard absolutely-continuous-curvature-measure expression for extended affine perimeter (Leichtweiß's formula, explicitly stated in [6, Eq. (1.4)]; the generalized curvature function there is in dimension two the density of h''+h, since the tangential generalized Hessian is one-dimensional, cf. [6, §2]. For the exact planar decomposition see also Chen–Howard–Lutwak–Yang–Zhang [7, §4, Proposition 4.2 and preceding displayed formula]. For upper semicontinuity see [4]; smooth case [2, (4.5)]). The smooth convolution density is at least r*κ (the singular measure convolves nonnegatively and the disk adds a positive constant). By monotonicity and Jensen for s↦s^{2/3},

    L(S)≥∫(r*κ)^{2/3} ≥∫ r^{2/3}.

The upper limit in this approximation is bounded by L of the limiting body by upper semicontinuity [2, §4; 4]. Shrinking by ε→0 then smoothing with sufficiently small kernels gives (ii). This also confirms volume convergence by Hausdorff continuity. L is zero on points and segments and upper semicontinuous there by the affine isoperimetric inequality bounding L³ by a constant times area.

## 4. Uniform cap allocation bound including small cells

Fix the grid (ℓ,η), held fixed as n→∞; let F be closed in C(K). Partition the integral defining Z_{n,m}(F) according to the labels selected by the ℓ normal directions (there are at most n^ℓ possible assignments). For each assignment integrate over the k distinct anchor labels in K^k, which has measure 1, dropping any extra restrictions if necessary except the existence of a possible completion with hull in F. For each such choice of anchor values all remaining p=n−k points must lie in the tangent triangles and form the chains described in Section 3. For any allocation p_i≥0 with Σp_i=p, the unnormalized volume for the ordered remaining labels is at most

    p! ∏_{i=1}^ℓ (2v_i)^{p_i}/[p_i!²(p_i+1)!].        (12)

This follows from choosing the multinomial partition and multiplying each cell's unnormalized chain volume v_i^{p_i} t_{p_i}. The point labels are continuous, so anchor and boundary ties are null. The number of allocations is ≤(p+1)^ℓ.

For arbitrary nonnegative v_i, including zero and tiny values, we use the same factorial/entropy inequality as Bárány [2, (5.4)–(5.5)]. For p_i≥1, p_i!≥(p_i/e)^{p_i}; also (p_i+1)!≥p_i!. Thus

    ∏ (2v_i)^{p_i}/[p_i!²(p_i+1)!]
       ≤ ∏ (2e³ v_i/p_i³)^{p_i}
       ≤ [2e³ (Σ v_i^{1/3})³ / p³]^p.              (13)

The middle terms with p_i=0 are interpreted as 1, and if v_i=0,p_i>0 the product is zero. The last inequality is the weighted logarithmic sum (or maximize in p_i/p, using the nonnegative weights v_i^{1/3}); it is valid even if all volume is in one triangle. If Σv_i^{1/3}=0 and p>0, the product is identically zero. There is no uniform approximation hypothesis for any local p_i or ratio. By (7) and Stirling's bound p!≤exp(O(log(p+1)))(p/e)^p, the sum over allocations is bounded by

    exp(O_ℓ(log(n+1))) [ e² L(M)^3 /(4p²)]^p,       (14)

uniformly in all permitted anchors and n>ℓ. Note n−p=k≤ℓ, so the n^ℓ choices and allocation factors and the change from 2p log p to 2n log n all have logarithm O_ℓ(log(n+1)). This shows exactly where the constant e²/4 enters.

By (8)–(9), for every actual completion having hull H∈F we have M within c_Kη of F and A(H)^m≤(A(M)+ω(η))^m. Thus the weighted cap integral is bounded by (14) times this factor, with supremum only over anchors allowing such a completion. All such M lie in

    N_η(F) = {C nonempty compact convex in 2RB :
             dist_H(C,F) ≤ c_Kη, C⊂K+c_Kη B}.

The probability integrals may be bounded by this deterministic supremum over C (no measurable choice of a completion is required: if no completion exists the contribution is zero). Set

    S_η(F)=sup_{C∈N_η(F)} L(C)^3 [A(C)+ω(η)]^λ.

L and area are uniformly bounded on this compact ambient hyperspace; A(C)+ω is bounded below by ω>0. Consequently, at fixed η the quantities L(C)^{3p/n} [A(C)+ω]^{m_n/n} converge uniformly to the displayed product as n→∞, uniformly for n−ℓ≤p≤n. This follows by uniform continuity of (x,a)↦x^a for x in a fixed compact interval including 0 and exponents a bounded away from 0, and analogous continuity on a positive compact interval for the area factor. This precaution avoids taking logarithms at zeros or dividing by vanishing L. Combining (14), the finite label and allocation overhead and Stirling, we obtain

    limsup [ e^{2log n} Z_{n,m_n}(F)^{1/n} ]
       ≤ (e²/4) S_η(F).                            (15)

Here e^{2log n}=n². If F is empty the conclusion is trivial. For nonempty F, compactness of F and surrounding hyperspace and (8) imply that as η→0 any subsequence of near-maximizers of S_η has a further Hausdorff-convergent subsequence whose limit lies in F. By upper semicontinuity of L and continuity of area, if λ>0 the limiting upper value is ≤Φ_λ(C), including area0. For λ=0 the factor (A+ω)^0=1 exactly. Therefore limsup_{η→0} S_η(F)≤sup_F Φ_λ. Taking increasingly fine grids and then logs in (15) proves (4), even when the supremum is zero.

## 5. Local lower bound at every positive affine-perimeter body

Let O be open in C(K). It suffices to prove (5) at any C∈O with Φ_λ(C)>0; if no such C exists the bound is automatic. By Section 3(ii), fix a smooth strictly positively curved S⊂int K sufficiently close to C such that S∈O, A(S) close to A(C), and L(S) close to L(C). Because O is open in the relative Hausdorff topology, all convex subsets of K sufficiently close to S remain in O. We may later take S arbitrarily close to C in all these quantities.

Take a fine ordered uniform grid of ℓ normals, with anchors z_i the distinct support points of S. Each tangent triangle has positive area v_i(S)>0: strict positive curvature means distinct anchors and noncoincident tangents on any nonzero arc, and neither anchor lies on the other's supporting line. By (8) applied to the convex body S directly (the same support-function proof), its inner anchor polygon and outer tangent polygon are arbitrarily close to S for sufficiently fine grid. In particular the outer polygon lies inside K, since the compact S⊂int K has positive distance from the complement of K.

For this fixed grid choose sufficiently small mutually disjoint open disks D_i around z_i, all inside K, such that every choice y_i∈D_i has all the following properties:

* u_i·y_i>u_i·y_j for every j≠i (true strictly at the z_i by strict convexity);
* the inner and outer polytopes J(Y),P(Y) are close enough to S that P(Y)⊂K and every H between J(Y) and P(Y) belongs to O;
* A(J(Y))≥A(S)−ε>0, and each tangent triangle has volume ≥(1−ε)v_i(S)>0.

To justify the second and third statements explicitly, z_i are a finite set with positive strict pairwise support margins, and P(z) is a bounded polygon containing S. Each support threshold changes continuously with y_i. Since S has an interior disk centered at a∈S of radius r>0, after moving a to 0 every threshold h_S(u_i)≥r; perturbations of size σ shrink or enlarge the threshold by at most σ, so

    (1−σ/r)P(z) ⊂ P(Y) ⊂ (1+σ/r)P(z).

Thus P(Y)→P(z) uniformly as σ→0. J(Y) tends uniformly to J(z) by the pointwise positions. Area is continuous, and the intersection of two fixed nonparallel lines and all triangle areas are continuous functions of y_i. This establishes every claimed property for sufficiently fine grid and then small disks, taking ε positive with A(S)−ε>0. All triangles are disjoint in their interiors, contained in P(Y)⊂K; each support line is active as above. 

Fix the first ℓ ordered labels to lie one per disk D_i. The probability volume of this assignment is d=∏|D_i|>0 independent of n. Put p=n−ℓ. For the remaining p labels allocate exactly p_i in each open tangent triangle, forming one convex chain there with its two anchors. By (6) and the geometric concatenation from Section 3, this guarantees all n points are in convex position, and the hull H satisfies J(Y)⊂H⊂P(Y), hence H∈O. Its area is at least A(S)−ε. For any allocation we obtain the lower bound

    Z_{n,m_n}(O)≥ d [A(S)−ε]^{m_n} p!
         ∏ [ (2(1−ε)v_i(S))^{p_i}/(p_i!²(p_i+1)!) ].
                                                                  (16)

The use of fixed anchor labels is deliberate: we need no additional counting factor from choosing them, and its absence has no effect on the exponential constant since ℓ is fixed before n→∞.

Choose p_i/p→w_i=v_i(S)^{1/3}/Σv_j(S)^{1/3} by rounding, so every w_i>0. For fixed ℓ and these positive masses, ordinary Stirling gives

    lim (log(p!∏ (2v_i(S))^{p_i}/
             [p_i!²(p_i+1)!]) +2n log n)/n
      = 2+log2 +3log Σv_i(S)^{1/3}
      = log((e²/4)[2Σ v_i(S)^{1/3}]³).            (17)

For clarity, log p! yields p log p−p, the denominator yields 3Σ(p_i log p_i−p_i)+o(n), and the area numerators yield Σp_i log(2v_i); substituting p_i/p→w_i cancels the allocation entropy via Σw_i(log v_i−3log w_i)=3logΣv_i^{1/3}. The p+1 factorial difference, fixed ℓ and p=n−ℓ all contribute o(n) after adding 2n log n. Therefore (16) implies

    liminf (log Z_{n,m_n}(O)+2n log n)/n
      ≥ log((e²/4)[2Σv_i(S)^{1/3}]³)
        + log(1−ε) + λ log(A(S)−ε).               (18)

We may take the grid as fine as necessary, then disks arbitrarily small, thereby taking ε→0 while preserving all containment and area margins; relation (10) gives the limit L(S). Finally let the smooth inner approximate S approach the original C using Section 3(ii), giving

    liminf ... ≥ log(e²/4)+log L(C)^3+λ log A(C).

Taking the supremum over such C∈O establishes (5).

Notice that no estimate about a local density m_i/p_i of interior points in the triangles was needed. All m points are integrated out at the start, and area enters only via the compact proximity bounds or the inner anchor polygon. This directly avoids the obstruction in [1, Section 5.2].

## 6. Uniqueness of the tilted affine-perimeter maximizer

The source [1, Lemma 1.16] already proves existence, describes the equal-area maximizer case and symmetries, and has explicit regular-polygon and disk results. We strengthen its partial uniqueness analysis as follows. Let C,D∈C(K) both maximize Φ_λ for λ>0; both have positive area and affine perimeter. For 0<t<1 define E=(1−t)C+tD, a compact convex subset of K by convexity of K.

In dimension two the surface area/curvature measures are Minkowski additive: the distribution h''+h depends linearly on the support function h, and h_E=(1−t)h_C+t h_D. Their absolutely continuous densities satisfy r_E=(1−t)r_C+t r_D almost everywhere; singular parts remain singular under addition. By (11) and concavity of s^{2/3},

    L(E)≥(1−t)L(C)+t L(D) ≥ L(C)^{1−t} L(D)^t.

The area Brunn–Minkowski inequality gives

    A(E)^{1/2} ≥ (1−t)A(C)^{1/2}+tA(D)^{1/2}
             ≥ A(C)^{(1−t)/2} A(D)^{t/2}.

Combining yields Φ_λ(E)≥Φ_λ(C)^{1−t}Φ_λ(D)^t=M_λ. Since E⊂K, equality must hold. The second inequality for A is strict unless A(C)=A(D), by strict weighted arithmetic-geometric mean on positive numbers; with λ>0 any strictness would strictly increase the product. Thus the maximizers have equal area and equal L. Equality in Brunn–Minkowski for two plane convex bodies of positive area implies they are homothetic; equal area makes them translates.

If D=C+v for v≠0, convexity of K gives C+[0,v]=conv(C∪D)⊂K. Its area is strictly larger than A(C), in fact A(C+[0,v])=A(C)+||v||·width_{v^⊥}(C) by slicing along lines parallel to v, positive because C has interior. Its affine perimeter is unchanged: the segment [0,v] has curvature measure h''+h concentrated in two unit normals perpendicular to v (the support function max(0,u·v) is sinusoidal on its two half-circles, with derivative jumps at these two normals). Thus adding the segment changes only the singular part of h''+h, not its absolutely continuous density in (11). Hence Φ_λ(C+[0,v])>Φ_λ(C) for λ>0, contradiction. Therefore v=0 and C=D. This explicitly handles the translation case, not merely unequal shapes. Existence was already shown in Section 1 by compactness.

At λ=0, uniqueness of maximal affine perimeter is the separate classical result in Bárány [5, Theorem 1] (not furnished by the above segment argument because the area factor is absent). It is also the maximizer used in [2, Theorem 2]. We do not repropose it as new.

## 7. Consequences, including exponential concentration

Equations (4)–(5) with the whole compact hyperspace give exact limit \mathbb E[1_{E_n}A(H)^m]^{1/n} n²→(e²/4)M_λ. In (3), Stirling gives n^{-1} log binom(n+m_n,n)→B(λ) including λ=0 (interpret 0 log0=0; if m_n=0 some n the formula is unchanged). This proves (1) and the exact constant of the source's Eq. (1.24). The source's probability law is the full n+m sample hull, not just the hull of an arbitrary n-subset; (3) proves that their conditional laws agree with the normalized area tilt under the specified vertex-count event. 

Subtracting the whole-space limit from (4)–(5) gives the closed/open bounds for μ, exactly (2). The rate function is lower semicontinuous because Φ is upper semicontinuous with nonnegative values; on the compact space it is good. For any fixed δ>0 the closed subset of hulls with Hausdorff distance at least δ from C_λ has maximum Φ strictly less than M_λ (or is empty), by uniqueness and compactness. This produces a strictly negative upper exponential rate for that event, hence a positive c_δ and eventual exponential convergence as asserted. The finite λ≥0 sequence scope requires no second-order estimate or smoothness of K. No limit of vertex parameterizations, boundary empirical measure, finite-n extremal probability, or universality in d≥3 is asserted.

## 8. Exact source and priority

[1] J.-F. Marckert, L. Morin, Conditioning random points by the number of vertices of their convex hull: the bi-pointed case, arXiv2510.26330v1, October 30, 2025, https://arxiv.org/abs/2510.26330 . Exact PDF https://arxiv.org/pdf/2510.26330v1 . The named Conjectures 1.20 and 1.21 in §1.4, Eq. (1.24) (PDF p11, counting from p1), ask the logarithmic equivalent and conditional Hausdorff convergence for every compact convex K of area 1, with λ>0 and unique optimizer of their functional. The paper's positive bi-pointed triangle results and explicit hyperbolic curves are prior and not claimed here. Lemma 1.16 already establishes existence, equal-area comparison and symmetry of maximizers. §5.2 explains the difficulty of unbounded local interior/vertex ratios. We directly credit this source and give both global conclusions plus uniqueness and whole-hull conditional LDP.

[2] I. Bárány, Sylvester's question: The probability that n points are in convex position, Annals of Probability 27 (1999), 2020–2034, DOI10.1214/aop/1022874826, https://projecteuclid.org/journals/annals-of-probability/volume-27/issue-4/Sylvesters-Question--The-Probability-That-n-Points-are-in/10.1214/aop/1022874826.pdf . The exact λ=0 probability and conditional shape theorems, Eq. (4.1) affine perimeter, Eq. (4.6) maximal parabolic arc, Eq. (4.10) parabolic replacement M with length 2Σ v_i^{1/3}, and §5 Eqs. (5.2)–(5.5), (5.7) support-chain decomposition and factorial allocation estimates are the central prior technique. We extend that argument by controlling the area tilt globally and proving local weighted exponential upper/lower bounds. No first claim for these classical geometric identities.

[3] I. Bárány, G. Rote, W. Steiger, C.-H. Zhang, A central limit theorem for convex chains in the square, Discrete & Computational Geometry 23 (2000), 35–50. The exact bi-pointed triangle formula (6) is already credited in [2, Eq. (5.3)] and restated explicitly by [1] (and further discussed in their other floor paper). 

[4] E. Lutwak, Extended affine surface area, Advances in Mathematics 85 (1991), 39–68. Extended affine perimeter as the 2/3-density integral with respect to spherical surface area measure in the plane; upper semicontinuity. Standard support-function curvature measure h''+h, Minkowski linearity in the plane, and Brunn–Minkowski equality are classical.

[5] I. Bárány, Affine perimeter and limit shape, Journal für die reine und angewandte Mathematik 484 (1997), 71–84. Classical uniqueness of maximal affine perimeter among convex subsets of K, λ=0.

[6] Y. Zhao, On L_p affine surface area and curvature measures, https://archive.ymsc.tsinghua.edu.cn/pacm_download/240/8588-On_Lp_affine_surface_area_and_curvature_measure.pdf , Eq. (1.4) (Leichtweiß formula) and §2 generalized curvature function. Formula (11) is its planar instance.

[7] W. Chen, R. Howard, E. Lutwak, D. Yang, G. Zhang, A Generalized Affine Isoperimetric Inequality, arXiv:math/0402083v2, https://arxiv.org/abs/math/0402083 . §4 Proposition 4.2 and preceding formula give the exact planar density and affine perimeter decomposition used in (11).

Direct WRS 12,447-work catalog exact source ID 2510.26330 and both supplemental queries conditioned number vertices convex hull affine perimeter area weighted LDP and Marckert Morin convex hull fixed interior boundary ratio returned zero. The original source alone, its open problem tracker, and unrelated expository results surfaced in conventional searches of its exact conjecture number, author names and title; no matching resolution found. The exact source arXiv page still lists only v1. An adjacent earlier source 2411.08456 (fixed floor) has a direct He prior P008543-v1 for a finite trapezoid disproof and no overlap with the present conditioned unanchored asymptotic. A broadened author-name search found only the earlier separate fixed-floor P008543, not this source; additional WRS queries Bárány affine perimeter conditioned hull and conditioned convex position area tilt returned zero. Direct Left to Solve registry reports exact 2510.26330 not in catalog, and indexed EvidencePress/Hexagon/Diderot queries found only the source and open-problem tracker, no matching proof. Search coverage is provisional, not a universal priority certification.

**End reviewed manuscript.**
