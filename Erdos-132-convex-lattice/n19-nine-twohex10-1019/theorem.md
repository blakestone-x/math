# Ten sites of two staggered regular hexagons

**Theorem.** Let a planar set with at most nine distances contain ten of the twelve vertices of two regular hexagons inscribed in one circle. Assume, after choosing orientation and labeling, that their relative phase lies strictly between 0 and π/6. Every other site in the set is on the common circle or at its center. In particular a nineteen-point completion is not an Erdős–Pach counterexample.

The phase endpoints and the other possible Kneser circle families are not part of this statement.

## The nine retained old distances

Use the [rational model with parameter t and scale E](../n19-nine-twohex-1017/theorem.md) for the full pair of hexagons. Each of the two hexagons retains at least four vertices. For each fixed cyclic difference in Z/6Z the two corresponding translates of a four-element subset intersect. Thus each retained orbit supplies all its internal chord types. Similarly the retained index subsets of the two orbits have sizes summing to ten, greater than six, so every cross offset occurs. The nine distances of the full open-phase pair are therefore still present. Every additional point has only old distances to the ten retained sites.

If both omitted sites belong to the same orbit, the reflection interchanging the two hexagons puts them in the second orbit. Rotation by multiples of π/3 and interchanging the order of the two holes gives the three gaps 1, 2 and 3. If each orbit has one hole, rotate the first hole to vertex 0 and check every one of the six positions of the second hole. These nine cases need not be distinct up to every symmetry; they cover all omissions.

## Exact replay

For every omission choose the first three retained vertices of the first hexagon as anchors; all three are noncollinear. Enumerate the 9³ triples of assigned old squared lengths. Use linear differences of circle equations and the first squared-radius condition exactly as in the twelve-site proof. For each residual parameter root enforce all old-distance membership tests **only against retained sites**. The two omitted vertices are allowed as covering positions, since they lie on the circle, but neither omitted site is imposed as an anchor or a distance membership constraint.

For each of the nine omission patterns the checker covers 19 coordinate identities, 257 initial impossibilities and 447 other branches. Each of the six remaining rows gives one of the six reflected moving-hexagon coordinate functions, verified identically as a rational function of t. Those six sites lie on the common circle. No real parameter is discarded except via provably impossible palette/denominator conditions, known on-circle/center coincidences, or exact root counting over the interval (0,1/6) which contains the whole admissible t range.

Thus at most one site lies off the common circle, namely its center. Any 19-point completion has at least eighteen cocircular sites, and the [seventeen-circle theorem](../n19-nine-circle17-1016/theorem.md) then identifies it as a regular nineteen-gon or a regular eighteen-gon with its center. Both have multiple rare lengths.

Run `python3 verify.py` with SymPy and compare `replay.txt`. All 6,561 old-distance assignments are included. This is only the continuous two-hexagon sector with ten retained sites, not the full ten-circle classification.
