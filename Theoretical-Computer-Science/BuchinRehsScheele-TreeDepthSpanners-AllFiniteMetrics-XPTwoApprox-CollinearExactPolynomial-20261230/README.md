# Tree-depth constrained spanners: metric approximation and exact line optimization

Two algorithms strengthen the tree-depth spanner results of Buchin–Rehs–Scheele (ISAAC 2026, arXiv:2609.22082):

- **Arbitrary finite metric:** factor-two approximation to minimum dilation with tree-depth bound k, in `2^{O(k)} n^{k+O(1)}` arithmetic operations. Source Theorem 16 was stated for planar points with an exponent exponential in k. The new virtual-copy relaxation needs only the input distance matrix; disjoint-star contractions return a graph on the original sites.
- **Line metrics:** exact minimum dilation and witnessing graph in `O(n^6 log n)` arithmetic operations, even if k is input. The interval projection lemma makes the failed-component recursion exact without virtual sites.

The source's star-failure recursion and Steiner contraction are credited. This is not an exact algorithm for arbitrary metrics or the plane, an FPT claim, or an improvement below approximation factor two. For n≥2,k=1 no finite solution exists.

Read `manuscript.pdf` and `VERIFICATION.md`. Run `python verify.py` for reproducible exact finite diagnostics.
