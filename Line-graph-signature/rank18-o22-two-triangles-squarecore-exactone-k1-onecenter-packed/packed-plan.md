# SHA-bound packed plan for one-center k1 excluding closed fan3

## Scope and exact arithmetic

In the [pinned square-core exact-one census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), start from two independent centers expanded into sterile triangles, with exactly one surviving square and exactly one chosen center among its four exterior neighbors. Exactly one opposite-spoke pair remains eligible (k1). The sibling exact geometry selector separates the opposite-center k1 branch (which has both centers among exterior square neighbors). The old one-center ordering has 116,216 rows and 190,408,657 post-pentagon projections, all counted previously. This package is **only scheduling arithmetic**; no projection, hexagon test, expansion or matching was run.

Subtract exactly the 55 already settled fan3 IDs. The driver verifies that the original exact-one row matches byte-for-byte each pinned fan3 exclusion and each opposite-center exclusion, that the two exclusion lists are disjoint, and that all IDs occur. The retained one-center scope is **116,161 types**, 110,425 active, 1,279,048,771 after squares and 190,401,926 after clean pentagons. The retained row stream SHA-256 is 407b2bd38b86b5b682e6559e58db35f35a96b802695f02c467f00803a8853afe. These are sums of exact prior rows, not new mask results.

## Exact partition and packing

Use the 1,024 original one-center ordinal intervals [floor(j*116216/1024),floor((j+1)*116216/1024)). Within each, remove precisely its fan3 rows without re-indexing the interval boundaries. Verify the unfiltered interval's exact SHA, rows, activity and projection sum from the pinned discovery. After deletion, store each retained logical block's row SHA, needed-core SHA, exact counts, max per type and excluded count. For a **pack** take eight consecutive logical blocks without collapsing their individual row/receipt identities. There are 128 disjoint packs. A left join to the original exact row IDs preserves correct coverage and excludes fan3 exactly once even if excluded fan3 shares a core with retained types. Core byte packs contain the sorted distinct canonical old core records needed for each pack, not all 5,646 cores.

Actual retained rows and their core IDs are both monotone. Consequently inside each pack a single cached decoded core and its geometry can be reused across adjacent logical blocks. Across consecutive packs a repeated core straddles a boundary, and at most one core can straddle any boundary. Thus if there are C distinct cores and B pack groups, there are at most C+B−1 core incidences to decode, not B whole-catalogue rescans. Here there are 5,196 distinct cores and 5,316 total pack incidences. A future count driver can SHA-verify and index input once, then stream only each required pack's row bytes and canonical core rows, verify geometry once per appearing core, and issue individual per-block receipt hashes.

| Exact maxima | Rows | Active types | Post-pentagon masks | Distinct core records |
| --- | ---: | ---: | ---: | ---: |
| Any retained logical block | 114 | 114 | 496,219 | 17 |
| Any pack of eight blocks | 908 | 895 | 2,467,625 | 64 |
| Four proposed packs only, per logical block | 114 | 113 | 347,018 | at most 17 |
| Four proposed packs only, per pack | 907 | 862 | 1,424,788 | 43 |

The per-type cap is 11,011 (indeed its exact frozen row value is the stronger limit). Fixed spread pilot proposal **only packs 0,32,64,96**:

| Pack | Logical interval | Types | Active | Projected masks | Core records |
| ---: | --- | ---: | ---: | ---: | ---: |
| 0 | [0,8) | 907 | 839 | 791,588 | 32 |
| 32 | [256,264) | 907 | 852 | 1,055,615 | 43 |
| 64 | [512,520) | 907 | 862 | 1,424,788 | 42 |
| 96 | [768,776) | 907 | 855 | 1,092,982 | 31 |
| **Total** | 32 logical blocks | **3,628** | **3,408** | **4,364,973** | 148 core incidences |

The spread packs happen to contain zero fan3 rows in their original slices; nevertheless the complete 55-ID deletion is applied and checked before pack selection. The hash-bound count pilot, if separately authorized, should execute only these four packs with 180 MiB / 40 CPU / 50 wall per worker, one worker at a time, exact per-type/logical-block/pack counts and the independently fixed row/core SHA-256 values. This proof has not executed those masks.

## Arithmetic-only replay

Inputs: cores.txt from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; exactone-count-final.txt SHA-256 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0; exactone-k1-opposite-selector-final.txt SHA-256 54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66; exactone-k1-onecenter-discovery-final.txt SHA-256 d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62. The exact 55 exclusion rows in the last file hash to c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd.

```sh
(ulimit -Sv 184320 -t 20; timeout 30s python3 plan_exactone_k1_onecenter_packs.py cores.txt exactone-count-final.txt exactone-k1-opposite-selector-final.txt exactone-k1-onecenter-discovery-final.txt > exactone-k1-onecenter-packed-plan-final.txt)
```

The arithmetic planner streams input rows and hashes to avoid double-buffering the full rows, with observed 0.773 seconds. Source SHA 7f0d332019073d479fb86c8c492eda7c68a5fefc303c40757473a734a5f2d67f; exact output SHA 71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517.
