# Batch 3149: the sharp width threshold for negative-definite three-wall curvature

Scale a free-wall rectangle's short side to one and write its length as \(W\ge1\). Impose three positive label areas summing to \(W\), and consider the minimizing internal/interface length as a function of two area coordinates at fixed \(W\). In the notation of [3079], the formal short-axis three-wall branch has junction coordinates \(0<x<1\), \(1/2\le y<1\); write \(t=2y-1\), \(A\ge B\) for the two paired areas, \(T=A+B\), \(d=A-B\), \(\mu=\pi/3-\sqrt3/2\), and \(g=\sqrt3/2+\mu/2=\pi/6+\sqrt3/4\). Consider that branch in its established minimizing role pairing the two smallest areas, so the third area is at least \(A\).

**Theorem.** There exists an open patch of the fixed-\(W\) area simplex on which the short-axis three-wall branch is the strict winning entry and the actual minimum has negative-definite Hessian if and only if
\[
                       W>W_*=\frac32g=\frac{\pi}{4}+\frac{3\sqrt3}{8}.
\]
More precisely, if the formal candidate fits the area ordering and lies on the closed curvature side \(x\ge x_c(t)\) where
\[
                    x_c(t)=\frac{\sqrt{4/3-t^2}+1/\sqrt3}{2},
\]
then
\[
          W-W_*\ \ge\ \frac32(x-x_c(t))+\frac1{200}\,t .
\]
In particular, at \(W=W_*\) the only point on this closed side with the prescribed ordering is the equal-thirds point. Its formal three-wall Hessian has rank one by [3123]. We make no claim about differentiability of the actual minimum at equal-label degeneracies or phase ties. The result is only for the three-wall phase, not the Hessian of the other competitors or the whole profile.

**Proof.** The curvature theorem [3123, Theorem B][3123] gives negative definiteness on the strict three-wall phase precisely on its asymmetric side \(t>0,\ x>x_c(t)\), within the chart and away from a largest-label tie; its existence proof supplies the asserted open patch when \(W>3g/2\). Indeed one can start at an equal pair \(B=A=S/2\) with \(g<S<\min(2-g,2W/3)\) and perturb off the equal pair. [3084] gives strict winning before and after sufficiently small perturbation, the ordering of the two smaller labels relative to the third remains strict, and \(x=S-\mu/2>x_c(0)=\sqrt3/2\) initially.

For the converse and the quantitative statement, \(0\le t<1\) implies \(x_c(t)\ge1/\sqrt3\). Rationalizing the difference gives
\[
 x_c(t)=\frac{\sqrt3}{2}
          -\frac{t^2}{2(\sqrt{4/3-t^2}+2/\sqrt3)}
     \ \ge\ \frac{\sqrt3}{2}-\frac{t^2}{2\sqrt3}.
\]
By the tangent estimate following (11) in [3079, §6][3079], \(T-x\ge(1+t^2)\mu/2+t\delta/3\ge(1+t^2)\mu/2\), with \(\delta\ge0\) on this chart. Because \(1/(2\sqrt3)<29/100\) and \(\mu/2>9/100\), substitution yields
\[
                  T\ge g+(x-x_c(t))-\frac15t^2 .
\]
The ordered-area inequality in [3079, §4][3079] gives \(d\ge (x+18/100-(44/100)x^2)t\). The coefficient is increasing for \(x<1\), and its value at \(1/\sqrt3\) is \(1/\sqrt3+1/30>61/100\). The exact last comparison follows from \(29929/90000<1/3\). Thus \(d\ge (61/100)t\). With the third area at least \(A=(T+d)/2\), these bounds give
\[
 W\ge\frac32T+\frac12d
 \ge W_*+\frac32(x-x_c(t))+\frac{61}{200}t-\frac3{10}t^2
 \ge W_*+\frac32(x-x_c(t))+\frac1{200}t,
\]
where the last line uses \(0\le t\le1\). At \(W=W_*\) on \(x\ge x_c(t)\), this forces \(t=0\) and \(x=x_c(0)\). The symmetric chart has \(T=x+\mu/2=g\), \(A=B=g/2\), and the third area is \(W_*-T=g/2\). This is the stated threshold locus. \(\square\)

All decimal bounds used are inherited from exact [3079]; the new rational comparisons are analytic, with no computational premise. The bound controls area/junction coordinates, not stability of physical shapes. No priority or external peer-review claim.

[3079]: https://github.com/blakestone-x/math/blob/d8ea520ce19bb4e64b811c26f945bd78655b7c9d/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[3084]: https://github.com/blakestone-x/math/blob/6d7ddc98332c5f32b97ea34ddc58d1034e511f3f/equal-area-square-partitions/three-label-rectangle-ray-phase-diagram-3084/theorem.md
[3123]: https://github.com/blakestone-x/math/blob/334d5d2e1cfd19cb34b56112a709ab4b1e3c0b85/equal-area-square-partitions/three-area-sharp-balance-curvature-3123/theorem.md
