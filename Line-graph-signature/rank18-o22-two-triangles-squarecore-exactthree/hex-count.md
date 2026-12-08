# Exactly three surviving squares: complete count-only clean-hexagon partition

## Scope

This is a **count, not a full witness theorem**. It extends the [sibling exact-three symbolic count and 24-type witness pilot](README.md). Start from the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) of simple-short rank-18 seeds of ordinary order 22 with two sterile triangles. Exactly three of their squares survive expanding the two independent core centers. Their cyclically-four-edge-connected order-18 core has girth exactly four. The expanded graph has exactly two triangles, so it does not have girth four. The 57,448 types in this precise stratum are the only ones counted. A marking has exactly six distinct eligible links, with one unit per link.

## Exact representation

The [complete pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) is first decoded to its 5,646 core graphs. Regenerate the frozen exact-three square/pentagon count as a full row stream to bind the proof prefix. It has 57,448 rows with indices, old center masks, square and pentagon counts, including all 13,352 zero post-pentagon rows. The pre-hex stream is tied both to its exact SHA-256 and to the previously asserted per-type fold `f1c12becdf9637e8`. The hex program regenerates those rows independently of the saved output, requires exact equality on each row, and then reconciles each of the earlier 24 literal-pilot rows through all five filter columns.

A clean induced hexagon of an expanded seed cannot enter a designated triangle: using one triangle edge gives a repeated outside neighbor, and using two leaves a chord. Thus the hexagon avoids the two centers in the core. It is induced if and only if the core cycle is induced, since adjacency along its own vertices is unchanged. Exterior connectivity survives contraction of triangles only in that exterior. In a cyclically-four connected core of order 18 an induced hexagon cannot have disconnected exterior: at most six spokes would go out, each component would use at least three, so both would use three and be singletons, contradicting order 18. Distinct exterior neighbors after expansion hold exactly when every repeated core exterior neighbor is a selected center: expansion gives each spoke at that center a distinct triangle port. Thus a complete list of clean expanded hexagons, and its decisions on marks, can be evaluated from the core **without expanding any graph**. Internal marks identify the same links; spokes ending at a chosen center are ineligible.

Each square/pentagon mask is generated once by increasing link index with conflicts deleted at each choice. The exact square/pentagon formulas are those in the sibling proof, using the [pinned square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and the [clean pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md). For each projected clean hexagon, apply the [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) if its exact internal mark mask and a permitted subset of marked spokes agree after a dihedral symmetry. Use its 171 labeled patterns. If no old chart applies, the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) discharges a case with four or more internal marks on a clean hexagon. Record every type's counts by verdict and a local digest over its generated core masks and decisions. The hex stage cannot add square/pentagon marks or silently skip a type.

## Exact result

| Stage | Placements |
| --- | ---: |
| Raw cardinality (not scanned) | 3,117,358,272 |
| After square gate | 6,460,054 |
| After clean pentagon gate | 3,018,216 |
| Discharged by old clean hexagon | 1,608,724 |
| Discharged by pure clean hexagon after old chart | 307,970 |
| Remaining direct obligations, **not searched here** | **1,101,522** |

Post-pentagon cases occur on 44,096 types. Direct obligations occur on 32,779 types and at most 462 on a type, so **24,669** entire types are discharged by the four local rules. Among post-pentagon-active types there are 24,247 types with a clean hexagon, 31,714 clean-hexagon incidences. Manifest fold `6737d3ec20b816ab`, per-mask verdict fold `fb67574a8a003e0b`. Neither stage constructs a literal expansion or searches for a witness.

The projected workload is tied to 32 disjoint fixed intervals \([\lfloor j\cdot57448/32\rfloor,\lfloor (j+1)\cdot57448/32\rfloor)\), with exact rows and SHA-256 per interval. The maxima across those intervals are 1,796 rows, 1,480 post-pentagon-active types, 147,534 post-pentagon cases, 86,118 old-hex discharges, 17,341 pure-hex discharges, 1,140 direct-active types, and 51,473 direct obligations. These are exact budgets, not checked witnesses or extrapolation.

## Replay

Use assertions enabled. The required complete core output has SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`; the sibling `exactthree-pilot-count-final.txt` has SHA-256 `6acb46b76db1ecfe0036f0bc93f16994c5381cd109cb59d93d603853436c7e95`.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic manifest_o22_t2_squarecore_exactthree_prehex.cpp -o manifest_o22_t2_squarecore_exactthree_prehex
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactthree_hex.cpp -o count_o22_t2_squarecore_exactthree_hex
bash run_exactthree_hex_count.sh cores.txt exactthree-pilot-count-final.txt
python3 exactthree_block_bounds.py exactthree-hex-manifest-final.txt > exactthree-block-bounds-final.txt
```

Observed both stages plus hashing: 0.831 seconds total (excluding compilation). Each stage was single process with hard bounds of 100,000 KiB, 15 CPU seconds and 20 wall seconds. Program limits also cap 711,396 labeled independent pairs, 57,448 stratum rows, four million DP calls, 100,000 calls and memo entries per type, 44,096 active post-pentagon types, exactly 3,018,216 generated post-pentagon visits and 462 per type. A cap or any tie failure aborts. The massive row streams need not be committed because the expected hash and regeneration are part of the certificate.

| Artifact | SHA-256 |
| --- | --- |
| `manifest_o22_t2_squarecore_exactthree_prehex.cpp` | `7c8f75d756126c1439e943ffe4973c29ba0d874d8bd472ab13b72c5a0eb2f3eb` |
| `count_o22_t2_squarecore_exactthree_hex.cpp` | `a1899d67fac38bccfa1e824022ad0ad68322590c9ec942573ae353dffcfd1c22` |
| `run_exactthree_hex_count.sh` | `ef19e4562d485e0df8709bb3c8aed5100e7710961cc8abd62cd9615b2756eed5` |
| `exactthree_block_bounds.py` | `5a79d5be5d0c3d73d90936d83eeb6f808c453d5dd029307f9bc541688dfb44ce` |
| `exactthree-prehex-rows-final.txt` | `49ce3a4dbb3a22c5f0d46f00791ff593634f4664807ca684cbdd6581543d113f` |
| `exactthree-hex-manifest-final.txt` | `5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270` |
| `exactthree-block-bounds-final.txt` | `9f7865c227b82a7b3ad06bb495a1e4d10bc46805a30db8c1a22d3fd4ce255cc9` |
