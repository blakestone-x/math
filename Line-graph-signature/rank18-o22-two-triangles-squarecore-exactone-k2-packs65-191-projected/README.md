# Rank 18: projected counts for k2 packs 65–191 except 128

This count certificate considers exactly 126 fixed packs of the [k2 arithmetic plan](../rank18-o22-two-triangles-squarecore-exactone-k2-pilot/README.md), excluding previously proved pack 128. Both sterile triangle centers avoid the sole surviving square and its four distinct exterior neighbors. Both pairs of opposite spokes are therefore eligible and impose conflicts. The worker checks that geometry and exact square and pentagon counts before projected clean-hex classification.

| Types | Active | After pentagon | Old hex | Pure hex | Direct unsearched |
|---:|---:|---:|---:|---:|---:|
| 69,698 | 68,336 | 174,086,430 | 147,027,837 | 5,100,371 | 21,958,222 |

There are 65,630 direct-bearing types. Observed maxima: 459,784 projected masks and 76,043 direct obligations per logical block, 9,724 direct per type. No literal or matching computation was performed.

## Replay

Regenerate the pinned plan from the linked pilot. The sections reconstruct the exact source and receipt list. The input and result summaries are regenerated rather than duplicated.

```sh
export LC_ALL=C
cat review/counter-*.cpp.part > counter.cpp
cat review/receipts-*.txt > exactone-k2-packs65-191-receipts-SHA.txt
python3 freeze_exactone_k2_packs65_191.py "$CORES" "$EXACTONE_COUNTS" plan.json fresh-inputs > exactone-k2-packs65-191-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic counter.cpp -o counter
python3 run_exactone_k2_packs65_191.py ./counter exactone-k2-packs65-191-preflight.txt fresh-inputs fresh-counts exactone-k2-packs65-191-receipts-SHA.txt > replay.txt
sha256sum counter.cpp exactone-k2-packs65-191-{preflight,receipts-SHA}.txt replay.txt
```

| Artifact | SHA-256 |
|---|---|
| Source | `1ba37ff99fd4c726a1cd4a4297facd05bdc5050e944ba59f36a47973e3c51cbf` |
| Preflight | `8503dfc1d71caa79b1d749906da834d71db395293b1a1df4a6fecc47409c0d82` |
| Receipt table | `fc3e8db6870e2040808315302e9899b3fff06dc9e22b3c1b2858f24ba41463c1` |
| Aggregate | `664ab98e5849e3b1aa4c6bcf36ca53328e3f714bf95c7551f4620528f6758ae2` |

One process at a time, each with 180 MiB address space, 40 CPU seconds, and 50 wall seconds. A fresh independent build reproduced all 1,134 receipt files and output bytes in 10.387 seconds of guarded execution.
