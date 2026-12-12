# Rank 18: exact witness closure of one-center k1 packs 1–8

**Claim.** Every six-single-subdivision decoration of each of the 7,258 graph types retained in these eight fixed packs admits an acyclic matching of size eight. The 64 logical blocks are 8–71 (old ordinal interval [907,8171)), with precisely six previously closed fan3 types excluded. The 22-vertex seeds have two sterile triangles and exactly one surviving square, with exactly one selected center an exterior square neighbor. No k2, other packs, or general rank-18 theorem is claimed.

## Verification

The [projected count certificate](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packs1-8-projected/README.md) fixes every row, its core and its projected verdict hash. The literal checker rebuilds each expanded seed, including the types with zero post-pentagon masks. It verifies sterile geometry and canonical centers, reconstructs the square and pentagon conditions and finds actual clean hexagons; then it compares classifications to the frozen per-row counts and folds. The [earlier block proof](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-block518/README.md) explains the four prior local transfers and why checking all residual masks suffices. The two hexagon rules account for 9,167,026 and 195,026 masks respectively.

The verifier independently rebuilds the actual decorated graph for each of the remaining 449,756 cases and verifies that the eight selected edges exist, have distinct endpoints, and induce a forest on their endpoints. It also does 6,154 separate DSU checks and 6,945,792 fixed raw audit masks. This gives exactly 9,811,808 classifications across 7,258 types (6,822 post-pentagon-active), 6,079 direct-bearing types, and no exact fallback. Every witness or recount error aborts.

## Reproduction

First reproduce the inputs and outputs of the sibling projected count certificate. With its manifest files available under `PROJECTED` and its regenerated directories denoted by `PACKED_INPUT` and `PACKED_OUTPUT`, run:

```sh
python3 freeze_packs1_8_witness.py "$PROJECTED/packs1-8-preflight-final.txt" "$PROJECTED/packs1-8-final.txt" "$PROJECTED/packs1-8-receipts-SHA.txt" "$PACKED_INPUT" "$PACKED_OUTPUT" new-inputs > freeze-replay.txt
cmp freeze-replay.txt packs1-8-witness-preflight.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_packs1_8.cpp -o verifier
python3 run_witness_packs1_8.py ./verifier packs1-8-witness-preflight.txt new-inputs new-receipts packs1-8-witness-receipts-SHA.txt > replay.txt
cmp replay.txt packs1-8-witness-final.txt
```

The runner checks the SHA-256 for all 64 generated receipts and runs each block sequentially under 180 MiB address space, 40 seconds of CPU and 50 seconds wall time. The independent re-extraction, fresh C++20 build and final guarded replay reproduced the exact frozen inputs and every output. Observed replay time was 2.268 seconds, excluding build. Aggregate SHA-256: `a39acb6933f1adc91c86a5d01187a252b01b724dee217606641a61ea8bd7aad9`.

Together with the disjoint previously completed packs 0, 32, 64, and 96, the total for these 12 packs is 10,886 types and 711,378 direct checked matchings. The fan3 proof is separate.
