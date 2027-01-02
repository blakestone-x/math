# Dual characteristic section comparators and local mixed-norm projection Sobolev comparators

January 2, 2027. A separate companion to the characteristic-function answers to Problems 1 and 2 of Alías, González Merino and Marín Gimeno, arXiv:2610.32886v2. The two results below are exact complementary comparisons: a characteristic crosspolytope for **all central coordinate sections** preserving total mass, and a characteristic product of a box and a complementary body for **all local coordinate projections of a fixed order** preserving a natural mixed Sobolev norm and the complementary projection mass. The geometric dual Bollobás–Thomason theorem and Ball-body convexity are explicitly prior inputs.

## 1. Statements

Let \(n\ge2\) and let \(f:\mathbb R^n\to[0,\infty)\) be upper semicontinuous and log-concave with finite positive integral, and let \(H_\tau\) denote the coordinate span for \(\tau\subseteq[n]\). We use the source's projection \(P_E f(x)=\sup_{z\in E^\perp}f(x+z)\).

**Theorem A (characteristic dual section comparator).** Suppose that zero belongs to the interior of the positive support of \(f\). Write \(A=\|f\|_\infty>0\). There exists a centered coordinate crosspolytope
\[
                    C=\operatorname{conv}\{\pm a_i e_i:1\le i\le n\},
                          \qquad a_i>0 ,
\]
such that the characteristic function with amplitude \(A\), \(g=A\mathbf1_C\), satisfies
\[
             \int_{\mathbb R^n} g=\int_{\mathbb R^n}f,\qquad
             \int_{H_\tau}g\ge\int_{H_\tau}f
                    \quad(\varnothing\ne\tau\subseteq[n]).       \tag{1}
\]
The origin need not be a maximum point of \(f\). All comparisons can be equal simultaneously for an appropriate \(C\) exactly when \(f=A\mathbf1_K\), where \(K\) is a coordinate-axis crosspolytope that may have *unequal positive and negative axis radii*: \(K=\operatorname{conv}\{-b_i e_i,c_i e_i:1\le i\le n\}\) with \(b_i,c_i>0\). In particular there are sharp centered characteristic crosspolytope extremizers. No first geometric crosspolytope theorem is claimed; we transfer the established theorem to the exact characteristic functional normalization.

**Theorem B (local characteristic projection comparator).** Fix a coordinate subset \(\sigma\subset[n]\) of dimension \(d\) with \(2\le d<n\), write \(H=H_\sigma\), \(G=H^\perp\), and let \(1\le k<d\). For \(y\in G\) put \(f_y(x)=f(x+y)\) on \(H\). Define
\[
 D=\int_G P_G f(y)\,dy,\qquad
 M=\int_G\left(\int_H f_y(x)^{d/k}\,dx\right)^{k/d}dy .           \tag{2}
\]
Both quantities are finite and positive. There is a centered coordinate \(d\)-box \(B\subset H\), and one may choose any convex body \(L\subset G\) of volume \(D\), such that the characteristic comparator \(g=\mathbf1_{B+L}\) (an orthogonal Cartesian product) satisfies
\[
 \int_G P_Gg=D,\qquad
 \int_G\left(\int_H g_y^{d/k}\right)^{k/d}=M,\qquad
 \int_{G\oplus H_\tau}P_{G\oplus H_\tau}g
       \le\int_{G\oplus H_\tau}P_{G\oplus H_\tau}f
                \quad(\tau\subset\sigma,\ |\tau|=k).              \tag{3}
\]
In particular this is an exact local Sobolev inequality with a characteristic comparator rather than the exponential function of a join body from the source's Theorem 1.3. The norm normalization in (2) is the mixed critical Sobolev norm, not the unpowered total mass in that prior theorem. All comparisons are tight simultaneously for characteristic functions of products of an arbitrary complementary convex body and a centered \(d\)-box (translations of the original box do not affect projection masses).

More generally, equality simultaneously in the local projection comparisons of (3) for some such product occurs precisely when almost all nonzero full-dimensional slices \(f_y\) are positive constants times axis-parallel coordinate boxes, possibly translated in \(H\), and these boxes have a common vector of side-length ratios (their overall scale may vary with \(y\)). This characterizes equality in the mixed-norm local comparison, without asserting any additional global classification of the way such slices may fit together under log-concavity.

## 2. Transfer of the known geometric dual theorem

We start with normalized radial moment bodies. For a unit vector \(u\), let
\[
       \rho_p(u)=\left(\frac{p}{A}\int_0^\infty r^{p-1}f(ru)\,dr
                   \right)^{1/p},\qquad 0<p\le n,
\]
and denote the star body with this radial function by \(L_p\). In particular
\[
           L_p=(f(0)/A)^{1/p}K_p(f),\qquad
 K_p(f)=\left\{x:\int_0^\infty r^{p-1}f(rx)\,dr\ge f(0)/p\right\}.
\]
The latter are Ball's bodies. Their convexity for integrable log-concave \(f\) with \(f(0)>0\) is classical (K. Ball, *Logarithmically concave functions and sections of convex sets in \(\mathbb R^n\)*, Studia Math. 88 (1988), 69–84). The exact definition, convexity in this form without the assumption \(f(0)=A\), and moment comparison also appear in the accessible N. Tziotziou paper arXiv:2503.21494, §2 equations (2.2)–(2.4). Our assumptions ensure all radial moments finite and uniformly positive on the sphere (by exponential decay and a small ball about zero on which \(f\) is bounded from below). Thus \(L_n\) is a convex body with zero in its interior.

The radial ordering \(L_p\subseteq L_q\) for \(0<p<q\) normalized by the global upper bound \(A\) has a simple proof, also supplying the equality case. For any ray write \(F(r)=f(ru)/A\in[0,1]\), and let \(R=(q\int r^{q-1}F(r)\,dr)^{1/q}\). Its \(q\)-moment equals the \(q\)-moment of \(\mathbf1_{[0,R]}\). Since \(r^{p-q}\) strictly decreases for \(r>0\),
\[
 \begin{split}
   \int_0^\infty r^{p-1}(F(r)-\mathbf1_{[0,R]}(r))\,dr
   &=\int_0^\infty r^{q-1}(r^{p-q}-R^{p-q})
                               (F(r)-\mathbf1_{[0,R]}(r))\,dr\\
   &\le0 .
 \end{split}
\]
The two factors after \(r^{q-1}\) have opposite signs on both sides of \(R\), and the subtracted constant integrates to zero by the equal \(q\)-moments. Equality holds exactly when \(F=\mathbf1_{[0,R]}\) almost everywhere, since the sign of \(r^{p-q}-R^{p-q}\) is strict away from the single point \(R\). This proves both the ordering and its strict radial equality criterion, even when the origin is not a maximum point.

Polar integration on the entire space and on each \(k\)-plane \(E\) gives
\[
     |L_n|=\frac1A\int_{\mathbb R^n} f,\qquad
     |L_k\cap E|_k=\frac1A\int_E f\le |L_n\cap E|_k .             \tag{4}
\]
Now use D. M. Liakopoulos, *Reverse Brascamp–Lieb inequality and the dual Bollobás–Thomason inequality*, arXiv:1802.03364, Theorem 1.3: for every convex body \(K\) with \(0\in\operatorname{int} K\), there is a centered coordinate crosspolytope \(C\) with \(|C|=|K|\) and
\[
                     |C\cap H_\tau|\ge |K\cap H_\tau|
                               \quad(\tau\subseteq[n]).
\]
The exact primary PDF Theorem 1.3, printed p.2, states this simultaneous geometric comparison. Its equivalent factorial dual uniform cover inequality is Theorem 1.2 in the same paper. It can also be obtained directly from that inequality by the reverse version of the balanced-cover Farkas criterion in our projection companion, using variables equal to logarithms of the coordinate diameters, but no new geometric theorem is needed here.

Apply this exact prior to \(K=L_n\) and use (4). Multiplying by \(A\) proves (1).

### Equality characterization

Suppose equality in all the section comparisons (1). On each coordinate axis both inequalities in (4) and its following geometric comparison must be equality. Because the positive and negative radial lengths of \(L_1\) are individually at most the corresponding lengths of \(L_n\), equality of their summed axis length forces equality at each of its two directions. The radial equality statement above (with \(p=1,q=n\)) shows that \(f=A\) almost everywhere on each of the \(2n\) indicated half-axis intervals and zero almost everywhere beyond them. Upper semicontinuity and log-concavity then force the same value \(A\) everywhere on those closed intervals: on the interior of an interval, interpolate between points of full value, and at its endpoints pass by upper semicontinuity. Thus \(f=A\) on their convex hull
\[
       K_0=\operatorname{conv}\{-b_i e_i,c_i e_i:1\le i\le n\}
\]
where \(b_i,c_i>0\) are the axis radii of \(L_n\), and \(K_0\subseteq L_n\) by convexity. The volume formula for this possibly asymmetric axis crosspolytope is
\[
                        |K_0|=\frac1{n!}\prod_{i=1}^n(b_i+c_i).
\]
Indeed each orthant piece is the simplex spanned by zero and the corresponding signed axis endpoints; summing their volumes proves the product formula. Equality on all axes between \(L_n\) and the centered comparator \(C\) gives \(2a_i=b_i+c_i\), so moving to the same product formula for \(C\) yields \(|K_0|=|C|=|L_n|=\int f/A\). Hence \(f=A\) on \(K_0\) and it vanishes almost everywhere outside it. Upper semicontinuous log-concavity rules out any positive value outside this convex body: a segment from that point to a ball within \(K_0\) would give positive values on a set of positive volume outside, contrary to the equality of total integrals. Thus \(f=A\mathbf1_{K_0}\) pointwise.

Conversely if \(f=A\mathbf1_{K_0}\) with the stated asymmetric crosspolytope, for every coordinate subset the corresponding section is the convex hull of those same coordinate axis intervals in that subspace, with volume the product of their lengths divided by the section dimension factorial. Its centered comparator with radii \(a_i=(b_i+c_i)/2\) therefore has equal mass and all equal section masses. This proves the exact simultaneous equality assertion.

## 3. A local mixed-order product-space constraint

The following elementary argument transfers the global characteristic-box comparison of the companion to local constraints. By exponential decay of \(f\), for almost every \(y\in G\) the slice \(f_y\) has either zero mass or is an integrable log-concave function with positive \(d\)-dimensional integral. All slice projection integrals are measurable; for example they can be expressed by volumes of fiber projections of compact convex superlevels and Fubini, or directly by the projection of the whole function. The quantities in (2) are bounded by integrable exponential functions of \(y\) after taking the indicated norms; positivity follows from an interior ball. The exceptional \(y\) with lower-dimensional positive support of the slice are confined to the boundary of the projected full-dimensional positive support and hence form a null set.

Write \(C_\tau(y)=\int_{H_\tau} P^{H}_{H_\tau} f_y\) for \(|\tau|=k\), with the projection within \(H\), and \(C_\tau=\int_G C_\tau(y)\,dy\). Orthogonal decomposition gives exactly
\[
               C_\tau=\int_{G\oplus H_\tau}
                                          P_{G\oplus H_\tau}f.   \tag{5}
\]
Let \((\lambda_\tau)\) be any balanced fractional cover of the \(d\) coordinates of \(H\) by \(k\)-sets. Then \(\sum_\tau\lambda_\tau=d/k\). The companion's product-space functional cover inequality on each full-dimensional slice gives
\[
       \left(\int_H f_y^{d/k}\right)^{k/d}
                     \le\prod_\tau C_\tau(y)^{\lambda_\tau k/d}.
\]
This remains valid when the slice vanishes; ignore zero weights. Integrate in \(y\), and apply ordinary Hölder with the weights \(\lambda_\tau k/d\) summing to one. We obtain
\[
            M\le\prod_\tau C_\tau^{\lambda_\tau k/d},
       \qquad
           (M/D)^{d/k}\le\prod_\tau (C_\tau/D)^{\lambda_\tau}.    \tag{6}
\]
The second inequality uses only the exact sum of cover weights. The companion's elementary Farkas feasibility lemma for a family of projection orders (balanced fractional covers) applied in dimension \(d\) now yields a single centered coordinate box \(B\subset H\) with
\[
               |B|=(M/D)^{d/k},\qquad
               |P_{H_\tau}B|_k\le C_\tau/D
                              \quad(\tau\subset\sigma,\ |\tau|=k).
\]
For any complementary convex body \(L\subset G\) with \(|L|=D\), set \(g=\mathbf1_{B+L}\). Orthogonal products give
\[
    P_Gg=\mathbf1_L,\qquad
    \int_G\left(\int_H g_y^{d/k}\right)^{k/d}
                 =|L|\,|B|^{k/d}=M,\qquad
    V_{G\oplus H_\tau}(g)=|L|\,|P_{H_\tau}B|\le C_\tau.
\]
By (5) these are exactly the local comparisons (3). The construction and its norm calibration are independent of the shape of \(L\).

### Local equality characterization

If all local projections in (3) are equal, use the complete uniform \(k\)-cover of the \(d\) coordinates with equal positive weights. Since every projection volume of a coordinate box is the product of its corresponding side lengths, the weighted product in the second inequality of (6) equals \(|B|=(M/D)^{d/k}\). Hence equality must hold both in the slice inequality almost everywhere for \(y\), and in the subsequent Hölder inequality across \(y\).

By the complete uniform cover equality characterization in the companion, each nonzero full-dimensional slice with equality is a positive constant \(a(y)\) times the indicator of an axis-parallel \(d\)-box \(B_y\), allowing translation. Equality in Hölder with the positive weights \(\lambda_\tau k/d\), whose sum is one, says that the nonnegative functions \(C_\tau(y)/C_\tau\) agree almost everywhere for all \(k\)-sets. This is the usual Hölder equality (equivalently the strict weighted arithmetic-geometric mean after normalizing each integral). Such a slice box with side lengths \(l_i(y)>0\) has
\[
                        C_\tau(y)=a(y)\prod_{i\in\tau} l_i(y).
\]
For each pair \(i\ne j\) choose \(k-1\) other indices \(S\) disjoint from them, possible since \(k<d\). Taking the ratio of the two projection functions associated with \(S\cup\{i\}\) and \(S\cup\{j\}\) shows \(l_i(y)/l_j(y)=C_{S\cup\{i\}}/C_{S\cup\{j\}}\), fixed independently of \(y\) wherever the slice is nonzero. Hence all slice boxes have common side-length ratios, as asserted.

Conversely suppose the slices have that form with lengths \(l_i(y)=r(y)c_i\) for fixed \(c_i>0\) and positive scale \(r(y)\). Then for nonzero slices all the slice complete-cover inequalities are equalities, and \(C_\tau(y)=a(y)r(y)^k\prod_{i\in\tau}c_i\) are proportional across \(\tau\). Hölder is therefore equality, and for each \(\tau\),
\[
             C_\tau = I\prod_{i\in\tau}c_i,\qquad
             M= I\left(\prod_{i=1}^d c_i\right)^{k/d},\qquad
             I=\int_G a(y)r(y)^k\,dy>0.
\]
Choose \(B\) with side lengths \((I/D)^{1/k}c_i\) and \(L\) any body of volume \(D\). Its local projection volumes multiplied by \(D\) equal every \(C_\tau\), and its mixed norm is \(M\), proving the converse.

For smooth functions where the Alías–González Merino–Marín Gimeno differential identity (4) applies to the indicated local projections, (3) likewise compares their Hessian/gradient integrals with a characteristic product comparator in the natural limiting interpretation. Indeed a convex compact product indicator can be approximated by smooth strictly log-concave functions with positive-curvature levels, and the projection integrals converge by Hausdorff approximation of the levels and dominated integration. Alternatively one may choose \(L\) as a coordinate box of volume \(D\), since its shape is entirely free here, and use the explicit positive-definite-power potentials of the companion to approximate the full product box. The latter requires no general approximation theorem: the projected integrals converge by the separated one-dimensional dominated-convergence calculation, and the source identity then yields the corresponding limiting differential values. No claim is made that the source's prior exponential local normalization is preserved unchanged.

## 4. Sources and scope

* L. J. Alías, B. González Merino, B. Marín Gimeno, arXiv:2610.32886v2, https://arxiv.org/html/2610.32886v2 . Problems 1 and 2 in §6 ask for characteristic-function extremizers for sections or projections and for use of the alternative cover inequality (32), respectively. Their exact Theorems 1.2–1.3 produce exponential-gauge crosspolytope and local join comparators; those results are prior. Our characteristic section result preserves total mass in the natural amplitude normalization; our local comparison preserves a mixed critical norm and base projection mass, not their original mass normalization.
* D. M. Liakopoulos, *Reverse Brascamp–Lieb inequality and the dual Bollobás–Thomason inequality*, arXiv:1802.03364, Theorems 1.2–1.3, https://arxiv.org/pdf/1802.03364 . Exact simultaneous centered crosspolytope comparison for a convex body containing the origin in its interior; essential geometric antecedent of Theorem A. K. Ball, *Logarithmically concave functions and sections of convex sets in \(\mathbb R^n\)*, Studia Math. 88 (1988), 69–84; radial body convexity, as also stated with general \(f(0)>0\) in N. Tziotziou arXiv:2503.21494 §2 (2.2)–(2.4). Their containment and radial integral identities are prior. We supply the elementary arbitrary-mode radial equality proof and the simultaneous characteristic transfer/equality classification.
* The global balanced-cover LP/Farkas criterion, product-space inequality (and complete uniform equality rigidity), and smooth positive-curvature box approximation are from the immediately preceding companion, *Characteristic-function extremizers for higher-order projection Sobolev inequalities: simultaneous boxes and sharp affine moments*, immutable parent pin https://github.com/blakestone-x/math/tree/44a1689f3096faf1d6a0250e65af72222fc43c9e/Geometry/AliasGonzalezMerinoMarinGimeno-SobolevProblems1and2-CharacteristicBoxesEllipsoids-SharpFractionalCoverAndAffineProjectionMoments-20270102. The local argument uses these exactly, within the slices, combined with ordinary Hölder and exact orthogonal-product projection mass. This is a distinct local mixed-norm normalization and does not claim the first geometric local covering theorem.
* Current-source and independent verification: the latest Alías–González Merino–Marín Gimeno arXiv:2610.32886v2, Section 6, and the exact Ball and Liakopoulos antecedents were checked. The current canonical repository broad alias gate passed. Live WRS and AIRR records at 08:05 UTC on January 2, 2027 (14,045 and 5,366 records respectively), together with direct current-source searches, found no exact matching simultaneous characteristic section or local mixed-norm comparator; known geometric covering and Ball-body results remain explicitly attributed. Four independent mathematical cold reconstructions (director and three reviewers) checked the ray bathtub, asymmetric axis equality, fractional cover and mixed norm calibration, and slice equality. The dimension hypothesis in Theorem A was explicitly clarified to exclude the trivial one-dimensional equality exception. These are internal mathematical checks, not external peer review or a machine-checked proof.
