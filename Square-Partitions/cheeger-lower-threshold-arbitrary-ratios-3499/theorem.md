# The lower Cheeger threshold for clusters of arbitrary volume ratios in base dimensions one through three

## Abstract

For any fixed number of chambers, on a compact base of dimension \(n\le3\) with smallest normalized chamber volume \(m\) tending to zero, the transition to product minimization has order \(h(Y)m^{1/n}\asymp1\) **for every volume vector**, with constants independent of the ratios and of the fiber geometry. The same holds at all scales on Euclidean space and a free half-space. We prove the strict nonproduct side; the product side is [A]. In every dimension we also prove a strict obstruction when a sufficiently cheap fiber cut has sufficiently small fractional volume.

The main step is a stability principle: two opposite perturbations on the two sides of a cheap fiber cut force a putative product-minimizing sequence to have a blowup stable **without** a first-order volume constraint. This blowup contains a bounded chamber. In dimensions two and three the traced index form with logarithmic cutoffs forces all interfaces to be flat. The three-dimensional Plateau angles then exclude a bounded face. In the plane we prove a comparison at infinity by repairing only the large labels on a separate scale. No classification of the prescribed-volume minimizers is assumed.

## 1. Results

Let \(B\) be a smooth compact connected Riemannian manifold of dimension \(n\ge1\), possibly with smooth boundary, or \(\mathbb R^n\) or the closed half-space \(\mathbb R^n_+\). Let \(Y\) be any smooth compact connected positive-dimensional Riemannian manifold, also allowing smooth boundary. Use relative perimeter in the interior, the product metric, ordinary volumes and equal costs for interfaces counted once. For fixed \(q\ge2\) use \(q\) labeled chambers, with volumes \(x_i>0\) on the base and \(|Y|x_i\) on the product. On a compact base the volumes sum to \(|B|\); on the noncompact models one label is the infinite exterior and the others have finite volume. Write \(m\) for the least finite \(x_i\). Put
\[
 P(E)=\tfrac12\sum_i\operatorname{Per}(E_i),\qquad
 I_B(x)=\inf_{v(E)=x}P(E),\qquad
 h(Y)=\inf_{0<|U|\le |Y|/2}\frac{\operatorname{Per}_Y(U)}{|U|},
\]
where \(v\) is the vector of chamber volumes. The strict nonproduct assertion is
\[
                       I_{B\times Y}(|Y|x)<|Y|I_B(x).               \tag{1}
\]

**Theorem 1 (arbitrary ratios, \(n\le3\)).** There are \(c,C,m_0>0\), depending only on \(B,q\), such that for all \(0<m<m_0\) on compact bases, and all \(m>0\) on the two noncompact models,
\[
 \begin{array}{ll}
      h(Y)m^{1/n}<c &: \text{(1) holds},\\
      h(Y)m^{1/n}>C &: I_{B\times Y}(|Y|x)=|Y|I_B(x)
         \text{ and all minimizers are exactly products of base minimizers with }Y .
 \end{array}
\]
In dimension one the restriction on \(m\) can be dropped also on compact bases. The second implication is [A, Theorem], in fact in all dimensions.

**Theorem 2 (small cuts, all \(n\)).** There are \(c,\delta>0\) depending only on \(B,q\) such that (1) holds, at **any** \(m>0\), whenever some set \(U\subset Y\) satisfies
\[
                 0<\frac{|U|}{|Y|}\le\delta,\qquad
                 m^{1/n}\frac{\operatorname{Per}_Y(U)}{|U|}<c .
\]
This hypothesis concerns the same set in both inequalities. The Cheeger constant need not be attained.

The constants are not optimized. No assertion is made here of arbitrary-ratio failure in dimensions \(n\ge4\) for cuts of general fraction. For comparable finite volumes the two-sided result in every dimension is [S].

## 2. Reduction and elementary properties of base minimizers

Rescale the entire product by \(m^{-1/n}\) in length. Then the least normalized finite volume is one and the fiber Cheeger constant and all cut ratios are multiplied by \(m^{1/n}\). Denote the scaled base by \(T\), the scaled fiber by \(Z\), the volume vector again by \(x\). Product competitors always give the upper bound \(|Z|I_T(x)\). Base minimizers exist by the compact direct method and [S, §7.1] on the noncompact models.

Suppose a product is minimizing. Let \(U\subset Z\) have fraction \(0<\theta\le1/2\) and cut ratio \(d=\operatorname{Per}_Z(U)/|U|\). For any pair of base partitions \(F,G\) with weighted mean volumes \(\theta v(F)+(1-\theta)v(G)=x\), use \(F\) over \(U\) and \(G\) over the complement. BV gluing gives
\[
           I_T(x)\le\theta P(F)+(1-\theta)P(G)
                           +d\theta\,\operatorname{dist}(F,G),     \tag{2}
\]
where \(\operatorname{dist}\) is the volume of disagreement. Indeed the seam is charged only where the labels of the slices differ. In the infinite case only finite volumes are constrained.

In dimension one arrange consecutive intervals realizing the jump minimum on the circle or interval (respectively \(q\) or \(q-1\)), or the analogous string with exterior tails on the line or ray (respectively \(q\) or \(q-1\)). Place a unit label next to a neighbor of volume at least one, using the exterior neighbor at an end of the finite string on a noncompact model. On the first branch merge that unit interval into the neighbor; on the other branch transfer \(\theta/(1-\theta)\le1\) back from the original neighbor to the unit label by moving their common endpoint. The first score drops by at least one, the other does not increase, and the disagreement is at most two. Thus \(d<1/2\) contradicts (2). This proves both statements for \(n=1\).

For \(n\ge2\) use sequences indexed by \(j\), usually suppressing the index. For Theorem 1 assume contrary examples with \(d\to0\), taking cuts with ratio at most twice the Cheeger constant and with \(m\to0\) on a compact base. For Theorem 2 take contrary examples with \(d\to0,\ \theta\to0\). We will prove contradictions to (2). On a compact base the scaled spaces are \(T_j=S_{L_j}\), the lengths of a fixed compact manifold \(S\) multiplied by \(L_j=m^{-1/n}\). Pass to subsequences so \(L_j\to\infty\) or \(L_j\) tends to a finite positive limit; the latter is needed only in Theorem 2.

### 2.1. Compact representatives of the noncompact models

After rescaling a noncompact base choose, for each list of volumes, a bounded-support base minimizer (support refers to the finite labels). By [S, §7.1] it embeds as a minimizer with the same score into
\[
 T_j=(S^1_{L_j})^n
       \quad\text{or}\quad (S^1_{L_j})^{n-1}\times[0,L_j],
\]
respectively, for all sufficiently large periods depending on that list. Use \(L_j\to\infty\), taking the margin to all artificial cuts and to the far wall to infinity, retaining the original free wall. The old infinite exterior now has volume tending to infinity. These \(T_j\) are again rescalings of a fixed smooth compact base.

For these representatives (2) is used **only** for tests which transplant back, not as an assertion about the product profile of a finite quotient. Perturbations of the embedded minimizer by flows with bounded displacement leave only exterior near all artificial cuts, so the pair of partitions extends back at unchanged perimeter and disagreement. A merge into another label from a bounded-volume label has the same property. For transfers out of a finite prescribed donor the support stays in the original finite union, and for transfers from the old exterior one may take an extra ball of fixed bounded volume in the growing empty margin. The later comparisons on larger scales use base minimality alone on \(T_j\). This covers every use of compactification below.

### 2.2. Local bounds and pressure

Write \(E=E_j\) for a minimizing base partition, \(P(E)=I_T(x)\), so now all \(T_j\) are compact and \(\min_i x_i=1\). On expanding \(T_j\) we use the following consequences of the elementary arguments in [A, §§2–3]; they apply to a **single** minimizer with no interaction term.

1. Balls of fixed bounded radii have uniformly controlled geometry in Euclidean or half-space charts. In a ball of radius \(R\ge1\), for each fixed \(R\) and all sufficiently large \(j\), the perimeter is at most \(C R^{n-1}\), with \(C\) independent of \(R\). Overwrite in a slightly larger coordinate box by slabs having the individual volumes in that box, including seam costs. The same bound holds for smaller radii by the same argument.
2. Each label satisfies \(\operatorname{Per}(E_i)\le C(x_i+1)\). Merge it into the neighbor with largest contact, saving at least \(1/(q-1)\) of its perimeter, and restore \(x_i\) within the merged label by the unit-net cut of [A, §3.2]. By the local BV Sobolev inequality there, every label of volume at least one is visible with a uniformly positive volume in some unit ball.
3. As in [A, §3.3], for each nontrivial cut of labels a bounded-radius ball sees both sides with positive volume bounded below, by continuity of a local average along paths. Take pointed limits with BV compactness. The volume derivatives of smooth interior fields on these limits together span the sum-zero hyperplane: an annihilator gives a linear combination of label indicators constant on each connected chart, contrary to the mixed chart for a cut between two distinct coefficient levels. A fixed number of transported fields with uniform smooth bounds on bounded supports thus give a uniformly invertible volume matrix along a subsequence. Small volume errors \(a\) of sum zero are repaired with times \(O(|a|)\), also for partitions sufficiently close in measure on these supports. For locally bounded perimeters the cost increase is \(O(|a|)\). All estimates use only a bounded number of local neighborhoods.

When \(L_j\) remains bounded the same local and correction bounds follow by compactness and [H, §2]. In either case there are pressure vectors \(p_j\) with sum zero, uniformly bounded, such that
\[
                          \delta P=p_j\cdot\delta v                \tag{3}
\]
on smooth flows tangent to the wall, including interior flows. Indeed correct volumes using the selected fields to differentiate the minimizing condition; invertibility and the local perimeter bounds control \(p_j\). In particular there are corrections \(G(a)\) of \(E\) to \(x+a\) with
\[
          P(G(a))=P(E)+p_j\cdot a+O(|a|^2),\qquad
                       \operatorname{dist}(G(a),E)\le C|a| .         \tag{4}
\]
This follows by Taylor expansion of the local Jacobians and the BV flow estimate [H, (4)]. The estimates are uniform along the subsequence.

## 3. Proof of Theorem 2

Here \(\theta\to0\). For any test \(F\) with bounded disagreement from \(E\), use \(G(a)\) of (4) at \(a=-\theta(v(F)-x)/(1-\theta)\) in (2). Dividing by \(\theta\) gives
\[
                  P(F)-P(E)\ \ge\ p_j\cdot(v(F)-x)-o(1),             \tag{5}
\]
since \(d\to0\); the error can depend on the fixed disagreement bound.

After extraction every label has bounded or diverging volume. There is at least one bounded label, because the minimum is one. Choose one of minimum pressure **among the bounded labels**, say \(i\), taking another subsequence to fix the choice. Its perimeter is bounded below by a positive constant, since its volume is at least one, the complement also has volume at least one, and the relative isoperimetric inequality on the fixed connected compact manifold scales as the smaller volume to the power \(1-1/n\). Merge \(i\) entirely into its largest-contact neighbor \(k\), saving at least a positive constant. This has bounded disagreement, so (5) forces
\[
                            p_{j,i}-p_{j,k}\ge c_0>0 .
\]
Thus \(k\) must have diverging volume, which already excludes the bounded-period case.

Now transfer back from \(k\) to \(i\) an arbitrary **fixed** volume \(t\ge1\) for all sufficiently large \(j\). The extra perimeter can be made at most \(C t^{1-1/n}\), with \(C\) independent of \(t\). Indeed rescale by \(t^{-1/n}\), so the desired transfer has volume one, the donor has volume at least one and the periods still diverge. Use the same net cut as in §2.2: order cells by the ratio of donor trace on cell faces to donor mass, using radii from coarea so the total trace is bounded by a constant times total donor mass. Take the cheapest prefix and cut one last cell by a coordinate plane. The new interior cut costs a bounded amount in these units, and existing interfaces outside the donor cannot increase by relabeling. On an old infinite exterior one can instead take a fresh ball. Applying (5) to this change of the **original** partition, not of the merged one, implies \(C t^{1-1/n}\ge c_0 t-o(1)\), impossible for large fixed \(t\). This proves Theorem 2.

## 4. A stable blowup forced by cheap cuts

Return to expanding \(T_j\) with \(d\to0\), now without any further restriction on \(0<\theta\le1/2\). The argument through this section works in all \(n\ge2\).

### 4.1. The limiting partition

Choose centers seeing uniformly positive unit-ball volume of a fixed unit label by §2.2. Take a pointed subsequence in Euclidean or boundary-flattening charts, converging smoothly in the metric to \(\mathbb R^n\) or a closed half-space \(X\). The partitions converge locally in measure, including up to a wall by relative BV compactness, to a partition \(E_\infty\). Omit empty limiting labels. The chosen label has positive volume at most one. The interface measures converge locally with no loss, also up to the wall: on balls of good radii insert the limit inside, leaving the old partition outside. Use half-balls in a wall chart, with seam only on the artificial spherical face. For almost every radius the traces converge in measure after extraction by Fubini and the face has no perimeter charge. The inserted cost converges to the relative limit cost by smooth metric convergence. The volume errors are \(o(1)\) and are corrected at cost \(o(1)\) by §2.2. Minimality and lower semicontinuity give convergence of the masses. Using dense continuity radii and centers gives the measure assertion; on each such ball lower semicontinuity for each label gives convergence of all the individual variations. In particular no mass can escape into the wall. By strict BV convergence and the continuity theorem for variation integrals the unoriented tangent-plane measures converge as well, using the half-sum of the label variations and the convergence of the metrics. Consequently the first and second variations of area and volumes for a fixed smooth compactly supported field, tangent to the wall when present, converge to the corresponding ones on \(X\): the area derivatives are continuous local derivatives of the tangential Jacobian and the volume derivatives use the ordinary Jacobian.

The limit obeys a uniform local perimeter comparison
\[
      P(E_\infty;B)\le P(F;B)+\Lambda\,\operatorname{dist}(E_\infty,F) \tag{6}
\]
for changes supported compactly in a sufficiently small ball \(B\), relative to \(X\) and allowing changes up to a wall. In fact the same insertion argument with \(F\) on a slightly larger continuity ball gives (6). The mean error here is just the individual volume error, controlled by twice the disagreement plus \(o(1)\). The modified densities on the correction supports remain close if the ball is sufficiently small. It suffices to treat changes not increasing the original local cost, so their local perimeter bounds remain uniform. Outside the change the common costs cancel. This also permits competitors erasing a label locally.

Every finite-volume label of the limit is bounded up to null sets. Indeed at a density point take a fixed small ball (intersected with \(X\)) and write \(f(r)\) for the label's volume in it. Merging the label in the ball into a best neighbor gives its interior perimeter bounded by \(C(f'(r)+f(r))\) at almost every radius by (6) and coarea. A relative Sobolev bound for the portion in the ball, counting the cut, implies \(f^{1-1/n}\le C(f'+f)\). For small fixed radii absorb the \(f\) term and integrate to get \(f(r)\ge c r^n\). Disjoint balls would contradict finite volume if the density points were unbounded. The same argument holds **uniformly for the original minimizers** on \(T_j\), using §2.2 to prove (6) there and using coordinate balls with uniformly controlled metric, including wall charts. In particular the labels of bounded total volume on \(T_j\) are covered, up to null sets, by boundedly many fixed-radius balls in total. We use this in §7.

By §2.2 the limiting interface measure satisfies the growth bound
\[
                             \mu(B_R)\le C R^{n-1}                 \tag{7}
\]
in balls of all radii, including those meeting the wall. After extraction \(p_j\to p\). Use the notation \(\mathcal F=P-p\cdot v\) on \(X\) only for differences under compactly supported changes, so infinite areas or volumes are never subtracted. By (3) this functional is stationary for smooth compactly supported wall-tangent fields.

### 4.2. Opposite flows and the second-order correction

For every such field \(W\), let \(Q_\infty(W)=\delta^2\mathcal F(W)\) denote the second derivative along its flow. Then
\[
                              Q_\infty(W)\ge0                      \tag{8}
\]
with **no volume constraint** on \(W\).

Use the transported wall-tangent field on \(T_j\), with flow \(\psi_t\). Put \(\alpha=\theta/(1-\theta)\le1\). In (2) start with \(F=\psi_t E\), \(G_0=\psi_{-\alpha t} E\). Their weighted mean volume error is \(O(\theta t^2)\): the linear terms cancel and \(\theta+(1-\theta)\alpha^2=\theta(1+\alpha)\le2\theta\). Correct only the second branch using §2.2 with times \(O(\theta t^2)\), since \(1-\theta\ge1/2\); call the result \(G\). The support bounds and the Jacobian formula give Taylor estimates through third order uniform in \(j,\theta\) for small \(t\) at this fixed field.

For \(\mathcal F_j=P-p_j\cdot v\) the change from \(G_0\) to \(G\) is \(O(\theta |t|^3)\). Indeed the derivatives of \(\mathcal F_j\) in all correcting times vanish at the unperturbed \(E\), so at \(G_0\) they are \(O(|\alpha t|)\) by bounded mixed second derivatives. The squared correcting times are \(O(\theta^2 t^4)\). These bounds hold also if the two systems of field supports overlap. The pressure term cancels exactly in (2) because the final mean volumes are exact. Also \(\operatorname{dist}(F,G)\le C|t|\), by the bounded local areas and the BV flow estimate. Thus (2) gives
\[
           0\le \tfrac12\theta(1+\alpha)t^2 Q_j(W)
                                  + C\theta |t|^3+C d\theta |t|,    \tag{9}
\]
where \(Q_j\) is the second derivative of \(\mathcal F_j\). Divide by \(\theta(1+\alpha)t^2\) for fixed nonzero small \(t\), take \(j\to\infty\) using §4.1, then \(t\to0\). This proves (8) even when \(\theta\to0\).

### 4.3. Doubling

When \(X\) is a half-space, reflect the **same labels** across its wall. The double has no interface measure on the wall by the matching BV traces. It satisfies (6) on full balls, reducing the radius if necessary: apply (6) separately to the two half-space restrictions of a competitor and discard any additional competitor seam on the wall. Growth (7) persists. The double is stationary for every compactly supported field. Indeed first variation is linear and invariant under reflection, so it suffices to average a field with its reflected pushforward. This gives an equivariant field whose restriction is tangent to the wall. Its variation is twice the half-space variation. Similarly (8) holds for **equivariant** fields; no assertion of stability for arbitrary fields of the double is needed or inferred.

In summary we now have a partition of \(\mathbb R^n\) with a positive bounded chamber, satisfying (6) and (7), stationary for the pressure functional, and satisfying (8) for compactly supported smooth fields, restricted in the reflected case to the equivariant ones. The remainder of the proof excludes this situation for the blowups above when \(n=2,3\).

## 5. Tracing the index form in dimensions two and three

Use the full-space partition from §4.3, writing \(\Sigma\) for its interfaces with each counted once. The argument below is local in support. It does not apply a finite-total-perimeter stability theorem to a partition of infinite total perimeter.

### 5.1. Regularity input

In dimension three use [LM, definition (1.1), Theorem 1.1 and §2] for perimeter \((\Lambda,r_0)\)-minimizing clusters. The hypotheses here are (6), positive volume of the retained labels and locally finite perimeter. The comparison is for arbitrary cluster changes of compact support in a small ball. The regularity is local; the definition in [LM, §1.2] uses sets of locally finite perimeter and positive measure. In particular the local almost-minimal-set argument uses changes in a bounded ball only (the currents in [LM, Appendix A] can equally be restricted on a larger ball, where the map is the identity near its boundary). At a sufficiently small radius the altered positive chambers remain positive, with no size restriction needed on infinite ones.

The local models are a plane, three half-planes along a line at \(120^\circ\) (type \(Y\)), and the cone over the edges of a regular tetrahedron (type \(T\)), up to \(C^{1,\beta}\) local diffeomorphisms for some \(\beta>0\), with the stated models as tangent cones up to rigid motions. There are locally finitely many sheets, triple curves and isolated \(T\) points. Complementary sectors have constant labels and neighboring sectors have different labels because the sheets are in the interface support. At a \(T\) point **all four** local sectors are pairwise adjacent, hence have distinct labels. At a triple curve all three labels are distinct.

In dimension two one can use the same result by taking the product partition with a line. It satisfies (6) in three dimensions by slicing competitors perpendicular to the line, integrating the planar inequalities and bounding the sliced perimeter by the full competitor cost. The product has no \(T\) points by translation invariance and local finiteness of those points. Slicing the regular and \(Y\) charts transversely to the invariant direction gives the planar models of a regular arc or a triple point at \(120^\circ\).

Each regular sheet has constant signed mean curvature \(p_i-p_j\) for the normal from \(i\) to \(j\), by stationarity (mean curvature is the trace of the derivative of that normal). Thus the sheets are smooth in their interiors. They and the common triple set are smooth up to \(Y\) points by the local Kinderlehrer–Nirenberg–Spruck argument in [G, Corollary 5.6 and its proof]: three \(C^{1,\beta}\) sheets with constant mean curvatures meet at the constant transversal angles. No smoothness through \(T\) points will be used.

### 5.2. A local trace inequality

For every smooth compactly supported \(\Psi\) vanishing near the \(T\) points, even under the given reflection if applicable, we claim
\[
                  \int_\Sigma |\mathrm{II}|^2\Psi^2
                               \le\int_\Sigma |\nabla^\Sigma\Psi|^2. \tag{10}
\]
The trace idea and the index form are those of Milman–Neeman [M, §§2.12, 4.2]. We give details because our stability is unconstrained but possibly restricted by reflection, and the supports lie in an unbounded partition.

For a smooth compactly supported field \(W\) away from the \(T\) points put \(f=W\cdot\nu\) on a sheet with chosen unit normal \(\nu\), let \(\eta\) be its outward unit conormal along a triple set and write \(\mathrm{II}(u,v)=\langle D_u\nu,v\rangle\). In this notation the second variation is the sum over sheets \(S\) of
\[
 \int_S \left(|\nabla^S f|^2-|\mathrm{II}|^2 f^2\right)
                    -\int_{\partial S} f\,(W\cdot\eta)\,
                                                \mathrm{II}(\eta,\eta). \tag{11}
\]
For a verification, the first variation at the moving sheets is the sum of the interior terms \((H-p_i+p_j) f\) integrated on the sheets and the junction term \(W\cdot\sum\eta\) integrated on each triple set. The coefficients vanish at time zero. Differentiating the mean curvature gives \(-\Delta_S f-|\mathrm{II}|^2 f\), since \(H\) is constant on the sheet. This follows by differentiating the trace of \(D\nu\): for a normal motion \(f\nu\), the metric derivative is \(2f\,\mathrm{II}\) and the second form derivative is \(-\nabla^2_S f+f\,\mathrm{II}^2\); a tangential motion contributes the derivative of \(H\) along the motion, here zero.

The derivative of \(\sum\eta\) is perpendicular to the common triple tangent space since \(\sum\eta=0\) initially. On each side \(\dot\eta\cdot\nu=\partial_\eta f-\mathrm{II}(W^\top,\eta)\), by differentiating orthogonality to \(\nu\); \(W^\top\) is tangential to that sheet. The terms \(f\partial_\eta f\) cancel the integration by parts boundary terms. The common component \(U\) of \(W\) tangent to the junction contributes zero after summing: for cyclically oriented normals the three quantities \(\mathrm{II}(U,\eta)\) agree, by differentiating the constant angles along \(U\) (the normal-plane frame rotates with a common angular speed), while the three \(f\)'s sum to zero. This gives (11); in dimension two the junction tangent is zero and boundary integrals are point sums.

For a vector of constants \(a=(a_i)\), prescribe the scalar speeds
\[
                   f_{ij}=(a_i-a_j)\Psi.
\]
They are admissible as limits of physical speeds. At a triple with cyclic normals their sum is zero, so a unique vector in the normal two-plane gives those three normal components. On each incident sheet its conormal component is, up to a choice of sign,
\((a_i+a_j-2a_k)\Psi/\sqrt3\), since \(\eta_{ij}\) is parallel to \(\nu_{ik}+\nu_{jk}\). This prescribed junction vector is smooth and compactly supported away from \(T\).

For the approximation, extend this vector smoothly to an ambient field near the triple sets, using compactly supported cutoffs away from the \(T\) points. Subtract its normal component from the desired speed on each sheet. The residual is smooth up to the junction, vanishes there and is \(O(r)\) at intrinsic distance \(r\) from it on the fixed support. Multiply the residual by a cutoff zero for \(r\le\epsilon\) and one for \(r\ge2\epsilon\) with derivative \(O(1/\epsilon)\). Extend that correction times the normal smoothly in separate tubular neighborhoods of the sheet interiors. For each fixed \(\epsilon\) this is possible on the compact support away from junctions. The resulting speeds converge in \(H^1\) on the sheets: the gradient errors are uniformly bounded in a collar of vanishing area. The junction vectors are unchanged. In the reflected case average the fields with their reflected pushforwards. Reflection preserves the labels, the desired normal speeds and the prescribed junction vectors, so this preserves convergence and supplies equivariant fields. Formula (11) thus passes to these prescribed speeds using (8).

Sum the inequalities over the coordinate vectors \(a\). Every junction term cancels since the coefficient vectors of \(a_i-a_j\) and \(a_i+a_j-2a_k\) are orthogonal. The squared difference coefficients on a sheet sum to two. This proves (10), without needing to control curvature at a \(T\) point.

### 5.3. Zero curvature

Use smooth logarithmic radial cutoffs equal to one on \(B_R\), vanishing outside \(B_{R^2}\) and with gradient at most \(C/(r\log R)\) in between, centered on the reflection wall when applicable. The right side of (10) for this outer cutoff tends to zero by (7): summing on dyadic annuli gives \(O(1/\log R)\) for \(n=3\), and less for \(n=2\). In three dimensions also cut off near the finitely many \(T\) points on the support, going from zero inside radius \(\epsilon^2\) to one outside \(\epsilon\), with gradient at most \(C/(r|\log\epsilon|)\). For fixed \(R\) the additional energy tends to zero by the same annular bound at these points. Choose the inner cutoffs in reflection pairs and let \(\epsilon\to0\) first. Testing on each fixed compact regular patch now gives \(\mathrm{II}=0\) there. Every regular sheet is flat.

## 6. The space case

Suppose \(n=3\). Take a regular interface point on the boundary of the nonempty bounded chamber. Such points exist since that chamber has positive perimeter. The connected regular face there lies in a single affine plane; its label pair is locally constant, so its closure is contained in the compact boundary of that chamber (use the open representatives of [LM]). Its relative interior in the plane is open. At a triple edge the face terminates on a straight segment, since the incident planes are distinct and intersect transversely. At a tetrahedral point there is only one local sector of the face for that pair of labels, by the four distinct labels. Its angle is
\[
                         \omega=\arccos(-1/3),
\]
the angle between two vertex rays of a centered regular tetrahedron. These are all possible local boundary points by §5.1.

For detail, the closure of this bounded planar face has nonempty boundary in its plane. It has a half-plane model along each open side and a single plane sector at each vertex; no other branch of the same face can return at such a point since each adjacent label pair occurs only once there. The locally finite sheet, edge and vertex decomposition is finite on this compact closure. A closed straight edge without vertices is impossible. Thus the boundary consists of disjoint simple polygonal loops, each vertex joining two sides. On the outer loop the enclosed polygon has the face on the inner side of each boundary arc, so **every** interior angle is \(\omega\). But \(3\pi/5<\omega<2\pi/3\), by the cosines \((1-\sqrt5)/4>-1/3>-1/2\). The angle sum would require strictly between five and six vertices. This contradiction proves the nonproduct assertion of Theorem 1 in dimension three.

## 7. The plane case

A straight hexagonal chamber cannot be excluded by angles alone. We need a comparison at infinity and must not assume that a reflected limit minimizes under arbitrary nonsymmetric volume changes.

### 7.1. Repair of the large labels

As in §3, pass to a subsequence classifying all original labels into the bounded-volume group \(H\) and the diverging-volume group \(D\) on \(T_j\). Both are nonempty in the expanding case. By §4.1 the original \(H\) chambers are covered by boundedly many balls of bounded radii. We claim that changes of bounded volume in labels \(D\) with sum zero can be corrected **away** from these balls and any chosen fixed-radius comparison ball, at cost \(o(1)\) as \(j\to\infty\). This is for the original partition or one modified only inside the comparison ball. The bound on volumes and the comparison radius may be arbitrary fixed constants.

If \(|D|=1\) no correction is needed. Otherwise choose \(s_j\to\infty\) sufficiently slowly that \(L_j/s_j\to\infty\) and \(x_i/s_j^n\to\infty\) for every \(i\in D\). On the bases rescaled once more by \(1/s_j\), the same partitions still minimize at their new volumes. They still have uniform local perimeter bounds by the overwrite of §2.2. Each label in \(D\) is visible on a unit ball by the per-label argument there, which uses only the lower bound on the volume of the **one** label being tested. All labels in \(H\) disappear in volume in these units. For each cut of \(D\) take a mixed pointed limit as in §2.2; along paths the complementary group of large labels still has a positive share whenever the first group's share is bounded away from one, up to the vanishing total volume of \(H\).

The excluded balls shrink to finitely many points or escape on each such chart after extraction. Remove those points when choosing the compactly supported interior correction fields. Each limit interior minus finitely many points is connected, so the annihilator argument still gives full rank on the sum-zero space of \(D\). This remains true along a further subsequence with transported fields supported off the excluded balls. Their local costs are bounded in the new units. A bounded error in original units needs times \(O(s_j^{-n})\) and therefore costs at most
\[
                      C s_j^{n-1}s_j^{-n}=O(1/s_j)
\]
in original perimeter, proving the claim. Equivalently the construction can always be made after further extraction for each fixed comparison, which suffices for the limiting inequalities below.

### 7.2. A bound on the density at infinity

Use the full-plane network from §§4–5, including the reflected one when necessary. It is locally finite and straight. All labels in \(H\) that are present in the limit are bounded, including after reflection. For every sufficiently large good radius \(R\) centered at a fixed \(O\) (on the reflection line if present), consider a finite straight network filling the disk with the old trace, using only labels from \(D\). Let its length in that disk be \(L_{\rm fill}\). Then
\[
                     L(R):=\mu(B_R(O))\le L_{\rm fill}+C           \tag{12}
\]
with \(C\) independent of \(R\).

Indeed on the original chart replace the inside of the disk by this filling, restricted to the half-disk in the wall case. Choose radii of trace convergence and perimeter continuity as in §4.1. The trace mismatch costs \(o(1)\) for each fixed \(R\), and the metric tends smoothly to Euclidean. Restore **exactly** the old amounts of all bounded labels inside the disk by painting disjoint disks in its interior, one per nonzero amount. Their total perimeter is bounded independently of \(R,j\) because these amounts are bounded by the original total volumes of \(H\). For all sufficiently large \(R\) there is room, also in the half-disk. The radii adjust continuously to the desired areas in the varying metric. This overwrite can only remove existing interior interfaces besides its circle costs. Errors in \(D\) now sum to zero and are \(O_R(1)\), so §7.1 repairs them at \(o(1)\) cost outside the comparison. Base minimality on \(T_j\), then \(j\to\infty\), gives (12). For a reflected limit apply the same argument to the upper and reflected lower restrictions of the filling separately and add; the free line charges no seam. This proves (12) without a minimization hypothesis for the double. The good radii form a full-measure set by the trace extraction in §4.1.

For almost every radius write \(N(R)\) for the number of intersections with the circle. With \(\tau\) the outward-directed unit tangent along each intersecting segment and \(\nu_R\) the radial unit vector there,
\[
 L(R)=R\sum \tau\cdot\nu_R\le R N(R),\qquad
 L'(R)=\sum\frac1{\tau\cdot\nu_R}\ge N(R).                           \tag{13}
\]
The first identity sums the tangential divergence of \(x-O\), with the internal endpoint terms cancelling at \(120^\circ\) triples. The second follows by slicing straight segments; at a good intersection \(\tau\cdot\nu_R>0\). The length function is locally absolutely continuous for positive radii by local finiteness and the elementary segment formula, including across tangencies. Thus \(L(R)/R\) is nondecreasing with a finite limit \(D_\infty\) by (7). That limit is independent of the fixed center by inclusion of disks with radii differing by a constant.

Take good \(R\to\infty\) with \(N(R)\le D_\infty+o(1)\), possible by integrating (13) over \([r,2r]\) and using the density limit. If \(D_\infty>3\), (13) implies \(N(R)\ge4\) eventually. Fill the disk by radial sectors using the successive circle labels, all in \(D\). Two successive radii form an angle \(\phi\le\pi/2\). Move the apex for just this pair to distance \(R/4\) along their bisector, connecting the two circle endpoints to it and adding the segment from it to the center. The two regions released on either side are given to the respective neighboring labels; the center segment can be omitted when these labels agree. This is a valid filling inside that sector, and replaces length \(2R\) by at most
\[
                R\left(2\sqrt{1+1/16-\tfrac12\cos(\phi/2)}
                                      +\tfrac14\right)
                             \le (2-c_1)R,\qquad c_1>0.
\]
The strict uniform gap follows already from \(\cos(\phi/2)\ge1/\sqrt2\). By (12) this implies \(L(R)/R\le N(R)-c_1+C/R\), a contradiction. Thus \(D_\infty\le3\).

### 7.3. Excluding a bounded chamber

The network has a triple point: without one its straight sheets continue as whole lines, which are disjoint and parallel if there is more than one, leaving no bounded chamber. Recenter (13) at a triple point. The small-radius length ratio is three, and the large-radius limit at most three, so equality holds throughout. Thus almost every intersection has \(\tau\cdot\nu_R=1\). Every nontrivial segment must lie on a line through this center, since otherwise it has nonradial intersections on an interval of radii. No further triple point can occur on these lines, and the three incident half-lines form the entire network. This again excludes a bounded chamber. Theorem 1 follows.

## Dependencies and comparison

* [A] [Large clusters on products: an exact cylinder theorem without volume-ratio bounds](https://github.com/blakestone-x/math/blob/9d81baf6e6d1c97fdccbc61d0b76b60bd1813499/Square-Partitions/arbitrary-ratios-product-isoperimetry-3495/theorem.md). Product side of Theorem 1 and elementary unit-scale estimates in §§2–3 of that note.
* [S] [The sharp Cheeger scale for shrinking chambers and large clusters in Euclidean products](https://github.com/blakestone-x/math/blob/d1593da7f8337db714514354f60a3ceffc5b894b/Square-Partitions/sharp-cheeger-scale-euclidean-products-3489/theorem.md). Its §7.1 gives compact representatives for each fixed noncompact list, without any uniformity in its largest entry needed here.
* [H] [Product isoperimetry without regularity assumptions](https://github.com/blakestone-x/math/blob/d3e1995c15e5fc14d00c55821e6c0dcb93f062c9/Square-Partitions/hutchings-product-isoperimetry-cheeger-3487/theorem.md), §2 and standard BV references there.
* [LM] G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709v1#page=2), §§1.2–1.3, Theorem 1.1 and §2, presenting Taylor regularity for perimeter almost-minimizing clusters. We use the local regularity, not an improved convergence theorem.
* [G] E. Milman and J. Neeman, [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://arxiv.org/pdf/1805.10961v3#page=30), Corollary 5.6 and its proof on smoothness at a constant-angle triple junction. [M] The same authors, [The Structure of Isoperimetric Bubbles on \(\mathbb R^n\) and \(\mathbb S^n\)](https://arxiv.org/pdf/2205.09102v4#page=31), §§2.12, 4.2 for the index form and its trace. The local calculation in §5 explains precisely the altered stability and reflection hypotheses; no zero-integral test is needed because of (9).
* For context on infinite planar partitions see M. Novaga, E. Paolini and V. M. Tortorelli, [Locally isoperimetric partitions](https://arxiv.org/pdf/2312.13709#page=14), Theorem 4.2, including the possible ends of a locally isoperimetric planar partition. We instead prove the comparison needed in (12) directly for blowups, including a free wall.

The December 17, 2026 literature screen covered product isoperimetry, infinite clusters, Plateau regularity and the traced index form. No historical priority, proof-assistant verification or external peer review is asserted.
