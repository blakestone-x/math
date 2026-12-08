# Rank 18: projected counts for the last 63 k2 packs

The exact-one square k2 case has both opposing spoke pairs eligible and neither chosen center as an external neighbor of the surviving square. This certificate revalidates those conditions and the precise frozen rows in packs 193–255 of the [immutable k2 plan](../rank18-o22-two-triangles-squarecore-exactone-k2-pilot/README.md), exactly 504 disjoint logical blocks.

| Scope | Types | Active | After pentagon | Old hex | Pure hex | Direct |
|---|---:|---:|---:|---:|---:|---:|
| Last 63 k2 packs | 34,849 | 34,130 | 87,443,676 | 73,728,602 | 2,604,328 | 11,110,746 |
| Entire k2 projected ledger | 141,607 | 138,574 | 340,969,631 | 288,185,102 | 10,027,417 | 42,757,112 |

In this batch, the last 11,110,746 direct cases are **not yet witnessed**, arising in 32,842 types. The other 31,646,366 k2 direct cases belong to the [earlier witness union](../rank18-o22-two-triangles-squarecore-exactone-k2-packs65-191-witness/README.md). These are projected counts only.

## Replay

Use the exact original catalogue and census and regenerate the k2 plan in the linked pilot. The compact sections below restore the source and exact receipt pins; input and result summaries regenerate.

```sh
export LC_ALL=C
cat review-sections/counter-*.cpp.part > counter.cpp
cat review-sections/receipts-*.txt > exactone-k2-packs193-255-receipts-SHA.txt
python3 freeze_exactone_k2_packs193_255.py "$CORES" "$EXACTONE_COUNTS" plan.json fresh-inputs > exactone-k2-packs193-255-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic counter.cpp -o counter
python3 run_exactone_k2_packs193_255.py ./counter exactone-k2-packs193-255-preflight.txt fresh-inputs fresh-counts exactone-k2-packs193-255-receipts-SHA.txt > replay.txt
sha256sum counter.cpp exactone-k2-packs193-255-{preflight,receipts-SHA}.txt replay.txt
```

| Artifact | Expected SHA-256 |
|---|---|
| Source | `400bf9b4183bdd1257c66adf99847aff27405eb41be776c304c1c85afaeba5b6` |
| Preflight | `3d6e220e4b66529dc69620639d4ed57ee872863eb9adbf6c76738703f0425c13` |
| Receipt pins | `0d710a7415fb078675538695e1c169983d5da09b0c82287fb873d48bbf973f43` |
| Aggregate | `6d2a60a40cb122c283b79c6102dcea95e7fbac12f4a22759046e2b11acfd25f3` |

One process at a time, each under 180 MiB address space, 40 CPU seconds and 50 wall seconds. A fresh independent build regenerated the exact inputs and reproduced all 567 receipt bytes in 5.206 seconds of guarded replay.
