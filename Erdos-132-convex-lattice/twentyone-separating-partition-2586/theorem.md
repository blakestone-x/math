# Separating partitions at twenty-one sites

A length of a finite planar set is **rare** if at most as many unordered pairs realize it as there are sites. A partition is **separating** if it has at least two nonempty parts, some part has at least two sites, and no realized length occurs both within a part and across two different parts.

**Theorem.** Let \(S\) be a set of 21 distinct planar sites with fewer than two rare lengths. If \(S\) admits a separating partition, then \(S\) realizes exactly ten lengths and the largest part of that partition has size at least ten and at most thirteen. If a part has thirteen sites, it alone realizes at least seven lengths.

In particular any such partition has at least seven within-part lengths if its largest part has size thirteen. The theorem is conditional on separation; it does not exclude the surviving sizes, configurations without a separating partition, or all failures at 21 sites.

## Pair counts and parts of size at most nine

Let \(D\) be the global diameter, and \(t\) the greatest part size. The [diameter-forest reduction][forest] implies that the graph of \(D\)-pairs is a forest. Thus \(D\) is rare and every other realized length occurs at least 22 times. There are 210 pairs in all, so \(1+10\cdot22>210\) gives at most ten lengths. Every length realized within parts contributes its whole multiplicity there. The [separated cluster theorem][clusters], valid at this order, excludes \(t\le5\).

Write \(M\) for the number of within-part pairs. For \(t=6,7,8,9\) its respective maxima are \(48,63,66,75\): fill parts to size \(t\) with at most one smaller nonempty remainder. Moving a site from the smaller of two nonfull parts to the larger increases the sum of the binomial pair counts, so this really maximizes \(M\).

Use the planar few-distance classifications and three-ray tests stated in [2540, §1][pr], with their cited Erdős–Fishburn theorem. At \(t=6,7\) a largest part realizes at least three distances. At \(t=8,9\) it realizes at least four. Consequently:

- For \(t=6,7\), \(M<66\) forces precisely three within-part lengths, including \(D\): three non-diameters would need 66 pairs and four labels including the diameter would need at least 67. Each largest part realizes all three.
- For \(t=8\) four lengths would need at least \(1+3\cdot22=67>66\) pairs.
- For \(t=9\), \(M\le75\) forces precisely four within-part lengths, including \(D\), and the largest part realizes all four. Four non-diameters need 88 pairs and five labels including \(D\) need at least 89.

At \(t=6\), each six-site part must have at least two \(D\)-pairs. Otherwise its single \(D\)-pair can be removed in two ways, deleting either endpoint. Each resulting five-site configuration has at most two lengths and hence is a regular pentagon. They share four sites, so three sites fix their common circle and one shared site fixes the full regular pentagon on that circle. The two deleted endpoints would then coincide. With exactly \(z=1,2,3\) six-site parts, the other parts have size at most five; filling them as before gives \(M\le45,46,48\) respectively. Thus \(M-2z\le43,42,42\) respectively, all less than the 44 pairs needed by the two non-diameter lengths.

At \(t=7\) the regular heptagon's diameter cycle is impossible. The only other type is a regular hexagon with its center, giving the full internal squared palette \(1,3,4\) in one scale. At \(t=9\) only type \(B\) of [2540, §1][pr] has its diameter graph acyclic, giving the full internal squared palette \(1,3,4,7\), again in one scale. In these palettes the three-ray tests of [2540, §1][pr] bound, respectively, the degree at squared length \(3\) or \(4\) by two in **every** part in that common scale. The tested length occurs within a largest part, differs from \(D\), and by separation occurs on no across pair, hence is globally rare. This completes the exclusion of \(t\le9\).

## The number of lengths and the upper bound on \(t\)

If there is just one site outside a largest part, every across pair meets that site, so every across length is rare and equals \(D\). The other 20 sites lie on its radius-\(D\) circle. Their mutual distances are at most \(D\), so each pair of rays has minor angle at most \(\pi/3\). Unwrap about one ray into \([-\pi/3,\pi/3]\); the total span is at most \(2\pi/3<\pi\), and the extreme pair reduces it to at most \(\pi/3\). One extreme now sees 19 strictly increasing chord lengths. This contradicts the ten-length bound. Thus at least two sites lie outside a largest part.

If \(S\) has at most nine lengths, no ten-site subset can realize at most six lengths: the [ten-site core distribution][core] applies at order 21 and gives five rare lengths in its only such similarity class. Since \(t\ge10\), at least seven lengths occur within a largest part, leaving at most two across lengths. But two distinct exterior sites using at most two radii each can see at most \(2\cdot2^2=8\) common sites: each ordered pair of positive radii gives at most two intersections of circles with distinct centers. This contradicts \(t\ge10\). We have proved that \(S\) realizes exactly ten lengths.

Suppose \(t\ge14\). By [Amit–Claude v3, Theorem 28][ac], \(g(6)=13\), so a largest part uses at least seven lengths. At most two across lengths are again impossible by the two-anchor count. Thus there are exactly seven within-part lengths and exactly three across lengths. [Amit–Claude, Theorem 1][ac] gives \(g(7)=16\), so at least five distinct sites lie outside the part. Their Theorems 1, 16 and 22, including the paragraph following the proof of Theorem 22, put this part into one of two collections, up to similarity:

1. A circular set \(R_{14}\), \(R_{15}\), \(R_{15}\) minus a vertex, or \(R_{13}\) with its center, where \(R_j\) is a regular \(j\)-gon. Each contains at least 13 sites on a common circle. A point off that circle's center meets at most two of its sites at each fixed radius, since the two circles have distinct centers. Hence only the center could see the part at three lengths or fewer.
2. A subset of one of the triangular-lattice templates \(E_1,E_2,F\) of that paper. An outsider seeing at least 14 sites at at most three radii is equidistant from some three of them; these are noncollinear, since three distinct collinear points cannot lie on a circle. It is therefore one of the triple circumcenters of the entire template. The exact calculation below shows that in each \(E_1,E_2\) only the origin can see at least 14 of the parent template sites in three length buckets, and in \(F\) no circumcenter can. This upper bound remains valid when only a subset of a template is occupied.

Each collection allows at most one exterior site, a contradiction.

Finally suppose a thirteen-site part uses at most six lengths. It uses exactly six by \(g(5)=12\) from [Amit–Claude, Theorem 28][ac], and there are at most four across lengths regardless of what any other part contributes internally. That theorem gives just \(R_{13}\), \(R_{12}\) with its center, and the triangular-lattice template \(H\). In either circular type only the center could satisfy the four-radius bound, by the same two-circle argument on at least 12 rim sites. In \(H\) any outsider with at most four radii is a circumcenter of a triple because \(13>2\cdot4\). Its center is not one of the 13 sites of \(H\); the exact maximum for four buckets among those exterior centers is only 12. In both cases eight distinct outsiders are impossible. This proves the claim.

## Exact circumcenter replay

The coordinates and norms are those of the primary source: \(N(a,b)=a^2+ab+b^2\), and \(H\) consists of the sites with \(N\in\{0,1,3\}\). The verifier lists the modifications defining the three other templates. It considers every noncollinear template triple. For difference vectors \(e=Q-P,f=R-P\), write \(A=N(e), C=N(f), B=(N(e+f)-A-C)/2\). When \(AC-B^2\ne0\), the unique triple center is \(P+\lambda e+\mu f\), where \(\lambda=C(A-B)/(2(AC-B^2))\) and \(\mu=A(C-B)/(2(AC-B^2))\); these solve the two equidistance equations. For each center it takes the sum of the largest three, or largest four for \(H\), squared-distance bucket sizes. For \(E_1,E_2,F\) the count may include distance zero, which only increases the bound when a nominal outsider is a missing template site. For \(H\) all template sites are occupied, so their center positions are excluded. All calculations are rational.

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). This checks the small integer part-profile counts and the template circumcenter step; it does not reprove the cited few-distance classifications or core catalogue. No priority or full #132 resolution is claimed.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[clusters]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[pr]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[core]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
