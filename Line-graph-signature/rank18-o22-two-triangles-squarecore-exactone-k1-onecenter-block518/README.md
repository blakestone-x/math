# Rank 18: exact witness closure of one-center square block 518

## Claim and boundary

Every six-mark decoration on each of the 114 types in logical block 518 has a size-eight acyclic matching in the corresponding 28-vertex graph. This is a single fixed interval, [58,788, 58,902), in the original 116,216-type one-center (k=1) order before deleting the separately covered fan3 types. The interval contains none of the 55 excluded fan3 IDs. Each type comes from a square-containing cyclically four-edge-connected cubic core of order 18 by expanding two independent distinguished vertices into undecorated triangles. The resulting cubic seed of order 22 has exactly one surviving square, and exactly one distinguished vertex was an exterior neighbor of that square. Six single subdivisions occur among the 21 nonsterile eligible links. This theorem is not a claim about the other logical blocks, all one-center types, (k=2), or rank 18 overall.

The complete core catalogue and pair-representative method are anchored at [35adaa4](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and [a245722](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The one-center exclusion and projected origin are also pinned by the exact pack-64 projection SHA `fbf70b9dd47423ad09efdf3b422d260719c7ea701c93867a24b80ec81596d25f`. The byte-preserving extractor independently matches original pre-rows to this projected receipt, proves they are one contiguous slice of the verified pack-64 inputs, and checks the expected output row and core byte hashes, not just graph names. The final bundle contains those three small extracted input files; no external data is necessary to rerun the witness check.

## Proof and independent checks

1. Each claimed representative is revalidated against the seven pinned cubic cores. The verifier checks connected simplicity, triangle-free core, edge-cut class, minimum center-pair representative under exact automorphism enumeration, the unique surviving square, exactly one neighboring center, and not-fan3 geometry. All 114 literal seed graphs are rebuilt, including 13 with no post-pentagon marks. The verifier finds both triangles afresh, contracts them back to the original core, and independently checks the exact 21 eligible links. Induced cycles of lengths four, five and six are found in the expanded graph by deleting the least edge of a candidate cycle and enumerating paths using only larger edges to restore it. Their outside-neighbor distinctness, chords and exterior connectedness are checked in the actual graph.
2. The existing [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges square interiors and forbids simultaneous marks on opposite spokes. There are 17 exterior eligible links and exactly one eligible opposite pair, leaving \(\binom{17}{6}-\binom{15}{4}=11,011\) masks per type. The [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) has the triangle-containing ambient application documented in [5fbe206](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). It deletes masks with two internal marks or with internal side (i) and any spoke (i,i+1,i+3). The verifier recomputes six-set counts by exact conflict-graph DP, followed by an independent literal local-rule check on every retained mask. In two fixed types, an independent minimum-vertex cycle routine and literal 54,264-mask raw scan also check the exclusion gate and both hex charts. The complete 6,186,096-mask raw space is not scanned.
3. Each of the 62,153 retained masks is independently classified using literal clean hexagons in the expanded seed and the [old six-port](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure-four](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) transfers, in that order. The old table is expanded from its 18 dihedral representatives (171 labeled patterns); spokes not eligible in the actual seed can never be marked. All verdicts are mapped back to core-link IDs, and their exact per-row category counts and folds agree with the pinned projected output. The pre-row fold is `a7fc7f9032a2db40`, projected row-manifest fold is `fbc1690225a8d387`, and literal whole-block verdict fold is `56dc0cdd8c66c9e5`. These comparisons check the replay; the correctness argument does not assume collision resistance of a 64-bit fold.
4. For every remaining mask the program builds the actual 28-vertex graph and finds eight edges. A fresh rebuild from the mark and seed (not the search's dynamic forest state) checks that all edges exist, the eight endpoint pairs are disjoint, and the induced subgraph on all 16 endpoints has \(16-\#\mathrm{components}\) edges. Hence it is a forest. It additionally reconstructs a separate literal edge list and checks for a repeated DSU union on the first witness of each direct type; that is 77 independent DSU validations. Every mask either falls under a pinned transfer with its geometric hypotheses satisfied or has an explicitly regenerated and freshly audited witness. Caps and any mismatch fail closed.

## Reproduction

Build with assertions enabled and run in the proof bundle directory:

```sh
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_block518.cpp -o verify_block518
bash run_block518.sh ./verify_block518 inputs-frozen > replay.txt
cmp replay.txt block518-witness-final.txt
```

The runner uses one process under 180 MiB virtual memory, a 40-second CPU limit and a 50-second wall cap; verifier runtime was about 0.03 seconds here, excluding build. To reproduce the byte-preserving extraction independently from the earlier verified packed run: `python3 freeze_block518.py PACKED_CHECKED_FINAL new-inputs`; the new directory must not already exist.

| Artifact | SHA-256 |
|---|---|
| `freeze_block518.py` | `2ce26813cda24f0c36eb9aef87dc7910ea5832f36f29067d7b185eeebb0a1da7` |
| `run_block518.sh` | `3d1aba44d3f3686becb23ccbcf5020ab9fc1874fa00e8111f15c7ac0046c1a01` |
| `verify_o22_t2_squarecore_exactone_k1_onecenter_block518.cpp` | `3ae53a2a40804febeea294c0d303690bfb90b97f5b30aa2d675e4a491f8fe00a` |
| `inputs-frozen/block518-cores.txt` | `60c66514123eb6fe3ef02c96b311746fee42fbbf31a581d2911b7466e2c83bac` |
| `inputs-frozen/block518-rows.txt` | `9eb7ec4a151122ca73c9bd8ebf94f531d983f09b06770e65877c36492f8540a0` |
| `inputs-frozen/block518-projected-receipt.txt` | `1f9f8a84c94811dfd9e4561c214f02a8356b4d82f1e709cf2721c1d7e08566ba` |
| `block518-witness-final.txt` | `74e19d9c45e46e8eb5c01573dacdcd10fcd896e26afed01ce904cbf2faa6bb00` |

Exact partition: 114 rows, 101 active, 13 zeros, 1,255,254 post-square; of 62,153 post-pentagon masks, 58,571 old-hex, 1,234 pure-hex, and **2,348 direct witnessed** on 77 types, maximum 490 per type. There are 81 active types with clean hexagons and 174 such incidences. Fixed raw audits: IDs 137345 and 137467 (active indices 0 and 50), 108,528 masks total. The witnesses took 2,348 greedy attempts and 57,437 candidate steps, zero exact fallbacks or nodes, matching digest `c3e290e92a901fd0`. There were 5,164 symbolic DP calls on the independently constructed literal graphs.
## Independent root replay

A fresh build against inputs independently re-extracted from the previously verified pack reproduced all three frozen input files and the exact 594-byte result with SHA-256 `74e19d9c45e46e8eb5c01573dacdcd10fcd896e26afed01ce904cbf2faa6bb00`.
