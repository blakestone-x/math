# Rank 18: exhaustive projected counts for the retained one-center k1 class

This certificate counts the last 62 packs in the [fixed one-center plan](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/packed-plan.md): 65–127 except already settled pack 96. It removes the exact 34 fan3 IDs in these ranges and has no overlap with the [66 already witnessed packs](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packs25-63-witness/README.md). The split review files pin each core, original row ID, and verdict fold.

| Scope | Types | Active | After pentagon | Old hex | Pure hex | Direct count |
|---|---:|---:|---:|---:|---:|---:|
| Last 62 packs | 56,260 | 53,633 | 95,385,795 | 88,550,353 | 2,077,554 | 4,757,888 |
| All retained one-center k1 packs | 116,161 | 110,425 | 190,401,926 | 176,599,925 | 4,188,063 | 9,613,938 |

All 4,757,888 direct cases in the new tranche are **unsearched** here. The earlier 4,856,050 direct cases in the disjoint 66 packs already have verified witnesses. The full one-center projected ledger is complete, but the witness theorem for the full class does not follow from counting alone. The earlier fan3 proof and the other geometries are separate.

## Replay

Use the identical five upstream inputs from the [first packed count](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/README.md) and its reconstructed plan. In the lines below, glob order is alphabetical with the C locale. Exact reconstruction sizes and hashes are in the included section index.

```sh
export LC_ALL=C
cat review-sections/counter-*.cpp.part > counter.cpp
cat review-sections/preflight-*.txt > packs65-127-preflight-final.txt
cat review-sections/projected-*.txt > packs65-127-final.txt
cat review-sections/receipts-*.txt > packs65-127-receipts-SHA.txt
python3 freeze_packs65_127.py CORES COUNTS OPPOSITE DISCOVERY PLAN fresh-inputs > preflight.txt
cmp preflight.txt packs65-127-preflight-final.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic counter.cpp -o counter
python3 run_packs65_127.py ./counter packs65-127-preflight-final.txt fresh-inputs fresh-counts packs65-127-receipts-SHA.txt > replay.txt
cmp replay.txt packs65-127-final.txt
```

The runner compares all 558 pinned receipt hashes. It runs one process at a time with 180 MiB address space, 40 CPU seconds and 50 wall seconds. The root regenerated every input, rebuilt the C++20 counter, and reran all exact receipts in 6.032 seconds after compilation. Every compact section reassembled byte-for-byte; aggregate SHA-256 `fae5415b3794e905acef9679424ebe98544d96c85c34389d48cc14f1d23278af`.
