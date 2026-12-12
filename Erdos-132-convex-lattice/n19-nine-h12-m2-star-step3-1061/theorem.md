# Six step-three diameter-star types excluded at h12

**Theorem.** A nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and exactly two diameter pairs cannot have the two diameter pairs sharing a vertex and at least one of them spanning three hull steps. This excludes exactly six dihedral types, not all twelve star types or all36 two-diameter types.

With cyclic hull labels, representatives are{03,04},{03,05},{03,06},{03,07},{03,08},{03,09}. Cyclic span means the shorter hull separation, not a metric length or angular assumption.

## Fresh off-hull bound: at most eight second-distance pairs

Write the diameter pairs asAB,AC, with common centerA. There are seven nonextreme sites. Since the other nine hull sites are diameter-inactive, strict convexity of each radius-d disk centered at an inactive site implies that no nonextreme point is at distance d from an inactive site. Thus each nonextreme's d-neighbors belong to{A,B,C}, and no d-pair joins two nonextremes.

If Q is a nonextreme d-neighbor ofB, then every hull site exceptA is within distance d ofB. Strict convexity of that disk excludes Q from conv(hull\{A}); hence Q lies in the open ear atA, inside the triangle formed byA and its two hull neighbors and outside the polygon withA deleted. The same holds for a d-neighbor ofC.

Every diameter chord here has shorter span at least three. In particular B,C are not adjacent toA. All three vertices of A's ear triangle lie within A's radius-d disk (A itself is at distance0, and its hull neighbors are not diameter partners). Any nonextreme point in that triangle has distance strictly less than d fromA. Thus Q cannot simultaneously be a d-neighbor ofA and eitherB orC. Triple d-neighborhoods are also impossible. The only possible double neighborhood is{B,C}.

The three vertices of A's ear triangle avoidB,C. A line through two verticesB,C of a strict convex polygon separates the two open boundary arcs. A and both its immediate neighbors lie on the same such arc because neither B norC is adjacent toA. Therefore the entire ear triangle lies strictly on one side of lineBC. The two equal-radius circles of radiusd aboutB,C have at most one intersection in that open half-plane. Hence at most one nonextreme point can be a d-neighbor of bothB andC.

Each of the seven nonextremes contributes at most one d-pair, with at most one extra pair in total. Off-hull d-pairs are therefore at most8, so at least12 of the at-least20 d-pairs must lie on the hull. No generic local degree2 theorem or h14/h15 population is assumed.

## Exact census and complete necessary masks

The generic n12 two-diameter census has36 dihedral types. Of these12 are stars, and exactly six contain a span-three diameter. `verify.py` independently enumerates every shared-center pair with both endpoint spans at least three, computes its full dihedral canonical orbit, and checks exactly12 star classes and the selected six representatives against the generic generator. A span-two diameter would force two additional distinct diameter chords by the inherited cap equality, impossible with exactly two diameter pairs; this is the standard rank9 cap condition already encoded in the generator.

For the selected representatives the complete full d-mask counts at threshold12 are123,90,58,34,17,8, totaling330. Nonmaximal masks are included. These are necessary full masks, not an assumption that every enumerated graph is geometrically realizable.

The unchanged n12 grouped rank engine excludes all330 masks in all ten chambers, with group visits138,134,110,58,30,18, totaling488. Every output has zero residual rows; no terminal search or budget retry is needed.

## Sources, replay, and limits

The generator and `rank-masks.cjs` are unchanged from the independently audited n12 unique-diameter packet1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. Their implementations accept an arbitrary list of diameter edges; only the explicitly supplied U and second-distance mask threshold differ. The grouped engine does not assume uniqueness of the diameter and does not use the old off7 population argument. This packet derives off8 afresh above. The exact rank9/rank8/other≤7 encoding, strict diagonal-sum propagation, ordered-anchor SSS, circle merging and ten-chamber completeness are inherited unchanged. Circle cap9 applies specifically to n19 exactly-nine counterexamples, pinned atc0c62c26449a55f7cdfccd157c848d67cd617e17, `../n19-nine-circle10-1022/theorem.md`.

Run `python3 verify.py` with Python3 and Node. It freshly regenerates the independent star census, all330 full masks and all six grouped runs, requiring exact transcript equality and zero residuals. No cutoff or unfinished branch is interpreted as a contradiction.

The other six star types and all24 matching types are outside this result. This is a classical exact proof, not Lean formalization; n19 and the full h12 two-diameter sector remain open.
