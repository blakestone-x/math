# Rank 18: literal witness closure for four fixed k2 packs

For every six-single-subdivision decoration of each of the 2,212 fixed types in packs 0, 64, 128 and 192 of the [pinned k2 plan](../rank18-o22-two-triangles-squarecore-exactone-k2-pilot/README.md), the 28-vertex decorated graph admits an acyclic matching of size eight. The two sterile triangle centers do not adjoin the unique surviving square, so all four exterior spokes are eligible and both disjoint opposite-spoke pairs must be checked.

The literal verifier rebuilds each seed including zero rows; revalidates exact triangle, square, and core geometry; and independently recomputes the local exclusion and hexagon verdicts. It matches the exact previously projected rows and folds. Of 3,559,622 literal post-pentagon masks, 3,046,178 take the old hex rule, 114,654 take the pure rule, and the other 398,790 have independently checked fresh forests. Separate DSU checks number 2,077, and 3,472,896 raw mask audits were reproduced. No fallback was needed. This proves only these four packs, not all k2 or rank 18.

## Reproduce

First regenerate the inputs and counted blocks from the linked projected package. With the exact manifest files under `PROJECTED` and regenerated directories denoted by `PACKED_INPUT` and `PACKED_OUTPUT`:

```sh
python3 freeze_exactone_k2_witness4.py "$PROJECTED/exactone-k2-hex4-preflight.txt" "$PROJECTED/exactone-k2-hex4-final.txt" "$PROJECTED/exactone-k2-hex4-receipts-SHA.txt" "$PACKED_INPUT" "$PACKED_OUTPUT" new-inputs > freeze-replay.txt
cmp freeze-replay.txt exactone-k2-witness4-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k2_witness4.cpp -o verifier
python3 run_exactone_k2_witness4.py ./verifier exactone-k2-witness4-preflight.txt new-inputs new-receipts exactone-k2-witness4-receipts-SHA.txt > replay.txt
cmp replay.txt exactone-k2-witness4-final.txt
```

The runner checks each of 32 pinned receipts and runs one process at a time with 180 MiB address space, 40 CPU seconds and 50 wall seconds. A fresh C++20 build independently reproduced all exact receipt bytes and aggregate SHA `0375f0978a3839292c44ff6df7e9f42d152044068bce4da6577deddff6362c09` in a 1.192-second replay.
