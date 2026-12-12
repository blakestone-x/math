# Rank 18: no-surviving-square projected packs 156–232

This covers only adaptive packs 156–232, logical blocks [750,1139), and no-surviving-square row IDs [47910,71274) in the [pinned square-core, two-sterile-triangle family](../rank18-o22-two-triangles-squarecore-nosquare-packed-hex4/README.md). No new literal construction or matching witness was attempted.

| Scope | Types | Active | After pentagon | Old clean hex | Pure clean hex | Direct |
|---|---:|---:|---:|---:|---:|---:|
| Newly classified | 23,346 | 23,108 | 140,846,708 | 132,431,156 | 1,409,002 | 7,006,550 unsearched |
| Prior, excluded from run | 18 | 18 | 143,230 | 139,083 | 747 | 3,400 |
| Original interval | 23,364 | 23,126 | 140,989,938 | 132,570,239 | 1,409,749 | 7,009,950 |

The 18 prior rows are authenticated and physically excluded. IDs 50137 and 58649 already have 5 and 149 independent direct witnesses respectively; the remaining 16 rows have 3,246 separate direct obligations. No old fold is fabricated. The new direct masks are on 22,732 types. The geometry and gates follow the [preceding projection proof](../rank18-o22-two-triangles-squarecore-nosquare-hex-packs1-76/README.md). Maximum computed mask workload 399,980 per block, prospective direct maximum 55,113 per block and 14,443 per type. Guards are 180 MiB address space, 40 CPU seconds and 50 wall seconds per block, sequential.

## Replay

Use the common pinned catalogue, row and plan assembly and both legacy files as in the [four-pack projection](../rank18-o22-two-triangles-squarecore-nosquare-packed-hex4/README.md). Set `ROWS` and `PLAN` to the two regenerated files, `CORES` to the pinned core catalogue, and `LEGACY_SYMBOLIC`, `LEGACY_WITNESS` to the respective prior proof receipts.

```sh
cat receipts-SHA.txt.part01 receipts-SHA.txt.part02 > receipts-SHA.txt
echo 'f69a1229150be63ec2be927c9918f204e726c2967c8ec4ef96a35ca098dfb611  receipts-SHA.txt' | sha256sum -c -
python3 freeze_nosquare_packs156_232.py "$CORES" "$ROWS" "$PLAN" "$LEGACY_SYMBOLIC" "$LEGACY_WITNESS" packs156-232-legacy.txt fresh-inputs > preflight.txt
echo '7152138ad6d731cf110810390bacba404a97a01ed04e7bbbf83ea91d60995da0  preflight.txt' | sha256sum -c -
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs count_o22_t2_squarecore_nosquare_packs156_232.cpp -o count
python3 run_nosquare_packs156_232.py ./count preflight.txt fresh-inputs fresh-counts receipts-SHA.txt > aggregate.txt
echo 'b97f2ec04a1696ac4c6ab59dfb18dda685a50ca09ccf4ba5009cb43f56d7e0e7  aggregate.txt' | sha256sum -c -
grep -E '^(pack |total-new |legacy read-only |authorized scope |no-square packs )' aggregate.txt | diff - pack-summaries.txt
```

Independent re-extraction from the pinned sources and a fresh build reproduced all 466 exact block and pack receipts.
