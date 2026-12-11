# 253 exact h12 two-diameter masks excluded by a C9 cover witness

## Theorem and scope

None of the 253 distinct full second-distance masks in `cases.json` occurs in a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and precisely the two diameter edges recorded in that case. These are individual exact-mask exclusions in five separated matching types, not closure of any whole type.

Let D denote the diameter and d the second-largest distance. In each case the stored two-element set X covers both D-edges, with one endpoint from each. Delete X from the FULL nineteen-point set. Seventeen distinct points remain, all their distances at most d, with at most eight positive distances. The stored simple nine-cycle consists entirely of surviving length-d edges. Therefore d is the diameter of this seventeen-point set and its diameter graph contains C9. The population-free [same-diameter C9 saturation theorem](../diameter-c9-global-sharp-1064/theorem.md) bounds its size by twelve, a contradiction.

No strictness condition is imposed on the other eight surviving points. The nine original hull sites used by the cycle remain strictly convex, and the checker additionally verifies the cycle's star-step-four ordering among them. The older strictly-convex size-ten theorem would not suffice: only ten original hull vertices survive deletion of two endpoints. The global same-diameter theorem is the indispensable dependency.

## Raw mask census and provenance

Hull labels are cyclic 0 through 11; type numbers use the stored generic generator's fixed enumeration of 36 dihedral two-diameter types. The five types have pairwise nonadjacent active endpoints. A nonextreme site's d-neighbor A must be diameter-active. If B is A's unique diameter partner, strict convexity of A's closed radius-d disk forces that nonextreme point into the open hull ear at B. Ears at nonadjacent vertices are disjoint: the other ear's three vertices all lie in the hull with B removed. Hence each of the seven nonextreme sites has at most one d-neighbor, and there are at least 20−7=13 hull d-pairs. There are no nonextreme–nonextreme d-pairs, by the same strict disk argument at an inactive site. These necessary conditions motivate the full-mask census; the explicit cover/cycle contradiction itself does not depend on completeness of that census.

| Type | Diameter edges | Full raw masks | Analytic exclusions | Recorded scout-open exclusions |
|---|---|---:|---:|---:|
|30|05,27|9262|24|22|
|31|05,28|12250|37|37|
|32|05,29|11496|18|8|
|34|06,28|11067|98|98|
|35|06,39|15452|76|76|
|Total||59527|253|241|

Every case records its full actual edge list, raw census index, original diagnostic terminal label, deleted cover and cycle. The verifier regenerates all five full-mask lists, matches exact raw membership and rejects duplicate (type,raw-index) cases. The generator is byte-identical to the prior n12 generator used in the eight-witness packet and descends unchanged from audited 1043 sources, commit `50acbfbf42b788b7c373fa4258a0931eb25fcdfd`, `../n19-nine-h12-m1-steps34-1043/theorem.md`. This arbitrary-diameter-input generator is not restricted to mD=1.

## Exact overlap and bounded-scout bookkeeping

The previous eight U32 masks are retained literally in `prior-eight.json`: raw indices 821,1033,1042,1121,1148,1171,1172,1897, terminal labels 773,731,725,675,659,642,643,615. All eight are among these 253; there are 245 additional analytic mask exclusions relative to that earlier packet.

For reproducible diagnostic accounting, the packet also seals the original 200-node-per-chamber scout receipts and all 11848 terminal inputs as losslessly compressed files. The verifier reconciles exact one-to-one path coverage, input/receipt metadata and the membership of the 253 witnesses. The recorded scout had 6325 masks with all ten chambers closed and 5523 with at least one cutoff, using 4774332 visits. Of the 253 analytic masks, 12 had already been recorded rank-closed and 241 were recorded open. All earlier eight were open. Thus the additional analytic exclusions of scout-open masks are **233** beyond those eight. Removing all 241 leaves **5282 unresolved scout masks**.

This receipt reconciliation is not a fresh execution or independent verification of the rank solver, and the rank-closed counts are diagnostic records only. The theorem for all 253 masks is independently established by their explicit analytic witnesses. No cutoff is interpreted as a contradiction. No overall type completion, completeness of the scout frontier, or full nineteen-point theorem is claimed.

## Portable replay

Run `python3 verify.py` with Python 3 (standard library only). It freshly regenerates raw censuses, verifies all 253 exact covers/cycles, checks prior-eight overlap and reconciles the sealed diagnostic receipt sets. It does not rerun rank search or the upstream global C9 classification. All compressed files use ordinary gzip and can be independently decompressed. `manifest.json` records SHA-256 hashes and byte sizes of every supplied proof file. Classical exact proof, not a Lean formalization.

GitHub transport: the full case list and three diagnostic gzip files are stored as base64 chunks. The published verifier reconstructs each original byte stream, checks its source SHA-256, then applies the same raw-census and exact witness checks. The raw source wrapper and hashes are preserved as source-verify.py and source-manifest.json.
