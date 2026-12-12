# Rank 18: exact witness closure of k2 packs 1–63

For every six-single-subdivision decoration of each of these 34,848 fixed types, its decorated 28-vertex graph has an acyclic matching of size eight. These 504 blocks are separate from the four pilot packs. The sole surviving square has neither selected triangle center as an exterior neighbor, so its four exterior spokes are eligible and both opposite-spoke conflicts apply.

The literal verifier rebuilds the seed and recovers the exact sterile triangle, square and core geometry for each row. It recomputes the square, pentagon and hexagon classifications from the actual graph and checks exact projected counts and folds. For the 9,289,354 direct masks it reconstructs the decorated graph anew, checks all eight matching edges and their distinct endpoints, and validates the induced forest. Audits cover 34,335 independent disjoint-set checks and 54,698,112 raw masks. There was no fallback.

| Types | Active | Literal post-pentagon masks | Old hex | Pure hex | Direct witnessed |
|---:|---:|---:|---:|---:|---:|
| 34,848 | 33,969 | 75,879,903 | 64,382,485 | 2,208,064 | 9,289,354 |

Together with the four earlier disjoint pilots, 37,060 k2 types are now closed, with 79,439,525 literal mask classifications and 9,688,144 direct witnesses. Other k2 packs and unrestricted rank 18 are not included.

## Reproduce

First regenerate the exact projected manifests and counted directories with the [projected certificate](../rank18-o22-two-triangles-squarecore-exactone-k2-packs1-63-projected/README.md). Set `PROJECTED` to its reconstructed manifests and `PACKED_INPUT`, `PACKED_OUTPUT` to its regenerated directories.

```sh
export LC_ALL=C
python3 freeze_exactone_k2_packs1_63_witness.py "$PROJECTED/exactone-k2-packs1-63-preflight.txt" "$PROJECTED/exactone-k2-packs1-63-final.txt" "$PROJECTED/exactone-k2-packs1-63-receipts-SHA.txt" "$PACKED_INPUT" "$PACKED_OUTPUT" fresh-inputs > exactone-k2-packs1-63-witness-preflight.txt
cat review-sections/verifier-*.cpp.part > verifier.cpp
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verifier.cpp -o verifier
python3 run_exactone_k2_packs1_63_witness.py ./verifier exactone-k2-packs1-63-witness-preflight.txt fresh-inputs receipts-final review-sections/exactone-k2-packs1-63-witness-receipts-SHA.txt > exactone-k2-packs1-63-witness-final.txt
sha256sum verifier.cpp exactone-k2-packs1-63-witness-{preflight,final}.txt
```

| Reconstructed artifact | Expected SHA-256 |
|---|---|
| Source | `c1060d041ff2ed234adc8d154c1cfdc3f476e726d3bb76358937b99397228586` |
| Preflight | `549581f3e8afa84fe98ee4c0abcbba378ae1eaf5fcab1456bdbfbd45fc1b9db6` |
| Aggregate | `419953688a568139434b17fa0dab2e996396e5366a95cb20b1ecf62a418c101f` |

The fixed runner checks all 504 receipt hashes. Workers run sequentially, each under 180 MiB address space, 40 CPU seconds and 50 wall seconds. The new C++20 build independently reproduced all input and output bytes; literal replay took 23.289 seconds.
