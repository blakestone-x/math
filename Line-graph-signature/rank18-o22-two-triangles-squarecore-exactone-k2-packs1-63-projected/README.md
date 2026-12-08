# Rank 18: exact-one k2 projected counts for packs 1–63

The [pinned k2 plan](../rank18-o22-two-triangles-squarecore-exactone-k2-pilot/README.md) selects 504 logical blocks in exactly packs 1–63, disjoint from all four earlier pilots. Neither sterile triangle center adjoins the surviving square; all four exterior spokes are eligible and the two opposite pairs forbid simultaneous marks. Counts are from the projected clean-hex classification only.

| Types | Active | After pentagon | Old hex | Pure hex | Direct unsearched |
|---:|---:|---:|---:|---:|---:|
| 34,848 | 33,969 | 75,879,903 | 64,382,485 | 2,208,064 | 9,289,354 |

The direct obligations occur in 32,330 types. Observed maxima are 521,223 projected and 66,468 direct per block, with 9,724 direct per type. No literal graph or matching search ran.

## Replay

Regenerate the k2 plan and original frozen inputs as documented in the linked pilot. The committed compact sections cover the executable source and all expected receipt hashes. Reproduce the preflight and aggregate, whose canonical hashes are given below.

```sh
export LC_ALL=C
cat review-sections/counter-*.cpp.part > counter.cpp
cat review-sections/receipts-*.txt > exactone-k2-packs1-63-receipts-SHA.txt
python3 freeze_exactone_k2_packs1_63.py "$CORES" "$EXACTONE_COUNTS" plan.json fresh-inputs > exactone-k2-packs1-63-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic counter.cpp -o counter
python3 run_exactone_k2_packs1_63.py ./counter exactone-k2-packs1-63-preflight.txt fresh-inputs fresh-counts exactone-k2-packs1-63-receipts-SHA.txt > replay.txt
sha256sum counter.cpp exactone-k2-packs1-63-preflight.txt exactone-k2-packs1-63-receipts-SHA.txt replay.txt
```

| Artifact | SHA-256 |
|---|---|
| C++20 source | `86b96313c601a9e775369e3629b4fa77b196b596bfdeba50303914368187a1f1` |
| Preflight | `eab7e02c6d26e907fcdef444a62be5b5e9f8edafaef767a56fce658f8dd3d2ea` |
| Receipt table | `0bf7fd9b3411b25f708e85688645459f56375d947a1ebca1e73121592a762f90` |
| Aggregate | `437d0937ba319c828331571ce9f5472266f960938e94f0f7daae6971287fa5a4` |

All 567 receipt bytes were independently reproduced from verified frozen inputs with a fresh build and 4.234-second sequential replay. Each worker uses at most 180 MiB address space, 40 CPU seconds and 50 wall seconds.
