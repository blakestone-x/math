# Rank 18: literal closure of k2 packs 65–191 excluding 128

For each of the 69,698 fixed graph types in these 126 packs, every six-single-subdivision decoration has an acyclic matching of size eight in the resulting 28-vertex graph. Each 22-vertex seed has two sterile triangles and one surviving square; neither selected center is a square exterior neighbor, and both opposite-spoke conflicts apply. The row ranges and exact geometric checks are fixed by the [projected certificate](../rank18-o22-two-triangles-squarecore-exactone-k2-packs65-191-projected/README.md).

The checker independently builds every literal seed, locates the actual square, pentagons and clean hexagons and verifies the projected verdicts on their full literal geometry. Of 174,086,430 literal masks, the old and pure rules handle 147,027,837 and 5,100,371 respectively. The remaining 21,958,222 masks have freshly checked eight-edge matchings, with independent reconstruction to verify disjoint endpoints and acyclicity. Supplemental audits cover 70,479 disjoint-set checks and 109,396,224 fixed raw masks. No exact fallback was needed.

Including earlier separately proved packs, all k2 packs 0–192 are now closed: 106,758 types, 253,525,955 literal classifications and 31,646,366 direct witness checks. The final 63 packs (193–255) are outside this theorem.

## Guarded replay

Regenerate the exact projected inputs/outputs from the linked certificate. Let `PROJECTED` contain its complete manifests and let `PACKED_INPUT` and `PACKED_OUTPUT` name the regenerated directories. Source and witness receipt sections are included; the large expected summaries regenerate.

```sh
export LC_ALL=C
python3 freeze_exactone_k2_packs65_191_witness.py "$PROJECTED/exactone-k2-packs65-191-preflight.txt" "$PROJECTED/exactone-k2-packs65-191-final.txt" "$PROJECTED/exactone-k2-packs65-191-receipts-SHA.txt" "$PACKED_INPUT" "$PACKED_OUTPUT" fresh-inputs > exactone-k2-packs65-191-witness-preflight.txt
cat review-sections/verifier-*.cpp.part > verifier.cpp
cat review-sections/receipts-*.txt > exactone-k2-packs65-191-witness-receipts-SHA.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verifier.cpp -o verifier
python3 run_exactone_k2_packs65_191_witness.py ./verifier exactone-k2-packs65-191-witness-preflight.txt fresh-inputs receipts-final exactone-k2-packs65-191-witness-receipts-SHA.txt > exactone-k2-packs65-191-witness-final.txt
sha256sum verifier.cpp exactone-k2-packs65-191-witness-{preflight,receipts-SHA,final}.txt
```

| Reconstructed bytes | SHA-256 |
|---|---|
| Source | `936b601b04880371fbc1321f806735b9542c5563997b9025ffbd109fc9217747` |
| Preflight | `c734bbd1cac08aba43b12c85787360d39ba769aadb4bad957da51060dc553c4b` |
| Receipt pins | `f38802a42322a983144a8c3e56690eb29a7bc1ee7359caa42d61b2032209c830` |
| Aggregate | `3560fc1f431a6aa5a3416802990860781637d23e6159983acaf5ef21836e4a65` |

A freshly compiled independent replay regenerated the exact inputs and reproduced all 1,008 pinned receipt bytes in 41.309 seconds. Each process runs alone with 180 MiB address space, 40 CPU seconds and 50 wall seconds.
