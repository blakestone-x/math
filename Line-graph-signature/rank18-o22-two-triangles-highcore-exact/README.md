# Rank 18: complete two-triangle slice with a girth-at-least-five contracted core

**Theorem.** In the ordinary-order-22 two-triangle lane, every residual seed whose contracted core has girth at least five admits an eight-edge acyclic matching after any six allowed subdivisions. More explicitly, take a simple cyclically four-edge-connected cubic core on 18 vertices of girth at least five and a distinguished independent pair. Expand that pair into two nonadjacent triangles, and mark any six edges off both triangles and their spokes. Subdivide the marked edges once. The resulting graph has an eight-edge matching whose endpoints induce a forest. The expanded seed itself is of girth **three**. The exactly-girth-four **core** slice is not included, and neither is the one-triangle lane or the unrestricted rank-18 maximum.

## Exact prior domain

The [published high-core structural census and fixed 32-type pilot](https://github.com/blakestone-x/math/blob/f02307b5fa6238c77a49f0c349fb5c3f135d818c/Line-graph-signature/rank18-o22-two-triangles-highcore/README.md) establish the requisite reduction and the exact **42,122** isotypes in this restricted core slice. The earlier [order-22 two-edge-cut result](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) and [marked/adjacent triangle transfers](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) establish the sterile independent-pair setting. The [small-side ports](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [9+13](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) and [11+11](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) certificates apply with triangles allowed and exclude the lifted nontrivial three-cuts of the contracted core. The triangle-free nine-side shortcut is not used. Contracting and expanding identify core/pair types exactly with expanded seed types; the two triangle boundaries and triangle interiors forbid 12 links and leave exactly 21 eligible edges per expanded seed.

In this slice, any nondesignated cycle of the expansion contracts to a simple core cycle, shorter if the cycle meets an expanded triangle. It follows that the expansion has no square and every pentagon avoids both triangles, hence is induced with distinct outside neighbors; connectedness of the pentagon exterior follows from 3-edge-connectivity and five boundary links. The theorem below closes the whole structural list, rather than extrapolating its prior 32-type witness sample. The proof does not enumerate or infer anything about the exactly-girth-four core class.

## Proved transfer and direct match partition

For each exact expansion, check each local geometry before applying an established predicate:

* Use the [clean pentagon profile](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), which is valid in [triangle-containing seeds with those port hypotheses](https://github.com/blakestone-x/math/blob/c9b48bdace17ebfce60d23ec8e1a850a71b2f84f/Line-graph-signature/rank-eighteen-ordinary-twenty-three-triangles.md). It accepts two marked interior links, or a certified mixed pair consisting of a marked internal pentagon link and a spoke at its start, end, or position \(i+3\). The replay checks every found pentagon is induced, has distinct exterior endpoints, and has connected exterior.
* At geometrically clean induced hexagons use the [171 exact six-port masks](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the separate [four-through-six internal mark theorem](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). Only a connected exterior and distinct exterior ports and induced hexagon are accepted, with no assumption about triangles elsewhere. The chart tests the entire internal mark mask and permits any certified subset of marked spokes, moving omitted marked units to the exterior. If the older chart certifies any clean hexagon on the marking, record it in that priority class, otherwise record the four-through-six case when available.
* Every remaining mask receives a direct audited witness.

| Stage across all 42,122 high-core types | Exact masks |
| --- | ---: |
| All raw six-edge choices | 2,285,708,208 |
| After clean pentagons (no square filters needed) | 252,188,157 |
| Discharged from that remainder by older hexagon chart | 241,169,940 |
| Discharged additionally by pure four-through-six | 1,964,247 |
| **Admitted and directly witnessed** | **9,053,970** |

The post-pentagon masks span 41,639 active types; 40,689 types receive a direct witness. At all other types the relevant earlier proved transfers already cover every mask. The partition is exhaustive.

## Independent mark and witness stages, with exact caps

The fixed block boundaries are \(b_i=\lfloor42122i/32\rfloor\), \(0\le i\le32\). The 32 disjoint half-open intervals are 1,316 or 1,317 types apiece and cover all IDs. Their first IDs are the independently reproduced pilot types. Count and witness run only over these exact intervals.

The **mark-only executable contains no matching search**. For each type it counts the size-six independent sets of the pentagon pair-conflict graph by the exact binary recurrence branching on omitting or selecting a pivot, with the binomial base case. Since the graphs are square-free it returns the raw count without a separate edgeless square recurrence. It enumerates just the post-pentagon candidates in increasing selected-index order and verifies that the actual number equals the independent DP total per seed. Classify those candidates by the exact local hexagon rules. The 32 starts must match all five pinned pilot dispositions. At every block start and at the last type of blocks \(0,8,16,24\), use independent edge-rooted literal cycle and boundary enumeration and direct rule membership on each allowable raw mask. These **36** spread audits comprise **1,953,504** literal raw mask checks, and all agree. The complete manifest sees 3,069,114 DP calls; this is the earlier pilot program's global DP total minus one edgeless count per square-free seed. It sees exactly 252,188,157 actual post-pentagon candidates, never the larger raw domain.

The **witness executable** is separate. The runner first checks the SHA-256 of the entire frozen compact count index, verifies each regenerated per-type block transcript against its indexed hash, verifies the two input hashes again, then admits the bounded workload. Recompute every admission predicate in the same geometry and priority order. Require all counts for each type to match its exact count record. Every admitted mark has a direct witness: check eight genuine disjoint edges after subdividing the selected links and explicitly reconstruct the entire induced graph on the sixteen endpoints. An undirected simple graph on 16 vertices with \(c\) connected components is a forest if and only if its edge count is \(16-c\); the audit applies that test by fresh adjacency and flood-fill, not by trusting the search state. On the first admitted marking of each active type and periodically in each block, additionally rebuild a literal list of actual edges and use union-find. This gives 42,877 independent DSU checks. All **9,053,970** candidates pass, in 9,054,680 greedy trials, 197,045,175 steps, zero fallback and zero exact nodes. The exact fallback routine is bounded and unused.

The count-work caps are 71,465,688 post-pentagon visits in a block (1,317 times the raw type maximum), **12,000,000** marking-DP calls per block, with at most two raw audit types per block. Count mode is globally confined to the pinned 252,188,157 post-pentagon candidates. Witness mode has the stronger caps **29,214,754** post-pentagon visits and **480,936** direct witnesses per block (the measured maxima), further capped by the known exact per-type and per-block admitted counts. Its exhaustive fallback limit is 2,000,000 nodes per block. Both runners enforce 100,000 KiB, 25 CPU seconds and 35 wall seconds per process, and 120 wall seconds per stage; the C++ engines also have a 30-second deadline. A block attaining an unexpected limit or a mask without a witness halts and is not recorded complete. All 32 count blocks and all 32 witness blocks completed. Authoring replays took 7.849 s and 15.815 s wall respectively, sequentially.

## Digest-bound replay

Regenerate the exact expansion list with the [217 pinned census](https://github.com/blakestone-x/math/blob/f02307b5fa6238c77a49f0c349fb5c3f135d818c/Line-graph-signature/rank18-o22-two-triangles-highcore/README.md) and use its exact `o22-t2-high-witness-final.txt` pilot transcript. Use fresh output directories. The two compact indices carry complete SHA-256 records of all per-type transcripts; those larger transcripts need not be committed.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_highcore_blocks.cpp -o count_o22_t2_highcore_blocks
python3 run_t2_highcore_mark_blocks.py ./count_o22_t2_highcore_blocks o22-t2-high-census-final.txt o22-t2-high-witness-final.txt count-replay
sha256sum count-replay/blocks-count.tsv
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_highcore_blocks.cpp -o verify_o22_t2_highcore_blocks
python3 run_t2_highcore_witness_blocks.py ./verify_o22_t2_highcore_blocks o22-t2-high-census-final.txt o22-t2-high-witness-final.txt count-replay witness-replay
sha256sum witness-replay/blocks-witness.tsv
~~~

~~~text
ef1c9af32371c5d5cfa732f5969b28ed73d79bb57780a5f1e139356a01020bc0  o22-t2-high-census-final.txt
74dbb36dc971a8491d568e3e54f299ef410119b76d7cf28aa800e5c1e4f15152  o22-t2-high-witness-final.txt
087b8bdec60e12fdd19218e3fbc0fdf43e2fd911e94c5122799b805c1dcbd0dc  count_o22_t2_highcore_blocks.cpp
66908a957d79d479a5ef26d7182f4ffff83c41a28085ec389c15529434a4be5b  run_t2_highcore_mark_blocks.py
e46ab27461a7398969cc439ddaf69fce2b8e173163ec9aa45b56a095a682e876  verify_o22_t2_highcore_blocks.cpp
1bd8a4a89b33711449c9f09241ce9ec8f8a1b5fe4527b4153a4677258c983173  run_t2_highcore_witness_blocks.py
b19ac537a442eade1cb8b59cfa61656fa582a75a57a95784bc490d9a28ff9311  count-replay/blocks-count.tsv
b68e655175a0bbd6723d77c896baac2dea8b8d8b53103ae9ae394af9a2afc3dc  witness-replay/blocks-witness.tsv
~~~

Nothing in this replay generates the exactly-girth-four contracted-core catalogue. [The separate smoothing lemma](o18-cyclic4-smoothing-lemma.md) for a later all-core generation route is analytic and not evidence of any additional enumeration.
