# Sagmeister Conjecture 4.3 fails in every odd order at small hyperbolic width

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review.

## 1. Exact published question

Ádám Sagmeister, *On the perimeter, diameter and circumradius of ordinary hyperbolic reduced polygons*, Canadian Mathematical Bulletin 68 (2025), 950–965, DOI 10.4153/S0008439525000189; arXiv:2410.03666v2, https://arxiv.org/pdf/2410.03666 , p7 numbered Conjecture 4.3. The published conjecture asserts that the perimeter of every ordinary reduced hyperbolic n-gon of fixed Lassak minimal width w is **at most** that of the regular n-gon of the same width, with equality only for regular. The direction is maximality, not minimality. This contrasts with the known Euclidean/Spherical regular-minimizer result, as the author's text explicitly notes. Marek Lassak's preceding paper *Reduced polygons in the hyperbolic plane*, Arch. Math. 123 (2024), 329–337, arXiv:2401.07831v4 §5, had asked whether nonregular ordinary reduced hyperbolic n-gons have larger perimeter than the regular one.

Theorem A below gives a negative answer to Sagmeister's Conjecture 4.3 in **every fixed odd n≥5 and every sufficiently small positive width**. More strongly the regular polygon is not even a local maximum, since there are arbitrarily nearby exact ordinary reduced n-gons of its width with strictly larger perimeter. The source's n=3 uniqueness is unaffected. The arbitrary-width global minimality question of Lassak is not settled here.

The method is a controlled deformation through constant-curvature geometry. The radial Jacobian of the designated altitude constraints is strictly diagonally dominant at regular Euclidean polygons. The implicit function theorem therefore gives a smooth angular-parameter family that persists at small negative curvature. An independent support-width argument, including vertex-supported lines where hyperbolic width is not symmetric, establishes that the imposed equal altitudes are the **actual** minimal width. The Euclidean strict Jensen inequality and its Hessian then give the opposite perimeter inequality.

## 2. Definitions, exact theorem

Use the convention of Lassak arXiv:2401.07831, Claim 1 and §2: for a line L supporting a hyperbolic convex body K, its width determined by L is the largest hyperbolic distance from L to a point of K; the minimum over all supporting lines is Δ(K). This is the source's specific width, not distance between arbitrary bounding lines or a different hyperbolic width convention. A convex odd n-gon with cyclic vertices v_i, n=2m+1, is ordinary reduced if for every i the perpendicular foot t_i of v_i on the opposite side line through v_(i+m),v_(i+m+1) lies strictly in that side and d(v_i,t_i)=Δ(K). Such polygons are reduced by Lassak Theorem 1. Indices throughout are modulo n. In Euclidean geometry use ordinary supporting-line width and same opposite altitude condition.

**Theorem A.** Fix odd n≥5. There exists w_n>0 such that for all 0<w<w_n the regular ordinary reduced n-gon Q_(n,w) in the unit-curvature hyperbolic plane H² has, in every neighborhood of itself in the space of cyclic vertex lists, a nonregular ordinary reduced convex n-gon P of the same actual thickness w satisfying

    perim(P) > perim(Q_(n,w)).

Moreover there is a constant c_n>0 and, for all sufficiently small w, a choice of P with perimeter excess at least c_n w. The constants are existential and not claimed optimal.

## 3. Smooth exact altitude family, including zero curvature

Write θ_i^0=2πi/n, u_i=(cos θ_i^0,sin θ_i^0), c=cos(π/n)∈(0,1), R=1/(1+c). The regular Euclidean vertices R u_i have opposite side on the line u_i·x=−Rc; their altitudes equal one. The perpendicular feet are side midpoints. Near this vertex list use polar coordinates

  v_i = r_i (cos(θ_i^0+δ_i), sin(θ_i^0+δ_i)).

The r_i>0 are near R and δ_i near zero, with cyclic strictly convex order preserved. Let ε denote the curvature scale, using the scaled Klein disk coordinates v with |εv|<1. The corresponding point of the unit-curvature hyperboloid is

  X_ε(v) = (1, εv) / sqrt(1−ε²|v|²),

with Lorentz form ⟨(t,v),(s,y)⟩_L=−ts+v·y. Klein straight segments correspond to geodesic segments. Distances in unit-curvature H² divided by ε, for ε>0, converge to Euclidean distances in these v-coordinates. Define the limiting ε=0 geometry to be Euclidean, and parameterize analytic scalar quantities by their even extension in ε near zero.

For a Euclidean line n·x=h, with unit inward planar normal n and signed offset h, choose its spacelike hyperboloid unit normal

     U_ε = (εh, n) / sqrt(1−ε²h²).

Signed hyperbolic distance to its corresponding geodesic has sinh equal to Lorentz pairing with this normal. Consequently the signed **scaled** distance of v to the line is

  D_ε(v;n,h) = (1/ε) asinh(
      ε(n·v−h) /
      [sqrt(1−ε²|v|²) sqrt(1−ε²h²)] ).

At ε=0 the expression extends analytically to n·v−h, using the analytic even Taylor series of asinh(εz)/ε. Opposite-side unit normals and offsets are smooth functions of the vertices in a neighborhood of the regular polygon, choosing the normal pointing toward the polygon interior (at the regular vertex i's opposite side this is u_i). Define H_i(r,δ,ε) by the displayed signed scaled distance of v_i to its opposite side. These functions are jointly real analytic near (r_i=R,δ=0,ε=0).

We solve all H_i=1 exactly. At the Euclidean baseline, radial variation r→r+s a, δ fixed zero, gives

   (d_r H_i)a = a_i + (c/2)(a_(i+m)+a_(i+m+1)).

Indeed write opposite line points v_j,v_k, midpoint M=(v_j+v_k)/2, inward n=u_i at baseline; altitude (v_i−M)·n. The n derivative term vanishes since v_i−M is purely parallel to u_i and unit n has perpendicular derivative. The remaining terms use u_i·u_j=u_i·u_k=−c and u_i·u_i=1. The resulting circulant radial Jacobian is I+B with ℓ∞ operator norm ||B||≤c<1, invertible by Neumann series. Therefore the real-analytic implicit function theorem gives unique radial functions r=r(δ,ε) near R with all H_i=1, for every sufficiently small δ and ε. At δ=0 all r_i equal by cyclic symmetry and uniqueness, so this is the regular (centered) polygon branch. Unit-curvature H² altitudes of the constructed polygons are exactly ε for ε>0.

Convexity and strict cyclic order in Klein coordinates persist under small variations. Orthogonal feet and all scaled lengths depend continuously on (δ,ε) down to ε=0. For example the orthogonal projection of hyperboloid X onto the hyperplane with unit spacelike normal U is

     (X−⟨X,U⟩_L U) / sqrt(1+⟨X,U⟩_L²);

taking Klein spatial/time ratio divided by ε gives an analytic extension with Euclidean perpendicular projection as its limit. Each foot was interior at the baseline, so this remains true. In particular lengths along the opposite side from the foot to its two endpoints, divided by ε, stay near the same strictly positive Euclidean half-side length. This strict uniform interior condition will be used in the next section.

Pairwise scaled distances between distinct near-regular vertices are also analytic near ε=0. One elementary justification uses

 d_H(X_ε(v),X_ε(v')) =
      2 asinh sqrt([−⟨X_ε(v),X_ε(v')⟩_L−1]/2).

The quotient inside the square root by ε² has positive limit |v−v'|²/4, giving an analytic even extension of distance/ε. Thus scaled perimeter is analytic in all angular variables and ε, with its Euclidean perimeter as limit.

## 4. Actual minimum supporting-line width

The designated altitudes alone cannot be substituted silently into Lassak's ordinary reduced definition, since that definition requires actual minimum width. Here we verify this independently for the entire small (δ,ε) family.

First at the regular Euclidean baseline every opposite side has exactly one farthest vertex, namely v_i. Its distance is one and all other vertex distances to that side are strictly less than one. By finite continuity of scaled distances, the same strict gap holds throughout a neighborhood of the baseline. Hence when ε=w>0 every side-support line of the constructed polygon has largest vertex distance exactly w. The distance from a supporting line to any point in a convex polygon has its maximum at a vertex in H²; this follows directly from hyperboloid geodesic interpolation: for two points of geodesic distance L, the point at fraction t is (sinh((1−t)L) X + sinh(tL)Y)/sinh L, a positive linear combination whose coefficients sum at most one. The pairing with the inward spacelike normal, nonnegative on the supported polygon, is therefore at most the larger endpoint value. Iteration over its convex hull proves the assertion (or use a triangulation). Thus side-supported widths are exactly w.

Every remaining supporting line passes through a vertex p. Its inward unit normal in the hyperbolic tangent plane at p runs over the closed arc between inward normals of its two adjacent side lines, of angular length less than π. Let q_− and q_+ be the two endpoints of the side opposite p, and f the perpendicular foot of p there. By the altitude equations d(p,f)=w and f lies interior. Write

 a=d(q_-,f)>0,quad b=d(q_+,f)>0,quad
 u=(a+b)/2,quad eta=(a-b)/2.

By the preceding continuity we may shrink the common parameter neighborhood so that |η|≤u/2, and cosh w<2. This comparison follows from the strictly equal positive scaled limiting a,b at the regular baseline.

In an orthonormal Lorentz frame put p=(1,0,0), f=(cosh w,sinh w,0), and T=(0,0,1), a spacelike unit tangent along the geodesic q_-q_+ at f. Then q_-=cosh a f−sinh a T and q_+=cosh b f+sinh b T. A unit spacelike normal to a line through p is N=(0,cos θ,sin θ). Its signed sinh-distances from the q's are

  s_−(θ) = sinh(w) cosh(a) cos(θ) − sinh(a) sin(θ),
  s_+(θ) = sinh(w) cosh(b) cos(θ) + sinh(b) sin(θ).

Both are positive throughout the inward normal arc for p, including side endpoints, because q_± are nonadjacent to p for n≥5 in a strictly convex polygon. Each function is strictly concave as a function of the angular parameter on that arc (its second derivative is its negative). The maximum of the two has its minimum at an endpoint of the arc or at a tie s_−=s_+: partition the arc into dominance intervals separated by zeros of the difference of these two sinusoids (at most one zero on an arc of length <π, unless the functions identically equal, which the positive sin coefficients exclude). On each interval the maximum is one strictly concave function. At either side endpoint of the normal arc one of q_± is the exact designated opposite vertex for that adjacent side, so the maximum is at least sinh w.

At a tie, subtraction gives tan θ = sinh w tanh η, and positivity of the equal values implies cos θ>0 (for instance eliminate sin θ by positive weights from the first two equations). Substitution yields

  s_−(θ)/sinh(w) = s_+(θ)/sinh(w)
       = cosh(u)/sqrt(cosh²(η)+sinh²(w)sinh²(η))
       = cosh(u)/sqrt(1+cosh²(w)sinh²(η)).

For clarity, use cosh a−sinh a tanh η = cosh(a−η)/cosh η=cosh u/cosh η. The displayed ratio is strictly greater than one: |η|≤u/2, cosh w<2 and sinh u = 2 sinh(u/2)cosh(u/2)>2 sinh(u/2) imply sinh u>cosh w sinh|η|. Hence all vertex-supported lines have width at least w. Combining with the side-supported calculation gives Δ(P)=w exactly. Thus the entire family consists of genuine ordinary reduced polygons of width w by the definition and Lassak Theorem 1. This argument explicitly handles the difference between hyperbolic directional width and its reverse, and does not presume the conclusion of Theorem 1 to identify thickness.

At ε=0 the analogous elementary support-width conclusion is also immediate: the same vertex-supported two-function argument uses Euclidean signed distances, equal at their tie with ratio one exactly. Alternatively the minimum Euclidean polygon width is attained on a side. All altitude and foot assertions remain valid in Euclidean geometry.

## 5. Euclidean strict perimeter comparison and Hessian

We recall the classical Euclidean geometry behind Lassak's strict regular-minimizer result (M. Lassak, *Reduced convex bodies in the plane*, Israel J. Math.70 (1990),365–379; this prior is cited explicitly by Sagmeister §4). For completeness a self-contained local derivation applies to our family, so no unresolved inequality is imported.

Consider a member of the Euclidean ε=0 exact-width family. Let n_i be the inward unit normal to its opposite side, with angular lift γ_i close to θ_i^0. For j=i+m+1 mod n, the oriented rotation from n_i to n_j has angle π+φ_i where φ_i close to π/n is positive. Choosing consistent lifts including wrap-around, the sum over i of those rotations gives Σ φ_i=π exactly. The diagonal v_j−v_i has dot products −1 with n_i and +1 with n_j, since v_j is on i's opposite side and conversely v_i is on j's opposite side. Consequently this diagonal is parallel to n_j−n_i, and has length sec(φ_i/2). Its perpendicular-side component gives

       |t_i−v_j| = |t_j−v_i| = tan(φ_i/2).

Indeed, the diagonal's component of magnitude one along n_i and tangent leg form a right triangle; n_j−n_i makes angle φ_i/2 with −n_i. The side opposite i has endpoints v_(i+m),v_(i+m+1); distance from t_i to the latter is tan(φ_i/2), and from t_i to the former is tan(φ_(i+m)/2) by the same reciprocal right-triangle relation. All feet interior, so summing exact side lengths gives

       P_E(δ) = 2 Σ_i tan(φ_i(δ)/2).

At δ=0 all φ=π/n. Since tan(x/2) strictly convex for x∈(0,π), Jensen gives P_E≥2n tan(π/(2n)), with equality only when all φ_i equal. In that case the corresponding differences of the normal angles are exactly the regular ones. Since gcd(m+1,n)=1, recurrence i→i+m+1 implies that all n_i rotate from their baseline by the same angle. The side lengths are equal by the tangent formula, hence the polygon is regular up to congruence. This supplies strict comparison for any near-regular noncongruent member.

For the stronger local conclusion choose the single angular perturbation δ_i(s)=s cos(2θ_i^0), and define

  F(s,ε) = perim_H²(P_(δ(s),ε))/ε

with analytic Euclidean extension as established. At ε=0 the tangent of the Euclidean vertex family along this perturbation is not the tangent of an infinitesimal rigid motion. In Euclidean polar coordinates around the baseline center the angular component of a translation vector a and a rotation of rate ω is a·u_i^⊥/R+ω, which lies in span of the sampled 1,cos θ_i^0,sin θ_i^0. The sampled cos(2θ_i^0) is nonzero and orthogonal to that span for odd n≥5 by finite roots-of-unity orthogonality. Thus the angular tangent cannot arise from a rigid motion.

At least one φ'_i(0) is nonzero. Otherwise their derivative differences imply all normal-angle derivatives identical by gcd(m+1,n)=1; subtract the corresponding infinitesimal rotation. The first derivative of every side direction is then zero. Also the exact tangent formula shows every side length derivative zero. Hence each edge vector derivative is zero, so all vertex derivatives equal a common translation, contradicting the just-proved angular tangent fact. Because Σ φ_i(s)=π, differentiation of the Euclidean perimeter formula yields

       F_ss(0,0) = sec²(π/(2n)) tan(π/(2n)) Σ_i [φ'_i(0)]² > 0.


Indeed f(x)=2 tan(x/2) has f''(x)=sec²(x/2) tan(x/2).


For all sufficiently small ε, F_{ss}(0,ε)>0 by analyticity. Also F_s(0,ε)=0 exactly: the full scaled perimeter function of angular variables at δ=0 has cyclic-shift invariant gradient by rotating through 2π/n, relabeling, and uniqueness of radial solution; hence each coordinate of that gradient is equal. A simultaneous shift of all δ's is a rigid rotation preserving perimeter, so the sum of its gradient entries is zero, and the gradient vanishes. Thus along our fixed nontrivial angular direction the regular branch has positive second variation for every sufficiently small positive ε. Taylor's theorem proves that sufficiently small nonzero |s| yields F(s,ε)>F(0,ε); actual hyperbolic widths of both polygons are ε by Section 4. This proves the local failure of maximality asserted in Theorem A, including arbitrarily nearby counterexamples. A regular congruent polygon could not have increased perimeter.

For the uniform excess statement choose one fixed sufficiently small nonzero s_* with F(s_*,0)>F(0,0). By continuity F(s_*,ε)−F(0,ε)≥c_n>0 for all sufficiently small ε. Multiplying by ε=w proves the excess at least c_n w. This completes the counterexample proof. No sharp numerical threshold w_n is claimed, and we do not assert the regular polygon is a global minimum throughout that range.

## 6. Separate elementary source formula correction (not needed above)

Sagmeister §4 Theorem 4.2 states that the explicit function p_w(x) is strictly increasing and strictly convex on (0,π). The strict global convexity part, literally on the stated interval, is false for every w>0. (This auxiliary observation is independent of any realizability restrictions on the polygon angles.) Put t=tanh w, q=t² and z=cos x. From the source's own definition,

 p_w(x)=arcosh C(z),
 C(z)=[1−z+sqrt((1+z)²−4qz)]/[2 sqrt(1−q)].

At z=−1, C=e^w>1, the square root is 2t>0, and

 C'(−1)=(−1−t)/[2 sqrt(1−q)]<0.

Since z'(π)=0 and z''(π)=1, the smooth one-sided extension has

 p_w''(π)=C'(−1)/sqrt(e^(2w)−1)<0.

Continuity gives negative second derivative on a nonempty interval immediately to the left of π. Thus the literal analytic-function convexity statement fails as printed. No assertion is made here that the entire near-π interval is geometrically attainable by the source angles, nor that an erratum has been accepted. Theorem A uses neither the disputed derivative nor the formula p_w.

## 7. Source, credit and publication limitations

Direct primary documents checked 26 December 2026: Sagmeister 2410.03666v2 printed p7 Conj4.3 and Thm4.2; Cambridge published paper DOI 10.4153/S0008439525000189, §4 (same direction and formula); Lassak arXiv2401.07831v4 pp2–3 Claim1 and Thm1, p8 §5 original larger-perimeter question; Euclidean regular minimality explicitly credited by Sagmeister and attributed to Lassak 1990, and independently derived locally above. Sagmeister arXiv2403.11360v2 concerns area maximality, not perimeter, and is not contradicted. No claims about nonordinary or even-sided hyperbolic reduced polygons, other width notions, all widths, diameter/circumradius open problems, or an accepted correction. The n=3 known case is excluded.

Exact internal repository source-ID search 2410.03666 returned no match. Conventional indexed searches for Sagmeister's Conj4.3, hyperbolic reduced polygon perimeter counterexample and small width, including site:aixiv.org exact terminology, located source and related papers but no exact resolution; absence from indexed searches is not comprehensive specialist priority evidence. A separate direct archive gate is required where authorized. The Euclidean formula, hyperboloid geometry, implicit function theorem and standard finite roots-of-unity facts are established mathematical tools, not novelty claims. Candidate prose proof, no Lean/external peer review claim.

