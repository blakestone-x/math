# The three-edge diameter path at hull thirteen

**Theorem.** A set of nineteen distinct planar points with thirteen strict extreme vertices and exactly nine positive distances cannot have at least twenty pairs at its second-largest distance and have its diameter graph consist of a four-vertex path and isolated vertices. The exact cyclic census has 33 necessary path types. This is not a solution of the full nineteen-point Erdős–Pach case.

## Bounding off-hull contacts by pairs of centers

Write \(V\) for the hull vertices and \(D>d\) for the two largest lengths. All diameter endpoints are extreme. Every nonextreme is strictly within the radius-\(d\) disk about any diameter-inactive site: that closed disk contains every hull vertex, and a nonextreme is a nontrivial convex combination. So no \(d\)-pair joins two nonextremes.

For an active center \(a\), delete its diameter neighbors from the cyclic list of hull vertices. The remaining vertices are in its closed \(d\)-disk. Any nonextreme at distance \(d\) from \(a\) must be outside their convex hull. Consecutive runs of deleted vertices cut off caps; each cap is contained in the convex polygon on its run and the preceding and following retained vertices. It lies strictly on the run side of the chord between those two retained vertices. This cap decomposition follows by writing the retained convex polygon as the intersection of its edge half-planes: only its edges across removed runs are new inequalities within the original hull polygon.

Each cap has a necessary orientation signature relative to every chord of the original hull. Its possible nonzero signs come from the signs of cap vertices. Sign zero can occur at a nonextreme site only when the cap has vertices on both sides or at least two cap vertices are on the line. On the cap's base chord only the strict run sign is permitted. A sole zero-sign vertex of a cap with all other vertices strictly to one side cannot count as a nonextreme point. These statements follow by convex combinations and also allow nonextreme sites on outer hull sides.

For two active centers \(a,b\), compare each cap of \(a\) to each cap of \(b\). If any chord has disjoint allowed sign sets, the cap pair cannot overlap. Otherwise retain the intersection of their signs relative to line \(ab\) and union these sets over all such cap pairs. This is a relaxation: passing the signs does not assert that the regions overlap. Equal-radius circles centered at \(a,b\) meet at most once on each open side of line \(ab\); if they meet on the line, the two circles are tangent and have only that one common point. Thus the maximum of the number of possible nonzero signs and the indicator of any possible sign bounds the number of nonextreme sites contacting both \(a,b\).

For a nonextreme with \(r\) active \(d\)-neighbors, \(r\le 1+\binom{r}{2}\), including \(r=0\). Sum over the six nonextremes. The total off-hull \(d\)-multiplicity is at most six plus the sum of the preceding capacities over unordered pairs of active centers. These capacities are computed using only cyclic order by two independent scripts (Python sign sets and JavaScript bit signatures). The resulting bounds are eight in 29 path types and nine in the four types indexed 62, 68, 78, and 84. Consequently the full hull \(d\)-mask has at least twelve or eleven marks, respectively.

## Exact verification

Use the same exact full-mask, grouped, cycle-cover and terminal rank verification as [batch 1077](../../notes/Fathom-proof-batch-2026-12-11-1077utc.md), with neither numerical coordinate tolerances nor a cutoff counted as proof. Both traversal orders are replayable and the certificate checker compares a literal cycle DFS with cyclic-star enumeration. The group phase has no node budget. Every other terminal is processed using the exact fixed-point circumcenter rule, restarting all ten chambers at 100,000 visits per chamber if any reaches 2,000. A retry must close all ten chambers. The scripts validate the exact source transformation from the previously audited rule.

Run `python3 verify.py` or `python3 verify.py --reverse` with Python and Node. `--analytic-only` prints the exact counts and a canonical witness digest without terminal rank search.

The forward replay covers 49,761 masks and 157,028 grouped visits, with 15,775 residual rows deduplicated to 5,247 terminal masks. Of these, 285 have exact cycle-cover witnesses and 4,962 are ranked. The first rank pass takes 1,321,230 visits; 27 masks are retried at 133,456 visits, leaving zero final cutoffs.
