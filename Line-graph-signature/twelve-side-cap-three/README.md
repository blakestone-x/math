# Twelve-vertex two-edge-cut shore with three internal marks

**Local theorem.** For a twelve-ordinary-vertex shore of a two-edge cut in a connected simple bridgeless cubic seed, with exactly three distinct once-subdivided internal links, replacing the marked shore by a seven-unit path decreases fictitious rank by two. Every acyclic matching of the replaced unit graph lifts back with at least one extra edge. The result counts only internal marks, allows marked cut links, and imposes no girth or other-side mark restriction. Together with the old cap-two result it is a portable cap-three certificate. Its new use here is in the rank-22 cut frontier, not a new unrestricted-rank statement.

## Module geometry and lift

Removing the two cut edges in a connected bridgeless graph leaves exactly two components, because three components would make a deleted edge a bridge. Each pair of same-side cut endpoints consists of distinct vertices: if the two cut edges met at a vertex, its third edge would bridge off the rest of the shore. On the chosen shore add the completion link joining its two cut endpoints. This cubic multigraph is connected and bridgeless, since an old internal bridge necessarily separates the two cut endpoints and so lies on a cycle with the new edge. The completion edge is the only possible new parallel occurrence. In the old exact order-12 catalogue, delete the corresponding occurrence to obtain the simple twelve-vertex side with 17 links.

Include the two first exterior vertices as the boundary ports; if a crossing link is subdivided the corresponding port is the crossing unit, which belongs to the exterior. The marked original interior has fifteen vertices and twenty links, ordinary cycle rank six. Replace its interior by a path with seven fresh degree-two vertices and the same pair of ports. The exterior is connected and the two ports are distinct, so the new route is simple; every new edge lies on an exterior-completed cycle. Every exterior edge has an old cycle; if it met the deleted shore it crossed at both ports and can instead use the new route. Thus the replacement is connected and bridgeless, and its degrees at the ports are unchanged. The order falls by eight and ordinary cycle rank by six; fictitious rank r=|V|-c+2 falls by two.

For an exterior matching, fix its occupied port mask X. A local profile gives the maximal size of a matching inducing a forest on the selected local endpoints plus X, indexed by its own occupied port mask Y disjoint from X and a flag C indicating a selected local connection between the ports. The verified comparison for each feasible replacement cell is an original cell with the same X, a subset of Y, flag at most C, and at least one extra matching edge. Keep the exterior matching. The subset condition can only remove selected exterior ports; no edge conflict occurs and the exterior induced forest stays a forest. Its union with the restored local forest could have a cycle only if both pieces join the same two ports. Since no new port connection is introduced, that is impossible. Thus the claimed lift applies to every smaller acyclic matching of the replacement.

## Exact domain, audit, and results

The [previous exact cap-two theorem](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) describes the authenticated original catalogue generation. There are 365 connected bridgeless cubic completion isotypes: 81 simple seeds contribute all 18 deleted occurrences, 105 one-double-pair seeds contribute two each, and 179 contribute none. The exact row order is the catalogue's original seed order followed by its original link occurrence order. Hence 1,668 roots, each with binom(17,3)=680 marked local modes. Completion maps any real shore to one of these roots up to relabeling and possibly interchange of the two ports, harmless because every external state is checked.

The four predeclared pilot IDs 0,417,834,1251 were already tested, 2,720 modes; their exact input-row bytes and earlier result SHA are authenticated before physically removing those IDs from the workers. The remaining 1,664 IDs in original sorted order are partitioned into 416 disjoint fixed blocks of four roots, with exactly 2,720 modes per block. This is a gap-free identity partition, not an estimate or catalogue sample. No lower mark weight or pilot root is rerun in the continuation.

The new checks preserve the pilot mechanics: exhaustive first-available matching traversal with endpoint-mask deduplication and literal flood-fill forest components; a separately implemented reverse matching traversal and literal-edge DSU for every exterior mask. The two programs compare all 32 cell maxima and two independent versions of the gain predicate. The first, middle and last mask in each root's exact ascending fixed-weight order separately enumerate endpoint subsets by exact perfect-matching recurrence and then literal DSU. The q7 path itself is evaluated by all three methods in every block. On a local negative comparison the process stops and saves the rooted input, literal marked links, threshold and full profile; such a failure would not alone be a whole-graph counterexample.

All 416 continuation blocks passed. The 1,664 retained roots give **1,131,520** q7 passes, 1,131,520 full literal DSU comparisons and 4,992 separate endpoint-perfect audits. The minimum gain was one (189 retained roots have minimum one and 1,475 have minimum two). The continuation fold is `b3ee90b32abd0a4d`. The first 148 blocks were reused from an earlier clean interrupt, after revalidating the saved receipt and input bytes, without rerunning their modes. The completed run owns the whole 416-block complement. With four read-only pilot roots, the full exact-three theorem has **1,134,240** exact profiles/full DSU comparisons and **5,004** extra endpoint checks across all 1,668 roots. The canonical `frozen-results/aggregate.txt` has SHA-256 `f4633272833a836a18d1ea46b3107bdfbee57bd5eb57fe4b11b3938181501467` and binds eight disjoint index sections; a separate read-only pass verified all 416 input, raw and canonical receipt hashes plus the exact retained ID list.

## Rank-22 use and modest scope

The [constructive verified rank-20 unit theorem](https://github.com/blakestone-x/math/blob/1417210de10b8f9a16f3f58aa767506ac1e1cd66/Line-graph-signature/rank-twenty-exact-max.md) gives nine edges on the rank-20 replacement, so the local lift gives ten at rank 22. This is using the matching-valued bridge-free unit proof, not reversing the scalar signature bound. The older cap-two theorem gives the same rank drop and gain for all smaller local weights (256,872 modes, no fallback).

- At rank 22 and O22 there are ten marks. On a 10+12 cut the [ten-side cap-five proof](https://github.com/blakestone-x/math/blob/1417210de10b8f9a16f3f58aa767506ac1e1cd66/Line-graph-signature/rank20-o22-cap5/README.md) and this twelve-side cap-three give a witness if s10<=5 or s12<=3. The only remaining allocation under these particular caps is (s10,s12,cut marks)=(6,4,0); this theorem makes no assertion about that allocation.
- At rank 22 and O26 there are eight marks. In a 12+14 cut, the branch s12<=3 is covered; s12>=4 implies s14<=4. In the O24 12+12 split (nine total marks) it covers cases with either shore <=3; the residual triples under these caps are (4,4,1), (4,5,0), and (5,4,0).
- At rank 20 it gives a standalone local alternative for every O24 12+12 cut and for the s12<=3 branch of O26 12+14. Those rank-20 families were already closed by the [temporary-path argument](https://github.com/blakestone-x/math/blob/1417210de10b8f9a16f3f58aa767506ac1e1cd66/Line-graph-signature/rank20-last-two-edge-cuts.md); the present calculation is not needed for that published theorem.

This certificate is a portable local theorem. The full rank-22 result was later proved independently of these 12-side checks, using [the shortest-cycle and short-shore proof](../rank-twenty-two-exact-max.md); the local bounds here are alternatives, not remaining rank-22 gaps.

## Replay and SHA pins

```sh
python3 -B freeze_twelve_cap3_full.py \
  seed12.txt \
  pilot/frozen-results/roots.txt \
  pilot/frozen-results/aggregate.txt fresh-inputs
python3 -B run_twelve_cap3_full.py verify_twelve_cap3_full.cpp fresh-inputs fresh-results --jobs 4
cmp fresh-results/aggregate.txt frozen-results/aggregate.txt
```

Use fresh output paths and keep assertions enabled. The runner allows one to four workers in disjoint bounded waves; each process is limited to 180 MiB address space, 40 CPU seconds, 50 wall seconds and a 38-second internal deadline. It starts no next wave until all participants of the current one pass. It validates exact root quotas and path states and atomically stores raw per-block receipts plus individually hash-committed canonical lines. Use `--resume` only after a clean external interruption, to validate and reuse already saved results without rerunning them. A filesystem lock forbids a concurrent writer on the same results path; limit/discrepancy logs stop the run. Eight small index sections bind every input and raw receipt digest.

| Artifact | SHA-256 |
|---|---|
| catalogue seed12.txt | `5072590993ab7e17da0056845cc3830ca372768d5eb82aaf7b3fea11871d1197` |
| old four explicit root rows | `97f7774c75dc7640870a04639dbeb24ff7d24346a8e7af94de31633ebfc7e658` |
| old four-root receipt | `fc0aee32841937c11df9fd0a9fd9ae85e6ecb71becbfca98637eee3737a1db07` |
| freezer | `44c9dcc6ffc5a59cd9ba2fc349a2e2dd16f0b72ba24bbf5b4679a6975a81ba66` |
| C++ checker | `7e50e138b07d507b335f9cbfbb46cf0ef76fc97f49fd95869118c85d46138e8b` |
| run wrapper | `7a4fecef219ebf03faf83a02ef8e72c291f0877871fba7c5c78f8ccfb2a65672` |
| input plan | `a5b55e9e9fbde0bc4b5ac6e7f3ca39b0f1ed721eccfbcfa01a29c2a209211c2f` |
| retained-root row stream | `e36a193f813b4fcebc9ad442cec08a6e379d4499da0a506c41814c9100c1a514` |
| aggregate receipt | `f4633272833a836a18d1ea46b3107bdfbee57bd5eb57fe4b11b3938181501467` |
