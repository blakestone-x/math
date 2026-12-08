# Four packed one-center k1 projected clean-hex counts

This package is count-only. In the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), retain exactly-one-surviving-square seeds with exactly one chosen center among the square's exterior neighbors, excluding the already proved 55 fan3 types. Each seed is ordinary order 22 with two sterile triangles, from a cyclically-four cubic order-18 core of girth four; mark six eligible links by one subdivision each. The retained set has 116,161 types, but the result here concerns **only packs 0, 32, 64, 96** of the pinned eight-logical-block plan. The 116,161 count already excludes both the opposite-center k1 geometry and fan3.

| Pack | Logical blocks | Types | Active | Post-pentagon | Old hex | Pure hex | Direct unsearched | Core decodes |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,8) | 907 | 839 | 791,588 | 722,775 | 22,503 | 46,310 | 32 |
| 32 | [256,264) | 907 | 852 | 1,055,615 | 961,678 | 25,970 | 67,967 | 43 |
| 64 | [512,520) | 907 | 862 | 1,424,788 | 1,322,043 | 33,509 | 69,236 | 42 |
| 96 | [768,776) | 907 | 855 | 1,092,982 | 980,725 | 34,148 | 78,109 | 31 |
| **Total** | **32 logical blocks** | **3,628** | **3,408** | **4,364,973** | **3,987,221** | **116,130** | **261,622** | **148** |

Direct obligations occur in 3,044 types, at most 18,709 per logical block and 3,354 per type. The other 584 pilot types are fully discharged by the known local transfers. No literal case was expanded and no matching searched. The untested retained scope is 112,533 types / 107,017 post-pentagon-active / 186,036,953 projections. Nothing in this package counts k2 or any other one-center packs.

## Exact geometry and no double count

The surviving square avoids both chosen centers since otherwise it would contract below core girth four. Its exterior is connected and its four exterior neighbors distinct, as proved in the sibling symbolic count. Exactly one chosen center a is among those neighbors. The [square comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) deletes its four internal links and leaves one eligible opposite-spoke conflict on the other 17 eligible links, giving choose(17,6)-choose(15,4)=11,011 per type. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gives exact conflict pairs used by the independent-six-set count and enumeration. The driver checks all 55 frozen fan3 source rows exactly and removes those IDs before any selected pack. Independently each worker verifies a unique surviving square, exact canonical center pair with one adjacent center, and that b's neighbor set is not the three other square exterior neighbors, excluding fan3 on actual projected input. The four selected packs happened not to contain a removed fan3 row, but both guards are checked.

A clean induced hexagon in the expansion cannot enter a triangle. One used internal triangle edge gives a duplicated exterior neighbor, and two give a chord. Its exact core projection avoids the two centers, is induced, has connected exterior, and its repeated exterior core neighbors must be among the selected centers (their expansion splits the attached ports). Check that exact geometry, then test the [old clean chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) with exact interior marks and a subset of actual marked spokes, followed by the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). Every original row including zeros matches; the exact increasing-edge conflict-deletion recursion generates each admitted six-set once. No compound transfer is assumed.

## Packed replay

Check the pinned pre-source and plan once. Keep the original ordinal boundaries, apply exact row exclusions and verify every logical block's row and core hashes. For each of the four permitted packs, pass only its own exact ascending distinct core records and own ordered rows, both SHA-bound. The worker caches the last geometry and automorphisms across consecutive logical blocks; monotone core IDs and exact core counts require each necessary core to be decoded once per pack. No worker reads the full 5,646-core file. The driver independently verifies pre/manifest folds, exact rows/counts and pack receipt SHA values, keeping all 32 separate logical-block hashes.

Hard caps: 907 rows, 862 active types, 43 core records and 1,424,788 projected masks per pack (stronger exact per pack); 114 rows, 113 active, 347,018 projected per logical block, max 11,011 or exact original count per type. DP calls cap one million per block and eight million per pack, observed 166,362 in all four. One process with 180 MiB / 40 CPU / 50 wall per pack. Final byte-identical replay 0.948 seconds after compilation. A cap/mismatch aborts.

Use complete cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, exactone-count-final.txt 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0, opposite-selector.txt 54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66, discovery-final.txt d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62 and packed-plan-final.txt 71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517. The sibling plan gives exact packed input SHA values.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_onecenter_pack4.cpp -o count_o22_t2_squarecore_exactone_k1_onecenter_pack4
(ulimit -Sv 184320; python3 run_exactone_k1_onecenter_pack4.py cores.txt exactone-count-final.txt opposite-selector.txt discovery-final.txt packed-plan-final.txt fresh-empty-dir ./count_o22_t2_squarecore_exactone_k1_onecenter_pack4 > exactone-k1-onecenter-pack4-final.txt)
```

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k1_onecenter_pack4.cpp | 9671b8ebc54cb2a7c16aa80d5557e1fec2c0fe5f2127990c93e57d5bab806760 |
| run_exactone_k1_onecenter_pack4.py | 711b15a3490e4fe69d828c93cd8fe66662fa2dcd7f9c6aac89a7ed81270a961a |
| exactone-k1-onecenter-pack4-final.txt | 20c64d39a505274ac332af1118e8f338ce977bf2730c024b355dac286466f3d2 |

The small aggregate pins each of the four pack receipts and each of the 32 logical row receipts. They can all be regenerated, without committing the larger row streams.

## Independent replay

A fresh C++20 build and a separate run against the pinned upstream bytes reproduced the aggregate and all four packed row streams, core streams, and 32 logical receipts byte for byte. `packed-plan.md` explains the arithmetic-only preparation.
