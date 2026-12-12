# Ten hull vertices, nine distances: diameter steps one through three

**Theorem.** In an eighteen-point Erdős–Pach counterexample with exactly nine distances and ten strict hull vertices, the unique diameter cannot have a cyclic hull step of one, two, or three. Steps four and five are not part of this packet.

The exact palette count and [exposed-neighbor lemma](../n18-nine-strict-lens-1001/theorem.md) imply exactly nineteen second-distance pairs, with at most one second-distance neighbor at each nonextreme. Thus the ten strict hull sites must support at least eleven second-distance pairs. This packet does not require the later degree-six bound.

A diameter edge on the hull boundary is impossible: at least one second-distance pair avoids both endpoints and every such pair crosses the unique diameter, by the lens/crossing theorem. This also gives a zero mask census for step one. Use the [standard cap-descent and crossing conditions from the eleven-hull proof](../n18-h11-nine-complete-1002/theorem.md) for steps two and three. The bitset and independently built set-based generators enumerate all full masks with at least eleven marked second-distance hull pairs, not just maximal masks. Their sets agree: 0, 28, 98 for steps one, two, three.

## Exhaustive rank stage

All ten top-four palette chambers are searched by the interval and congruent-triangle rules of the eleven-hull proof. There is no circle pruning in effect: the inherited block threshold is eleven while this hull has only ten sites. Every singleton residual state is branched over all remaining rank values. Two separately implemented interval/SSS engines give identical complete terminal records. Step three has 586 grouped visits and 118 terminal cases, with 10,442 nodes, zero cutoffs and zero complete words. Step two has 62 grouped visits and eight terminal cases, with 140 nodes, zero cutoffs, and 42 complete word occurrences representing fourteen distinct words.

## Terminal step-two geometry

Label the strict hull cyclically 0,...,9, with D=|0−2| and d its second-largest distance. In each of the fourteen distinct words, site 1 is at distance d from all nine other hull sites. Normalize d=1 and place site 1 at the origin. Since site 1 is a strict hull vertex, the nine unit-circle anchors lie in an open semicircle. Their polar order is 2,3,...,9,0, so every positive angular difference is uniquely determined by its chord's rank, with no wrapped-arc ambiguity. The diameter endpoints are the arc endpoints. The word contains exactly eleven second-distance hull pairs, hence each of the eight nonextremes must have exactly one d-spoke to one of these diameter endpoints.

Write the eight positive consecutive angular gaps in units of sixty degrees. Equal chord ranks become equal sums of consecutive gaps, and each rank-8 chord (distance d) has angle one in these units. `arc-step2.py` performs exact rational row reduction and verifies, across all fourteen words, exactly eight angular patterns. The uniform pattern uses grid order 42 and indices 0 through 8. The other seven use grid order 48: six have one interior doubled gap, and the last doubles both end gaps. The latter seven have nine known lengths including the radius, while the uniform pattern has eight known lengths and can allow one new distance.

For a possible nonextreme site P in a full-palette pattern, fix three anchors and assign each of its squared distances to them among the known lengths. When one additional length is allowed, use five fixed anchors: either three distances are old or three are equal to the sole new length. Three equal-new distances to circular anchors force the original circumcenter, an existing hull site, so cannot give P. In the old-triple case subtract the squared-distance equations and solve the two linear equations in circular coordinates modulo prime 1009. All anchor determinants are invertible; the complete polygon chord reductions and zero are distinct; the unit squared radius one is old. Impose that the reduction has a d-spoke to at least one diameter endpoint and that the reduced distances to all hull sites use at most the allowed number of new lengths. Reducing an actual solution cannot violate these necessary conditions. If a reduced candidate is an existing site, its old assigned triple determines that site uniquely by injectivity of its three known squared distances, so discarding that residue loses no distinct site.

The exact modular checker finds no new residue satisfying these conditions in any of the eight patterns. Thus none can supply even one nonextreme site with a required d-spoke. This completes step two and the three claimed cases.

## Replay

Run `python3 verify.py` with Python 3 and Node.js. Optional `--native` compiles the native hot loops. Only files generated from the exact search and the saved short replay logs are needed.
