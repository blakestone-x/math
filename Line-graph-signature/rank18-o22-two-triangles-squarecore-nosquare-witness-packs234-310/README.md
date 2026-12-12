# Rank 18: literal closure of retained no-square types in packs 234–310

Every six-link decoration of the 22,743 retained no-surviving-square types in adaptive packs 234–310 of the pinned two-sterile-triangle family admits an eight-edge acyclic matching. This is logical blocks [1144,1519) and row IDs [71389,94149), with all 17 authenticated prior rows physically omitted. Two of those already have 796 direct witnesses between them; the other 15 have 2,195 direct obligations outside this proof.

Across 22,428 active types, 135,301,273 literal masks split into 127,132,398 old-hex transfers, 1,381,265 pure-hex transfers and 6,787,610 newly verified direct forests on 21,948 types. The verifier reconstructs actual geometry, checks every direct forest on the distinct endpoints of its eight matching edges, and independently checks 23,415 edge-list DSU cases and 40,698,000 raw masks. See the [structural proof and transfer gates](../rank18-o22-two-triangles-squarecore-nosquare-witness-packs1-76/README.md). No fallback or unresolved case occurred. This proves the retained types only.

## Replay

Set `P` to a working directory containing the regenerated [projected inputs and receipts](../rank18-o22-two-triangles-squarecore-nosquare-hex-packs234-310/README.md).

```sh
python3 freeze_nosquare_witness_packs234_310.py "$P/preflight.txt" "$P/aggregate.txt" "$P/receipts-SHA.txt" "$P/fresh-inputs" "$P/fresh-counts" fresh-inputs > preflight.txt
echo '64769b4c1712a8a2a4f95e1bcfbee88a3ae569bc55f061c449d9ddc6b649a30a  preflight.txt' | sha256sum -c -
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs verify_o22_t2_squarecore_nosquare_witness_packs234_310.cpp -o verify
python3 run_nosquare_witness_packs234_310.py ./verify preflight.txt fresh-inputs fresh-receipts receipts-SHA.txt > aggregate.txt
echo 'cb8901999eab979b0a7307f063219daae2d6e7a5875cc4c39161243f8954b1fe  aggregate.txt' | sha256sum -c -
grep -E '^(pack |new-only packs |actual maxima |no-square packs )' aggregate.txt | diff - pack-summaries.txt
```

The exact maximum workloads are 399,989 masks per block, 67,624 direct cases per block, and 15,617 direct cases per type. The guard limits each block to 180 MiB address space, 40 CPU seconds and 50 wall seconds, sequentially. Independent extraction from separately replayed projected data and a fresh build matched all 375 literal receipts byte-for-byte.
