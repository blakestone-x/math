# Sharp sparse edge-budget linearity

**Status:** Two independent internal mathematical/source audits passed. Priority and external peer review remain provisional.

This [theorem](paper.md) completes the at-most-edge-budget worst-case linearity question from the Crespelle HDR: with n vertices and at most m edges it is uniformly Theta(1+U/log(U+2)), U=min(n,1+sqrt(m)). The proof also gives the same sharp order for exact m up to half density, not an exact high-density upper in terms of missing edges. A degree-sensitive common partition lemma and dyadic assignment of graph edges supply the upper bound; dense cores give the lower bound.

It completes the sparse extension alongside the [contiguity and ratio theorem](../Sparse-Density/README.md), one research program. [Audit A](audit-a.md), [Audit B](audit-b.md). Earlier unrestricted order and source question credited. No unsupported dense complement linearity claim.
