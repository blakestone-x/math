# Rank 18: complete ordinary-order-22 three-triangle theorem

**Theorem.** Let \(K\) be a connected bridgeless simple cubic graph on 22 vertices with exactly three triangles. Subdivide any six distinct edges once. The resulting graph has an eight-edge matching whose endpoints induce a forest. This closes the complete three-triangle lane at ordinary order 22. It does not close the one- or two-triangle lanes, or the unrestricted rank-18 maximum.

## Exact prior structural reduction

The [full structural contraction census and its direct 64-type pilot](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md) give the exact residual catalogue of **112,703** expansion types before local marking filters. Its proof, not an assumption about typical cubic graphs, covers every case that fails the structural filters: the [order-22 two-cut theorem](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) and [rank-18 triangle profiles](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) reduce to 3-edge-connected seeds with three disjoint nonadjacent triangles and no mark on any of their edges or spokes. Contracting them gives an independent triple in a simple cubic core of order 16. Any core nontrivial three-edge cut would lift to a 5-, 7-, 9- or 11-ordinary-vertex smaller shore; the [small-side profiles](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and the [9+13](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) and [11+11](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) results cover all of those splits **with triangles allowed in the ambient seed**. The triangle-free order-20 nine-side shortcut is not used.

Thus all remaining cores are cyclically four-edge-connected, hence triangle-free, and the exact independent triple is intrinsic upon expansion. The [pinned census](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md) independently rechecks reversal of contraction on every emitted representative and quotients independent triples by the exact core automorphisms. The three triangles forbid exactly 18 distinct links in each 33-link seed. The 15 links left give exactly \(\binom{15}{6}=5{,}005\) raw masks per representative. Transport through isomorphism moves both marks and witnesses, so it suffices to test the canonical representatives.

## Proven marking dispositions on all 112,703 types

The following predicates preserve the geometry and rule boundaries from the pinned census/pilot; no new exclusion is assumed.

1. The [square profile](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) covers any marked interior square edge or marked opposite exterior spoke pair. A square chord would make overlapping triangles; shared exterior endpoints would give a forbidden five-side cut. With four distinct spokes and 3-edge-connectivity the exterior is connected. All port conditions are checked by the replay.
2. The [clean pentagon profile](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) covers two interior marks or a certified mixed interior/spoke pair. Only induced pentagons with distinct exterior endpoints and connected exterior are used, just as in the [existing order-20 triangle-seed application](https://github.com/blakestone-x/math/blob/c9b48bdace17ebfce60d23ec8e1a850a71b2f84f/Line-graph-signature/rank-eighteen-ordinary-twenty-three-triangles.md). No transfer is assumed at a pentagon which fails a port check.
3. For an explicitly induced, clean six-port hexagon, use the [171 approved masks](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the separate [four-through-six internal mark theorem](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). Both exact local theorems permit triangles elsewhere. The interior mask must match exactly, while a subset of the marked spokes can be modeled since the omitted spoke units may stay outside. Reporting priority goes to the older table if at least one clean hexagon supplies that transfer. Missing geometrical hypotheses mean no transfer is applied there.
4. Every remaining mask is witnessed directly, with fresh induced-forest verification.

| Stage across 112,703 types | Exact masks |
| --- | ---: |
| Raw | 564,078,515 |
| After square rules | 245,394,465 |
| After clean pentagon rules | 68,165,509 |
| Discharged from that remainder by the earlier clean-hexagon chart | 50,800,842 |
| Discharged additionally by the pure four-through-six rule | 5,086,260 |
| **Directly audited witnesses on all remaining masks** | **12,278,407** |

## Separate manifest and witness stages

The predeclared boundaries are \(b_i=\lfloor112703i/64\rfloor\) for \(0\le i\le64\). Exactly those 64 half-open intervals \([b_i,b_{i+1})\) are replayed; they are disjoint, contiguous, and exhaust the catalogue. Each interval has 1,760 or 1,761 types. The previously independently reproduced pilot types are exactly the 64 block starts. All five admission counts, including the two priority classes of hexagon discharge, must agree with the pinned pilot on each of those first types.

The **count mode** uses exact disjoint include/exclude counting for the square/pentagon conflict graph, then enumerates each allowed six-mark independent set in strictly increasing selected-index order to apply the hexagon rules. For each type those two independent methods must give the same post-pentagon total. The resulting counts per type bind both number and disposition of the marks which the witness mode will recheck. At the first type of every block and the last type of blocks \(0,8,\ldots,56\), independently enumerate cycles by their least-numbered deleted edge and all allowable return paths. Compare to the principal vertex-rooted implementation, rederive exterior geometry independently, then test all fixed-weight marks on the 15 eligible links using direct pair tests and literal membership among the 171 hexagon patterns (not the accelerated admission table). These **72** spread literal audits cover **360,360** exact raw decorations and agree throughout.

The **witness mode** first requires every completed count block and its index, verifies type order and all input digests, and recomputes the same mark partition on each type. Every per-type disposition is compared to the exact count transcript; only then is the block reported complete. Every directly admitted mark is checked by independently rebuilding the unit graph from the seed, certifying eight actual matching edges with 16 different endpoints, counting every induced adjacency among those 16, and flood-filling their connected components. A simple graph on 16 vertices with \(c\) components is acyclic exactly when its edge count is \(16-c\). At the first successful witness of each active type and at additional fixed dispersed indices, use a second literal-edge union-find audit. There are 89,383 such independent DSU checks. The finite exact fallback is capped; none was needed. The complete run makes 12,279,804 greedy trials and 278,918,437 candidate steps. A cap, unwitnessed mask, or mismatching input keeps the current block partial and halts; no such event occurred in the completed run.

The observed largest block contains 2,743,395 post-pentagon masks and 313,945 directly admitted masks. The per-block caps are 8,813,805 transfer visits, 1,500,000 direct witnesses, 2,000,000 exact fallback nodes, two literal raw seed audits, and 2,000,000 marking-DP calls. Work is sequential. Each child is capped at 100,000 KiB, 25 CPU seconds, and 35 wall seconds (30 internal); the complete stage has a 120-wall-second deadline. The authoring count and witness stages took 5.054 s and 17.790 s respectively.

## Digest-bound replay

Regenerate `o22-t3-census-final.txt` with the [pinned exact census](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md), and obtain or regenerate the pinned `o22-t3-witness-final.txt` there. The replay tool independently checks both input hashes. Use an empty run directory; completed block transcripts are never overwritten. The two compact TSV indexes contain a SHA-256 for every individual per-type block transcript, plus the sequence digest for its direct witnesses. The bulky transcripts are reproducible.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t3_fixed_blocks.cpp -o verify_o22_t3_fixed_blocks
python3 run_o22_t3_fixed_blocks.py count ./verify_o22_t3_fixed_blocks o22-t3-census-final.txt o22-t3-witness-final.txt replay
sha256sum replay/blocks-count.tsv
python3 run_o22_t3_fixed_blocks.py witness ./verify_o22_t3_fixed_blocks o22-t3-census-final.txt o22-t3-witness-final.txt replay
sha256sum replay/blocks-witness.tsv
~~~

~~~text
2da3b1202fd870e70842961b116e09937ea9398bfbfb71f7bfe1b4bdba3c4baa  o22-t3-census-final.txt
00d15e384bda3e99a759b16a980e9fec57cf2b44a2e71549c06a32ebfac82b1e  o22-t3-witness-final.txt
bbe8141389b83a429352abea093d6b53c5e3335bbf2349f49d3dc4fcfeef8ab6  verify_o22_t3_fixed_blocks.cpp
e6271224bbe6d98624dfa9054f220a56faad37c1097439a5465c9f4c693b3988  run_o22_t3_fixed_blocks.py
77191a8441cf105d4fe92797661ccd3ab64821f03cdfc682614ed419cdaafe9a  replay/blocks-count.tsv
634c8318f9cac7d2333da0a0088aa74573bcdfdb65c5d737b73e8fa77b903e67  replay/blocks-witness.tsv
~~~

The masks removed by exact local theorems and the direct audited cases partition the whole admitted domain. Combined with the [maximal four-triangle theorem](https://github.com/blakestone-x/math/blob/4c4b8c91ecb9e7c094852aeecb33fde6fbe7c982/Line-graph-signature/rank18-o22-four-triangles/README.md), the residual triangle-containing order-22 short seeds have one or two triangles. No solution for them is claimed here.
