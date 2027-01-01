# The exact logarithmic cone of thin ball-body intrinsic volumes and sharp exponents for every monomial

Blake Stone — January 1, 2027

## Abstract

We characterize exactly every possible simultaneous power-law degeneration of the intrinsic volumes of shrinking fixed-radius ball bodies. In Euclidean, hyperbolic and subhemisphere spherical space, the logarithmic intrinsic-volume vectors form the cone whose successive increments are nondecreasing and lie between the first increment and twice the first increment. Every vector in this cone is realized, by ball hulls of boxes with suitably chosen coordinate scales. This characterization gives the exact two-sided power exponents of an arbitrary signed real monomial in all intrinsic volumes when any one intrinsic volume is prescribed and tends to zero. The extremal exponents are obtained by evaluating just \(d\) two-scale patterns, and both estimates hold up to uniform multiplicative constants and are attained in order at every sufficiently small prescribed level. This is a joint logarithmic characterization, distinct from exact leading-coefficient and anisotropic-shape results for the extremal two-order problems.

## 1. Definitions and logarithmic cone

Fix \(d\ge2\) and generating geodesic radius \(R>0\) in \(\mathbb R^d,\mathbb H^d,\mathbb S^d\), with \(R<\pi/2\) on the unit sphere. Let \(\mathcal A_R\) be the class of nonempty compact intersections of radius-\(R\) geodesic balls. Nonpoint members of this class have nonempty interior. In Euclidean space use ordinary Steiner intrinsic volumes \(J_k=V_k\), \(1\le k\le d\), and in the curved spaces use invariant Crofton measures of incident totally geodesic codimension-\(k\) planes with any fixed positive normalization. The latter can be normalized to coincide infinitesimally with Euclidean \(V_k\), but the logarithmic cone and all power exponents below are independent of these fixed normalization factors.

For a sequence of full-dimensional bodies of diameter tending to zero, and any \(t_i\downarrow0\), consider the finite limits, when they exist,
\[
 \nu_k=\lim_i\frac{\log J_k(K_i)}{\log t_i},\qquad 1\le k\le d.
\]
Put \(\nu_0=0\), \(\alpha_k=\nu_k-\nu_{k-1}\).

**Theorem 1 (exact cone).** The set of all possible finite vectors \(\nu\) is the closed cone
\[
 \boxed{\quad
 0\le\alpha_1\le\alpha_2\le\cdots\le\alpha_d\le2\alpha_1 .
 \quad} \tag{1}
\]
In particular if at least one exponent is positive, they all are, and \(\alpha_1>0\). Every nonzero vector in the cone is realized by a family \(K_t\in\mathcal A_R\) satisfying the stronger estimates
\[
 J_k(K_t)\asymp t^{\nu_k}\qquad(1\le k\le d,\ t\downarrow0), \tag{2}
\]
with fixed positive comparison constants. A zero vector is realized by shrinking more slowly than every power of \(t\). If the parameter is chosen to be the diameter (up to a constant factor), the section of the cone is exactly \(\alpha_1=1\), a simplex with \(d\) vertices
\[
 (1,\ldots,1,2,\ldots,2),
\]
where the number of initial ones ranges from \(1\) to \(d\).

## 2. All signed monomial exponents at prescribed intrinsic volume

For arbitrary real numbers \(w_1,\ldots,w_d\), write
\[
 M_w(K)=\prod_{k=1}^d J_k(K)^{w_k}.
\]
Negative powers are allowed, since we consider full-dimensional nondegenerate bodies. Fix an index \(j\in\{1,\ldots,d\}\). For \(r=1,\ldots,d\), put
\[
 s_k^{(r)}=2k-\min(k,r),\qquad
 p_r=\frac{\sum_{k=1}^d w_k s_k^{(r)}}{s_j^{(r)}},\qquad
 p_-=\min_r p_r,\quad p_+=\max_r p_r.
 \tag{3}
\]

**Theorem 2 (all sharp power bounds).** There are constants \(c,C,v_0>0\) depending only on the fixed geometric parameters, \(w\) and \(j\), such that if \(K\in\mathcal A_R\) and \(J_j(K)=v\in(0,v_0)\), then
\[
             \boxed{c\,v^{p_+}\le M_w(K)\le C\,v^{p_-}.} \tag{4}
\]
Both exponents are exact: for every sufficiently small \(v\), there are bodies attaining each bound up to fixed multiplicative constants. More precisely there is such a family for each individual exponent \(p_r\) in (3). Thus (4) describes all possible logarithmic orders of the monomial: every exponent between \(p_-\) and \(p_+\) is also achievable in order at each sufficiently small prescribed level.

For example with \(w_k=1\) at a single \(k>j\) and all other weights zero, the exponents are \(p_-=k/j\) and \(p_+=(2k-j)/j\). The first is attained by shrinking balls, the second by the \(j\)-large-direction parabolic bodies of the companion pairwise hierarchy. With arbitrary signed weights (4) additionally allows ratios, products and scale-invariant combinations with multiple distinct indices. At prescribed \(j\)-volume tending to zero the monomial is uniformly bounded above if and only if \(p_-\ge0\), and tends uniformly to zero if and only if \(p_->0\). It is uniformly bounded away from zero if and only if \(p_+\le0\), and diverges uniformly if and only if \(p_+<0\). The endpoint cases of exponent zero are sharp by the realizing families.

## 3. Axis comparison forced by ball convexity

We use two standard geometric facts, with the precise curvature-constrained observation recalled below.

For an ordinary compact full-dimensional Euclidean convex body \(K'\), translate the John ellipsoid center to zero and let its ordered semiaxes be \(a_1\ge\cdots\ge a_d>0\). John's theorem and the inner and outer coordinate boxes of the ellipsoid imply
\[
                  V_k(K')\asymp\prod_{i=1}^k a_i,\qquad
                  \operatorname{diam}(K')\asymp a_1. \tag{5}
\]
For an orthogonal box the intrinsic volume is the sum of the relevant \(k\)-fold products of side lengths, so the sum is bounded above and below by fixed multiples of its largest term. The comparison with the ellipsoid and the body uses monotonicity and homogeneity. Classical successive width and diameter estimates (e.g. U. Betke and M. Henk, *Estimating sizes of a convex body by successive diameters and widths*) give closely related estimates; no novelty is claimed for (5). Our earlier general-body intrinsic-volume monomial analysis [*Exact continuity stratification and sharp Hausdorff Hölder bounds for intrinsic-volume monomials*](https://github.com/blakestone-x/math/blob/eb2936d706a41754bd4ebf7ecf13292a39cafae3/Geometry/BonnetCalkaReitzner-IntrinsicVolumeMonomials-ExactContinuityStratification-SharpHausdorffHolder-20270101/paper.md) also uses this ordinary John-axis comparison. That work considers arbitrary bodies without the curvature restriction.

For ball bodies there is the extra relation
\[
                              a_d\ge c a_1^2 \tag{6}
\]
in a bounded normalized chart, with constants depending only on fixed dimension, radius and curvature. To see it, normalize one defining ball center to the chart origin. Its radius-\(R\) ball contains the body, in a fixed compact identity, Klein or gnomonic region. All defining centers lie within distance \(2R\) of this origin, and the ball tests are
\[
 F_c(x)=
 \begin{cases}
 |x-c|^2-R^2,&\mathbb R^d,\\
 Y_0-Y_{\rm sp}\cdot x-\cosh R\sqrt{1-|x|^2},&\mathbb H^d,\\
 \cos R\sqrt{1+|x|^2}-Y_0-Y_{\rm sp}\cdot x,&\mathbb S^d .
 \end{cases}\tag{7}
\]
The curved \(Y=(Y_0,Y_{\rm sp})\) are the ambient center coordinates. This formula remains valid in the spherical case if a defining center is outside the chosen chart hemisphere. On a fixed slightly larger compact chart region these tests have a uniform positive lower Hessian bound and a uniform upper gradient bound; the conclusions follow from the explicit expressions and bounded geodesic center distances. For two chart points \(x,y\) in the body, strong convexity yields \(F_c((x+y)/2)\le-c_1|x-y|^2\) for every defining center. Consequently a ball of Euclidean chart radius \(c_2|x-y|^2\) about the midpoint preserves every test inequality, by the gradient bound. Choose the constants small enough that this ball stays in the larger compact chart region. Take diameter endpoints: the chart body contains an ordinary ball of radius \(c_2\,\operatorname{diam}(\widehat K)^2\). Projection of this ball onto the shortest axis of the containing dilated John ellipsoid gives (6). The Euclidean exact version, and its \(j\)-dimensional variance extension, were already used in the December 28 small-volume study cited below; the curved chart version is the same elementary strong-convexity argument.

The curved Crofton representation gives comparison of their functionals to the ordinary chart intrinsic volumes on these fixed compact chart regions:
\[
             J_k(K)\asymp V_k(\widehat K)
                         \asymp\prod_{i=1}^k a_i. \tag{8}
\]
Indeed incident planes in straight-geodesic charts are parametrized by \(z+E^\perp\) for \(E\) a \(k\)-plane, and the invariant plane measure has a smooth positive radial density relative to normalized Haar \(dE\) and Lebesgue \(dz\). With the chart body in a fixed compact ball the density is uniformly bounded above and below. The integral over \(z\in P_E\widehat K\) is therefore comparable to the ordinary projection volume and Kubota proves the assertion. This formula is justified in detail in our [three-curvature lens comparison](https://github.com/blakestone-x/math/blob/239cb632b0b7e51538c5f831ee4b74f7a156d9e7/Geometry/BezdekDrachTatarko-BallBodies-FullLensConjecture-AllIntrinsicVolumes-ThreeCurvatures-ConditionalProjection-20270101/paper.md), equations (19)–(21). The chart and geodesic diameters are comparable on these fixed compact regions. In particular if any prescribed \(J_j(K)\to0\), (6)–(8) imply \(a_1\to0\), hence the geodesic diameter tends to zero. Conversely a shrinking diameter forces every \(J_j\) to zero.

The necessity in Theorem 1 follows immediately. Since the multiplicative comparison constants in (8) are uniform, existence of the listed finite logarithmic intrinsic-volume limits implies that the axis exponents also converge, by subtracting successive logarithmic sums. The axes are ordered, and (6) gives the final constraint on taking logarithms and dividing by the negative \(\log t_i\). The fact \(\alpha_1\ge0\) follows from shrinking diameter.

## 4. Realization of the entire cone by ball hulls of boxes

Let \(0<\alpha_1\le\cdots\le\alpha_d\le2\alpha_1\) be arbitrary. Put \(L_i=t^{\alpha_i}\), \(A=t^{\alpha_1}\), and in a fixed centered straight-geodesic chart let the ordinary box
\[
             Q_t=\prod_{i=1}^d[-L_i,L_i].
\]
All its chart points are well-defined for sufficiently small positive \(t\). Take \(K_t\) to be its geodesic radius-\(R\) ball hull, the intersection of all radius-\(R\) balls containing it. This is a ball body containing the box, full-dimensional for \(t>0\). The following uniform geometric sandwich is the central realization claim:
\[
          Q_t\subset\widehat K_t
              \subset\prod_{i=1}^d[-L_i-C A^2,L_i+C A^2].
 \tag{9}
\]

To prove this, fix a coordinate direction \(e_i\). Consider a radius-\(R\) ball with generating center on the geodesic ray from the chart origin in direction \(-e_i\), whose farthest axial endpoint in the \(+e_i\) direction has chart coordinate \(L_i+C A^2\). Such a ball exists for all sufficiently small \(t\): its center geodesic radius is \(R-\chi(L_i+C A^2)\), where \(\chi(u)=u,\operatorname{arctanh}u,\arctan u\) in the identity, Klein and gnomonic charts. The center radius tends to \(R\) uniformly in \(i\).

Write \(x_i^*=(L_i+C A^2)e_i\). The test (7) of this ball vanishes at \(x_i^*\), and its gradient at zero is a positive multiple of \(e_i\) bounded below uniformly as \(t\to0\). Indeed the multiplier tends to \(2R,\sinh R,\sin R\), respectively. For \(x\in Q_t\), \(|x|\le\sqrt d A\), and, for a fixed choice of \(C\) and small enough \(t\), \(|x_i^*|\le 2A\). Hessians of these tests have a uniform upper bound at the small chart origin. Taylor's formula at zero, applied to their difference, gives
\[
 F_c(x)-F_c(x_i^*)\le-c_0 C A^2+C_1 A^2 .
\]
The constants can be chosen before \(C\), since the Taylor estimate is on radius \((\sqrt d+2)A\), and \(t\) is then taken small enough that \(CA^2\le A\). Choosing \(C>C_1/c_0\) proves that this ball contains the entire box.

This ball also lies in the chart half-space \(x\cdot e_i\le L_i+CA^2\) to the extent that it meets the centered chart. In fact its chart image is convex and invariant under transverse rotations about the axis. Averaging the orbit of any point with a given \(e_i\)-coordinate shows the axial point of that same coordinate also belongs to the ball. The largest axial coordinate is the endpoint specified by construction. Applying the same argument for \(-e_i\) and all indices proves the upper bounds of (9) on chart points of the hull. In the spherical case the hull is entirely inside the chart hemisphere: for one pair of these opposite centers, the two ambient ball inequalities added together imply \(\cos b\,X_0\ge\cos R>0\), where \(b<R<\pi/2\) is their shared center distance. Thus no points outside the hemisphere are omitted when applying (9). The hyperbolic chart contains the whole hyperbolic space.

Because \(\alpha_i\le2\alpha_1\), we have \(L_i\ge A^2\), so the upper box in (9) has side half-lengths at most \((1+C)L_i\). Hence ordinary intrinsic volumes of \(\widehat K_t\) are comparable to those of \(Q_t\), and the curved Crofton comparisons (8) are valid here as well. The exact elementary orthogonal-box product formula now proves (2). It also shows that the body shrinks with diameter comparable to \(A\). This proves sufficiency in Theorem 1 for every nonzero cone vector. The zero vector is realized by geodesic balls of radius \(1/|\log t|\) for sufficiently small \(t\); these are radius-\(R\) ball bodies, as a smaller ball is an intersection of radius-\(R\) balls in these geometries (use outward opposite-center geodesic rays). Alternatively use the preceding box hull with all side lengths \(1/|\log t|\), whose axis bounds follow from the same proof.

## 5. Uniform monomial bounds and exact prescribed levels

We now derive the constant-factor, not merely logarithmic, bounds (4). By (5)–(8), for a small body put \(A=a_1\) and define the axis exponent coordinates \(\beta_i=\log a_i/\log A\). They satisfy
\[
 \beta_1=1,\quad 1\le\beta_2\le\cdots\le\beta_d,\quad
 \beta_d\le 2+O(1/|\log A|),
\]
uniformly by (6). Clamp them at two, writing \(\widetilde\beta_i=\min(\beta_i,2)\). They now lie in the compact convex polytope
\[
 \mathcal S=\{1=\widetilde\beta_1\le\widetilde\beta_2
                                   \le\cdots\le\widetilde\beta_d\le2\}.
\]
The clamping changes each logarithmic axis length by a bounded amount. If \(s_k(\widetilde\beta)=\sum_{i\le k}\widetilde\beta_i\), then (8) gives the uniform identities
\[
 \log J_k(K)=s_k(\widetilde\beta)\log A+O(1),\qquad
 \log v=s_j(\widetilde\beta)\log A+O(1).
\]
The latter uses \(J_j=v\), and \(s_j\in[j,2j]\) is bounded away from zero. Thus
\[
 \log M_w(K)
 =\frac{\sum_k w_k s_k(\widetilde\beta)}{s_j(\widetilde\beta)}
                                      \log v+O(1), \tag{10}
\]
where all errors are bounded independently of the small body and prescribed \(v\). This follows by summing finitely many bounded errors and substituting the second identity; the ratios are bounded on \(\mathcal S\).

The vertices of \(\mathcal S\) are exactly the step vectors with the initial \(r\) entries one and all others two. One can see this directly by writing its nonnegative consecutive differences and terminal slack \(2-\widetilde\beta_d\), whose sum is one. Consequently every \(\widetilde\beta\in\mathcal S\) is a convex combination of the step vectors. On any such combination, the quotient in (10) is a convex combination of its vertex values \(p_r\), with weights given by the original convex weights times the positive denominators \(s_j^{(r)}\), then normalized by their sum. Hence that quotient belongs to \([p_-,p_+]\). Since \(\log v<0\) for sufficiently small \(v\), exponentiation of (10) gives exactly (4).

It remains to ensure the sharp families can be taken at every sufficiently small *prescribed* \(J_j=v\), rather than just a subsequence of such values. For any fixed vector \(\widetilde\beta\in\mathcal S\), construct the nested chart boxes and their ball hulls of §4 with \(L_i=t^{\widetilde\beta_i}\). As \(t\) increases, the boxes and hulls increase. The \(J_j\) values depend continuously on \(t>0\) for sufficiently small \(t\). Here are details not requiring a formula for the box hull. The center set \(C_t=Q_t^R\) lies in the fixed radius-\(R\) ball about the origin (because the box contains zero). For small \(t\) these center sets contain a common positive centered inball. Their defining tests (7), with centers ranging over the box \(Q_t\), vary uniformly with \(t\) on the common compact chart region. Therefore the intersections \(C_t\) vary continuously in Hausdorff distance: outer semicontinuity is compactness and the uniform test convergence, and the reverse inclusion follows by contracting any point of a limiting intersection toward the common strictly interior point, using convexity of the chart tests to obtain strict slack. The hull \(K_t=C_t^R\) depends continuously on \(C_t\) locally at each fixed \(t>0\) by the same reasoning, since the hulls contain the original full-dimensional box and locally a common positive inball; all centers lie in the centered fixed compact chart ball and all hulls in the compact region from (9). Thus ordinary convex-body and Crofton continuity apply. By (9), \(K_t\) converges to a point as \(t\downarrow0\). The continuous monotone \(J_j(K_t)\) starts at zero and is positive for each positive \(t\). It therefore attains every sufficiently small \(v>0\) at some \(t\downarrow0\).

For this choice, (2) gives \(t\asymp v^{1/s_j(\widetilde\beta)}\) and
\[
 M_w(K_t)\asymp v^{\left(\sum_k w_k s_k(\widetilde\beta)\right)/s_j(\widetilde\beta)}.
\]
Taking a minimizing and maximizing vertex yields both sharp bounds in (4). Every intermediate exponent follows also, since the quotient is a continuous function on the connected polytope \(\mathcal S\) and attains its two endpoints. This proves all assertions of Theorem 2.

## References and exact scope

- Our [December 28 small-volume ball-body study](https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Geometry/Bezdek-Langi-Naszodi-BallBodies-AllIntrinsicVolumes-SmallVolume-20261228/README.md) proves the exact variance-inball estimate, John scale localization, and sharp Euclidean fixed-volume asymptotics with beta constants. Its anisotropic companion establishes exact parabolic limit shape. The present result uses the quadratic inball scale, not a new claim for those earlier estimates.
- Our [ordinary convex-body monomial continuity theorem](https://github.com/blakestone-x/math/blob/eb2936d706a41754bd4ebf7ecf13292a39cafae3/Geometry/BonnetCalkaReitzner-IntrinsicVolumeMonomials-ExactContinuityStratification-SharpHausdorffHolder-20270101/paper.md) studies continuity and Hausdorff regularity of ratios for different (unconstrained) classes, not the logarithmic cone with the squared-diameter restriction. This gives an antecedent for the John-axis comparison technique.
- K. Bezdek, Z. Lángi and M. Naszódi, [*Selected topics from the theory of intersections of balls*](https://arxiv.org/html/2411.10302v2), Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040. Problem 3.8 concerns maximizing a single intrinsic volume at fixed enclosed volume, not the whole joint cone. The pairwise extremal coefficients and shapes are separate from the present characterization of all exponent patterns.
- Standard facts on John's ellipsoid, the intrinsic volumes of boxes, their monotonicity and Kubota formula, and geodesic chart ball tests are classical.

The new statements are the exact joint logarithmic cone under fixed generating curvature, all its realizations by box hulls, and the complete sharp monomial exponent bounds at arbitrary prescribed single-order levels. No finite-volume equality classification or exact multiplicative constants are claimed here. The curved assertions concern fixed-radius geodesic balls, with the spherical subhemisphere restriction and invariant Crofton functionals as above.
