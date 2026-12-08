# Rank 18: first exact-one, k2 projected pilot

In the pinned exact-one square census, the k2 case has neither selected center among the square’s exterior neighbors. All four exterior square spokes are eligible and both opposite pairs impose conflicts. Of the 17 eligible exterior links (after excluding the four internal square links), the exact number of admissible six-mark sets is (binomial(17,6) − 2 binomial(15,4) + binomial(13,2) = 9,724). The worker checks this geometry and the canonical pair, recomputes the square and pentagon conflicts, and applies the two existing clean-hex charts using the same [projected method as for k1](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/README.md).

The arithmetic plan filters the immutable exact-one census, giving 141,607 distinct k2 rows, 138,574 active and 340,969,631 prior post-pentagon projected masks. It divides their original monotone row order into 256 packs and 2,048 blocks and hashes all row/core bytes. **Only four packs ran new hex tests**, set {0,64,128,192}.

| Types | Active | After pentagon | Old hex | Pure hex | Direct unsearched |
|---:|---:|---:|---:|---:|---:|
| 2,212 | 2,139 | 3,559,622 | 3,046,178 | 114,654 | 398,790 |

The 398,790 direct obligations span 1,996 types and have not been witnessed. No literal graph expansion ran. This is disjoint from the retained k1 and fan3 proofs.

## Replay

`CORES` is the same pinned smoothing child catalogue and `EXACTONE_COUNTS` the same pinned exact-one census file used by the earlier k1 count.

```sh
python3 plan_exactone_k2_packs.py "$CORES" "$EXACTONE_COUNTS" > plan.json
sha256sum plan.json
python3 freeze_exactone_k2_hex4.py "$CORES" "$EXACTONE_COUNTS" plan.json new-inputs > freeze-replay.txt
cmp freeze-replay.txt exactone-k2-hex4-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k2_hex4.cpp -o count
python3 run_exactone_k2_hex4.py ./count exactone-k2-hex4-preflight.txt new-inputs new-counts exactone-k2-hex4-receipts-SHA.txt > replay.txt
cmp replay.txt exactone-k2-hex4-final.txt
```

Expected plan SHA-256 `a007930a702fb7eb9c1cbb6122076a1807452c1517e6dddfae22b0cd29121b2f`. One worker at a time, 180 MiB address space, 40 CPU seconds, 50 wall seconds. The root rebuilt and independently reproduced the exact frozen input, all 36 receipts and aggregate SHA-256 `7b71b63cd0d02f5ff17ecb721b3de72ace8134adebbf07ac4b908a5f43383a22`.
