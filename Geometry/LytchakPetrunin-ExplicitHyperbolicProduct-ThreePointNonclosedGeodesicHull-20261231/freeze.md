# An explicit nonclosed three-point geodesic hull in the symmetric Hadamard manifold H²×R

## 1. Exact result and source context

Let H² be the real hyperbolic plane of curvature −1 and let M=H²×R with its Riemannian product metric. For a set P⊂M, the ordinary geodesic convex hull is the smallest set containing P and all unique geodesic segments between its points, with no closure required. Write H(P) for it, and K(P)=overline(H(P)) for its metric closure (also convex).

**Theorem.** There is an explicit family of nonclosed ordinary hulls of three points in the standard, smooth, proper symmetric Hadamard manifold H²×R. Let O∈H² and choose perpendicular unit directions e,n there. Take any a,b>0 with max(a,b)≤1/8 and write
    A=exp_O(be), B=exp_O(−be), C=exp_O(an).
Let the three lifted points be P={(A,0),(B,0),(C,−1)}. Their ordinary hull H(P) is not closed. More strongly, writing
    R=a, L=d(C,A)=d(C,B)=arcosh(cosh a cosh b)>R,
    c=tanh R/tanh L ∈(0,1),
    r_0=artanh(c tanh(L/2))>R/2,
    η=r_0/R−1/2>0,
    δ=min{R/2, r_0, ηR/[2(1−R/L)]}>0,
for every r∈(0,δ), the lower-most point of K(P) above the median point γ(r), distance r from C along [C,O], is not in H(P). Thus a whole continuum of distinct lower-boundary points are omitted from the ordinary hull. In particular a=b=1/8 gives one fixed fully explicit three-point example. Reflection of the vertical coordinate produces the positive-apex version with omitted upper-boundary points.

This is not a first generic noncompactness statement. Lytchak–Petrunin, *About every convex set in any generic Riemannian manifold*, J. Reine Angew. Math. 782 (2022),235–245, arXiv:2103.15189v2, actual Section 1 Main theorem 1.1 and Corollary 1.2 prove the generic nonclosed/noncompact hull phenomenon, settling the generic form of Berger's conjecture (Berger, *A panoramic view of Riemannian geometry*, Note 6.1.3.1). Their Conjecture 1.3 asks whether compactness of every three-point hull forces constant curvature in dimension at least 3. This paper verifies the noncompactness conclusion in the specific non-generic symmetric product H²×R, not the general Conjecture 1.3. In the 2009 MathOverflow question *Example of non-closed convex hull in a CAT(0) space*, https://mathoverflow.net/questions/8473/example-of-non-closed-convex-hull-in-a-cat0-space, Suresh Venkat specifically asks for explicit examples; Anton Petrunin's answer points to the generic smooth phenomenon and later links their paper. The present fixed finite proper smooth example addresses the explicit-example aspect. A separate 2021 MathOverflow question by ccriscitiello, https://mathoverflow.net/questions/406610/maximal-geodesically-convex-function-interpolating-three-points-on-the-hyperboli, explicitly considers isosceles triangles and the epigraph approach in H²×R, asking for a formula for maximal geodesic convex interpolation. We prove nonclosedness of the lifted hull (including their height pattern after vertical reflection), not the requested full interpolation formula.

## 2. Triangle projection and a lower-profile barrier

Work in the future unit hyperboloid model H² in R^{1,2}, Lorentz form [Y,Z]=−Y_0 Z_0+Y_1Z_1+Y_2Z_2. Identify O with (1,0,0), e=(0,1,0), n=(0,0,1). Thus A=(cosh b,sinh b,0), B=(cosh b,−sinh b,0), C=(cosh a,0,sinh a). The plane [Y,n]=0 cuts out their complete base geodesic. The geodesic triangle T=conv_H²{A,B,C} is closed and convex (Klein model), lies in the closed ball d(O,p)≤1/8 by CAT(0) ball convexity, and satisfies u(p):=[p,n]≥0, strictly positive in its interior. The median [C,O] has length R=a and is pointwise fixed by reflection across its complete geodesic line; the reflection swaps A,B and preserves C and T. Triangle geometry is nondegenerate because a,b>0.

Denote H=H(P) and K=K(P). The product geodesics are coordinate geodesics with constant coordinate speeds over the same fraction parameter, so the height is linearly interpolated and the base point traverses its geodesic. Accordingly H projects onto T: it projects into T by convexity, contains all lifts corresponding to [A,B], and geodesics from C to points of [A,B] fill T (e.g. because they are straight chords in Klein coordinates). K also projects exactly onto T by continuity/closedness. Both sets have height between −1 and 0 and lie inside T×[−1,0], compact in the product. K is compact and convex: convexity follows from continuity of geodesic interpolation (in CAT(0) spaces, distance between interpolated points is controlled by interpolated endpoint distances). Define its lower profile
    f(p)= min { t : (p,t)∈K },   p∈T.
The fiber is nonempty compact and f finite with −1≤f≤0; f is geodesically convex on T because geodesics of K connect graph points at the endpoint minima. The reflection in the median line, acting on H² only, preserves P and hence H,K,f. On the interior T°, f is locally Lipschitz, since it is bounded and convex there: for a small closed ball about a point inside T°, any pair in the smaller concentric ball can extend their geodesic in either direction by a fixed interior distance; one-dimensional convexity bounds both slopes by the bounded oscillation divided by that distance. All subgradient arguments below are on this open interior only.

Two explicit barriers:

(1) The continuous set d(C,p)≤L(1+t) is product-geodesically convex on H²×R because d(C,p) is a geodesically convex function in H² and t is affine on product geodesics. It holds at all three given points, so holds on H and its closure K. Thus on the median γ(r), parametrized by distance r from C toward O,
    f(γ(r))≥−1+r/L.                             (1)
In particular f(C)=−1 and f(γ(r))>−1 for every r>0.

(2) We need a barrier certifying f(O)=0 even in the **closed** hull, rather than assuming ordinary face behavior persists. Set v(p)=−[p,O]=cosh d(O,p)≥1, and
    h(p)=sqrt(u(p))/v(p)  on T, zero where u=0.
This continuous function is nonnegative, equals 0 on [A,B] and is positive at C. On u>0, Hess u=u g and Hess v=v g: along any unit hyperbolic geodesic its hyperboloid position has second derivative equal to itself, so each linear coordinate has this Hessian. For tangent evaluation on any vector W, put U=du(W)/u and V=dv(W)/v. Straight differentiation of h gives
    Hess h(W,W)/h = −(1/2)||W||² −(1/4)U² − UV +2V²
                   = −(1/2)||W||² −(1/4)(U+2V)² +3V²
                   ≤ [−1/2+3 tanh² d(O,p)]||W||² <0.
The last inequality uses ||grad log v||=tanh d(O,p) (the radial distance derivative of log cosh), and d(O,p)≤1/8 with tanh r≤r. This also holds at O wherever derivative of v is zero, but u>0 is the only needed smooth region. Thus h is concave on T°; for a geodesic with points on boundary, approximate endpoints from the interior, use continuity of h and geodesic interpolation to extend the concavity inequality to all T. Interior is dense and geodesically convex (Klein triangle); alternatively the geodesic lies where u>0 except base segments. The epigraph of −h/h(C) over T is closed and geodesically convex in the product; it contains P. Hence
    f(p)≥−h(p)/h(C) on T.                        (2)
Therefore f(O)=0 and f vanishes everywhere on [A,B]. Also f along the median is continuous at its endpoints: at C it is bounded below by −1 and above by the linear interpolation from (C,−1) to (O,0); at O use continuity of h in (2), and f≤0.

## 3. Strict deviation from linear interpolation on the median

The base equal side length L=d(C,A)=d(C,B) is determined by the right triangle COA:
    cosh L=cosh a cosh b, L>R=a.
Let θ be the half apex angle at C between median and side CA. Right-triangle hyperbolic formula gives cos θ=tanh R/tanh L=c∈(0,1). For side points A_s,B_s at fraction s∈(0,1) from C toward A,B (distance sL from C), their segment's midpoint lies on the median at distance
    r(s)=artanh(c tanh(sL)) from C.
Indeed reflection swaps those side points so their unique midpoint lies on the median. The right triangle between C, their midpoint and A_s, with right angle at midpoint and angle θ at C, gives tanh r(s)=cos θ tanh(sL). If needed this identity follows directly from their hyperboloid vectors and midpoint normalization. In particular 0<r(s)<R. The scalar F(q)=artanh(c tanh q) is strictly concave for q>0 since its derivative c(1−tanh²q)/(1−c² tanh²q) is strictly decreasing as tanh q increases. As F(0)=0 and F(L)=R, F(sL)>sR. The respective side lifts in H have the same height −1+s by geodesic interpolation from P. Their product midpoint is therefore in H at base γ(r(s)) with height −1+s. Thus
    f(γ(r(s))) ≤ −1+s < −1+r(s)/R.               (3)
At s=1/2 put r_0=r(1/2) and η=r_0/R−1/2>0. This strict deviation is the final contradiction to affine continuation; it is not inferred from a numerical plot.

## 4. Hyperbolic convex functions: tangential projection of subgradients along affine segments

This lemma is crucial because the lower profile is not assumed differentiable. Let D⊂H² be open and geodesically convex, and let F:D→R be locally Lipschitz and geodesically convex. Define the Riemannian subdifferential
    ∂F(p)={g∈T_pH² : F(q)≥F(p)+⟨g,log_p q⟩ for all q∈D}.
It is a nonempty closed convex set. Here are the elementary details needed, including directional attainment. For w∈T_pH², the right directional derivative
    dF_p(w)=lim_(s↓0)(F(exp_p(sw))−F(p))/s
exists and is finite by one-dimensional convexity and local Lipschitz. It is continuous, positively homogeneous and subadditive: the normal coordinate of the midpoint of exp_p(2sw_1), exp_p(2sw_2) is s(w_1+w_2)+O(s²) by smooth differentiation of the geodesic midpoint map at the coincident base pair, whose first derivative is the Euclidean average. Using midpoint convexity of F and local Lipschitz to absorb the O(s²) difference, divide by s and pass to the limit. Continuity follows from local Lipschitz in these smooth coordinates. Thus dF_p is a finite sublinear function. A vector g lies in ∂F(p) iff ⟨g,w⟩≤dF_p(w) for all w: the forward implication follows by small geodesic increments; the reverse follows since the initial one-sided derivative along a segment is no larger than its total increment normalized by the fraction parameter. Hahn–Banach for sublinear functionals supplies such a linear functional, and for any fixed w it can be chosen to attain ⟨g,w⟩=dF_p(w) (extend the linear functional on span w bounded by dF_p there; the bound for the opposite direction follows from subadditivity). The space is a 2D Hilbert tangent space, so identify the linear functional with its vector. The subdifferential is closed/convex as an intersection of halfspaces. This avoids any use of multivariate differentiability of the profile.

**Propagation lemma.** Suppose F is affine as a function of arclength on a base geodesic segment with distinct endpoints e,y∈D and p in its relative interior, at fraction β∈(0,1) from e to y; put ℓ=d(e,y)>0. Given g_p∈∂F(p), there is g_y∈∂F(y) with its longitudinal component (in the parallel frame along the segment) unchanged, and its transverse component multiplied by
    k(β,ℓ)=sinh(βℓ)/(β sinh ℓ)∈(0,1).           (4)
Proof: vary y to y_s=exp_y(sw) for arbitrary w∈T_yH², small s>0 (D open); e stays fixed. Let p_s be fraction β along [e,y_s], still in D by convexity. Convexity and affine equality at s=0 imply
    (F(p_s)−F(p)) ≤ β(F(y_s)−F(y)).
The supporting inequality at p gives lower bound ⟨g_p,log_p p_s⟩ for its left side. Divide by s and let s↓0:
    dF_y(w) ≥ β^−1⟨g_p,J(βℓ)⟩,
where J is the variation Jacobi field along [e,y] with J(0)=0, J(ℓ)=w. Indeed the geodesics are parametrized over the same fraction parameter, then rescale the original parameter by ℓ to arclength; standard differentiability of exp/log gives this variation and derivative. In a parallel frame along the curve, decompose w into tangent/normal components. The tangential Jacobi equation is J_parallel''=0 with boundary values 0,w_parallel, so J_parallel(βℓ)=β PT(w_parallel). The transverse equation in curvature −1 is J_perp''−J_perp=0 with boundary values 0,w_perp, giving J_perp(βℓ)=[sinh(βℓ)/sinh ℓ] PT(w_perp). The directional inequality is therefore exactly the subgradient condition at y for g_y=PT(g_parallel)+k PT(g_perp). Strict k<1 follows from strict convexity of sinh on positive arguments; k>0. Parallel transportation uses the segment, and splitting relative to its oriented tangent or its reverse gives the same orthogonal projections. This proves propagation, including y an endpoint of the affine segment, provided y∈D.

**Projection corollary.** If F is affine along a nontrivial geodesic segment in D and p is in its relative interior, then for every g∈∂F(p) the orthogonal projection of g onto the segment tangent line also belongs to ∂F(p). Indeed choose another point y in the relative interior distinct from p. Choose also e in the segment on the opposite side of p from y, and e' in the segment on the opposite side of y from p, all in D, so p is interior to [e,y] and y interior to [e',p]. Apply the propagation lemma from p to y (fixed e), then y back to p (fixed e'). The longitudinal component is unchanged, transverse multiplied by a fixed product k k'∈(0,1). Repeat; closedness of the subdifferential at p gives the desired projected vector. On an affine segment a longitudinal subgradient at an interior point transports unchanged to any other endpoint in D in the subdifferential, by (4) with zero transverse component. 

These lemmas do not purport to be a general differentiability or smooth supporting-surface assertion. In particular at a nonsmooth affine segment the transverse subdifferential may be nontrivial; only its tangential projection is forced to belong as well.

## 5. Finite geodesic generation of lower points

Define H_0=P and H_(k+1)=∪_{U,V∈H_k}[U,V]. These sets increase (allow coincident endpoints) and H=∪_{k≥0} H_k because the union is convex and contained in every convex set containing P. Membership in H thus has a least finite generation.

If a lower graph point (p,f(p)) with p∈T° is in H, its least generation k≥1 (no original base vertex interior). It lies in the relative interior of a nontrivial product geodesic with endpoints in H_(k−1). These endpoints must have lower heights f at their base points, and f must be affine along the entire projected segment. To see this, write p as fraction-β along the projected segment joining p_1,p_2, where endpoint heights t_i≥f(p_i). The product interpolation and base convexity give
    f(p)≤(1−β)f(p_1)+β f(p_2)≤(1−β)t_1+β t_2=f(p).
As 0<β<1 all inequalities are equality, so t_i=f(p_i). The base endpoints cannot coincide, since then the identical heights would make the two product endpoints identical, contrary to least generation. Convexity of f on a nonconstant base segment and equality with the affine endpoint interpolation at one interior point forces equality on the whole segment: any strict inequality at another point would imply strict inequality at the stated interior point by convexity with the opposite endpoint. Hence the projected segment is affine for f and contains p in its relative interior.

The same argument applies to any interior lower graph point at any finite generation; the chosen endpoints have strictly lower least generation. In particular their base points still lie in T, and if they are in T°, the subgradient lemmas apply; no subgradient claim at ∂T is needed.

## 6. Ascending rigidity on the median

Write g(r)=f(γ(r)), r∈[0,R], a finite convex function of arclength with endpoint values g(0)=−1 and g(R)=0. At any r∈(0,R) its left derivative p_r=g'_−(r) is positive:
    p_r≥(g(r)−g(0))/r≥1/L>0
by one-dimensional convexity and (1). Denote the unit median direction toward O by E_r. 

Suppose the lower graph point at p=γ(r), 0<r<R, is in H. At p choose a subgradient G with ⟨G,−E_r⟩=d f_p(−E_r)=−p_r, using directional attainment from §4. Reflection across the median is an isometry preserving f and the domain T°, and fixes p while reversing the transverse direction. It maps any subgradient to its reflected vector by the logarithm isometry. Averaging with the reflected subgradient (subdifferential convex) gives the purely axial subgradient G=p_r E_r.

Use §5 to choose an affine generating base segment through p, with relative-interior p and endpoints of strictly smaller generation. Near p the segment lies in T°, so its tangent line projection of G is another valid subgradient by §4. If φ is the angle between its unoriented tangent and E_r (choose either orientation), the median component of that projected vector is p_r cos²φ. Any subgradient at p must have median component at least p_r: test its defining directional inequality at −E_r to obtain −⟨G',E_r⟩≤−p_r. Since p_r>0 we conclude cos²φ=1. The projected segment thus lies on the complete median line. Its maximal coordinate endpoint y=γ(r_1) has r_1>r (p relatively interior) and is no farther than R (all base points in T). Affineness and the subgradient G show g(r_1)=g(r)+p_r(r_1−r).

If r_1=R, we have reached the base midpoint and proved affineness of g from r to R. If r_1<R, then y∈T°, and by propagation with zero transverse component (choose an interior opposing endpoint before p so all perturbed endpoints remain in T°), y has the subgradient p_r E_(r_1). The lower graph endpoint at y has smaller generation. Since y is interior and not an original base vertex, use §5 again to choose an affine generating segment through y. By §4 its tangent line projection of p_r E_(r_1) is another subgradient G' at y. Let φ be its angle to the median. Test its global supporting inequality **toward the previous point p**, whose coordinate is smaller:
    f(p)≥f(y)+⟨G',log_y p⟩
        =f(y)−p_r cos²φ d(p,y).
But affineness of the previous segment gives f(p)=f(y)−p_r d(p,y). Because p_r>0 and p≠y, this forces cos²φ≥1. Thus this new segment again lies along the median. Its slope in the increasing median coordinate is p_r, because y lies in its relative interior and the subgradient p_r E_(r_1) gives the same longitudinal slope when tested along both directions of an affine segment. Take its uphill endpoint and repeat.

At each continuation, the median coordinate strictly increases and the least generation strictly decreases. No finite generation-zero point has interior median base; base triangle intersects the complete median line exactly in [C,O] by its Klein-coordinate reflection geometry. Thus the process must terminate at O (not C since coordinate increases), without ever requiring a subgradient on the boundary. The finite successive intervals cover [r,R], with common slope p_r. We have proved:
    If (γ(r),g(r))∈H for 0<r<R, then g is affine on [r,R],
    and its endpoint value g(R)=0 implies
        g(q) = [(R−q)/(R−r)] g(r), r≤q≤R.          (5)
No differentiability of g at r or f at the intermediate points was assumed. Positivity of p_r and the **uphill** direction are essential for the supporting-inequality sign in the recursion.

## 7. A continuum of missing points

Take r_0 and η from §3. Equation (3) gives
    g(r_0) ≤ −1+1/2 = −(R−r_0)/R−η.               (6)
If the lower graph point at a median coordinate r∈(0,r_0) were in H, (5) combined with distance barrier (1) would imply
    g(r_0) = [(R−r_0)/(R−r)]g(r)
          ≥ −(R−r_0)(1−r/L)/(R−r)
          = −(R−r_0)/R − D(r),
    D(r)= (R−r_0) r(1−R/L)/(R(R−r)).
For r<R/2, D(r)≤2r(1−R/L)/R. By the announced choice
    δ=min{R/2,r_0,ηR/[2(1−R/L)]}>0,
every r∈(0,δ) yields D(r)<η, contradicting (6). Thus each such lower graph point is in the closed hull K by its definition and not in H. Distinct r yield distinct base points and hence distinct omitted points. This proves the theorem with explicit input coordinates and explicit interval length. We do not claim a formula for their lower heights f(γ(r)); only their existence in K and exclusion from H for every r in the stated interval.

Height reflection of the product is an isometry. Hence the triangle with heights 0,0,+1 also has nonclosed ordinary hull, with omitted upper boundary points. This observation addresses the particular lifted geometry of the 2021 interpolation discussion but does not identify maximal convex interpolation for that positive height pattern.

## 8. Priority and scope

Actual primary Lytchak–Petrunin arXiv:2103.15189v2 HTML Section 1 lines35–58, Theorem1.1, Cor1.2 and Conj1.3, published DOI10.1515/crelle-2021-0058: generic hull noncompactness is prior, and constant-curvature characterization remains the larger stated conjecture. In their proof (lines144–147), the standard ordinary iteration and extreme-point argument are prior. Our product-specific proof uses an exact subgradient contraction/propagation mechanism that does not require generic curvature; we explicitly do not claim to solve Conj1.3 for arbitrary metrics. Actual MO8473 answer by Petrunin links this generic paper; current MO406610 asks explicit interpolation formula and has no answers in direct page, but we make no formula claim. Berger's original conjecture credited through direct published LP statement.

Own repository exact “hyperbolic nonclosed hull” search yielded zero; own exact 2103.15189 hits only earlier flat-torus ordinary hull distinction/orthogonal lattice criterion manuscripts (distinct ambient geometries). Raw WRS/AIRR exact 406610, 2103.15189 and hyperbolic/nonclosed/hull string patterns zero in source/title. Targeted historical/current searches for explicit finite nonclosed hull in H²×R, product hyperbolic lifted geodesic triangle and geodesic convex interpolation returned MO, generic Lytchak–Petrunin and positive-definite-matrix hull questions, not the above explicit family. Separate independent mathematical and prior checks requested. No general hyperbolic product hull classification, no explicit interpolant formula, no general variable-curvature conclusion. 
