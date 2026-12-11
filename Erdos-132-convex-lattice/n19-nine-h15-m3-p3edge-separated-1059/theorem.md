# A separated two-edge path plus one diameter edge at fifteen hull sites

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have diameter graph equal to P3 disjoint union K2 while all five diameter-active vertices are pairwise nonadjacent in hull order.

This excludes the entire13-type separated-active path-plus-edge subgroup. No result for other endpoint adjacency patterns is claimed.

## Geometric reduction and independent graph census

The population-independent nine-rank diameter-cap framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

Every diameter chord has cyclic step at least five. A step-five chord has an opposite directed cap of span ten, forcing the two near-full diameter chords at its endpoints. These make two adjacent hull vertices diameter-active, contradicting separation. Hence every diameter has step six or seven.

Consequently the diameter neighbors of any vertex v lie among v+6,v+7,v+8,v+9 modulo15. Since active vertices are pairwise nonadjacent, at most two of this consecutive four-vertex block can be active. Thus the diameter maximum degree is at most two. This conclusion follows from hull separation and the cap rule, not an extra selection filter.

There are30 eligible step-six/seven hull chords. Independently enumerate every three-subset of those chords, require the active endpoints to be pairwise nonadjacent, and require every pair of disjoint edges to cross. Disjoint diameters necessarily cross by the strict convex quadrilateral diagonal-sum inequality. Filtering for degree sequence2,1,1,1,1 gives360 labeled edge sets and13 dihedral types. The general diameter-graph generator separately has123 three-edge types; its separated-active subset of that degree sequence is exactly the same13 canonical types. Only hull rotation and reflection identify types, not arbitrary vertex permutations.

## Published separated-ear population bound

Use the degree-at-most-two separated-ear lemma in [`../n19-nine-h15-m3-p4-separated-1047/theorem.md`](../n19-nine-h15-m3-p4-separated-1047/theorem.md), commit `e341bc511a417b4cc8540adc7b65b1fd09ac8c72`. If k sites are nonextreme and t diameter vertices have degree two, then at most k+min(k,t) second-distance pairs involve a nonextreme site.

Briefly, deleting two nonadjacent hull vertices makes two simultaneous disjoint ear cuts. A nonextreme d-contact to A must lie in an ear at one diameter partner of A. All active ears are disjoint, so all contacts of a fixed Q share one ear-center B and lie among its at most two diameter neighbors. Each degree-two B supports at most one double-contact Q, because its ear lies strictly on one side of the chord between its diameter neighbors and two equal-radius circles meet at most once on that side. This gives the bound. Deleting at most two vertices from a15-vertex hull always leaves at least three vertices, as required.

Here k=4. Every selected graph has t=1, so all13 types have off-hull cap5. Since the second-largest distance d must occur at least20 times in a counterexample, the required hull multiplicity is15. No unpublished arbitrary-degree strengthening is needed.

## Complete masks and bounded streaming

For each selected graph enumerate every full hull d-mask at its required minimum size, including nonmaximal masks, subject only to the inherited necessary crossing/cap restrictions. Python's include/exclude generator yields masks directly; a separate pure JavaScript implementation counts each complete family. Counts are compared by dihedral canonical form, since representatives may differ.

The resulting127,336 masks are processed in13 consecutive disjoint chunks of at most20,000. Each graph's complete stream total is checked against its independent count. Chunking may weaken propagation but cannot omit a mask.

|Diameter edges|Off-hull cap|Full masks|Grouped visits|Residual rows|Terminal masks|
|---|---:|---:|---:|---:|---:|
|(0,6),(0,8),(2,10)|5|10843|6086|0|0|
|(0,6),(0,8),(2,11)|5|8905|854|0|0|
|(0,6),(0,8),(3,10)|5|14020|7196|4|2|
|(0,6),(0,8),(3,11)|5|18714|7190|0|0|
|(0,6),(0,8),(3,12)|5|11140|800|0|0|
|(0,6),(0,8),(4,10)|5|7115|1046|0|0|
|(0,6),(0,8),(4,11)|5|15465|7230|2|1|
|(0,6),(0,8),(4,12)|5|14961|8408|0|0|
|(0,6),(0,8),(4,13)|5|7368|970|0|0|
|(0,6),(0,9),(2,11)|5|3136|70|0|0|
|(0,6),(0,9),(3,11)|5|6184|1312|0|0|
|(0,6),(0,9),(3,12)|5|4208|134|0|0|
|(0,6),(0,9),(4,11)|5|5277|1754|0|0|
|Total||127336|43050|6|3|

## Complete rank and circle exclusions

There are105 dynamically generated hull-pair variables. Exactly the three chosen diameter edges are rank9, each full-mask d-edge rank8, and every other pair has upper bound7. Global ranks absent from the hull are permitted. Strict quadrilateral diagonal sums and ordered-anchor SSS equalities are propagated in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The circle dependency is the published n19 counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Equal fixed diagonals and equal fixed opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull sites; a block of at least ten invokes that counterexample theorem.

Grouped search fixes mask intersections and permits unions, removes unsupported masks and follows both split branches without any node budget. Surviving singleton masks are unresolved, not excluded. Its43,050 node visits leavesix chamber rows, deduplicating within their respective diameter graphs tothree full masks.

Every terminal search fixes its whole mask and branches over every remaining rank in all ten chambers, with no node budget. A complete unexcluded word would remain unresolved. All30 terminal chambers close in110 visits. Reversing rank-value order independently traverses the same finite problem and also closes all30 chambers in110 visits. This second order is a traversal check, not an independent geometric implementation. Every grouped residual is excluded, completing all13 graph types.

## Portable replay and scope

Run `python verify.py`. It independently enumerates the360 labeled separated path-plus-edge graphs from the30 eligible chords, checks all13 canonical types against the general123-type graph census, checks maximum degree and each off-hull cap, runs independent JavaScript counts, regenerates all127,336 full masks in13 bounded chunks, compares each grouped receipt and exact residual, derives all three terminal inputs, and replays both complete terminal orders.

Sixteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`, `scope-index.md`, `pinned-shapes.json`.

This is an exact classical computational proof, not a Lean formalization. It does not close the full h15 three-diameter case, other multiplicities, or configurations with adjacent active vertices.

The companion [scope index](scope-index.md) checks the full separated-active three-diameter partition against literal published shape lists, closing that broader multiplicity only through its explicit dependencies.
