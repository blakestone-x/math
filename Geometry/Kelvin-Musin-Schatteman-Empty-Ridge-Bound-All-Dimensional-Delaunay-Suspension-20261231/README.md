# All-dimensional counterexamples to Schatteman's separate empty-ridge bound

For every dimension d≥3 there exists a rational-coordinate sphere-generic simplicial convex d-polytope with d+5 vertices and exactly d−1 globally empty neighboring ridges, fewer than the proposed d.

The d=3 counterexample and exact eight original coordinates are entirely due to Musin ([arXiv:2612.44925v1](https://arxiv.org/abs/2612.44925v1), Theorem 1.1 and §3.6). The new proof uses thin Euclidean one-point suspension, preserving either ordinary or farthest Delaunay triangulations, with a special vertex condition controlling boundary facets and enabling iteration in every dimension. A final rational generic perturbation preserves the exact count. Classical combinatorial one-point suspension and regular triangulation correspondence are fully credited.

Two independent internal mathematical reviews passed; exact determinant diagnostics corroborate the base and finite higher-dimensional fixtures. External review remains pending. See paper and `VERIFICATION.md`. Run `node checker.js` and `node independent-base-checker.js` for reproducibility.

This disproves the **separate empty-ridge assertion** in every d≥3, not the separate full-ridge assertion or the combined 2d assertion. No sharp empty-ridge minimum above d=3 is claimed. The earlier lower bound of two each and d+1 combined in [Akopyan–Glazyrin–Musin–Tarasov 2011](https://arxiv.org/abs/0906.3823v4) remains intact.


[Manuscript PDF](manuscript.pdf) | [LaTeX source](manuscript.tex).
