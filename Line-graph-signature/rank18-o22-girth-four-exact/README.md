# Rank 18: complete ordinary-order-22 exact-girth-four matching theorem

**Theorem.** Let \(K\) be a connected bridgeless simple cubic graph on 22 vertices of exact girth four. Subdivide any six distinct edges once. The resulting graph has an eight-edge matching whose induced graph on its 16 endpoints is a forest. This closes the order-22 exact-girth-four lane in the rank-18 short-seed reduction. It does not address girth three or claim the unrestricted rank-18 maximum.

## Connection to the exact seed catalogue

The [rank-18 short-seed and small-cut refinement](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), the [order-22 two-edge-cut theorem](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md), and the [9+13](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) and [11+11](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) three-edge-cut theorems certify the cut cases for arbitrary six marks. In a cubic graph a three-edge-cut side has odd order; a three-vertex side is a triangle, impossible here. The small nontrivial sides of orders five and seven are already covered. Thus among unresolved seeds no cut of size below three or nontrivial size-three cut remains.

The exact [square/square and square/pentagon transfers](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/square-pentagon.md) and both square/hexagon transfers [for at least two common edges](https://github.com/blakestone-x/math/blob/cd5a7a683766761f37ac9b651fbbd7b16951b7ab/Line-graph-signature/rank18-o22-square-hexagon-two-edge/README.md) and [for one common edge](https://github.com/blakestone-x/math/blob/78ce45889cda6eae317b60fd8acbdd0ebf8d07c5/Line-graph-signature/rank18-o22-square-hexagon-one-edge/README.md) cover arbitrary marks on their stated motifs after the cuts. Hence every square of any truly unresolved seed is disjoint from every distinct cycle of length four, five or six. Proofs of those exclusions are prior theorems, not unverified filters used to skip masks.

The [independently audited exact structural catalogue](https://github.com/blakestone-x/math/blob/87abbedf5362024b93a3964044406013f8e2dc97/Line-graph-signature/rank18-o22-square-rooted-classification/README.md) then proves that every remaining seed is isomorphic to one of its 2,504 unrooted representatives. Moving marks through a seed isomorphism also moves their subdivided vertices and acyclic matchings. It therefore suffices to handle every decoration of each of those representatives. No probabilistic or heuristic graph-isomorphism test is needed in this closeout.

## Transfer partition of all raw markings

Use the admission predicates from the [mark measurement](https://github.com/blakestone-x/math/blob/67971ac112258d2308502dcfeae8c78e4615bb7f/Line-graph-signature/rank18-o22-square-rooted-classification/residual-mark-measurement.md), with the same profile geometry and proved local patterns. The [fixed-48 witness pilot](https://github.com/blakestone-x/math/blob/33dd286edec75fafeb57ce646dca65929a9425ea/Line-graph-signature/rank18-o22-square-rooted-classification/fixed-48-witnesses.md) already checked every admitted marking on the first index in each block defined below. This full replay rechecks those indices as well.

* For each clean square, internal marked links and pairs of opposite marked spokes are covered by the [verified square profiles](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md).
* For each clean pentagon, [the proved transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) covers two internal marks or an internal marked edge and a marked spoke at its first endpoint, second endpoint, or position \(i+3\). Only the local clean port geometry enters this transfer, as in the [rank-18 order-20 girth-four application](https://github.com/blakestone-x/math/blob/34b171f493b32af20ca5dc1423530048d7c853e9/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-four.md).
* For each proved-clean induced hexagon, use the [171 six-port patterns](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the [four-through-six exact internal mark theorem](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The internal pattern must match exactly, while any certified subset of the marked spokes may be modeled (the others remain exterior units). The six-port pattern gets reporting priority if some cycle also passes the pure four-through-six rule.
* Any remaining mark is audited by a freshly reconstructed direct eight-edge matching.

Every local application checks that the cycle is induced, exterior endpoints are distinct, and the exterior is connected. The program reconstructs exact motif edge/spoke indices for both mixed and pure masks. No theorem for unclean hexagons is invoked in this census.

| Stage, in priority order | Six-edge masks |
| --- | ---: |
| Raw on all 2,504 types | 2,773,350,272 |
| After square transfers | 1,011,920,865 |
| After clean-pentagon transfers | 153,500,894 |
| Discharged within that remainder by old clean-hexagon patterns | 143,345,802 |
| Discharged additionally by pure four-through-six hexagon rule | 100,124 |
| **Remaining; every one has a direct witness** | **10,054,968** |

Thus all raw markings are either covered by a proved local theorem or directly witnessed, with no logically unclassified remainder.

## Separate manifest and witness stages

The predeclared block boundaries are \(b_i=\lfloor2504i/48\rfloor\), for \(i=0,\ldots,48\). For each \(i<48\), the stage processes every index in \([b_i,b_{i+1})\) exactly once. These are 48 disjoint contiguous blocks, each of size 52 or 53, exhausting IDs 0 through 2,503. The independently certified 48 pilot indices are precisely the block starts. The supplied pilot rows include the two priority hexagon counts as well as the final admitted count; the new runner requires exact equality at every block start.

**Manifest mode, no matching search:** construct the allowed-edge and pair-conflict graph from the square and pentagon rules. Count its fixed-size independent sets by disjoint branches omitting a pivot or taking it and deleting its conflict neighbors, with an exact binomial base case. Enumerate every admitted square/pentagon mark exactly once by increasing included-edge index. Its seed count must equal the independent dynamic count. The two exact hexagon classifiers use the already verified rule tables, and retain their own separate counts. Use an independent edge-rooted literal cycle search (delete the least numbered cycle edge and find its return path), clean-port geometry, and raw \(\binom{33}{6}\)-mask traversal with direct rule logic on the first graph of each block and the last graph of blocks \(0,8,16,24,32,40\). Across those **54** graphs the literal audit processes **59,808,672** raw masks. Every independently audited seed agrees on all five filter totals. The manifest contains one count record per block in a compact TSV, plus the digest of its regenerated per-type transcript; the runner checks the known aggregate square and pentagon counts.

**Witness mode:** before matching, require all 48 count manifests and their exact index, reparse and verify the block boundaries/type order, and recompute the same admission filter for every type. Per-type priority counts must exactly match the count-mode manifest. Every admitted mark goes to the inherited deterministic matching builder. The finite fallback uses exhaustive increasing-edge search up to its cap, but was never needed. For every returned set of eight matching edges, independently reconstruct the actual subdivided graph from the original links and the six selected positions in its 33-bit marking mask, check that the edges are genuine and share no endpoints, then flood-fill the full graph induced on the 16 selected endpoints. A simple undirected graph on 16 vertices with \(c\) components is a forest exactly when its edge count is \(16-c\); all induced adjacencies, not just matching edges, are counted. The first admitted witness on each type and fixed dispersed additional witnesses also receive a direct literal-edge union-find audit; there are 4,938 of those checks. No checksum replaces a local forest audit.

The actual full run checked **10,054,968** direct witnesses, using 10,109,140 greedy trials and 239,847,159 edge-step checks. There was **zero fallback and zero exact-search nodes**. Each finished block transcript carries its own deterministic witness digest and SHA-256 in the index. A cap or an unwitnessed mark causes immediate failure and does not create a completed output for that block. Neither such event occurred. The maximum observed block loads were 7,830,510 post-pentagon visits and 406,836 admitted direct masks.

## Digest-bound replay

Regenerate `square-unrooted-final.txt` from the pinned structural classification; use the pinned fixed-48 witness stdout as `square-g4-48-final.log`. The runner checks both input file digests. A new empty run directory is required; completed per-block transcripts are not overwritten.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_square_g4_fixed_blocks.cpp -o verify_square_g4_fixed_blocks
python3 run_square_g4_fixed_blocks.py count ./verify_square_g4_fixed_blocks square-unrooted-final.txt square-g4-48-final.log replay
sha256sum replay/blocks-count.tsv
python3 run_square_g4_fixed_blocks.py witness ./verify_square_g4_fixed_blocks square-unrooted-final.txt square-g4-48-final.log replay
sha256sum replay/blocks-witness.tsv
~~~

~~~text
ea91c4147b857f50d9c58fab39cd50f196f32bd877d7a81bdf99bab4e5eed3de  square-unrooted-final.txt
99ddb722dad198c854f812e598ea4942f5376e7d28fec5ac4e037704dcf4790b  square-g4-48-final.log
fc0e8d7d6efba44ee8da5b3eff9ed9e44197463d796b4591d7e5eabca713be0d  verify_square_g4_fixed_blocks.cpp
7ac36a8a64c97a1a3428cd8ccd1e895c0387558554ea1bde340c6f9452c5deab  run_square_g4_fixed_blocks.py
686d4be19bff33f7cd33054d4e0b92a854d7edcbdb5166cad29bcfe591834314  replay/blocks-count.tsv
5ef7134f455a350132a8375f4fd68904f98f003fedc01ee6b397533b53119b67  replay/blocks-witness.tsv
~~~

All runs were sequential, one worker per block. The authoring full count took 6.55 wall seconds and full witness replay 15.63 wall seconds. The runner uses 100,000 KiB address space, 25 CPU seconds and 35 wall seconds per block; it caps each 48-block stage at 120 wall seconds. The C++ engine also caps each block at 23,331,660 post-pentagon visits, two million direct marks, two million fallback nodes, and at most two literal fixed-weight seed audits. Archive the compact TSV indexes and regenerate the individual transcripts from the bound source and inputs.

Together with the already proved [girth-five](https://github.com/blakestone-x/math/blob/b84d0c3957c7619e683de41640e53d70dde6d119/Line-graph-signature/rank18-o22-girth-five-exact/README.md) and [girth-at-least-six](https://github.com/blakestone-x/math/blob/8f52e780b26004858354cec3df4cd099a64642bb/Line-graph-signature/rank-eighteen-ordinary-twenty-two-girth-six.md) lanes, this covers the triangle-free ordinary-order-22 short seeds. The triangle-containing lane and unrestricted rank 18 are not asserted here.
