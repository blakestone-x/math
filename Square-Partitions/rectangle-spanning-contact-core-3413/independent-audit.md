# Independent audit of the spanning-core and residual theorem

**Date:** 2026-12-17 UTC  
**Reviewed SHA-256:** `7eb23eaa25e3facce7f6d78be1c6b8e01c4855c304684c0fb2666d40e492b760`  
**Verdict:** PASS, internal mathematical review, not formal verification or external peer review.

I checked the four pinned inputs [2673](https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), [3352](https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md), [3392](https://github.com/blakestone-x/math/blob/fe9a4a3133eae093e355e0a3b22d05b3a45517e2/Square-Partitions/rectangle-two-exceptions-phases-and-cutoff-3392/theorem.md), and [3407](https://github.com/blakestone-x/math/blob/6fd94dcd40ece491489a6468cf389d6ff638b1c8/Square-Partitions/rectangle-three-way-interactions-3407/theorem.md) against the uses in this text.

## Accounting and concentration

The graph uses open chambers, not whole labels. At a regular triple any two incident exceptional chambers share a positive-length edge; the same implication holds at a wall contact, and there are no corner contacts. Consequently different graph components cannot meet even at an isolated vertex. A pure vertical cut cannot intersect an exceptional interior or carry a seam of positive length, so cutting does not split a graph component.

For a nonspanning component the divergence calculation sums over its chambers. When \(z_i\ge z_j\), the horizontal coefficient equals \(\sqrt{1-z_i^2}+\sqrt{1-z_j^2}-1\), between zero and \(\sqrt{1-(z_i-z_j)^2}\). The vertical terms give exactly the indicated projection-normalized areas. Along a row a run with two exterior ends contributes one extra unit beyond the sum of the \(H\)'s. A free short end replaces this by \((1-H_{\rm tip})/2\), strictly positive except on a null set of heights. The integral of \(H\) in the scaled variable is \(\pi/3-\sqrt3/4=K^2/4\). The height projections and ordinary-only interfaces suffice to pay one baseline when no component spans.

For a spanning component the crosscut can be taken through open exceptional interiors and regular shared edges. After collars are appended, the two distinct collars are separated by this crosscut. Constant coloring of each complementary region preserves every incident seam and introduces no new positive-length interface. Thus the collared estimates, including the strengthened three-label estimate, apply to the component itself. In an interior block with multiple spanning components, subtracting one baseline per component in the lower bound can only weaken the bound; one suffices to pay the actual baseline. Each nonspanning component in such a block retains an additional strictly positive projected length.

I checked the concentration argument with the two rates: the minimum root sum under the \(0.9\) ceiling occurs at \(0.9,0.1\), and a larger share at the high rate already restores that rate by the endpoint comparison. At three labels, two spanning components would require excess at least 2, above \(3P<1.830\). On the unique one the first bound gives \(x_3>(48/73)^2>.432\); the second gives \(x_3>1/2\). The pure-cut cutoff for \(m=3\) at the upper area endpoint is below \(1.189\).

## Fit, equality and pressure

For \(n=1,2\) the horizontal jump count gives \(\int|\tau_y|\ge n\), hence the stated two tangent bounds. The worst horizontal span is at most
\[
  3(.151)+\sqrt{2.83^2-4}<2.456.
\]
After dilation by at most \(10/9\), margins can still be chosen within width 2.74. The greatest offset of an independent cap is \(\sqrt{.151}/K<.25\), its depth less than .44. The remaining ordinary width exceeds .26 even for a carrier incident to the isolated drawing. Thus two caps can be housed on one other cut, on opposite walls, with independent volume adjustments and positive slack. Distinct labels at the isolated collars can be assigned consecutive positions, and an end drawing uses only its end carrier.

When all residuals are positive the comparison moves the largest core share to full area without exceeding any other prescribed mass. The secant inequality for the square root has the saving sign stated. In the first numerical range \(I\le2.83-4/2.83<1.42\) (the end bound is smaller), so \((z+1)I<3\). In the second range \(\ell-n<2P-1<.22\). Both comparisons are strict. At unit dilation the resulting lower price is attained after rebuilding, so all omitted positive contributions vanish. This rules out additional exceptional components at the ends and in the spanning block, and rules out splitting a residual across components. In other interior blocks the amounts are below .0755, strictly beneath the lower diagonal onset of the paired phase; monotonicity of its lower boundary excludes every paired tie. No original carrier can switch labels inside a connected coarsened carrier without positive lost variation. This recovers the cap geometry before coarsening.

Finally the independent exceptional-area perturbations use a spanning tree with ordinary carriers treated as a single background. The width slack justifies both signs when varying a split share against its own cap. Horizontal dilation has tangential divergence \(\tau_x^2\) and exceptional area derivative equal to that area. Therefore
\[
 vp_1\le2(\ell-n)-\frac P2(4/R_0-R_0)
 <P(6-3R_0/2-2/R_0)-2
 \le P(6-2\sqrt3)-2<-.45 .
\]
This is a necessary negative-pressure condition if two residuals occur, not a proof that they occur or a classification of the core.
