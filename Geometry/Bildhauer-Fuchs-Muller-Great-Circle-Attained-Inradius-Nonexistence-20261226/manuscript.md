# Inball attainment does not imply constrained isoperimetric existence in any dimension at least three

Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## 1. Exact primary question and conclusion

M. Bildhauer, M. Fuchs and J. Müller, *A reciprocity principle for constrained isoperimetric problems and existence of isoperimetric subregions in convex sets*, Calc. Var. Partial Differential Equations 57 (2018), article 60, DOI 10.1007/s00526-018-1325-y, https://arxiv.org/abs/1803.10538 (v1, primary PDF pp3–5), define (P) as maximal Lebesgue volume among measurable subsets of a fixed open continuity set G with prescribed **full Euclidean perimeter** L, and (P*) as the reciprocal prescribed-volume perimeter minimum. Their Theorem 2.1 establishes reciprocity for optimizers; Theorem 2.3 establishes planar existence for all 0≤L<Per(G) when the inradius is infinite or its finite value is attained. Remark 2.4 then explicitly asks whether the additional great-circle condition used for the corresponding n≥3 statement may be removed. Remark 5.1 gives a rectangular cylinder as an example showing the stadium-like *shape conclusion* fails without that condition, not a counterexample to existence itself.

The answer to the existence question is **negative in every dimension d≥3**, even for unbounded convex regions with finite positive attained inradius, piecewise analytic boundary, uniform positive thickness and a simple straight cylindrical asymptote. The nonattainment concerns **all measurable finite-perimeter competitors**, not just convex ones. It holds for every sufficiently large prescribed volume, and every sufficiently large prescribed perimeter.

The obstruction is not merely an escaping sequence of balls: the inball actually exists. In an enlarging convex channel, the optimum profile coincides with that of its straight limiting channel, but any alleged minimizer in the original region has no finite-position contact with one pair of limiting walls. A divergence-free deformation forces equality of two directional normal-square integrals. Cross-sectional Cheeger comparison bounds one uniformly, while elementary slicing forces the other to grow linearly with the volume. This contradiction proves the claimed nonattainment without relying on smoothness, convexity or boundedness of a hypothetical optimizer.

## 2. Explicit theorem

For d≥3, write coordinates (x,y,z) ∈ R × R^(d−2) × R. Fix A>1 and a continuous, nondecreasing concave function f:(0,∞)→(1,A) with f(x)→A as x→∞. For instance A=2 and f(x)=2−e^(−x)/2. Put

    G = {(x,y,z): x>0, y∈(−1,1)^(d−2), |z|<f(x)},
    D = (−1,1)^(d−2) × (−A,A),
    T = R × D,   B=|D|=2^(d−1) A.

Let P be De Giorgi perimeter in all of R^d, not relative to G or T. Define the full-perimeter cross-sectional Cheeger constant

    h = inf{ P_(d−1)(F) / |F| : F⊂D measurable, 0<|F|, P_(d−1)(F)<∞ }.

In particular 0<h≤d−2+1/A, by Euclidean isoperimetry and the candidate F=D. Define

    V0 = 1+4 A² B (d−2+1/A+2B),
    B0=2^(d−1),
    L0 = 2B0 + (d−1)V0.

Then G is open convex, |∂G|_d=0, |G|=P(G)=∞, and its maximum inscribed open-ball radius is precisely one, attained at (2,0,0). For every V≥V0 the infimum of P(E) over measurable E⊂G, |E|=V, is finite but is **not attained**. For every L≥L0 the supremum of |E| over measurable E⊂G, P(E)=L, is finite but is **not attained**. Thus removing the great-circle condition from the source's unrestricted higher-dimensional existence result is impossible.

The displayed constants are convenient sufficient thresholds, not optimal. No assertion is made whether the lower-volume transition is sharp.

### Geometry and feasibility

Convexity follows because x>0 and all the y constraints are convex, and |z|<f(x) is equivalent to two strict hypograph inequalities z<f(x), −z<f(x) of a concave function. G is open. Its boundary is contained in the finite union of the coordinate wall planes and the two graphs of ±f, together with x=0; each has Lebesgue measure zero (f has bounded monotone extension at 0). Both volume and full perimeter are infinite: G contains a constant-width half-cylinder (1,∞)×(−1,1)^(d−1), and the actual boundary along y_1=1, x>1, |z|<1 and remaining |y_i|<1 is a flat infinite-area wall. The latter is an ordinary reduced boundary there. A ball of radius>1 cannot lie in the width-two y_1 slab, while the unit open ball about (2,0,0) lies in G since x>1, |y_i|<1 and |z|<1<f(x).

In the explicit analytic example, the chosen inball has only the coordinate y pole contacts. There is no need to classify all other possible inball contacts: the theorem contradicts existence under inradius attainment alone. It does not contradict the great-circle sufficient theorem. For completeness, the exponential roof example has no great-circle inball. On any unit inball its center must have y_i=0 and lie in G. Each possible boundary contact is in one of finitely many real analytic pieces x=0, y_i=±1, z=±f(x). A connected equatorial sphere of dimension d−2≥1 covered by these pieces would have a nonempty relatively open patch in one piece by Baire, hence the entire sphere in that piece by real analytic continuation (f extends analytically to all real x). A supporting coordinate plane cannot contain such an equator because its affine span passes through the interior center. If the whole equator lies on z=f(x) or −f(x), midpoint symmetry gives for every antipodal pair the strict concavity equality f(x_+)+f(x_−)=2 f(center_x), hence x_+=x_−=center_x and also constant z. The equator then lies in an affine codimension-two plane, impossible because it spans a hyperplane of dimension d−1. This last argument is optional to the counterexample.

## 3. Exact equality of the two constrained profiles

For any R-open domain U define

    I_U(V)=inf{P(E): E measurable, E⊂U, |E|=V}.

Null changes do not affect volume or full perimeter, so containment a.e. is enough; remove an exceptional null subset if needed.

**Lemma 1.** For every V>0, I_G(V)=I_T(V).

The direction I_T≤I_G is immediate from G⊂T. For the reverse choose any finite-perimeter E⊂T with |E|=V. It can be approximated at exactly the same volume by sets in G, in perimeter. Indeed, by Fubini, g(x)=|(E)_x|_(d−1) is integrable. Choose R_j→∞ with g(R_j)+g(−R_j)→0 and generic slicing radii avoiding the negligible failure set for the BV slicing/truncation formula. This is possible because the sum of the slice measures on positive and negative radii is integrable. Then E_j=E∩{−R_j<x<R_j} has volume V_j→V and perimeter

    P(E_j) ≤ P(E; {−R_j<x<R_j}) + g(R_j)+g(−R_j) ≤ P(E)+o(1).

Lower semicontinuity also gives P(E_j)→P(E) since E_j→E in L1. For sufficiently large j, V_j>0. Pick ε_j∈(0,1) tending to zero. Apply the invertible diagonal linear map

    (x,y,z) ↦ ( [V / ((1−ε_j)V_j)] x, y, (1−ε_j) z).

Its determinant times V_j is V. It converges to identity and changes perimeter by at most the operator norm of its cofactor matrix times P(E_j), which tends to P(E). The transformed set is bounded in x and lies in |z|≤(1−ε_j)A<A (with exact same y constraints). Since f increases to A, a sufficiently large positive translation along x places it in G. Thus there are exact-volume V competitors in G with limsup perimeter≤P(E). Taking inf over E proves equality. In particular all such profiles finite, for instance by constant cross-section rectangular products.

## 4. Cheeger upper bound and anisotropic normal estimates

**Lemma 2.** At any V>0, I_T(V)≤hV+2B.

For every finite-perimeter F⊂D with positive finite volume, use (0,V/|F|)×F. The elementary BV product formula for full perimeter is

    P((0,l)×F)=l P_(d−1)(F)+2|F|,

since lateral faces and two caps have mutually singular surface measures. Hence I_T(V)≤(P_(d−1)(F)/|F|)V+2B. Let the ratios approach h. This does not require attainment of h or any regularity of a Cheeger set.

For any candidate E⊂T with full finite perimeter P and positive volume V, let μ=H^(d−1) restricted to reduced boundary ∂*E and ν=(ν_x,ν_y,ν_z) be its measure-theoretic outer unit normal. Standard BV slicing in the x-direction (all transverse derivatives) gives

    ∫ sqrt(1−ν_x²) dμ = ∫_R P_(d−1)(E_x) dx ≥ hV.     (1)

Precisely, the left side is the total variation of the transverse distributional derivatives D_(y,z)1_E, whose disintegration equals the integral of total variations of the slice derivatives. The individual slice P is full perimeter in R^(d−1); the fixed channel walls are counted. This is the essential distinction from relative-isoperimetric problems.

If E attains I_T(V), use (1), P≤hV+2B and 1−sqrt(1−s)≥s/2 for s∈[0,1]:

    J_x(E):=∫ν_x² dμ ≤ 2∫(1−sqrt(1−ν_x²))dμ ≤ 2(P−hV) ≤ 4B.    (2)

In the z-direction, for almost every transverse point w=(x,y), E^w⊂(−A,A) is measurable of finite one-dimensional perimeter. If it has positive measure l(w)≤2A, that perimeter is at least 2; thus P_1(E^w)≥ l(w)/A, valid also for zero-measure slices. The directional BV slicing formula yields

    ∫|ν_z| dμ = ∫ P_1(E^w) dw ≥ V/A.

Cauchy–Schwarz on the finite measure μ then gives

    J_z(E):= ∫ν_z² dμ ≥ V²/(A² P).                        (3)

Equations (2)–(3) hold even if E is unbounded and without boundary regularity. For a hypothetical I_T minimizer with V≥V0,

    J_z(E) ≥ V²/[A²(hV+2B)]
           ≥ V/[A²(d−2+1/A+2B)] > 4B ≥ J_x(E),           (4)

where V≥1 and the definition of V0 ensure strictness.

## 5. Missing-wall stationarity, including unbounded candidates

**Lemma 3.** If a measurable finite-perimeter E⊂G of positive finite volume minimizes full perimeter at that volume in T, then J_x(E)=J_z(E).

There is no assumption that E is bounded or smooth. Since E⊂G a.e., its perimeter measure is supported on closure(G) (distributional derivative vanishes in any open set disjoint from that closure). In particular at every finite x position this support is strictly away from |z|=A, and y coordinates lie in [−1,1]. We exploit this for cutoff test flows in T.

Fix smooth χ:R→[0,1] equal to 1 on [−1,1] and zero outside (−2,2). For R≥1 let a_R(x)=xχ(x/R). Then a_R' is uniformly bounded and a_R''=O(1/R) uniformly. Choose a smooth η_R(z) of compact support in (−A,A), identically one on a neighborhood of [−f(2R),f(2R)] (possible since f(2R)<A), and a smooth θ(y) of compact support identically one on a neighborhood of [−1,1]^(d−2).

The stream function ψ_R(x,z)=−a_R(x) z η_R(z) defines a smooth vector field on R^d:

    X_R=( θ(y) ∂_z ψ_R, 0_(d−2), −θ(y) ∂_x ψ_R ).

It is compactly supported, exact divergence zero because mixed partials commute, and its y-component vanishes. Its flow φ_t is a global smooth diffeomorphism for each real t, preserves Lebesgue volume (determinant solves divergence ODE), and preserves T: y is fixed and the field vanishes near each z-wall, so no orbit can cross it by uniqueness of the smooth ODE. The x-coordinate has no wall in T. Thus φ_t(E) is an admissible competitor in T at exactly V.

The full-perimeter first variation under a smooth compactly supported diffeomorphism flow is

    d/dt P(φ_t(E))|_(t=0) = ∫ [div X_R − νᵀ DX_R ν] dμ.

For finite-perimeter sets this follows directly by differentiating the tangential/cofactor Jacobian area formula at t=0, justified by uniform bounded derivatives for fixed R. As E minimizes in T and t has both signs, the derivative is zero. Therefore ∫νᵀ DX_R ν dμ=0 for each R.

On closure(G) in the support of a_R or its derivatives, 0≤x≤2R and |z|≤f(2R), so η_R=1 and η_R',η_R''=0 at the actual perimeter points, while θ=1 with zero derivatives there. The vector field and its derivatives at these points therefore agree with (−a_R(x),0,z a_R'(x)). For |x|≥2R all x factors and their derivatives are zero. The only possibly nonzero entries of DX_R on the perimeter measure support are

    ∂_x X_x=−a_R',     ∂_z X_z=a_R',     ∂_x X_z=z a_R''.

Consequently |DX_R| there is bounded uniformly in R, despite potentially large cutoff derivatives outside closure(G). For any fixed finite boundary point, eventually |x|<R and a_R=x, a'_R=1, a''_R=0; also η_R remains flat there. Thus νᵀ DX_R ν tends pointwise to −ν_x²+ν_z². Dominated convergence on the finite perimeter measure gives J_x(E)=J_z(E), proving Lemma 3. This argument does not invoke interior regularity, a contact-angle theorem, boundedness of E, or any shape characterization.

## 6. Nonattainment and reciprocity

Suppose E⊂G has |E|=V≥V0 and attains I_G(V). By Lemma 1 it minimizes I_T(V). Equation (4) gives J_z>J_x, whereas Lemma 3 gives equality. Contradiction. This proves the full fixed-volume nonattainment result.

For the exact source problem (P), take L≥L0. The box D0=(−1,1)^(d−1) is contained in every positive x section of G. The product E_l=(1,1+l)×D0 lies in G, has volume B0 l and full perimeter (d−1)B0 l+2B0 since P_(d−1)(D0)=(d−1)B0. Choose l=(L−2B0)/[(d−1)B0]>0. Its volume is (L−2B0)/(d−1)≥V0. The isoperimetric inequality in R^d bounds every competitor volume at perimeter L, so the source supremum is finite and positive. If a maximizer E existed, its volume V≥V0. Primary source Theorem 2.1(i) (which applies because G is an open continuity set and P(G)=∞) would imply it minimizes perimeter at volume V inside G. This contradicts the preceding result. Hence (P) has no maximizer for every L≥L0.

Notice that the source's planar theorem remains intact: the construction requires at least one narrow y direction for an attained inball while independently leaving the widening z direction. In dimension two those two independent constraints are unavailable. The no-great-circle source theorem is not contradicted. The result establishes a genuine obstruction to attainment at fixed volume and perimeter, not merely failure of the conjectured optimizer shape.

## 7. Prior and reproducibility status

Primary source direct PDF arXiv:1803.10538v1, pp 2–5 (definitions and Theorems 2.1–2.3, Remark 2.4); pp 12–14 (planar translation and Remark 5.1). Published source DOI 10.1007/s00526-018-1325-y is also author institutional bibliography. Conventional searches on December 26, 2026 for exact arXiv ID, authors and great-circle condition, isoperimetric nonexistence/attained inradius/widening convex channel returned the original paper and its cited Stredulinsky–Ziemer (J. Geom. Anal. 7 (1997), 653–677, DOI 10.1007/BF02921639), relative-perimeter work, and general Cheeger literature, not an exact resolution. The source's own planar counterexample Example 2.1 relies on unattained maximal inball, unlike ours. General asymptotic-cylinder literature for **relative** perimeter is not treated as a full-perimeter solution. Classical Cheeger and BV slicing/product/change-of-variables facts are standard and credited; e.g. Ambrosio–Fusco–Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford 2000 (source [1]). Internal GitHub exact source ID search returned zero matches before development. Specialist direct archive priority gate remains outstanding; no claim of first proof or external peer review. This is a candidate prose proof, no Lean claim.

