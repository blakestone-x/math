# The h12 diameter star {05,07} is excluded

**Theorem.** A nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices cannot have exactly the two diameter pairs05 and07, up to dihedral relabeling. This is the single star typeU26 in the deterministic generic36-type census; the neighboring typeU25={05,06} is not covered.

## Fresh off-hull bound: at most eight second-distance pairs

Write the diameter pairs asAB,AC, with common centerA. There are seven nonextreme sites. Since the other nine hull sites are diameter-inactive, strict convexity of each radius-d disk centered at an inactive site implies that no nonextreme point is at distance d from an inactive site. Thus each nonextreme's d-neighbors belong to{A,B,C}, and no d-pair joins two nonextremes.

If Q is a nonextreme d-neighbor ofB, then every hull site exceptA is within distance d ofB. Strict convexity of that disk excludes Q from conv(hull\{A}); hence Q lies in the open ear atA, inside the triangle formed byA and its two hull neighbors and outside the polygon withA deleted. The same holds for a d-neighbor ofC.

Every diameter chord here has shorter span at least three. In particular B,C are not adjacent toA. All three vertices of A's ear triangle lie within A's radius-d disk (A itself is at distance0, and its hull neighbors are not diameter partners). Any nonextreme point in that triangle has distance strictly less than d fromA. Thus Q cannot simultaneously be a d-neighbor ofA and eitherB orC. Triple d-neighborhoods are also impossible. The only possible double neighborhood is{B,C}.

The three vertices of A's ear triangle avoidB,C. A line through two verticesB,C of a strict convex polygon separates the two open boundary arcs. A and both its immediate neighbors lie on the same such arc because neither B norC is adjacent toA. Therefore the entire ear triangle lies strictly on one side of lineBC. The two equal-radius circles of radiusd aboutB,C have at most one intersection in that open half-plane. Hence at most one nonextreme point can be a d-neighbor of bothB andC.

Each of the seven nonextremes contributes at most one d-pair, with at most one extra pair in total. Off-hull d-pairs are therefore at most8, so at least12 of the at-least20 d-pairs must lie on the hull. No generic local degree2 theorem or h14/h15 population is assumed.

## Exact full scope and completion

The generic census has36 two-diameter types, including12 sharing-endpoint stars. An independent direct enumeration of every possible shared center and pair of endpoints, followed by all24 dihedral transformations, verifies the same12 star classes. This packet selects exactlyU26=((0,5),(0,7)); source numbering is not a substitute for its explicit edge list.

At the freshly proved threshold12 the complete generator produces203 full d-masks. The grouped engine covers all masks in all ten chambers, using1636 visits and leaving508 mask/chamber rows. Exact deduplication yields115 terminal masks, all reconstructed from those rows.

Every terminal is run in all ten chambers at the fixed20000-node budget per chamber. Both forward and reverse traversal close all1150 chambers, with494267 visits each and zero open branches. Reverse traversal uses the same proof rules and is not an independent solver. No unresolved result from the separateU25 investigation is used.

## Sources and exact replay

The generator and grouped engine are unchanged from the audited n12 sources at1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. They support an arbitrary diameter-edge input. The off8 population bound above replaces, rather than assumes, the off7 unique-diameter bound.

The terminal circle predicate is unchanged from the independently audited balanced-h12 engine. Equal-radius neighbor triples seed circles, blocks sharing three strict hull sites merge, three same-length internal neighbors are impossible, and conflicting circumcenter certificates are impossible. Circle blocks of size ten are rejected only using the n19 exactly-nine cap9, pinned atc0c62c26449a55f7cdfccd157c848d67cd617e17, `../n19-nine-circle10-1022/theorem.md`. The subsequent experimental circumcenter-domain strengthening used onU25 is NOT included or needed here. All diagonal-sum, ordered-anchor SSS and chamber-completeness rules are unchanged.

Run `python3 verify.py` with Python3 and Node. It independently checks the12-star orbit census, regenerates all203 masks, freshly replays grouping and checks its508 exact residual rows, reconstructs115 terminal inputs, and runs both complete traversals. Exact receipts,1150 closed chambers, and zero opens are required. `--compact` still replays census/grouping but labels its terminal work as saved-receipt reconciliation rather than a new terminal search.

Together with the separately completed six span-three and four span-four stars, this excludes11 of12 sharing-endpoint types. The last type{05,06}, all24 disjoint-diameter types, and the general n19 theorem remain outside this packet. Classical exact proof, not Lean formalization.
