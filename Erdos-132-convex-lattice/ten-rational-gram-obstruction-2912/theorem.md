# Ten distances of squared rank five: a rational Gram obstruction

Let $P$ consist of $n\ge21$ distinct sites in the Euclidean plane with exactly ten distinct positive distances. Write $\lambda_i$ for their **squares** (labels), and
$$
 V=\operatorname{span}_{\mathbb Q}(P-P),\quad v=\dim_{\mathbb Q}V,
 \qquad L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\quad s=\dim_{\mathbb Q}L .
$$
Say a distance is rare if it occurs on at most $n$ unordered pairs. Polarization puts every $a\cdot b$ for $a,b\in V$ in $L$: first take differences from a fixed site and then extend rationally. We use the following rational space of symmetric bilinear forms on $V$:
$$
       \mathcal A_{\mathbb Q}=\{G_f:\ G_f(a,b)=f(a\cdot b),\
                                      f\in\operatorname{Hom}_{\mathbb Q}(L,\mathbb Q)\}.
$$
It has dimension $s$ since values on realized differences recover $f$. In a rational basis this is the rational Gram space corresponding to the conjugate span in [2890, §3][2890]: the conjugate embeddings span the complexified dual on the finite rational span $L$ by the orbit argument of [2890, §2][2890]. The ranks below are those of **rational** members, not arbitrary complex linear combinations.

**2912. Theorem (computer-assisted).** Suppose $s=5$ and fewer than two distances are rare. Then $v=6$ and:

1. Every ten sites have at least seven distances; every fourteen have at least eight.
2. Every nonzero member of $\mathcal A_{\mathbb Q}$ has rank at least three.
3. Every nonzero real linear projection onto a line has projected differences of rational dimension at least three.

The result does not require any bound on the number of projective conjugates of the linear projection, or any fourth-power-span condition. In particular if $N$ is the common radical of the fourth-power compressions in [2890, §3][2890] and that fourth-power span has dimension two, then the physical full action $T_2$ vanishes on $N$. Indeed $N$ is rational, and $T_2(N)$ lies in the physical coordinate plane by [2890, (3)][2890]. On rational vectors in $N$ its entries lie in a fixed rational space of real numbers of dimension at most two by the fourth-power orbit dimension. Any nonzero such output would contradict part 3 after taking differences. This last consequence does **not** assert vanishing on the entire physical radical.

We use the published catalogue of Amit and Claude and the cited geometric results, including their computer-assisted inputs. The proof uses a new rational-rank and width check of the ten-site data, projection and label-relation arguments, and a transfer of the two-by-two board of [2785] and [2859] to a rational split form. We do not claim historical priority or a resolution of the squared-rank-five case, order 21, or the unrestricted [Erdős–Pach problem][ep].

## 1. Setup and ten-site data

Assume the hypotheses. By [2890, §1][2890], $v=6$; in particular the sites are not collinear. We use the geometric conclusions there and in [2785, §1][2785] before the split-place specialization: the diameter $D$ is the only rare distance, with at least four pairs, its graph is a forest but not a union of stars and isolates, and no partition into at least two parts with some nonsingleton can have disjoint within- and between-part palettes.

Suppose there is a subset $H$ of ten sites with at most six distances. We use [Amit–Claude v3, Propositions 5 and 6][ac], specifically their exhaustive 228 patterns and 282 normalized solutions, including their irreducible polynomial representations. This imports the completeness and realization computations; we do not rerun their Gröbner basis classification. The [pattern file][patterns] gives the 45 pairs in lexicographic order and the [solutions file][sols] gives normalized **squared** distances, the first pair having square one. As in [the primary code][few], each number-field record has a monic polynomial with constant coefficient first and an increasing-power list for each square. A rational record is taken to have degree one. Write $e$ for the degree and $E$ for the represented field under the choice of real embedding. Use these normalizations separately on the whole ambient set when treating each case.

The [checker](cores.py) reads each record exactly. The labels of $H$ span the full $e$-dimensional rational space $E$, verified by rational row reduction. To obtain the rational affine dimension $v_H$, translate site zero to the origin, write $a_{ij}$ for the square on a pair with $a_{ii}=0$, and use the nine columns of
$$
              2G_{ij}=a_{0i}+a_{0j}-a_{ij}\qquad(1\le i,j\le9).
$$
The rational column rank, expanding each entry into its $e$ rational coordinates, is precisely $v_H$. A rational dependence holds exactly if the physical combination of the nine vectors is orthogonal to all nine and hence zero. Irreducibility and the power basis mean no specialization of ranks is needed for different embeddings.

| Distances | $e$ | $v_H$ | Records |
|---:|---:|---:|---:|
|5|1|2|15|
|5|2|4|2|
|5|3|6|1|
|5|5|9|1|
|6|1|2|184|
|6|2|4|20|
|6|4|8|2|
|6|5|9|1|
|6|6|9|3|

These are 229 records, one per entry in the solution lists (one pattern has two records); weighting each by its field degree gives 282. We never add counts of geometric similarity classes from different normalizations. In particular, the table is used as an exhaustive test, not a claim that all normalized solutions give distinct unlabeled shapes.

For the 199 rational records, also count the minimum number of parallel lines covering the ten sites. Dotting with two independent site vectors gives invertible linear coordinates, so preserves this minimum. Try directions of all pairs: some pair lies on one common line for any covering by fewer than ten parallel lines. For a direction $u$, count distinct values of the determinant with $u$. None has width below three. The exact histogram is:
$$
\begin{array}{c|rrr}
 \text{distances}\backslash\text{width}&3&4&5\\\hline
 5&1&14&0\\
 6&8&148&28
\end{array}
$$

## 2. Excluding the cores

Dimension already excludes $v_H>6$. With $v_H=6,e=3$, the whole rational space $V$ would be spanned by differences in $H$, giving $L\subseteq E$ by the Gram formula, impossible.

**Quadratic records.** Let $e=2,v_H=4$. Choose two independent physical differences in $H$ as coordinate axes, with positive definite Gram matrix $M$ over $E$. Every difference of $H$ has both coordinates in $E$ by inverting $M$. Since $v_H=4$, $V$ contains the entire $E^2$ in these coordinates. Pairing all of $V$ against $E^2$ shows that $L$ contains the $E$-span of both coordinates of every vector in $V$: use invertibility of $M$ over $E$. This span contains one and has $E$-dimension at least two since $v=6$, but at most two since $s=5$. Write it as $E+E\tau$. Then $\tau^2\notin E+E\tau$, or all squares would lie in this four-dimensional rational space.

Translate a site to zero and project the two coordinates to their coefficients of $\tau$. The squared distances for the same metric $M$ in this new plane are the coefficients of $\tau^2$ in the original labels in $E+E\tau+E\tau^2$. Thus each original label has exactly one new value, possibly zero. These coefficients span just one rational dimension: $L$ has dimension five and already contains $E+E\tau$. Not all projected sites coincide since $V$ has dimension six. If some coincide, the fibers give a prohibited partition by zero versus nonzero coefficient. Otherwise the projected set has $n$ distinct sites and at most ten distances with squared rank one, so [2866, Theorem B with its at-most-ten extension][2866] supplies two distinct rare distances. Each comprises entire original labels, giving two distinct rare original distances. This is the real quadratic plane argument also used, for a diagonal metric, in [2906, §6][2906].

**Rational records.** Now $e=1,v_H=2$. Translate one site of $H$ to zero and use a basis of two independent site vectors there. The coordinates of $H$ are rational and their metric is rational. Use brackets for projection to $L/\mathbb Q$, of dimension four. Consider the indexed list
$$
              0,\quad [\lambda_i]\quad
                    (\lambda_i\ \text{not among the labels of }H).
$$
It has at most six entries including zero, even with possible repetitions in the quotient. It spans the four-dimensional quotient and contains zero. Therefore the augmented list formed by adjoining a first coordinate one has rank five and admits at most one independent relation.

For any ambient site $z$ the map on the rational plane of $H$
$$
                 p\longmapsto [z\cdot z]-2[z\cdot p]
$$
is affine and takes the ten sites into this list, by the squared-distance formula. Its linear part cannot have rank two, since that would distinguish all ten. If nonconstant it takes at least three distinct values on $H$ by the parallel-line count: the fibers of a functional on the rational plane extend to parallel real lines. Those three distinct collinear values supply a relation on the augmented list with exactly three nonzero coefficients. Any such triple for any ambient site must use the very same three indices, by uniqueness of the relation up to scale. Consequently the linear images for **all** sites $z$ lie in a single fixed direction in $L/\mathbb Q$ (or all are zero).

Thus dotting with either of the two chosen basis vectors of $H$ puts every ambient site in coordinates belonging to a common rational space of dimension at most two, the preimage of that direction in $L$. This pair of dot products is injective, so $v\le4$, impossible. This finishes the ten-site exclusion.

**Fourteen sites.** By [Amit–Claude v3, Theorem 22][ac] a fourteen-point subset with at most seven distances is a triangular-lattice piece, a regular 14-gon, a regular 15-gon minus one site, or a regular 13-gon with center, up to similarity. There are exactly seven distances by the ten-site exclusion. In the triangular-lattice case their squares are rational in one scale, giving $s\le1+3=4$. For a regular rim of order $m$, any $\varphi(m)$ consecutive side vectors span a rational space of dimension $\varphi(m)$, by the powers of a primitive root of unity. This excludes the last two cases, with at least eight and twelve such vectors respectively. The regular 14-gon spans the full six-dimensional $V$ but all its squared labels in unit circumradius lie in the real cyclotomic field of degree three. Polarization again puts $L$ in that field. This proves part 1.

## 3. A rational form of rank at most two

Suppose $G_f$ is nonzero of rank at most two. Project $V$ onto its rational quotient by the radical of $G_f$ and use the induced nondegenerate quadratic form $Q$ there. Thus on pair differences the value of $Q$ is $f(\lambda_i)$; equal original labels give equal values. After translating one site to zero, the projected differences span the quotient.

First suppose there is no nonzero rational vector with $Q=0$. If some projected sites coincide, the fibers form a prohibited partition since coincidence is equivalent to zero value. Thus all projected sites are distinct. In dimension one there would now be at least $n-1$ distinct values, by distances from the leftmost site. In dimension two, if $Q$ is definite, change sign if necessary to obtain a Euclidean metric with rational squared labels, and argue by [2866] as in §2. Otherwise write $Q$ over the reals as a product of two independent real linear forms. All pair products are nonzero. The signed-products argument of [2644, §1][2644] gives two rare **values**. To recall it, with just one sign the two lists can be made strictly increasing together, so products from each site to later sites strictly increase. With both signs the maximum positive product edges have at most $n-1$ pairs by the ordered source-sink argument there, and reversing the second list gives the same for the most negative product. Either way two original labels must also be rare.

**The split case, allowing ties.** The remaining case is a rational isotropic binary form. It is a nonzero rational multiple of a product $u v$ of two independent rational linear forms, by taking an isotropic direction as a coordinate axis and factoring. In particular the rational numbers
$$
                           (u_i-u_j)(v_i-v_j)
$$
on site pairs are determined by the original labels. We impose **no** distinctness on either projected list or even on the pairs of projected coordinates. Translate the lists and rescale each independently so it consists of integers and has at least one odd difference: clear denominators and divide out common powers of two from the differences. This changes the products by a common nonzero factor.

Take the two-by-two board of parities of these integers. Each occupied cell contains all its original sites. A product is odd exactly across opposite cells. Thus each label is wholly **root** (odd product) or wholly **deep** (even, including zero). Both projections are nonconstant modulo two, so there is a root pair. The root pairs form two disjoint complete bipartite blocks of sizes $(a,b),(c,d)$, ordered with $a\ge b,\ c\ge d,\ (a,b)\ge(c,d)$ lexicographically, allowing zero populations. The largest root length is rare by [2628] summed over the disjoint blocks in which it occurs. Thus it equals $D$. In particular within-cell distances are strictly below $D$.

We detail the transfer of the geometric part of [2859, §3, one slope][2859]. There is **no** assertion that the chosen rational product gives actual squared lengths, or that the original metric or squared-ratio field has a binary place. The maximum row or column size is $a+c\ge11$, using only deep labels. By part 1 there are at least seven deep labels. Write $r$ for the number of root labels, so $1\le r\le3$.

* If $r=1$, every nonempty root block with both sides positive is a star by acyclicity of the diameter graph. This was excluded.
* If $r=2$, the geometric result of [2785, §2][2785] applies. Its inputs are two cross lengths including the diameter, a diameter forest, strict within-cell distances below the diameter and the actual bound $ab+cd\ge n+5$ from one rich length and four diameter pairs. In detail, two anchors allow at most seven opponents, three allow at most four, and four-by-four is impossible there by the complementary-pattern and affine-dependence argument. If $b\ge2$, then $a,c\le7,\ b,d\le3$, totaling at most twenty. Thus $b\le1$ and the pair count requires $d\ge2$. For $d=2$ we have $c\le7$; for $d=3$ we have $c\le4$. This gives $ab+cd\le n+(c-1)(d-1)-2\le n+4$.
* If $r=3$ there are seven deep labels, so $a+c\le13$ by part 1, and
$$
              21\le n\le26,\qquad
              2(n+1)+4\le ab+cd\le\binom n2-7(n+1).
$$
Neither block can contain sizes four-by-seven or five-by-six. If it realizes $D$, use [2807] on the **whole block**, with a cross diameter and at most three cross distances. Otherwise there are at most two cross lengths, so use [2748, geometric bound (1)][2748]. These are exactly the inputs to [2785, §5][2785], with no dependence on the way the forbidden sizes were obtained. Its count leaves only $(n,a,b,c,d)=(21,8,3,5,5)$ and at most five diameter edges. The same section shows that each block then needs at least two diameter pairs by two-length geometry. Since one component is not a star, this leaves two or three nontrivial diameter components on the original 21 sites. Its concluding exclusions apply to these same original sites: for three components they cover both minimum regimes with or without the indicated cuts or seam; for two the remaining four-vertex path and star or two stars are excluded. No inference on a deleted configuration is used here.

This proves part 2 including the case of tied coordinates.

## 4. Projections

Suppose some nonzero real linear projection has rational entry rank at most two on differences. Take it up to scale as the horizontal coordinate. Use the first step of the low-rank projection argument in [2890, §1][2890], before the degree assumption is used. For clarity let $A,B$ denote the rational horizontal and vertical projection spaces of $V$ and $B_0$ its pure vertical section. Then $\dim B_0=6-\dim A\ge4$. For $0\ne b\in B_0$, pairing gives $bB\subset L$, so $\dim B\le5$. At equality all such $bB$ equal $L$, and the stabilizer field of $B$ contains $B_0/b$, thus has degree five since its degree divides five. This makes $L$ a scalar multiple of a quintic field, impossible by [2890, §1][2890].

Hence $B=B_0$ has dimension four and $V=A\times B$ with $\dim A=2$. The product-space argument of [2890, §1][2890] makes $B$ a scalar multiple of a quartic field: for the starting pair $B,B$ with products in $L$ and dimension sum eight, a maximal enlarged second space of dimension five again forces the quintic alternative, while dimension four gives the quartic stabilizer. In particular the rational span of $BB$ has dimension four. Choose nonzero $f:L\to\mathbb Q$ annihilating that span. Then $G_f$ vanishes with a pure vertical argument, so has rank at most two, contradicting part 2. This proves part 3. $\square$

## Verification and sources

Python 3.10 or newer, standard library, assertions enabled. Download the raw [patterns] and [solutions][sols] at the pinned commit without reformatting. Run:

    python3 -IB cores.py L10.json solutions.json | diff -u replay.txt -

With no arguments the script can also read one JSON pair of the raw UTF-8 strings from standard input. The [hash list](antecedents.sha256) gives the exact theorem pins by batch and the upstream files by relative name within the seven-distances directory. The primary [paper][ac] and its [code][few] are references, not scripts run by this test.

[ep]: https://www.erdosproblems.com/132
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[few]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[2890]: https://github.com/blakestone-x/math/blob/ce9d32267032cc05bee7b15ac939df5e5032cd23/Erdos-132-convex-lattice/ten-rank-five-orbit-reduction-2890/theorem.md
[2906]: https://github.com/blakestone-x/math/blob/7f6832f30a389b09d1992a1346957a4ae62bdbd8/Erdos-132-convex-lattice/ten-rank-five-single-fourth-2906/theorem.md
[2866]: https://github.com/blakestone-x/math/blob/abfdf7f48f37f70a015d32fae1281cace75813dc/Erdos-132-convex-lattice/ten-minimum-dyadic-layer-2866/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2785]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
[2859]: https://github.com/blakestone-x/math/blob/b06a1ebb2645e42488b25a98acb1ebcadf09dbb9/Erdos-132-convex-lattice/ten-four-element-place-2859/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[2807]: https://github.com/blakestone-x/math/blob/b31c8fd9c36629f77f122d88287b286792ff2644/Erdos-132-convex-lattice/planar-cross-diameter-three-distances-2807/theorem.md
