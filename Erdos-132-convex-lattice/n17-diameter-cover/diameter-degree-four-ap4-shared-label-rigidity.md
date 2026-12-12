# Shared-label rigidity for equally spaced diameter stars

Let a degree-four diameter star have equally spaced anchor rays, with consecutive angular gap \(g>0\). Consider a true crossing, with both endpoints in the strict angular-contraction regime, and list each endpoint's four arc incidences from near to far, including the diameter as a label if attained.

**Claim 1.** If three distinct arc labels are shared between the endpoints, their radial distances to the center are equal.

For any two distinct shared labels, the [inverse derivative comparison](https://github.com/blakestone-x/math/blob/538152d78fe6aded58496e4d6dcf2dec32ba2acb/Erdos-132-convex-lattice/n17-diameter-cover/diameter-degree-four-d6-one-near-reveal.md#1-shared-label-spans-impose-a-consistent-radius-ordering) shows that the angular span traversing that pair is strictly decreasing with radius. Here its value at either endpoint is the difference between the two slot indices, times \(g\), with slots ordered near to far. For three shared labels, the three slots in each list have consecutive gap pairs in
\[
 (1,1),\quad (1,2),\quad (2,1),\quad (1,1).
\]
Any two such types agree in a consecutive gap, except \((1,2)\) versus \((2,1)\), which agree in their total gap. Thus some pair of shared labels traverses exactly the same angle in both lists. This forces equal radii.

**Claim 2.** An asymmetric double contact shares at most one nonunit arc label. In an eight-distance set, it must use at least one old short chord as an arc incidence.

Both endpoints already share the unit label, at the far slot. Two common nonunit labels would, by Claim 1, force equal radii, in which case the reflected far-unit deviations agree and the endpoints are reflections of one another about the arc bisector. Thus the two three-element lists of nonunit labels have intersection at most one, and their union has size at least five. At most four of these are novel because the diameter and the three distinct short chords occur on the star. In particular, in the seventeen-point case the [reflected theorem](diameter-degree-four-ap4-symmetric-complete.md) now excludes **every double-contact crossing with all nonunit incidences novel**, without assuming reflection.

**Further necessary conditions.** If radii differ, the two four-label lists have union size at least six by Claim 1. With no extreme contacts, at least two distinct old short chords must therefore occur in that union. With exactly one extreme contact, at least one old short chord occurs. Whenever two distinct old short chords occur at a single endpoint, and their angleified labels are \(ag,bg\) with \(a<b\), strict angular contraction forces \(b-a\) strictly smaller than the difference of their slots. In particular no endpoint can exhibit three old short chords: their angleified range is \(2g\), and the two successive pairs would require at least two slots each in a four-slot list.

These are necessary conditions on asymmetric supports, not a classification of them. Equal-radius endpoints without paired far contacts are not asserted to be reflections about the original arc bisector.
