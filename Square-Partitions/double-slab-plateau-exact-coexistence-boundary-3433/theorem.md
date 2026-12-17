# The Double Slab plateau: interior rigidity and exact coexistence boundary

## Statement

Let \(T\) be an orthogonal rectangular flat three-torus, with periods \(l_i>0\), physical volume \(V=\prod l_i\), and longest period \(L=\max l_i\). For the positive volume simplex
\[
 {\mathcal V}=\{(v_1,v_2,v_3):v_i>0,\ v_1+v_2+v_3=V\}
\]
let \(I(\mathbf v)\) be the minimum interface area, each interface counted once, among finite-perimeter three-label partitions of those volumes. Put \(S=3V/L\) and
\[
                 {\mathcal B}=\{\mathbf v\in{\mathcal V}:I(\mathbf v)=S\}.
\]
Interiors and boundaries are relative to \(\mathcal V\). A Double Slab here means three consecutive slabs perpendicular to a longest coordinate, with each of the three labels occurring once.

**Theorem.** At every \(\mathbf v\in\operatorname{int}{\mathcal B}\), every minimizing partition is a Double Slab. At every \(\mathbf v\in\partial{\mathcal B}\), a Double Slab and at least one non-slab minimizing partition coexist. Thus the subset of positive volumes at which a Double Slab ties a non-slab minimizer is exactly \(\partial{\mathcal B}\).

Furthermore, for any fixed positive-volume reference Double Slab with smallest fraction \(\rho=\min(v_i/V)\), the normalized mismatch of every non-slab minimizer at that volume is at least \(\rho^3/192\). The plateau statement does not identify its boundary, assume it is a smooth curve, prove differentiability of \(I\), or settle the exact cubic cutoff on a particular volume ray.

## 1. Existence, continuity and the scalar trace of the index form

A Double Slab exists at every positive volume and has area \(S\). The compactness and lower semicontinuity of finite-perimeter partitions give existence and the lower semicontinuity of \(I\). For upper semicontinuity, work around any minimizer at an interior vector. The two-dimensional volume tangent space \(\sum_i d_i=0\) is spanned by the first volume responses to smooth ambient fields. Indeed, if some nonconstant vector \(a\) annihilated all responses, the function \(\sum_i a_i\chi_{E_i}\) would have distributional gradient zero on the connected torus, hence be constant; all chamber volumes are positive, a contradiction. Choose two fields with independent responses. Their smooth-flow composition has a locally invertible volume map, by the inverse function theorem, and provides exact nearby volumes with perimeter tending to the old one. This proves continuity and shows \(\mathcal B\) is closed relative to \(\mathcal V\).

We use the following consequence of the ambient, not volume-constrained, second variation. In a flat three-torus, a regular stationary three-label cluster with locally bounded curvature and with equal pressures cannot be an unconstrained local minimum of area if some interface has nonzero second fundamental form. We verify this precisely. Three-dimensional perimeter minimizers have the smooth local plane and \(120^\circ\) triple-line structure [MN, Theorem 2.15 and Remark 2.17]. There are no tetrahedral points with three labels, because the four tangent sectors of a tetrahedral point each meet every other along an interface. There are no higher strata in dimension three. In particular the stationary minimizers used here have locally bounded curvature on the compact torus, including up to all triple curves.

For \(a\in\mathbb R^3\) set \(f^a_{ij}=a_i-a_j\) on the \(i,j\) interface. These constant compatible scalar contrasts belong to \( \mathrm{Lip}^{\Delta}(\Sigma)\) in [MN, Definition 4.12], since the ambient is compact and they are restrictions of the constant chamber functions. For an orthonormal basis \(a^{(1)},a^{(2)}\) of \(\sum_i a_i=0\),
\[
 \sum_{\alpha=1}^2 Q^0(f^{a^{(\alpha)}})
                     =-2\sum_{i<j}\int_{\Sigma_{ij}}|\mathrm{II}_{ij}|^2 .
 \tag{1}
\]
Indeed the scalar gradients vanish and ambient Ricci curvature is zero; the sum of squares of each contrast is \(2\). The junction term cancels pointwise in this trace, as in [MN, (4.2)]; equivalently in the symmetric form (5.4) it is minus twice the sum of the three boundary coefficients \(\overline{\mathrm{II}}^\partial_{ij}\), which vanishes by (5.1) and Lemma 2.21(c). There is no assumption that any of these constant contrasts preserves the volumes.

If a sheet is not totally geodesic, the right side of (1) is negative, so a contrast has \(Q^0<0\). [MN, Theorem 4.14] realizes it by a genuine smooth ambient field with the same first-order volume response and \(Q^1\le Q^0+\epsilon<0\). The approximation theorem applies because curvature is bounded, the singular strata that would obstruct its field are absent, and the functions have compact support on the compact ambient manifold. [MN, Theorem 2.31 or Proposition 3.4] identifies \(Q^1\) with the second variation of area minus the pressure-weighted volumes. When the pressures are all equal, the latter volume term is constant because the chambers partition the torus. It follows that this is an actual negative second derivative of the area along a smooth flow. Equal pressures give zero first derivative, so for small nonzero flow time the area strictly decreases. This argument deliberately permits volumes to vary. A negative unrestricted direction alone does not contradict fixed-volume stability.

## 2. Interior rigidity

Fix \(\mathbf v\in\operatorname{int}{\mathcal B}\) and a minimizing cluster \(\mathcal E\) at \(\mathbf v\). Any sufficiently small ambient variation has volumes still in \(\mathcal B\). Its area cannot be smaller than \(S=P(\mathcal E)\), so \(\mathcal E\) is an unconstrained local minimum with respect to all smooth ambient flows. All first area derivatives are zero. As the volume responses span their full tangent plane, its stationary multipliers are equal, or may all be chosen as zero after the common additive normalization. The negative-mode argument above excludes nonzero second fundamental form. By the all-flat rigidity theorem [F], \(\mathcal E\) is a Double Slab. This applies to every minimizer at the chosen volume.

## 3. Boundary and quantitative separation

Use the affine map from the unit cubic torus to \(T\) multiplying the coordinate periods by \(l_i\). For a pulled-back cluster the physical area, divided by \(V/L\), is its cubic area measure weighted by
\[
              \sqrt{\sum_i (L/l_i)^2\nu_i^2}\ \ge\ 1
\]
on a unit normal \(\nu\). This is the cofactor formula for a linear map on a rectifiable interface and extends directly to finite-perimeter partitions. Normalized mismatch (physical mismatch volume divided by \(V\)) becomes ordinary cubic mismatch. The reference Double Slab perpendicular to a longest direction pulls back to a coordinate Double Slab with widths equal to the corresponding three volume fractions.

The exact cubic BV basin [S, Theorem 1 and §2] asserts that any partition of area at most \(3\) and mismatch less than \(\rho^3/192\) from a reference Double Slab of minimum width \(\rho\) is itself a Double Slab. It does not require the competing volumes to equal the reference volumes. By affine pullback it applies to every rectangular partition of area at most \(S\) at that normalized mismatch. If its pulled-back shape is a Double Slab perpendicular to coordinate \(i\), then its original area is \(3V/l_i\), so area at most \(S\) forces \(l_i=L\). This proves the stated quantitative separation, and also the needed stability for nearby positive volume triples.

If \(\mathbf v_0\in\partial\mathcal B\), then it belongs to \(\mathcal B\) by closedness and there exist \(\mathbf v_j\to\mathbf v_0\) with \(I(\mathbf v_j)<S\). Minimizers at \(\mathbf v_j\) converge along a subsequence in \(L^1\) to a partition at \(\mathbf v_0\) by BV compactness; lower semicontinuity gives perimeter at most \(S\), so the limit is a minimizer. If it were a Double Slab, the fixed positive-width BV basin of this limit would make all sufficiently close approximating partitions Double Slabs, contradicting their strict area deficiency. Thus this limit is a non-slab minimizer tying a Double Slab. Conversely any tie of this kind lies in \(\mathcal B\), cannot occur in its interior by §2, and therefore belongs to its boundary. No regularity of that boundary as a subset of the volume simplex is used.

## Exact dependencies

* [F] [All-flat minimizing double bubbles on rectangular three-tori are Double Slabs](https://github.com/blakestone-x/math/blob/4eb8622585d1c9db96ee60c9ffb9740d7cc956af/Square-Partitions/all-flat-rectangular-three-torus-rigidity-3431/theorem.md), exact theorem SHA-256 **9efd697cca625050cc420cf60bd6287fee22345b1a66e1f77b54f461df9648e4**. Only the stated classification for already all-flat minimizers is needed.
* [S] [The Double Slab persists across all scalar slab ties on the cubic three-torus](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), exact theorem SHA-256 **dc43933be5f18dbd82891985a5bef50595b327601c2ae712ba07ded9e841974b**, part 1 and §2, the arbitrary-BV basin, not the separate special diagonal or tension conclusions.
* [MN] E. Milman and J. Neeman, [The Structure of Isoperimetric Bubbles on \(\mathbb R^n\) and \(\mathbb S^n\), arXiv:2205.09102v4](https://arxiv.org/pdf/2205.09102v4), Theorem 2.15, Remark 2.17, Lemma 2.21(c), Theorem 2.31, Proposition 3.4, definitions (4.1)–(4.2), Definition 4.12, Theorem 4.14, and (5.1), (5.4). Only the general Riemannian regularity, approximation, and index-form results are invoked, not the Euclidean or spherical classification.

No claim of outside peer review, formal verification, or exact identification of the plateau boundary is made.
