# Rank 32: the complete 22-ordinary-vertex high-girth marking branch

**Theorem.** Let K be a connected bridgeless simple cubic graph on 22 vertices, of ordinary girth at least six. Subdivide any 20 distinct seed links exactly once. The resulting simple unit graph U has an acyclic matching of size 15, meaning that the subgraph induced by the 30 matched endpoints is a forest. No restriction on the decorated girth is imposed. This statement is the entire rank-32 O22 high-ordinary-girth branch, not an unrestricted rank-32 signature theorem.

The graph U has 42 vertices and 53 edges, so its unit parameter 2|V(U)|−|E(U)|+1 equals 32. Marked seed edges have one unit; a 33-bit mask has bit e set precisely when edge e in the pinned census row is *unmarked*. Its weight is 13. Edges and seed IDs are numbered from zero. All counts are for label-specific masks on one representative per ordinary isomorphism type; there is no automorphism quotient on markings.

## Reductions and census

The [complete ordinary order-22 girth-six census](https://github.com/blakestone-x/math/blob/2ab12238df21ff21891744fd33683850c64fa5ff/Line-graph-signature/rank20-o22-girth-six/README.md) yields 385 representatives. The exact edge dump used here has SHA-256 `62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f`. Two implementations found 4,665 seed–hexagon incidences. Each hexagon is induced, has six distinct outside neighbors, and has connected exterior. Both geometries check these conditions directly.

Use the constructive 14-edge conclusion in the simple bridgeless unit case of the [rank-30 proof](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank-thirty-exact-max.md), including its [chain and bundle reduction](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank30-reduction/README.md), rather than inferring a matching from the signature bound. In particular a rank-drop replacement is not required to have distinct marks on its compressed links.

* With four, five or six internal marks on a hexagon, use the [five-orbit clean hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The tree removes three vertices and four edges. Its verified local interface lifts the matching and gains one edge. Spoke marks are allowed and their units are kept outside.
* With no internal marks on a hexagon, use the [bare hexagon transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed). Its connected-exterior case replaces the ring by a link and four-port tree, removing four vertices and six edges. The certified transfer again gains one edge and permits arbitrary spoke marks.

Both replacements preserve simplicity, connectivity and bridgelessness under the hypotheses checked above and lower the unit parameter by two. Thus a marking not lifted by one of these two reductions has between three and five **unmarked** links on every hexagon.

## Complete residual proof

`count-all.js` traverses ordered first-selected-edge prefixes for lower deficits and first-rejected prefixes for upper violations. A complete assignment has exactly one such prefix in every branch. Prune when a cycle cannot hit its bound or the largest remaining incidence gains cannot meet the sum of lower deficits. When all bounds are guaranteed, count with a binomial coefficient. `mitm.cpp` independently enumerates connected six-vertex induced cycles and counts assignments by splitting the 33 mask bits into 17 high and 16 low bits. A cardinality bucket on the low half is filtered by exact per-cycle intersection bitsets for each high half. Both agree on the count for each of the 385 seeds.

There are 220,669,079,400 original labeled masks and 20,486,351 residual masks. The residual count is zero for 175 seeds. Every other residual has a positive certificate. The large seed 384 has four hexagons and 12,951,616 residual masks, partitioned by the top eight mask bits into 256 intervals of 512 high-half integers. `shard384-bnb.js` fixes the eight bits and independently counts each shard; `shard384-mitm.cpp` sums the split-half popcounts by those same intervals. The two 256-row ledgers agree byte-for-byte.

The small-seed artifacts contain explicit pairs; the medium and streaming artifacts encode 30 selected endpoints. Ordinary vertex IDs are 0–21; in the endpoint-mask certificates the unit on marked seed edge e has sparse ID 22+e. The independent checker `wave-audit.cpp` reconstructs literally the whole induced endpoint graph, including all adjacencies not used in a prospective matching. It counts edges E and components c, requires E+c=30, then repeatedly pairs a leaf with its only remaining neighbor. A leaf must be paired with that neighbor in any perfect matching; the verified series of 15 forced pairs is the matching itself. The checker also independently enumerates the applicable hexagons and verifies every unmarked mask lies in the required shard, is admissible, and is strictly increasing. Together with the independently verified cardinalities, these checks establish coverage, not just correctness of a sample. The constructor's bounded deterministic greedy trials are not used as the proof of any assertion about absent witnesses.

Final reconciliation covers all 385 seeds and verifies 20,486,351 residuals (307,295,265 matching pairs). The partition is 479 masks on 49 small positive seeds, 7,128 on seed 11, 7,527,128 across 159 other seeds, and 12,951,616 across all 256 shards of seed 384. No residual is untested.

## Reproduce selected rows

Run in this directory with `census.txt` copied from [the previous order-22 proof](../rank30-o22-complete/census.txt), the identical pinned edge dump. Use a Linux host, C++17, Python 3 and Node.js; no repository writes or network are needed. Failures must not be dropped. The two programs in each stream pipeline run concurrently; the supplied replay wrapper applies a 22-second per-row wall limit and bounds each child's CPU time and memory.

```bash
set -eu
set -o pipefail
cp ../rank30-o22-complete/census.txt .
g++ -std=c++17 -O3 wave-produce.cpp -o wave-produce
g++ -std=c++17 -O3 wave-audit.cpp -o wave-audit
g++ -std=c++17 -O3 stream.cpp -o stream
g++ -std=c++17 -O3 pilot_witness.cpp -o pilot_witness
g++ -std=c++17 -O3 pilot_audit.cpp -o pilot_audit

# Small, all 12 masks of seed 5: independent geometry, marking count, and leaf-pair audit.
python3 seed5_witness.py census.txt > regenerated-seed5.jsonl
diff -u seed5-witness.jsonl regenerated-seed5.jsonl
python3 seed5_audit.py census.txt regenerated-seed5.jsonl | diff -u seed5-audit.txt -

# Medium, all 7,128 masks of seed 11, reproduce the original endpoint certificate stream.
timeout 25s bash -o pipefail -c './stream census.txt 11 0 131072 | ./pilot_witness census.txt 11 7128 64' > regenerated-seed11.txt
printf '%s  %s\n' 67416803f8eb62ebccfef585b8ff580ca95f9fb39f70f1e8c2538588fd71df8d regenerated-seed11.txt | sha256sum -c -
timeout 25s ./pilot_audit census.txt 11 0 131072 7128 < regenerated-seed11.txt

# Seed 384: largest shard 148 (363,301 masks), then least shard above 100, shard 11 (244 masks).
python3 replay-stream-manifest.py census.txt full-stream-manifest.tsv wave-produce wave-audit 307 308
python3 replay-stream-manifest.py census.txt full-stream-manifest.tsv wave-produce wave-audit 170 171
```

For count replay, run `node count-all.js census.txt 385` and compare its id/hex/bad/count fields to `mitm.tsv`. Build `mitm.cpp` and independently regenerate the entire TSV; build `shard384-mitm.cpp` and run it on the same input to independently reproduce the result of `node shard384-bnb.js census.txt`. The branch-and-bound JSON includes timestamps, which are not part of its mathematical output. Per-row stream digests are reproducible; timing-bearing JSON receipt hashes are archival, not portable replay targets.

## Principal checksums

```text
62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f  census.txt
c7cd0b095bdd2f0069ab69fe287b4df555b37a8c43fb559e40835b86392e0fb6  mitm.tsv
ddb4342a2ef0e8feb73a9c17854dd75ebfa859bddb298e54560106a88f323c5e  shard384-bnb.tsv and shard384-mitm.tsv
531a95e4fac0c45244d080a95d4eb7df47d4f3a005bfa8ca5620627904a4d136  full-coverage.tsv
9151d68461468197d4324da0dfed460dcbd511957e58bd0745ff96b1876e6933  full-stream-manifest.tsv
98c1e980d0515de260da0d063160c63d3d7098ea862a37c6bc071532533fcf82  wave-produce.cpp
f85ac06f593137ca2aed0221a5df524ab15253e5996f68e0a5d9877b0369226c  wave-audit.cpp
f505f68a3a35e79bf0d20e1f49b2327ee5ecb64fad178d3aab5cda545f0fe6b2  replay-stream-manifest.py
```

## Independent reproduction and coverage index

In a separate replay, both complete alternative counting matrices (all 385 rows and all 256 shards of seed 384) matched the published ledgers byte-for-byte. Also replayed the complete small-endpoint audit (479 masks), the complete seed-11 audit (7,128), the heaviest nonsplit seed 382 (1,806,705), and two representative seed-384 shards (244 and 363,301). The larger replay receipt is in `independent-replay.txt` (SHA-256 `f7c323518fe67413b62c736ad478786367947f7aec4cf0f91c4ed00d92dc6a89`). The `check-coverage.py` script reconciles the complete compact ledger, including the small and separately streamed scopes. It does not replace the literal per-mark witness audit.

```sh
python3 small-audit.py census.txt small-witness.jsonl small-scope.txt | diff -u small-audit.txt -
python3 check-coverage.py
# Additional independent replay: the heaviest nonsplit seed.
python3 replay-stream-manifest.py census.txt full-stream-manifest.tsv wave-produce wave-audit 157 158
```
