# A dyadic obstruction for nine distances, including every squared palette of rational rank at most two

**2748.** Consider $n\ge21$ distinct sites in the Euclidean plane determining exactly nine distinct positive distances. Let $\lambda_1,\ldots,\lambda_9$ be their **squares** and put
$$
 F=\mathbb Q(\lambda_i/\lambda_1:1\le i\le9),\qquad
 s=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_9\}.
$$
A realized distance is **rare** if at most $n$ unordered pairs realize it.

**Theorem A (computer-assisted).** If $F$ embeds in a complete discretely valued field of characteristic zero with residue field $\mathbb F_2$ or $\mathbb F_4$, at least two different distances are rare. The absolute ramification index can be arbitrary; there is no splitting assumption on the planar metric.

**Theorem B.** If $s=1$ or $s=2$, at least two different distances are rare.

The rank is that of the squared labels, not an assumption on the rational dimension of site differences. The proof extends the split-board method in [2549] from orders 19 and 20 to this whole stated range. Its finite test stops at 28 only after the analytic reductions. We use the published geometric and core results cited below with their stated computer-assisted and external catalogue dependencies, not a new verification of those catalogues. No claim for all ranks or unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132) is intended. No priority claim is made.

## 1. No separating partition

Assume fewer than two rare distances. By [2199] the diameter graph is a forest, so the diameter $D$ is rare. Every other label has at least $n+1$ pairs. We use two consequences of the public classifications, at their stated ambient orders:

* No ten sites determine at most six distances, by [2521] (including its distribution with the eleven-site classification). At $n=21$ the only listed extension has five rare distances, and none has larger order.
* No fourteen sites determine at most seven distances, by [2513] with its cited core list, for the same reason.

Also, the following is just the **geometric** two-length cross lemma of [2535, §1][2535], with no arithmetic hypothesis. If disjoint sets $A,B$ have all their cross distances in a common list of size at most two,
$$
\begin{array}{c|rrrr}
 |A|\text{ at least}&2&3&4&5\\ \hline
 |B|\text{ at most}&8&6&5&4.
\end{array}                                                        \tag{1}
$$

A partition into at least two parts, at least one nonsingleton, with disjoint palettes of internal and external distances is impossible. By [2620] the largest part would have size at least ten. If at least three labels are external, ten sites of that part contradict the first classification above. If at most two are external, the complement of the part has size one by (1). All external labels are then rare since there are only $n-1$ such pairs. Thus the only external label must be $D$, whose entire graph is a star by separation, impossible by [2244, part 2][2244].

## 2. Local coordinates

For Theorem A one may work with residue field $\mathbb F_4$ throughout. From residue $\mathbb F_2$, adjoining a root of $X^2+X+1$ gives a complete quadratic extension with residue $\mathbb F_4$ by irreducibility of the reduction and the degree formula for complete discretely valued fields ([Stacks, Remark 15.113.6][dvr]). Split versus nonsplit will refer to the field **after** any such extension. Denote it by $K$ and its normalized valuation by $v$.

The sites are noncollinear since on a line there are at least $n-1$ distances. Scale so $\lambda_1=1$. As in [the coordinate lemma][board], after translating and rotating to put the chosen pair at $(0,0),(1,0)$ the sites have coordinates $(x_i,\sqrt\delta\, y_i)$ with $x_i,y_i,\delta\in F$ and $\delta>0$: take for $\delta$ the square of a nonzero vertical coordinate and use dot products. All dot products of differences belong to $F$ by polarization.

If $-\delta$ is nonsquare in $K$, take $s_0=\sqrt{-\delta}$ in a quadratic extension $K'$; its residue field has size at most 16. The differences of $z_i=x_i+s_0 y_i$ have norms equal to the embedded squared labels. The two conjugates of each difference have equal valuation by uniqueness of the valuation above $K$. Translate and rescale the list so all entries are integral and the least difference valuation is zero. Then pairs of equal distance have equal difference valuation, since the valuation of a norm in $K'$ is twice that of the original difference there and rescaling adds a common constant. The residue classes form a separating partition: there are at least two, and at least one is nonsingleton since $n>16$. This contradicts §1, in both ramified and unramified quadratic extensions.

Suppose therefore $s_0^2=-\delta$ in $K$. Normalize $x_i+s_0 y_i$ and $x_i-s_0 y_i$ separately by translation and multiplication by a power of a uniformizer so that each list is integral of least difference valuation zero. Call the new lists $U_i,V_i$. For a pair of squared length $q$,
$$
                   (U_i-U_j)(V_i-V_j)=\Lambda q
$$
in $K$ for a common nonzero $\Lambda$. In particular neither list has repetitions. The embedding of real coefficients extends to the complex coordinate field $F(i\sqrt\delta)$ via either sign of $s_0$ since $X^2+\delta$ is irreducible over $F$.

As in [2549, board §§2–3][board], place site $i$ in cell
$$
                  (X_i,Y_i)=(\overline U_i,\overline V_i^{\,2})
                  \quad\text{over }\mathbb F_4
$$
using bars for reduction. A common row or column (including a common cell) means a **deep** pair: $v(\Lambda q)>0$. Other pairs are **root** pairs of color $c=\overline{\Lambda q}\ne0$. These pair types collect whole labels. For a root pair the cell slope is $c^2$ since $(X_i-X_j)^3=1$. Thus the four parallel lines of each nonzero slope give disjoint blocks, each having every pair across its distinct cells. Within-cell pairs are not included.

There is at least one root pair since both coordinates are nonconstant: without a root pair all occupied cells would be in a single row or column. Deep pairs exist by pigeonholing. The relation of being equal or deep cannot be transitive by §1. Thus after coordinate transposition if necessary and independent invertible affine changes we may fix three occupied cells
$$
                       P=(0,1),\quad Q=(0,0),\quad R=(1,0).      \tag{2}
$$
The changes preserve deep pairs and permute nonzero slopes, so we still speak of colors for the corresponding slope classes.

Two more facts will be useful.

1. Each **active** color (one realized on some pair) has at least two labels. Indeed the ordered-radius injectivity of [2549, board §3][board] holds on each third cell for anchors in two other cells of one block. In the original coordinates, normalizing the two list differences from the first anchor by the corresponding anchor differences gives the two roots of $T^2-(1+\alpha-\beta)T+\alpha$, for the ordered squared radii divided by the squared anchor distance. Here $\bar\alpha=\bar\beta=1$, so the two roots have distinct residues by reduction to $T^2+T+1$. The third cell fixes the first root's residue and hence fixes the site. If a color had only one label, a block with three or more occupied cells would thus consist of singletons, necessarily an equilateral triangle. A two-cell block can only be a star or $K_{2,2}$ by two-circle intersection. The color then has at most $n$ pairs and must be $D$. A forest excludes triangles and four-cycles, leaving the entire diameter graph a union of stars and isolates, impossible by [2244, part 2][2244], [2215], [2183, all-deficit corollary][2183] and [2086] for one, two, three and at least four nontrivial stars respectively.
2. There are at least three deep labels. Some row has at least six sites, and a planar two-distance set has size at most five by [Erdős–Fishburn, Theorem 1][ef]. A one-distance set has size at most three.

## 3. One or two active colors

With just one active color, its slope in (2) is one. All cells belong to the two-by-two board on indices $0,1$: a cell outside both rows and columns sees $P,Q$ at two distinct nonzero slopes. In row zero or one, a new column gives a forbidden slope to $R$ or $Q$ respectively. The transposed argument handles new rows. At least eleven sites lie in a row, so the root palette has at most two labels by §1, hence exactly two. All rows and columns have size at most thirteen by §1. If the largest entry $a\ge9$, its opposite entry is at most one by (1) and the other two are each at most $13-a$, giving $n\le27-a\le18$. Otherwise, for each opposite pair, the smaller entry is at most four and for smaller entries $0,1,2,3,4$ the respective sum bounds by (1) are $8,9,10,9,9$. Thus $n\le20$.

With two active colors, at least four root labels occur, so rows and columns have size at most nine by §1. The unused nonzero slope forces at most one occupied cell per parallel line, hence at most four in total. Thus there is exactly one further cell $S$ besides (2), outside both their rows and columns, since two rows or two columns cannot suffice. The slope from $S$ to $Q$ differs from those to $P,R$, so $P,R,S$ lie on one root line. Each of these three cells has size at most nine, and their total is at least $n-8\ge13$ since $Q$ shares a row with $P$. If their color has two labels, apply (1) to the largest cell and the rest. The largest is at least five and the rest at least two, so the largest is at most eight and the rest at most four, impossible. The other color occurs only between $Q,S$. If that color has two labels, (1) bounds the product of the two sizes by twenty (bounds $9,16,18,20$ for smaller size $1,2,3,4$), whereas at least one of those labels requires at least $n+1$ pairs. Thus both colors require at least three labels. Only three deep labels remain, so rows and columns have size at most seven by [Erdős–Fishburn][ef]. Adding the bounds on $P+Q,\ Q+R,\ S$ in population notation gives $n+|Q|\le21$, impossible.

## 4. Three active colors and the seven-site lines

There are now exactly two actual labels per root color and exactly three deep labels. Each row and column contains at most seven sites by [Erdős–Fishburn][ef], so $21\le n\le28$.

Use [2549, geometry Lemmas A and B][geometry] on every nonzero-slope line. These are local lemmas independent of the ambient order. The hypotheses hold: all cross-cell distances in the block belong to the same list of two, within-cell distances avoid that list, and the third-cell injectivity was checked in §2.

* A $3,2,1$ selection in three different cells is impossible.
* For a $2,2,2,1$ selection from four cells, if the two root squared labels are $a,b$, the three doubled pairs have, up to renaming $a,b$, precisely the following alternatives:
  * $b=3a$ and the three within-cell squares are $4a,4a,4a$;
  * $b/a=2\pm\sqrt3$ and they are $2a,2b,2b$ in some order.

Here are four terminal obstructions beyond the initial line counts.

**Shared pair.** In a block admitting a $2,2,2,1$ selection, every cell has size at most two by the $3,2,1$ exclusion. Each cell of size two in such a block can be used as a double. Its actual pair determines the block color: its squared length $q$ is $2^j r$ with $j=1$ or $2$ and $r$ a squared root label of this color. Therefore $v(\Lambda q)=jv(2)$ fixes $j$ uniquely and $\overline{\Lambda q/2^j}$ is the color, as in [2549, board §4][board]. Two such blocks cannot share a doubled cell since different lines through one cell have different slopes.

**Four doubles on a full board.** A block of sizes $2,2,2,2$ is impossible **when every one of the sixteen cells is occupied**. The local block alone is not being excluded. In the first alternative every doubled pair would have square $4a$ by choosing each of them in turn, giving eight sites with only three lengths, impossible by [Erdős–Fishburn][ef].

In the second alternative rescale the root squares to $1,t$ with $t=2+\sqrt3$. Every triple of doubled cells contains both kinds of within-cell square, $2$ and $2t$, allowing the interchange in the lemma. So the four cells split two and two. For the two long pairs (square $2t$), the average of the four cross squares is $t$ plus the squared separation of the midpoints by expansion. Every cross square is at most $t$, so they have the same midpoint and the cross squares are all $t$. The pairs are thus perpendicular. Place them at $(\pm r,0),(0,\pm r)$ with $r=(1+\sqrt3)/2$ and $r^2=t/2$.

Each point of a short pair sees only squares $1,t$ to these four points. The sums of the squares to opposite points are equal in the two axes. If all four values are the same the point is the origin, with square $t/2$ not allowed. Hence each axis gives one of each, and subtracting the two squares gives absolute coordinate $(t-1)/(4r)=1/2$ on both axes. The short pairs have square two, so are opposite corners of this small square.

Use the long cell $(\pm r,0)$ and short cell $\pm(1/2,1/2)$. Their board rows and columns differ. Where the row of the first and the column of the second meet there must be a site $(x,y)$ by full occupancy. All four distances from that site to these two pairs are deep. The three deep squares are $2,2t,z$ for some $z$ since both doubled types occur. Write $a,b$ for its squares to $(r,0),(-r,0)$ and $c,d$ for its squares to $(1/2,1/2),(-1/2,-1/2)$. Then
$$
 \begin{aligned}
       a+b-c-d&=t-1,\\
       x&=(b-a)(\sqrt3-1)/4,\qquad y=(d-c)/2-x,\\
       2(x^2+y^2)+t&=a+b .
 \end{aligned}                                                     \tag{3}
$$
The [checker](verify.py) tests all $3^4$ assignments from $2,2t,z$. In 33 the first equation has zero coefficient of $z$ and nonzero defect. In the other 48 it specifies $z$ and the last equation fails after substitution. This uses exact rational pairs in $\mathbb Q(\sqrt3)$ with $(r,s)$ representing $r+s\sqrt3$; no positivity filter or numerical comparisons are needed.

**Seven-site structure.** Every seven-site row or column is a regular hexagon plus its center. Indeed the other three-distance possibility in [Erdős–Fishburn][ef] is a regular heptagon. The ratio of two successive consistently oriented sides of a regular heptagon is a primitive seventh root of unity. By §2 it would embed into $K$; its residue would have order dividing both seven and three, hence be one, contradicting $1+T+\cdots+T^6=0$ in residue characteristic two at $T=1$.

In such a seven-site row or column, if two sites occupy a cell of size exactly two, they are opposite vertices. For example in a row the other coordinate before reduction and squaring is $V$. Its six outer offsets from the center are a fixed integral offset times consecutive powers of a primitive sixth root of unity via the embedding defining $V$. The root has reduction of order three by its polynomial $T^2-T+1$. If the offset is a nonunit, all seven are in one cell. Otherwise the six reductions pair opposite vertices with the center alone, and squaring is bijective. The column case uses $U$ in the same way. A size-two cell in both a seven-site row and a seven-site column is impossible: both centers would be the midpoint of the same pair, hence in the intersection cell, which contains only the two opposite vertices.

**Doubles meeting seven.** For a seven-site row or column the three deep squared labels are exactly $t,3t,4t$ for its radius square $t$. Thus no $2,2,2,1$ block can have a doubled cell there. The second alternative would require an irrational ratio between deep squares. The first would give $4a=4t$ because the doubled pair is opposite, identifying a root and a deep label.

## 5. Exhaustive integer board test

Use $\mathbb F_4=\{0,1,w,1+w\}$ in that order with $w^2=w+1$, so addition is bitwise exclusive-or on $0,1,2,3$. Each of the twelve nonzero-slope lines is the list $(i,mi+b)$ over the four field entries $i$, for nonzero $m$. For populations sorted $a\ge b\ge c\ge d$ on any such line, (1) requires $b\le4$, $a\le5$ if $b=4$, $a\le6$ if $b=3$; and Lemma A excludes $a\ge3,b\ge2,c\ge1$. Otherwise count its cross pairs as
$$
                   a(b+c+d)+b(c+d)+cd .
$$
At least two of the three sums by slope must reach $2(n+1)$ since at least two colors omit $D$ and each contains two labels. We do not need the third sum's lower bound.

For completeness the checker uses the board normalization of [2549, §3][2549]. Transforming both coordinates by a common field automorphism and then independent affine permutations preserves every condition, permuting the slopes. All 24 permutations of the rows can be obtained: the constant and multiplier are determined by the images of zero and one, and the image of $w$ distinguishes the two automorphisms. Sort the row sums nonincreasingly; independent affine column changes still allow the first row to be lexicographically greatest among its twelve affine images. Tied rows need not be otherwise ordered.

Generate all such row sums in $[0,7]$ of total $n$ and all rows of these sums satisfying the first-row condition and remaining column capacities (initially seven). Nonnegativity makes every prefix test necessary. Apply the line and two-rich-color tests above, then the shared-pair, full-board four-doubles, doubles-meeting-seven and size-two intersection of sevens exclusions. In the shared-pair test mark every size-two cell of any line having four occupied cells and at least three doubles. The columns below are counts remaining after the indicated tests, not counts of geometric realizations or full symmetry orbits.

| $n$ | generated | line and rich | shared | full board | meets seven | two sevens |
|---:|---:|---:|---:|---:|---:|---:|
| 21 | 3041667 | 322 | 0 | 0 | 0 | 0 |
| 22 | 2975969 | 4131 | 0 | 0 | 0 | 0 |
| 23 | 2098496 | 5567 | 69 | 57 | 0 | 0 |
| 24 | 1748326 | 3158 | 29 | 23 | 1 | 0 |
| 25 | 841703 | 884 | 1 | 1 | 0 | 0 |
| 26 | 402744 | 220 | 0 | 0 | 0 | 0 |
| 27 | 112164 | 33 | 0 | 0 | 0 | 0 |
| 28 | 37672 | 6 | 0 | 0 | 0 | 0 |

This finishes Theorem A. For reproduction run `python3 -IB verify.py` (Python 3.10 or later, assertions enabled) and compare [replay.txt](replay.txt). The finite enumeration uses no outside data; the cited structural inputs are not rerun by it.

## 6. Rational rank at most two

For $s=1$, all squared ratios are rational and Theorem A applies with $\mathbb Q_2$.

For $s=2$ normalize $\lambda_1=1$ and choose an irrational squared label $\theta$. Every normalized label is $a_i+b_i\theta$ for rational $a_i,b_i$, and $F=\mathbb Q(\theta)$. Fix the actual edge coloring. Replace $\theta$ by an indeterminate $T$, denote the resulting squares by $q_{ij}(T)$ with $q_{ii}=0$, and take a Gram matrix based at site zero:
$$
      G_{ij}(T)=\tfrac12(q_{0i}(T)+q_{0j}(T)-q_{ij}(T))
      \qquad(1\le i,j<n).
$$
At $\theta$ it is positive semidefinite of rank two by noncollinearity. Each three-by-three minor is a rational polynomial of degree at most three and vanishes at $\theta$.

* If they all vanish identically, choose a rational $T$ sufficiently close to $\theta$ to preserve positivity and distinctness of the labels and positivity of a fixed positive definite principal two-by-two block. The rank is then exactly two and the Schur complement of this block is zero. This gives a real Euclidean realization of precisely these labels and the same coloring by the Gram identity. The rank-one-palette case gives the required two rare colors. This also covers transcendental $\theta$.
* Otherwise $\theta$ has degree two or three. In degree three [2644, Theorem 1][2644] applies to $F$ with $a=-1$: negative norm and zero finite valuations. In degree two take any completion above two. Its residue field is $\mathbb F_2$ for a split rational prime or a ramified quadratic completion, and $\mathbb F_4$ for an unramified quadratic completion ([degree formula][dvr]). These exhaust the possibilities, all covered by Theorem A.

This proves Theorem B. $\square$

### References

The repository [antecedent hashes](antecedents.sha256) use the commit in the links below. The geometric classification of the two- and three-distance extremizers is [Erdős–Fishburn, Theorem 1][ef], *Discrete Mathematics* **160** (1996), p. 116. The algebraic degree formula is [Stacks, Remark 15.113.6][dvr]. Checked 14 December 2026.

[ef]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
[2086]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2513]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/fourteen-site-cores-in-nine-distance-sets-2513/theorem.md
[2521]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[2535]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md
[2549]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/theorem.md
[2620]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/all-order-separating-max-nine-2620/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[board]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/board.md
[geometry]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/geometry.md
