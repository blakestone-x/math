# Nineteen sites at a split binary residue place

For a planar set $P$ of nineteen distinct sites, let $F\subset\mathbb R$ be a field containing all ratios of nonzero **squared** distances. If the sites are noncollinear, normalize a squared length to one. Let $\delta$ denote the Gram determinant of two independent differences in this normalization, taken up to squares in $F^\times$. Call a realized distance rare if it occurs on at most 19 unordered pairs.

**Theorem.** For noncollinear $P$, suppose $F$ embeds in a characteristic-zero complete discretely valued field $K$ with residue field $\mathbb F_2$, and the metric splits there, i.e. $-\delta$ is a square in $K$. Then at least two distinct distances of $P$ are rare.

No restriction on the degree of $F$, the base ramification or the number of distances is assumed. The collinear case holds without any field hypothesis: at each fixed length a site has at most one neighbor to its right. Our statement concerns the split case only. It is not an unrestricted solution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

For context, the earlier [seventeen-site binary-residue argument][binary] used a grid over an enlarged local field in the split case. At nineteen sites the recent small-core gates permit the original two-by-two board. We first prove the two-label cross bounds needed on that board. These bounds concern arbitrary real configurations, without local hypotheses. No historical priority is claimed.

## 1. Cross bounds for two distances

Let $A,B$ be disjoint finite planar sets. Suppose all distances across $A,B$ belong to a common list of two distinct positive numbers. Without any requirement on distances within either side, we have
$$
\begin{array}{c|cccc}
 |A|\text{ at least}&2&3&4&5\\ \hline
 |B|\text{ at most}&8&6&5&4.
\end{array}                                                     \tag{1}
$$

Two anchors allow four assignments of radii, each giving at most two circle intersections. If three anchors are collinear, the projection of every $B$-site onto their line is the midpoint of some pair of anchors: two distances must agree. Write $a,b>0$ for the successive gaps. The absolute difference of the two distinct squared lengths at these three midpoints is, in some order, $a(a+b), ab, b(a+b)$. All are positive. The prescribed difference fits at most two midpoints, with at most two possible heights each. This already bounds $|B|$ by four.

Use three noncollinear anchors otherwise. The tuple of three squared distances modulo a common additive constant specifies a site uniquely by taking differences of the equations. Thus the two constant patterns yield at most one site. If $|B|\ge7$, all six nonconstant patterns must occur. Let $o$ be the circumcenter of the anchors. Complementary nonconstant patterns give antipodal sites $o\pm u$, since differences of squared distances are linear in the site relative to $o$. Subtract their triples of squared distances: each is the fixed nonzero squared-radius gap times a sign vector, and also a list of three scalar products of $-4u$ with the centered anchors. The three possible sign vectors with one plus and two minuses are linearly independent (determinant $-4$), impossible for a map from a plane. This proves the second column.

Now suppose four anchors see at least five $B$-sites. No triple of those anchors is collinear by the earlier bound. Choose affine dependence coefficients $w_i$ on the four anchors $a_i$, so $\sum w_i a_i=0$, $\sum w_i=0$ and every coefficient is nonzero. For any $p\in B$,
$$
                  \sum_i w_i|p-a_i|^2=\sum_i w_i|a_i|^2 .
$$
Writing each square as the smaller option plus the fixed gap times a bit, we have at least five distinct bit patterns at the same weighted sum; patterns are distinct by trilateration. Complement the bits with negative weights. We now have at least five subsets of four indices, all of the same sum with strictly positive weights. They form an antichain. It cannot contain a singleton: the rest would be an antichain on the other three indices and have size at most three. Indeed among subsets of three indices singletons and pairs can contribute at most three incomparable members (a pair avoiding a specified singleton is unique), and either extreme subset rules out all others. By complementation there is no triple either. Thus all the subsets are pairs. Among at least five of the six pairs, for any two indices there is a third forming an included pair with both, so all four absolute weights are equal.

The original coefficients therefore have two of each sign. The common weighted bit sum before complementation is zero, so $\sum_i w_i|a_i|^2=0$. Equal sums for the two pairs of anchor vectors give a parallelogram, and equal sums of their squared norms make its diagonals equal, so it is a rectangle. Of the six allowed patterns, two are constant and can account for only one site together. This proves the third column. Finally, if both sets had size at least five, every four anchors would be a rectangle. A noncollinear triple has at most one completion to a rectangle (the right angle, if present, is unique), a contradiction.

## 2. The original binary board

Assume fewer than two rare distances. The [diameter-forest reduction 2199][topo] gives a forest of all diameter pairs; in particular the diameter $D$ is rare. Hence **every** other distance has at least 20 pairs. With 171 pairs altogether this gives at most nine distances.

Translate a site to the origin and rotate so a site at normalized distance one from the origin is at $(1,0)$, choosing that site pair initially. Polarization puts every dot product of sites and differences in $F$. Thus the sites have coordinates $(x_i,\sqrt\delta\,y_i)$ with $x_i,y_i\in F$ for a common $\delta>0$ in $F$: take $\sqrt\delta$ equal to a nonzero vertical component in absolute value, and use its dot products. The determinant of the corresponding basis is nonzero, and all difference vectors have $F$-coordinates in that basis; hence any other Gram determinant as in the statement differs by a square in $F^\times$.

Use the embedding into $K$ and choose $s\in K$ with $s^2=-\delta$. The two coordinates
$$
                     u_i=x_i+s y_i,\qquad v_i=x_i-s y_i
$$
satisfy $(u_i-u_j)(v_i-v_j)=|p_i-p_j|^2$ with the right side interpreted in $K$. For either coordinate, the pairwise differences are all nonzero. Translate the two lists separately by their first entries and rescale them separately by powers of a uniformizer so that the smallest valuation of a difference in each list is zero. This is possible even if the two minima occur on different pairs. The coordinates are integral, their reductions each use both residues, and the products still represent the actual squared distances times one common nonzero factor.

Form the board of population counts by the two reduced coordinates:
$$
                        \begin{pmatrix}a&b\\c&d\end{pmatrix}.
$$
A product has valuation zero exactly across opposite cells, so the union of these cross pairs consists of whole distance classes. Call them root labels. At least one occurs: if there were no opposite occupied pair, the occupied cells would lie in one row or column. The root pair graph is the disjoint union of $K_{a,d}$ and $K_{b,c}$, omitting isolated vertices. The word “root” does not specify an order among the physical lengths.

The following uses the published repository classifications with their stated computer-assisted and imported catalogue dependencies; no new enumeration of geometric cores is assumed.

* Every row or column misses all root labels internally. At least one row has size at least ten. Three or more root labels would leave at most six labels there, impossible by [2521][ten], which gives at least four rare distances for sets of order nineteen with at most nine distances containing a ten-site six-distance core (at most six, not necessarily exactly six).
* If there are two root labels, every row and column has size at most thirteen, by [2513][fourteen] applied to any fourteen sites within one row or column. They would have at most seven distances.

If there is only one root label, it is rare: a monochromatic complete bipartite graph with both parts of size at least two has both parts of size at most two by two-circle intersection, so its edge count is at most its vertex count. The same count holds for a star. Thus this sole root label is $D$. The diameter forest excludes $K_{2,2}$, so its full nontrivial part consists of one or two stars. The one-star case is covered by [2244, part 2][one] at nineteen sites; the two-star case by [2215][two], including a single edge as a star. Both allow arbitrary isolates.

## 3. Exhaustion of the two-label boards

Permute rows and columns so $a$ is largest. If $a\ge9$, then $d\le1$ by (1), and $b,c\le13-a$ by the row and column cap. Thus $19=a+b+c+d\le27-a\le18$, impossible. All entries are at most eight.

For either opposite pair of cells let their sizes in increasing order be $u\le v$. By (1), $u\le4$, and the bounds on $u+v$ for $u=0,1,2,3,4$ are respectively $8,9,10,9,9$. To total nineteen, one opposite pair must have sizes $2,8$. Both other entries are at most five by the row and column cap, so are $4,5$. This forces 36 root pairs.

The two root labels cannot both be different from $D$, since then at least 40 pairs would be required. Thus one of them is $D$. The eight sites opposite two anchors must realize the full four assignments of the two radii, each at both possible intersections. In particular both $(D,D)$ intersections must occur. For anchor distance $h\le D$, their mutual distance is $\sqrt{4D^2-h^2}\ge\sqrt3D>D$. This final contradiction proves the theorem.

## Reproduction

With Python 3.10 or later, run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checks enumerate the four-index antichains and all ordered population boards before the diameter test; the proof of these counts above is independent of the script.

[topo]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md

[one]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md

[two]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md

[ten]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md

[fourteen]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/fourteen-site-cores-in-nine-distance-sets-2513/theorem.md

[binary]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-grid/rare-distance-all-residue-F2-17.md
