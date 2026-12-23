# Parallel-conflict refinement: one near-uniform factor with deficiency up to k−2

**Independent internal mathematical audits: PASS** (including independent claim-only reconstruction) · December 23, 2026.

[Proof PDF](Parallel-Conflict-High-Girth.pdf) · [TeX](Parallel-Conflict-High-Girth.tex) · [Cold mathematical audit](cold-audit.md) · [Claim-only adversarial audit](claim-only-adversarial-audit.md)

The weighted natural LP for the common independent sets of k matroids has conjectured integrality gap at most k−1.

- For **k≥4**, if **one** of those matroids has rank r and contains every subset of size at most r−s as an independent set, with **1≤s≤k−2**, the weighted natural LP has gap at most k−1. All other matroids may be arbitrary. This extends the earlier deficiency range.
- For **four matroids including one paving matroid**, the upper bound is **5/2**, with a polynomial-time LP-relative rounding algorithm for all ranks.
- For fixed m distinguished factors of fixed deficiency s≥1 and k→∞, the upper bound is k−m−2/(s+2)+O(1/k).
- The core parallel-conflict threshold inequality has a direct polynomial-time rational-weight LP-relative rounding algorithm when the common cardinality threshold h is at least max(2, ℓ), where ℓ is the number of remaining matroids. For lower ranks the broader structured existential k−1 proof uses the earlier audited closure argument; no direct uniform algorithm for that full low-h range is asserted.

The new inequality counts at most one element in a rank-one parallel class per remaining matroid. A fresh claim-only adversary independently reconstructed the main theorem and algorithm before reading our proof, then tested a nearby false claim: the assumption h≥ℓ is genuinely needed. See the adversarial audit for the explicit four-element counterexample if that guard is removed.

## Prior art and limits

[Independent targeted literature gate, 23 December 2026](prior-art.md): no matching result found; mathematical priority remains provisional.

This addresses a broad restricted class of [Aharoni–Berger–Guo–Kotlar Conjecture 10.11](https://arxiv.org/abs/2407.08789); the **unrestricted conjecture remains open**. The [Cong–Zhao 2026 general gap bound](https://arxiv.org/abs/2609.21477v1) is k−1+1/k. The proof also uses the known three-matroid weighted gap bound 2 and these required audited companion arguments:

- [One high-girth factor: closure witness](../Weighted-Matroid-Intersection-One-High-Girth-0441/README.md).
- [High-girth threshold integral theorem and algorithm](../Weighted-Matroid-High-Girth-Threshold-Integrated-0448/README.md).

 The constants here are upper bounds, not asserted sharp.

Internal AI-assisted mathematical review (including independent claim-only reconstruction) is not external peer review or Lean formalization. Mathematical priority remains provisional. The proof is analytical and requires no numerical computation. Rebuild the PDF by running pdflatex twice on its TeX source.

Check artifact integrity with `sha256sum -c SHA256SUMS`.
