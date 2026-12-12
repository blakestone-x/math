# Exactly two surviving disjoint squares: four projected clean-hexagon shards

## Scope and result

In the [pinned exactly-two-sterile-triangle square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), restrict to the types with two surviving squares after expansion, and require the squares be vertex-disjoint. The underlying cyclically-four-edge-connected simple cubic core has order 18 and girth exactly four; its expanded ordinary order is 22 and it has two triangles. Marks are exactly six subdivisions, one per distinct eligible link, outside those triangles and their spokes.

Use the 151,578 disjoint-square types in their inherited order and the 128 equal half-open intervals with endpoints floor(j*151578/128). This count-only pilot runs **only** j=0,32,64,96, four fixed, nonoverlapping shards. The full exact-two count and SHA-bound block budgets are sibling prerequisites. No literal expansion or direct matching is attempted here, and none of the direct obligations below is claimed solved. No shared-edge shard or other disjoint shard was run.

| Shard | Half-open disjoint ordinals | Types | Active post-pentagon | Post-pentagon | Old hex | Pure hex | Still direct |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,1184) | 1,184 | 1,034 | 377,292 | 225,807 | 29,598 | 121,887 |
| 32 | [37894,39078) | 1,184 | 1,014 | 260,677 | 135,764 | 17,468 | 107,445 |
| 64 | [75789,76973) | 1,184 | 974 | 308,996 | 220,638 | 21,087 | 67,271 |
| 96 | [113683,114867) | 1,184 | 998 | 307,112 | 210,848 | 19,010 | 77,254 |
| **Total** | | **4,736** | **4,020** | **1,254,077** | **793,057** | **87,163** | **373,857** |

Of these 4,736 types, 3,480 have some direct obligations, at most 1,176 on a type. The other 1,256 are discharged by the four existing local gates. This statement does not assert direct witnesses for the 3,480 active types or a full result for the stratum.

| Geometry not counted here | Types | Post-pentagon active types | Post-pentagon before any tested hex chart |
| --- | ---: | ---: | ---: |
| Other disjoint-square types | 146,842 | 130,680 | 49,348,085 |
| Shared-edge squares (all) | 40,631 | 36,633 | 32,094,242 |
| **Total not hex-counted** | **187,473** | **167,313** | **81,442,327** |

The already counted 373,857 obligations are additional to the still-unknown post-hex status of the above remainder. No extrapolation of the pilot proportions into the remainder is claimed.

## Exactness

Regenerate the symbolic pre-hex rows from the sibling exact-two count on the [pinned core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md). The driver uses exact SHA-256 of the input and the per-shard row strings, checks identical intervals and row totals, and runs only the four listed IDs. A row specifies the exact core and chosen center-pair mask, the inherited type order, and its square and post-pentagon counts. The new checker independently verifies the pair orbit representative, the two disjoint surviving squares, and all 4,736 square/pentagon rows, including 716 zeros. It enumerates each independently recovered conflict-free six-set once, in increasing link order. The established square and pentagon gates are those checked in the sibling literal pilot. In particular, triangle-containing expanded graphs are not excluded by a triangle-free-only rule.

A clean expanded hexagon must avoid the two sterile triangles: a one-edge internal path would give duplicate outer neighbors at its two ends, and a two-edge internal path would give a chord. Its projection is an induced core hexagon avoiding the centers. A repeated exterior neighbor in the core is legal precisely if that vertex is a chosen center (its expansion splits the ports), and exterior connectedness is preserved by contracting exterior triangles. The checker verifies the core exterior is connected for every enumerated induced ring. Thus the projected mark bits and precise hexagon geometry implement the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) exactly (matching the internal mark mask and any allowed subset of marked spokes). The [pure four-plus clean hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) is applied only if no old chart applies. The per-type receipt binds all filter counts and a fold of its exact mask and verdict sequence. Each shard stops on any type or budget mismatch.

## Hash-bound replay

Inputs:
- cores.txt, complete smoothing output, SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084.
- exacttwo-count-final.txt, sibling symbolic rows, SHA-256 12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca.
- exacttwo-block-bounds-final.txt, sibling geometry and shard table, SHA-256 35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exacttwo_disjoint_hex4.cpp -o count_o22_t2_squarecore_exacttwo_disjoint_hex4
python3 run_exacttwo_disjoint_hex4.py cores.txt exacttwo-count-final.txt exacttwo-block-bounds-final.txt fresh-empty-directory ./count_o22_t2_squarecore_exacttwo_disjoint_hex4 > exacttwo-disjoint-hex4-final.txt
sha256sum exacttwo-disjoint-hex4-final.txt
```

Single-process shard caps: 150 MiB, 30 CPU seconds, 40 wall seconds, exact row and projected counts, at most 560,606 projected visits per shard and at most 1,716 per type. All four plus hash checks observed 0.582 seconds after compilation. Individual receipts may be regenerated.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exacttwo_disjoint_hex4.cpp | 6e55deab3a0644c470b3f9fcec96419064ac0d44a64fbe644506357c67b4f057 |
| run_exacttwo_disjoint_hex4.py | 7c16f25102c4cf81edcd3f2c6e8e8dbc83f3b64a66ab645f4777053b33d6bf52 |
| exacttwo-disjoint-hex4-final.txt | a870c135364b6e9e0c67803e5c042510dd88d914c62b9f62fd8adce1fb80d4b3 |
| Shard 0 receipt | e257ce25bdb92307b2d8c71fe7843a2e08b480772acde52edf1ffd75729536a0 |
| Shard 32 receipt | ae9f338029c95c64c3d7afa2043c22eaf194296f5b496e27cf3f9a6a965ecd57 |
| Shard 64 receipt | 11107f9422b28e6c82bf3e8d520de932b63ef4caf0539f39c8cc1a385ee0e778 |
| Shard 96 receipt | 29aa539831f1440f8c6100e522b53c975321181e42730e5358d6adeababa089f |
