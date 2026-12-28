# All mixed rotational orders at least three: full continuous classification

Joint editorial, 2026-12-29, with two independently reconstructed mechanisms. Probability lane contributed the maximum-principle proof in this note; Prior lane independently obtained the H^{1/2} weak angular-momentum energy proof frozen at Mixed-Sobolev-Alternative.md (13647B). No duplicate theorem count. Geometry lane's exact14837B inherited spectrum, fixed-three classification, analytic mixed case and sharp stability fully credited. This proof extends to all continuous functions without any Sobolev assumption.

**Theorem.** Let n>=3 and f:S^{n-1}->R be continuous. For every two-plane P assume there exist q(P)>=3 integer, rotation R_q by 2π/q, and vector b_P in P such that f(R_q u)+b_P·u=f(u) for all unit u in P. Then f=c+a·u+H_3(u), for a constant c, linear form a·u and homogeneous harmonic cubic H_3. Conversely every such f satisfies the premise with q=3 on every plane. More generally, the two Fourier conditions F2=0 and F3 F5=0 on every oriented 2-frame suffice, where F_m=(2π)^-1 ∫ f(a cos t+b sin t) exp(-imt)dt. Every compact convex body with arbitrary varying q(P)>=3 rotationally symmetric planar projections up to translation is exactly this support-function family with c>0 and Hess_S f+fI>=0, assuming full dimension. In particular the bodies all have constant width 2c. No smoothness assumption on f or K.

## 1. Reduction to two mutually exclusive modes

The source functional equation has no nonconstant Fourier modes except first harmonic and multiples of q. In particular F2=0 on all frames. Since no q>=3 integer divides both3 and5, F3 F5=0 pointwise. Each frame coefficient is continuous, by continuity of f on the compact sphere. The premise and zero-product conclusion are independent of orientation of the frame.

## 2. Dimension three: exact differential identity on SO(3)

This direct proof is due to an independent derivation by the Probability lane. Use e_t=(cos t,sin t,0), and F_m(g) as above on SO(3). Let X,Y,Z denote real differential vector fields on group functions induced by right multiplication by rotations around x-, y-, z-axes respectively, with positive convention so derivative of rotation around axis a applied to u is a×u. Let R=X−iY and C=−X²−Y²−Z², the positive Casimir Laplacian. Then for any smooth f on the sphere,
 R² F_m = [C−(m+1)(m+2)] F_{m+2}.                       (1)
This can be checked without Wigner matrices or signs of spherical harmonic basis.

Fix g and regard f_g(u)=f(gu), extended homogeneously of degree zero near sphere. For complex formal axis a=e_1−i e_2, by linearity and the product rule, applying R twice inside the circle integral differentiates f_g twice in flow u'=a×u, u''=a×(a×u). For u=e_t, direct cross product gives a×u=i e^{-it} e_3, and a×(a×u)=e^{-it}a. Its tangential gradient dot a equals -i e^{-it}∂_t f_g because the tangential e_t′ dot a=-i e^{-it}, a has zero e3 component, and radial derivative is zero. Thus
 R² F_m(g)=(2π)^-1 ∫ [-∂_{zz} f_g(e_t)−i∂_t f_g(e_t)]e^{-i(m+2)t}dt.
Here ∂_{zz} is the ambient derivative of the degree-zero extension in direction e3. At e_t, both e3 and e_t′ are unit sphere tangents; the spherical Hessian in these directions agrees with the ambient tangential Hessian because radial derivative of extension is zero. Along the equator ∂_{tt} f_g is the latter Hessian along e_t′, hence ∂_{zz}f_g=Δ_S f_g−∂_{tt} f_g. Finally C F_{m+2} equals the negative spherical Laplacian of f_g integrated against the m+2 exponent: the sum of squared rotation generators on S² is its Laplace–Beltrami operator, as can be verified by the standard rotation fields or radial extension calculus. Integrating each t-derivative by parts on the periodic circle gives ∂_t coefficient i(m+2) and ∂_{tt} coefficient −(m+2)^2; combined with −i in the first derivative term the coefficient is −(m+2)^2+(m+2)=−(m+1)(m+2). This proves (1).

For continuous f, take smooth spherical approximants converging uniformly (e.g. heat semigroup at times tending to zero). Every F_j converges uniformly by contraction. Differential operators with smooth coefficients are continuous on distributions, so (1) holds distributionally for continuous f. Also ZF_j = i j F_j follows directly from frame equivariance F_j(g R_z(s))=e^{ijs}F_j(g), and holds classically along that direction or distributionally.

## 3. Maximum principle

Apply (1) with m=3. Let O be the open set where F5≠0. By the zero-product relation, F3 vanishes identically on O, hence R² F3=0 distributionally there. Thus
 C F5=20 F5 on O.
The Casimir operator is elliptic on the three-dimensional compact group because X,Y,Z span each tangent space. Standard elliptic interior regularity for distributions implies F5 is smooth on O. Moreover Z² F5=−25F5 on O, so the displayed elliptic equation gives
 (X²+Y²)F5=5 F5 on O.

If O nonempty, the continuous nonnegative function |F5|² attains a positive global maximum on compact SO(3) at a point of O. Locally smoothness holds there. At a maximum, its second derivative along each smooth rotation flow is nonpositive, so (X²+Y²)|F5|²<=0. The identity above and the product rule, on the other hand, yield at that same point
 (X²+Y²)|F5|²
 =2 Re(conj(F5)(X²+Y²)F5)+2(|XF5|²+|YF5|²)
 =10|F5|²+2(|XF5|²+|YF5|²)>0.
Contradiction. Hence F5 vanishes globally. This proof requires neither differentiability of supplied f nor Sobolev locality on potentially fractal zero sets.

## 4. From three dimensions to arbitrary n and classification

Restrict continuous f to every 3-dimensional linear subspace W. Its circle modes inherit precisely the same premises. The three-dimensional argument forces F5=0 on every 2-plane in W. Every 2-plane of R^n extends to some W, so F5=0 everywhere, together with F2=0.

Use the exact normal spectrum of Geometry lane's inherited result: for any degree-l spherical harmonic and Fourier index m the normal scalar is positive precisely if l>=|m| and parity matches, and zero otherwise. This follows directly from normalized Gegenbauer addition theorem and generating series, with explicit scalar
 λ_{l,m}=(ν)_j (ν)_k l!/(j! k! (2ν)_l), ν=(n−2)/2, j=(l+|m|)/2, k=(l−|m|)/2.
Rotation-group orthogonality prevents cancellation of different ambient degrees, exactly the MRS irreducibility mechanism. Thus F2=F5=0 kills all even l>=2 and odd l>=5, leaving l=0,1,3. The L² equality is pointwise by continuity. Conversely a homogeneous cubic restricts on each circle to trigonometric modes ±1,±3, and therefore subtracting the first-harmonic linear form gives exact 3-fold symmetry. The support-function classification and curvature condition follow from the inherited note: smooth support candidate must have Hess_S f+fI>=0, and this condition makes the positive homogeneous extension convex on lines away from origin; across origin the sum f(u)+f(-u)=2c>=0 gives convexity. Positive c then gives full-dimensional constant-width convex body. Translation modifies only first harmonic.

## 5. Source and priority

Primary MRS arXiv:2609.27192v1, 23 Sep 2026 https://arxiv.org/html/2609.27192v1, lines51–76. Their Theorems 1.2 and 1.3 explicitly cover plane-dependent q(P)>=4, and show one exceptional q=3 cubic family example; Theorem1.4 and Lemma4.12 give harmonic detection and forbidden-mode kernel. We do not claim first original result. Their wider complete-group Question1.1 for j>=3 independently solved by Cinna Davis as recorded at https://itsdavis.com/solved-conjectures/results/symmetric-projections/ ; no claim on that separate question. The July31 ICERM talk and conference abstract identified in the inherited audit only state original scope. Classical right-frame generators/Casimir, elliptic regularity, maximum principle and harmonic decomposition are standard and fully credited as tools. New result is complete mixed-order q(P)>=3 cubic classification without additional regularity beyond continuity.

Direct live WRS archive13,686 searched exact ID2609.27192 and Saroglou: both zero; rotationally symmetric planar projections gave two unrelated Regge curvature and ellipsoid moment papers; planar projection symmetry gave fourteen unrelated titles; cubic projection symmetry gave five unrelated titles; variable order symmetry broad47 unrelated first listed results (not exhaustive). Direct Diderot catalog330 exact ID, Saroglou, rotational symmetry, harmonic cubic zero; planar projection had unrelated all-even set paper, variable order unrelated Littlewood orders. Earlier Luminary exact ID/full title/Saroglou zero. Conventional recent source, mixed-order, exact cubic classification, author seminar and specialty searches returned MRS source/abstracts, Davis higher-j and classical machinery only. No exact prior located, not absolute priority. External review not obtained; no public edits.
