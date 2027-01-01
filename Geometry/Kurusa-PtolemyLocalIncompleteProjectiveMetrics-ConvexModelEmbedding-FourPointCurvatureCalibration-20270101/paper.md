# Local Ptolemy on an incomplete continuous projective metric: convex model embedding and four-point curvature calibration

## 1. The theorem and its dependency

Let \(\Omega\) be an open convex domain in a finite-dimensional real affine space of dimension \(n\ge2\), with a metric \(d\) continuous in the affine topology such that the straight segment between every two points is minimizing and distance is additive along that segment. Assume every point has a neighborhood on which all quadruples satisfy Ptolemy's inequality
\[
 d(x,z)d(y,w)\le d(x,y)d(z,w)+d(x,w)d(y,z).
\]
No completeness, metric differentiability, or global Ptolemy assumption is imposed.

**Theorem.** There is an isometry of \((\Omega,d)\) onto a geodesically convex open subset of a Euclidean space or a real hyperbolic space of dimension \(n\). In particular local Ptolemy implies global Ptolemy within this precise class. The embedding sends affine lines to model geodesics and, in straight projective coordinates on the model, is projective. Completeness of the given metric is equivalent to the image being the entire model.

In addition, the sectional curvature \(K\le0\) is recoverable from a single finite collinear configuration. Take four ordered points on any line segment at three equal positive metric increments \(h\), and use an affine coordinate \(t\) on that line, with positions \(t_0<t_1<t_2<t_3\). Define
\[
 R=\frac{(t_2-t_0)(t_3-t_1)}{(t_1-t_0)(t_3-t_2)}.
\]
Then \(R\ge4\) and
\[
 R=4\cosh^2(\sqrt{-K}\,h),\qquad
 K=-h^{-2}\operatorname{arcosh}^2(\sqrt R/2),                    \tag{1}
\]
using \(K=0\) at \(R=4\). The cross-ratio expression and its classical constant-curvature formula are not themselves new; here they identify the same curvature across all two-plane restrictions of a merely continuous projective metric.

The nontrivial planar automatic-regularity input is the earlier theorem proving Kurusa's Open Question 7.3.3, [immutable proof](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Geometry/Kurusa-OpenQuestion7-3-3-PtolemaicProjectiveMetrics-AutomaticCroftonRegularity-BeltramiClassification-20270101/paper.md), Sections 1–5 before their completeness step. This companion explicitly removes both completeness and the global four-point assumption, with a different final gluing argument. The starting Crofton regularity theorem is used with no new claims about it.

## 2. The entire planar regularity argument is local

Restrict \(d\) to any affine two-plane meeting \(\Omega\). Its domain is open convex in that affine plane, its metric continuous, and its straight segments are additive and minimizing. Every sufficiently small convex coordinate neighborhood is Ptolemaic for all its quadruples by assumption. The earlier planar proof applies there: the Crofton representation for continuous projective metrics, the thin-rectangle cut-mass inequality and density upgrade, the almost-everywhere Ptolemaic tangent norm, and the angular ridge tensor yield a smooth Riemannian metric agreeing with the given distance on all segments there. None of these steps invokes completeness; the thin rectangles and the tangent quadruples are all contained in the particular Ptolemaic neighborhood. In particular an arbitrary target line can be treated through a small segment in one such neighborhood. The only smooth geometric input at the end of that argument is Beltrami's local theorem: a smooth Riemannian metric whose unparametrized geodesics are affine straight lines has constant curvature.

On overlapping neighborhoods the smooth tensors agree because the infinitesimal length of every vector is the directional derivative of the same segment distance. Thus the whole connected planar section has a smooth tensor of one constant curvature \(K_P\). For any straight segment in the section, subdivide into small chart segments. Additivity and the local length formulas give that its smooth Riemannian length equals its given endpoint distance. The locally defined tensors therefore describe the original metric on all segments, not simply its infinitesimal version.

Positive curvature is incompatible with local Ptolemy. If \(K_P=k^2>0\), take a center and four points on the small geodesic circle of radius \(r\), on two orthogonal tangent axes in their opposite directions. Take \(r>0\) small enough that all points and their joining local geodesic segments lie in a common Ptolemaic neighborhood and the spherical model charts apply. The two diagonals have length \(2r\). Each side has length \(s\) with
\[
 \cos(ks)=\cos^2(kr).
\]
For small positive \(t=kr\), \(\cos^2t=1-t^2+t^4/3+O(t^6)\), whereas \(\cos(\sqrt2t)=1-t^2+t^4/6+O(t^6)\). Thus \(s<\sqrt2r\), and Ptolemy would require \(4r^2\le2s^2\), a contradiction. Hence every planar section has \(K_P\le0\).

## 3. Global isometric development of a planar section without completeness

Fix an interior base point \(o\) in the planar section. Identify its tangent plane with a Euclidean two-space using its smooth tensor at \(o\). For any \(x\ne o\), let \(u=(x-o)/\|x-o\|_o\) be its initial unit tangent direction as expressed in the affine coordinates. The affine radial line from \(o\) to \(x\) is a minimizing Riemannian geodesic after parametrizing by its original metric arclength. Write \(r=d(o,x)\) and let \(K_P\le0\) be its curvature.

Define the map to the simply connected model plane of curvature \(K_P\) by
\[
 x\longmapsto \exp_{\bar o}\big(r\,u\big),                         \tag{2}
\]
with the tangent-plane identification at \(\bar o\), and send \(o\) to \(\bar o\). The radial parameters are genuine geodesic polar coordinates on the section away from \(o\): along each affine ray, the smooth arclength \(r\) has strictly positive radial derivative and is strictly increasing. Its inverse along the ray depends smoothly on direction and radius, wherever defined, by the implicit function theorem; the inverse is locally defined about any interior radial point because the entire compact preceding segment is interior. Near \(o\) the same coordinates are the usual normal coordinates.

The local metric in these coordinates is
\[
 dr^2+S_{K_P}(r)^2d\theta^2,\qquad
 S_0(r)=r,\quad S_{-k^2}(r)=\sinh(kr)/k .
\]
Indeed Gauss's lemma gives orthogonality of the radial and angular directions, and the angular derivative is the Jacobi field along the corresponding unit-speed radial geodesic with initial value zero and initial derivative the unit tangent angular vector. In constant curvature it remains perpendicular, and its signed scalar solution has these initial data and solves \(J''+K_PJ=0\), giving exactly \(S_{K_P}\) along the full existing radial geodesic. There are no conjugate points in this polar range since \(S_{K_P}(r)>0\) for \(r>0\). Thus (2) is a local isometry throughout the section. It is injective because the nonpositive-curvature model's polar direction and radius determine the point and the affine ray and metric radius determine the original point.

Now any straight segment between original points is a Riemannian geodesic segment of length equal to the given distance, by Section 2. Its image by the local isometry (2) is a geodesic segment in the simply connected nonpositive-curvature model (including when it passes through \(o\), where the map is also a local isometry). In that model geodesics are unique and minimizing. Therefore its endpoint distance in the model equals the original given distance, and the whole connecting model segment lies in the image. This proves the desired global isometry onto a geodesically convex subset of the model plane. The image is open by local isometry.

This argument is equally a direct proof of the usual developing-map assertion for this particular star-shaped projective setting; we do not need to assume that a general incomplete constant-curvature manifold globally embeds in its model. The uniqueness and minimizing property of the specific straight segments are used essentially.

In Euclidean affine or hyperbolic Klein target coordinates, the map sends line segments to straight line segments, so it is a projective map on its open domain by the classical fundamental theorem of projective geometry in its local form. Consequently its restriction to any affine line preserves projective cross ratios. This is the only projective-coordinate theorem used below.

## 4. The ordered four-point invariant couples all planar curvatures

For four ordered points on one line at three equal metric increments \(h\), the expression \(R\) in (1) is invariant under every fractional-linear change of the line coordinate, as follows immediately by substituting \((at+b)/(ct+d)\) into each difference and canceling the common endpoint denominators and determinants. Euclidean arclength gives \(R=(2h)^2/h^2=4\).

For curvature \(-k^2<0\), use a model hyperbolic isometry taking the geodesic to a diameter in a Klein chart. Along that diameter the affine coordinate is, up to a fractional-linear change, \(\tanh(ks)\), where \(s\) is unit-speed signed arclength. The identity
\[
 \tanh(ks_i)-\tanh(ks_j)
   =\frac{\sinh(k(s_i-s_j))}{\cosh(ks_i)\cosh(ks_j)}
\]
gives direct cancellation of all four cosh factors in the four coordinate differences. Hence for equally spaced arclengths \(s_0,s_0+h,s_0+2h,s_0+3h\),
\[
 R=\frac{\sinh^2(2kh)}{\sinh^2(kh)}=4\cosh^2(kh).
\]
Since the planar developing map is projective, the original affine coordinates have exactly this same invariant. This proves (1) in the planar section. Either order of orientation gives the same expression, because reversing the four labels reverses all differences in pairs; we can orient the original coordinate increasing.

If two planar sections share an affine line through an interior point, take any sufficiently short common straight segment and four points with equal metric increments therein. Their original metric distances and affine line coordinates are the same in both sections. The function \(k\mapsto4\cosh^2(kh)\) is strictly increasing on \(k\ge0\), so their curvatures agree. In particular all two-planes through the fixed interior base point \(o\) have one common curvature \(K\le0\): to compare two such planes, select one line through \(o\) in each, with independent directions unless the planes coincide, and span them to form a third plane. The common-line comparison couples the first with the third and the third with the second. This is precisely the comparison needed for the global construction; no ideal endpoints or complete lines are required.

## 5. All-dimensional global radial embedding

Fix an interior base \(o\in\Omega\). For any affine displacement vector \(v\), the one-sided directional limit
\[
 F_o(v)=\lim_{\epsilon\downarrow0}\frac{d(o,o+\epsilon v)}{\epsilon}
\]
exists, because in any two-plane through \(o\) containing \(v\) the smooth planar tensor gives this limit. These limits on each linear two-plane are the norms of a positive inner product; in particular their values are consistent between planes because the underlying metric is the same. In the whole displacement space, \(F_o\) is therefore a norm (homogeneity and each triangle inequality follow by considering a plane containing the two vectors), and satisfies the parallelogram identity for every pair. The Jordan–von Neumann polarization identity gives a positive definite inner product on the full \(n\)-dimensional space whose norm is \(F_o\).

Take the simply connected \(n\)-dimensional Euclidean or hyperbolic model of the common curvature \(K\) from Section 4. Identify its tangent space at a base point \(\bar o\) by an inner-product isometry with the original affine displacement space equipped with \(F_o\). Define
\[
 \Phi(x)=\exp_{\bar o}\left(d(o,x)\frac{x-o}{F_o(x-o)}\right)
 \quad(x\ne o),\qquad \Phi(o)=\bar o.                             \tag{3}
\]
For any \(x,y\in\Omega\), there exists an affine two-plane through \(o,x,y\) (extend their affine span if its dimension is less than two). The restriction of (3) to that plane is its planar radial development from Section 3 into the corresponding totally geodesic model two-plane, because the norm, angular tangent frame, radial distances and curvature are precisely the same. Consequently
\[
 d_{\rm model}(\Phi(x),\Phi(y))=d(x,y)
\]
for all \(x,y\). This proves global isometry and injectivity in every dimension without assuming that the original \(n\)-dimensional metric had a smooth structure.

The map (3) is continuous in the original affine topology, including at \(o\) because its model distance to \(\bar o\) is \(d(o,x)\to0\). By invariance of domain its image is open in the \(n\)-dimensional model. It is geodesically convex: to see that the full model segment between images of any two points lies in the image, use their common planar section and the planar result, or use metric additivity along the original straight segment and uniqueness of the model geodesic, with its continuous arclength coordinate filling the full interval. As before the line-preserving embedding in the model's Euclidean or Klein coordinates is projective by the fundamental theorem.

The model is CAT(0), hence Ptolemaic, and a convex subset inherits its distances, so the original metric is globally Ptolemaic. Conversely any geodesically convex open subset of either model has the stated local Ptolemy property. Finally if the convex open image is proper, join an interior point to a point outside it by a model geodesic. Its first exit is at a finite arclength and the approaching points inside form a Cauchy sequence with no limit in the image. A complete image must therefore be the whole model, which is itself complete. This proves all assertions.

## 6. Attribution and exact scope

* The earlier [Kurusa Q7.3.3 proof](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Geometry/Kurusa-OpenQuestion7-3-3-PtolemaicProjectiveMetrics-AutomaticCroftonRegularity-BeltramiClassification-20270101/paper.md), Sections 1–5 before the completeness step, supplies automatic local Riemannian regularity from continuous planar Ptolemy. This is a companion theorem, not a claim to derive that regularity afresh here.
* D. C. Kay, *The Ptolemaic inequality in Hilbert geometries*, Pacific J. Math. 21 (1967), 293–301, Theorem 4 and Corollary 2, https://msp.org/pjm/1967/21-2/pjm-v21-n2-p10-s.pdf, already treats **local** Ptolemy for the Hilbert-metric subclass. S. M. Buckley, K. Falk and D. J. Wraith, *Ptolemaic spaces and CAT(0)*, Glasgow Math. J. 51 (2009), 301–314, Theorem 1.2 and Section 5, DOI https://doi.org/10.1017/S0017089509004984, gives the smooth Finsler antecedent. We do not claim either of these subclass implications as new.
* Classical Beltrami, geodesic polar Jacobi formulas, hyperbolic Klein cross ratios and local projective mapping theorem are the geometric tools. The new scope is the continuous general-projective metric, local-to-global model embedding on an arbitrary incomplete convex domain, and the finite common-line comparison replacing completeness in the earlier proof.

No statement of local-to-global Ptolemy is made for arbitrary nonprojective metric spaces, no noisy numerical curvature calibration is asserted, and a proper convex image is not asserted to be complete.

## Audit and prior receipt (January 1, 2027)

The complete 15,282-byte mathematical proof was independently reconstructed and passed by root, discovery and combinatorics lanes. The exact contemporary primary-source comparison distinguishes Kay's explicitly local Ptolemy result for Hilbert geometries and the smooth Finsler antecedent in Buckley–Falk–Wraith and Kurusa Theorem 7.3.2. The present starting dependency is the pinned general continuous planar theorem. Fresh complete raw WRS (14,045 records), AIRR (5,265 records, 19:31 UTC), own tree 209e448c and targeted current searches found no matching local/noncomplete general-continuous projective statement. This is a scoped literature screen rather than an externally certified priority claim.
