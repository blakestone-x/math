# Exact contacts in bounded-width connected partitions

We give the exact maximum total number of contacts of any m chosen vertices in a graph of treewidth at most k with q connected parts, simultaneously for all k≥1, m≥0 and q≥1. Every extremum occurs already in a graph of pathwidth at most k.

The exact formula is:
- m(q−1) for min(m,q)≤k;
- k(m+q−k−1) for k≤m≤q, q≥k+1;
- (k−1)m+(k+1)q−k(k+1) for m≥q≥k+1.

We also determine the exact first finite high-contact threshold r=k: the maximum is (k+1)(q−k) for q≥k+1, with no such vertices for smaller q. For each fixed higher threshold r>k, the maximum number with ≥r contacts has sharp linear coefficient (k+1)/(r−k+1) for k<r<2k, and k/(r−k) for r≥2k, with bounded additive error.

Source: [Wawrzyniak, arXiv:2612.49321v1](https://arxiv.org/html/2612.49321v1), contact definition and planar extremal results. The classical chordal completion and simplicial elimination facts and source minor-closed leading-coefficient theorem are credited. This does not solve the general excluded-minor problems of Section 5, nor does it claim exact finite-q values for r>k.

- paper.tex: complete analytic proofs.
- checker.js and checker-output.txt: exact recurrence and fan diagnostics.
- threshold-checker.js and threshold-checker-output.txt: layer, cyclic replacement, and path-power diagnostics.
- VERIFICATION.md: audit and reproducibility details.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
