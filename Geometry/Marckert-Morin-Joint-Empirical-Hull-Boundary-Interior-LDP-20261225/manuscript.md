# Joint large deviations of the hull, boundary-point empirical measure and interior-point empirical measure in planar conditioned random convex hulls

Candidate continuation, December 25, 2026. Builds on the independently internally reviewed finite-ratio hull LDP [2], specifically its exact area-tilt identity, tangent-triangle count and normalization. Independent cold audits and final priority pending. The Dreamer next-stage research suggestion identified the useful retained allocation-entropy factor and weighted affine-curvature passage; this manuscript develops them into an explicit full joint large deviation theorem, rather than merely a limiting empirical-shape sketch.

## 1. Statement and prior scope

Let K⊂R² be an arbitrary compact convex body of area one. Let C(K) be the compact Hausdorff space of nonempty compact convex subsets of K, including lower-dimensional ones. For each n≥3 and integer m=m_n≥1 sample n+m independent uniform K-points, conditioned on the event that their convex hull H has exactly n vertices. Almost surely on this event the points are distinct, no three are collinear, and each point is either a vertex or strictly inside H.

Write

    B_n = n^{-1} sum_{x vertex of H in the sample} δ_x,
    J_m = m^{-1} sum_{y strictly interior sample point} δ_y.

These are probability measures on K, endowed with the weak topology. For every vertex x also choose, by any fixed Borel rule, an outward unit supporting normal u_x of the polygon at x. One concrete rule is the midpoint angle in its normal cone, equivalently the normalized sum of the two outward normals of its incident edges; for a nondegenerate convex polygon vertex the sum is nonzero. Define the normal empirical measure

    N_n = n^{-1} sum_{x vertex} δ_{u_x}

on the unit circle S¹. The theorem below is independent of the particular supporting-normal rule; it suffices that it is measurable on the unordered configurations (or is given by the canonical rule just described).

For positive-area C∈C(K), let h_C be its support function on S¹. Its curvature/surface area measure is the nonnegative distribution h_C''+h_C. Write its Lebesgue decomposition as r_C(θ)dθ plus a singular measure. Define the unnormalized affine arclength in normal coordinates

    ρ_C(dθ)=r_C(θ)^{2/3}dθ,
    L(C)=ρ_C(S¹).

For lower-dimensional C put ρ_C=0 and L(C)=0; these agree with the standard extended affine perimeter convention. This is precisely the planar affine perimeter normalization in [2, Eq. (11)] and classical Leichtweiß formula [3]. For L(C)>0, put α_C=ρ_C/L(C), a probability on normals. The affine arclength probability on spatial boundary is

    β_C = (x_C)_# α_C,

where x_C(u) is the unique supporting point whenever the support face in direction u is a singleton. At exceptional u choose any measurable point in that face. The exceptional directions have zero α_C mass: each nonsingleton face is a positive-length boundary segment, and distinct such faces have disjoint relative interiors, so there are at most countably many (total boundary length finite). The measure α_C is absolutely continuous on S¹. The map x_C can for example be chosen as the midpoint of the support segment in other directions; the usual Borel selection also follows from closedness of the support-point relation. Thus β_C is well-defined independently of the exceptional choice and equals normalized classical affine arclength for smooth positively curved C. Write A(C)=|C| and U_C=Leb|_C/A(C) when A(C)>0.

For two probability measures P,Q, let D(P||Q) denote relative entropy (infinite unless P≪Q). It is convenient also to use entropy relative to a finite nonnegative reference measure σ:

    E(P||σ) = D(P||σ/σ(X)) − log σ(X)                   (1)

if σ(X)>0, and +∞ if σ=0. Equivalently E(P||σ)=∫log(dP/dσ)dP when P≪σ. We use the standard variational expression on a compact metric space X,

    E(P||σ)=sup_{f∈C(X)} [∫ f dP − log ∫e^f dσ].         (2)

This follows from the probability relative entropy variational formula and normalization; zero references and singular cases take their extended-real meanings. For a finite partition, the analogous finite-measure entropy uses the sum of mass ratios, with the usual conventions. It is bounded above by full entropy by the log-sum inequality (or restricting measurable tests to partition-constant functions in the variational formula).

Let λ∈(0,∞), and suppose m_n/n→λ. From [2] put

    Mλ=max_{C∈C(K)} L(C)^3 A(C)^λ,

a positive finite number, and let Cλ be its unique maximizing body.

**Theorem 1 (full joint normal-coordinate LDP).** Under the conditional law described above, the triples (H,N_n,J_m) satisfy a large deviation principle on C(K)×P(S¹)×P(K), at speed n, with good rate

    I^normal_λ(C,ν,ξ)
       = log Mλ + 3 E(ν||ρ_C) + λ E(ξ||Leb|_C).          (3)

In the finite-rate case this is equivalently

    log Mλ − log[L(C)^3 A(C)^λ]
       + 3 D(ν||α_C) + λ D(ξ||U_C).                     (4)

The rate is +∞ when L(C)=0 or A(C)=0, or when either entropy is infinite.

**Theorem 2 (full joint spatial LDP).** The triples (H,B_n,J_m) satisfy a large deviation principle on C(K)×P(K)² at speed n with good rate

    I^space_λ(C,μ,ξ)
       = log Mλ − log[L(C)^3 A(C)^λ]
         + 3 D(μ||β_C) + λ D(ξ||U_C),                   (5)

using the same zero-reference and infinite-entropy conventions.

In particular (Cλ,β_Cλ,U_Cλ) is the unique zero of (5), and every fixed weak/Hausdorff deviation has probability at most exp(−c n) for all sufficiently large n. This proves exponential simultaneous empirical convergence of boundary and interior sample points, for all planar K without smoothness assumptions, and for every positive finite limiting ratio.

**Theorem 3 (diverging-ratio endpoint).** If instead m_n/n→∞ with n→∞, the pairs (H,J_m) satisfy a large deviation principle at speed m with good rate

    I_∞(C,ξ)=E(ξ||Leb|_C)                               (6)

on C(K)×P(K). In particular the hull alone has rate −log A(C) (∞ if area zero), its unique limiting body is the whole K, and the interior empirical measure converges to uniform area on K, with exponential concentration at speed m. No limiting vertex-normal or spatial boundary measure at this endpoint is asserted.

Source [1] Marckert–Morin arXiv2510.26330v1 explicitly establishes the two empirical laws in its bi-pointed triangle model (Theorem 1.3 and Remark 1.5) and whole-triangle convergence for a diverging interior ratio (Theorem 1.4(ii)). Those are prior, as is conditional iid uniformity of interior points given the vertices stated there. Our new candidate scope is the *unanchored arbitrary-container* full joint LDP and the diverging-ratio speed-m joint rate. We do not claim a first empirical-measure convergence result in the anchored or unweighted models, nor a new hull-only finite-ratio result (the dependency [2] already established it).

## 2. A weighted upper semicontinuity lemma

The key strengthening of ordinary affine perimeter upper semicontinuity is local in the normal angle.

**Lemma 1.** If planar convex sets C_i in a fixed bounded ball converge in Hausdorff distance to C (possibly degenerate), then for every nonnegative continuous g on S¹,

    limsup_i ∫g dρ_Ci ≤ ∫g dρ_C.                        (7)

Furthermore if L(C_i)→L(C), then ρ_Ci⇒ρ_C weakly.

**Proof.** The support functions converge uniformly, hence the nonnegative distributions h_Ci''+h_Ci converge weakly as finite measures to h_C''+h_C. Their total masses are uniformly bounded: in the plane these are perimeters with standard extension to degenerate bodies, or directly their integrals equal ∫h_Ci and the supports are uniformly bounded above. For a segment the surface area measure is purely atomic (two opposite perpendicular normals); a point has zero measure. Thus r_C=0 in these cases, consistent with our convention.

Set q=2/3. Let κ_δ≥0 be a smooth even periodic approximate identity of mass one supported within angular distance δ of zero. Write σ_i=h_Ci''+h_Ci. Jensen's inequality for the concave function t^q and the nonnegative singular part give pointwise

    (σ_i*κ_δ)^q ≥ (r_Ci*κ_δ)^q ≥ (r_Ci^q)*κ_δ.

Multiply by g≥0 and integrate. Since κ is even, the last term integrates against g*κ_δ. Hence

    ∫g dρ_Ci ≤ ∫g (σ_i*κ_δ)^q dθ
                 + ||g−g*κ_δ||∞ L(C_i).                (8)

The total L(C_i) is uniformly bounded by Hölder,
L(C_i)≤(2π)^{1−q}σ_i(S¹)^q. At fixed δ, convolution σ_i*κ_δ tends uniformly to σ*κ_δ: weak convergence gives pointwise convergence, and common mass bound plus uniform continuity of the fixed smooth kernel gives equicontinuity. Thus pass to limsup in (8). Then let δ→0. By Lebesgue differentiation of finite measures, the density σ*κ_δ tends almost everywhere to r_C (one may take the usual rescaled bounded kernels, so differentiation applies to both ac and singular parts). Its qth powers are uniformly integrable since for every measurable set E,

    ∫_E (σ*κ_δ)^q ≤ |E|^{1−q} σ(S¹)^q.

Hence the qth powers converge in L¹ by Vitali, and the right side of (8) tends to ∫g r_C^q. This proves (7). If total masses converge, apply (7) to both g and a constant minus g (taking the constant at least sup g), giving convergence for nonnegative continuous g, and therefore all continuous tests. ∎

The entropy sum in (3) is lower semicontinuous jointly in (C,ν,ξ): for any fixed f∈C(S¹), (7) applied to e^f makes ∫e^f dρ_C upper semicontinuous, so ∫f dν−log∫e^f dρ_C is lower semicontinuous, including zero reference. Similarly Lebesgue restricted to C converges weakly whenever C_i→C: area of symmetric difference tends to zero for positive-area limit C by pointwise indicator convergence off ∂C, and for degenerate limit by volume continuity; the same result holds for all C_i. Thus the analogous test expression for ξ is continuous whenever positive reference and lower semicontinuous in the extended sense when zero. Taking supremum in (2) proves the assertion for the entropies. They are uniformly bounded below on the compact spaces because reference total masses are bounded above. So (3) is a well-defined lower semicontinuous good rate, nonnegative by (4) (each probability relative entropy is nonnegative) and uniqueness/maximality of Mλ. In particular there is no subtraction of two unrelated infinite quantities.

## 3. Exact conditional joint integral and retained cap entropy

Use the notation of [2, §§2–4]. The unordered vertex label set on the event of exactly n vertices is unique. Fix one such set and call its coordinates X_1,…,X_n, H_X their hull, E_n the event all X_i are vertices. Let Y_1,…,Y_m denote the remaining points. For events D in the triple (H,N,J) we have the unnormalized measure

    Z^joint_{n,m}(D)
       = ∫_{K^n} 1_{E_n} ∫_{H_X^m}
                    1_{(H_X,N_n(X),J_m(Y))∈D} dY dX.    (9)

All boundaries have zero sample Lebesgue probability; including closed H_X in the integral is harmless. Symmetry and disjoint labels multiply (9) by binom(n+m,n) before conditional normalization, so it cancels from the conditional probability, just as [2, Eq. (3)]. If one allowed a support-normal rule depending on arbitrary labels rather than only on the resulting sample configuration, the symmetric choice of label set could be averaged; the present canonical or other configuration-measurable rule avoids this issue. The estimates are uniform in supporting-normal choices.

For the whole space the unnormalized mass is Z_{n,m} from [2]. Thus when m/n→λ,

    lim [log Z^joint_{n,m}(whole)+2n log n]/n
         = log(e²/4)+log Mλ.                           (10)

We will prove corresponding upper and lower bounds for local neighborhoods of the joint coordinates. For that purpose recall the exact cap set-up. Fix an ordered angular grid u_i (i=1,…,ℓ) of maximal mesh η<π/4. On E_n choose distinct support anchors as in [2, §3], k≤ℓ in number; nonanchor points are partitioned among consecutive tangent triangles T_i of area v_i, with counts p_i, p=n−k, Σp_i=p. The arbitrary completion hull H lies between the anchor and tangent polygons. The parabolic replacement M is within c_Kη in Hausdorff distance of H and has

    ρ_M(Q_i)=2 v_i^{1/3}, L(M)=2∑v_i^{1/3},             (11)

where Q_i is the interval of directions between u_i and u_{i+1}; tangent parabolic arcs sweep exactly their successive normal interval, and degenerate segments/corners carry zero affine perimeter. This is the same classical construction credited in [2, §3, Eq. (7)]. At an interval endpoint no issue arises because ρ_M is absolutely continuous. Each nonanchor vertex's entire supporting normal cone is in its assigned interval Q_i. Indeed support points at the sampled grid normals are unique almost surely; between successive anchor support faces the normal cones are cyclically ordered, so any other vertex supported in that boundary chain has normals strictly between the two grid directions. This remains true when anchors repeat, and there are no nonanchor vertices in the degenerate triangles. Anchor normals are unrestricted in their cones and account for at most ℓ/n mass.

Put a_i=p_i/p and define the discrete probability and finite measure on the circle

    a^η=Σ a_i δ_{u_i},       ρ_M^η=Σ 2v_i^{1/3} δ_{u_i}. (12)

For continuous f,

    |∫f da^η−∫f dN_n| ≤ ω_f(η)+2||f||∞ ℓ/n,

where ω_f is a uniform modulus on S¹; also

    |∫f dρ_M^η−∫f dρ_M| ≤ ω_f(η)L(M).                 (13)

These estimates use the exact same sector mass (11), not spatial diameters of the cap triangles. In particular they are valid even when the body has long flat boundary segments.

For fixed anchors and allocation, the unnormalized vertex sampling volume is bounded by [2, Eq. (12)]

    p! ∏ (2v_i)^{p_i}/[p_i!²(p_i+1)!].

Let w_i=v_i^{1/3}/Σv_j^{1/3} when the sum is positive. Retaining the entropy in the same factorial estimate [2, Eq. (13)] gives

    p! ∏ (2v_i)^{p_i}/[p_i!²(p_i+1)!]
       ≤ exp(O(log(p+1))) [e² L(M)^3/(4p²)]^p
                                     exp[-3p D(a||w)]
       = exp(O(log(p+1))) [e²/(4p²)]^p
                                     exp[-3p E(a^η||ρ_M^η)].       (14)

To check the first equality of entropy exponents explicitly, replace the three factorials in each denominator by (p_i/e)^{3p_i}; omit terms with zero p_i. Taking logarithms gives Σ p_i log(v_i)−3Σp_i log p_i = p[3 logΣv_i^{1/3}−3 log p−3D(a||w)], exactly. Stirling for p! yields the stated factor and polynomial penalty. If v_i=0 with p_i>0 the integral is zero, and if all v_i=0 with p>0 it is zero. These conventions match infinite entropy; no local ratio or minimum cell-size assumption is imposed. Formula (14) is the one extra retained term relative to the hull-only proof. By the variational inequality for any fixed continuous f on S¹,

    exp[-3p E(a^η||ρ_M^η)]
       ≤ exp[-3p ∫f da^η] (∫e^f dρ_M^η)^{3p}.           (15)

## 4. Upper bound for the joint LDP, including arbitrary measures

Fix a triple (C,ν,ξ) and test functions f∈C(S¹), g∈C(K). Let U_ε be the product of sufficiently small relative neighborhoods of C in Hausdorff topology and ν,ξ in the weak topologies which enforce both d_H(H,C)<ε and ∫f dN_n≥∫f dν−ε, ∫g dJ_m≥∫g dξ−ε. For every permitted vertex configuration,

    ∫_{H_X^m} 1_{J_m in its neighborhood} dY
       ≤ exp[-m(∫g dξ−ε)] (∫_{H_X} e^g dy)^m.          (16)

This is multiplication by the exponential of the empirical test, followed by factorization of the product integral. It is an unnormalized version of the elementary entropy upper bound for iid variables and is uniform over H_X.

In bounding Z^joint(U_ε), use the anchor/triangle allocations as in [2, §4]; integrate over distinct anchor values in K^k of total mass at most 1, and bound each feasible allocation by (14)–(16). There are at most n^ℓ possible anchor-label assignments and (p+1)^ℓ allocations, as before. Feasible here means an actual completion in the indicated neighborhoods exists; if none, that contribution is zero. For each feasible choice, (13) gives ∫f da^η≥∫f dν−ε−ω_f(η)−2||f||∞ℓ/n. Further, every actual H in the event satisfies d_H(H,C)<ε, and its associated parabolic replacement M satisfies d_H(M,C)≤ε+c_Kη. The measures ρ_M^η may be bounded in (15) via (13) for e^f and the uniform L(M) bound in a fixed ambient ball. Define the deterministic suprema, with empty cases zero,

    T_f(ε,η) = sup_{d_H(D,C)≤ε+c_Kη, D in fixed ambient ball}
                    ∫e^f dρ_D + ω_{e^f}(η) L_max,
    U_g(ε) = sup_{D∈C(K), d_H(D,C)≤ε} ∫_D e^g dx.       (17)

By Lemma 1 and compactness (or its sequential form),

    limsup_{ε,η→0} T_f(ε,η) ≤ ∫e^f dρ_C,
    lim_{ε→0} U_g(ε) = ∫_C e^g dx.                       (18)

These statements remain valid if either right side is zero. For (17), if M lies outside K it is still in the fixed ambient ball by [2], so Lemma 1 applies. Its normals are defined without reference to K. For the interior integral H_X⊂K, area-restriction continuity proved after Lemma 1 applies.

At each fixed mesh η, taking n→∞ gives p/n→1 uniformly because n−p≤ℓ, and all polynomial factors have log/n→0 after accounting for p vs n in the factor p^{-2p}. Thus (14)–(17), (13), and m/n→λ imply

    limsup_n n² Z^joint(U_ε)^{1/n}
       ≤ (e²/4) exp[-3∫f dν−λ∫g dξ
                        +3ε+3ω_f(η)+λε]
                       T_f(ε,η)^3 U_g(ε)^λ.             (19)

The root formulation handles zeros automatically: at fixed mesh the exponents stay bounded away from zero (λ>0), so bounded nonnegative factors raised to converging exponents cause no problem. If a supremum is zero, the corresponding contribution is zero. Take arbitrarily fine fixed meshes, then ε→0, using (18) and the vanishing moduli. Equivalently,

    inf_{U open containing (C,ν,ξ)}
       limsup_n [log Z^joint(U)+2n log n]/n
       ≤ log(e²/4)
          −3[∫f dν−log∫e^f dρ_C]
          −λ[∫g dξ−log∫_C e^g dx].                      (20)

If either reference integral vanishes, the right side is −∞. Taking independent suprema over f,g by (2) and subtracting the normalization (10) gives the local probability upper bound −I^normal_λ(C,ν,ξ).

For completeness, compactness makes this local bound a full closed-set upper bound. For closed F in the compact triple space and any real a<inf_F I, at each point choose an open neighborhood whose limsup probability log/n ≤−a (using a strict slack smaller than the local bound). A finite subcover of compact F and the union bound give limsup ≤−a. Then a increases to the infimum, including the case of infinite infimum; if F is empty the bound is trivial. No lower bound on the regularity of limiting C or the empirical measures was needed.

## 5. Lower bound: coarse-scale allocations and simultaneous interior counting

Take a triple (C,ν,ξ) of finite rate, and a product open neighborhood O. Thus L(C),A(C)>0, ν≪ρ_C and ξ≪Leb|_C, and both entropies in (3) finite. It is enough to force our samples into O at the asserted exponential cost. We may shrink O to product neighborhoods of finitely many continuous tests of both measures, and a Hausdorff ball for the hull. Choose a coarse partition \{Q_j:j=1,…,b\} of S¹ into half-open cyclic intervals of sufficiently small diameter, and a coarse partition \{B_l:l=1,…,c\} of K by half-open small squares intersected with K (with edges assigned consistently). All interval endpoints and square boundaries have measure zero for the respective ν,ρ_C and ξ,Leb|_C. The masses of a measure on these cells determine its finitely many test integrals within an error bounded by its mass discrepancy times a test's supremum plus twice its small within-cell modulus. This elementary finite-partition estimate will ensure membership in O.

By [2, §3(ii)] choose S smooth strictly positively curved, strictly inside K, as close to C as desired in Hausdorff distance, area and affine perimeter. Its unnormalized affine measures ρ_S approach ρ_C weakly by Lemma 1, since the approximation maintains L. Therefore the positive coarse masses ρ_C(Q_j) for which ν(Q_j)>0 are approximated by positive ρ_S(Q_j); we need no lower bound for cells with ν mass zero. Similarly choose S close enough that |S∩B_l| is close to |C∩B_l|, which is positive whenever ξ(B_l)>0. These are finitely many constraints.

For this fixed smooth S choose an increasingly fine supporting normal grid containing all coarse interval endpoints, and form tangent triangles of volumes v_i(S)>0 and parabolic replacement M_S. By the support-net estimate of [2, §3] and its Eq. (10),

    d_H(M_S,S)→0,       L(M_S)→L(S).

Then ρ_M_S⇒ρ_S by Lemma 1, and for fine grids whose boundaries align with the coarse intervals its unnormalized mass on Q_j is exactly the sum of 2v_i(S)^{1/3} over fine cells i contained in Q_j. Denote L_G=2∑v_i(S)^{1/3}, w_i=2v_i(S)^{1/3}/L_G, and W_j=Σ_{i⊂Q_j} w_i. By the preceding convergence, L_G W_j→ρ_S(Q_j). These limits are justified by weak convergence because ρ_S has no point atoms on partition endpoints. No uniform pointwise curvature expansion is needed.

Set the limiting fine vertex allocations a_i by

    a_i = ν(Q_j) w_i / W_j,       i⊂Q_j.                (21)

When ν(Q_j)=0 set all corresponding a_i=0; W_j>0 for every interval here since S is positively curved and triangulation is nondegenerate. Then Σ_i a_i=1, and crucially

    D(a||w)=Σ_j ν(Q_j) log[ν(Q_j)/W_j].                 (22)

This is the exact entropy-minimizing fine allocation at fixed coarse masses. It avoids the false requirement that all entropy relative to a nonsmooth limiting body be approximated by density ratios pointwise on refined meshes.

As in [2, §5], for the fixed sufficiently fine grid choose small disjoint disks D_i about the original support anchors of S. Every such choice of anchor values makes the resulting inner/outer polygons J(Y)⊂P(Y) contained in K, close enough to S that all possible hulls between them lie in the hull-neighborhood of C and their areas in the cells B_l differ by arbitrarily little from A_l:=|C∩B_l|. This last uniform statement follows from area symmetric-difference continuity for compact convex sets near positive-area C, applied uniformly to the finite collection of cells (indeed the symmetric-difference area bounds the error for every B_l). All tangent triangle areas at perturbed anchors are ≥(1−ε')v_i(S), where ε'>0 may be made arbitrarily small by decreasing the disks. Fix the first ℓ labels one per disk and choose nonanchor counts p_i/p→a_i, p=n−ℓ, rounding to nonnegative integers with zero counts in cells whose allocation is zero. All remaining labels in each open triangle must form the usual convex chain with its two anchors. The exact chain formula [2, Eq. (6)] ensures the lower probability volume

    d_0 p! ∏ [(2(1−ε')v_i(S))^{p_i}/(p_i!²(p_i+1)!)],    (23)

where d_0=∏|D_i|>0 fixed independently of n. Every such completed hull is in E_n and in the desired hull-neighborhood, by the chain-concatenation construction of [2]. All nonanchor normals lie in their fine-grid sectors, so the coarse empirical normal masses converge to ν(Q_j) by (21), with at most ℓ/n anchor discrepancy. The chosen coarse mesh then forces N_n into the required weak neighborhood, regardless of the distribution within sectors.

Stirling for fixed grid and allocation, including cells whose mass and counts are zero, gives from (23)

    liminf [log vertex mass +2n log n]/n
       ≥ log(e²/4)+3log L_G−3D(a||w)+log(1−ε')
       = log(e²/4)
           −3 E((ν(Q_j))_j || (L_G W_j)_j)
           +log(1−ε').                                 (24)

All positive limiting masses have counts tending linearly to infinity, so ordinary Stirling applies there; terms with zero mass are fixed at zero count. Thus no uniform Stirling near an unfixed cell-size limit is needed.

For the interior part, pick integer counts q_l≥0 with Σq_l=m, q_l/m→ξ(B_l), and q_l=0 when ξ(B_l)=0. Because λ>0, m→∞. For any admissible vertex hull H, the Lebesgue sampling volume of such Y-labels in their cells is exactly

    m! ∏ |H∩B_l|^{q_l}/q_l!.                            (25)

The fixed coarse partition and counts force J_m into the required weak neighborhood. Choose all admissible H sufficiently close to C, first by approximating S then choosing the grid/disk tolerances, so that for each l with ξ(B_l)>0 we have |H∩B_l|≥A_l−ε''>0, with ε'' arbitrarily small. This is possible since all such A_l>0 and finitely many. Therefore (25) is uniformly bounded below by the same product with A_l−ε'' for these cells and the zero-count terms equal to 1. Taking logarithms by Stirling gives the uniform exponential lower bound, at scale m,

    −Σ_l ξ(B_l) log[ξ(B_l)/(A_l−ε'')] + o(1).           (26)

All cells with ξ(B_l)=0 contribute zero. Multiplying the vertex construction by this interior volume is legitimate for every such H by (9), not an assumption of independence of H from the points used to form it.

At fixed coarse partitions, take approximating S→C and then fine meshes→0 and disk tolerances→0 as needed, each fixed before n→∞. Equations (24) and (26), and ρ_S⇒ρ_C, give

    liminf_n [log Z^joint(O)+2n log n]/n
      ≥ log(e²/4)
         −3 E((ν(Q_j))_j || (ρ_C(Q_j))_j)
         −λ E((ξ(B_l))_l || (|C∩B_l|)_l)
      ≥ log(e²/4) −3 E(ν||ρ_C)−λ E(ξ||Leb|_C).          (27)

For the first inequality, any fixed desired error is achieved by a sequence of choices sufficiently close in the stated order, maintaining the original open neighborhood with strict margins; the limiting expression is reached by making those errors arbitrarily small. Entropy continuity for the coarse vectors in this passage holds on their finitely many positive target coordinates because reference masses there stay bounded away from zero; zero-target terms are identically zero. The second inequality is just finite-partition data processing for entropy. This is why it suffices to fix a coarse partition controlling the weak neighborhood rather than attempting pointwise approximation of entropy through all smooth approximations.

Subtracting (10) proves the lower bound −I for each finite-rate triple in O. Taking the supremum of those lower bounds gives the open-set LDP lower bound; when no finite-rate triple is present it is vacuous. Theorem 1 is proved.

## 6. Spatial vertex law, full LDP and equality of entropy costs

For a direction u write the supporting-face relation

    R(C)={(x,u)∈K×S¹ : x∈C, <u,x>=h_C(u)}.

If C_i→C and probability measures γ_i on K×S¹ converge weakly to γ with supp γ_i⊂R(C_i), then supp γ⊂R(C). Indeed h_Ci→h_C uniformly and distances to C_i→dist(·,C) uniformly, so the nonnegative continuous function
dist(x,C)+|<u,x>−h_C(u)| has uniformly vanishing upper bound on R(C_i) and must integrate to zero under γ. Thus the set of triples (C,μ,ν) admitting a probability coupling γ of μ and ν supported on R(C) is compact/closed, by compactness of probability laws on K×S¹ and continuity of marginals. Every empirical tuple (H,B_n,N_n) belongs to it. At finite rate I^normal_λ(C,ν,ξ), we have ν≪ρ_C. Except for the countably many directions with nonsingleton face, R(C) assigns a unique point x_C(u). Hence every such coupling forces

    μ=(x_C)_#ν.                                         (28)

In particular data processing of probability entropy gives D(μ||β_C)≤D(ν||α_C). Conversely, if μ≪β_C with density q=dμ/dβ_C, the lift

    dν(u)=q(x_C(u)) dα_C(u)                             (29)

is a probability measure with spatial pushforward μ, and D(ν||α_C)=D(μ||β_C) exactly, even extended values, by integration of q log q. Thus the minimum normal entropy cost for a prescribed spatial law is precisely its entropy relative to β_C. No injectivity of the normal map is assumed, and support-face ambiguities have zero affine normal measure.

For a closed set F of spatial triples form the closed compact set of (C,μ,ν,ξ) such that (C,μ,ξ)∈F and the coupling relation just described holds. Project onto (C,ν,ξ). This image is compact; the spatial event implies membership of the normal triple in it. Applying Theorem 1 upper bound and (28)–(29) gives the upper bound with (5): if a finite rate is present in the image its spatial cost is at most its normal cost; if none, the bound is trivially −∞. The infimum of normal cost over all such couplings is (5)'s infimum by the converse lift (29); for the upper inequality data processing alone would suffice.

For an open spatial set O and finite-rate point (C,μ,ξ) in O, choose the lift ν of (29). There exists an open neighborhood of (C,ν,ξ) in normal triple space such that every tuple satisfying the coupling relation with its empirical spatial measure belongs to O. Otherwise there would be a sequence of normal triples converging to (C,ν,ξ) with admissible spatial measures μ_i outside O; by compactness take μ_i⇒μ'. The closed relation implies (C,μ',ν) admissible, and hence μ'=μ by (28). The original spatial tuples would converge to (C,μ,ξ)∈O, contradiction. Thus Theorem 1 lower bound for this normal neighborhood gives the spatial lower bound with that point's cost from (29). Taking all finite-rate O points proves the LDP lower bound.

The rate (5) is good: it is the infimum of the good normal rate on the compact coupling relation, by (28)–(29). Sublevel sets are images of compact sets (the infimum in each nonempty finite-cost fiber is attained by lower semicontinuity and compactness, and explicitly by (29)). The zero is unique because the hull-only variational rate is zero only at Cλ, and the two probability entropies are nonnegative and zero only when the probability laws coincide. A closed set a fixed positive distance from this zero in any metric inducing the product topology has positive infimum of the rate by compactness. The LDP upper bound gives the asserted exponential concentration for sufficiently large n, adjusting the constant. This concludes Theorem 2.

## 7. Diverging ratio: a different speed and joint interior law

Assume n→∞ and m/n→∞. There is a cleaner change of measure for this regime avoiding the large n log n factor. Let P_n be the law of H under n independent uniform K-points conditioned on all being vertices, i.e. the unweighted hull law from [2] at λ=0. It satisfies the speed-n hull LDP proven there. The joint unnormalized law of (H,J_m) is now

    W_{n,m}(D)= ∫ P_n(dH) ∫_{H^m}
                        1_{(H,J_m)∈D} dY.              (30)

The normalizing mass is \(D_{n,m}=\int A(H)^m P_n(dH)\). It is at most 1 since A(K)=1. Given any 0<ε<1, choose smooth positively curved S⊂int K with area >1−ε/2 by standard support smoothing of a slight shrink of K (preserving AP is not necessary even when K has zero affine perimeter). Choose a Hausdorff neighborhood of S with A(H)>1−ε. Its P_n mass is at least exp(−C_ε n) for large n by the unweighted local LDP of [2] at S, since L(S)>0. Consequently

    0 ≥ limsup log D_{n,m}/m
      ≥ liminf log D_{n,m}/m ≥ log(1−ε),

and letting ε→0 gives log D_{n,m}/m→0.

For any (C,ξ) and test g∈C(K), restrict (30) to H close C and ∫g dJ_m close ∫g dξ. The same inequality (16) bounds it by exp[-m(∫g dξ−ε)] times \(\sup_{H\text{ close }C}(\int_H e^g)^m\), since P_n has total mass 1. Restriction-area continuity and vanishing ε give the local upper bound at speed m −[∫g dξ−log∫_C e^g]. Take the supremum of tests and normalize by D_{n,m}, obtaining −E(ξ||Leb|_C). Compactness yields the closed-set upper bound as before.

For the lower bound at any finite-rate (C,ξ) in an open product neighborhood, A(C)>0; L(C) may vanish. Choose coarse small square cells B_l to control the weak neighborhood, with boundaries null for ξ and Leb|_C. Choose smooth inner approximation S⊂int K sufficiently close to C in Hausdorff and area; this is possible for every full-dimensional C even with zero affine perimeter, and L(S)>0. Its sufficiently small Hausdorff neighborhood contained in the hull-open event consists of H near C with each positive-target cell volume \(|H∩B_l|≥|C∩B_l|−ε''>0\). Its P_n mass is at least exp(−C n) by [2]. For each such hull, the interior multinomial count construction (25)–(26), using fixed counts with frequencies ξ(B_l), gives lower mass exponent at speed m as close as desired to −E(ξ_cells||Leb|_C cells), which is at least −E(ξ||Leb|_C). The exp(−C n) hull cost is negligible because n/m→0. Normalize and take the desired errors arbitrarily small, proving the open-set lower bound. The rate (6) is good by the continuous-test variational formula and area-restriction continuity. It is nonnegative since A(C)≤1, and zero only if A(C)=1 and ξ=U_C. A compact convex subset C of K with area=1 must equal K: any strictly missing point yields a nonempty relatively open area region by convexity and nonempty interior. Thus unique zero (K,U_K). Minimizing over ξ yields the hull rate −log A(C); alternatively apply contraction to the proved joint LDP. This completes Theorem 3 including exponential concentration at the faster scale.

## References and scope of novelty screen

[1] J.-F. Marckert and M. Morin, Conditioning random points by the number of vertices of their convex hull: the bi-pointed case, arXiv2510.26330v1, October 30 2025, https://arxiv.org/html/2510.26330v1 . Exact Theorem 1.3, Remark 1.5: empirical boundary and interior weak laws for the anchored triangle; exact Theorem 1.4(ii): anchored triangle whole-container convergence at diverging ratio. Conditional independence/uniformity of interior points is explicitly used in their Remark 1.5. Their Conjectures 1.20/1.21 are general unanchored hull asymptotic and shape, addressed in companion [2]. The present manuscript goes beyond that dependency to joint empirical rate functions, not merely reasserting the source's anchored results or the finite-ratio hull-only theorem.

[2] Companion reviewed manuscript, *The planar random convex hull conditioned on any finite vertex/interior ratio: exact variational large deviations, unique maximizer, and Marckert–Morin Conjectures 1.20 and 1.21*, public version in repository commit 60787ce6ba9e7508a715e50a72cad0b82ce8f9ca, https://github.com/blakestone-x/math/tree/60787ce6ba9e7508a715e50a72cad0b82ce8f9ca/Geometry/Marckert-Morin-Conj120-121-Conditioned-Planar-Hull-Weighted-Affine-Perimeter-LDP-20261225 . Reviewed-v2 exact SHA256 9392ffcb6ee2850c04187393ca3396afc110352335f79f10425d7911b096877c, independent Director/Taranenko2 mathematical cold audits passed. We use its exact §§2–5 proof, uniqueness and whole-hull normalization. It already credits the original Bárány 1999 tangent-triangle parabolic replacement and triangular chain probabilities, and those same prior components are used here.

[3] I. Bárány, Sylvester's question: the probability that n points are in convex position, Ann. Probab. 27 (1999), 2020–2034, https://doi.org/10.1214/aop/1022874826 . The cap replacement and factorial bound are from §§4–5 of this prior paper via [2]. Its unweighted convex-position theorem and limit shape, and classical results of Bárány and collaborators for parabola chains, are not new here. For generalized affine surface measure see the exact references Leichtweiß, Chen–Howard–Lutwak–Yang–Zhang, and Schneider in [2, §3 and bibliography].

[4] Standard relative entropy variational formula, log-sum inequality, and multinomial Stirling estimates; these classical probability/convexity tools are used in (2), (14), (15), and (25)–(27), not claimed new. The precise factor 3 in the boundary entropy derives from the three factorials per allocated vertex in the exact planar tangent-triangle count, and λ in the interior entropy from the ratio of independently sampled interior points. No distributional correlation or independence assertion between vertex counts and interior empirical measures beyond the exact conditional factorization in (9) is made.

Conventional primary-source searches returned the source anchored Remark 1.5 and related unweighted convex-position work, not a matching full arbitrary-container positive-ratio joint LDP or diverging-ratio area/interior rate. The prior gate for the antecedent paper was independently screened and its original propositions credited. Specific supplemental direct WRS screen of 12,447 works returned zero for conditioned random hull empirical measure large deviations affine arclength; convex position empirical boundary entropy affine perimeter; Marckert Morin empirical vertex measure conditional; and conditioned random hull diverging ratio area large deviations. The exact source ID 2510.26330 previously also returned zero (separately from the verified primary arXiv source). Priority provisional; no external peer review or machine verification asserted.

**End candidate.**
