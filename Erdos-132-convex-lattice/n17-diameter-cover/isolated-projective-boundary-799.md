# Stability and exclusion at the isolated-chord projective boundary

Retain the notation and one-tree hypotheses of [batch 798](isolated-midpoint-defect-798.md) for the 17-point Erdős #132 residual. The diameter is \(1\), the second and third distances are \(d,t\), and there are \(c\ge2\) isolated-chord components. Set \(\gamma=\pi/(2c)\) and \(C=\cos\gamma\). The diameter tree has \(m\) edges and maximum degree at most three, as in the staircase hypotheses of [batch 780](large-component-window-packing-780.md).

**Exact boundary exclusion.** If \(t/d=C\), then \(m\le3c\). In particular equality in the projective bound is impossible in the ten-edge case: it has only six isolated points, hence \(c\le3\). With two chord components, equality is impossible throughout the seven- through ten-edge cases.

## Quantitative stability and incidence bounds

Choose a representative chord from each component. The \(c\) projective direction gaps are at least \(\tau_t\) from [batch 795](isolated-projective-packing-795.md). Define
\[
 \epsilon=\pi/c-\tau_t,\qquad G=\pi-(c-1)\tau_t,\qquad
 M=\sqrt{t^2-d^2\cos^2(G/2)} .
\]
Here \(\epsilon\ge0\) and every gap is at most \(G\). The \(2c\) representative endpoints can be matched in antipodal pairs to a regular \(2c\)-gon of circumradius \(d/2\) with each displacement at most
\[
 E=\frac{\lfloor c^2/4\rfloor}{c} M+
             d\sin\!\left(\frac{(c-1)\epsilon}{4}\right).
\]

Indeed take the polygon center as the average of the representative midpoints. For successive directions at gap \(g\), orient the two chords to enclose \(g\in(0,\pi)\), reversing one at the wrap if needed. The squared mean of the two mixed distances is \(d^2\cos^2(g/2)+|w|^2\), where \(w\) is their midpoint difference. All four inter-component distances are at most \(t\), giving \(|w|\le M\). By walking along the shorter cycle path, the average distance from each midpoint to all others is at most \(M\lfloor c^2/4\rfloor/c\), and so is its distance from their average. For the angles, subtract the regular spacings in lifted cyclic order. Each consecutive difference of these deviations is at least \(-\epsilon\), including the wrap; between any two directions the cyclic path has at most \(c-1\) steps, so the deviations have range at most \((c-1)\epsilon\). Rotate the reference polygon by the midpoint of that range. Each representative direction then errs by at most \((c-1)\epsilon/2\), giving endpoint displacement at most \(d\sin((c-1)\epsilon/4)\) relative to its own midpoint. Adding the two bounds proves the estimate.

For \(j=0,1\), an active point with at most \(j\) representative endpoints at distance \(d\) has radial distance from the polygon center at most
\[
 R_j=\frac{\sqrt{4(t+E)^2-d^2\sin^2((j+1)\gamma)}
                       -d\cos((j+1)\gamma)}2 .
\]
A negative radius bound means no such point can occur. Indeed among the \(j+1\) nearest regular directions to the ray opposite the point, the farthest angular discrepancy is at most \((j+1)\gamma\). This follows by counting equally spaced directions in the centered angular interval of length \(2(j+1)\gamma\). At least one of those endpoint matches is at actual distance at most \(t\), hence its reference distance is at most \(t+E\). The reference squared distance is at least \(R^2+d^2/4+Rd\cos((j+1)\gamma)\) for a point of radius \(R\). Solving this quadratic proves the bound. For arbitrary active points the same argument with the closest opposite direction, \(\gamma\) and radius-\((d+E)\) disks gives
\[
 R_*=\frac{\sqrt{4(d+E)^2-d^2\sin^2\gamma}-d\cos\gamma}2 .
\]
Consequently \(R_0+R_*<1\) forces every active point to have a representative \(d\)-neighbor; \(2R_1<1\) forbids a unit edge with both ends having at most one such neighbor.

## Proof of the exact boundary exclusion

At \(t/d=C\) the equality theorem of batch 798 gives a regular \(2c\)-gon and all components single chords. Thus \(E=0\); the displayed formulas yield \(R_1=d/2\), and
\[
 R_0+R_*=\frac d2\left(\sqrt{5C^2-1}+\sqrt{3+C^2}-2C\right)<d .
\]
For the strict bound, concavity of the square root bounds the sum of radicals by \(2\sqrt{3C^2+1}<2(C+1)\) for \(0<C<1\). Thus every active point has at least one representative \(d\)-neighbor. If an active point has two, the two points must be the farthest regular endpoints from it (every isolated-to-active distance is at most \(d\)). A nonzero radial point then has exactly two farthest endpoints, occurring precisely when its opposite ray bisects two adjacent regular endpoints. The polygon center itself has no \(d\)-neighbors. The distance-\(d\) equation at a bisector forces radius \(R_*=d(\sqrt{3+C^2}-C)/2\). Thus every active point with two neighbors lies at one of exactly \(2c\) fixed radial positions with directions spaced by \(\pi/c\).

The old unit-to-chord charge \(\beta_0=\arccos((3d^2-1)/(2d))\) suffices to show \(2R_*>1\). Since \(\tau_t=\pi/c\) and the staircase span is strictly positive, the seam gives \(2\beta_0+(c-1)\pi/c<\pi\). Therefore \((3d^2-1)/(2d)>C\), or \(d>1/(\sqrt{3+C^2}-C)\). Opposite bisector positions then cannot both occur, because their mutual distance would exceed the diameter. There are at most \(c\) active points with two neighbors.

A unit edge cannot join two points each with one neighbor: their radii are at most \(d/2\), so their distance is at most \(d<1\). It cannot join two double-neighbor points either: among nonopposite bisector positions the largest distance is \(2R_*C=dC(\sqrt{3+C^2}-C)<d\). The last inequality follows by squaring \(C\sqrt{3+C^2}<1+C^2\), valid for \(C<1\). Hence every diameter edge joins one single-neighbor and one double-neighbor point. As the at most \(c\) double-neighbor points have diameter degree at most three, \(m\le3c\).

The exact exclusion makes the lower bound \(t/d\ge\cos(\pi/(2c))\) strict in the stated cases; no uniform numerical gap independent of \(d\) or whole-problem closure is claimed.
