# Rank 18: projected clean-hex counts for one-center k1 packs 1–8

**Count certificate, not a witness theorem.** This is eight previously untested packs (64 logical blocks ([8,72))) in the [fixed packed plan](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/packed-plan.md). These are order-22 seeds from order-18 cubic cores with two sterile triangles, exactly one surviving square, and exactly one selected center on the square exterior. The six allowed subdivisions remain on nonsterile links. The freeze validates the exact prior row and core bytes and removes precisely the six preselected fan3 IDs in these intervals. This excludes all four already closed packs and k2.

| Types | Active | After square | After pentagon | Old hex | Pure hex | Direct unsearched |
|---:|---:|---:|---:|---:|---:|---:|
| 7,258 | 6,822 | 79,917,838 | 9,811,808 | 9,167,026 | 195,026 | 449,756 |

The independent-six-set enumeration uses the exact square and pentagon conflicts from the earlier [projected proof](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/README.md). The workers enforce exact canonical pair and local geometry and test the old and pure clean-hex rules in that order on eligible projected masks. The 449,756 direct obligations span 6,079 types. Direct maxima: 13,645 per logical block, 3,567 per type. No expanded graph or witness search ran.

## Replay

Regenerate the pinned plan from the earlier packed arithmetic certificate. Use its original core catalogue, exact-one count, opposite selector and discovery inputs.

```sh
python3 freeze_packs1_8.py CORES EXACT_ONE OPPOSITE DISCOVERY PLAN new-inputs > freeze-replay.txt
cmp freeze-replay.txt packs1-8-preflight-final.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_onecenter_packs1_8.cpp -o counter
python3 run_packs1_8.py ./counter packs1-8-preflight-final.txt new-inputs new-counts packs1-8-receipts-SHA.txt > replay.txt
cmp replay.txt packs1-8-final.txt
```

Each worker is limited to 180 MiB, 40 CPU seconds and 50 wall seconds, one at a time. The independent C++20 rebuild reproduced the exact freeze, each intermediate receipt and the aggregate in 0.746 s after compilation. The runner verifies all 72 receipts against their pinned hashes. Aggregate SHA-256: `8dac02431ad7fe8df13eece2669bd1d441428a55049019be9ba9cd84826ad0ab`.
