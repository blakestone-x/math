# Exact three-sphere degree minima 7, 8 and 9

**Result.** In the notation of Laughing Bear and Wang, for each d=7,8,9, all three vertex minima λ(3,d)=Λ(3,d)=λ*(3,3,d)=d+5.
The minima are 12, 13 and 14 vertices. The degree-seven lower bound answers their explicit open question in Corollary 3(4) and Remark 7(b) of [arXiv:2612.47738v1](https://arxiv.org/html/2612.47738v1). The 12-vertex degree-seven upper construction is their prior K7.

The lower bound is independent of enumeration. A singleton colour fibre has degree at most floor((N−3)/2); a two-vertex fibre has degree at most 2 floor((N−4)/2). The potential degree-eight equality at 12 vertices then forces a cube of small-class triangles and a parity contradiction in a six-vertex four-edge bipartite graph. The resulting lower bounds apply to arbitrary simplicial maps from connected closed oriented combinatorial three-manifolds.

The upper witnesses for degrees eight and nine are explicit *integral* 4-polytopes, with 48 and 51 facets. All five signed target-facet counts certify their degrees. The same spheres have direct legal bistellar-move certificates from the source's K6, independent of the convex hull realization. No numerical assumption enters the final proof.

- paper.tex / paper.pdf: complete arguments, integral coordinates, and finite certificates.
- checker.py: Python 3 standard library only. Run python checker.py.
- VERIFICATION.md: verification and scope.

The checker enumerates all 715 and 1001 candidate tetrahedra, computes all 16,445 orientation determinants exactly, and verifies 37 legal bistellar moves plus independently propagated facet orientations. The degree-eight and degree-nine signed counts are directly verified rather than inferred from the search that found the examples.

**Limits.** No general higher-degree or higher-dimensional formula, and no claim for degree ten. This is a source-relative research result and has not been externally peer reviewed. Classical degree counts, earlier constructions, and the prior K6/K5/K7 are credited. Wang's October 2026 Zenodo full text was not directly accessible in the priority search, so absolute priority over unavailable literature is not asserted.
