# Four step-four h12 two-diameter star types

**Theorem.** A nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and exactly two diameter pairs cannot have the two pairs sharing an endpoint with the minimum shorter cyclic span equal to four. This is a four-type subset of the complement of the separately frozen span-three-star packet, not an exclusion of disjoint diameter pairs.

Representatives are{04,05},{04,06},{04,07},{04,08}, with orbit indices13,14,15,16 in the fresh generic36-type census.

## Fresh off-hull bound: at most eight second-distance pairs

Write the diameter pairs asAB,AC, with common centerA. There are seven nonextreme sites. Since the other nine hull sites are diameter-inactive, strict convexity of each radius-d disk centered at an inactive site implies that no nonextreme point is at distance d from an inactive site. Thus each nonextreme's d-neighbors belong to{A,B,C}, and no d-pair joins two nonextremes.

If Q is a nonextreme d-neighbor ofB, then every hull site exceptA is within distance d ofB. Strict convexity of that disk excludes Q from conv(hull\{A}); hence Q lies in the open ear atA, inside the triangle formed byA and its two hull neighbors and outside the polygon withA deleted. The same holds for a d-neighbor ofC.

Every diameter chord here has shorter span at least three. In particular B,C are not adjacent toA. All three vertices of A's ear triangle lie within A's radius-d disk (A itself is at distance0, and its hull neighbors are not diameter partners). Any nonextreme point in that triangle has distance strictly less than d fromA. Thus Q cannot simultaneously be a d-neighbor ofA and eitherB orC. Triple d-neighborhoods are also impossible. The only possible double neighborhood is{B,C}.

The three vertices of A's ear triangle avoidB,C. A line through two verticesB,C of a strict convex polygon separates the two open boundary arcs. A and both its immediate neighbors lie on the same such arc because neither B norC is adjacent toA. Therefore the entire ear triangle lies strictly on one side of lineBC. The two equal-radius circles of radiusd aboutB,C have at most one intersection in that open half-plane. Hence at most one nonextreme point can be a d-neighbor of bothB andC.

Each of the seven nonextremes contributes at most one d-pair, with at most one extra pair in total. Off-hull d-pairs are therefore at most8, so at least12 of the at-least20 d-pairs must lie on the hull. No generic local degree2 theorem or h14/h15 population is assumed.

## Exact full coverage

Independent direct shared-center enumeration gives12 star types in the generic36-type census. Six have a span-three edge, four have minimum span four, and two have minimum span five. This packet covers exactly the four middle types and does not rely on completion of the other two long-span types.

Full mask counts at threshold12 are262,161,87,40, totaling550. Group visits910,778,392,114 total2194 and leave128,118,57,4 residual rows, totaling307. Exact deduplication gives49,41,22,2 terminal masks, totaling114.

At fixed20000 nodes per chamber, all1140 chambers close with50080 total visits in each traversal order and zero opens. No budget exit is counted as a contradiction. Reverse traversal is a robustness check using the same mathematical engine, not an independent implementation.

## Exact sources and replay

The generator and grouped engine are unchanged from audited n12 sources at1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. Their diameter-edge input is arbitrary; the new off8 bound and threshold12 are derived here rather than borrowed from a unique-diameter population argument.

The terminal engines use the independently audited stronger circle predicate from the h12 balanced closure: equal-radius neighbor triples seed circles, blocks sharing three strict hull sites merge, three same-length internal neighbors contradict circle intersection, and incompatible circumcenter certificates contradict uniqueness. Circle blocks of size ten are excluded using the n19 exactly-nine circle cap9 atc0c62c26449a55f7cdfccd157c848d67cd617e17, `../n19-nine-circle10-1022/theorem.md`. All other interval-rank, diagonal-sum and ordered-SSS rules are unchanged. No new geometry predicate is introduced in this packet.

Run `python3 verify.py` using Python3 and Node. It independently enumerates the star orbits, regenerates every full mask, freshly replays all four grouped searches and checks the entire residual lists, then reconstructs and runs all114 terminal inputs in both orders. Receipts must match exactly, with every chamber closed. `--compact` still reruns census and grouping but reconciles saved terminal receipts, explicitly labeling that distinction.

This is a classical exact proof, not Lean formalization. Scope is four minimum-span-four stars only. Together with the separately frozen six span-three stars, ten of the twelve sharing-endpoint types are excluded. The two minimum-span-five stars and24 disjoint-diameter types remain outside this result.
