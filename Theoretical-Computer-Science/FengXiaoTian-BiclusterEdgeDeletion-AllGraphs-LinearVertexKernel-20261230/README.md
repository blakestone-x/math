# A linear vertex kernel for bicluster edge deletion

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact finite diagnostic](verify.js) · [Verification](VERIFICATION.md)

Feng, Xiao and Tian’s [arXiv:2612.35164v1, §8](https://arxiv.org/abs/2612.35164v1) asks whether the quadratic vertex kernel for 2-Club Cluster Edge Deletion on graphs with no triangles or five-cycles can be made linear. The manuscript gives a **6k-vertex kernel**, including bipartite graphs. The underlying theorem applies to deletion to disjoint complete bipartite components on arbitrary simple input graphs using an adaptive false-twin cap and local min-cut computation.

This is a vertex-count bound, not a linear-edge or linear-bit bound, and not a kernel for unrestricted 2-club deletion. The source’s uniform false-twin cap and component-side counting, and earlier Bicluster Editing results, are credited.

