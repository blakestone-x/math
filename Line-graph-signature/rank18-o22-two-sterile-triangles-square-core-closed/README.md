# Rank 18: all 622,497 types in the pinned two-sterile-triangle square-core family

**Scoped theorem.** Let a simple cyclically-four-edge-connected cubic graph of order 18 and girth four be expanded at two independent vertices into sterile triangles. In the resulting order-22 seed, subdivide any six distinct eligible links once each. Triangle edges and spokes are ineligible. Every resulting decorated graph has an acyclic matching of size eight.

This is a computer-assisted proof for this precise family, not for unrestricted rank 18, other core classes, or other numbers of triangles. The [original exact census](../rank18-o22-two-triangles-squarecore/README.md) contains 622,497 unmarked seed types. The [square-surviving proof](../rank18-o22-two-sterile-triangles-surviving-square-closed/README.md) covers the 528,348 seeds with at least one surviving square. The here-completed 94,149 seeds with no surviving square are the disjoint complement.

## No-square proof coverage

The audit checks the exact identity of every no-square representative, not just cardinalities. It matches all 94,080 freshly proved rows to their original pinned bytes and authenticates exactly 69 complementary rows: six already proved in the original [32-type pilot](../rank18-o22-two-triangles-squarecore/README.md) and 63 count-only rows completed here. The two latter sets share no rows with the newly replayed packs or with each other.

| Disjoint no-square scope | Types | Literal or legacy post-pentagon masks | Direct matching witnesses |
|---|---:|---:|---:|
| [Four pilot packs](../../notes/Fathom-proof-batch-2026-12-08-322utc.md), new rows only | 1,156 | 6,472,698 | 273,908 |
| [Packs 1–76](../../notes/Fathom-proof-batch-2026-12-08-327utc.md), new rows only | 23,812 | 122,301,986 | 5,920,859 |
| [Packs 78–154](../../notes/Fathom-proof-batch-2026-12-08-331utc.md), new rows only | 23,023 | 137,145,301 | 6,854,171 |
| [Packs 156–232](../../notes/Fathom-proof-batch-2026-12-08-335utc.md), new rows only | 23,346 | 140,846,708 | 7,006,550 |
| [Packs 234–310](../../notes/Fathom-proof-batch-2026-12-08-339utc.md), new rows only | 22,743 | 135,301,273 | 6,787,610 |
| Six earlier witnessed rows only | 6 | 47,253 | 1,107 |
| 63 newly witnessed earlier count-only rows | 63 | 378,342 | 13,082 |
| **No-square total** | **94,149** | **542,493,561** | **26,857,287** |

The old and pure clean-hex transfers discharge 510,109,823 and 5,525,446 post-pentagon masks, respectively. The exact matchings discharge the rest. The previously proved clean-pentagon transfer handles the masks rejected by the pentagon gate. Thus this is a proof for every eligible decoration, not a raw scan of all possible marks.

## Final 63 rows: literal replay

Only the 63 identified count-only rows are rebuilt. The prior inputs contribute their authenticated numeric counts, not invented historical mask folds. New literal clean-ring and matching verification checks all 378,342 masks, constructing all 13,082 direct eight-edge forests. There are 64 independent edge-list DSU checks and 325,584 separate raw mask audits, with zero fallback. All three exact receipts reproduced on an independent build.

Following the [original projected pilot instructions](../rank18-o22-two-triangles-squarecore-nosquare-packed-hex4/README.md), set `CORES`, `ROWS`, `PLAN`, `LEGACY_SYMBOLIC` and `LEGACY_WITNESS` to their pinned inputs. Place the two legacy lists beside the regenerated `ROWS` file for the membership audit.

```sh
python3 freeze_nosquare_legacy63.py "$CORES" "$ROWS" "$LEGACY_SYMBOLIC" "$LEGACY_WITNESS" legacy-63-countonly.txt legacy-6-witnessed.txt fresh-inputs > preflight.txt
cmp preflight.txt preflight-final.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -I fresh-inputs verify_o22_t2_squarecore_nosquare_legacy63.cpp -o verify
python3 run_nosquare_legacy63.py ./verify preflight.txt fresh-inputs fresh-receipts receipts-SHA.txt > aggregate.txt
cmp aggregate.txt aggregate-final.txt
python3 audit_complete_nosquare.py "$ROWS" "$PLAN" "$PILOT_INPUTS" "$P1_INPUTS" "$P78_INPUTS" "$P156_INPUTS" "$P234_INPUTS" fresh-receipts > membership-replay.txt
cmp membership-replay.txt complete-membership.txt
```

The five uppercase input-directory variables refer, in table order, to the re-extracted literal witness input directories from their linked certificates. The audit checks every selected logical block, each complete row, the six exact prior identities, and each final literal legacy receipt-and-row identity. The membership output is pinned at SHA-256 `eaee3b3adaaa80623357a3258c23fb6a73cfe1f633108fdb341aa814da101a26`.
