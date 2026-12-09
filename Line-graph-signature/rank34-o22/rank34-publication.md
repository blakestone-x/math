# Rank 34: the 22-ordinary-vertex high-girth marking branch

**Constructive conclusion.** Let K be a connected bridgeless simple cubic graph on 22 vertices with ordinary girth at least six. Subdivide any 22 distinct seed edges exactly once. The resulting graph U has an acyclic matching of size 16 (its 32 matching endpoints induce a forest). The proof uses the [rank-32 constructive unit-graph theorem](https://github.com/blakestone-x/math/blob/655d7715276b3dadf49054bffa929e711a27592d/Line-graph-signature/rank-thirty-two-exact-max.md) that a simple connected bridgeless degree-2/3 unit graph of parameter 32 has an acyclic matching of size 15. It does not use a spectral-bound-to-matching converse and does not claim the unrestricted rank-34 signature theorem.

The decorated graph has 44 vertices and 55 edges, so 2|V(U)|−|E(U)|+1=34. A mask sets the bits of the **11 unmarked** edges from the canonical ordered seed row. The ordinary census is [the complete 385-representative order-22 girth-at-least-six enumeration](https://github.com/blakestone-x/math/blob/2ab12238df21ff21891744fd33683850c64fa5ff/Line-graph-signature/rank20-o22-girth-six/README.md). Its exact text SHA-256 is `62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f`. All marking counts are labeled on these fixed representatives, not quotiented by automorphisms.

## Nonresidual markings

All 4,665 seed–hexagon incidences are induced cycles with six distinct exterior neighbors and connected exterior. The [clean hexagon with at least four internal marks](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) replaces the module by a tree, removing three vertices and four edges. The [bare hexagon](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) replaces it by a link plus four-port tree, removing four vertices and six edges. Both local finite checks are rank-portable, allow spoke marks, preserve the simplicity and bridgeless-connectivity hypotheses, lower the unit parameter to 32, and lift a matching while gaining at least one edge. Apply the rank-32 constructive 15-edge theorem to the replacement. The [rank-32 structural reduction](https://github.com/blakestone-x/math/blob/655d7715276b3dadf49054bffa929e711a27592d/Line-graph-signature/rank32-reduction/README.md#structural-reduction) explicitly handles longer unit chains and doubled bundles via constructive rank-30 lifts. Marks need not remain distinct on compressed replacement links, hence the dependency is the constructive unit-graph theorem rather than only its distinct-link subcase.

A remaining mask has 3–5 unmarked links on **every** hexagon.

## Exact residual counts and positive certificates

The branch-and-bound counters partition residual assignments by canonical first-included prefixes for lower deficits and first-excluded prefixes for the upper bound. They use the top remaining incidence gain as an upper bound on the total satisfiable deficit. Once every hexagon bound is guaranteed, all remaining completions are counted binomially. Independent meet-in-the-middle counters enumerate hexagons as connected 6-vertex induced cycles, partition each 33-bit assignment into 17 high and 16 low bits, bucket by cardinality, and apply the exact per-hexagon low-mask intersections via bitsets. Both paths independently produce the same per-seed counts; for the 375 post-pilot rows they also agree on every hexagon edge mask and every residual set of size at most 64. For seeds 0–9 the separately pinned pilot counted zero in both flows.

Of 74,511,637,200 labeled masks, **748,319** are residual. Exactly 352 seeds have no residual and 33 have a positive count. There are 227 residuals across 23 small positive seeds, 78,492 across nine other seeds, and 669,600 on seed 384. The latter is partitioned by the eight most significant bits of the original 33-bit mask, giving 256 fixed high-half intervals. The two independent shard counters agree on all intervals, including 26 empty and 230 positive shards.

The 227 small witnesses explicitly store 16 matched pairs. An independent literal verifier rebuilds the 44-vertex 55-edge graph with unit IDs consecutive by marked-link order and checks the exact sorted scope, disjoint endpoint coverage, induced forest and forced perfect leaf pairs. The other 748,092 witnesses stream compact 32-vertex endpoint sets, using sparse unit ID 22+e for marked seed edge e. The independent C++ verifier counts components c and edges E in the **full induced endpoint graph**, requires E+c=32, then removes each leaf with its unique neighbor. Matching a leaf to this neighbor is forced; exactly 16 iterations prove the needed perfect matching. This verifier independently constructs the relevant hexagon mask list, enforces the 11-bit weight and all hexagon conditions, and requires distinct masks in increasing order inside the specified interval. Independently established exact cardinality then ensures the witnesses cover the entire admissible set, not just a sample. Greedy construction only supplies positive proofs; its failure would not count as an exclusion.

Final reconciliation: 385 complete seed scopes, 748,319 independently accepted residual witnesses, 11,973,104 forced pairs, no missing or duplicate assignments. The complete theorem follows by the two nonresidual reductions and the constructive rank-32 dependency.

## Portable replay

Use a Linux host with Python 3, Node.js, C++17, and the pinned `census.txt`. In a disposable working directory, optionally reproduce the entire canonical ordinary seed dump from the [pinned census source](https://github.com/blakestone-x/math/blob/2ab12238df21ff21891744fd33683850c64fa5ff/Line-graph-signature/rank20-o22-girth-six/census.cpp):

```bash
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
./census --dump > regenerated-census.txt
printf '%s  %s\\n' 62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f regenerated-census.txt | sha256sum -c -
```

Then use the canonical bytes as `census.txt` for the following commands:

```bash
set -eu
set -o pipefail

# Independent pilot (seeds 0–9) and bulk count (seeds 10–384).
g++ -std=c++17 -O3 pilot-mitm.cpp -o rank34-pilot-mitm
timeout 12s ./rank34-pilot-mitm census.txt | diff -u pilot-mitm.tsv -
timeout 12s node --max-old-space-size=160 pilot-bnb.js census.txt > replay-pilot-bnb.jsonl
g++ -std=c++17 -O3 count34-mitm.cpp -o rank34-mitm
timeout 23s ./rank34-mitm census.txt | diff -u count34-mitm.tsv -
timeout 23s node --max-old-space-size=160 count34-bnb.js census.txt > replay-count34-bnb.jsonl
python3 - <<'PY'
import json
def mathematical_rows(p):
    return [{k:v for k,v in json.loads(l).items() if k!='ms'} for l in open(p)]
for a,b in [('pilot-bnb.jsonl','replay-pilot-bnb.jsonl'), ('count34-bnb.jsonl','replay-count34-bnb.jsonl')]:
    assert mathematical_rows(a)==mathematical_rows(b)
PY

# Seed 384 independent per-shard counts, without constructing a matching.
g++ -std=c++17 -O3 rank34-shard384-mitm.cpp -o rank34-shard384-mitm
timeout 12s ./rank34-shard384-mitm census.txt | diff -u rank34-shard384-mitm.tsv -
timeout 12s node --max-old-space-size=160 rank34-shard384-bnb.js census.txt | diff -u rank34-shard384-bnb.tsv -

# All 227 small-mask witnesses and their independent audit.
timeout 10s python3 rank34-small-witness.py census.txt full34-small-scope.tsv > replay-rank34-small.jsonl
diff -u rank34-small-witness.jsonl replay-rank34-small.jsonl
timeout 15s python3 rank34-small-audit.py census.txt replay-rank34-small.jsonl count34-mitm.tsv | diff -u rank34-small-audit.tsv -

# Stream replay: maximum seed384 shard 128 (43,404), then smallest positive shard 3 (16).
g++ -std=c++17 -O3 rank34-wave-produce.cpp -o rank34-wave-produce
g++ -std=c++17 -O3 rank34-wave-audit.cpp -o rank34-wave-audit
python3 rank34-replay.py census.txt rank34-full-manifest.tsv rank34-wave-produce rank34-wave-audit 121 122
python3 rank34-replay.py census.txt rank34-full-manifest.tsv rank34-wave-produce rank34-wave-audit 12 13

# All 239 streamed positive scopes, 22 wall seconds per scope, max two proof child processes.
python3 rank34-replay.py census.txt rank34-full-manifest.tsv rank34-wave-produce rank34-wave-audit 0 239
```

Work from the stable endpoint/scope digest manifest, not the literal wall timing embedded in the archival run reports. The rank34 reconciliation script checks the archival reports against both ledgers and the explicit-small proof, without another matching run.

## Principal hashes

```text
62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f  census.txt
cb9e2991e2bb1268b1818032b0d2557b2882e05dc3a1cc01335ea097ee75bdca  census.cpp
d32ea9350c8757bc4478d8ef372a2b7c3b1456e2c1c2ea2f54cbc84f830cf542  full34-counts.tsv
ee0bacb4efe5bf2c8771141fcbfdd5134b2248255565b512fb365f6fbfe21907  full34-geometry10-384.tsv
3a9a09fc26ef51cfc564ea23ab726ba578cbeea586bc030d9ba0b966d34f780c  rank34-shard384-bnb.tsv and rank34-shard384-mitm.tsv
e60f035da31209b97e7af968da88881aced847c6dd0b342d1ca86c16f794c647  full34-small-scope.tsv
31de10210d2522d2b21bad34b867dfd40aef07bfb78005922777ef90404d9787  rank34-small-witness.jsonl
a691927e11ac5b084f4fa0399ddf90729e842ee501d38970cece999dd589a981  rank34-small-audit.tsv
a79ddabddf0482061a0c9fea0bb381fd4b12e31dcc28c8bcf7b165e6212bceb7  rank34-wave-produce.cpp
c9e7e73ba398a94d6a4256d1f11ee3aaadc86950b80bd16828a14aaedfaece72  rank34-wave-audit.cpp
1f6ae3caf703e686abae10da5ef019418d13cfdfe58a2d60156d2b8730047fae  rank34-full-coverage.tsv
e472011b7012ef3942e65bf0049d5bb67dc961a0483e7686dac912b6c50ae980  rank34-full-manifest.tsv
a0207cb856aa538a80cc12cb36753285df373b7f8a547b761bfa3a01971f61e7  rank34-replay.py
35e72bbcdb795dd20f83f55cdf172490dba61977bb3a6e2cb26566315c6f1680  rank34-wave-pilot.jsonl
5b1a953c2eeba195d54a6aa1bb3ada8c908be8fa96931e2b38ff78de63e645f9  rank34-wave-rest.jsonl
```
