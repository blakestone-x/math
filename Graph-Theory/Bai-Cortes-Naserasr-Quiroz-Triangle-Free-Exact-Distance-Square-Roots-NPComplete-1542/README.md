# Triangle-free exact-distance square-root recognition

This paper answers the question after Theorem 1.2 in [Bai–Cortés–Naserasr–Quiroz (2024)](https://doi.org/10.1016/j.disc.2023.113493): recognizing triangle-free exact-distance square roots is NP-complete, even when the input has exactly two connected components, one a nontrivial clique and the other with a universal vertex. Every triangle-free root of such input must be connected, bipartite and of diameter at most four.

The earlier authors' bipartite NP-hardness reduction is credited, not reclaimed. A parity-of-even-walks lemma shows that the same inputs cannot acquire nonbipartite triangle-free roots; this resolves the extra triangle-free question. The proof also gives an explicit many-one connected Edge Clique Cover preparation.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art comparison](PRIOR-ART.md)
- [Supplementary exact graph checker](check.js), replay with `node check.js` (33,867 labelled graphs on one through six vertices, including 6,228 triangle-free graphs; 2,888 two-component clique cases checked; see [replay](replay.json)). Computation is illustrative only; the proof is analytical.

Internal independent mathematical checks are not external peer review. Priority remains provisional after targeted literature and archive checks. No claim about unrestricted or ordinary square roots.

- [Independent mathematical audit](AUDIT-1.md)
- [Independent complementary audit](AUDIT-2.md)
- [SHA-256 checksums](SHA256SUMS)
