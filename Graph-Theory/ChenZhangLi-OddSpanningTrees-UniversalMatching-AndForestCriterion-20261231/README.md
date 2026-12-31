# Odd spanning trees with prescribed clique matchings

[Five-page manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Finite check](check.py)

Chen–Zhang–Li's [2026 paper](https://arxiv.org/abs/2612.42630) asks when every edge can be included in an odd spanning tree. We give an exact clique-matching threshold, a finite characterization for their Problem 6.3, and an explicit large-clique criterion.

- A prescribed clique matching of r edges extends to an odd spanning tree in every graph with a dominating clique of size k and fixed remainder H exactly when **o(H) + 2b(H) < k − 2r** (with the stated two-vertex exception).
- All-edge extension is characterized using only partitions and spanning forests of H.
- When k ≥ |V(H)| + 4, universal all-edge extension holds exactly when H has no component isomorphic to K₂.
- An infinite counterexample family shows why scalar slack in the original existence condition does not suffice for arbitrary edges.

The unrestricted matching/minimum-degree Problem 6.2 is not solved here.
