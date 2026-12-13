# Induced anchors and short-chord estimates

Throughout, $M$ is a maximum **induced** matching of the diameter graph $G$, with $\rho=|M|\ge4$. Its endpoints span exactly the selected diameters. An ordinary matching would not suffice: retaining two disjoint diameter edges in a short chain may retain an extra diameter linking them.

Use the notation and local references of [Forests](../high-deficit-arbitrary-diameter-forests-2081/theorem.md), with the new component hypotheses of [the theorem](theorem.md). The separation counts use only inducedness and the crossing property; the prescribed endpoints are handled in §3.

## 1. Separation on the original polygon

As in [1926, The two scales](../diameter-matching-circumradius-barrier-1926/theorem.md), applied to the induced endpoints, the positive successive normal turns over a half-period sum to $\pi$. Comparing one and two successive turns gives
\[
   D\cos(\pi/(2\rho))\le1,\qquad
   D\cos(\pi/\rho)\le d,\qquad
   D<1.084,\quad D^2<1+d^2,\quad D\le\sqrt2d .
\]
The first estimate only uses cross bounds $\le1$; the second uses cross bounds **below** one, since on this polygon the two-step normal comparisons give chords $\rho-2$ vertices apart, at least two steps from the mate in the strict diameter scan. This proves existence of the third rank in the original set even if no unit happens to have been retained on the chosen endpoints.

Let $A$ be all the diameter endpoints. For an arc of their cyclic polygon let its **load** be the number of vertices of $V(M)$ strictly between its ends. Every diameter, selected or not, has load at least $\rho-1$ on **each** arc. This holds by crossing all other selected diameters for a selected edge. A nonselected edge touches at most one vertex of $V(M)$ by inducedness, so at least $\rho-1$ selected edges still cross it.

Here is the separate rank deduction. If $X,Y\in A$ with $XY=1$ or $d$, scan at $X$ on the side from its last mate $W$ towards $Y$ (reverse order if necessary). By the [diameter scan](../exposed-targets-pinned-distance-degree-1899/theorem.md), after $W$ the unit can occur only at the next vertex, and $d$ at most two steps later **from $W$**. Indeed every target is acute to a mate and, once below $D$, lengths strictly decrease in this angular order. On the arc containing $W$ the load of $XY$ is already at least $\rho-1$. On the other arc at most one intermediate vertex after $W$ and the endpoint $Y$ itself have been lost from the corresponding load for $XW$. Interchange $X,Y$ if useful. Thus with $\epsilon=1$ if **both** ends are in $V(M)$ and zero otherwise, both loads are at least
\[
       \rho-1-\epsilon\quad(XY=1),\qquad
       \rho-2-\epsilon\quad(XY=d).                             \tag{A1}
\]
In particular full active sides are strictly below $d$, and full two-step chords at most $d$. These deductions use the matching only to measure arcs; all lengths scanned are original ones.

## 2. Runs and suppressed leaves

Use the oriented staircase of [1964 §1](../diameter-matching-support-budget-1964/theorem.md). Each run of identical single steps corresponds to the consecutive mates of a pivot (a vertex of degree at least two). An intermediate mate in this fan is a leaf. It has no other diameter edge, since between two identical steps its row or column has only the middle cell. Suppress precisely these intermediate leaves, retaining **both extreme mates of every pivot**. Write $\bar A$ for the remaining list. This is not deletion of every leaf. A pivot retains degree two in the reduced graph, an unsuppressed leaf degree one. The set of pivots is unchanged.

A gap of $\bar A$ can contain at most one matched intermediate leaf, since all its vertices in $A$ are leaves at a common pivot. If it contains one, neither bounding vertex is matched since both are mates of that pivot. Consequently:

1. Any two distinct mates at a common pivot have distance strictly less than $d$. The open subarc of their fan contains only intermediate leaves. Its load is zero, or is one and both endpoints are unmatched. In either case the diameter bound and (A1) exclude all three ranks. This proves the full fan-span bound, **not** just a bound on adjacent leaves.
2. Every side of $\bar A$ is strictly below $d$ by item 1 or the full side bound. A two-step arc of $\bar A$ has load at most two: either the central vertex is matched and both hidden runs contribute zero, or each contributes at most one. Load two requires unmatched endpoints. Thus every two-step chord is at most $d$ by (A1).
3. For a terminal configuration with facing edge $PU$ ($P$ a leaf), let $T,P,Q,R$ be consecutive in $\bar A$, where $Q$ is the other extreme mate of $U$. Assume $T,P$ are consecutive across an ordinary jump. Choose $M$ containing $PU$, possible by §3. The only matched vertex in the closed active chain $P,\ldots,Q$ is $P$, by inducedness. At most one more matched vertex intervenes before $R$, and in that case $R$ is unmatched. Hence $TR\le d$ by (A1). This comparison works whether $R$ is in the same component or is external.

The use of these estimates in [Forests scan](../high-deficit-arbitrary-diameter-forests-2081/scan.md) is local. At an extreme mate junction, the exceptional chord $UV$ joins two mates of one pivot. Any other mates used in its clipping comparison have the same property. The bound for two neighbors of a degree-two pivot mark uses a two-step chord. The transverse witness, exclusion (S2) and no-skips (S3) then hold unchanged: all require only those fan bounds, $D,1,d$, and the full-polygon scan. In particular the intermediate leaves are still reinserted by (S3), **not** asserted visible at scale one.

## 3. Prescribing facing edges

In a forest, a path of one edge in the reduced graph comes from a single edge. Otherwise orient the reduced path as $v_0,\ldots,v_t$ where $t$ counts the remaining edges. Its only extra vertices before suppression are leaves attached to the internal pivots. Its two facing edges are $v_0v_1$ and $v_{t-1}v_t$, including the case $t=2$ where they share the pivot.

A facing edge can be imposed on a maximum induced matching. For a single-edge component it is already present. At $v_0v_1$, a conflicting edge is incident to $v_1$ or $v_2$: it must touch $v_0,v_1$ or one of their neighbors, all of which except $v_2$ and $v_1$ are leaves attached to $v_1$. Here for $t=2$ the same conclusion holds with $v_2$ a leaf. Any two conflicting edges are mutually incompatible because $v_1v_2$ is a diameter. Thus if the facing edge is absent, delete at most one edge and insert it. Maximal cardinality is retained. Reflect at the other end. An arbitrary finite family of pairwise compatible facing edges can be imposed successively: a previously imposed edge cannot be removed by this rule. In particular opposite ends in the **same** component can both be imposed for $t\ge4$, but not in general for $t=2,3$.

If $\rho_j$ denotes the component's contribution to $\rho$, then
\[
 \rho_j=1\ \text{for }1\le t\le3,\qquad
  \rho_j\ge2\ \text{for }t\ge4,\qquad
  \rho_j\le\lfloor t/2\rfloor\ \text{for }t\ge2 .              \tag{A2}
\]
Indeed for $t\ge2$ each matched edge contains at least one of the $t-1$ pivots, and the chosen pivots must be pairwise nonadjacent. For $t\ge4$ use both facing edges. Components are independent for this count.

## 4. Which matching tests are used

* At an ordinary jump impose its two facing edges. For a test of two jumps at a single-edge center impose those edges and the two neighboring facing edges at once, with the central edge counted once. The component-specific compatibility checks are stated with each case below. The required facing incidences are consecutive on the retained polygon; no inserted matched vertex lies in an ordinary open gap.
* Use the subset $V(M)\cup F$ in such a comparison. Its diameter graph on the active subset is **exactly** the required matching. Keep actual units as in Forests ends §1: a named inactive position keeps its support in the test; a selected ordinary junction keeps both; consecutive full jumps keep their legs. Thus whenever the literal unit rank is needed it is present. The third rank on this subset is at most $d$, equal if a tested $d$-pair survives. The consecutive-full-jump exclusion in 1926 holds throughout the interval from that rank to one. Geometric bounds on radial steps and ordinary arcs that require no realized contact use the original upper bounds and strict convexity. A selected ordinary junction remains the junction between the two retained positive arcs by feasibility and adjacency. A matching restriction never supplies a global count.
* In particular the empty-jump exterior and separation comparisons of [1963](../matching-junction-locality-1963/theorem.md) and the retained comparisons of [M §1](../high-deficit-diameter-matching-with-cuts-2008/theorem.md) use just one ordinary jump. If an inactive site needs to be tested at a common support $W$ which is an endpoint of a facing edge, impose that edge; 1963 excludes distance at least $d$ between two such sites, since they still lie on that common support in the restricted intersection.
* No assertion is needed that an arbitrary internal vertex can be covered by a maximum induced matching. An intermediate leaf has no inactive support. A retained vertex $W$ not on a facing edge is a pivot with both sides clipped: the retained neighbors on its own row force the unit rays strictly between the two extreme mate rays as in Forests scan §1 and [Paths §1](../high-deficit-diameter-path-star-forests-2062/theorem.md). The distance of two positions with this support is strictly less than the chord between its extreme mates divided by $D$, hence less than $d$ by §2. This is the only common-support exclusion needed away from the ends.
