# Rank 18: all square-surviving seeds in the pinned two-sterile-triangle family

**Scoped theorem.** Let a simple cyclically-four-edge-connected cubic core of order 18 and girth four be expanded at two independent chosen vertices into sterile triangles. In the resulting ordinary order-22 seed, require at least one surviving square. Subdivide any six distinct eligible links once each, where a triangle's internal links and its spokes are ineligible. Every such decorated graph has an acyclic matching of size eight. This proof concerns this specified rank-18 family only; no unrestricted rank-18 conclusion is claimed.

The [pinned exact square-core census](../rank18-o22-two-triangles-squarecore/README.md) gives 622,497 seeds. Exactly 528,348 have at least one surviving square, in the following disjoint strata.

| Number of surviving squares | Types | Witness proof |
|---|---:|---|
| One | 270,896 | Complete exact-ID reconciliation below |
| Two | 192,209 | [151,578 disjoint](../rank18-o22-two-triangles-squarecore-exacttwo/disjoint-witness-full.md) and [40,631 shared-edge](../rank18-o22-two-triangles-squarecore-exacttwo/shared-witness-full.md) |
| Three | 57,448 | [complete exact-three certificate](../rank18-o22-two-triangles-squarecore-exactthree/full.md) |
| At least four | 7,795 | [complete high-square certificate](../rank18-o22-two-triangles-squarecore-highsquare/README.md) |
| **Total** | **528,348** | |
 
The remaining 94,149 no-surviving-square seeds in this census, seeds with another number of triangles or other unmarked core classes, and unrestricted rank 18 are outside the statement.

## Exactly one surviving square

The original exact-one census partitions 270,896 exact IDs into 8,412 k0 types; 4,661 opposite-center k1, 55 fan3 k1, 116,161 other one-center k1; and 141,607 k2 (neither center adjoining the square). The prior independent proofs for [k0](../rank18-o22-two-triangles-squarecore-exactone/k0-witness-full.md), [opposite-center k1](../rank18-o22-two-triangles-squarecore-exactone/k1-opposite-witness-full.md), [fan3](../rank18-o22-two-triangles-squarecore-exactone/k1-fan3-witness.md) and [retained k1](../rank18-o22-two-triangles-squarecore-exactone-k1-onecenter-closed/README.md) combine with the k2 proofs and the final 504-block replay below. The read-only family audit verifies exact membership and receipt coverage, not just sums of cardinalities.

The full k2 ledger closes all 141,607 types across 2,048 logical blocks, 340,969,631 literal post-pentagon masks and 42,757,112 direct matching forests. The final 63 packs add 34,849 types and 11,110,746 direct witnesses. A fresh independent C++20 build and literal run reproduced all 504 newly frozen receipts in 22.828 seconds. The root additionally regenerated and compared all 16 read-only k2 ledger sections and both exact pack summaries.

## Replay final k2 blocks

Regenerate the exact projected manifests and inputs/outputs from the [final k2 projected certificate](../rank18-o22-two-triangles-squarecore-exactone-k2-packs193-255-projected/README.md). Name them `PROJECTED`, `PACKED_INPUT` and `PACKED_OUTPUT`. The split source and receipt table reconstruct directly; the large summaries are generated on demand.

```sh
export LC_ALL=C
python3 freeze_exactone_k2_packs193_255_witness.py "$PROJECTED/exactone-k2-packs193-255-preflight.txt" "$PROJECTED/exactone-k2-packs193-255-final.txt" "$PROJECTED/exactone-k2-packs193-255-receipts-SHA.txt" "$PACKED_INPUT" "$PACKED_OUTPUT" fresh-inputs > exactone-k2-packs193-255-witness-preflight.txt
cat review/verifier-*.cpp.part > verifier.cpp
cat review/receipts-*.txt > exactone-k2-packs193-255-witness-receipts-SHA.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verifier.cpp -o verifier
python3 run_exactone_k2_packs193_255_witness.py ./verifier exactone-k2-packs193-255-witness-preflight.txt fresh-inputs receipts-final exactone-k2-packs193-255-witness-receipts-SHA.txt > exactone-k2-packs193-255-witness-final.txt
sha256sum verifier.cpp exactone-k2-packs193-255-witness-{preflight,receipts-SHA,final}.txt
```

| Artifact | SHA-256 |
|---|---|
| Source | `b05fd53496058f7f46fa5be0028711f378f740e609024c2dff5f408809e7f56c` |
| Preflight | `a252b29a7ecef7998bc65cce59569da1e51a39caa39b73a9349f0b886dbe91f2` |
| Receipt pins | `80b72264b50e1d2a3118c6b0f1d16d0af47ec894a1b94e89cb38fb929bc2279f` |
| Aggregate | `2f9d57f76d59b5ed0f6696ffca036a7d4344bb5ff2e09c6baa63b745e09dd208` |

Workers run alone with 180 MiB address space, 40 CPU seconds and 50 wall seconds, stopping on any failed literal or witness check.

## Read-only ledger

Each of the four input directories contains its exact aggregate and regenerated `receipts-final` files. Use the pinned k2 arithmetic plan, core catalogue and exact-one row count.

```sh
python3 assemble_exactone_k2_ledger.py PLAN CORES COUNTS new-k2-ledger \
  pilot=PILOT_WITNESS packs1-63=PACKS1_63_WITNESS \
  packs65-191=PACKS65_191_WITNESS packs193-255=FINAL_WITNESS
cmp new-k2-ledger/K2-LEDGER-SHA.txt k2-ledger-final/K2-LEDGER-SHA.txt
```

For the entire one-square family, run the separate read-only ID audit on the pinned exact-one census, exact k1 opposite selector, and fan3 discovery. The following twelve named directories are the regenerated proof inputs; the `hex` and `wit` suffixes select full or remainder summaries, while `hex4` and `wit4` supply the four original pilot receipt directories for that same geometry.

```sh
python3 audit_exactone_family.py COUNTS OPPOSITE DISCOVERY \
  k0-hex=K0_HEX_FULL k0-hex4=K0_HEX4 k0-wit=K0_WITNESS_REST k0-wit4=K0_WITNESS4 \
  opp-hex=OPPOSITE_HEX_FULL opp-hex4=OPPOSITE_HEX4 opp-wit=OPPOSITE_WITNESS_REST opp-wit4=OPPOSITE_WITNESS4 \
  fan-hex=FAN3_HEX fan-wit=FAN3_WITNESS k1-ledger=RETAINED_K1_LEDGER k2-ledger=new-k2-ledger > family-replay.txt
cmp family-replay.txt exactone-family-coverage-final.txt
```

The root independently reproduced the exact family summary, SHA-256 `5271025850a86da0cfb685f5a8e41f8310935ebf533e81fc5cb77b340dac93ac`. It verifies all original IDs [0,270896) exactly once, 539,152,801 literal post-pentagon classifications and 52,473,146 direct witnesses in that one-square family. The other three square-count cases follow from the separate witness proofs listed above.
