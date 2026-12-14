# No corner components and at least two wall-free chambers in a connected ten-square minimum (2833)

Let \(Q=(0,1)^2\). Take a **global** minimizer of \(L=\frac12\sum_{i=1}^{10}P(E_i;Q)\) over all labeled BV partitions with every label area \(1/10\). The square wall is not charged. Assume each label of this minimizer has exactly one geometric chamber in its regular open representative. This assumption is on the minimizer, not on the class of comparison partitions.

Following [2700][top], let \(x\) be the number of nondominant corner components of its internal interface graph (including wall tips but excluding the walls), and let \(q\) be the number of original geometric chambers with no positive wall trace.

**Corollary.** \(x=0\) and \(q\ge2\). In particular the internal interface graph is connected. There is no claim of label connectedness for arbitrary minimizers, no exclusion of \(q=3\) here, and no conclusion about an optimal perimeter or the Cox candidate.

**Proof.** Suppose \(x>0\). [2814][incompat] forces \(q=0\), counting original wall-free chambers inside a pocket as well as outside it. [2817][larger] then forces \(x=1\) with just one single-label quarter-disk pocket. Its crosscut meets adjacent walls perpendicularly, and its actual exterior chamber is a single other label, by the corner-component structure in [2700][top]. In the present connected-label class both chambers have area \(1/10\).

Fill the two chambers and their common open seam into their physical open union \(U\). The seam's wall endpoints are not in \(U\); its open points are interior points of \(U\) because the seam locally separates just those two geometric chambers. Up to a square isometry, \(U\) is a bounded open set in the positive quadrant and contains a quarter disk of radius \(r=\sqrt{4/(10\pi)}\) of exactly half its area. [2821][fence] gives a cut of \(U\) into two equal masses with relative perimeter strictly less than \(31r/20<\pi r/2\), shorter than the old seam. Retain all outside labels. Along the outer boundary of \(U\), all original interface pieces are already charged; each is still charged at most once after the reassignment, and the square walls are never charged. Thus this is a globally admissible equal-area competitor with strictly smaller \(L\). Contradiction. Therefore \(x=0\).

By [2700][top] there is exactly one dominant component meeting the four walls, and every other internal graph component is a corner component. With \(x=0\) the graph is connected. If \(q=0\), the all-wall single-tree exclusion [2721][tree] applies. If \(q=1\), the exact connected, one-wall-free-chamber exclusion [2794][one] applies. Hence \(q\ge2\). \(\square\)

This is a logical combination of the stated immutable results, using no new enumeration or numerical estimates. In particular it does not use any proof about \(x=0,q=2\) or \(q=3\).

[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[incompat]: https://github.com/blakestone-x/math/blob/991e7e41943bafcfa7abd211b70780a999e41c19/Square-Partitions/ten-square-corner-wall-free-incompatibility-2814/theorem.md
[larger]: https://github.com/blakestone-x/math/blob/3a7348d6bed1d89a397aa6a30b66efd2b72f0595/Square-Partitions/ten-square-wall-priced-corner-pruning-2817/theorem.md
[fence]: https://github.com/blakestone-x/math/blob/35b0676ffd4bbefb9956ddd213dfc7c299e5d0c4/Square-Partitions/ten-square-quarter-pocket-half-fence-2821/theorem.md
[tree]: https://github.com/blakestone-x/math/blob/97b514b7a00f13036361aac9e57dae046b9000c5/Square-Partitions/ten-square-connected-all-wall-tree-2721/theorem.md
[one]: https://github.com/blakestone-x/math/blob/ab333e424f4e3138be2e53b715b815fb5711f1f9/Square-Partitions/ten-square-connected-one-interior-all-words-2794/theorem.md
