# Smooth balls of vanishing volume with uniformly bounded mean curvature in every dimension at least three

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `dc8eb728017c8c01c070a52b8425d2f71d511c5a8ce79f435ce7114062539a2d`. No external review or settled priority.

Internally audited mathematical theorem, 26 December 2026. Prior explicitly credited: K. Pankrashkin and N. Popoff, *Mean curvature bounds and eigenvalues of Robin Laplacians*, Calc. Var. PDE 54 (2015), 1947–1961, arXiv:1407.3087 §1 asks whether a smooth domain with connected boundary has maximal mean curvature at least that of the equal-volume ball. Ferone, Nitsch and Trombetti, *On the maximal mean curvature of a smooth surface*, C. R. Math. 354 (2016), 891–895, DOI 10.1016/j.crma.2016.05.018, arXiv:1604.06042, Theorem 1.1 and Corollary 1.2 directly answered this negatively in ambient dimension three, even ball-diffeomorphic domains with C^{1,1} boundary; their planar antecedent is positive. They use a nodoid and revolved circular arcs and prove bounded absolute mean curvature, area tending to 8π, volume tending to zero, and disappearance of unit-volume L^p norms for p>2. We do not claim the original negative answer or those three-dimensional consequences as new. Here is an explicit smooth generalized-catenoidal neck construction in every ambient dimension n≥3, giving the full n≥4 extension and a C∞ version in dimension three, including explicit closed-ball diffeomorphism and the corresponding all-dimensional L^p threshold. Direct conventional searches for all-dimensional versions of the 2016 construction and exact source names located its three-dimensional theorem and unrelated larger-dimensional results, but no direct all-n statement. Internal repo exact source ID 1604.06042 search returned none. Priority of extension remains provisional, no first-proof or expert-validation claim.

## 1. Theorem

For each fixed integer n≥3 there exist bounded domains Ω_ε⊂R^n with C∞ boundary, whose closures are smoothly diffeomorphic to a closed n-ball, such that as ε↓0,

 |Ω_ε|→0,   H^{n−1}(∂Ω_ε)→2 H^{n−1}(S^{n−1}),
 sup_{ε small} ||H_{∂Ω_ε}||_{L∞}<∞.

Use normalized scalar mean curvature (sum of n−1 principal curvatures divided by n−1); all bounds are independent of orientation because absolute value is used. Moreover the domains are contained in a fixed bounded ball, and can be chosen as subsets of shrinking concentric shells about the unit sphere with a single connected opening. In particular, after dilation to volume one, their mean-curvature L^p norms tend to zero for every p∈(n−1,∞], including the signed maximum (which is nonnegative for bounded smooth domains). This proves that for every ambient n≥4 the Pankrashkin–Popoff connected-boundary inequality fails even with smooth closed-ball topology, and sharpens the regularity/construction in n=3 relative to the credited negative result. The critical and smaller p regimes are not asserted.

The proof uses the elementary n-dimensional rotationally symmetric minimal catenoid, shallow graph gluing, and an explicit collar parameterization. We provide all geometric and uniform curvature estimates.

## 2. Construct the punctured thin shell and catenoidal join

Write x=(x',z)∈R^{n−1}×R, r=|x'|, m=n−2≥1. Fix a small constant δ>0, for instance δ=1/16. Put h=√ε as ε↓0. Start with the spherical shell

 A_h={1−h<|x|<1+h}.

In the upper cap with r<3δ, its outer and inner boundary graphs are
 z_±(r)=sqrt((1±h)²−r²), 
 F_h(r)=(z_+(r)+z_−(r))/2,
 D_h(r)=(z_+(r)−z_−(r))/2>0.

For small h these are smooth radial functions (even power series at r=0) with F_h converging in C² on [0,3δ] to F_0(r)=sqrt(1−r²), D_h=O(h) in C² there. The derivatives of F_h satisfy |F_h'|≤C r, |F_h''|≤C. Also D_h≥h, by differentiating sqrt(a²−r²) with respect to a, whose derivative a/sqrt(a²−r²)≥1 for the parameters considered.

For r≥ε let
 g_ε(r)=∫_ε^r [ (s/ε)^(2m)−1 ]^(−1/2) ds.                     (1)
This is the height function of the upper half of a minimal rotational catenoid with waist ε; the lower half has negative height. Its derivative p(r)=g_ε'(r)>0 for r>ε satisfies
 p' = −m p(1+p²)/r.                                              (2)
Consequently the normalized mean curvature of the graph ±g_ε is zero for r>ε. At the neck the two branches join smoothly: the inverse profile r(w) solves
 r''(w)=m(1+r'(w)²)/r(w), r(0)=ε,r'(0)=0.
This regular ODE solution is smooth, even (uniqueness under w→−w), and satisfies first integral 1+r'²=(r/ε)^(2m), obtained by differentiation. Its increasing branch at positive w is exactly the inverse of (1). This also establishes smoothness of g_ε(r)^2 as a function of r near ε, with simple zero and derivative 2ε/m there: by the smooth analytic ODE, r(w) is an even analytic function with r(w)=ε+[m/(2ε)]w²+O(w⁴), and invert it as a function of w². Every r>ε below the catenoid's finite radius under consideration is represented by the solution of this first integral, so no global extension beyond this patch is needed.

For ε<r<2ε the integrand in (1) is bounded by C_m sqrt(ε/(r−ε)). For r≥2ε it is bounded by C_m(ε/r)^m. Thus sup_{r≤3δ} g_ε(r) ≤ C ε log(1/ε) if m=1, and ≤C_m ε if m>1. In particular g_ε(r)≤h≤D_h(r) for sufficiently small ε. On any fixed annular interval away from zero the derivatives up to order two of g_ε tend to zero by (1)–(2), and g_ε itself tends to zero there as well.

Choose smooth radial cutoff ζ(r), identically zero for r≤δ/2, identically one for r≥3δ/4, with 0≤ζ≤1. For ε≤r≤δ define
 D_ε^*(r)=(1−ζ(r))g_ε(r)+ζ(r)D_h(r).
Positive for r>ε and zero at ε, this function is ≤D_h, agrees with g_ε near waist, and exactly matches D_h for r near δ.

Define Ω_ε by modifying only the upper cap of A_h: in r<δ and z>0, retain precisely points with r>ε and
 F_h(r)−D_ε^*(r)< z <F_h(r)+D_ε^*(r),
 and use the original A_h elsewhere. More formally glue these open pieces along the region r near δ where the graph inequalities equal the original shell; at z=0 the modified region is disjoint from the shell since δ small and z_− uniformly positive. Ω_ε is open because r=ε has no nonempty interval and the graph gap tends to zero there. It is a subset of A_h, nonempty and bounded, with volume≤|A_h|=O_n(h)→0; the unmodified part ensures positive volume. Its two spherical boundary sheets join through the smooth neck exactly once in the top cap. Away from waist graphs are C∞, and agree exactly with the original sphere sheets on a transition neighborhood; at waist use the smooth catenoid profile under the smooth local diffeomorphism (x',w)↦(x',w+F_h(|x'|)) (r=ε>0). The construction is embedded because both graph sheets are disjoint for r>ε, join only at the waist, and all upper points remain separated from the lower spherical cap. Thus ∂Ω_ε is C∞.

## 3. Uniform mean curvature despite a shrinking waist

For a radial graph z=f(r) in R^n, the absolute scalar mean curvature is
 (1/(n−1)) | f''/(1+f'^2)^(3/2) + m f'/(r sqrt(1+f'^2)) |.      (3)
Its n−2 rotational principal curvatures contribute the second term, and meridian curvature the first. Orientation signs do not matter here. For r∈(ε,δ/2] our two boundary graphs are f=F_h±g_ε. Set q=F_h'(r), P=±p(r), so P'=−mP(1+P²)/r. The expression in (3) for the unperturbed ±g is zero. We bound its perturbation by the graph derivative q.

Let A(P)=(1+P²)^−3/2, B(P)=P/sqrt(1+P²). We have |B'|≤1. Since |q|≤Cr on the fixed cap, q is uniformly bounded, and the mean-value theorem plus comparability of 1+|P+θq| with 1+|P| for θ∈[0,1] gives
 |A(P+q)−A(P)|≤C |q|/(1+|P|)^4.
Indeed |A'(v)|=3|v|/(1+v²)^(5/2)≤C/(1+|v|)^4. Hence subtracting the zero catenoid expression,
 |(P'+F_h'')A(P+q)−P'A(P)|
 ≤ |F_h''|+C [m |P|(1+P²)/r] |q|/(1+|P|)^4 ≤ C_n,
 by |q|/r≤C. The rotational term difference is
 (m/r)|B(P+q)−B(P)|≤m|q|/r≤C_n.
Thus absolute mean curvature is uniformly bounded up to the waist, where continuity of the smooth surface yields the same bound. Notice individual principal curvatures may diverge: cancellation in the mean is essential. The estimates do not assert a uniform bound on the second fundamental form.

On δ/2≤r≤δ, the C² bounds for F_h, D_h, g_ε and fixed cutoff give uniformly bounded derivatives, and 1/r is bounded; (3) yields a uniform bound. On the remaining spherical sheets curvatures have absolute value 1/(1±h)≤2. This completes the global bound.

## 4. Boundary area converges to that of a doubled unit sphere

The unmodified parts are spheres of radii 1±h without their top caps r<δ, so their areas converge to the corresponding two unit-sphere complements. The modified patch area consists of the area integrals of its two graphs with factor |S^{n−2}|:
 ∫_ε^δ r^m sqrt(1+(F_h'±(D_ε^*)')²)dr.
The neck circle/sphere itself is lower-dimensional and has zero (n−1)-measure. For r≤δ/2, (D_ε^*)'=p, and the integrand difference compared with F_h alone is bounded in absolute value by r^m p(r), since v↦sqrt(1+v²) is 1-Lipschitz. From the bounds after (2),
 ∫_ε^{2ε} r^m p(r) dr = O(ε^(m+1)),
 ∫_{2ε}^{δ/2} r^m p(r) dr = O(ε^m).
Both tend to zero. On the remaining fixed transition annulus derivatives of D_h and g_ε tend uniformly to zero, as do the functions themselves; hence (D_ε^*)'→0 uniformly there. Since F_h'→F_0' uniformly and the missing r∈[0,ε] contribution tends to zero, each graph area converges to the area of one top cap of the unit sphere. Summing all pieces yields exactly 2|S^{n−1}|.

## 5. Explicit smooth ball topology, including closure

It is not enough to appeal to an abstract high-dimensional smooth Schoenflies statement. We give an explicit collar-product representation. Let Σ=S^{n−1}. The closed spherical shell has smooth collar coordinates (q,τ)∈Σ×[−1,1] which can be chosen to be vertical graph coordinates on a neighborhood of the north cap r=|q'|≤δ:
 Φ(q,τ)=(q',F_h(r)+τ D_h(r))
 there. Here q=(q',sqrt(1−r²)) on that cap. To see the global choice explicitly, work near the unit sphere with smooth vector field X satisfying x·X=1: use the radial field x/|x|² away from the north cap and vertical field e_n/z on an open neighborhood of the north cap with z>1/2,r<2δ, blend by a smooth cutoff supported where z>1/4. Both have x·X=1, so the blend does too. The flow starting at q∈Σ has |x|²/2=1/2+s at flow time s. For sufficiently small h (compactness and regularity give a uniform collar), the flow parameterization is a diffeomorphism from Σ×[s_−,s_+] to the closed shell, where s_±=((1±h)²−1)/2. Its inverse follows by flowing back to the unit radial level, and local invertibility by transversality. In the north cap plus buffer the flow is vertical, preserving r. Choose a smooth reparameterization of s by τ∈[−1,1] that on a slightly larger north cap maps to the vertical coordinate z=F_h(r)+τD_h(r), i.e.
 s(q,τ)=(r²+(F_h(r)+τD_h(r))²−1)/2.
This is strictly increasing in τ and maps endpoints to s_±. Outside the cap buffer use affine interpolation of s_±, and interpolate the two choices by a smooth cutoff in q supported where the vertical formula applies. Convex combination preserves strict monotonicity and endpoints. Therefore Φ is the desired diffeomorphism, smooth up to boundary.

In those collar coordinates, closure(Ω_ε) is represented by q outside the open north cap of colatitude θ0=arcsin ε and |τ|≤v(q), where in the modified north cap v(q)=D_ε^*(r)/D_h(r), outside it v=1, and v=0 on the rim θ=θ0. The matching v=1 on a buffer ensures smoothness across the patch. Away from the rim v>0 and smooth. Use stereographic projection from the north pole, w=q'/(1−q_n), which maps the allowed closed sphere complement onto the closed ball |w|≤L=cot(θ0/2) in R^{n−1}. In these coordinates v=v(|w|), equals1 near w=0 (south pole), and near |w|=L the horizontal radius r=2|w|/(1+|w|²) has nonzero negative derivative because L>1. Near this rim, D_ε^*=g_ε and its square has simple zero at r=ε, from the smooth catenoid profile in §2; D_h is positive smooth. Consequently v(|w|)^2 has a simple zero at |w|=L and is smooth as a function of the radius there, positive for |w|<L. Thus
 A(w)=v(|w|)^2/(L²−|w|²)
 extends smoothly and strictly positively to the entire closed ball (at boundary by smooth division by simple zero, and at w=0 because v=1 nearby). The map from the closed standard n-ball of radius L,
 (w,s)↦(w,s sqrt(A(w))),   |w|²+s²≤L²,
 is a smooth diffeomorphism onto the region |w|≤L, |τ|≤v(|w|), with smooth inverse dividing second coordinate by sqrt(A). It extends locally beyond its closed domain using the positive smooth extension of A; then compose inverse stereographic chart and Φ to obtain a smooth diffeomorphism onto closure(Ω_ε). At the rim where v=0 the map is still nonsingular in ambient coordinates because A>0; the ordinary ball boundary rounds off precisely into the smooth neck. This establishes closed-ball topology constructively in every n without any exotic smooth-structure or Schoenflies assumptions.

## 6. Volume-normalized curvature norms and spectral corollary

Scale Ω_ε by factor |Ω_ε|^−1/n to get open domains \widehat Ω_ε of unit volume, remaining smoothly ball-diffeomorphic. Their mean curvature scales by |Ω_ε|^(1/n), and surface measure scales by |Ω_ε|^(−(n−1)/n). For finite p>n−1,
 ∫_{∂\widehat Ω_ε} |H|^p = |Ω_ε|^((p−n+1)/n) ∫_{∂Ω_ε}|H|^p→0,
 by global mean curvature and area bounds; the p=∞ assertion is immediate. Thus the infimum of every such norm over unit-volume smooth ball-diffeomorphic domains is zero; the minimum of signed maximal mean curvature cannot be less than zero because at a point of furthest distance from a fixed enclosing sphere center outward orientation gives each principal curvature at least that of the touching sphere. No sharp critical p=n−1 result is claimed.

For fixed n≥4 and any j∈N, one may choose one such smooth unit-volume Ω whose H_max is strictly smaller than the H_max of the equal-volume ball. The already established Pankrashkin–Popoff attractive Robin asymptotic E_j(Ω;α)=−α²−(n−1)H_max(Ω)α+o(α) for large α therefore gives E_j(Ω;α)>E_j(B;α) for all sufficiently large α. This spectral consequence uses their theorem; no new uniform j or uniform coupling bound, nor first counterexample to already disproved Bareket conjecture, is asserted. It strengthens the topological counterexample class dimensionwise. In dimension three the original geometric negative answer and p>2 consequence are credited fully to Ferone–Nitsch–Trombetti; the smooth catenoidal construction is an independent extension, not a new resolution of the old question there.