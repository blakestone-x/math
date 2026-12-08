
# The symmetric AP-four angular template: exact cap nine

**Theorem.** Suppose the six anchors `{t,u,tu,t²u,t³u,t²u²}` realize eight distinct distances. Any planar set containing these anchors and determining at most eight distances has at most nine points off their circle. This excludes the template in a 17-point #132 candidate having exactly six points on that circle. The bound nine is not asserted sharp.

Use the [previous trace/Gram chart](six-circle-four-two-geometry.md). The t-row anchors are again (u,tu,t²u,t³u), the first three are the pins, and the fourth gives the same linear check `ℓ₃=ℓ₀+(a+1)(ℓ₂−ℓ₁)`. Let `a=tr(t)`, `b=tr(u)`, `c=tr(tu)`, and write b,c in the same rational trace-conic chart with common denominator (D_0=1+q²-aq). Here the eight old traces are

    tr(t), tr(t²), tr(t³), tr(t⁻¹u), tr(u), tr(tu), tr(t²u), tr(tu²).

The last trace is (bc-a), making the common old-color denominator (D=D_0²) rather than (D_0). The other formula changes are only the old labels to the two extra anchors (t,t²u²), whose triples to the three pins have respectively the old-label indices (3,4,5), (6,5,4), in the ordering above. All norm, nonunit, and radius residuals are as in the earlier Gram proof with this updated denominator.

Reflection `z ↦ t³u²·conj(z)` preserves the six anchors, reverses the four-point row, and interchanges the two extra anchors. A point seen from that row with ordered color indices (i,j,k,l) reflects to (l,k,j,i). Restrict the initial fourth-radius alternatives to those with `(i,j,k,l) ≤ (l,k,j,i)` lexicographically. Every outside point or its reflection has a retained representative. At an exact finite fiber the fourth color is unique (all old colors remain distinct), so an actual reflected profile is restored by its first three labels (l,k,j).

## Complete, filtered projection

As in the exact previous chart, factor the first norm equation, or a completely nonidentical radius-guard row if the norm equation vanishes identically. Each distinct irreducible factor f that survives degenerate-old and unit-norm tests is examined. If every remaining radius guard has an alternative identically satisfied modulo f, it is a continuous factor. The eight such factors are central only: each supports one pin with all three labels equal to the old squared radius 1. They are tested directly and the center is counted separately.

For every other retained f, project with the least-total-degree remaining nonidentical guard. If f depends on q, use the resultants in a of f with all irreducible factors of that guard's alternatives; these are nonzero and include every actual parameter. If f depends only on a, its own factor is the projection condition. Remove a-factors with no real root in (−2,2), and any a-factor forcing an old coincidence or degeneration for every q (detected by the gcd of the coefficients in q of the corresponding bad polynomial).

Group the resulting records by their irreducible a-factor. If there are at most four distinct representative pins for that a-factor, all actual q on it have at most eight noncentral candidates after reflection; the center gives at most nine. This decision requires no extra q computation and does not discard any pin or parameter. For every a-factor with more than four representative pins, specialize in its exact field, use g.c.d./l.c.m. tests for all remaining radius equations to isolate q-factors, remove old degeneracy, unit norm and center, then restore the reflected pins. The resulting per-(a,q)-factor grouping covers every actual compatible profile.

The exact run retained 589 projected a-factors. Exactly 47 had more than four representative pins and were lifted. They yield 21 noncentral finite fibers: 19 support one pin and two support two pins after reflection. Thus the high-support branch has capacity three including the center, while the low-support branch has capacity at most nine. The final global cap is nine. No claim of all low-support fibers having been lifted or the upper bound being attained is made.

Replay with standard SymPy:

    python verify_six_circle_rank_two_symmetric_row_geometry.py

The exact filtered run completed, and the hardened source asserts the projected/high-support counts, exact lifted support histogram, center-only continuous factors, and cap. The earlier frozen geometry sources are not needed as code dependencies.
