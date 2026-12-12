# The last two-diameter star on twelve hull vertices

**Theorem.** No nineteen-point planar set with exactly nine distinct positive distances, twelve strict hull vertices, and at least twenty pairs at its second-largest distance has precisely two diameter pairs with cyclic hull labels `{0,5}` and `{0,6}`. As a consequence of the independent scope index below, the two diameter pairs cannot share an endpoint in any such set.

The two diameter values need no metric normalization. Write the largest distance as D and the second largest as d. Both endpoints of a diameter are strict extreme vertices. In a hypothetical nineteen-point counterexample to the two-rare-distances assertion, the second-largest distance must occur at least twenty times because the diameter is already rare. Here the exactly-nine and hull-size hypotheses remain explicit.

## Hull mask threshold

Let A be the common diameter endpoint, with other endpoints B and C. A hull vertex outside {A,B,C} has all hull sites in its closed radius-d disk. Strict convexity of that disk puts every nonextreme point at distance less than d. There are also no d-pairs between nonextreme points: for any nonextreme center, its distances to the hull vertices are strictly less than D by strict convexity of the radius-D disks centered at those vertices, and therefore at most d; apply strict convexity once more to the remaining nonextreme point.

A nonextreme d-neighbor of B or C lies in the ear at A. Indeed all hull sites besides A lie in the radius-d disk about B or C, respectively, and the hull with A omitted lies in that disk; a nonextreme boundary point of the disk cannot be a convex combination of two distinct sites in the disk. The triangular ear at A lies inside the radius-d disk about A because both cyclic neighbors of A are not its diameter partners. Thus a nonextreme point cannot be a d-neighbor of A and either B or C. Also, the ear lies strictly on one side of the line BC, since neither B nor C adjoins A, and the line BC separates the two open boundary arcs. The two radius-d circles about B and C have at most one intersection on that side. There are seven nonextreme points, so they contribute at most eight d-pairs in total, and at least twelve d-pairs lie on the hull.

## Cover all 394 masks

The unchanged audited mask generator and grouped engine from the previous hull-12 packets enumerate 394 possible full hull markings of d at threshold twelve, and after 2,702 grouped visits retain 849 mask/chamber rows. Deduplicating exact masks leaves 199 terminal inputs. No partial mask or search cutoff proves impossibility.

* **Terminal 120, analytic.** Delete hull sites 5 and 6 from the *whole* nineteen-point set. Both diameter pairs disappear, but the d-cycle `0,4,10,3,9,2,8,1,7,0` survives. Thus the remaining seventeen sites, including the original nonextreme sites, have at most eight positive distances and a diameter nine-cycle at distance d. The [sharp population-free twelve-site bound](https://github.com/blakestone-x/math/blob/3964d5b2dd0adeb7a8bb91e1107ccb3f34959417/Erdos-132-convex-lattice/diameter-c9-global-sharp-1064/theorem.md) is incompatible with seventeen sites. Deleting the common endpoint 0 would instead destroy this cycle.
* **Terminal 138, exact search.** The solver adds just one reject-only test to the audited circle rule. For a confirmed circle block S, if a hull site A outside S has three fixed equal positive ranks r to distinct points of S, those three points are noncollinear and A is their unique circumcenter. Every A-to-S distance must have rank r; if any current interval lacks r, reject. No interval is changed, and no approximation is used. Both search orders close all ten chambers at the fixed 20,000-node cap per chamber.
* **The other 197 terminals** close all 1,970 chambers in each order under the unchanged audited circle engine. The same cap is used. In particular no chamber of any of these inputs is counted as closed based on a cutoff.

Run `python3 verify.py` with Python 3 and Node. It regenerates the scope, full mask census and grouped results, reconstructs every terminal, checks the exact analytic witness and the single-source-diff premise, and reruns the two terminal engines in both traversal orders. Reversing the same engine is a traversal check, not an independent implementation. The packet is a classical and exact computational proof, not a Lean formalization.

## Reusable population cut

In any planar set with at most nine distinct distances and at least four nonextreme sites, a nine-cycle of second-largest-distance edges must contain both endpoints of at least one diameter pair in its vertex set. Otherwise take the nine cycle sites together with all original nonextreme sites. No diameter pair survives, because both endpoints of any diameter pair are extreme and the cycle set contains none. The retained set has at least thirteen sites, at most eight distances and a diameter nine-cycle, contradicting the sharp twelve-site bound. For nineteen points this covers every hull size at most fifteen, regardless of the number or arrangement of diameter pairs.

## Scope index: all twelve sharing-endpoint types

With exactly two diameter pairs, no diameter edge can have shorter cyclic span one or two on this hull (the necessary arc bounds are the same as in the earlier span-three packet). A direct enumeration runs over both partner sites at span at least three from the common endpoint, quotients by dihedral relabeling, and gets twelve orbits. They partition as follows.

| Scope | Orbits | Proof |
|---|---:|---|
| Minimum shorter cyclic span three | 6 | [Batch 1061, span three](https://github.com/blakestone-x/math/blob/240c70d35291e77760d39ee8f07427c5946d7390/Erdos-132-convex-lattice/n19-nine-h12-m2-star-step3-1061/theorem.md) |
| Minimum shorter cyclic span four | 4 | [Batch 1061, span four](https://github.com/blakestone-x/math/blob/240c70d35291e77760d39ee8f07427c5946d7390/Erdos-132-convex-lattice/n19-nine-h12-m2-star-step4-1061/theorem.md) |
| (0,5),(0,7) | 1 | [Batch 1062](https://github.com/blakestone-x/math/blob/8995a7355f650873dd3187eca9b123d3ad9326c7/Erdos-132-convex-lattice/n19-nine-h12-m2-star-u26-1062/theorem.md) |
| (0,5),(0,6) | 1 | This packet |

The theorem concludes that in the stated twelve-hull sector, precisely two diameter pairs must be disjoint if a counterexample exists. Batch 1063 also excludes three disjoint matching types. Batch 1065 excludes individual masks in five others, not whole types. The full nineteen-point assertion and other hull sizes are outside this result.
