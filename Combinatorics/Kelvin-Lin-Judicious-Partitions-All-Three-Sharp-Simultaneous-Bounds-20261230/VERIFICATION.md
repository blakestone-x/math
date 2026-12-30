# Verification

## Primary source and prior scope

Yindong Lin, *Sharp simultaneous and weighted bounds for judicious partitions of graphs*, [arXiv:2612.46745v1](https://arxiv.org/html/2612.46745v1), 29 December 2026. Section 5.2 explicitly asks for one partition satisfying all three inequalities. The source's separate Theorems 1.1 and 1.2, and the sharp constant and Bollobás–Scott Problem 4 resolution, are credited. The proof uses specified source lemmas and strengthens the source's weighted induction, not a replacement proof of its main results. The classical Bollobás–Scott joint bipartition and bottleneck bounds and earlier Xu–Yu, Liu–Xu and Kuang–Wang results are credited. Targeted title, identifier, equivalent formulation, recent 90-day and older-literature searches found no matching all-three strengthening; adjacent Lin–Zeng hypergraph meeting-edge results are distinct. This is not a guarantee of priority.

## Independent analytic checks

Three separate nonauthor analytic reconstructions passed. Each verified induction bases and fractional thresholds, the gamma difference and active-range derivative decrement, the exact retained-slack deletion inequality, both child-maximum branches, the two-low-degree lemma, the initial maximum-cut repair, ordinary independent-set deletion and the exceptional clique correction, and the final sharp total bound. The referee and prior reviewer also checked the source dependencies directly, including the precise hypotheses of Lemmas 2.5 and 4.5. These are internal mathematical audits, not external peer review.

## Exact diagnostics

- Author Python/SymPy checker: **PASS** seven exact symbolic identities, 9,994 parameter checks for (7le kle10000), and 33,861 nonempty labeled graphs on at most six vertices for the new low-degree lemma. SHA-256 of the executed raw file: `0b67e6b86e73ce4a527d9842c5769823931407fed97a10b0d7c266d2400f9563`. A separate referee executed the same raw checker and obtained identical results.
- Independent JavaScript checker: **PASS** 2,131,012 nonempty labeled graphs on at most seven vertices, 14,882,049 exact vertex-degree predicates, and 99,994 exact BigInt gamma checks for (7le kle100000).

Reproduce with `python checker.py` (requires SymPy) and `node independent-checker.js`. These are finite algebra/local-lemma corroborations, not enumeration of feasible partitions or substitutes for the unrestricted analytic proof.

## Build

The final five-page manuscript was compiled twice using pdfLaTeX without undefined references or overfull boxes; rendered pages were visually inspected.

Independent root replay matched both exact checker outputs; staged SHA-256 checker.py 0b67e6b86e73ce4a527d9842c5769823931407fed97a10b0d7c266d2400f9563 and independent-checker.js f6e14ae1b0bd518011f9c794b673686f6cc099c34219cc2450d7a53fb66f29c7. Root rebuilt unchanged TeX SHA b5df50411518760cbbfa628ba97a1c1bb9928857da3243cfed95eb2e15dc7e4c twice, five pages rendered and inspected.
