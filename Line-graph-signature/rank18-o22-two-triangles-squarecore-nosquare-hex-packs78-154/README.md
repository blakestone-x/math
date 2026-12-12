# Rank 18: no-surviving-square projected packs 78 through 154

This covers only adaptive packs 78–154, logical blocks [369,746), and no-surviving-square row IDs [24523,47562) in the [pinned square-core, two-sterile-triangle family](../rank18-o22-two-triangles-squarecore-nosquare-packed-hex4/README.md). No new literal construction or matching witness was attempted.

| Scope | Types | Active | After pentagon | Old clean hex | Pure clean hex | Direct |
|---|---:|---:|---:|---:|---:|---:|
| Newly classified | 23,023 | 22,831 | 137,145,301 | 128,856,303 | 1,434,827 | 6,854,171 unsearched |
| Earlier count-only rows | 16 | 16 | 170,344 | 163,932 | 1,109 | 5,303 unsearched |
| Original interval | 23,039 | 22,847 | 137,315,645 | 129,020,235 | 1,435,936 | 6,859,474 unsearched |

The 16 count-only rows are authenticated by exact prior row bytes and physically excluded before classifying any mask. None has prior direct witnesses. The new direct masks are on 22,464 distinct types. No old mask fold is fabricated. The separated categories exhaust each computed post-pentagon row. The geometry, automorphism canonicalization, gates and verification strategy are the same as in the [preceding projection proof](../rank18-o22-two-triangles-squarecore-nosquare-hex-packs1-76/README.md). Sequential per-block guards remain 180 MiB address space, 40 CPU seconds and 50 wall seconds; the largest computed block contains 399,961 masks, and prospective direct maxima are 67,457 per block and 14,443 per type.

## Replay

Regenerate the common pinned `rows.txt` and `plan.json` using the [four-pack projection instructions](../rank18-o22-two-triangles-squarecore-nosquare-packed-hex4/README.md). Set `ROWS` and `PLAN` to those files, `CORES` to the pinned catalogue, and `LEGACY_SYMBOLIC` and `LEGACY_WITNESS` to the authenticated earlier files.

```sh
cat receipts-SHA.txt.part01 receipts-SHA.txt.part02 > receipts-SHA.txt
echo '125fd946986911f00b1bc461fcf48bf0a0222a54abbf53a3bb66ad88d718abb0  receipts-SHA.txt' | sha256sum -c -
python3 freeze_nosquare_packs78_154.py "$CORES" "$ROWS" "$PLAN" "$LEGACY_SYMBOLIC" "$LEGACY_WITNESS" packs78-154-legacy.txt fresh-inputs > preflight.txt
echo '420b1f81f3e9e547a7be25b5680b38c27025f319dcfb2628e46cd84a6d34f9a9  preflight.txt' | sha256sum -c -
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs count_o22_t2_squarecore_nosquare_packs78_154.cpp -o count
python3 run_nosquare_packs78_154.py ./count preflight.txt fresh-inputs fresh-counts receipts-SHA.txt > aggregate.txt
echo 'b026101c1a0ba98d1e6de0e3b73d7875dbd0c695f30e37540b348f95bb24b365  aggregate.txt' | sha256sum -c -
grep -E '^(pack |total-new |legacy read-only |authorized scope |no-square packs )' aggregate.txt | diff - pack-summaries.txt
```

The independent run re-extracted the projected input from the original pinned sources, rebuilt the checker and matched all 454 deterministic block and pack receipts byte-for-byte.
