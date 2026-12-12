# Complete fan3 one-center k1 witness certificate

## The exact small theorem

Start from a simple cyclically-four-edge-connected cubic order-18 core of girth four and expand two independent centers a,b into sterile triangles. The ordinary-order-22 seed has precisely two triangles and exactly one surviving square. Exactly one of the square's four exterior neighbors is a chosen center (a); the other center b is adjacent to all three other exterior neighbors. Mark six distinct eligible links by one subdivision each, excluding triangle links and spokes. **Every resulting graph has an eight-edge acyclic matching, whose sixteen matched endpoints induce a forest.**

The exact sibling fan3 selector proves this subfamily has **55 types on 54 cores** in the [pinned square-core expansion census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The theorem is only this fan3 feature bucket of one-center k1; the other 116,161 one-center k1 types and all other rank/order families are outside scope. It is not unrestricted rank 18.

## Structural geometry, gates and verification

The surviving square avoids both designated triangles: contraction of a square meeting a triangle would give a cycle below core girth four. Each exterior neighbor of the square is distinct, since an adjacent repeat gives a triangle and an opposite repeat gives a forbidden nontrivial 3-cut on five vertices. The core square Q, its three outside neighbors other than a, and b form an induced eight-vertex, ten-edge module: the three intermediates cannot have additional edges since they all neighbor b and the core is triangle-free; an extra link into Q would give a repeated square exterior neighbor or a chord. This leaves four outgoing links; a repeated exterior neighbor would make a forbidden nontrivial cut of size at most three on the module plus that neighbor. The exterior is connected because every exterior component requires at least three of the four links. Expanding b inside the module adds two vertices and three interior links, producing an induced ten-vertex module with 13 links and the same four distinct boundary spokes; the other center a expands outside. Precisely seven internal links are eligible before square filtering: the four square interiors and three interior square-to-intermediate spokes. The other six (triangle-b links and spokes) are sterile. Three boundary spokes are eligible and one ends at the distinct sterile triangle a. The literal checker verifies all these properties on every actual expansion, including exterior connectivity, internal eligibility and which boundary reaches triangle a. This is a geometry audit, **not an assumed compound transfer**.

The pinned [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes the four square interiors and forbids the one eligible opposite-spoke pair. This leaves 11,011 marks per type before pentagons and at most two marked module interiors among the three square-to-intermediate links. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) supplies exact internal and internal/spoke conflicts. Exact independent-six-set generation in increasing link order exhausts each surviving mask. Use the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) before the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md), since the old chart requires the exact listed internal mask and a listed subset of marked exterior spokes. Both use clean induced hexagons only. Each discharge transfers an eight-edge matching by a pinned local theorem.

Build each literal expanded graph, check its two actual triangles, exact core contraction and all markable links, then enumerate actual clean rings by least-edge closing paths. Rebuild all expanded square/pentagon conflicts. Check each actual post-pentagon mask and hex verdict; translate to its old core-link indices and require the exact count and per-mask verdict fold of each type to match the immutable projected receipt. Fixed raw audits on active ordinals 0, 27 and 54 (inherited type IDs 4442, 172406, 267268) independently enumerate cycles by minimum vertex and use literal cut deletion plus direct raw-mask square/pentagon/hex predicates. Only those three audit types have raw mask sweeps.

For every non-discharged case independently reconstruct the literal subdivided graph, check eight real matching edges and sixteen distinct endpoints, and include **every** edge induced by those endpoints. The induced edge count must equal sixteen minus the component count, exactly a forest. Literal-edge DSU separately checks the first witness of each directly active type. A cap, geometry/count mismatch or failed witness aborts.

| Stage | Counts |
| --- | ---: |
| Raw cardinality, not scanned | 2,984,520 |
| After square gate | 605,605 |
| After clean pentagons, all independently actual checked | 6,731 |
| Old clean hexagon discharges | 5,328 |
| Pure clean hexagon discharges after old chart | 76 |
| Direct eight-edge acyclic matchings freshly verified | **1,327** |

All 55 types expanded, 52 direct-active. 52 DSU audits, 162,792 literal raw-mask checks on three fixed types, 1,327 greedy trials, 32,325 examined edges, zero fallback/exact nodes. Witness fold 3b732efa1dbc5eaf, row fold 969b4315341fe3cd and actual verdict fold 7b614212889cde46. This proves the complete fan3 theorem by partition into proven transfers and direct validated witnesses.

## Exact replay

Inputs: cores.txt from the [immutable smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and sibling fan3-hex-receipt-final.txt SHA-256 3da7a8dd05264fac64122a4f1a30689f833a82b83ef93a2cdc0404d86f4a82da. That latter receipt is generated from the exact 55 discovery rows by the projected count replay.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_fan3_witness.cpp -o verify_o22_t2_squarecore_exactone_k1_fan3_witness
bash run_exactone_k1_fan3_witness.sh cores.txt fan3-hex-receipt-final.txt > exactone-k1-fan3-witness-final.txt
sha256sum exactone-k1-fan3-witness-final.txt
```

Hard scope: 55 types/expansions, 6,731 actual post-pentagon checks and 1,327 fresh forests, max 435/42 per type and exact row limits, 162,792 fixed raw masks, four million symbolic calls and two million fallback nodes. One worker 180 MiB / 40 CPU / 50 wall. Final replay byte identical in 0.033 seconds. No other bucket evaluated.

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactone_k1_fan3_witness.cpp | 7c3e2f2a19f0387a6d429b85b73354c17d7ad7d6c85426686c71fc07ebf7c9d1 |
| run_exactone_k1_fan3_witness.sh | bf858af496fb7f45b7b075de760fa87275da9562c040833cadcd40115ee88d1f |
| exactone-k1-fan3-witness-final.txt | 26d45e1a46baa01f644a327ad14ffc4ef06dd7ababbd53064ecd5f6c824c55dd |
