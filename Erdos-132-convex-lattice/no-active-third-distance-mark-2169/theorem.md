# A diameter endpoint cannot be an interior third-distance contact

Let a finite set of distinct planar sites have its largest three distinct lengths normalized to D>1>d. Assume

    1−d² ≤ D²−1,          D ≤ √2 d,

and suppose there are at least three nontrivial connected components of the diameter graph. Isolates are unrestricted; a forest hypothesis is unnecessary. A **pin** Y is a site with no D- or unit partner. An active site is a diameter endpoint.

**Theorem.** At a pin, every active d-neighbor is an angular extreme of the entire list of d-neighbors. In particular the pin has at most two active d-neighbors. This excludes active middle marks even when other d-neighbors are inactive; it does not exclude all inactive marks or imply a global pair bound by itself.

For the angle convention, all these rays have pairwise minor angles at most π/2 by the diameter bound D≤√2d. Lifting about any one ray first gives span at most π, then at most π/2 by the extreme pair. For a nonempty list take its endpoints in this short interval, counting a singleton only once.

## Proof

Suppose an active d-neighbor T lies strictly between two d-neighbors X,Z. Translate Y to zero; write U for any diameter mate of T, and k=|U|. Since the pin sees every site within d,

    0 < D−d ≤ k ≤ d.

First UX,UZ>d. Indeed let T=sX+tZ. The angle from X to Z is at most π/2, so 0<s,t<1 by the sine rule; s+t>1 by strict triangle inequality. If UX≤d then

    U·X ≥ k²/2 > 0,       U·X > U·T,         U·Z ≥ U·T,

using UT=D. Hence (1−t)U·T ≥ s U·X > (1−t)U·T. Reflect for Z.

Now the direction −U lies strictly between X,Z. In fact on the unit circle of directions the height in direction −U is maximal at T among the three rays, possibly with ties, by UT=D. A cosine on a short interval with no interior maximum cannot have an interior value at least both endpoint values: it is strictly monotone or falls and then rises. This proves the assertion, including the possibility of ties between T and one endpoint.

At any unit partner Z of U among these contacts, the angle β of its ray from −U satisfies

    cos β = (1−d²−k²)/(2dk) ≤ 1/2.

Indeed

    1−d² ≤ D(D−d) ≤ k(d+k),

where the first inequality follows from D²+d²≥2 and 2Dd≤D²+d²; the second uses k≥D−d. Thus both UX and UZ cannot be unit: the two angular deviations would sum to at least 2π/3. Both cannot equal D either, since the circles about U and Y of radii D and d have at most two common points. Relabel so UX=D and UZ=1.

The rays X,T have equal cosine relative to −U, so −U bisects their short arc: all three rays lie within π/2 of that interior direction. In particular X has **strictly positive** deviation from −U toward the side opposite Z. Thus the angle between X,Z exceeds π/3, whence XZ>d and XZ is either one or D. The same argument works at k=d and at both closed numerical thresholds.

In either case the three closed unit disks centered at U,X,Z have intersection of diameter at most one, as in [the sibling proof, §1](../sibling-minimum-overload-payment-2150/theorem.md). Here are details. For sides 1,1,D, place the common vertex of the unit edges at zero. The two unit centers span an angle at least π/3 and less than π. Every point W of the intersection obeys W·e≥|W|²/2 for both endpoint directions e, hence also for every intermediate direction by the positive-cone expression with coefficient sum at least one. Choose two directions π/3 apart. The intersection lies inside the three unit disks at the resulting equilateral triangle. In the case D,D,1 the equilateral apex on the unit base, on the same side as the given apex, lies between its midpoint and the given apex, so convexity in the centers gives that same inclusion. For an equilateral triangle of side one the three disks intersect in a set of diameter at most one: at each vertex the two active disk normals span a closed cone of supporting directions of angle π/3. These three cones and their negatives cover every direction; in such a direction the vertex gives one support and its own disk puts the opposite support at distance at most one.

Finally U,X,T belong to a single diameter component, while Z lies in at most one further nontrivial component. Choose a diameter in a component avoiding these sites. Both its ends are within one of U,X,Z by the rank gap, contradicting the cap. This covers Z inactive (including a cut participant) or active in any component. If both originally bracketing targets were inactive the preceding UX=D alternative was already impossible. This proves the theorem.

More locally, the three-component hypothesis was used only for the last cap contradiction. Without it, the proof through the cap gives the necessary triangle with sides D,1,1 or D,D,1, and **every** diameter must have at least one endpoint at diameter distance from one of U,X,Z (otherwise it lies in the cap). No claim about high deficit or fewer components is needed.
