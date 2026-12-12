# Small block counts throughout the mixed-diameter seven-hue branch

Use the [uniform mixed-diameter theorem](https://github.com/blakestone-x/math/blob/49b8c44f22c6033b505e2deb91d579c750957a3f/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-uniform-dimension-eight.md): 17 real planar points in a split all-root residue-\(\mathbb F_{64}\) model, seven active hues forming an affine basis, exactly eight actual squared distances, seven shorter distances each used at least 18 times, no four collinear points and no seven concyclic points. The only mixed hue contains the actual diameter and a shorter length; let \(\nu\) be its normalized squared gap valuation and \(e=v(2)\).

**Theorem.** The number \(P\) of binary parallelograms is at most four at \(\nu=e\), and at most three at \(\nu=e/2\). At any other gap valuation it is zero by the earlier geometry theorem. These are dimension-independent necessary conditions in this branch, for either membership of the diameter hue in the odd palette relation. They do not exclude the higher-dimensional configurations left by the uniform dimension floor.

## Full gap: transfer of the four-block cap

At \(\nu=e\), the uniform theorem gives pairwise block intersections of size at most one, at least one distinct diameter edge per block, and a fixed mono hue \(\rho\) with no internal edges in a block and odd incidence from each outsider to every block. Hence \(m_\rho\le28-P\), because the other six shorter colors consume at least 108 edges, and every \(\rho\)-degree is at most six by the circle bound. The hue-\(\rho\) graph is four-cycle-free: the nonzero split norm fiber has distinct pair sums, so the four step vectors of a monochromatic four-cycle agree in opposite pairs, making its four sites a binary parallelogram. No block contains a \(\rho\) edge. These are exactly the properties used in the [weighted six-block bound](https://github.com/blakestone-x/math/blob/6101a4f6e308967c54cbaab60899e8429be80fd8/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-six-block-cap.md), the [five-block equality argument](https://github.com/blakestone-x/math/blob/93dbff1bb085a9a267d99fcf178fdfc64335b966/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-five-block-cap.md) and the [five-block finite contradiction](https://github.com/blakestone-x/math/blob/93dbff1bb085a9a267d99fcf178fdfc64335b966/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-four-block-cap.md), once the common hue and incidence properties have been established. Thus their conclusion \(P\le4\) transfers without any assumption on the diameter hue's odd-relation membership.

## Half gap: an analytic three-block cap

The [all-hue half-gap theorem](https://github.com/blakestone-x/math/blob/49b8c44f22c6033b505e2deb91d579c750957a3f/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-half-gap-all-hues.md) gives \(P\le5\), pairwise block intersections of size at most one, and a common absent-inside mono hue \(\rho\) with odd outsider incidence. Distinct blocks each supply at least two distinct diameter edges, so \(m_\rho\le28-2P\). Write \(w_x\) for the number of blocks containing \(x\), and \(d_x\le6\) for its \(\rho\)-degree. Counting each edge from its exterior endpoint to each block containing its interior endpoint gives
\[
 I=\sum_x w_xd_x\ge13P.
\]
This identity holds because a \(\rho\) edge has no block containing both endpoints.

Suppose \(P\ge4\). Then \(w_x\le3\) everywhere: four blocks through a point have four disjoint exclusive triples. Between each pair of these triples, each of the three sites of the first triple needs a \(\rho\) edge to the second triple, since their center is unavailable. That uses at least 18 edges. The four points outside their union need at least four further edges into that union. The resulting 22 exceeds \(m_\rho\le20\). Let \(n_j\) count sites of weight \(j\). The degree-sum identity is
\[
 I=4m_\rho+\sum_{w_x=3}d_x-\sum_{w_x\le1}(2-w_x)d_x,\qquad
 2n_0+n_1=34-4P+n_3 .
\]

For \(P=5\), any two weight-three memberships meet in at most one of the five blocks, so there are at most two such sites. A site with \(w_x\le1\) lies outside at least four blocks and needs at least two \(\rho\) neighbors, since a single neighbor belongs to at most three blocks. Therefore
\[
 I\le4\cdot18+6n_3-2(14+n_3)\le52<65 ,
\]
a contradiction.

For \(P=4\), there is at most one weight-three site because any two three-subsets of four intersect twice. If there is none, every site of weight zero or one has degree at least two, and \(I\le4\cdot20-2\cdot18=44<52\). Otherwise denote the unique weight-three site by \(h\). Weight-zero sites still have degree at least two. A weight-one site of degree one must use \(h\) as its sole neighbor, since it must see the other three blocks. Its membership is the singleton block omitted by \(h\). There are at most four such leaves. It follows that
\[
 52\le I\le4\cdot20+6-2(18+1)+4=52.
\]
All the bounds must be equalities. In particular \(h\) has degree six, the four sites of the block it omits are all weight-one leaves attached to \(h\), and every weight-zero site has degree two. Any other neighbor of \(h\) must have weight zero: a neighbor's membership must be disjoint from the three blocks containing \(h\), and all four singleton candidates are already leaves. Thus there are two weight-zero neighbors of \(h\). For either of them, the only remaining neighbor would have to belong to the omitted block, since \(h\) cannot serve it. Its four sites are leaves whose sole neighbor is \(h\), a contradiction.

This eliminates \(P=4,5\) and proves \(P\le3\) at half gap.
