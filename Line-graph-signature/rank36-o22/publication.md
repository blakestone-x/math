# Rank 36: complete high-girth ordinary order-22 branch

Let K be a simple connected bridgeless cubic ordinary graph on 22 vertices with ordinary girth at least six. Subdivide any 24 distinct links once. The resulting simple unit graph has a 17-edge acyclic matching: the induced subgraph on the 34 matched endpoints is a forest. This is the ordinary order-22 high-girth branch only, regardless of decorated girth. It does not establish an unrestricted rank-36 line-graph signature maximum.

There are 46 decorated vertices and 57 edges; the represented rank is 2(46)−57+1=36. A fixed-width seed mask has weight **9**, encoding the unmarked edges of the sorted 33-edge census row, not the subdivided edges. Work on one representative per ordinary isomorphism type, but do not identify different marking masks by automorphisms.

## Reductions and exact residual proof

The complete [385-representative ordinary order-22 census](https://github.com/blakestone-x/math/blob/2ab12238df21ff21891744fd33683850c64fa5ff/Line-graph-signature/rank20-o22-girth-six/README.md) is included under its canonical text SHA-256 `62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f`. The two exact incidence paths agree on the 4,665 seed–hexagon incidences, every one induced with distinct exterior ports and connected exterior. All 375 geometry rows previously detailed at rank34 also agree byte-for-byte.

The [at-least-four-mark clean hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) removes three vertices and four edges. The [bare hexagon transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) removes four vertices and six edges. Both preserve simplicity and bridgeless connectivity in the checked clean-port setting, work with arbitrary spoke subdivisions, and lower the represented rank by two while allowing the old graph to recover one more matching edge. Use the [constructive rank-34 upper route](https://github.com/blakestone-x/math/blob/ea093c62d4d71270a3aca80e7ecf2a8d46a1ffd9/Line-graph-signature/rank-thirty-four-exact-max.md) and its [structural reduction](https://github.com/blakestone-x/math/blob/ea093c62d4d71270a3aca80e7ecf2a8d46a1ffd9/Line-graph-signature/rank34-reduction/README.md) for a simple bridgeless unit graph, including replacement chains with more than one unit. The constructive matching bound, not its spectral consequence, is the premise of the lift. Therefore only masks with **three through five unmarked edges on each admissible hexagon** remain.

The first counting path branches on canonical earliest-included prefixes for a lower deficit and earliest-excluded prefixes for a threatened upper bound, using the maximum available total incidence gain as a lower-deficit prune. Once all constraints are already guaranteed, count a binomial completion without enumerating marks. The second path instead enumerates induced six-vertex subsets and intersects cardinality buckets of split 17/16-bit masks. They agree on all per-seed counts, exact geometry and small mask sets.

Of 14,848,333,500 original label-specific possibilities, **7,229** remain. The only nonempty residual seeds are 333 (1), 363 (16), 371 (28), 382 (16) and 384 (7,168). The first 61 witnesses are explicit edge pairs. Seed 384 has 58 nonempty / 198 empty deterministic high-byte shards; independent branch-and-bound and high/low popcount shard ledgers agree exactly. Each nonempty shard was streamed in increasing order and fully verified; empty ones require no terminal search.

The verifier checks the pinned mask weight, exact shard interval and hexagon constraints. It reconstructs the full induced graph on 34 distinct selected literal endpoints and verifies E+c=34, with c its number of components. It then removes any leaf with its only remaining neighbor, requiring 17 forced leaf pairs to exhaust the forest. The small explicit route numbers units consecutively in increasing marked-edge order and checks exact agreement with supplied pairs. The streamed route uses sparse midpoint ID 22+e for marked edge e. Counts, admissibility and strict order prove complete coverage. The greedy search is just a way to construct positives; a failure would not count as an exclusion. The final reconciliation verifies all 7,229 positive audits (122,893 forced pairs), all 385 seed rows and no gaps. Hence each residual mask has the required matching, and the portable reductions handle every other mask.

## Replay without writing a mask bank

Use Linux, Node.js, Python 3 and C++17. C++20 is needed only to rebuild the ordinary canonical census. Build in a disposable review workspace. The replay guard keeps at most two proof subprocesses active and checks each certificate-stream digest against the stable manifest.

```bash
set -eu
set -o pipefail
g++ -std=c++20 -O3 census.cpp -o census
./census --dump > regenerated-census.txt
cmp census.txt regenerated-census.txt
g++ -std=c++17 -O3 count36-mitm.cpp -o count36-mitm
timeout 23s ./count36-mitm census.txt | diff -u count36-mitm.tsv -
timeout 23s node --max-old-space-size=160 count36-bnb.js census.txt > regenerated-bnb.jsonl
python3 - <<'PYCODE'
import json
def base(path):
    return [{k:v for k,v in json.loads(l).items() if k!='ms'} for l in open(path)]
assert base('count36-bnb.jsonl')==base('regenerated-bnb.jsonl')
PYCODE
python3 reconcile36.py rank34-reference
g++ -std=c++17 -O3 rank36-shard384-mitm.cpp -o rank36-shard384-mitm
timeout 12s ./rank36-shard384-mitm census.txt | diff -u rank36-shard384-mitm.tsv -
timeout 12s node --max-old-space-size=160 rank36-shard384-bnb.js census.txt | diff -u rank36-shard384-bnb.tsv -
timeout 10s python3 rank36-small-witness.py census.txt full36-small-scope.tsv > regenerated-small.jsonl
diff -u rank36-small-witness.jsonl regenerated-small.jsonl
timeout 15s python3 rank36-small-audit.py census.txt regenerated-small.jsonl count36-mitm.tsv | diff -u rank36-small-audit.tsv -
g++ -std=c++17 -O3 rank36-wave-produce.cpp -o rank36-wave-produce
g++ -std=c++17 -O3 rank36-wave-audit.cpp -o rank36-wave-audit
# One small 16-mask shard: 0 1; largest 1,136-mask shard: 16 17. All: 0 58.
python3 rank36-replay.py census.txt rank36-full-manifest.tsv rank36-wave-produce rank36-wave-audit 0 58
```

To reproduce the archival count reconciliation in a fresh directory with no prior generated manifest, run `python3 rank36-reconcile-final.py > regenerated-coverage.tsv`; it creates `rank36-full-manifest.tsv` exclusively. Keep the original stable manifest outside that directory for a byte comparison. Archival wall-clock fields are not mathematical outputs.

```text
cb9e2991e2bb1268b1818032b0d2557b2882e05dc3a1cc01335ea097ee75bdca  census.cpp
62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f  census.txt
b1ed24a4eeba5055c89ad035e2991afbdece03d3af2ef9e0344bd922c7f45aa5  full36-counts.tsv
2a694a30cac82d75cab3381fdc4f5ad67916225f3b1f51cde18c107d54038073  full36-geometry.tsv
5e93a0cb7319be33a5f12db6a7d79a40e850287650088cd670f364a7b404fdcd  full36-small-scope.tsv
6de16b4ecb56424c4d0ed5706605a08a39c60caeee4ca5c1692fd9af9a052adf  both seed384 count ledgers
4373775aeb181d430fcf019005985246362188d7e397cd5711df3a4266c66b56  rank36-full-coverage.tsv
972e6c322145c9585c922fb064a3f97145f36f705150c599ba830f7642dc1f53  rank36-full-manifest.tsv
```
