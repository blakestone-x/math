# Planar boundary support, exact projection testing and correction of the Tokmachev proof

Candidate for two independent reviews, not a claimed first finite majorization theorem. Direct primary sources and priority:

- Tokmachev, Inequalities for convex functions of random points inside and on the boundary of convex bodies, arXiv:2607.08869v1, https://arxiv.org/html/2607.08869v1, §4 Lemmas 1–2, lines 128–152. Lemma 2 asserts unrestricted equivalence of univariate projected convex order and multivariate convex order, known false. The planar uniform interior versus uniform boundary equal-centroid statement itself is valid by the special boundary-support criterion proved below. The source also attributes an exact crossing location to NRY Lemma 2, which that lemma does not establish.
- Bhandari, 1988 thesis, institutional abstract https://digitalcommons.isical.ac.in/doctoral-theses/401/ already explicitly reports directional majorization implying multivariate majorization for equally weighted finite samples when the dominating planar sample lies on the boundary of a convex set. Credit mandatory. The result below gives a direct continuous arbitrary-probability version and a finite arbitrary-weight finite inequality certificate, not first planar finite result. Full thesis text not checked; novelty of further variants provisional.
- Koshevoy–Mosler, Bernoulli 1998, https://wisotypo3.uni-koeln.de/sites/statistik/pdf_publikationen/1998_KoshevoyM98.pdf, Thm 5.2 and Cor 5.1 already distinguish multivariate and lift-zonoid order in dimensions at least two.
- Pinelis (2026), Amer. Math. Monthly 133(3), 281–284, triangle counterexample, revisited with the triangle gauge in arXiv:2610.07404v1, §2.1 Thm 1, https://arxiv.org/html/2610.07404v1. We use his example to show the boundary-support result is dimension sharp.
- Nazarov–Ryabogin–Yaskin, On the maximal distance between the centers of mass of a planar convex body and its boundary, DCG 73 (2025), 1016–1036, arXiv:2305.15646v1 §4 Lemma 2, https://arxiv.org/html/2305.15646v1. Their cap inequality is the prior geometric ingredient in our single-crossing repair.
- Direct live WRS searches exact Tokmachev source ID 2607.08869 and author zero, Diderot author zero, direct independent priority lane confirmed. Related Shen ordinary second moments and Lotnikov symmetric distance averages do not prove the present criterion; no claim on unrestricted planar all-power moments without equal centroid.

## 1. Exact planar probability-measure criterion.

Let K be a nonempty compact convex subset of R². Let X,Y be integrable R²-valued random vectors, Y supported on the boundary of K. If K has full dimensional affine hull, then

    X <=cx Y   iff   u·X <=cx u·Y for every u ∈ S¹.

Here <=cx denotes comparison of expectations of every finite convex function (with the usual extended expectation convention). The condition on projections implies X∈K almost surely. Thus all convex expectations are finite, and there is a common barycenter. If K is lower dimensional, the same theorem follows from scalar order on its affine hull.

Necessity is immediate by composing a scalar convex function with a linear functional. To see support for sufficiency, for a countable dense family of unit vectors u test the positive hinge (u·x−h_K(u))_+. Its Y expectation is zero, so the X expectation vanishes. Continuity of x·u and the support function extends these simultaneous inequalities to every direction, characterizing K. Affine linear tests give equal barycenters.

The key geometric lemma is as follows. Let P be a full-dimensional convex polygon, and v_1,...,v_m be boundary nodes including the corners of P, possibly with extra points on its sides. For any finite convex f:R²→R define its convex roof on P,

    g(x)=min{ Σ_i λ_i f(v_i) : λ_i≥0, Σ_iλ_i=1, Σ_iλ_i v_i=x }.

Compact feasibility guarantees the minimum. The lower convex hull of the lifted nodes (v_i,f(v_i)) shows g is continuous convex piecewise affine; if lifts are coplanar g is affine. Jensen gives f≤g, with equality at all nodes. In particular each node is on the lower hull (a supporting affine minorant of f at that node also supports the lifted hull from below).

The planar cells of affine linearity form a polygonal subdivision; their vertices are projections of lower hull vertices, hence boundary nodes of P. A non-boundary crease (an edge shared by two two-dimensional maximal affine cells at which slopes change) therefore has both endpoints on ∂P. Its supporting line intersects P in precisely the full closed chord between these endpoints: if an endpoint were in the relative interior of the chord, then that boundary point would lie in a supporting face containing the chord, contrary to this being an interior crease. Distinct crease chords cannot cross in the interior, since a crossing would form an interior subdivision vertex. Collinear crease pieces can be combined into a single chord; the same full-chord observation precludes partially overlapping distinct chords.

For each crease, choose an oriented unit normal u_j and intercept b_j. On the positive half-plane, the slope of g differs from the adjacent negative-side slope by a positive multiple a_j u_j. This follows from continuity on the line and convexity on a transverse segment. The function a_j(u_j·x−b_j)_+ has precisely that slope jump across the chord. Subtract the sum of these hinges from g. Across each crease, no other hinge has a derivative jump on its relative interior, since their supporting chords cannot cross; the gradient of the difference agrees in adjacent cells. The cell adjacency graph is connected (a generic path between interiors crosses edges, avoiding vertices), so the difference is one affine function on the full P. Thus

    g(x)=a·x+c+Σ_j a_j(u_j·x−b_j)_+,   x∈P,   a_j≥0.       (1)

The right side is globally convex, and its expected value is ordered by the hypothesis on projections. This exact representation on P is special to planar subdivisions without interior vertices.

To extend from polygons to general compact full-dimensional K, fix any finite convex f. It is Lipschitz, constant L, on a compact neighborhood K+B (enlarge slightly when choosing the bound). For δ→0 choose an outer polygon K⊂P⊂K+δB. Such circumscribed polygons follow from a finite directional support-function net. Subdivide each side of ∂P so consecutive nodes are at Euclidean distance ≤h, and construct the preceding roof. For any point y on ∂P, interpolation between the adjacent same-side nodes and the Lipschitz bound give

    f(y) ≤ g(y) ≤ f(y)+L h.

If x∈∂K and x lies in the interior of P, choose a unit supporting normal u to K at x. The line x+Ru cuts P in endpoints y_+=x+t u, y_−=x−s u, with s,t>0. By P⊂K+δB and the supporting direction, t≤δ. Convexity of g and the preceding boundary estimate imply

    g(x) ≤ [s g(y_+)+t g(y_−)]/(s+t)
         ≤ f(x)+Lh+2Lst/(s+t)
         ≤ f(x)+Lh+2Lδ.

If x already lies on ∂P, use the boundary estimate directly. This is the only approximation step and is uniform even near nonsmooth boundary points. Since X lies in K and Y in ∂K, f≤g on X, g≤f+Lh+2Lδ on Y, and (1) is ordered in expectation, we have Ef(X)≤Ef(Y)+Lh+2Lδ. Let h,δ→0. This proves the theorem for arbitrary boundary probability measures, including atoms and singular laws.

For a segment or point, support containment first places X in the same affine line or point. Restricting a convex test to that line proves the result by the ordinary one-dimensional definition. No assertion about higher dimensions is implicit.

## 2. A finite weighted certificate.

Suppose Y has m distinct atoms, all on the boundary of their full-dimensional hull P. For arbitrary X, X<=cx Y is equivalent to these finitely many conditions:
(i) X⊂P almost surely; (ii) EX=EY; (iii) for each unordered pair of distinct atoms, choose one unit normal u and intercept b to their common line and require E(u·X−b)_+≤E(u·Y−b)_+.
There are at most m(m−1)/2 hinge tests. The sign choice is irrelevant because E(u·X−b)=E(u·Y−b) and t_+−(−t)_+=t. Necessity follows as above. For sufficiency use the exact roof with nodes precisely the atoms: f≤g on P; equality on Y; every crease line goes through two nodes. Formula (1) and hypotheses give Ef(X)≤Eg(X)≤Eg(Y)=Ef(Y). Collinear atom supports are governed instead by the scalar order test, not the pair-line tests; one may test scalar hinges at the ordered atom positions by the one-dimensional piecewise-linear roof.

The proof does not use equal weights, equal sample sizes, smoothness, strict convexity or a density.

## 3. Exact dimension obstruction, even with spherical dominating support.

Take the prior Pinelis example: A,B,C vertices of a centered equilateral triangle on the unit circle in R²; X₀ uniform on its three edge midpoints, Y₀ with probability 1/6 at each A,B,C and probability 1/2 at 0. The scalar inequality for each projection and each convex scalar f follows from Popoviciu's three-point inequality, so X₀<=proj-cx Y₀. Triangle gauge j has value 1 at the midpoints and vertices and 0 at the origin; Ej(X₀)=1>1/2=Ej(Y₀), so full order fails. Both are centered.

Embed this plane in R^d, d≥3. Replace the origin half-mass of Y₀ by uniform mass on the 2(d−2) unit vectors ±e₃,...,±e_d. Call the result Y₁. This is a mean-preserving spread, so scalar order persists, and Y₁ lies entirely on the unit sphere. The convex function x↦j(projection onto the initial plane) still has expectation 1/2 under Y₁ and 1 under X₀. Thus X₀, Y₁ in the unit ball, with dominating support on the sphere, disprove the extension in every d≥3. Y₁ already has full affine span. To make X full-span too, mix the same small positive-weight uniform orthogonal-pole law into both X₀ and Y₁. Sequential expectation comparison persists by linearity; the strict gauge difference scales by the remaining weight. Both supports now span all of R^d. This is a direct prior-derived dimensional sharpness construction, not a first counterexample to unrestricted multivariate testing.

## 4. Repair of Tokmachev's planar equal-centroid theorem.

Let K be any compact planar convex body of positive area. Write I for normalized area and B for normalized arclength. Assume EI=EB, as in Tokmachev's planar statement. The unrestricted Lemma 2 in that source is false, but the true boundary-support criterion above can replace it once all projections are ordered. There is also a small issue in the asserted crossing location which can be avoided using the cited geometric cap lemma rather than claiming the CDF equality occurs at the widest slice.

First consider a polygon without vertical sides, orient the projection along the x-axis and let the projected range be [a,b]. Let A_L(t) be area to the left of x=t, and P_L(t) arclength of the original polygon boundary on that side; similarly A_R,P_R. Let [t_−,t_+] be the interval of maximum vertical slice length, possibly a point, and choose any t₀ there. Section width is concave, so nondecreasing up to t₀ and nonincreasing after t₀.

The NRY Lemma 2, by translating and scaling its left maximum-width cut, implies for a<t₁<t₂≤t₀,

    A_L(t₁)/A_L(t₂) ≤ P_L(t₁)/P_L(t₂).                   (2)

Justification of reapplication: truncate the original polygon at x=t₂. For generic t₂ not aligned with a vertex, its upper and lower lines at the cut have slopes U',L' with U'≥L' since width is nondecreasing. Extend the cap slightly to the right by a triangular cap terminating at one point: choose c between L' and U'; with positive width w at t₂ and any extension length ℓ>0, choose upper continuation slope c−w/(2ℓ) and lower slope c+w/(2ℓ). The upper continuation satisfies concavity and the lower convexity; their endpoints coincide at x=t₂+ℓ. The resulting full polygon is convex, no vertical sides, and its maximum vertical width is at t₂. Its left cap boundary except the artificial vertical cut is exactly the original left arclength. Thus NRY Lemma 2 applies literally to this polygon and gives (2). Continuity of area and projected arclength removes the generic t₂ condition. Reflection gives the analogous right-tail result, that A_R(t)/P_R(t) is nonincreasing for t≥t₀.

Write F_I,F_B for the projected CDFs. They are continuous on the whole interval for the current polygon assumption. On the left half the ratio F_I/F_B is nondecreasing, by (2) and constant total normalizations. On the right half the ratio (1−F_I)/(1−F_B) is nonincreasing. If F_I(t₀)≤F_B(t₀), the left ratio is at most one throughout the left half; on the right the tail ratio starts at least one and decreases, so the CDF difference can only change once from nonpositive to nonnegative, possibly with equality intervals. If the opposite inequality holds at t₀, the right side is nonnegative throughout, and the nondecreasing left ratio again allows only one permitted sign crossing. This establishes the weak single-crossing property, independent of any centroid hypothesis. It does not assert the crossing point equals t₀.

For arbitrary K and this fixed projection direction choose Hausdorff-convergent polygons without sides perpendicular to the projection axis. Such polygons are obtained by directional approximation and tiny rotation. Normalized area measures converge weakly, as do normalized boundary measures (standard continuity of perimeter and boundary arclength under Hausdorff convergence of full-dimensional convex planar bodies; e.g. via parametrization by convex boundary curves or support-measure continuity). Their projected CDFs converge at continuity points of the limiting CDFs, and all supports stay uniformly compact. The separating crossing locations of the polygons admit a subsequence converging to t*. At every continuity point less than t*, FI≤FB, and at every continuity point greater than t*, FI≥FB. Extend on the open intervals by right continuity; no condition at one t* is needed in the integral argument. This avoids requiring that the approximants have equal centroids, which need not be true.

Now equality EI=EB gives equal projected means. For a hinge (x−r)_+, its expectation difference is
    E(I_u−r)_+−E(B_u−r)_+=−∫_r^∞ (F_I−F_B)(t)dt.
If r≥t*, this is nonpositive. If r<t*, use equal means, i.e. total integral of F_I−F_B is zero, and rewrite as ∫_{−∞}^r(F_I−F_B)≤0. Thus projected convex order follows by hinge characterization. This is the weak Ohlin lemma (same source prior). Since B is supported on ∂K, Section 1 gives the full two-dimensional order I<=cx B.

The separate-argument convex expectation theorem then follows by independent replacement: condition on the other coordinates, apply the one-vector comparison to each independently interior-distributed argument, and repeat. A finite separately convex function is continuous and bounded on the compact product domain (standard separate convexity local boundedness on boxes), or restrict to integrable test functions with the relevant conditional expectation inequality. This recovers the planar intended conclusion without the false unrestricted projection lemma; no higher-dimensional extension is asserted.

## 5. Scope and release guidance.

The actual error is the unrestricted auxiliary lemma and unsupported precise crossing location, not a counterexample to Tokmachev's planar equal-centroid theorem. The repair uses existing published NRY cap inequality and the prior Bhandari finite phenomenon, extending to arbitrary boundary-supported probability laws by a direct roof/hinge argument. The finite O(m²) arbitrary-weight certificate and dimension-sharp spherical support obstruction are reusable consequences. No claim that the source's general equal-centroid geometric conjecture or all-p moment problem is answered outside the planar setting. Priority of the specific measure extension remains provisional because Bhandari thesis full text was not available, so publish only after independent audits, explicit source credit and any additional conventional prior found.