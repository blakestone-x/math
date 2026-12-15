# Two selections on a connected seven-path at order 25 (3186)

Let $S$ be 25 distinct planar points with greatest two distances $D>1$ and one. A distance is rare if it occurs on at most 25 unordered pairs. Suppose the diameter graph apart from isolates is one tree with retained path $P_0,\ldots,P_6$, after suppressing only true leaves strictly intermediate between the two extreme mates of their pivot. A selection is an original isolate unit from the two retained extreme mates of a pivot.

**Theorem.** If there are exactly two selections then two distinct original distances are rare. With [3132][3132] and its cited zero-selection result, this covers at most two selections. The retained-seven case with three or more selections and the unrestricted 25-point case are not asserted.

## 1. Original rosters

Assume failure. At most twelve distances occur because 300 total pairs must pay a quota of 26 per nondiameter rank and at least six diameter pairs. The ratios of successive actual distances are at most two by [1319][1319]. By the order-free reductions of [3133, §1][3133], both selections have displacement $m>D-1$ from their pivot, equal to the original minimum. Those reductions use the original unit ledger, the small-gap thresholds and two short-pair counts before their separate eleven-rank chart. They give the following exhaustive cases, with $u$ the original omitted-leaf count and $i$ the pin count:

* With a cut (an original unit pair of isolates), $u=0,i=1$ and all four switches unit.
* Without a cut, if $u=0,i=2$, all four switches, both closing legs, and both ordinary doubles are actual. The local saturated geometry of [3132, §§3,5][3132] measures at least fifteen distinct distances using just one of the two selections and the two actual ordinary doubles. Its single-selection unit ledger is not used.
* Without a cut, the remaining cases have $i=1$. If $u=0$, either all four switches are unit or exactly three are unit and both closing legs and both ordinary doubles occur. If $u=1$, all four **original** switches, both closing legs and both ordinary doubles occur.

The pin-free exclusion used here is [2942][2942] as applied in [3133, §1][3133]: at most two omitted leaves and at least one noncentral selection of displacement $m$ suffice. No support or distance from a deleted leaf is inferred.

## 2. Four switches on the original bare path

We are in the alternating bare chart of [3133, §§2–3][3133], with $u=0,i=1$, in either the cut or uncut setting. There are at least six mixed minimum pairs (active to isolate): no active minima, at most $n-8$ supported minima and at most three from the pin. These mixed pairs form a matching, including the pin, by the cited [2809][2809] as used there. The larger alternating turn $t$ is at the two selected pivots; the other alternating turn is $s<t$. A pivot with turn $t$ has a mixed minimum partner only at its selector: both mate-cone boundaries then force the bisector and both unit supports.

If the selected parity is even, at least two of the three odd smaller-turn pivots have a mixed minimum, so at least one is supported (there is at most one pin). If the selected parity is odd, the third odd pivot, of turn $t$, has no mixed minimum because it is unselected. Thus all other six actives have mixed minima, including both smaller-turn even pivots; at least one of these two contacts is supported. These partners are original isolates; whichever one is supported is distinct from both selectors by the matching.

By [2797, part 1][2797] any unit witness of that partner is a diameter mate of its smaller-turn pivot. The bare path gives just the two adjacent mates. In diameter units put $\delta=m/D$. If the left mate is a witness, the ray from the pivot to its partner makes exactly $t/2$ with the left mate ray, by the unit equality and the cosine law. Its ray is on the side toward the other mate: the other sign would be at angle $t/2+s>t/2$ to the other mate and violate the mate cone. The right-witness case is the reverse. Thus the additional **whole site** is determined by the choice of smaller-turn pivot and one of its two witnesses, not only its distance to the other mate.

We retain the original 3133 intervals and raise the rank obstruction to 13. In its alternating unit-vector coordinate convention set $V_0=1,\ V_j=e^{i t_j}V_{j-1}$, and $P_{j+1}=P_j+(-1)^jV_j$, all in diameter units. The additional site at pivot $j$ is therefore one of
$$
      P_j+(-1)^j\delta e^{it/2}V_{j-1},
      \qquad P_j+(-1)^j\delta e^{-it/2}V_j .
$$
The two actual selector locations are computed at their larger turn from the near bisector formula of [3146, §2][3146]. For each possible smaller-turn contact branch, the new verifier adds its nine distances to the retained actives and the two actual selectors, intersected with the necessary squared range $[m^2/D^2,1/D^2]$. It rejects a geometric box only when all branches fail. The existing extra value $G$ in the even case is retained. Odd selection choices $1,3$ and $3,5$ are reflections, and $1,5$ is tested separately. The bounded replays for the even, odd lag-two and odd lag-four rows close at 5,309, 2,695 and 2,829 nodes with no open node.

## 3. Ordinary closures with one missing switch or one split fan

The remaining bare-three-switch and one-omission rows have both ordinary doubles and both legs, so they are within the local turn charts of [3137, §2][3137]. We use those charts but the weaker rank target of thirteen distinct realized distances and the **additional legitimate condition** that both actual selections realize the original minimum. Also the general selected-fan result of [3185, §1][3185] supplies $m>2/67$ for the only palette not already excluded. Specifically the eleven-distance entire two-selector case is [3137, corollary][3137]; here assume exactly twelve. From $D-1>\sqrt3\,m/2>\sqrt3/67>1/40$ we get $D^2>(41/40)^2>21/20$, hence $K:=1-D^{-2}>1/21$. This allows the outward lower grid endpoint $\lfloor 2^{32}/21\rfloor$ in these charts. The original cap on full and partial tangents and upper $K$ endpoint of [3137][3137] remain valid.

For each candidate pair of equal selected turns, compute the two selector coordinates of [3137][3137] and include their squared displacement $d=m^2/D^2$ itself. Clip each measured nondiameter value to $[d,U]$, where $U=1/D^2$, using outward enclosures $[d_{\min},U_{\max}]$. Try both signs of each ordinary intersection, including its distances to both actual selectors and every actual active site. Finally test the two ordinary intersections jointly, including their mutual distance and the same range and rank inequalities. If an interval denominator includes zero, leave the box alive, not rejected. If both ordinary signs and both actual selector supports can still be realized under the measured constraints, that box is retained and bisected.

The bare two reversal classes and the three split-fan classes of [3137][3137] exhaust the chart. The two conditions on suppressed leaves in [3137][3137] apply in these rows (exactly one omitted leaf at any of the five pivots). The clipping here needs the original minimum hypothesis and is not an extension of the local 3137 theorem without it.

## 4. Verification

The replays use integer outward interval arithmetic, integer floor square root with an added upper unit, and closed children under each split. A lower weighted rank of thirteen gives a rejection, by the global ratio bound applied through every strictly separated interval pair. Existing named strict inequalities in the 3133 directed rank recursion are unchanged. Neither half-angle computations nor sign filters use floating-point comparisons, and reaching a depth, precision or work bound raises an unresolved error.

The bare four-switch rows close at 5,309, 2,695 and 2,829 nodes (10,833 total). The ordinary rows close at 8,925, 8,663, 37,691, 32,469 and 5,431 nodes (93,179 total); by design they check the two bare and three split reversal classes. All 104,012 nodes close. The two exact replays reproduce these counts with zero open. In every retained original roster the rank obstructions contradict at most twelve distances. This proves the theorem. $\square$

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[3132]: https://github.com/blakestone-x/math/blob/c20cfbcc064bccdd1435dbf530fb44ca61c6793b/Erdos-132-convex-lattice/connected-seven-single-selected-pivot-3132/theorem.md
[3133]: https://github.com/blakestone-x/math/blob/04572e16fa87ed6539b3a3a9957cd8ea9fbd4857/Erdos-132-convex-lattice/connected-seven-two-selectors-cut-switches-3133/theorem.md
[3133-code]: https://github.com/blakestone-x/math/blob/04572e16fa87ed6539b3a3a9957cd8ea9fbd4857/Erdos-132-convex-lattice/connected-seven-two-selectors-cut-switches-3133/verify.py
[3137]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/theorem.md
[3137-code]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/verify.py
[3146]: https://github.com/blakestone-x/math/blob/0ce41e68e459c12f22cdd242f9be206381d3b172/Erdos-132-convex-lattice/seven-five-actual-below-gap-3146/theorem.md
[3185]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
