# The mixed-diameter gap branch has at most five parallelogram blocks

Keep the hypotheses of the [pinned mixed-diameter gap-incidence theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md): the 17-site eight-color case, split all-root residue-\(\mathbb F_{64}\) completion, seven hues forming an affine basis, mixed diameter hue outside the odd palette relation, gap valuation \(e=v(2)\), and each shorter actual color occurring at least 18 times. The geometry and multiplicity conclusions of that theorem apply. The [first weighted-incidence bound](erdos132-f64-mixed-diameter-gap-six-block-cap.md) already gives \(P\le6\), in any binary affine direction dimension. **In fact \(P\le5\)**, again with no dimension hypothesis.

Suppose \(P=6\). The \(\rho\)-edge multiplicity is at most \(28-P=22\). Distinct blocks intersect at most once, \(\rho\) is on no internal block edge, and each outsider of every block has at least one, and always an odd number of, \(\rho\) neighbors within it.

## At most three blocks through a site

If four blocks shared a site \(v\), their four exclusive triples would require at least \(3\binom42=18\) \(\rho\) edges between them. The four sites outside their union require at least four more edges into that union. Therefore all 22 edges are accounted for. Each outside site has exactly one \(\rho\) neighbor, and that neighbor must be \(v\) to serve all four blocks. A fifth block through \(v\) would need its three other sites outside the union, by the pairwise intersection limit; it would then contain an internal \(\rho\) edge. Every additional block thus omits \(v\), so to serve the four outside sites with sole neighbor \(v\), it must contain all four of them. But then \(v\) has four \(\rho\) edges to that block, violating odd parity. Thus all block memberships \(w_x\) are at most three.

## Equality forces incompatible membership counts

Write \(d_x\) for the \(\rho\)-degree of a site \(x\). For \(w_x\le2\), the site lies outside at least four blocks and each neighbor belongs to at most three, so \(d_x\ge2\). The weighted incidence inequality still holds because for \(w_x=3\) its deficit coefficient is zero:
\[
 78=13P\le I=\sum_xw_xd_x
       =6m_\rho-\sum_x(3-w_x)d_x
       \le 6\cdot22-2(51-24)=78.
\]
It is therefore an equality at every step. In particular \(m_\rho=22\), every site with \(w_x\le2\) has degree exactly two, and each site that is outside a block has **exactly one** \(\rho\) neighbor within it. Thus for every vertex its neighbors with positive memberships have masks partitioning the complement of its own membership mask among the six blocks.

Let \(n_j\) be the number of sites of weight \(j\). Each weight-zero site has two neighbors, which must both have weight three and carry complementary three-subsets of the blocks. No three-subset can occur as a membership mask of two distinct sites, since two of those blocks would then meet at both sites; hence complementary pairs are disjoint. At most one zero-weight site uses any given pair, since two such sites and their shared neighbors would form a four-cycle, which is forbidden in the \(\rho\) graph by the pinned theorem. We have \(2n_0\le n_3\).

A weight-one or weight-two site has no weight-zero neighbor, because its other single neighbor could then cover at most three of the at least four blocks outside it. A weight-three site has at most three positive-weight neighbors, whose nonempty masks partition a three-element complement. In the degree sum count all \(2n_0\) contributions at weight-zero vertices and again the \(2n_0\) opposite endpoint contributions of their edges, then the positive-induced contributions. This gives
\[
      44=2m_\rho\le4n_0+2(n_1+n_2)+3n_3=34+2n_0+n_3 ,
\]
so \(2n_0+n_3\ge10\). But \(n_0+n_1+n_2+n_3=17\) and \(n_1+2n_2+3n_3=4P=24\) give \(n_2=7+n_0-2n_3\ge0\). Combining with \(2n_0\le n_3\) gives \(n_3\le4\), and then \(2n_0+n_3\le8\), a contradiction.

This proof uses the incidence bounds and four-cycle prohibition, not the dimension-seven Walsh analysis. The exact mixed-diameter gap branch in binary dimension seven remains excluded by combining the upper bound with the pinned lower bound \(P\ge7\). This is not an exclusion of all larger-dimensional cases; it reduces that branch to at most five blocks.
