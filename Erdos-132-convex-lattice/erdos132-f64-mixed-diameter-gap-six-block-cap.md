# The mixed-diameter gap branch has at most six parallelogram blocks

Use the hypotheses of the [pinned gap-incidence theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md): a hypothetical 17-point eight-color configuration, all pairs at the root of a split residue-\(\mathbb F_{64}\) place, the seven hues forming a binary affine basis, and the mixed diameter hue \(d\) outside their odd relation. The two actual squared colors of \(d\) have gap valuation \(e=v(2)\); apply the published geometry inputs for this branch (including distinct diameter steps, no four collinear and no seven concyclic). Every actual shorter color has multiplicity at least 18.

**Result.** The number \(P\) of binary parallelogram blocks is at most six, with no restriction on binary affine site-span dimension. Therefore the above branch cannot have site-span dimension seven, where the pinned theorem already excludes \(P\le6\).

Indeed, the published gap-incidence theorem gives one distinct diameter edge per block, a common monochromatic hue \(\rho\), no internal \(\rho\) edge on any block, and an odd number of \(\rho\) neighbors in each block from each outside site. Write \(m_\rho\) for the number of \(\rho\) edges. Exactly six actual shorter colors other than \(\rho\) must each use at least 18 edges, and diameter multiplicity is at least \(P\). Therefore \(m_\rho\le136-6\cdot18-P=28-P\).

Suppose \(P\ge7\); then \(m_\rho\le21\). Any four blocks through one site would have pairwise disjoint exclusive triples, since two different blocks meet in at most one site. Each pair of exclusive triples needs at least three \(\rho\) edges between them: each site of the first triple needs a neighbor in the opposite block and cannot use the common center, as it is internal to its own block. The four triples thus require at least \(3\binom42=18\) different edges. Each of the four sites outside the union of these blocks needs another \(\rho\) edge into that union, requiring at least 22 edges in total. Hence each site's block membership \(w_x\) is at most three.

Write \(d_x\) for its degree in the \(\rho\) graph. Each site lies outside at least \(P-3\ge4\) blocks and needs a neighbor in each; one neighbor can belong to at most three of them. Thus \(d_x\ge2\) for **every** site, not just for sites in a chosen family of blocks. Sum the incidences \((x,y,T)\) in which \(xy\) is a \(\rho\) edge, \(x\) is outside block \(T\), and \(y\) is inside it. Every one of the \(P\) blocks has 13 outsiders, so the count \(I\) is at least \(13P\). No \(\rho\) edge is internal to any block, so each ordered neighbor of \(y\) gives exactly \(w_y\) such incidences. Hence
\[
 \begin{aligned}
 I=\sum_x w_xd_x
  &=6m_\rho-\sum_x (3-w_x)d_x\\
  &\le 6(28-P)-2\sum_x(3-w_x)\\
  &=6(28-P)-2(51-4P)=66+2P.
 \end{aligned}
\]
Here \(\sum_x w_x=4P\) counts every four-site block, and \(3-w_x\ge0\) permits the substitution \(d_x\ge2\). Combining the inequalities gives \(11P\le66\), a contradiction to \(P\ge7\).

This simple incidence bound supersedes the separate seven- and eight-block case checks for the stated hypotheses. The dimension-seven corollary additionally invokes the Walsh and multiplicity conclusions of the pinned gap-incidence theorem; the new upper bound itself does not. The general all-root F64 case and higher-dimensional configurations with at most six blocks remain open.
