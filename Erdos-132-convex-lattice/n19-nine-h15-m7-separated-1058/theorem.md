# Seven or more diameters with separated active hull sites at h15

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have seven or more diameter pairs if its diameter-active hull vertices are pairwise nonadjacent in hull order.

The seven-edge case is one exact graph, excluded below. Eight or more are impossible by the geometric degree and active-site bounds. No claim for smaller diameter multiplicities is made here.

## Sharp structural ceiling and unique seven-edge graph

The inherited nine-rank diameter-cap framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

It requires cyclic diameter step at least five. A step-five chord has an opposite cap of directed span ten, which forces two near-full diameter chords, making adjacent hull vertices active. Thus separation forces every diameter step to be six or seven. The neighbors of a vertex v belong to v+6,v+7,v+8,v+9 modulo15; at most two of these consecutive four vertices can be active under separation. Therefore the diameter maximum degree is at most two.

An independent set in a15-cycle has at most seven members: assign to each member its distinct immediate successor, which is not selected. Hence there are at most seven active sites and at most seven diameter edges by degree sum. This excludes eight or more diameters without enumeration.

Equality with seven edges forces exactly seven active vertices, all of degree two. Seven separated vertices around the15-cycle have cyclic gaps of at least two and total15, so their gaps are six2s and one3. Up to rotation their vertex set is

    A={0,2,4,6,8,10,12}.

There are exactly seven eligible step-six/seven chords within A. Thus every one is forced:

    U={(0,6),(0,8),(2,8),(2,10),(4,10),(4,12),(6,12)}.

This graph is the connected seven-cycle (the alternating cyclic-order representation). No generic large graph census or graph-component classification is required: enumerate the15 independent seven-subsets of the15-cycle and check their eligible chord sets directly; all produce this one dihedral graph, with degree two at each selected vertex.

## Population threshold and full masks

Use the separated-ear maximum-degree-two lemma from [`../n19-nine-h15-m3-p4-separated-1047/theorem.md`](../n19-nine-h15-m3-p4-separated-1047/theorem.md), commit `e341bc511a417b4cc8540adc7b65b1fd09ac8c72`. With k nonextremes and t degree-two diameter centers, off-hull second-distance pairs number at most k+min(k,t). Here k=4,t=7, giving at most eight. Since a nondiameter distance in a nineteen-point counterexample must occur at least20 times, at least12 second-distance pairs lie on the hull.

The Python full-mask generator and independent pure JavaScript counter both give exactly64 complete hull d-masks of size at least12 satisfying the inherited necessary crossing/cap restrictions. Nonmaximal masks are included. The64 masks are small enough to check as one group; no cutoff or storage truncation is used.

## Complete rank exclusion

The rank engine dynamically has105 hull-pair variables. Exactly the seven diameter pairs have rank9, full-mask d-pairs rank8, and every other pair has upper bound7. Global ranks missing from the hull are allowed. It propagates strict quadrilateral diagonal sums and ordered-anchor SSS equalities in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The circle dependency is the n19 counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Fixed equal diagonals and a fixed equal opposite-side pair force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull sites; a block of at least ten invokes that counterexample theorem.

Grouped search fixes mask intersections and permits unions, removes unsupported masks and follows both split branches without a node budget. Surviving singleton masks remain unresolved, not excluded. It makes282 grouped node visits and returns140 residual chamber rows. Deduplicating within the unique diameter graph gives all64 full masks, so every mask is explicitly sent to terminal search.

Each terminal fixes its entire mask and branches over all remaining ranks in all ten chambers, without a node budget. A complete unexcluded word would remain unresolved. All640 chambers close in164,967 visits. Reversing rank-value order also closes all640 in164,967 visits. The second order is a traversal check, not an independent geometric implementation. This excludes the unique seven-diameter graph and proves the theorem.

## Replay and scope

Run `python verify.py`. It enumerates the15 independent seven-subsets, verifies the unique forced graph and its degrees, independently recounts64 full masks in JavaScript and Python, replays the grouped search with its exact140 residual rows, reconstructs all64 terminal inputs, and replays both unbudgeted terminal orders.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.txt`, `star7.json.open`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. Lower multiplicities and non-separated active hull vertices are separate scopes. The review tree at `382a782bdf9eb1a055ade9b616bf94e28fc565f7` was checked before this calculation and had no h15 mD5, mD6 or mD7 separated packet.
