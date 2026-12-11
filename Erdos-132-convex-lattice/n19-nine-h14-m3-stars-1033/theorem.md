# Fourteen hull vertices: three-edge diameter stars excluded

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have its complete diameter graph equal to a three-edge star.

This is a six-type exclusion, disjoint from the four separated-endpoint three-edge matching types. No other three-diameter type or full h14 conclusion is asserted.

## A global off-hull bound eight

Let A be the star center and B,C,E its three leaves, all at diameter distance D from A. Let d<D be the second-largest distance. Every nondiameter length occurs at least20 times in a counterexample. Inactive sites have radius-d disks containing the configuration, so strict convexity puts each nonextreme strictly inside each such disk. Its d-neighbors must therefore lie among A,B,C,E, and no d-pair joins two nonextremes.

Each leaf has A as its unique diameter partner. If a nonextreme Q has |Q−B|=d, it lies outside the convex hull with A omitted: every retained hull vertex lies in B's closed radius-d disk, and any nontrivial convex combination lies strictly inside. Thus Q belongs to the open ear at A, contained in the triangle of A and its two hull neighbors. The same holds for C or E.

None of B,C,E is a hull neighbor of A. Indeed rank-nine cap descent bounds a diameter cap's span by10, so on fourteen hull sites diameter step is at least4. A step-four diameter has a span10 cap forcing two near-full diameter chords, one of which does not meet the star center. It cannot occur in a complete three-edge star. Thus all leaf steps are at least5.

The ear triangle at A contains no leaf vertex and lies in A's closed radius-d disk. Its nonvertex points are strictly inside that disk. Hence Q cannot have A and any leaf simultaneously as d-neighbors. It also cannot have all three leaves as d-neighbors: three distinct strict hull vertices are noncollinear, and the unique circumcenter of B,C,E is A, with circumradius D rather than d. Thus every nonextreme has d-degree at most two, and degree two involves a pair of leaves.

For each of the three leaf pairs, the whole ear triangle at A lies strictly on A's side of that pair's line. Its three consecutive hull vertices omit the two leaves and belong to the same open arc cut by the leaf chord. The two equal-radius d-circles centered at those leaves have at most one common point on that open side. Consequently a given leaf pair supports at most one degree-two nonextreme.

There are only three leaf pairs, hence at most three degree-two nonextremes. The five nonextreme points therefore contribute at most5+3=8 d-incidences, with no off-hull pair double-counted. At least20−8=12 d-pairs lie on the hull. This uses the actual n19,h14 population and is stronger here than the general pointwise degree-two bound10. The general degree-two lemma is not a dependency: the circle-through-three-leaves argument proves the needed local bound directly.

## Exact six-type scope and pinned inputs

With the center labeled0, all three leaves lie among5,6,7,8,9. Reflection gives exactly six choices up to dihedral symmetry. Independent Python and JavaScript generators also enumerate the full182-type necessary three-diameter census and select exactly those six stars.

The inherited size-generic cap, strict quadrilateral diagonal-sum and ordered-anchor SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No earlier numerical population or census result is reused.

The circle dependency is the published n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

## Every full second-distance mask and exact propagation

For each star, enumerate every entire hull d-edge set of size at least12, including nonmaximal sets. Necessary constraints are the strict quadrilateral inequalities against D and other d-edges, diameter-cap proper-subchord rank lower bounds, and span9 subchord implications for inactive–inactive d-edges. Specifically, noncrossing disjoint d/D pairs require both diagonals to be diameters, and noncrossing disjoint d/d pairs require at least one diameter diagonal. Inactive–inactive d-edges cross every diameter, so each cap contains no D edge, has span at most9 and, at span9, forces both near-full span8 subchords to d.

Independent counts and grouped receipts are:

| Leaves at center0 | Full d-masks | Grouped visits | Residual chamber rows |
|---|---:|---:|---:|
|5,6,7|3007|4172|16|
|5,6,8|1630|3636|4|
|5,6,9|633|390|0|
|5,7,8|1461|2188|2|
|5,7,9|555|1146|72|
|6,7,8|3771|15654|1446|
|Total|11057|27186|1540|

The engine constructs91 unordered hull-pair variables. Precisely the star edges have rank9, each full d-mask rank8 and all others upper bound7. Missing global hull ranks remain allowed. Strict quadrilateral sums are propagated in all ten top-four-rank chambers together with SSS identities. Chamber walls lose no configuration, because strict inequalities persist under a sufficiently small order-preserving palette perturbation into an open chamber, keeping equal ranks equal.

Equal diagonals and an equal opposite-side pair identify a cyclic strict quadrilateral by SSS. Circle blocks merge only across three distinct hull vertices; blocks of at least10 are excluded by the pinned counterexample circle theorem, not by a general ban on circular geometry.

Grouped propagation fixes mask intersections, permits their unions, removes unsupported masks and retains both sides of every split. Surviving singleton masks are recorded as unresolved. The1540 chamber rows give514 distinct exact terminal masks, all reconstructed and compared to the frozen inputs.

## Complete terminal and retry coverage

The terminal engine fixes each entire d-mask, branches over all remaining lower-rank choices and treats both full unexcluded words and node-limit exits as unresolved. At a2000-node-per-chamber limit, the514 masks use195,936 visits and513 close completely. The only unresolved mask is `terminals/u129-mask179.json`, in the star with leaves6,7,8, with budget exits in chambers0 and1. That exact input is retained and reconstructed by the verifier.

A20,000-node-per-chamber retry closes this mask in all ten chambers in8118 visits. Reversing the rank-value order reproduces the same195,936-visit initial ledger and the same single cutoff, then closes it in8118 visits. Hence all5140 terminal mask/chamber cases are covered by exact complete closures in both orders. The traversals share their geometric engine; independent implementations are used for the graph/mask census.

No intermediate cutoff, unexcluded full word or unresolved type is counted as an exclusion.

## Portable replay and scope

Run `python3 verify.py`. It regenerates the182-type census and exact six-star selection, compares the independent JavaScript counts, regenerates all11,057 masks, replays grouped searches, reconstructs514 terminal inputs, and exactly reproduces both initial terminal traversals and both single-mask retries. Only Python's standard library and Node.js are needed.

Lossless compressed UTF-8 JSON and JSON-line receipts are decoded with the standard `gzip` module. At most3771 masks are held at once here, below the explicit300,000-mask guard. Node processes use512MB heap limits. Temporary residual and terminal inputs are cleaned automatically; no large mask expansion is written to disk.

This is an exact classical computational proof, not a Lean formalization. It proves only the stated three-edge diameter-star sector at n19,h14 with exactly nine distances.

Portable transport stores the original gzip ledgers as Base64 text, with hash checks in the verifier.
