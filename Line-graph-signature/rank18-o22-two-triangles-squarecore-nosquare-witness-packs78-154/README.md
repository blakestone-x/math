# Rank 18: literal closure of retained no-square types in packs 78–154

Each six-link decoration of the 23,023 retained no-surviving-square types in adaptive packs 78–154 admits an eight-edge acyclic matching. The pinned family expands two independent centers of a square-containing, simple cyclically four-edge-connected cubic order-18 core to two sterile triangles. The retained scope is logical blocks [369,746) and no-square row IDs [24523,47562), with 16 authenticated count-only rows physically excluded. The exclusion was applied before any literal reconstruction or witness search on those rows. They have 5,303 direct obligations outside this proof.

Exact counts: 22,831 active types; 137,145,301 literal post-pentagon verdicts, partitioned into 128,856,303 old-hex transfers, 1,434,827 pure-hex transfers, and 6,854,171 direct witnessed cases on 22,464 types. The verifier runs literal expansion and clean ring enumeration using the [same structural proof and gate anchors as packs 1–76](../rank18-o22-two-triangles-squarecore-nosquare-witness-packs1-76/README.md). Each direct case constructs eight edges of a matching and independently checks that the subgraph induced by its 16 endpoints is a forest. The separate checks include 23,954 edge-list DSU tests and 40,915,056 raw-mask audits, with zero fallback and no unresolved cases. No claim is made for unrestricted rank 18.

## Reproduce

Set `P` to the working directory where the [projected replay](../rank18-o22-two-triangles-squarecore-nosquare-hex-packs78-154/README.md) has produced all its pinned files. Run from this directory with fresh output folders.

```sh
python3 freeze_nosquare_witness_packs78_154.py "$P/preflight.txt" "$P/aggregate.txt" "$P/receipts-SHA.txt" "$P/fresh-inputs" "$P/fresh-counts" fresh-inputs > preflight.txt
echo '2fcd5e986ece9bbecc06963367e5456ab9d80d3bc22b9d3c55d3f1f1df376564  preflight.txt' | sha256sum -c -
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs verify_o22_t2_squarecore_nosquare_witness_packs78_154.cpp -o verify
python3 run_nosquare_witness_packs78_154.py ./verify preflight.txt fresh-inputs fresh-receipts receipts-SHA.txt > aggregate.txt
echo '2ffc776b93b468e8a729e70960a8f29d55c7895c25ddf3b635ba1692d11bb93e  aggregate.txt' | sha256sum -c -
grep -E '^(pack |new-only packs |actual maxima |no-square packs )' aggregate.txt | diff - pack-summaries.txt
```

One worker at a time, at most 180 MiB address space, 40 CPU seconds and 50 wall seconds per block. Exact maxima are 399,961 masks per block, 67,457 direct cases per block, and 14,443 direct cases per type. All 377 literal receipts, the generated budget header and the deterministic aggregate matched byte-for-byte after an independent extraction from separately regenerated projected inputs and a fresh build.
