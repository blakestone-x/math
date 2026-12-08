# Rank 18: literal closure of retained no-square types in packs 156–232

Each six-link decoration of the 23,346 retained no-surviving-square types in adaptive packs 156–232 admits an eight-edge acyclic matching. The pinned family expands two independent centers of a square-containing, simple cyclically four-edge-connected cubic order-18 core to two sterile triangles. The retained scope is logical blocks [750,1139) and no-square row IDs [47910,71274), with 18 authenticated prior rows physically excluded before any literal reconstruction or witness search. Two of those rows already have 154 independent direct witnesses between them; the other 16 have 3,246 direct obligations outside this proof.

Exact counts: 23,108 active types; 140,846,708 literal post-pentagon verdicts, partitioned into 132,431,156 old-hex transfers, 1,409,002 pure-hex transfers, and 7,006,550 direct witnessed cases on 22,732 types. The verifier runs literal expansion and clean ring enumeration using the [same structural proof and gate anchors as packs 1–76](../rank18-o22-two-triangles-squarecore-nosquare-witness-packs1-76/README.md). Each direct case constructs an eight-edge matching and independently checks that the induced graph on its 16 distinct endpoints is a forest. Separate checks include 24,246 edge-list DSU tests and 42,217,392 raw-mask audits, with no fallback. No claim is made for unrestricted rank 18.

## Reproduce

Set `P` to the working directory where the [projected replay](../rank18-o22-two-triangles-squarecore-nosquare-hex-packs156-232/README.md) has produced its pinned files.

```sh
python3 freeze_nosquare_witness_packs156_232.py "$P/preflight.txt" "$P/aggregate.txt" "$P/receipts-SHA.txt" "$P/fresh-inputs" "$P/fresh-counts" fresh-inputs > preflight.txt
echo '7050d9963b1fb62409b48ea85fff7ebe86b337510f3e5159511542ed78b1ff8b  preflight.txt' | sha256sum -c -
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs verify_o22_t2_squarecore_nosquare_witness_packs156_232.cpp -o verify
python3 run_nosquare_witness_packs156_232.py ./verify preflight.txt fresh-inputs fresh-receipts receipts-SHA.txt > aggregate.txt
echo 'bd2b9bfc31ef7743edb328d9b8e7725fead18604c55fad4a7b8de6815d5624d8  aggregate.txt' | sha256sum -c -
grep -E '^(pack |new-only packs |actual maxima |no-square packs )' aggregate.txt | diff - pack-summaries.txt
```

One worker at a time, at most 180 MiB address space, 40 CPU seconds and 50 wall seconds per block. Exact maxima 399,980 masks per block, 55,113 direct cases per block, and 14,443 direct cases per type. A separate extraction from independently regenerated projected inputs and a fresh build reproduced all 389 literal receipts and the aggregate byte-for-byte.
