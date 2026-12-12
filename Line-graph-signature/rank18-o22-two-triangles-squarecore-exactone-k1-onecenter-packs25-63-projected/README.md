# Rank 18: projected counts for one-center k1 packs 25–63

This count covers precisely the 38 fixed packs 25–63 other than already closed pack 32. The [original plan](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/packed-plan.md) fixes all original row positions; the freezer validates all 13 fan3 exclusions here and binds retained IDs, packed geometry and the projected count to exact bytes.

| Types | Active | After pentagon | Old hex | Pure hex | Direct unsearched |
|---:|---:|---:|---:|---:|---:|
| 34,490 | 32,710 | 57,296,717 | 52,981,864 | 1,303,593 | 3,011,260 |

The transfers and geometry tests are described in the [earlier count certificate](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packs1-8-projected/README.md). The direct obligations span 29,766 types. Exact maxima: 496,219 projections and 38,863 direct obligations per block, with 11,011 direct obligations in one type. **No direct matching witnesses were sought.**

## Replay

Use the same five frozen upstream files as the earlier count. From this directory, recover the full expected files by concatenation. Exact sizes and digests are in `review-sections/REVIEW-SECTIONS-SHA.txt`.

```sh
cat review-sections/preflight-{A-packs25-44-excluding32,B-packs45-63}.txt > packs25-63-preflight-final.txt
cat review-sections/projected-{A-packs25-44-excluding32,B-packs45-63}.txt > packs25-63-final.txt
cat review-sections/receipts-{A-packs25-44-excluding32,B-packs45-63}.txt > packs25-63-receipts-SHA.txt
python3 freeze_packs25_63.py CORES COUNTS OPPOSITE DISCOVERY PLAN fresh-inputs > preflight.txt
cmp preflight.txt packs25-63-preflight-final.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_onecenter_packs25_63.cpp -o counter
python3 run_packs25_63.py ./counter packs25-63-preflight-final.txt fresh-inputs fresh-counts packs25-63-receipts-SHA.txt > replay.txt
cmp replay.txt packs25-63-final.txt
```

The runner checks all 342 exact receipt hashes and uses sequential workers limited to 180 MiB address space, 40 CPU seconds and 50 wall seconds. A fresh independent C++20 build reproduced every receipt, every compact review section, and aggregate SHA-256 `a495ada5ddedd9d18c4e0e171c65fafc8d08a6dc9a0a2b685641c38bd45246e1` in 4.101 seconds after compilation.
