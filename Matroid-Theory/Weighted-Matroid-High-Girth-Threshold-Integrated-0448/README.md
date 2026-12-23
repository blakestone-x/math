# Weighted matroid intersections with high-girth factors: strongest threshold theorem

**Independent internal mathematical audits: PASS** | December 23, 2026

## Main result: thresholded weights (0448)

[Proof PDF](01-Thresholded-Weight-High-Girth.pdf) · [TeX](01-Thresholded-Weight-High-Girth.tex) · [Independent audit](audit-01.md)

For the weighted natural-LP intersection of k global matroids, Aharoni–Berger–Guo–Kotlar Conjectures 2.2 and 10.11 ([source](https://arxiv.org/abs/2407.08789)) predict gap at most k−1. Cong–Zhao ([2026 source](https://arxiv.org/abs/2609.21477v1)) prove k−1+1/k in general.

This theorem gives stronger structured bounds. If removing m distinguished factors leaves a known LP gap bound α, and a distinguished matroid of rank r_i contains every set of size at most r_i−s as independent, then the uniform gap is at most α+αs/((s+1)α−s) for α≥s, and at most s+1 otherwise. This yields full conjectured factor k−1 when one such factor has s≤floor(k/2)−1 or at least two have s≤k−2; one paving matroid gives k=4 gap ≤8/3. For fixed m,s and k growing, the bound is k−m−1/(s+1)+O(1/k). The direct threshold algorithm is weakly polynomial with dependence on all parameters using known remaining-matroid LP-relative algorithms, without bounded-rank enumeration.

## Alternative proofs and additional rank condition

- [Single-factor closure method](02-One-High-Girth-Closure-Proof.pdf) ([TeX](02-One-High-Girth-Closure-Proof.tex), [audit](audit-02.md)): independently valid alternative proof, including a different theorem when one matroid is simple of rank at most k and an explicit rank–girth condition. Its earlier paving constants and fixed-parameter algorithm bound are superseded in the overlapping range by the stronger threshold method above.
- [Several-factor closure method](03-Several-High-Girth-Closure-Proof.pdf) ([TeX](03-Several-High-Girth-Closure-Proof.tex), [audit](audit-03.md)): independently valid supporting derivation of the multiple-factor bound and full k−1 range, but its asymptotic constants are superseded by the threshold theorem.

These are not three independent unrestricted conjecture resolutions. The primary threshold argument subsumes overlapping numerical bounds; the closure methods preserve useful distinct reasoning and the separate simple-rank theorem. No sharpness of restricted constants is asserted, no external peer review or Lean formalization is claimed, and the full unrestricted weighted k-matroid conjecture remains open here. The original frameworks and algorithms are credited in each proof.

## Integrity and reproduction

All PDFs were compiled locally from their proof source. A normal LaTeX installation can compile each twice. Verify files using:

```sh
sha256sum -c SHA256SUMS
```

