# Sharp arbitrary-ratio Cheeger scale for weighted Euclidean double bubbles

December 17, 2026. Independently checked. Separate follow-on to the equal-cost standard-bubble proof.

Let \(B=\mathbb R^n\) or a Euclidean half-space, \(n\ge2\), with two finite chambers of positive volumes \(x_1,x_2\), an unbounded exterior, and fixed positive interface costs \(\sigma_{12},\sigma_{13},\sigma_{23}\) satisfying all strict triangle inequalities. Use ordinary volumes, relative interfaces, no wall charge, and define \(m=\min(x_1,x_2)\). For any positive-dimensional compact connected smooth fiber \(Y\), with or without free wall, there are constants \(c,C>0\) depending only on \(n,\sigma\) such that
\[
 h(Y)m^{1/n}<c\implies I^\sigma_{B\times Y}(|Y|x)<|Y|I^\sigma_B(x),
\qquad
 h(Y)m^{1/n}>C\implies\text{exact product value and only products minimize}.
\]
The high side follows from [3503]; strictly triangular three-label metrics meet its deletion condition. The low side below is new, at all scales and all ratios. No claim for spatially varying prices or weak triangles.

## 1. Exact two-slice inequality and bounded ratios

Rescale lengths by \(m^{-1/n}\), relabel the smallest chamber as 1, and pass to a subsequence with fixed relabeling if necessary. Under failure of the low side along rescaled \(h(Y_j)\to0\), the base minimizer's product is a minimizer. By [Lawlor, Theorem 9.1] a standard weighted double bubble is a minimum (in the Caccioppoli-partition setting see [BN, Definition 2.1 and §3, immediately after Definition 3.1]). For the half-space, choose the full standard weighted double bubble of the doubled volumes, with its axis contained in the proposed reflecting plane, and restrict to a half. Each spherical cap or disk is symmetric about that plane. Reflecting an arbitrary half-space competitor with its same labels introduces no seam because its two traces match. This proves minimality of the restriction and allows a standard reference in both cases.

For each fiber choose a set of fractional volume \(0<\theta\le1/2\) and cut-to-volume ratio \(d\to0\). Write \(E_j\) for the rescaled reference and \(P_j=P^\sigma(E_j)\). If two base partitions \(F,G\) have weighted mean finite volumes \(x\), BV gluing gives
\[
 P_j\le \theta P^\sigma(F)+(1-\theta)P^\sigma(G)+
          \sigma_{\max}d\theta\,\operatorname{dist}(F,G).             \tag{1}
\]
The disagreement is ordinary volume. The seam vanishes where the slice labels agree and has cost at most \(\sigma_{\max}\) elsewhere; no angle assumption at the seam is needed.

If the rescaled larger volume is bounded along a subsequence, take \(F\) all exterior and \(G\) the dilation of \(E_j\) by \((1-\theta)^{-1/n}\) (about a point of the wall in the half-space case). Their mean is exact. The weighted perimeter average is \((1-\theta)^{1/n}P_j\), and their disagreement is \((x_1+x_2)/(1-\theta)\), uniformly bounded on this subsequence. The relative isoperimetric inequality for the unit chamber gives \(P_j\ge c_0>0\) (each incident interface has cost at least \(\sigma_{\min}\)). Concavity gives \(1-(1-\theta)^{1/n}\ge\theta/n\); dividing (1) by \(\theta\) contradicts \(d\to0\). This does not give a uniform constant by itself when the ratio diverges; that is the remaining case.

## 2. Local convergence and coordinatewise volume correction in the diverging-ratio case

For larger volume tending to infinity, place the standard double bubbles with their junction-circle centers at the origin and the symmetry axis fixed. By [BN, Lemma 3.3] the rescaled full-space unit-small-volume standard double bubbles converge locally in Hausdorff distance label by label to the weighted lens and their weighted areas converge in each ball about the origin containing the closed finite lens in the interior. In the half-space, use the restrictions of the doubled standards: apply the lemma after the fixed length normalization \(2^{-1/n}\) and rescale back, so that the half-lens has volume one. Its axis lies in the wall and the same centered-ball assertions follow by reflection, with halves of the full-space areas. The weighted lens consists of two spherical caps spanning a disk in the bulk-interface plane; the background away from the lens is exactly that plane separating labels 2 and 3. The costs are fixed, and if the identity of the smaller label was switched, use the corresponding fixed cost assignment.

We describe why this convergence supplies the differentiability needed below. The limiting spherical and planar boundaries are null for Lebesgue measure, so on compact subsets away from them the local Hausdorff convergence of closed labeled regions excludes every incorrect label, giving local \(L^1\) convergence. Set \(a_i=(\sigma_{ij}+\sigma_{ik}-\sigma_{jk})/2>0\) for \(j,k\ne i\); then \(P^\sigma=\sum_i a_i|D1_{E_i}|\). In any indicated larger ball the sum of masses converges, and lower semicontinuity for all three terms forces convergence of each label's variation mass to its own limit. The same holds locally for test functions (use lower semicontinuity of variations and the total mass on the larger ball), and strict vector-measure continuity gives convergence of the corresponding tangent-plane integrals. Equivalently apply the usual Reshetnyak continuity theorem to each label variation; a compactly supported continuous function of position and unit normal can be tested inside a sufficiently large such ball. All variations below use fixed compact smooth fields and the smooth tangential Jacobian; this gives convergence for both first and second perimeter derivatives, also relatively to the wall where all admissible flows are wall tangent. Volume derivatives converge by local \(L^1\). There is no global perimeter convergence claim.

Choose two compact interior fields with supports in two clean limit patches, one crossing the small-to-label-2 cap and one crossing the outer 2-to-3 plane. Positive area of each patch and a normal bump give independent columns for the two finite volume derivatives. Both patches can be chosen strictly inside the open half-space if present. Thus the two fields give a uniformly invertible volume derivative matrix for \(E_j\) by convergence. Their derivatives and all relevant area derivatives are bounded on their fixed supports; hence any sufficiently small finite-volume error \(b\) admits corrections of times \(O(|b|)\) by the inverse function theorem. Uniformity follows from the uniform inverse bound, the bounded smooth volume Jacobians, and the same matrix estimate for partitions sufficiently close to \(E_j\) on the supports. Stationarity of a minimizing \(E_j\) follows by exact correction of any infinitesimal volume-preserving test, as usual; the uniform field bounds give a bounded two-component pressure vector \(p_j\) with the exterior pressure set to zero. Pass to a convergent subsequence. These arguments avoid using any weighted arbitrary-ratio blowup theorem.

## 3. Cheap cuts force an impossible radial stability at the lens

For any fixed compact admissible field \(W\), apply its flow to \(E_j\) with times \(t\) in the first branch, \(-\alpha t\) in the second, \(\alpha=\theta/(1-\theta)\le1\). The weighted mean volume error is \(O(\theta t^2)\) because the linear terms cancel. Correct the second branch alone using the fields from §2, with times \(O(\theta t^2)\). The functional \(P^\sigma-p_j\cdot v\) is stationary at \(E_j\). At the uncorrected second member its correcting-time derivatives are \(O(|\alpha t|)\) by bounded local mixed derivatives of the smooth Jacobians. Hence the correction costs \(O(\theta |t|^3)\) in that pressure functional, including quadratic correction-time terms. Disagreement of the final members is \(O(|t|)\) by the BV flow bound and uniform local perimeter masses. Now (1), with the exact mean and pressure linear term canceled, yields
\[
 0\le \tfrac12\theta(1+\alpha)t^2\,\delta^2(P^\sigma-p_j\cdot v)_{E_j}(W)
             +C\theta |t|^3+C d\theta |t|.
\]
Divide by \(\theta(1+\alpha)t^2\), take \(j\to\infty\) at fixed small nonzero \(t\), then \(t\to0\). The strict local convergence of §2 proves that the lens is stationary and its pressure-functional second variation is nonnegative for each compact admissible \(W\) (wall-tangent fields suffice). The two bulk labels have identical limiting pressures, since a normal bump on the bulk plane away from the lens has zero first perimeter variation and nonzero transfer between them. Subtract the common bulk pressure so that only the finite lens pressure \(p\) remains.

Let \(D\) be the radius disk in the bulk-interface plane filled by the lens, and let \(A\) be its local excess over the unchanged planar background. Each spherical cap area is at least \(|D|_{n-1}\): close it by \(D\) and apply the divergence theorem to the constant axial vector, then bound the flux by cap area. The strict triangle inequality therefore gives
\[
 A\ge(\sigma_{12}+\sigma_{13}-\sigma_{23})|D|_{n-1}>0 .
\]
In a half-space take halves of these quantities. Choose a smooth radial field about the junction's center equal to dilation on a ball containing the lens, with compact radial cutoff outside. It is tangent to the reflection wall; the background labels outside the lens are pure half-spaces and the radial cutoff preserves them exactly. Thus the functional variation along its flow has exactly
\[
 (e^{(n-1)t}-1)A-(e^{nt}-1)p|\Lambda_1|
\]
as its finite change. Stationarity forces \((n-1)A=np|\Lambda_1|\), and the second derivative is \(-(n-1)A<0\), contradiction. Therefore neither bounded nor diverging rescaled ratios allow counterexamples with cheap cuts; sequential contradiction gives a single constant \(c(n,\sigma)>0\) for all ratios. This finishes the proof.

## Sources

[Lawlor] Gary Lawlor, [Double bubbles for immiscible fluids in \(\mathbb R^n\)](https://arxiv.org/abs/1212.4580), Definition 6.1 and Theorem 9.1 (the introductory cross-reference calls it Theorem 8.1). [BN] Lia Bronsard and Michael Novack, [An Infinite Double Bubble Theorem](https://ems.press/content/serial-article-files/52312), §2 definitions of weighted lenses and locally finite-perimeter clusters, Definition 3.1 and Lemma 3.3 for the standard weighted double-bubble degeneration and local energy convergence. [3503] [Existing high-side theorem for strictly triangular costs](https://github.com/blakestone-x/math/tree/main/Square-Partitions/weighted-arbitrary-ratios-products-3503). Compare the unweighted pressure-functional argument in [3499, §4.2](https://github.com/blakestone-x/math/tree/main/Square-Partitions/cheeger-lower-threshold-arbitrary-ratios-3499). No priority or external review claim.