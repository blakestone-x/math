# A dyadic color-space obstruction for nine distances and squared rank three

**2753. Theorem (computer-assisted).** Let $S$ consist of $n\ge21$ distinct sites in the Euclidean plane, with exactly nine positive distances. Write $\lambda_1,\ldots,\lambda_9$ for their **squares**. If
$$
              s=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}
                        \{\lambda_1,\ldots,\lambda_9\}\le3,
$$
there are at least two distinct realized distances each occurring on at most $n$ unordered pairs.

The new case treated here is $s=3$. We do not assume the squared ratios belong to a number field, or bound the residue degree or ramification at two. The finite check works with abstract kernels for products in a three-dimensional binary vector space, not a list of small finite fields. This is a restricted result for [Erdős–Pach #132](https://www.erdosproblems.com/132), not an unrestricted solution or a priority claim.

## 1. Inputs and the dyadic diagram

Call a label **rare** if it has at most $n$ pairs. A label always means one actual positive squared length. We use the published results below including their stated classification and computer-assisted inputs. For $s\le2$ use [2748, Theorem B][2748]. Let $s=3$ and suppose the conclusion fails. We record these consequences:

* By [2748, §§1–2][2748], the diameter $D$ is rare, its graph is a forest, and that graph cannot consist only of stars and isolates. All non-diameter labels have at least $n+1$ pairs. There is no separating partition: a partition into at least two parts with at least one nonsingleton part, with disjoint palettes for within-part and between-part pairs. These consequences use those sections' geometric results **before** any local-field restriction.
* A subset missing at least three labels has size at most eight, by [2533][2533]: a nine-site set on at most six labels at these ambient orders would force at least five rare distances or be impossible.
* If all pairs across two nonempty disjoint sets use at most two labels, and both sets have at least two sites, their size product is at most twenty. Indeed for smaller size $2,3,4$ the maxima for the other size are $8,6,5$, while smaller size at least five is impossible by [2748, (1)][2748]. This is a geometric fact independent of the residue field.

Put $v=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(S-S)$, not necessarily $s$. The sites are noncollinear, since a line would give at least $n-1$ distances. If $v\ge5$ then $v>3s/2$, so by [2496, §2][2496] the squared palette after a similarity spans a real cubic number field. All squared ratios belong to that field. Take $a=-1$ in [2644, Theorem 1][2644], of negative norm and zero finite valuations, a contradiction.

Suppose $v\le4$. Scale to $\lambda_1=1$, put $F=\mathbb Q(\lambda_i:1\le i\le9)$, and use the coordinates $(x_i,\sqrt\delta\,y_i)$ of [2748, §2][2748], with $x_i,y_i,\delta\in F$ and $\delta>0$. Indeed, take the unit pair as horizontal baseline, use dot products for $x_i$, and take $\delta$ to be the square of a nonzero vertical coordinate, obtaining $y_i$ from a second dot product.

The finitely generated characteristic-zero field $F$ embeds into a finite extension of $\mathbb Q_2$. Map a finite transcendence basis to algebraically independent members of $\mathbb Q_2$ (at each step the algebraic closure of the countable field generated so far is countable, whereas binary expansions give uncountably many $2$-adic integers). Extend over the remaining finite algebraic extension by successively taking roots in $\overline{\mathbb Q}_2$. Adjoin also a root $s_0$ of $T^2+\delta$. We thus work in a finite extension $K/\mathbb Q_2$, complete and discretely valued, with finite residue field $k$ of characteristic two. Write bars for reduction and suppress the embedding on $F$.

Normalize $x_i+s_0y_i$ and $x_i-s_0y_i$ separately by translations taking one common site to zero, then by nonzero scalars making each list integral with minimum difference valuation zero. Denote the lists by $U_i,V_i$. For the label $\lambda$ on $ij$,
$$
                 (U_i-U_j)(V_i-V_j)=\Lambda\lambda
$$
for a common nonzero $\Lambda$; neither list has repetitions. Place each site in the **cell** $(\overline U_i,\overline V_i)$, without squaring either coordinate. Let $B$ be the support (set of occupied cells). With $Q(x,y)=xy$, the pair color is $Q(b+b')=\overline{\Lambda\lambda}$ for cells $b,b'$. Color zero means **deep**; nonzero colors are called **root** colors. These classes collect whole labels. A pair is deep just when its cells share a row or column.

The binary dimension of the span of $B$ is at most $v$: any $v+1$ lifts, differences from the origin, are rationally dependent since the split map on site differences is rational-linear. Clear denominators and divide out the gcd; at least one coefficient is odd and survives reduction. Similarly the span of all reduced labels has binary dimension at most $s$, since multiplication by $\Lambda$ and embedding are rational-linear. In particular there are at most sixteen cells, so deep pairs exist by $n\ge21$. Root pairs exist since both coordinate projections are nonconstant: pairwise sharing a coordinate would force a single row or a single column.

The relation "equal or deep" on sites cannot be transitive, by the separating-partition exclusion. A failure of transitivity gives a right angle in the diagram: translating to its elbow and rescaling each coordinate by a unit, assume
$$
                 0,\quad e=(1,0),\quad f=(0,1)\quad\text{belong to }B.
$$
Use the corresponding translations and scalars also on the lifts and update $\Lambda$. The rank bounds still apply.

Let $H$ be the binary span of $B$ and $W$ the binary span of the reduced labels. Then
$$
       2\le\dim H\le4,\qquad 1\in W,\quad\dim W\le3,\qquad
                 Q(H)\subset W,\qquad H\subset W^2.                 \tag{1}
$$
Indeed $Q(e+f)=1$. For $b,b'\in B$, $Q(b),Q(b')$ and $Q(b+b')$ lie in $W$; hence so do the values on $B\times B$ of the bilinear polarization $Q(u+u')+Q(u)+Q(u')$. By bilinearity and expansion of a sum this gives $Q(H)\subset W$. Polarizing a vector of $H$ against $f$ and $e$ now gives its two coordinates in $W$.

## 2. The small-subfield exception

We can discard any $H$ with both coordinates in $\mathbb F_2$ or both in the same copy of $\mathbb F_4$. This uses the **split-board proof** of [2748, §§2–5][2748], not a claim that $F$ embeds with small residue degree. Here are the details of the transfer.

View the binary board inside a four-element field if necessary. Recode $(x,y)$ as $(x,y^2)$ there, so root colors correspond bijectively to nonzero slopes: for a root difference, $y^2/x=(xy)^2$ since $x^3=1$. Deep pairs and all cell populations are unchanged. All labels and multiplicities are those of the original $n$ sites. The one- and two-color arguments, the local three- and four-cell obstructions, valuation of a doubled pair, full-board test and population bounds of [2748] require only these residue coordinates, the split product identity and the original Euclidean geometry. In particular the reduction $T^2+T+1$ used there still has distinct roots; the valuation of $2$ need not be one. The small-field argument excluding a primitive seventh root of unity in the ambient field requires adjustment.

In fact the seven-site structure in [2748, §4][2748] is needed only for a seven-site row or column **meeting a cell of size exactly two**: this covers both terminal tests involving sevens. Such a line cannot be a regular heptagon. For a row, take its varying coordinate before reduction and recoding, say $V$. The seven consistently oriented side differences in $V$ are an integral nonzero difference times successive powers of a primitive seventh root. This follows by the complex-coordinate embedding from [2748, §2][2748]: $F(i\sqrt\delta)$ embeds via either sign of $s_0$, the ratio of successive complex sides is that root, and affine normalization preserves it. Its reduction has order seven, since reducing $1+T+\cdots+T^6$ at $T=1$ gives one. A nonunit first difference puts all seven in one cell; a unit gives seven distinct nonzero reductions of differences, impossible inside a four-element subfield. The other axis uses $U$ identically. Thus the hexagon-plus-center alternative and the opposite-pair argument apply wherever used. In particular there is no need to assume $K$ excludes seventh roots of unity.

This verifies the hypotheses of the same population exclusions and exhaustive board test there (one and two colors at all $n\ge21$, three colors forcing $21\le n\le28$). The small-field exception is impossible.

## 3. Directions, cuts and a one-label test

A root color $c$ is **active** if realized. Its directions are
$$
            A_c=\{b+b':b,b'\in B,\ Q(b+b')=c\}.
$$
The graph on $B$ with these differences lifts to the actual graph by replacing each cell with its sites, no edges within a cell, and each cell edge with all cross pairs. The following tests use only addition on $H$, equality of colors, and which color is zero.

**Ordered radii.** If a cell has two different neighboring cells in color $c$, then for fixed anchors in the two neighbors, each ordered pair of squared radii to them can occur at most once in the first cell. Indeed the two neighbor cells have distinct first and distinct second coordinates: if one coordinate agreed, the nonzero equal product to the first cell would force the other to agree too. Normalize each split coordinate difference from the first anchor by the corresponding difference between anchors, which is a unit. For a candidate site the resulting coordinates are the two roots of
$$
                 T^2-(1+\alpha-\beta)T+\alpha ,
$$
since their product is $\alpha$ and the product of their complements is $\beta$, where $\alpha,\beta$ are the ordered squared radii divided by the squared anchor distance. Both have the same nonzero reduction $c/c'$ with $c'$ the anchors' color. The reduced polynomial $T^2+T+c/c'$ is separable. The first root's reduction is prescribed by the cell, so the first coordinate, hence the site, is unique. In particular if $c$ has just one label then **every cell of degree at least two in its graph is a singleton**.

**Lower costs.** An active color needs at least two labels if $|A_c|\le2$, or if it consists of three directions summing to zero. For one or two directions the graph on all of $H$ is a disjoint union of edges or four-cycles (two distinct nonzero directions are independent). Restricting to $B$ and lifting gives complete bipartite components apart from isolates. If just one label occurs, two-circle intersection allows only stars or $K_{2,2}$, each with at most as many pairs as sites. For three directions summing to zero the full components are cliques on four cells, the cosets of their two-dimensional span. With one label, any component with three or more occupied cells has singleton cells by ordered radii, so is an equilateral triangle or impossible in the plane. With two occupied cells the same bipartite argument applies. Thus in all these cases a sole label would be rare, hence $D$. A forest excludes triangles and four-cycles; a union of stars and isolates is also impossible by §1. Use lower cost one for all other active colors.

**Cuts.** The sum of these lower costs is at most eight since at least one label is deep. Any bipartite union of root-color graphs on $B$ accounts for at most two actual labels: the lift is bipartite and the larger side has at least eleven sites omitting all those labels. We test unions of two or three colors of total lower cost at least three.

**One block.** If one active color's entire graph except isolates is a single complete bipartite graph, the same cut bounds it to at most two labels, and one label would again force only a star or $K_{2,2}$ and rarity. With two labels, at least one requires $n+1$ pairs; the total pairs are at most twenty by §1 when both lifted sides have size at least two, and at most $n-1$ otherwise. Discard this case.

**Remaining one-label check.** On every support remaining below there are at least three active colors, so each cell has at most eight sites, omitting at least three labels. To test a possible sole label of a color, mark the $h$ cells of degree at least two, all singleton by ordered radii. Let $a,b,m$ count edges between two marked cells, edges with just one marked end, and isolated-edge components respectively. If $a\le h$, the label is rare: charge the $a$ edges to the total marked population, the next edges exactly to their unmarked end populations, and isolated edges at most to their two end populations by the star or $K_{2,2}$ bound. There is no double charge. Otherwise an upper bound is $a+8(b+m)$, since each pendant cell has size at most eight and an isolated component gives at most eight pairs. The finite test checks this bound is at most $21$ whenever needed. Thus every one-label color still possible is rare and at most one such color can occur.

**Double cover.** Consequently any subset of cells omitting two active root colors omits at least three actual labels and represents at most eight sites. If at most five such subsets cover each occupied cell at least twice we get $2n\le5\cdot8=40$, impossible.

## 4. Exhaustive abstract multiplication and support test

For the finite reduction enlarge $W$, if necessary, to any binary three-space containing it in an extension of $k$. This is only a vector-space device, not a change of the original lifts or of the occupied cells. Choose a basis $1,A,B_0$. Represent the elements by the three-bit strings $0,\ldots,7$, with the low bit denoting $1$; addition is bitwise XOR, written $\oplus$. Formal products have six slots in the order
$$
                      1,A,B_0,A^2,AB_0,B_0^2.
$$
Let $T$ be the kernel of evaluation on this formal six-space. It intersects the low three-space trivially, so has dimension at most three. Moreover it avoids the set of all formal products of two nonzero low vectors, since these evaluate to nonzero field elements. Conversely we need not require every such $T$ to be realizable: we keep **all** subspaces of dimension at most three avoiding the forbidden products. Starting with $\{0\}$, successively adjoin every vector outside the current subspace, taking the union with its translate, and retain exactly the allowed subspaces, deduplicating equal sets. This is exhaustive since every subspace of an allowed one is allowed.

There are 28 distinct forbidden products, and $1,35,98,8$ allowed kernels in dimensions $0,1,2,3$, a total of 142. For each, the reduction of a formal product $p$ to the low space is the unique $i<8$ with $p\oplus i\in T$, if it exists. Encode $(x,y)$ by $x+8y$ for $0\le x,y\le7$; call a vector legal if its product reduces in this way. By (1), $H$ contains the space $\{0,1,8,9\}$ and is entirely legal. Adjoin all possible further legal vectors as above, keeping the spaces of dimension at most four all of whose vectors remain legal.

Discard the base space and any space wholly on the small board of §2. The latter is recognized by some $2\le z<8$ with formal $z^2+z+1\in T$ and all coordinates in $\{0,1,z,z\oplus1\}$. For an actual kernel this exactly certifies the subfield, even when the ambient field is larger.

| Dimension of $H$ | Kernel-space pairs | Transferred to §2 |
|---:|---:|---:|
| 2 | 142 | 142 |
| 3 | 1305 | 63 |
| 4 | 1147 | 21 |

For each other space complete $e,f$ to an ordered binary basis. List the products on the vectors in binary order in this basis, naming zero by zero and the nonzero values by order of first occurrence. Keep the least word over all completions and discard duplicate words. This loses no case: the indexing preserves addition, $0,e,f$ have indices $0,1,2$, and the tests of §3 need only the equality pattern with zero distinguished. There are four words of length eight and seventeen of length sixteen.

For each word, use all subsets of indices containing $0,1,2$ and spanning the full index space. Compute $A_c$ by reading the word at all pairwise XORs. Apply the tests of §3 in order. Counts are over word-support pairs, not geometric realizations or full symmetry orbits:

| All spanning supports | Cost at most eight | After bipartite cuts | After one-block test |
|---:|---:|---:|---:|
| 137820 | 16362 | 84 | 51 |

The remaining counts by (cells, active colors) are $(5,3):2$, $(6,3):1$, $(7,4):28$, $(8,4):20$. For the one-label test the triples $(a,b,m)$ with $a>h$ are $(7,0,0),(7,0,1),(9,1,0)$, twice each; all satisfy the required bound.

For the last test enumerate every nonempty subset missing at least two active root colors. Keeping just inclusion-maximal such subsets is sufficient since enlarging a set to a maximal eligible superset preserves coverage. Starting from $(\varnothing,\varnothing)$, the two masks for covered at least once and at least twice update upon adding subset $M$ by
$$
                       (I,J)\ \mapsto\ (I\cup M,J\cup(I\cap M)).
$$
Try all updates, allowing repeats and merging equal states. For 34 supports both masks first become full at four steps, and for 17 at five. This proves the double-cover contradiction in every remaining case. $\square$

### Reproduction and sources

Run `python3 -IB verify.py` (Python 3.10 or later, assertions enabled) and compare [replay.txt](replay.txt). The script has no input data or third-party dependencies. It checks §4, including the combinatorial conditions from §3; it does not rerun the [2748] small-board proof or the earlier geometric classifications. See the [pinned antecedent hashes](antecedents.sha256). References checked 14 December 2026.

[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2533]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
