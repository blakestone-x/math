# Four diameters with separated active vertices at fifteen hull sites

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have exactly four diameter pairs while all diameter-active vertices are pairwise nonadjacent in hull order.

This excludes the entire22-type separated-active four-diameter subgroup, not all four-diameter graphs. No result for other endpoint adjacency patterns is claimed.

## Geometric reduction and independent graph census

The population-independent nine-rank diameter-cap framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

Every diameter chord has cyclic step at least five. A step-five chord has an opposite directed cap of span ten, forcing the two near-full diameter chords at its endpoints. These make two adjacent hull vertices diameter-active, contradicting separation. Hence every diameter has step six or seven.

Consequently the diameter neighbors of any vertex v lie among v+6,v+7,v+8,v+9 modulo15. Since active vertices are pairwise nonadjacent, at most two of this consecutive four-vertex block can be active. Thus the diameter maximum degree is at most two. This conclusion follows from hull separation and the cap rule, not an extra selection filter.

There are30 eligible step-six/seven hull chords. Independently enumerate every four-subset of those chords, require the active endpoints to be pairwise nonadjacent, and require every pair of disjoint edges to cross. Disjoint diameters necessarily cross by the strict convex quadrilateral diagonal-sum inequality. This gives570 labeled edge sets and22 dihedral types. The general diameter-graph generator separately has631 four-edge types; its separated-active subset is exactly the same22 canonical types. Only hull rotation and reflection identify types, not arbitrary vertex permutations.

## Published separated-ear population bound

Use the degree-at-most-two separated-ear lemma in [`../n19-nine-h15-m3-p4-separated-1047/theorem.md`](../n19-nine-h15-m3-p4-separated-1047/theorem.md), commit `e341bc511a417b4cc8540adc7b65b1fd09ac8c72`. If k sites are nonextreme and t diameter vertices have degree two, then at most k+min(k,t) second-distance pairs involve a nonextreme site.

Briefly, deleting two nonadjacent hull vertices makes two simultaneous disjoint ear cuts. A nonextreme d-contact to A must lie in an ear at one diameter partner of A. All active ears are disjoint, so all contacts of a fixed Q share one ear-center B and lie among its at most two diameter neighbors. Each degree-two B supports at most one double-contact Q, because its ear lies strictly on one side of the chord between its diameter neighbors and two equal-radius circles meet at most once on that side. This gives the bound. Deleting at most two vertices from a15-vertex hull always leaves at least three vertices, as required.

Here k=4. The22 types have off-hull caps5,6,or7, computed separately as4+min(4,t). Since the second-largest distance d must occur at least20 times in a counterexample, the corresponding required hull multiplicity is15,14,or13. No unpublished arbitrary-degree strengthening is needed.

## Complete masks and bounded streaming

For each selected graph enumerate every full hull d-mask at its required minimum size, including nonmaximal masks, subject only to the inherited necessary crossing/cap restrictions. Python's include/exclude generator yields masks directly; a separate pure JavaScript implementation counts each complete family. Counts are compared by dihedral canonical form, since representatives may differ.

The resulting180,302 masks are processed in25 consecutive disjoint chunks of at most20,000. Each graph's complete stream total is checked against its independent count. Chunking may weaken propagation but cannot omit a mask.

|Diameter edges|Off-hull cap|Full masks|Grouped visits|Residual rows|Terminal masks|
|---|---:|---:|---:|---:|---:|
|(0,6),(0,8),(2,8),(2,10)|7|3927|2254|62|57|
|(0,6),(0,8),(2,8),(2,11)|7|1493|172|2|2|
|(0,6),(0,8),(2,8),(4,10)|6|4259|94|0|0|
|(0,6),(0,8),(2,8),(4,11)|6|10305|1980|18|16|
|(0,6),(0,8),(2,10),(4,10)|6|2011|902|0|0|
|(0,6),(0,8),(2,10),(4,12)|5|38082|18946|43|26|
|(0,6),(0,8),(2,10),(4,13)|5|21216|2396|20|12|
|(0,6),(0,8),(2,10),(6,12)|6|5899|1014|2|1|
|(0,6),(0,8),(2,10),(6,13)|6|19616|14946|271|252|
|(0,6),(0,8),(2,11),(4,11)|6|2686|1492|3|3|
|(0,6),(0,8),(2,11),(4,13)|5|10905|78|0|0|
|(0,6),(0,8),(2,11),(6,13)|6|10305|2192|36|36|
|(0,6),(0,8),(3,10),(3,12)|6|3296|2028|14|9|
|(0,6),(0,8),(3,10),(6,12)|6|7147|1052|1|1|
|(0,6),(0,8),(3,10),(6,13)|6|24613|19410|174|156|
|(0,6),(0,8),(3,12),(6,12)|7|1061|158|4|2|
|(0,6),(0,8),(4,10),(4,13)|6|935|380|1|1|
|(0,6),(0,8),(4,10),(6,12)|6|3213|130|1|1|
|(0,6),(0,8),(4,11),(4,13)|6|2960|2532|26|15|
|(0,6),(0,8),(4,12),(6,12)|7|3000|758|14|6|
|(0,6),(0,9),(2,11),(4,13)|5|3045|10|0|0|
|(0,6),(0,9),(3,9),(3,12)|7|328|54|2|1|
|Total||180302|72978|694|597|

## Complete rank and circle exclusions

There are105 dynamically generated hull-pair variables. Exactly the four chosen diameter edges are rank9, each full-mask d-edge rank8, and every other pair has upper bound7. Global ranks absent from the hull are permitted. Strict quadrilateral diagonal sums and ordered-anchor SSS equalities are propagated in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The circle dependency is the published n19 counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Equal fixed diagonals and equal fixed opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull sites; a block of at least ten invokes that counterexample theorem.

Grouped search fixes mask intersections and permits unions, removes unsupported masks and follows both split branches without any node budget. Surviving singleton masks are unresolved, not excluded. Its72,978 node visits leave694 chamber rows, deduplicating within their respective diameter graphs to597 full masks.

Every terminal search fixes its whole mask and branches over every remaining rank in all ten chambers, with no node budget. A complete unexcluded word would remain unresolved. All5,970 terminal chambers close in21,242 visits. Reversing rank-value order independently traverses the same finite problem and also closes all5,970 chambers in21,242 visits. This second order is a traversal check, not an independent geometric implementation. Every grouped residual is excluded, completing all22 graph types.

## Portable replay and scope

Run `python verify.py`. It independently enumerates the570 labeled separated crossing graphs from the30 eligible chords, checks all22 canonical types against the general631-type graph census, checks maximum degree and each off-hull cap, runs independent JavaScript counts, regenerates all180,302 full masks in25 bounded chunks, compares each grouped receipt and exact residual, derives all597 terminal inputs, and replays both complete terminal orders.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. It does not close the full h15 four-diameter case, other multiplicities, or configurations with adjacent active vertices.

GitHub transport: the four large exact ledgers are gzip/base64 text. The published verifier transparently decodes them, checks the original SHA-256 values, and then applies precisely the same replay comparisons.
