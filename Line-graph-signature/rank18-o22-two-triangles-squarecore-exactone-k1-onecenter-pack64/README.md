# Rank 18: matching closure of one-center k1 pack 64

**Claim.** For every six-single-subdivision decoration of each of the 907 fixed graph types in pack 64, the resulting graph admits a size-eight acyclic matching. This pack consists of exactly blocks 512–519, original one-center ordinals [58,108,59,015). The square survives, one of the two sterile triangle centers is a square exterior neighbor, and the fan3 types are excluded. No other pack, k2, or unrestricted rank-18 claim is made.

## Partition and certificate

The [pinned packed projected input](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-packed/README.md) gives the original row intervals and exact digests. This proof regenerates the seven previously unwitnessed blocks; [the earlier proof of block 518](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-block518/README.md) is used once, by exact byte hash, and not rerun by the new driver.

| Scope | Types | Post-pentagon | Old hex transfer | Pure hex transfer | Direct matching | Independent DSU checks |
|---|---:|---:|---:|---:|---:|---:|
| New seven blocks | 793 | 1,362,635 | 1,263,472 | 32,275 | 66,888 | 709 |
| Prior block 518 | 114 | 62,153 | 58,571 | 1,234 | 2,348 | 77 |
| Pack 64 | 907 | 1,424,788 | 1,322,043 | 33,509 | 69,236 | 786 |

For each selected canonical center pair, the verifier rebuilds the actual 22-vertex seed with its two sterile triangles, checks the square and no-fan3 geometry, and recomputes the square and pentagon gates. The prior block's proof describes those local transfers and the two verified hexagon rules. Accepted masks are classified on literal clean hexagons and compared against the exact per-row projected counts and folds. Each direct mask is given a freshly regenerated eight-edge witness in its 28-vertex graph. The checker validates existence and disjoint endpoints and verifies the induced forest; a separate disjoint-set cycle test checks selected witnesses. Two raw type audits per new block give 759,696 raw masks, independent of the conflict-graph count; adding the prior block gives 868,224. No direct case used a fallback.

## Reproduce

First regenerate the projected pack output as documented in the sibling packed count, then run the following from this directory. The previous block-518 proof directory must contain its frozen inputs and receipt, as in the review branch.

```sh
python3 freeze_pack64_seven.py PATH_TO_PACKED_CHECKED_OUTPUT inputs-frozen > frozen-inputs-replay.txt
cmp frozen-inputs-final.txt frozen-inputs-replay.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_onecenter_pack64_seven.cpp -o verifier
python3 run_pack64_seven.py ./verifier inputs-frozen ../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-block518 new-receipts > pack-replay.txt
cmp pack64-seven-final.txt pack-replay.txt
diff -r receipts new-receipts
```

All seven blocks are independent sequential processes, limited to 180 MiB of address space, 40 seconds of CPU, and 50 seconds of wall time apiece. The independently compiled root replay used 0.304 seconds total after compilation and reproduced all extracted files, every individual witness receipt, and the aggregate SHA-256 `29289aebca3afd5b366aef5e6360cdb0a04609e939cda83bc0ab44407c3ae579`.
