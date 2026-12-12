# Excluding a separated diameter path on four vertices at fifteen hull sites

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have its diameter graph equal to P4, a three-edge path, with all four diameter-active hull vertices pairwise nonadjacent in hull order.

Only this four-type sector is excluded. Paths with adjacent active endpoints and other diameter graphs remain outside the theorem.

## A reusable low-degree separated-ear contact bound

Let V be the strict hull vertices of a finite planar set with largest two distances D>d and k nonextreme sites. Suppose all diameter-active hull vertices are pairwise nonadjacent in hull order and every diameter degree is at most two. Assume deleting any diameter-neighbor set leaves at least three hull vertices (in particular this holds if the hull has at least five vertices). Let t be the number of vertices of diameter degree two. Then the number of d-pairs with a nonextreme endpoint is at most

    k + min(k,t).

**Proof.** A d-neighbor of a nonextreme Q must be diameter-active. Otherwise its radius-d disk contains the whole set, and strict convexity places Q strictly inside it. Consequently no d-edge joins two nonextremes.

For a hull vertex B, define its open ear as conv(V)\conv(V\{B}). This ear is the portion beyond the line joining B's two hull neighbors and lies in the triangle of those neighbors and B. Ears at nonadjacent vertices are disjoint.

Deleting two nonadjacent vertices B,C is exactly the operation of making both independent ear cuts: their immediate neighbors have not been deleted. The remaining convex polygon is the intersection of the original hull with the two retained halfplanes determined by those neighbor chords. Thus

    conv(V)\conv(V\{B,C}) = ear(B) ∪ ear(C).

The same statement with a singleton is its definition. This remains valid when B,C share a hull neighbor; each new edge is still the chord between the original two neighbors. The assumption about at least three remaining vertices avoids lower-dimensional polygon conventions.

Let A be a d-neighbor of Q. The radius-d disk centered at A contains every hull vertex except its diameter neighbors. If Q belonged to their remaining convex hull, strict convexity would make |Q-A|<d. Hence Q lies in an ear at one diameter neighbor of A. There are at most two such neighbors and, when there are two, they are nonadjacent by hypothesis, so the preceding deletion identity applies.

All active ears are mutually disjoint. Therefore every d-neighbor of a fixed Q must have the same diameter partner B whose ear contains Q. All those neighbors belong to the diameter-neighbor set of B. There are at most two, proving d-degree(Q)≤2.

A degree-two Q lies in the ear of some degree-two B and contacts its two diameter neighbors A,C. Since all active sites are nonadjacent, neither A nor C is a hull neighbor of B. The ear triangle at B lies strictly on B's side of line AC. Two equal-radius d-circles centered at A,C have at most one intersection strictly on that side. Thus each degree-two B accounts for at most one double-contact Q. At most min(k,t) nonextremes have d-degree two; the rest have degree at most one. Summing proves the bound. ∎

The lemma is independent of the number of distance ranks, the n19 circle cap, and any graph enumeration. Its separation and maximum-degree hypotheses are necessary to this argument and are not dropped.

For the present P4, t=2 and k=4. At most six d-pairs are off the hull. In a nineteen-point counterexample every nondiameter distance occurs at least20 times. Therefore at least14 d-pairs occur among hull vertices.

## Independent four-type path census

The population-independent nine-rank diameter-cap framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, especially [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

Its cap bound forces cyclic diameter step at least five. A step-five chord has an opposite directed cap of span ten, forcing two near-full diameter chords at its endpoints. In particular it forces two adjacent active endpoints, contrary to the separation hypothesis. Thus every diameter here has cyclic step at least six.

There are450 four-subsets of a fifteen-cycle with no adjacent members. For each, enumerate all path orders, identifying an order with its reversal; require every path edge to have cyclic step at least six and require the disjoint first and last edges to cross. Disjoint diameters necessarily cross by the strict quadrilateral diagonal-sum inequality. Up to hull rotation and reflection, this gives exactly four path types:

    (0,6),(0,8),(2,8);
    (0,6),(0,8),(6,12);
    (0,6),(0,8),(6,13);
    (0,6),(0,9),(3,9).

The independent generic diameter-graph census has123 three-edge types. Filtering literally for degree sequence2,2,1,1 and pairwise-nonadjacent active vertices gives the identical four canonical types, indices29,45,46,50. No arbitrary hull relabeling is used.

## Exhaustive masks and complete ranks

Using the inherited crossing, cap, diagonal-sum and ordered-anchor SSS restrictions, enumerate every full hull d-mask of size at least14, including nonmaximal masks. The Python generator and separate pure JavaScript count agree:

|Diameter path|Full masks|Grouped visits|Residual chamber rows|Terminal masks|
|---|---:|---:|---:|---:|
|(0,6),(0,8),(2,8)|1,846|306|0|0|
|(0,6),(0,8),(6,12)|1,481|302|0|0|
|(0,6),(0,8),(6,13)|2,992|3,456|37|36|
|(0,6),(0,9),(3,9)|648|90|0|0|
|Total|6,967|4,154|37|36|

There are105 dynamically generated hull-pair variables. Exactly the three selected diameter edges have rank9, mask pairs rank8, and every other pair has upper bound7. Global ranks absent from the hull are permitted. Strict quadrilateral diagonal sums and ordered-anchor SSS are propagated in all ten top-four-gap chambers; strict palette perturbation covers their boundaries.

The circle dependency is the n19 counterexample cap9, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), pinned at `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Equal fixed diagonals and equal fixed opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull vertices; a block of at least ten invokes that counterexample theorem.

Grouped search fixes mask intersections and permits unions, removes unsupported masks and follows both split branches, without a node budget. A surviving singleton is unresolved, not excluded. The37 residual chamber rows deduplicate to36 full masks, all explicitly recorded.

Each terminal search fixes its entire mask and branches over every remaining rank in all chambers, without a node budget. A complete unexcluded word would remain unresolved. All360 terminal chambers close in1,086 visits; reversing rank-value order also closes all360 in1,086 visits. The second order is a traversal check, not an independent geometric implementation. Every grouped residual is thus excluded.

## Portable replay

Run `python verify.py`. It independently enumerates all450 separated endpoint sets and their path orders, matches the four shapes against the generic graph census, invokes the separate JavaScript counts, regenerates all6,967 full masks, compares every grouped receipt and exact residual, derives all36 terminal inputs, and replays both complete terminal orders.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. No broader h15 or three-diameter closure is claimed.
