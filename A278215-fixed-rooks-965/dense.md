# Exact fixed-cardinality rook mobility near and beyond the optimum

For an h-by-w board, let M(k) be the maximum number of legal origin–destination moves by exactly k rooks of the same color. The square model is [Kagey's OEIS A278215](https://oeis.org/A278215). Put p=2(h+w)−4, the number of boundary cells.

For h,w≥4 the exact maximum is 4(hw−k)−2(p−k) on p−4≤k≤p, and 4(hw−k) on p≤k≤hw. For h,w≥8 the preceding band p−8≤k≤p−4 also has the exact unrestricted maximum 4(h−2)(w−2)+8. For h,w≥5 the count of maximizing fixed-coordinate boards for k=p−q, 0≤q≤4, is binomial(4,q)·2^q; for k≥p the count is binomial((h−2)(w−2),k−p).

## Capacity-two prefix bound

As in [batch 963](https://github.com/blakestone-x/math/blob/68a7f9fda97532e96a6893fa22d4409addaefc5f/notes/Fathom-proof-batch-2026-12-10-963utc.md), count empty directed boundary prefixes with multiplicity and call their number P. The move count equals 4(hw−k)−P.

At every row or column end select prefixes of lengths 1 and 2, except at the ends located on corners of its side, choose only length 1. The family size is 4(h+w)−8=2p. For h,w≥4 the width-two strips do not overlap opposing strips. A noncorner side strip has selected load two at depth zero and one at depth one. In each 2-by-2 corner, horizontal and vertical loads sum to two at every cell, by the local length caps [1,2] in both directions. Elsewhere the load is zero. Therefore P+2k≥2p: each selected prefix is empty or uses at least one rook incidence, and each rook creates at most two such incidences.

When k=p−q and 0≤q≤4, take the whole boundary except any q corners. The missing corners generate two empty prefixes each and there are no others. For k≥p, take the boundary and any prescribed number of interior cells to achieve P=0. The plateau preceding this band follows from the rook-count distribution of the extremizers in 963, which supplies a maximum-mobility board for every count p−8 through p−4.

## Equality placements

If P+2k=2p, every unselected prefix contains a rook, each selected prefix has at most one, and all rooks have selected load two. When h,w≥5, every perimeter cell outside the corner blocks is forced occupied: the first unselected prefix there has length three and its depth-one and depth-two cells are unsaturated. The only other occupied cells can lie in the four 2-by-2 corner blocks.

At a corner let the first row have occupancies a,b and the second c,d, with the first row and first column on the exterior. The depth-one local row and column have selected length two and first unselected length three. That third cell is unsaturated at dimension at least five, so b+d=c+d=1. The first row and column must contain a rook: a+b,a+c≥1. These constraints give exactly two motifs of size two (the diagonal and off-diagonal) and one motif of size three (all but the inward corner). The corner choices are independent, since the nearest unselected prefixes are already serviced in their side neighborhoods. Each of q two-rook motifs saves one rook from the full boundary and supplies two empty prefixes, giving the count in the theorem.

For P=0 all length-one directed prefixes must be nonempty, so the perimeter is forced. Conversely it guarantees P=0. Choosing the remaining k−p cells in the interior gives the stated binomial count. No formula is claimed for the entire interval between the proved sparse band and the plateau.
