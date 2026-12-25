# The exact lower convex-order extremal cones: shifted planar wedges, linear subspaces and every transformed metric-projection length

Research manuscript, December 25, 2026. The exact preceding proof (31,534 UTF-8 bytes, SHA256 8087568a57bb9cf7dc02bcce43c8ce3dd352def2e9f8310bf71acad5f10b3975) passed two independent internal mathematical cold audits documented in Kabluchko-Cone-Minimum-Convex-Order-Director-Independent-Cold-Audit-20261225.md and Kabluchko-Cone-Lower-Convex-Order-Independent-Taranenko2-Cold-Audit-20261225.md. This revision updates audit status only. This gives the lower counterpart to Kabluchko's very recent upper extremal theorems [1, arXiv2612.27645v1, December 16, 2026]. The author's Theorems 1.3 and 1.10 show that circular cones give the **maximum** in convex order at fixed statistical dimension and at fixed positive projection moment. We do not claim their upper direction, any earlier solved Lotz–Amelunxen maximal-variance conjecture, or their mean-vector extremal statements. Our proposed distinct result identifies the minimum in convex order, including complete geometric equality cases, minimum-variance formula and a simple stability statement, for conic intrinsic volumes and all increasing continuous transforms of the squared spherical or Gaussian projection. The conic Gauss–Bonnet identity, orthogonal product rule, endpoint solid angles, master Steiner formula, Descartes rule of signs, and stop-loss characterization of convex order are classical prior tools, explicitly credited.

## 1. Statements

Throughout d≥2, C⊂R^d is a closed convex cone, allowing linear subspaces, {0}, and R^d. Write v_j(C), 0≤j≤d, for conic intrinsic volumes, V_C for their probability variable, and δ(C)=E V_C. Denote by W(β) a planar closed convex wedge of *total* opening angle β∈[0,π] (β=0 ray; β=π closed halfplane). For k∈{0,...,d−2} let W_{k,β} be an orthogonal sum of a k-dimensional linear subspace and W(β) in an orthogonal 2-plane, embedded into R^d with zero remaining coordinates. These cones and the endpoint identifications W_{k,π}≅W_{k+1,0} when both are defined are considered up to orthogonal transformations. Write X≤cxY for convex order: Eφ(X)≤Eφ(Y) for all convex φ with expectations defined (equivalently matched means and E(X−t)_+≤E(Y−t)_+ for all t). We use the equalities of distributions in the usual probabilistic sense.

**Theorem A (intrinsic-volume minimum).** If C is not a linear subspace, δ∈[1/2,d−1/2]. Choose an integer j∈{1,...,d−1} nearest to δ (either at a tie, within this allowed index range) and put z=δ−j∈[−1/2,1/2]. Then a cone W_* in the above wedge family has conic intrinsic-volume law

    w_{j−1}=1/4−z/2,  w_j=1/2,  w_{j+1}=1/4+z/2,
    w_i=0 elsewhere.                                      (1)

Its statistical dimension is δ and V_{W_*}≤cx V_C for every such C. Equality in distribution, or equality of the expectation of any test on the index set with strictly positive discrete second differences, holds precisely for C orthogonally equivalent to W_*. At a half-integer tie both descriptions give the same two adjacent weights 1/2 and the two wedge constructions are orthogonally equivalent to a ray plus a linear space.

The exact minimum intrinsic-volume variance among nonsubspaces at fixed δ is

    min Var(V_C)=1/2−(δ−j)^2.                             (2)

Among all cones with fixed δ, this is the same if δ is noninteger; when δ is an integer the exact global minimum is 0 attained only by linear subspaces of that dimension. The endpoint cases δ=0 and δ=d are realized only by the trivial and full cones, respectively. In particular the nonsubspace minimum is at least 1/4 (attained by shifted rays at any half-integer), and at integer δ in the nonsubspace range is 1/2.

Moreover, for nonsubspaces, writing ε=Var(V_C)−[1/2−(δ−j)^2]≥0, we have

    P(V_C∉{j−1,j,j+1}) ≤ ε/4,
    d_TV(Law(V_C),w) ≤ ε/2.                              (3)

This is a stability inequality for the intrinsic-volume *law*, not a metric stability theorem about the cone itself.

**Theorem B (general projection-transform minimum).** Let g∼N(0,I_d) and U uniform on S^{d−1}. Write

    T_C=||Π_C(g)||²  or  T_C=||Π_C(U)||²

in the Gaussian or spherical version, respectively. For the Gaussian version let f:[0,∞)→R be continuous strictly increasing with E|f(χ²_d)|<∞; for the spherical version let f:[0,1]→R be continuous strictly increasing. We consider at fixed moment s=E f(T_C) the distribution of f(T_C). Endpoints of f's range are interpreted literally (sup f may be infinite).

For j=0,...,d, define the increasing sequence μ_j=E f(T_{L_j}) where L_j is a j-dimensional linear subspace. In the Gaussian version T_{L_j} is χ²_j, with χ²_0=0. In the spherical version T_{L_j}≡β_{j,d}∼Beta(j/2,(d−j)/2) for 0<j<d, with β_{0,d}=0, β_{d,d}=1. We have μ_0<...<μ_d. Define

    b_k=(μ_k+μ_{k+1})/2,  k=0,...,d−1.

The set of moments of nonsubspace cones is exactly [b_0,b_{d−1}]. If s is in this interval, choose k∈{0,...,d−2} such that b_k≤s≤b_{k+1}, and put

    a=(s−b_k)/(μ_{k+2}−μ_k) ∈ [0,1/2],
    w_k=1/2−a, w_{k+1}=1/2, w_{k+2}=a.                 (4)

These are the intrinsic volumes of W_{k,β} with β=2πa. Then for every nonsubspace cone C having prescribed s,

    f(T_{W_{k,β}}) ≤cx f(T_C).                         (5)

The minimizing cone is unique up to orthogonal transformations, with the natural endpoint wedge identifications. For every other C, (5) is strict for all stop-loss tests (x−t)_+ with t strictly between the two endpoints of the range of f; in particular equality for any strictly convex test with finite expectations is equivalent to orthogonal equivalence to the minimizing cone.

If subspaces are admitted, their achievable moments are exactly the μ_j. At each s=μ_j, the unique global minimizers up to orthogonal transformations are the j-dimensional subspaces, with the same strict stop-loss inequalities against every cone not of that type. At all other achievable s, the minimizing family and formula (4) remain unchanged. The extreme subspace values μ_0,μ_d occur only at {0},R^d, respectively. The assertion is vacuous for unattainable s. A nonsubspace minimizer at an s=μ_j may differ from the global subspace minimizer because of the parity restriction.

Taking f(x)=x^{q/2}, q>0, gives the complete lower counterpart to [1, Theorem 1.10] (positive qth moments of metric-projection lengths). For this power transform the same minimizing cone works for spherical and Gaussian normalization: if s is the Gaussian mean, divide by E||g||^q to obtain the spherical mean. For arbitrary f the two normalizations need not select the same moment-matching wedge.

As a consequence, conditional on a prescribed qth moment, the lower extremizer minimizes every higher moment and maximizes every lower positive moment; similarly it minimizes the variance of the qth projection power. At q=2, the intrinsic and metric squared-projection means both equal δ in the Gaussian setting, and the minimizing variances are consistent with Var(||Π_C(g)||²)=2δ+Var(V_C). At fixed δ, the wedge or subspace minimizes squared-projection variance and maximizes Gaussian width E||Π_C(g)||; at fixed Gaussian width (q=1), the matching wedge or subspace minimizes statistical dimension. These are complements to the source's maximum/minimum directions in Corollaries 1.11 and 1.13 and its discussion following (1.41). No statement about the norm of the vector mean EΠ_C(g) is claimed here, except the already known source results.

## 2. Classical conic ingredients and wedge realization

We first recall the exact prior conic facts. The v_j(C) are nonnegative and sum to one. A linear subspace of dimension j has v_j=1 and all other weights zero. For nonsubspaces, the conic Gauss–Bonnet formula gives

    Σ_{i even} v_i(C)=Σ_{i odd} v_i(C)=1/2.           (6)

In particular each individual weight is at most 1/2. The distribution is invariant under orthogonal transformations and under isometric embedding into a larger ambient space (with added zero entries). Orthogonal products have convolution law. These are classical; for convenient exact statements see [1, (1.1)–(1.4)], Amelunxen–Lotz–McCoy–Tropp [2, Fact 5.5], and McCoy–Tropp [3, §§2,5, especially Cor. 5.1]. Endpoint volumes are v_d(C)=σ(C∩S^{d−1}) and v_0(C)=σ(C^∘∩S^{d−1}), where polar means inner product ≤0. 

In the plane, the Gaussian or uniform direction has angular measure proportional to β. Thus for W(β), v_2=β/(2π) and v_0=(π−β)/(2π) by polarity, with v_1=1/2 by (6). This holds also at β=0 and β=π by direct ray/halfplane calculation or continuity. Products with a k-dimensional linear subspace shift all intrinsic-volume indices by k; hence W_{k,β} has weights (1/2−β/(2π),1/2,β/(2π)) at {k,k+1,k+2}. This proves geometric realizability of (1) with k=j−1 and β=2π(1/4+z/2), and of (4) with the stated parameter. Endpoints β=π and next β=0 agree up to orthogonal transformations because a planar halfplane is the orthogonal sum of a ray and a line.

We also record a useful exact equality classification by the minimum and maximum support indices of v(C). Let L=C∩(−C) be the lineality space and let C_0=C∩L^⊥. Then C=L⊕C_0: subtracting the orthogonal projection of c∈C onto L keeps the point in C because −L⊂C and C is a convex cone closed under addition. The factor C_0 is closed pointed (no nonzero line), full-dimensional in its span S, say s₀=dim S. Orthogonal embedding and product convolution shift its v-law by dim L. If s₀>0, v_{s₀}(C_0)>0 because C_0 has positive solid angle in its own span, and v_0(C_0)>0 because its polar within S is full-dimensional (pointedness of C_0 implies this by the standard bipolar theorem). Therefore

    min{i:v_i(C)>0}=dim L,
    max{i:v_i(C)>0}=dim span C.                       (7)

If s₀=0 the cone is a subspace and the same formula holds. In particular a law concentrated on one index characterizes subspaces. A law with extreme positive indices k and k+1 characterizes a k-space plus a ray. A law with extreme positive indices k,k+2 forces a k-space plus a pointed full-dimensional planar cone, hence a single wedge with β∈(0,π); the top probability fixes its angle. This proves that equality of the proposed minimizing mixing distributions gives the exact geometric equivalence claimed, not just equality of a moment sequence. We will use only the endpoint positivity in the pointed factor, so no assumption of positivity of all intermediate intrinsic volumes or polyhedrality is needed.

## 3. A sign-change lemma for convex order

We provide an elementary measure version of the usual two-crossings criterion, for clarity. Let P,Q be probability laws on an interval I⊂R with equal finite means. Let D=P−Q be their finite signed difference. Suppose its signs, from left to right, are positive, negative, positive, with at most two changes, allowing empty pieces and zeros: more precisely there are a≤b such that D is a nonnegative measure on the exterior pieces of I cut by a,b and nonpositive inside (boundary atoms assigned to either adjacent piece according to sign). Then Q≤cxP. Indeed for any convex finite test φ, extend the secant line through (a,φ(a)),(b,φ(b)). The function φ minus this affine line is nonnegative outside [a,b] and nonpositive inside; integrating against D gives a nonnegative result because the affine line integrates to zero. If a=b or one piece is empty, a nonzero measure with matched mass and mean cannot have only one sign change, as discussed just below. This proof can first be applied to stop-loss functions, which always have finite expectations by equal finite means; then invoke the standard stop-loss equivalence.

A nonzero signed difference of finite first moment and zero total and first moment cannot have zero or only one sign transition. Indeed with no sign transition total zero forces zero. With one transition at c, ∫(x−c) dD has a definite sign and is strictly nonzero unless D is supported only at c, which would again force zero total, hence zero measure. It follows that if D has the stated ordered +,−,+ property and is nonzero, there are two effective crossings with nonzero signed parts.

For a strictly convex test, the secant inequality is strict away from its two contact points; the nonzero sign-changing measure cannot be supported just on these two points with zero mass and mean. So E_P φ>E_Q φ whenever both finite and φ strictly convex on the support interval. In the projection setting we will also use a stronger stop-loss strictness.

**Strict-stop-loss version.** Suppose D is not zero and has the above +,−,+ signs on a compact or half-infinite support interval (or a strictly increasing continuous image thereof), and every nonempty initial subinterval of I has strictly positive D mass of positive sign before the first crossing; likewise every final subinterval has strictly positive D mass of positive sign after the second crossing. These conditions include a positive atom at an included endpoint. More concretely, they hold if each extreme positive piece extends all the way to its respective endpoint with a density strictly positive a.e. in that piece (or an endpoint atom of positive mass), as occurs below. Then

    H_D(t)=∫(x−t)_+ dD(x)>0

at every t strictly inside the support interval I. For t on the initial positive piece, using zero signed total and first moment we have H_D(t)=∫(t−x)_+dD; this is strictly positive by the initial mass condition. For t on the final positive piece use H_D(t) directly. Between the crossings, H_D is concave because its distributional second derivative is D there, a nonpositive measure. It is continuous (the hinge functions are uniformly Lipschitz in t and D finite), and its positive values at the two crossings imply positivity on their entire interval. If an extreme piece is only an endpoint atom at c, giving H_D(c)=0 at that endpoint, the same argument by concavity with the other endpoint covers interior points; if both are endpoint atoms, H_D is nonnegative concave on the interval with zero endpoints, and is positive somewhere since D≠0 and H_D''=D on the interior. Concavity then implies strict positivity everywhere interior. For a half-infinite interval there is no upper endpoint atom unless the support is compact; the final positive density piece gives strict positivity for every finite t to its right. This also proves inequality after monotone continuous pushforwards of these signed laws, because the order of the signs and the endpoint mass properties are preserved.

The equality of expectations for a strictly convex test can alternatively be deduced from this strict stop-loss inequality and the representing second derivative measure of a convex function, or the secant proof above. The stop-loss criterion itself is standard (e.g. [4, §3.A] and [1, (1.18)]); all our arguments with it require only finite first moments.

## 4. Exact intrinsic-volume minimization and stability

For nonsubspaces, parity balance (6) implies

    1/2≤δ≤d−1/2,

by minimizing or maximizing the index in each parity class separately. Conversely every value in that interval is realized by a wedge family in Section 2. Given δ, the weights (1) have equal parity masses 1/2, equal mean δ, three consecutive support indices (or two at endpoint), and are geometrically realized. For any other nonsubspace cone with this mean, put c_i=v_i(C)−w_i. Outside the three support indices of w, the coefficients c_i are nonnegative. At the central index j, c_j≤0 by parity balance, since w_j=1/2. The two endpoint coefficients c_{j−1},c_{j+1} may have either sign, but cannot separate two negative blocks: a negative outer coefficient and the other negative outer coefficient have only c_j≤0 between them. Thus the entire coefficient sequence (ignoring zeros) has at most two sign transitions, and when there are two their orientation is +,−,+. If it is nonzero the equal total mass and mean exclude fewer than two transitions by Section 3. The sign-change lemma yields V_{W_*}≤cxV_C and strict strictly-convex-test inequality unless the two laws agree. For a test defined only on the integers with positive discrete second differences, expand it as an affine function plus a positive linear combination of (i−t)_+ at integer t=1,...,d−1. If two laws on these indices with matched means differ, at least one of the integer stop-loss expectations differs, because their second differences recover the point probabilities. Thus the same strict equality classification holds for the discrete interpretation. Section 2 then gives the geometric equality cases.

If δ is integer and subspaces are permitted, a point mass at δ is the convex-order minimum among all real distribution laws of mean δ by Jensen, and is realized by that subspace. Equality with any strictly convex test forces a point mass, hence the subspace class by (7). For δ noninteger no subspace has that mean, so the preceding nonsubspace proof is the global one. This proves the first parts of Theorem A.

For a nonsubspace cone with fixed δ and the chosen j, E[(V−j)^2]≥1/2 because indices of parity opposite to j (mass exactly 1/2) have squared distance at least1, and same parity has squared distance ≥0. The law (1) achieves equality. Since Var(V)=E[(V−j)^2]−(δ−j)^2, we get (2), and an alternative elementary proof of its variance equality condition. 

For stability, let ε=E[(V−j)^2−1_{V opposite parity to j}], exactly the variance excess. This integrand vanishes on S={j−1,j,j+1}. At every integer outside S it is at least4, and is also at least 2|i−j|, as for distance ℓ≥2 of same parity ℓ²≥2ℓ and of opposite parity ℓ≥3 gives ℓ²−1≥2ℓ. Let p=P(V∉S), let p_0 and p_1 be the outside probabilities of the same and opposite parity to j, respectively, so p=p_0+p_1. Let m_out=E[(V−j)1_{V∉S}]. Then

    p≤ε/4,     |m_out|≤ε/2.

The parity totals force v_j−w_j=−p_0 and the sum of the endpoint deviations is −p_1. Equal means force the difference of the two endpoint deviations to be −m_out. Therefore their absolute deviations sum to max(p_1,|m_out|). All other coordinates contribute p to the L1 distance. We obtain

    2d_TV(v,w)=p+p_0+max(p_1,|m_out|)
       ≤2p+|m_out|≤ε,

using max(p_1,|m_out|)≤p_1+|m_out|. This proves (3).

## 5. Projection mixtures and the exact attainable moment range

We use the master Steiner formula of McCoy and Tropp [3, Theorem 3.1 and Corollary 3.2], valid for arbitrary closed convex cones: jointly, the pair

    (||Π_C(g)||², ||Π_{C^∘}(g)||²)

has the mixture with weights v_i(C) of independent χ²_i and χ²_{d−i}. The pair sums to ||g||² by Moreau decomposition. Since Gaussian radial magnitude and uniform direction are independent and projection is positively homogeneous, it follows that

    ||Π_C(U)||²  has distribution  Σ_i v_i(C) Beta(i/2,(d−i)/2),      (8)
    ||Π_C(g)||²  has distribution  Σ_i v_i(C) χ²_i.                  (9)

The Beta formulas include degenerate endpoint laws 0 and1, respectively. To check (8) without any conditioning on a latent cone index, simply take the ratio of the first coordinate of the master Steiner mixture to the sum (positive almost surely since d≥2). For each component the ratio has that beta distribution, including endpoints. By Moreau and homogeneity the ratio for the actual g equals ||Π_C(U)||². This is also the original spherical Steiner principle. 

The increasing sequence μ_i from Theorem B is strictly increasing because the squared projections onto nested coordinate subspaces have a monotone coupling, with strict inequality almost surely for consecutive dimensions. Specifically let G_1,...,G_d iid standard normals and use A_i=Σ_{j≤i}G_j²; this increases strictly at each increment almost surely. In the spherical case use A_i/A_d; the denominator is positive almost surely and the increments are again strict. Applying continuous strictly increasing f gives strict mean gaps, with finite means by the moment hypotheses (in the Gaussian case f bounded below by f(0) and f(A_i)≤f(A_d)). Thus

    μ_0<μ_1<...<μ_d.

By (8)–(9), E f(T_C)=Σ_i v_i(C)μ_i. For any nonsubspace, the parity constraint bounds this moment below by the average of the least even and least odd μ, namely b_0, and above by b_{d−1}, the average of the greatest index in each parity. As k runs from0 to d−2, W_{k,β} has expected f(T) equal to

    (1/2−β/(2π)) μ_k + (1/2)μ_{k+1}
          + (β/(2π)) μ_{k+2}.

As β runs from0 toπ this strictly increasing affine function fills [b_k,b_{k+1}], and these intervals are contiguous. This proves the exact admissible moment range and unique angle (4) up to the ray endpoint identification. A subspace of dimension i has precisely mean μ_i; no other subspace has that mean. Thus all moment ranges claimed are exact.

## 6. Passing the two-crossing property through the projection kernels

The parity argument alone establishes a useful sign property for mixing weights matched by any strictly increasing index score, not only by the identity. Let w be the moment-matching nonsubspace wedge weights (4) and v be the weights of any competitor nonsubspace with the same s. The signed c_i=v_i−w_i have at most two changes of signs and at most one consecutive block of negative signs, by the identical argument in Section 4 with central index k+1. Since Σ c_i=0 and Σ μ_i c_i=0 with μ strictly increasing, a nonzero c sequence cannot have fewer than two changes: one change would make Σ(μ_i−c)c_i of strict fixed sign for any separating real score c, just as the measure argument in Section 3. Thus if different it is +,−,+ after ignoring zeros. If the candidate global minimizer is instead a subspace of score μ_j, its w sequence is the point mass at j; any competitor has signed c nonnegative elsewhere and negative only possibly at j. Again matched mean and mass force the same +,−,+ orientation if c nonzero, regardless of whether the competitor is a subspace.

For the spherical mixture (8), consider the signed difference measure on x∈[0,1], prior to applying f. Its atoms at the endpoints x=0,1 are respectively c_0,c_d. On (0,1) its Lebesgue density is

    Σ_{i=1}^{d−1} c_i
        x^{i/2−1}(1−x)^{(d−i)/2−1}/B(i/2,(d−i)/2)
      = x^{-1}(1−x)^{d/2−1} P(z),                 (10)

where

    z = sqrt(x/(1−x)),
    P(z)=Σ_{i=1}^{d−1} [c_i/B(i/2,(d−i)/2)] z^i.

All beta constants and the prefactor are strictly positive on (0,1). The substitution z is strictly increasing from 0 to ∞. The polynomial coefficients have the same signs as the corresponding c_i. By Descartes' rule of signs, a nonzero polynomial has at most as many positive roots, counted with multiplicity, as sign changes of its nonzero coefficients. Consequently the interior density has at most that many sign crossings. Its initial sign near x=0 and final sign near x=1 are the signs of its lowest and highest nonzero coefficients, respectively. If an endpoint atom is nonzero, including that atom at the ordered extreme adds at most one sign transition, and only when that endpoint's coefficient sign differs from the adjacent interior extreme coefficient sign. Thus the total number of sign transitions including endpoint atoms is at most the number of changes in the full sequence c_0,...,c_d, which is at most two. Moreover the ordered first and last effective signs are those of the first and last nonzero full coefficients, respectively, so both positive in the nonzero +,−,+ case. If the polynomial is identically zero, the signed measure has only endpoint atoms; matching mass and transformed mean forces these both zero because f(0)≠f(1). 

For the Gaussian mixture (9), the only possible atom is c_0 at x=0. On (0,∞) its Lebesgue density equals

    x^{-1}e^{-x/2} P(√x),
    P(z)=Σ_{i=1}^{d} [c_i/(2^{i/2}Γ(i/2))] z^i.    (11)

The same Descartes argument applies with the possible initial atom, no final atom. All gamma constants and prefactors are positive, √x strictly increasing. The polynomial sign crossings, including the initial atom, are bounded by the coefficient transitions and have the same overall initial/final signs. If the polynomial vanishes identically then the signed difference has only atom c_0, and total zero makes it vanish. 

These kernel formulas prove two key facts. First, when the mixing coefficients differ, the signed projection laws differ: a nonzero polynomial is not identically zero on the positive half-line, and the endpoint atoms are disjoint from the interior density. Second, the signed difference measure has the ordered +,−,+ orientation with at most two transitions, including its atoms. The polynomial is real analytic and can vanish only at isolated interior points; the initial or final effective sign either has a positive endpoint atom, or retains a strictly positive density from the endpoint up to the first crossing (and similarly at the other endpoint). If a transition at an endpoint arises from its atom, the otherwise-positive extreme piece can consist solely of that atom, which is also covered by Section 3's strict-stop-loss version. If both endpoint pieces are atoms and interior sign negative, the same argument via concavity applies.

Now apply the strictly increasing continuous f to the squared projections. A monotone injective continuous map preserves the order and signs of measure pieces and sends any endpoint atom to an atom at the corresponding endpoint of its image. It preserves nonzero difference and the extreme mass properties on its (possibly half-open unbounded) image interval. By construction the pushforward laws have the same mean s (and finite first moments), and of course equal total mass. Thus if the laws differ, the transformed difference has exactly two effective changes +,−,+ (one or fewer impossible by the matched finite moments argument in Section 3), and the strict stop-loss lemma applies. This proves (5) and its strict versions for every f allowed in the theorem. Equality in distribution of the projected transformed laws implies equality of mixing weights by the polynomial argument and injectivity of f. Equality for strictly convex finite tests implies equality in distribution, by the strict sign-change lemma. Finally Section 2 gives the geometric equality classification. This proves Theorem B in both versions, for nonsubspace restrictions and for global minimization when subspaces are allowed. No smoothing or polyhedral approximation beyond the already general master Steiner formula was needed.

## 7. Power transforms and consequences

For f(x)=x^{q/2} with q>0, (8) gives

    μ_i^sphere =
       Γ((i+q)/2) Γ(d/2) / [Γ(i/2) Γ((d+q)/2)],
       for 0<i≤d,   μ_0^sphere=0,

and (9) gives

    μ_i^Gauss = 2^{q/2} Γ((i+q)/2)/Γ(i/2),
       for 0<i≤d,   μ_0^Gauss=0.

These are ordinary Beta/gamma moments (and the formula at i=d in the spherical setting gives1). Their common scale factor μ_i^Gauss/μ_i^sphere=2^{q/2}Γ((d+q)/2)/Γ(d/2)=E||g||^q agrees with the radial identity [1, Eq. (1.35)]. Thus the interval-selection and wedge parameter (4) are identical under the corresponding matched moment. We therefore get, for the same lower extremizer C_min at prescribed qth Gaussian moment,

    ||Π_{C_min}(U)||^q ≤cx ||Π_C(U)||^q,
    ||Π_{C_min}(g)||^q ≤cx ||Π_C(g)||^q.

This is the exact opposite extremum to circular-cone maximization of [1, Thm1.10]. When C is not of the minimizing geometric type the stop-loss inequalities are strict at every threshold 0<t<1 (sphere), 0<t<∞ (Gaussian), as proved above. In particular for p>q the strictly convex test x^{p/q} shows that C_min minimizes the pth projection moment; for 0<p<q the strictly convex test −x^{p/q} shows that C_min maximizes the pth moment. All positive projection moments are finite. The qth power variance is minimized by the same cone by taking the square test. For q=2 the Gaussian moment μ_i=i and formula (4) reduces to (1); using (9) and independent chi-square component moments yields the identity

    Var(||Π_C(g)||²)=2δ(C)+Var(V_C).

Hence (2) is consistent with the exact minimal projected squared-norm variance. For q=2,p=1 the maximized moment equals Gaussian width of C∩B by Moreau decomposition ([1, Lemma1.12]); for q=1,p=2 the minimized moment is the statistical dimension. These provide paired lower/upper envelopes when combined with the source's circular-cone theorems. No statement asserts one fixed wedge works for different nonhomogeneous f under the same numeric s, nor that the circular cone upper extremum at fixed general f (beyond powers) follows from their theorem.

## 8. Priority and exact source

[1] Z. Kabluchko, Extremal properties of circular cones, arXiv2612.27645v1, submitted December16, 2026, https://arxiv.org/abs/2612.27645 ; exact PDF https://arxiv.org/pdf/2612.27645v1 . Theorem1.3 convex-order **maximum** for intrinsic volumes at prescribed statistical dimension; Theorem1.10 convex-order **maximum** of spherical and Gaussian projection powers at prescribed positive moment; Corollary1.11 higher/lower moment consequences; Corollary1.13 Gaussian-width/variance comparison; Proposition1.17 smallest positive norm of the vector mean projection (a different functional, not claimed here). Eq(1.2) gives exact parity identity, Eq(1.4) solid angles and Eq(1.35) radial scaling. Our results are the lower-convex-order complement, with shifted planar wedges or subspaces rather than circular cones, plus arbitrary increasing transformed projection kernels, equality classification and intrinsic-law stability. No first result for the source's upper theorem or the Lotz–Amelunxen maximal variance question.

[2] D. Amelunxen, M. Lotz, M. B. McCoy, J. A. Tropp, Living on the edge: Phase transitions in convex programs with random data, Information and Inference 3 (2014), 224–295. Fact5.5 includes distribution, polarity, parity and direct product identities. Classical conic Gauss–Bonnet and spherical Steiner formulas are older still.

[3] M. B. McCoy, J. A. Tropp, From Steiner formulas for cones to concentration of intrinsic volumes, Discrete Comput. Geom.51 (2014), 926–963, arXiv1308.5265, https://arxiv.org/abs/1308.5265 . Theorem3.1/Corollary3.2 master Steiner formula, §§2,5 ambient invariance and direct product convolution. Formula (8) follows by taking the ratio of the two squared Gaussian projection lengths from their exact mixture statement; see also their Proposition 3.4 (spherical Steiner formula) directly.

[4] M. Shaked, J. G. Shanthikumar, Stochastic Orders, Springer, 2007, §3.A. Standard convex order and stop-loss tests. Descartes rule of signs is classical algebra and is the reason the beta/gamma projection kernel preserves the specific two-crossing pattern needed here.

Conventional searches conic intrinsic volumes minimum convex order wedge, minimum intrinsic-volume variance, and Kabluchko projection minima located [1] and the older McCoy–Tropp concentration/Steiner results, not an exact lower counterpart. Direct WRS exact 2612.27645, author/title, minimum conic intrinsic volume convex order, planar wedge minimum projection norm fixed moment, conic intrinsic volume minimal variance statistical dimension, and Kabluchko minimum intrinsic volumes all returned zero among 12,447 catalog works. Internal exact source screen likewise zero. Registry coverage provisional and not comprehensive. Priority remains provisional; no external expert review or machine verification; the two independent internal audits passed. 

**End reviewed manuscript.**
