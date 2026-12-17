# Independent check: at most one residual cap

**2026-12-17.** Manuscript SHA-256
`5415685337de4d4f28bd1d4503afb30f960f7defc13056cdf93b20f2d39ba00a`.

**Verdict:** PASS as an internal analytic check. The conclusion is the
exclusion of two residual caps, not exclusion of the last possible
cap or a shape theorem for the spanning component.

1. I compared the hypotheses and normalizations directly with the
   pinned [3413], [2673] and [3392] in the manuscript. In [3413] the
   excess is exactly the isolated length less the relevant baseline
   plus the independent square-root prices. Its equality case removes
   ordinary–ordinary seams from that block. Trimming and reassembly
   leave more than .26 ordinary area beyond the shortened drawing,
   greater than .25 cap offset; the two cap slots can share opposite
   walls at a separate cut. Positive cap areas and strict depth slack
   allow either sign of a small volume change.
2. For an outward triple fan at angles \(0,120,240\) degrees, take
   potential \(b\) in the sector from 0 to 120 and zero elsewhere.
   Its three clockwise projection speeds are \(b,-b,0\); the common
   velocity is \((-b/\sqrt3,-b)\). Hence its tangential components
   on the affected rays are both \(-b/\sqrt3\). Tangential
   interpolation preserves the requested normal speeds and common
   endpoints. An interior normal bump incident to \(N\) has nonzero
   area derivative, so the exact correction has zero first derivative
   when the uncorrected transfer already fixes \(N\) to first order.
   Ordinary widths and residual cap prices restore the other areas.
3. Differentiating \(-T\cdot V\) at an outgoing endpoint gives
   \(-(u'-\kappa g)u-T\cdot\dot V\); the acceleration terms cancel
   by the common velocity path and balanced tangents. Wall tips slide
   on straight lines perpendicular to the edge, so \(g=0\) and their
   acceleration has zero tangential component along the edge. This
   recovers the triple contribution (3) with its negative sign.
   Constant shift of all three potentials and polarization give (4).
   The edge integral is \(-\kappa^2u^2\) and the residual prices
   have second derivatives \(-K/[4(v-a_i)^{3/2}]\). This reconstructs
   (5) without ignoring second derivatives of areas.
4. For comparable pressures the opposite-sign potentials satisfying
   the one linear constraint give nonpositive vertex terms. Strict
   negativity comes from the cap Hessian since the graph energy is
   positive. For separated pressures the same one-constraint argument
   on two distinct \(A\) chambers would give a strictly negative
   curvature integral with no compensating vertex term, leaving one
   \(A\) chamber.
5. That chamber has curvature \(>p_A/2\) on every interior edge and
   positive exterior turns, so no hole. The upper allowances for
   \((p_A/2)P_A\) are \(2\pi,\pi,\pi/2\) (strict) for zero, one or
   multiple wall contacts respectively, counting occupied corners
   separately from tips. Reflection or the end-charged strip
   inequality applies in the last two cases; \(2a<2/\pi\) suffices.
   The resulting lower bounds on \(s\) are
   \(K/\sqrt{K^2+16\pi}>.2158\) and
   \(K/\sqrt{K^2+8\pi}>.2984\).
6. Extending the collars adds no internal length; the two charged
   end traces add exactly two to the perimeter sum. Each ordinary
   color pays at least two. After replacing \(\rho\) by .799 the
   right side of (6) increases throughout the prescribed rectangle:
   the partial derivatives are bounded below by
   \(1-.799\sqrt{2/7}\) and \(1-.799\) respectively. At
   \((.21,.42)\) with \(h=\sqrt2\) it exceeds 3.2588; at
   \((.29,.58)\) with \(h=1\) it exceeds 3.0845. Both exceed 3,
   proving the required contradiction.

No formal verification or external peer review is implied.
