# Four fixed exact-three witness blocks

This package proves the eight-edge acyclic matching result only on four fixed disjoint intervals of the exactly-three-surviving-expanded-squares lane, inside the [rank-18 square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). Its 57,448 types have a simple cyclically-four order-18 core of girth four, with two independent centers expanded to two sterile triangles, ordinary order 22, and exactly six marked short links avoiding both triangles and spokes. The scope here is 7,180 types; no claim for the other 50,268 types in this package.

Each block uses the sibling **count-only** hex manifest with SHA-256 `5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270`. The already proved local square/pentagon and old/pure clean hexagon transfers discharge those verdicts. The new witness program uses literal expanded geometry independent of the projected-core manifest: exact triangle construction, contraction and eligibility, actual cycle enumeration by least edge, independent six-set gates, and an actual check on every generated mask. Each row's count and mask/decision fold match the projected manifest; for zero rows it checks only the manifest and unmarked type, not a full expansion. Two fixed active ordinals per block (0 and floor(active count/2)) get an additional independent min-vertex cycle traversal, literal cut deletion audit, and direct raw mask checks of the square/pentagon gates and the hex chart for their survivors. For every direct witness it checks eight real disjoint edges and accounts for every edge induced by their sixteen endpoints. The criterion (E=16-#\mathrm{components}) certifies a forest. The DSU repeats the check on the first witness of each active type and fixed separated witness indices.

| Block | Half-open stratum interval | Types | Actual expansions | Post-pentagon | Old hex | Pure hex | Direct witnessed |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,1795) | 1795 | 1307 | 68,941 | 33,801 | 7,625 | 27,515 |
| 8 | [14362,16157) | 1795 | 1323 | 78,709 | 42,346 | 8,969 | 27,394 |
| 16 | [28724,30519) | 1795 | 1411 | 134,732 | 85,448 | 14,955 | 34,329 |
| 24 | [43086,44881) | 1795 | 1369 | 121,083 | 72,426 | 13,521 | 35,136 |
| **Total** | | **7,180** | **5,410** | **403,465** | **234,021** | **45,070** | **124,374** |

Previously proved local transfers and these direct checks together exhaust every marking of these types; 389,615,520 is the raw cardinality, not a raw scan. The 8 literal audits check 434,112 raw decisions. Additional DSU witness audits total 4,015, no exact fallback. Witness folds are `a9aea7a32232922c`, `abce26949de3172b`, `1b427fccc12237ea`, and `5e981bdd68a9af11` in block order. Observed individual wall times 0.175 / 0.137 / 0.151 / 0.155 seconds; manifest, per-type and per-block limits fail closed.

Replay with the complete cores file from the pinned census, SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactthree_witness4.cpp -o verify_o22_t2_squarecore_exactthree_witness4
bash run_exactthree_witness4.sh cores.txt exactthree-hex-manifest-final.txt
```

The script uses one process at a time, 130,000 KiB virtual memory, 45 CPU seconds and 55 wall seconds per block. Each block is separately capped by its exact post-pentagon/direct totals, at 462 per type, and at 108,528 raw audit decisions. The shared limits of four million DP calls and two million fallback nodes apply per block. The runner verifies both input hashes and each stdout fixture.

| Artifact | SHA-256 |
| --- | --- |
| `verify_o22_t2_squarecore_exactthree_witness4.cpp` | `47b78d5d267b36fbf95b0fb340726d72021253f27da79f0fa01e705b34943a7f` |
| `run_exactthree_witness4.sh` | `314343a4ee0e6a5f7621a3d6d33c06ff6580ad2ddcdffb3debf249cb74f5ad58` |
| `exactthree-witness-block-0-final.txt` | `92dd294ce27dcb71acf6c0b664eec0ecf182b039093ba702475fb8eeace99d6c` |
| `exactthree-witness-block-8-final.txt` | `b82e73c60f7a402ec393ad0a2d47c0e0c686de274ce96f38ca666de6a0f5fbcc` |
| `exactthree-witness-block-16-final.txt` | `ee06571cbaa63167a34d026504f2346717d3adc038d166d077e25d0c44a8b66c` |
| `exactthree-witness-block-24-final.txt` | `cf3732a2657f004c51c6c03be5c77bf76114c348a70d2ec82b68eedf3570b7fe` |
