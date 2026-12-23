# Exact fair maximum-weight matching at width two and two weights

This paper answers **Open Problem 1, Section 5** of [Benedek, Biró, Kern, Pálvölgyi and Paulusma, Mathematical Programming 214 (2025), 723–758](https://doi.org/10.1007/s10107-025-02200-9).

**Theorem.** Among maximum-weight matchings, attaining a specified efficient positive target allocation exactly is strongly NP-complete even with width two, two prescribed distinct positive rational reciprocal arc weights, and a planar bipartite subcubic compatibility graph. Every country can have exactly two vertices and every maximum matching can be perfect. The target need not be core; the separate constant-country-count problem is not claimed resolved.

- [Paper (PDF)](paper.pdf) and [LaTeX](paper.tex)
- [Source and literature gate](PRIOR-ART.md), [independent direct archive gate and alternate proof check](PRIOR-DIRECT.md)
- Two independent internal mathematical audits: [Peres](AUDIT-PERES.md) and [Matroid](AUDIT-MATROID.md)
- [Supplementary graph-level matching replay](check.js), [replay instructions](REPLAY.txt), and [SHA-256 manifest](SHA256SUMS)

The theorem is analytical, not inferred from finite tests. This is internally verified mathematics, not external peer review or a Lean formalization. Novelty remains provisional; no clinical or deployment outcomes are claimed.
