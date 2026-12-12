# Excluding the full three-diameter star at fifteen hull vertices

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have its diameter graph equal to a three-edge star K1,3 (with all other sites diameter-isolated).

This closes the whole star graph sector, not all three-diameter graphs. The essential additional geometry is a bound on the total number of off-hull second-distance contacts, rather than just a bound at each nonextreme site.

## Star contact lemma

Let the diameter edges be AB, AC, AE, of length D, and let d<D be the second-largest distance. Assume no leaf is adjacent to A in strict hull order. If there are k nonextreme sites, the number of d-pairs with a nonextreme endpoint is at most

    k + min(k,3).

**Proof.** Every d-neighbor of a nonextreme Q is diameter-active. For a diameter-inactive center, its closed radius-d disk contains all sites, and strict convexity puts any nonextreme strictly inside it. In particular no d-edge joins two nonextremes.

Each leaf has unique diameter partner A. The radius-d disk about that leaf contains every hull vertex except A. A d-neighbor Q of that leaf must therefore lie outside conv(V\{A}), in the open ear at A, which is contained in the triangle of A and its two hull neighbors.

All three vertices of this ear triangle belong to the radius-d disk centered at A: its neighbors are not diameter leaves. A point in that triangle other than a hull vertex is strictly inside this disk. Thus a nonextreme with a leaf contact cannot also have a d-contact to A. A site outside this ear can contact at most A.

The three distinct leaves lie on the radius-D circle about A, and are noncollinear, since a line meets a circle in at most two points. Their unique circumcenter is A. No point can be at distance d from all three leaves, because that would make it their circumcenter with radius d≠D. Hence every nonextreme has d-degree at most two, and any degree-two site contacts a pair of leaves.

Fix two leaves, say B,C. Since neither is a hull neighbor of A, the ear triangle at A lies strictly on A's side of line BC. Two circles of radius d centered at B,C have at most one intersection strictly on that side of BC. Therefore at most one degree-two nonextreme can contact B,C. There are three leaf pairs, so at most min(k,3) sites have degree two; all others have degree at most one. Summing gives the bound. ∎

The lemma is independent of the total number of distance ranks and of the n19 circle cap. Its assumptions about the exact diameter star and nonadjacent leaves are explicit. It follows the same geometric contact argument independently used in the parallel h14 star analysis; no h14 enumeration or population is imported.

For h15 there are k=4 nonextremes. Thus at most seven d-pairs are off the hull. Every nondiameter length in a nineteen-point counterexample occurs at least20 times, so at least13 d-pairs occur on the hull.

## Complete star census

The population-independent nine-rank diameter-cap bound is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

It forces cyclic diameter step at least five. A step-five diameter has an opposite directed cap of span ten, which forces two near-full diameter chords sharing its respective endpoints. Those three chords cannot form a star. Hence every star diameter has cyclic step at least six. Normalize the star center to hull label0; its three leaves belong to{6,7,8,9}. All are nonadjacent to the center, as required above. The four possible three-subsets give exactly two types up to reflection:

    (0,6),(0,7),(0,8);
    (0,6),(0,7),(0,9).

The generic diameter-graph census has123 three-edge types. Filtering literally for degree sequence3,1,1,1 gives precisely the same two canonical types (indices1,2). No arbitrary relabeling of hull sites is allowed.

## Exhaustive full masks and exact ranks

Using the inherited crossing, cap, diagonal-sum and ordered-anchor SSS restrictions, enumerate every full hull d-mask of size at least13, including nonmaximal masks. The Python generator and separate pure JavaScript count agree:

|Diameter star|Full masks|Grouped visits|Residual chamber rows|Terminal masks|
|---|---:|---:|---:|---:|
|(0,6),(0,7),(0,8)|3,017|3,194|18|4|
|(0,6),(0,7),(0,9)|1,408|804|0|0|
|Total|4,425|3,998|18|4|

There are105 dynamically generated hull-pair variables. Exactly the chosen three diameter edges have rank9, full-mask d-edges rank8, and every other pair has upper bound7. Missing global ranks on the hull are allowed. Strict diagonal-sum propagation and ordered-anchor SSS are tested in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The circle dependency is the n19 counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Equal fixed diagonals and equal fixed opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull vertices; a block of at least ten invokes this counterexample theorem.

Grouped search fixes mask intersections and permits their unions, removes unsupported masks and follows both split branches, without a node budget. Surviving singleton masks are unresolved, not excluded. The18 residual chamber rows deduplicate to four full masks. All four terminal inputs are explicitly recorded.

The terminal engine fixes each whole mask and branches over every remaining rank in every chamber, with no node budget. A complete unexcluded word would remain unresolved. All40 chambers close in168 visits. Reversing rank-value order also closes all40 in168 visits; this is a traversal check, not an independent geometric implementation. Every grouped residual is thereby excluded.

## Portable replay and scope

Run `python verify.py`. It independently enumerates the two geometric star types, matches them against the generic graph census, invokes the separate JavaScript counts, regenerates all4,425 masks, compares both grouped receipts and exact residuals, derives all four terminal inputs, and replays both complete terminal orders.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. It excludes the complete K1,3 diameter-star sector at h15, but no other three-diameter graph is included.
