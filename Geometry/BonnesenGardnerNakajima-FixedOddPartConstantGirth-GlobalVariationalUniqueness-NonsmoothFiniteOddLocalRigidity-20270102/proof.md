# Constant-girth completion of a prescribed odd support: variational uniqueness and removal of regularity in finite-odd local rigidity

January 2, 2027. Companion to the local maximal-section and two-girth rigidity theorem.

## 1. Statements

All bodies below are compact convex subsets of \(\mathbb R^n\), \(n\ge3\), with nonempty interior. Write
\[
    h_{K,o}(u)=\tfrac12(h_K(u)-h_K(-u)),\qquad
    w(K)=\operatorname{avg}_{S^{n-1}} h_K,\qquad
    g_i(K,u)=V_i(K|u^\perp),\quad 1\le i\le n-1.
\]
The mean \(w\) is a fixed positive multiple of mean width; we use this normalization rather than twice this value. The odd support includes any linear translation term and is interpreted relative to a fixed common origin.

**Theorem 1 (global uniqueness and variational principle).** Fix \(i\in\{1,\ldots,n-1\}\), a continuous odd function \(f\), and \(R>0\). Among all such convex bodies with \(h_{K,o}=f\) and \(w(K)=R\), there is at most one body with constant \(i\)-girth. If it exists, it is the unique maximizer of \(V_{i+1}\) over all full-dimensional convex bodies with these same data. No smoothness or smallness of \(f\), strict curvature, symmetry or closeness to a ball is required. The assertion is uniqueness, not unrestricted existence of a constant-girth completion.

More generally let \(\mu\) be any finite positive even measure on \(S^{n-1}\), not identically zero. If the odd parts and the fixed linear constraint \(\int h_K\,d\mu=R\) are prescribed, a body whose even \(i\)-th area measure is a positive constant multiple of \(\mu\), when it exists, has the same uniqueness and variational maximum properties. This includes the preceding result with \(\mu\) spherical area, and it applies to prescribed proportions of an \(i\)-girth function whenever the even area measure is the corresponding \(\mu\).

**Theorem 2 (small prescribed odd part).** Fix \(n,i,\alpha\in(0,1)\). For every sufficiently small \(C^{2,\alpha}\) odd function \(f\) (with first harmonic deleted) there is exactly one convex body with mean support one, odd support \(f\), and constant \(i\)-girth. Its support is \(1+f+E_i(f)\), with \(E_i(f)\) even of mean zero and
\[
                       \|E_i(f)\|_{C^{2,\alpha}}\le C\|f\|_{C^{2,\alpha}}^2.
 \tag{1}
\]
This is a \(C^{2,\alpha}\) strongly convex support, and there are no other possibly nonsmooth completions with the same data, regardless of their even support. The construction depends analytically on small \(f\) in these Hölder spaces.

**Corollary 3 (nonsmooth finite-odd local rigidity).** Fix \(n\ge3,D\ge3\). There exists \(\delta>0\) such that an arbitrary convex body, normalized by translation and positive scaling to zero first harmonic and mean support one, has the following property. Suppose its odd support component \(f\) is a spherical polynomial involving only degrees \(3,5,\ldots\le D\), and \(\|f\|_\infty<\delta\). If either

* the maximal section function \(M(K,u)=\max_t V_{n-1}(K\cap(u^\perp+t u))\) and one girth \(g_i(K,\cdot)\) are constant; or
* any two distinct girths are constant,

then \(K\) is the unit ball. There is **no assumption** on regularity, finite spectrum, or closeness to the ball of the original even support; smallness of its odd part alone suffices in this finite band.

This upgrades the separate \(C^{2,\alpha}\)-near-sphere finite-odd theorem [L], which gives the exact quadratic obstruction for maximal sections and any two distinct girths. It remains a restricted finite-odd local result for Bonnesen's 1926 question (Gardner Problem 8.9(ii), actual September 2026 Update v3 printed p.37) and simultaneous constant girth versions of Nakajima's problem. No global statement for large odd parts or an arbitrary infinite odd spectrum is asserted. The global uniqueness of constant-girth completion in Theorem 1, by contrast, has neither a finite-band nor a smallness restriction.

## 2. Mixed area measure and the exact general Minkowski inequality

Write \(B=B^n\) and use the standard mixed-volume notation \(V(K[i],L,B[n-i-1])\) for \(i\) copies of \(K\), one copy of \(L\), and \(n-i-1\) copies of \(B\). The \(i\)-th area measure is
\[
 S_i(K,\cdot)=S(K[i],B[n-1-i],\cdot),
\]
a finite positive Borel measure on the unit sphere, normalized so that the standard mixed-volume identity is
\[
 V(K[i],L,B[n-i-1])
                =\frac1n \int_{S^{n-1}}h_L\,dS_i(K).
 \tag{2}
\]
Set
\[
 W(K)=V(K[i+1],B[n-i-1]),\qquad W(K,L)=V(K[i],L,B[n-i-1])
\]
temporarily for this fixed \(i\). Both are strictly positive on full-dimensional bodies; \(W(K)=W(K,K)\) is a fixed positive dimension-dependent multiple of \(V_{i+1}(K)\).

The exact classical general Minkowski inequality for quermassintegrals is
\[
                   W(K,L)^{i+1}\ge W(K)^i W(L),
 \tag{3}
\]
with equality if and only if \(K,L\) are positively homothetic, up to translation. We directly verified the exact source: L. Parapatits and F. E. Schuster, *The Steiner Formula for Minkowski Valuations*, Adv. Math. 230 (2012), author PDF https://www.dmg.tuwien.ac.at/schuster/steinerminkval.pdf#page=14 , printed pp.13–14, defines \(W_j(K,L)=V(K[n-j-1],B[j],L)\) immediately before (5.1), gives (2) as its (5.2), and states the general Minkowski inequality as (5.4) for all full-dimensional \(K,L\) and \(0\le j\le n-2\), with equality precisely for homothetic bodies. Substitute \(j=n-1-i\). In particular both endpoints of our range are covered: \(i=1\) corresponds to \(j=n-2\), and \(i=n-1\) to \(j=0\). No assumption of smoothness, strictly positive curvature or symmetry occurs in the equality theorem. We use exactly (5.4), not the more general mixed-volume inequality with arbitrary auxiliary bodies for which the equality conditions can be different.

There is also the standard area-measure Cauchy/Steiner relation, valid for arbitrary bodies:
\[
   g_i(K,u)=c_{n,i}\int_{S^{n-1}}|u\cdot v|\,dS_i(K,v),
             \qquad c_{n,i}=\frac{\binom{n-1}{i}}{2\kappa_{n-1-i}}>0 .
 \tag{4}
\]
For completeness, compare coefficients of \(t^{n-1-i}\) in the Cauchy formula for \(K+tB\), using the mixed surface-area expansion
\[
 S_{n-1}(K+tB)=\sum_{i=0}^{n-1}
                  \binom{n-1}{i}t^{n-1-i}S_i(K)
\]
(which is the \(j=n-1\) case of (5.3) in the same source), and the Steiner formula of \(K|u^\perp+tB^{n-1}\). This gives (4) directly, with no support density assumption. If \(K\) has a \(C^2\) support of positive curvature, the density of \(S_i(K)\) is \(\sigma_i(B_h)/\binom{n-1}{i}\), recovering the normalization (1) of the local proof [L].

For a signed measure \(\nu\), denote its evenization by \(\nu_e=(\nu+\check\nu)/2\), with \(\check\nu(A)=\nu(-A)\). The usual absolute cosine transform is injective on even finite signed measures. To see the extension from functions to measures, test a supposed zero cosine transform against every even spherical harmonic and interchange the finite integral with the sphere integral (the kernel is bounded and continuous). The corresponding Funk–Hecke multiplier is nonzero for all even degrees, hence all even harmonic moments of \(\nu\) vanish. The odd moments already vanish for an even measure. Finite spherical polynomials are uniformly dense in continuous spherical functions, so \(\nu=0\). Since the cosine transform of spherical area is a positive constant, (4) implies
\[
                g_i(K,\cdot)\text{ constant}
                \quad\Longleftrightarrow\quad
                S_i(K)_e=c\,dS
 \tag{5}
\]
for some \(c>0\). Positivity follows because positive-volume projection intrinsic volumes are nonzero for a full-dimensional body. This equivalence holds even for singular area measures, so no approximation of the body is needed when we use it below.

## 3. Global variational uniqueness

Let \(K\) be a convex body with specified odd support \(f\), specified value \(R=\int h_K\,d\mu\) for an even positive \(\mu\), and \(S_i(K)_e=c\mu\) for some \(c>0\). Let \(L\) be any other full-dimensional convex body in the same affine support fiber, that is
\[
                  h_{L,o}=h_{K,o},\qquad\int h_L\,d\mu=\int h_K\,d\mu .
\]
The function \(h_L-h_K\) is even, not necessarily a support function or smooth, but it is continuous. Its integral against \(S_i(K)\) thus equals its integral against the evenized measure, yielding
\[
 W(K,L)-W(K)=\frac1n\int(h_L-h_K)\,dS_i(K)
           =\frac{c}{n}\int(h_L-h_K)\,d\mu=0 .
 \tag{6}
\]
The left side uses only linearity in the test function of (2); there is no assertion that the difference is itself a support function.

By the exact mixed inequality (3),
\[
                        W(K)^{i+1}\ge W(K)^i W(L),
\]
and positivity gives \(W(L)\le W(K)\), equivalently \(V_{i+1}(L)\le V_{i+1}(K)\). If equality holds, (3) is an equality, and thus \(L=a+\lambda K\) for some \(\lambda>0\). Since \(W\) is homogeneous of degree \(i+1\), equality of its positive values forces \(\lambda=1\). Since support translation by \(a\) adds the odd linear function \(a\cdot u\), the equality of odd parts forces \(a=0\). Thus \(L=K\). This proves that \(K\) is the unique global maximizer on the specified full-dimensional fiber.

If two bodies in the fiber both have their even area measures proportional to \(\mu\), each is such a maximizer regardless of whether the two measure constants coincide; they therefore agree. Taking \(\mu=dS\), dividing its integral normalization by the total spherical area, and using (5), proves Theorem 1. This argument is also a useful general uniqueness result for proportional girth measurements: if the desired even area measure is fixed up to a positive multiplier, the one linear normalization in that measure and the odd support suffice for uniqueness.

We emphasize the direction of the variational assertion: a body with the indicated even-area property is the unique maximizer. It is not asserted that every fiber of arbitrary odd functions has such a completion, or that every constrained maximizer of a nonsmooth fiber must satisfy the unconstrained area equation. If a constrained maximizer is already \(C^2\) with positive curvature, arbitrary small even support perturbations preserving the linear normalization are available, so the usual first-variation identity does give the corresponding proportional even area measure; this smooth observation is not needed in our absence-of-regularity argument.

## 4. Existence from small arbitrary odd data, and automatic smoothness in that regime

Now prescribe an odd \(C^{2,\alpha}\) function \(f\) sufficiently small, with its degree-one part zero (it could instead be restored by a final translation). Let
\[
 X=\{E\in C^{2,\alpha}(S^{n-1}):E\text{ even and mean zero}\},\quad
 Y=\{a\in C^{0,\alpha}(S^{n-1}):a\text{ even and mean zero}\}.
\]
Let \(Z\) be the Banach space of odd \(C^{2,\alpha}\) functions with degree one removed. The parity and mean conditions are continuous linear projections, so these are closed Banach subspaces. Consider the analytic polynomial map on a neighborhood of \((0,0)\in X\times Z\),
\[
       \Phi_i(E,f)=\mathcal P\,\sigma_i(I+B_E+B_f)\in Y ,
 \qquad B_a=\nabla^2_S a+aI,
 \tag{7}
\]
where \(\mathcal P\) is evenization followed by removal of the mean. Hölder spaces \(C^{0,\alpha}\) are Banach algebras and the matrix input is affine continuous from \(C^{2,\alpha}\), proving analyticity of (7). It has \(\Phi_i(0,0)=0\); its derivative in the even variable is the isomorphism
\[
                   D_E\Phi_i(0,0)=
                    \binom{n-2}{i-1}(\Delta_S+n-1):X\to Y .
 \tag{8}
\]
The factor is positive for every \(1\le i\le n-1\), including the endpoints; on the even mean-zero subspace the spherical Laplace eigenvalues show there is no kernel, and standard elliptic Schauder inversion gives an isomorphism between these Hölder spaces. The derivative in the odd variable is zero, by parity.

The Banach-space analytic implicit-function theorem applied to (7),(8) gives a unique small analytic map \(E_i(f)\in X\) for all sufficiently small \(f\in Z\), with \(E_i(0)=0\) and \(DE_i(0)=0\). In particular \(\|E_i(f)\|_{C^{2,\alpha}}\le C\|f\|_{C^{2,\alpha}}^2\), proving (1). For small \(f\), \(h_f=1+f+E_i(f)>0\) and \(B_{h_f}=I+B_f+B_{E_i(f)}\) is strictly positive definite. Therefore \(h_f\) is the support of a full-dimensional convex body: its homogeneous extension is convex, because its tangential Hessian is positive and its radial Hessian vanishes off the origin; along lines through the origin the two slopes are ordered by the positive width. A finite positively homogeneous convex function is a support function, and the positive lower and upper bounds ensure that the resulting body contains and is contained in balls of positive radii. Equation (7) and the smooth case of (4) give its constant \(i\)-girth, and its mean is exactly one and odd part exactly \(f\).

The implicit-function theorem initially constructs the one **small smooth** solution to the given data. Now the global uniqueness of Section 3 eliminates every other full-dimensional convex solution with the same \(f\), mean and constant \(i\)-girth, without any restriction at all on their even part or original regularity. Thus, if some nonsmooth or geometrically distant candidate had these data, it must actually equal \(h_f\) and is automatically \(C^{2,\alpha}\), strongly convex and close to one. This proves Theorem 2.

## 5. Upgrade of the finite-odd local theorem

Fix \(D\ge3\). Norm equivalence in the finite-dimensional odd harmonic band gives a constant \(C=C(n,D,\alpha)\) with
\(\|f\|_{C^{2,\alpha}}\le C\|f\|_\infty\) for all \(f\) in that band. Choose \(\delta>0\) so small that any odd support of that band with supremum norm below \(\delta\) lies in the neighborhood of Theorem 2 for every \(i\), and its smooth completion has \(C^{2,\alpha}\) distance to one inside the radius of [L], Theorem 1. This is possible because of (1), the finite set of indices, and the fact that \(\|f\|_{C^{2,\alpha}}\to0\) as \(\|f\|_\infty\to0\) in this band.

Now let \(K\) be any body with the assumptions of Corollary 3, including either one constant \(i\)-girth with constant maximal sections, or two constant girths. In both cases one of its girths \(g_i\) is constant. Apply the uniqueness theorem to its given odd support \(f\) and mean one. The body must be exactly the constructed smooth small completion \(h_f\) (even if its original support was only continuous and its even part was not assumed small). It thus satisfies the hypotheses of [L], Theorem 1, and has the same constant girths and maximal sections as itself. The conclusion of [L] yields \(h_f=1\), proving Corollary 3.

The only additional geometric assumption in this near-ball upgrade compared with a completely arbitrary convex support is the prescribed finite band and smallness of its odd part. The even part has no separate size or regularity hypothesis. For example full Hausdorff closeness to a ball after normalization would imply the needed odd smallness, but is not required here.

## 6. References and scope

[PS] L. Parapatits and F. E. Schuster, *The Steiner Formula for Minkowski Valuations*, Advances in Mathematics 230 (2012), author PDF https://www.dmg.tuwien.ac.at/schuster/steinerminkval.pdf#page=14 , printed pp.13–14, (5.1)–(5.4). The exact all-full-dimensional general Minkowski inequality and its homothety equality, as well as mixed-area measure integral and Steiner formulas, are the imported classical facts; see also their reference to Schneider [54]. We have checked both endpoint index translations, and do not extend the equality theorem to arbitrary mixed auxiliary bodies.

[L] B. Stone, *Local rigidity at the ball from a constant girth and maximal sections, or two distinct constant girths*, January 2, 2027, separate local finite-odd proof, immutable source https://github.com/blakestone-x/math/blob/7f156bf41a7a86c52904681b83df1320aa219fe7/Geometry/BonnesenGardnerNakajima-LocalFiniteOddSupport-AllGirthMaximalSectionAndTwoGirthRigidity-SecondVariationTopHarmonic-20270102/proof.md (blob 7d4d2bf6e346dea9768da805cd71c4dbcb894fd0), whose Theorem 1 supplies the exact top-harmonic quadratic obstruction used in Section 5. The present proof adds global uniqueness of the odd-support completion and existence for small odd data, thereby eliminating its regularity and even-closeness assumptions.

[G] R. J. Gardner, *Geometric Tomography, Second Edition, Corrections and Update*, version 3.0, September 14, 2026, printed p.37 for Problem 8.9(ii), and pp.9–10 for girth/projection invariants, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The Bonnesen question and the generalized Nakajima setting remain open in broader classes. Neither an unrestricted solution nor a first claim in the known classical two-invariant cases is made.

The new global assertion is uniqueness and a variational characterization under prescribed odd support and a fixed linear normalization whenever the indicated even area constraint is achieved. The local small-data construction applies to arbitrary odd \(C^{2,\alpha}\) data near zero; the maximal-section/two-girth rigidity uses the separate finite-band quadratic theorem and remains restricted to that band.

## Adjacent current antecedent and verification

Zixuan He, *What maximal section perimeters fail to determine*, WRS-P004127, v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004127/v/1/ , actual abstract. This adjacent work treats maximal section **perimeters** in three dimensions, a local onto-profile result near the ball with prescribed small odd harmonics, and a weighted circle-transform/implicit procedure for that different invariant. It is credited for the nearby local-parameter and maximizing-offset setting, not claimed as the present maximal section volume plus simultaneous constant-girth rigidity or the fixed-odd area measure uniqueness theorem.

Four independent cold mathematical reconstructions by root, comb, discovery, and prior found no gap in the respective proof here. Focused independent current source searches and refreshed native dual AIRR (5,394 entries) and WRS (14,045 entries) screening on January 2, 2027 found no exact match for this restricted scope; the closest distinct antecedent is explicitly credited above. These are internal proof checks and scoped prior screening, not external peer review or exhaustive priority certification.
