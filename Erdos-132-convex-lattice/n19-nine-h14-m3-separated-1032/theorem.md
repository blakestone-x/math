# Fourteen hull vertices: three diameters with six pairwise-separated endpoints

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have a complete diameter graph that is a matching of three edges whose six endpoints are pairwise nonadjacent in hull cyclic order.

The claim covers exactly four necessary diameter-graph types. It does not close every h14 three-diameter graph, other diameter multiplicities, or the unrestricted problem. The generic necessary graph census has182 types, of which only these four are selected here.

## Fresh off-hull bound and four-type completeness

Let d be the second-largest distance. Every nondiameter length has multiplicity at least20 in the counterexample. All diameter-inactive points have radius-d disks containing the configuration; strict convexity puts every nonextreme strictly inside each such disk. Thus a nonextreme Q's d-neighbors must be active, and no d-pair joins two nonextremes.

Each active endpoint A has a unique diameter partner B. If |Q−A|=d, Q lies outside the convex hull with B removed: all retained hull vertices have distance at most d from A, and a nontrivial convex combination lies strictly inside that disk. Hence Q lies in the open ear at B, contained in the triangle of B and its two hull neighbors. If B,C are nonadjacent, the triangle at C uses no B and lies in the convex hull with B omitted, disjoint from the open ear at B. All six partners here are pairwise nonadjacent. Therefore Q has at most one d-neighbor. There are five nonextremes, so at most5 d-pairs are off the hull and at least15 are on it.

This stronger ear bound is proved directly; the newer general nonextreme d-degree≤2 lemma is not needed by this packet.

Every pair of disjoint diameters crosses. On six active vertices in cyclic order, each diameter separates one endpoint of each other diameter onto either side. Consequently it joins opposite positions in that six-term order, so the matching is determined by its six endpoints. Let the six cyclic hull gaps between consecutive active endpoints be g_1,…,g_6. Pairwise nonadjacency gives g_i≥2 and their sum is14. Either one gap is4 and all others2, or two gaps are3 and the others2. In the latter case their separation in the six-cycle is1,2 or3. Thus precisely four gap patterns occur up to rotation and reflection.

Python and separately written JavaScript also enumerate the full182-type necessary diameter/cap census and independently select exactly these four representatives:

    U174={(0,6),(2,8),(4,10)}
    U175={(0,6),(2,8),(4,11)}
    U177={(0,6),(2,9),(4,11)}
    U181={(0,7),(2,9),(4,11)}.

The numerical names are stable indices of the supplied Python census, not extra hypotheses. The independent ear/wedge calculation agrees with off-hull cap5 for each type.

## Pinned geometric dependencies and complete d-masks

Only the size-generic cap descent, strict quadrilateral-sum and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No former census or population constant is imported.

The explicit circle dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

Enumerate every exact entire hull d-edge set of size at least15, including nonmaximal sets. A noncrossing disjoint d/D edge pair requires both quadrilateral diagonals to be diameters; two noncrossing disjoint d-edges require at least one diameter diagonal, by the strict diagonal-sum inequality. Cap descent imposes the rank8/rank9 proper-subchord lower bounds inside diameter caps. Inactive–inactive d-edges cross every diameter, so their caps contain no diameter; a cap has span at most9 and at span9 its two near-full span8 subchords are d. All such necessary constraints are implemented in two independent mask generators.

| Type | Full d-masks | Grouped visits | Residual chamber rows | Distinct terminal masks |
|---|---:|---:|---:|---:|
|174|107847|82842|145|74|
|175|134764|97684|1341|664|
|177|134764|108400|1653|822|
|181|143967|189470|14514|7123|
|Total|521342|478396|17653|8683|

The independent implementations agree for each type, not only on the total. Every mask belongs to one deterministic chunk of at most10,000 masks. Splitting the list into chunks does not discard or duplicate any mask.

## Exact rank closure and explicit cutoff reconciliation

The engine constructs91 hull-pair variables from n=14. Precisely the three diameter edges have rank9, the entire d-mask rank8, and all other upper bounds7. Missing global hull ranks remain allowed. Strict quadrilateral inequalities are propagated in all ten chambers for the top four ordered ranks, together with ordered-anchor SSS identities. Chamber walls lose no actual configuration because strict inequalities survive a small order-preserving palette perturbation into an open chamber, keeping equal ranks equal.

The circle rule obtains a cyclic strict quadrilateral from equal diagonals and an equal opposite-side pair by SSS. Circle blocks merge only across three distinct hull sites. A block of at least10 is rejected by the pinned counterexample cap9 theorem, not as an impossibility for arbitrary few-distance sets.

Grouped propagation uses mask intersections and unions, filters unsupported masks and retains both sides of every split. A surviving singleton is recorded as unresolved. All17,653 residual chamber rows are kept. Their8683 distinct exact masks are reconstructed and checked before terminal search. The terminal engine branches exhaustively over the remaining lower ranks. Full unexcluded words and node-limit exits return unresolved, never contradiction.

Each initial terminal traversal uses a2000-node-per-chamber limit. Its outcomes are:

| Type | Initial terminal visits | Unresolved masks | Complete20,000-budget retry visits |
|---|---:|---:|---:|
|174|8248|0|0|
|175|52412|0|0|
|177|163076|8|77832|
|181|1793761|47|384622|

All55 initial cutoffs are explicitly retried and all close in every chamber. A descending-value traversal independently reproduces the same initial and retry totals, with every cutoff reconciled. Each initial traversal totals2,017,497 visits and its retries462,454, giving2,479,951 visits per traversal. Every one of the86,830 terminal mask/chamber cases is therefore covered by a complete exact closure in both orders. The two rank traversals share their geometric engine; independent implementations are used for the graph/mask census.

No partially closed type, cut-off search, or full rank word is subsumed as a proof. The older exploratory intermediate states are retained only insofar as their explicit cutoff receipts lead to complete retries.

## Portable reproduction and resource bounds

Run `python3 verify.py` for full reproduction: regenerate the182-type census and four-type selection, compare the independent JavaScript mask counts, regenerate every d-mask, rerun every deterministic10,000-mask group, reconstruct the8683 terminal inputs, and reproduce both initial and retry traversals exactly. Only Python's standard library and Node.js are required.

`python3 receipt-check.py` is a fast fixed-count coverage and input-reconciliation check on the frozen receipts. It has been freshly executed, with its output in `receipt-check.out`. It is not represented as a new rank search. All production component searches and independent census comparisons completed successfully; the full verifier consolidates their exact replay into one command.

One type's mask list is held in memory at a time, guarded at300,000 entries; the largest actual list is143,967. Node sees at most10,000 masks per grouped invocation, with a512MB heap limit. Terminal inputs and residual files use a cleaned temporary directory. Mask lists are passed through stdin, not written as enormous disk expansions. Frozen inputs and receipts are losslessly compressed UTF-8 JSON or JSON lines, read using Python's standard `gzip` module.

This is an exact classical computational proof, not a Lean formalization. It establishes the stated four-type separated three-diameter sector only.

The gzip evidence is stored without loss as Base64 text parts. Both checkers reconstitute and hash it before use. The source manifest records the upstream frozen files before transport.
