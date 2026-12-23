# Weighted matroid intersection with one high-girth factor

**Independent internal proof audit: PASS** | December 23, 2026

[Proof PDF](Weighted-Matroid-Intersection-One-High-Girth.pdf) · [LaTeX source](Weighted-Matroid-Intersection-One-High-Girth.tex) · [Independent audit](cold-audit.md)

This proves a substantial restricted case of the weighted natural-LP integrality-gap conjecture, Aharoni–Berger–Guo–Kotlar Conjectures 2.2 and 10.11 ([primary source](https://arxiv.org/abs/2407.08789)). The recent general upper bound by Cong and Zhao is k−1+1/k ([September 2026, Theorem 1.1](https://arxiv.org/abs/2609.21477v1)); the desired general bound k−1 is still open.

## Main results

- If **one** distinguished matroid of rank r has every set of size at most r−s independent, with 1≤s≤floor(k/2)−1, the gap is at most k−1 even when all other k−1 matroids are arbitrary.
- For one paving factor (s=1), a stronger uniform bound k−1−(k−3)/(k(k−1)) holds, asymptotically at most k−3/2+O(1/k). For four matroids with one paving factor, the explicit bound is 27/10.
- For fixed s, the upper bound is k−1−1/(s+1)+O_s(1/k).
- A separate sufficient rank–girth inequality and one simple rank≤k matroid also imply the conjectured bound.
- Deterministic LP-relative algorithms for the stated explicit factors follow by exact enumeration at bounded distinguished rank and the prior truncation/LP algorithms at larger rank, polynomial oracle time for fixed k,s and rational weights.

These are **restricted structural results**, not a solution of the unrestricted weighted k-matroid conjecture. No sharpness claim is made for the new constants. Cong–Zhao's tight-chain, strict-extreme-point and closure aggregation framework is credited explicitly; the new step is the closure deficit for small sets and its combination with truncation.

The proof has independent internal mathematical review, not external peer review or Lean formalization. The included PDF was rendered from the source; `sha256sum -c SHA256SUMS` verifies the publication packet.


**Stronger integrated companion:** [Thresholded-weight and several high-girth factors](../Weighted-Matroid-High-Girth-Threshold-Integrated-0448/README.md) supersedes several numerical gap bounds and gives a direct polynomial-time LP-relative algorithm. This earlier independent closure proof remains available.
