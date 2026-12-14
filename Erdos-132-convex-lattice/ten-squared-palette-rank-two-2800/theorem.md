# Ten planar distances of squared rational rank at most two (2800)

Let $P$ consist of $n\ge21$ distinct Euclidean plane sites. Write $\lambda_i$ for their distinct positive **squared** distances, and put
$$
  s=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{\lambda_i\},
  \qquad F=\mathbb Q(\lambda_i/\lambda_1:i\ge1).
$$
A realized distance is **rare** if it occurs on at most $n$ unordered pairs of original sites.

**Theorem (computer-assisted).** If $P$ has exactly ten distances and $s\le2$, then two distinct distances are rare.

**Corollary.** The same conclusion holds for **at most** ten distances for $n\ge21$ and $s\le2$, and with no distance-count restriction for $n=21,22$ and $s\le2$.

Indeed use the [at-most-eight bound][2649] and [nine-distance theorem][2764] for smaller palettes. As in [2785, Corollary][2785], eleven or more distances under a failure cost at least $1+10(n+1)$ pairs since the diameter is rare. At 21 this is too many; at 22 equality would force a unique diameter pair, also excluded there.

This is a low-**squared-palette**-rank theorem for [Erdős–Pach #132][ep], not a rank assumption on the point coordinates. The proof will also show that, independently of $s$, a failure with ten distances at these orders cannot have a separating partition. No arbitrary residue-four assertion, unrestricted order-21 theorem or priority claim is made.

## 1. Separation and scalar fields

Suppose the theorem fails. By [2785, §1][2785] (the initial Euclidean facts, before any local-field steps), the diameter $D$ is rare with at least four pairs; its graph is a forest but not a union of stars and isolates. Every other realized distance has at least $n+1$ pairs. These facts use the actual ten distances, not an order-specific restriction on the diameter graph.

A **separating partition** has at least two nonempty parts, some part nonsingleton, and disjoint within-part and across-part palettes. We exclude it without using the rank hypothesis. The maximum internal length is rare by the planar diameter bound, applied in every part where that length occurs. Thus it must be $D$. The largest part has size at least fourteen by [2620], [2624] and [2626] (in fact they force at least sixteen). If at most two lengths are external, [2748, (1)][2748] applied to that part and its complement forces a singleton complement. Every external length is then rare, a contradiction.

With at least three external lengths, fourteen sites of the largest part have at most seven lengths. They use all seven by [Amit–Claude v3, Theorem 22][ac] or the six-distance bound there. Thus these seven comprise the **full internal palette** of all parts. Apply precisely the palette calculation in [2626, §§1,3][2626]. For the lattice palette $\{1,3,4,7,9,12,13\}$ use squared radius 9; for the regular 14-gon, regular 15-gon minus one vertex, or regular 13-gon with center, use the first chord. In each case the calculation gives no zero among the three-ray Gram determinants with that common palette. Hence the selected shorter radius has degree at most two in each part, and has no external edges. It too is rare. Here only the explicit seven-label tests of [2626] are imported for larger parts, not a change in the scope of its theorem.

Scale $\lambda_1$ to one. If $s=1$ then $F=\mathbb Q$ and the binary-place theorem [2785] applies. For $s=2$ put $F=\mathbb Q(\theta)$ with $\theta$ an irrational normalized square; every label is a rational linear combination of $1,\theta$. Here is the degree argument of [2748, §6][2748] with ten labels. Replace $\theta$ by $T$ in the squares $q_{ij}(T)$, keeping the edge coloring fixed and the diagonal zero. The Gram matrix
$$
   G_{ij}(T)=\tfrac12\big(q_{0i}(T)+q_{0j}(T)-q_{ij}(T)\big),\qquad 1\le i,j<n,
$$
is positive semidefinite of rank two at $\theta$ (a line gives at least $n-1$ lengths). If all order-three minors vanish identically, take rational $T$ near $\theta$, keeping all ten squares positive and distinct and a fixed principal two-by-two block positive definite. Rank is exactly two and the Schur complement of that block is zero, giving a planar realization with rational squares and identical multiplicities. This is impossible by [2785]. This step covers transcendental parameters as well.

Otherwise $\theta$ has degree two or three since a nonzero minor has degree at most three. In degree three use $-1$, of negative norm and zero finite valuations, in [2644, Theorem 1][2644]. In degree two write $F=\mathbb Q(\sqrt d)$ for squarefree $d>1$. If the prime 2 splits or ramifies in $F$, a completion at two has residue field $\mathbb F_2$, covered by [2785]. Thus $d\equiv5\bmod8$, and the completion $K$ at two has residue field $\mathbb F_4$ and $v(2)=1$ in the integer normalization. See [2644, §5][2644]. In particular $\sqrt3\notin F$. Also $\sqrt5\notin F$ since $2+\sqrt5$ would be a unit of norm $-1$.

Normalize planar coordinates to $(x_i,\sqrt\delta\,y_i)$ with $x_i,y_i,\delta\in F$ and $\delta>0$ the nonzero Gram pivot from [2644, §1][2644] (use a horizontal unit pair and polarization). By [2644, §5b][2644] the metric extension $F(\sqrt{-\delta})$ splits at the prime above two **even though two is inert in $F$**: under failure it is biquadratic over $\mathbb Q$, and the two imaginary discriminant factors have opposite splitting signs at two. Thus we can embed this complex coordinate field in $K$. A right isosceles triangle is impossible among the sites. Its ratio of oriented legs would give an element $i$ with $i^2=-1$ in $K$, whereas $(i-1)^2=-2i$ has odd valuation.

## 2. The four-element board

Use the split construction of [2748, §2][2748]. After independent translations and rescalings of the two lists $x_i\pm\sqrt{-\delta}\,y_i$ in $K$, each has integral entries with some unit difference. Write $U_i,V_i$ for the lists; for a pair of square $\lambda$ one has
$$
                     (U_i-U_j)(V_i-V_j)=\Lambda\lambda
$$
with one common nonzero multiplier. Neither list repeats. Place each site at the cell $(\overline U_i,\overline V_i^{\,2})$ over $\mathbb F_4$, where bars mean reduction. Pairs sharing an axis line (a row or column, including a common cell) are **deep**, meaning $v(\Lambda\lambda)>0$. The others are **root** pairs. Their nonzero slope is $(\overline{\Lambda\lambda})^2$ since each nonzero residue has cube one. The class deep or a specific slope therefore collects whole labels. A **label** means one actual squared length.

At least three labels are deep: some row contains six sites, and a planar set with at most two distances has at most five sites by [Erdős–Fishburn, Theorem 1][EF]. Some root pair exists since neither coordinate is constant. The relation equal-or-deep cannot be transitive by the no-separation result; a failure of transitivity yields three occupied cells, after swapping axes if needed and independent affine changes, at
$$
                   P_0=(0,1),\qquad Q=(0,0),\qquad R=(1,0).            \tag{1}
$$
All such changes preserve axis sharing and permute the nonzero slopes. Statements on $U,V$ below use the original coordinates.

Fix a nonzero slope. Its four parallel lines give **blocks**; within a block the pairs of this slope are exactly those between distinct cells. With anchors in two different cells of the block, the ordered pair of squared radii to the anchors is injective on each third cell. Indeed, normalize both coordinate differences from the first anchor by the respective differences between the anchors. For a point in the third cell the resulting coordinates have product $\alpha$ and the product of their complements is $\beta$, the two squares relative to the anchor square. They are roots of
$$
                       T^2-(1+\alpha-\beta)T+\alpha.
$$
Both $\alpha,\beta$ reduce to one, so the two roots have distinct residues by reduction to $T^2+T+1$. The cell specifies the first root's residue and so specifies the point. This is the injectivity used in [2549, geometry][geometry].

Every active slope uses at least two labels. A single label would make any block meeting three or more cells an equilateral triangle of singletons by injectivity. In a two-cell block only a star or $K_{2,2}$ is possible by two-circle intersection. The label is then rare by summing over the disjoint blocks, hence must be $D$. The forest excludes both triangles and four-cycles, leaving only stars, impossible.

## 3. The larger label on any two-label slope is rare

Suppose a slope uses just two labels, which we scale to $1,t$ with $t>1$. Thus $t\in F$, and **within** a cell neither is allowed. In every block we will bound the **number of unordered pairs** realizing the larger label by that block's population. This is automatic with a single occupied cell or if the larger label is absent. With two occupied cells it follows by the bichromatic maximum theorem [2628], with the two cells as the two classes, regardless of within-cell distances.

### Three occupied cells

For clarity, fix one representative $C$ in one of the cells (even if it contains another site), and two sites in each of the other two. Call a pair **repeated** or **mixed** if its radii from $C$ agree or disagree, respectively. We cannot have one repeated and one mixed pair. Here is the argument from [2549, geometry §1][geometry]. Make $C$ the origin, scale the repeated radii to one and name that pair $A_1,A_2$. The full squared cross list in this scale is $1,s$ with $s\ne1$. Name the other two points $B_1,B_2$ with squares $1,s$ from $C$. Each $B_j$ sees both radii to the $A$ pair by the ordered-radius injectivity with anchors $C,B_j$. Set $a=A_1+A_2$, $h=A_1-A_2$. They are orthogonal and nonzero: $h$ by distinctness and $a$ by the first formula below. We have
$$
  a\cdot B_j=1+|B_j|^2-(1+s)/2,\qquad |h\cdot B_j|=|s-1|/2 .
$$
Subtracting the squared norms in this basis gives
$$
     s-1=\frac{(1+s)^2-(3-s)^2}{4|a|^2}=\frac{2(s-1)}{|a|^2}.
$$
So $|a|^2=2$ and $C,A_1,A_2$ form a forbidden right isosceles triangle.

In particular sizes $3,2,1$ cannot be selected: if the pair in the second cell is mixed then every pair among the three must be mixed, impossible. Otherwise all three radii to $C$ agree, and any point of the second cell together with $C$ would have to distinguish three sites using only two remaining choices.

* **Sizes $a,1,1$.** The $a$ sites have different binary assignments to the two singletons, hence $a\le4$. The numbers of larger labels in the four possible assignments are $2,1,1,0$. Any $a$ of them contribute at most $a+1$, and the singleton edge at most one more.
* **Sizes $2,2,1$.** Use $C$ as the singleton. If both pairs are mixed they contribute two larger labels to $C$. To exceed five, all four cross pairs between the doubles must have the larger label. Then the two doubles are perpendicular and bisect one another (each is on the other's perpendicular bisector). Their squared radii from the common midpoint coincide because the sum of squares from $C$ to either pair equals $1+t$. Taking one point of one pair and both of the other now gives a right isosceles triangle.
  
  If both pairs are repeated, their two-by-two cross array is a checkerboard: each row and each column must be mixed by injectivity with $C$. An excess requires all four squares to $C$ to equal $t$. Naming the sites so that $A_jB_j$ is also of square $t$ for $j=1,2$, we get two equilateral triangles $CA_jB_j$. Their oriented ratios
  $$
                       (B_j-C)/(A_j-C)
  $$
  in complex coordinates are **equal**. In fact they are primitive sixth roots and have the same reduction using $U$ (the respective cells agree and the denominators are units); $T^2-T+1$ has distinct reduced roots in $\mathbb F_4$. Thus about $C$ the same rotation by $60^\circ$ or $-60^\circ$ carries $A_j$ to $B_j$. Equality of the two off-diagonal distances forces $A_1,C,A_2$ collinear: for the angle $\phi$ between the two $A$ vectors, $\cos(\phi+\pi/3)=\cos(\phi-\pi/3)$. They are opposite, so both off-diagonal squares equal $3t$, impossible.
* **Sizes $2,2,2$.** Each point sees the two other doubles either both repeated or both mixed. If every point sees both mixed then each two-by-two array has two larger entries. Otherwise let $C$ be a point seeing both repeated. The cross array of the two opposite doubles is then a checkerboard. Every member of either opposite double consequently sees the other mixed, hence also the double containing $C$ mixed. Again there are exactly six larger entries.

These cases exhaust the three-cell blocks by the $3,2,1$ exclusion.

### Four occupied cells

Select one site per cell. For this transversal draw an edge for every occurrence of the larger square $t$. The following are the determinants of the doubled Gram matrices based at the first of the four points, by sorted degree sequence of this graph.
$$
\begin{array}{c|l@{\quad}c|l}
0000&4 &0011&-2t(t-3)\\
0112&-2(t^2-4t+1)&0222&-2t^2(t-3)\\
1111&-4t^2(t-2)&1113&2(3t-1)\\
1122&-2(t+1)(t^2-3t+1)&1223&-2t(t^2-4t+1)\\
2222&4(2t-1)&2233&2t(3t-1)\\
3333&4t^3&&
\end{array}
$$
For example, with squares $q_{ij}$ and base 0 the entries are $q_{0i}+q_{0j}-q_{ij}$. The [checker](verify.py) verifies all 64 arrays at $t=0,1,2,3$, sufficient for these polynomial identities of degree at most three. A zero determinant with $t>1$ can only give $t=3$ and a single edge or triangle. Indeed the irrational possibilities require $\sqrt3$ or $\sqrt5$ in $F$; $t=2$ in case 1111 gives a right isosceles triangle on either longer edge and a third point.

With sizes $a,1,1,1$, inspect the three singleton edges. If none is larger, each remaining site adds only one larger label. If exactly one is larger, any remaining site adds zero or two, and at most one can add two since both edges would go to the very same two endpoints, contradicting injectivity for two such sites. Two larger edges among the singletons are impossible, and three force all additional edges to be smaller. These bounds suffice; in particular any $2,1,1,1$ selection has at most three larger edges.

All remaining blocks have $p=2,3,4$ doubles and the other cells single by the $3,2,1$ exclusion. Choose a uniformly random double to keep in full, independently choosing one site uniformly in each other double. Every cross edge is selected with probability at least
$$
                \frac{2}{p}\cdot\frac12+
                \left(1-\frac{2}{p}\right)\frac14
                   =\frac{p+2}{4p},
$$
the value for two doubled cells. Thus there are at most $\lfloor12p/(p+2)\rfloor=6,7,8$ larger edges respectively, at most $4+p$.

Summing over all blocks proves the stated rarity. In particular at most **one** slope can have exactly two labels. Three active slopes would require at least $2+3+3=8$ root labels, besides at least three deep labels, impossible.

## 4. A three-label cross test, and two slopes

We record exactly what is needed from [2785, §§3–4][2785]. Suppose two disjoint cells in a block use on their cross pairs only squares from a list of three, with the largest $D^2$. All distances inside either cell are strictly shorter than $D$, their squared labels disjoint from the list and together numbering at most seven. Then there is no four-by-seven or five-by-six selection in that block.

Indeed the proof in [2785] uses distinct planar sites, the diameter forest, these within-cell bounds and exclusions, and, on writing the squared list as $m,m+1,m+T$ by a positive scaling, that $T>1$ cannot satisfy either
$$
                        T^2-T-1=0,\qquad T^2-3T+1=0.
$$
The latter tests are the only binary-place input to that local sieve. Here $T$ belongs to $F$ as a ratio of differences of squared labels, and each equation would put $\sqrt5$ in $F$. Thus both tests hold without any claim about roots in $K$. The complementary-column test there uses exactly the largest length and **one** smaller length and the strict within-cell bounds. The collinear cases, all six-column restrictions including singular systems and the final real tests are unchanged. We invoke the [published extension checker][ext] and its proof of coverage on these hypotheses alone. The test allows an entry of the list to be unused in a restriction.

Suppose now exactly two slopes are active. The missing nonzero slope allows at most one occupied cell on each of its four parallel lines. Thus there must be a fourth occupied cell $S$ besides (1) because only one slope occurs on (1). It must be outside both rows and both columns of (1), except in the following cases:

* $S=(1,1)$ gives only one slope.
* $S=(0,u)$ or $(u,0)$, $u\notin\{0,1\}$, leaves each of the two slopes supported on only one pair of cells. By [2628] each of their largest labels is rare, impossible.
* $S=(1,u)$ or $(u,1)$ with $u\notin\{0,1\}$ gives two distinct slopes different from one to the other two cells not sharing an axis line with $S$. Together with $P_0R$ this gives three slopes.

In the remaining case $SQ$ has slope different from both $SP_0$ and $SR$. Therefore $P_0,R,S$ are collinear on the slope of $P_0R$. The other slope is supported only between $Q,S$. Its largest label is rare by [2628], so is $D^2$. Let this slope have $u$ labels and the other $v$. By §3 the other slope has $v\ge3$, hence $2\le u\le4$. Write $q,z$ for the populations at $Q,S$. Then
$$
                          qz\ge (u-1)(n+1)+4.
$$

If $u=2$, both populations must be at least two since a singleton has at most $n-1$ cross pairs. But the geometric bounds [2748, (1)][2748] give product at most twenty. If $u=4$ there are at most three deep labels, so each population is at most seven by [Erdős–Fishburn][EF]; their product cannot reach 70. For $u=3$ at most four deep labels remain, so each population is at most nine by the same source. A product of at least 48 forces both at least six and some at least seven. This contradicts the three-label cross test. Two slopes are excluded.

## 5. One slope: large axis lines

With one nonzero slope, necessarily one in (1), only the two-by-two board on indices 0 and 1 can occur. A cell outside both rows and columns sees $P_0,Q$ at two distinct nonzero slopes; a new entry inside these rows or columns was already analyzed in §4. Some axis line carries at least eleven sites, and we may take one of maximum population. This line meets both its cells: with three or four occupied cells any cell has another occupied cell on at least one of the two axis lines through it, so a line consisting of only that cell cannot be a maximum.

We need these two exclusions:

1. An axis line meeting both cells and containing at least eleven sites cannot use at most six distances.
2. An axis line meeting both cells and containing at least fourteen sites cannot use at most seven distances.

For the first take **ten** sites on that line including at least six in one cell and at least one in the other. We use the exact [Amit–Claude v3, Propositions 5 and 6][ac] catalogue, with its published completeness and algebraic enumeration as in [2785, §1][2785]. There are 228 patterns and 282 normalized squared-length solutions, not necessarily different up to similarity. The [checker](verify.py) reads the exact [patterns] and [solutions][sols], enumerating all records. As in [the upstream code][few], the 45 edges are in lexicographic order; each record describes either rational squares, or coordinate vectors in increasing powers of a root of a monic polynomial, with the first square equal to one. A polynomial of degree $e$ accounts for $e$ choices in the solution count.

* Every nonrational record's label vectors span the **whole** monomial coordinate space by rational elimination. Thus its defining root is in the field of squared ratios, and we use here the catalogue's field degrees (see also [Amit–Claude v3, §4, Table 2][ac]). There are respectively $1,2,2,3$ records of degrees $3,4,5,6$, impossible in $F$. The quadratic discriminants are nonzero rational squares times 3 or 5, in 17 and 5 records respectively, again impossible.
* The 199 rational records all have a monochromatic triangle, hence an equilateral triangle. Normalizing the least square to one, the spectrum is $1,3,4,7,9$ with no further entry in 15 records, or with one further entry $12,13,16,19$ in respectively $53,129,1,1$ records. In particular these integers include at most two even entries.

For the second exclusion take fourteen sites on the line, again with at least six in one cell and one in the other. By [Amit–Claude v3, Theorem 22][ac] the possibilities other than triangular-lattice subsets are a regular 14-gon, a regular 15-gon minus one vertex, or a regular 13-gon with center. Ratios of consecutive directed rim edges would put a primitive root of unity of order 7, 15 or 13 in $K$, squaring in the first case. This is impossible: reduction to the three-element multiplicative group preserves odd order (a nontrivial root of odd order reducing to one would contradict the geometric-series identity). All the lattice possibilities have normalized integer squares $1,3,4,7,9,12,13$, again with only two even entries.

Here is the common contradiction. In either remaining case all complex ratios of directed differences among the selected sites belong to $\mathbb Q(\sqrt{-3})$. For the lattice this follows by taking the lattice vectors $1,e^{i\pi/3}$ in an oriented frame up to similarity. For the ten-site catalogue, use a side of the equilateral triangle as horizontal unit: all normalized squares are rational, and dot products with the two equilateral side vectors give each position in their rational span. Both conjugate complex ratios are represented in $K$ by the two coordinates before axis recoding; translations and independent scalings cancel in ratios. Conjugation preserves valuation on this subfield. Indeed for a primitive cube root $\omega$, its reduction is outside $\mathbb F_2$ by its polynomial, so for rationals $x,y$ not both zero the valuation of $x+y\omega$ equals $\min(v(x),v(y))$, and likewise with $\omega^2$.

In the coordinate varying along the axis line (before reduction and squaring), a difference within one cell has positive valuation and a difference between the two cells is a unit. The ratio of the same differences in the other coordinate therefore also has positive valuation. Multiplying shows that **every** within-cell squared label has strictly higher valuation than an across-cell one. In the normalized integer lists this forces all within-cell squares to be even. At least six sites in one cell would thus have at most two distances, impossible. This proves both exclusions.

## 6. The last two-by-two board

The maximum axis population is at least eleven, so §5 forces at least seven deep labels. There are thus two or three root labels. All root pairs are exactly the pairs in two disjoint complete bipartite blocks on opposite cells. The greatest root label must be $D^2$ by [2628] summed over these two blocks.

With two root labels use the **geometric** argument of [2785, §2][2785] verbatim. Its inputs are strict within-cell distances below $D$, the diameter forest, the two bipartite blocks on a population of size at least 21, and a root count of at least $n+5$ (one rich label and at least four diameter pairs). In particular it uses no binary-field obstruction to a polynomial root.

With three root labels there are exactly seven deep labels, so §5 bounds the maximum axis population by thirteen and $n\le26$. Apply the three-label cross test of §4 to both blocks. For explicitness, sort the populations in the opposite pairs as $a\ge b,\ c\ge d$, with $(a,b)\ge(c,d)$ lexicographically. The two-by-two geometry gives maximum axis population $a+c$, and the original multiplicities give
$$
        2(n+1)+4\le ab+cd\le\binom n2-7(n+1).
$$
These are precisely the board hypotheses of [2785, §5][2785], including zero populations and the two cross exclusions. That calculation leaves only $(n,a,b,c,d)=(21,8,3,5,5)$, with at most five diameter pairs. The rest of that section is Euclidean: both blocks need at least two diameter edges, the number of nontrivial diameter components is two or three, and the cited original-site order-21 theorems exclude both cases. No residue-field assertion is imported at this last step.

This exhausts the cases and proves the theorem. $\square$

## Reproduction

Use Python 3.10 or later with assertions enabled. The two data files are the **raw**, byte-preserved [pattern file][patterns] and [solution file][sols] of Amit–Claude at the commit below. The checker enforces their exact Git blob SHA-1s and uses only the standard library. Run

    python3 -IB verify.py L10.json solutions.json | diff -u replay.txt -

Alternatively omit both arguments and put a JSON array of the two verbatim UTF-8 file strings on standard input. The checker certifies the §3 determinant table and §5 extraction, not the completeness of the cited classifications or a fresh replay of the separate geometric results. The [2785 extension checker][ext] has no input files and is used with its original published coverage argument as specified above.

[ep]: https://www.erdosproblems.com/132
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[2764]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/exact-nine-rank-four-2764/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[geometry]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/geometry.md
[EF]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[few]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[2620]: https://github.com/blakestone-x/math/blob/6edce2671b1b0878f95809548cdeb4d921a8e95e/Erdos-132-convex-lattice/all-order-separating-max-nine-2620/theorem.md
[2624]: https://github.com/blakestone-x/math/blob/cd0908951c939afe7e200ace7a671d7ed869ff13/Erdos-132-convex-lattice/all-order-separating-ten-eleven-2624/theorem.md
[2626]: https://github.com/blakestone-x/math/blob/6ca44cf4af64fac2ecc2b074767f1508a7121b51/Erdos-132-convex-lattice/all-order-separating-twelve-fifteen-2626/theorem.md
[2785]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
[ext]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/extensions.py
