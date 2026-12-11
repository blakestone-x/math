# Fourteen hull vertices: two diameters with exactly two adjacent endpoint pairs

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly two disjoint diameter pairs if exactly two unordered pairs among their four endpoints are adjacent in hull cyclic order.

This is the final three-type two-diameter exclusion. It is disjoint from the twelve separated-endpoint types, six stars, and six one-adjacency types. Together those four precisely identified scopes partition all27 two-diameter graph types. The combined conclusion is recorded in `scope-index.md`; higher diameter multiplicities are not claimed.

## Fresh global off-hull bound seven

The complete geometric proof is in `ear-cap.md`. A nonextreme's d-neighbors must be diameter endpoints. A d-neighbor at A forces it into the open ear at A's unique diameter partner B. Nonadjacent ears are disjoint, so any degree-two nonextreme requires an adjacent partner pair. A third d-neighbor would require three pairwise-adjacent vertices of the fourteen-cycle, impossible.

For a fixed adjacent partner pair B,D with targets A,C, the two open ears lie on the same open side of line AC. This needs the actual h14 geometry: both diameters have step at least5, so neither target can belong to either partner's consecutive ear triple, even as a neighbor; the crossing order puts both triples in the same AC arc. Two radius-d circles centered at A,C have at most one intersection on that open side. Thus each adjacent partner pair supports at most one degree-two nonextreme.

There are exactly two adjacent pairs here. Of the five nonextremes, at most two can have d-degree two and the others have degree at most one. No d-pair joins two nonextremes. Consequently at most7 d-pairs are off the hull, and at least20−7=13 lie on the hull. This is proved afresh for n19,h14, not inherited from a different population.

## Pinned generic geometric inputs

Only the size-generic cap descent, strict quadrilateral sum and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No earlier census or off-hull population is reused.

The explicit circle dependency is the published nineteen-point exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

## Exact three-type census and every full d-mask

Independent Python and JavaScript generators enumerate all27 two-diameter graph types under the necessary cap and crossing restrictions, quotienting by rotations and reflections. Among them exactly three have four endpoints and precisely two adjacent endpoint pairs. Independent counts enumerate every entire d-edge set of size at least13, including nonmaximal sets:

| Diameter graph | Full d-masks | Grouped visits | Residual chamber rows |
|---|---:|---:|---:|
|{(0,5),(1,6)}|13253|1374|0|
|{(0,6),(1,7)}|35879|47662|432|
|{(0,7),(1,8)}|43520|98536|6032|

Totals are92,652 masks,147,572 grouped visits,6464 unresolved chamber rows and2368 distinct residual full masks.

The mask constraints are necessary strict quadrilateral-sum and cap restrictions. A d-edge disjoint and noncrossing with a diameter requires both diagonals of its quadrilateral to be diameters. Two disjoint noncrossing d-edges require at least one diameter diagonal. Otherwise the strict diagonal-sum inequality fails. Proper span8 subchords of diameter caps are forced to rank at least8; a required span9 subchord outside the exact D graph excludes it. Inactive–inactive d-edges cross every diameter, so their caps contain no diameter; they have span at most9, and span9 forces both near-full span8 subchords to d. No maximal-mask shortcut is made.

## Exact rank closure and full accounting

There are91 hull pair variables, with exactly U fixed at rank9, the full d-mask at rank8, and every other upper bound at7. Missing global ranks on the hull are allowed. Strict quadrilateral sums are propagated in all ten chambers of the top four ordered ranks, together with ordered-anchor SSS identities. Chamber walls lose no configuration because strict inequalities persist after a sufficiently small order-preserving palette perturbation into an open chamber, with equal ranks kept equal.

The circle rule identifies a strict cyclic quadrilateral from equal diagonals and an equal opposite-side pair by SSS. It merges blocks only across three distinct hull vertices and excludes a block of at least10 by the pinned counterexample cap9 theorem. This is not a ban on such circles in arbitrary few-distance sets.

Grouped propagation fixes mask intersections, permits their unions, removes unsupported masks and retains both sides of every split. A surviving singleton is explicitly unresolved. The6464 rows are all retained. Their2368 distinct full masks are reconstructed exactly and passed to the terminal engine, which branches over all lower rank possibilities. A full unexcluded word or a node-limit exit is unresolved, never an exclusion.

Every terminal mask closes in all ten chambers with a2000-node-per-chamber budget:23,680 complete chambers,531,668 total visits, no cutoffs or open words. Reversing rank-value order also completes all23,680 chambers in531,668 visits. This is a traversal cross-check; the diameter/mask census has separately written implementations.

## Portable replay and scope

Run `python3 verify.py`. It regenerates the27-type census, verifies the exact three-type selection, compares independent counts, regenerates every mask, replays grouped searches, reconstructs all2368 terminal inputs, reruns both complete terminal traversals and compares all receipts exactly. Only Python's standard library and Node.js are required.

Compressed UTF-8 JSON and JSON-line data are decoded with the standard `gzip` module. One type's full mask set is held in memory at once, at most43,520 masks here and below the explicit300,000-mask guard. No large mask expansion is stored on disk. Temporary residual and terminal files are cleaned automatically; each Node process has a512MB heap limit.

This is an exact classical computational proof, not a Lean formalization. The packet itself closes only the three two-adjacency matching types at h14. With the separately verified scopes in the proof index, it completes the entire h14,m_D=2 case. It does not claim any other diameter multiplicity or hull size.

The original gzip ledgers are transported as lossless Base64 text parts; the replay checks their exact hashes before use. The source-manifest describes the original frozen packet before transport.
