# Ten planar distances at a four-element residue place

Let $S$ be a set of $n\ge21$ distinct Euclidean plane points, and let $F$ be the field generated over $\mathbb Q$ by the ratios of nonzero squared distances in $S$. A realized distance is **rare** if it occurs on at most $n$ unordered pairs of $S$.

**2859. Theorem (computer-assisted).** Suppose $S$ realizes exactly ten positive distances. If $F$ embeds into a complete discretely valued field $K$ of characteristic zero with residue field $\mathbb F_4$, two distinct distances are rare.

There is no restriction on rational affine rank, rational rank of the squared distances, absolute ramification index, or splitting of the metric over $K$. Residue field **equal** to $\mathbb F_4$ is intended, not just containing it. More generally the split part only requires the normalized residue coordinates described in §1 to lie in $\mathbb F_4$ after adjoining that residue subfield if necessary.

**Corollary.** The same conclusion holds for at most ten distances if $F$ has an embedding into a field as in the theorem with residue field $\mathbb F_2$ or $\mathbb F_4$. In particular it holds if $F$ is contained in a number field with an absolute residue-degree one or two prime above 2. At orders 21 and 22 the distance-count restriction can be dropped in these cases.

Indeed use [2785] at residue size two and the geometric results [2649] and [2764] at eight or fewer and exactly nine distances, respectively. With at least eleven distances, failure would cost at least $1+10(n+1)$ pairs, and at $n=22$ the equality case of a unique diameter pair is excluded as in [2785, Corollary][2785].

This is an arithmetic sufficient condition towards [Erdős–Pach #132][ep], not the general conjecture. We use the cited preceding proofs with their classification and computational dependencies. We give two refinements here: a simultaneous dyadic test of all ten-site few-distance records, and a geometric obstruction to two transverse families of blocks in the finite diagram. We make no priority assertion.

## 1. Place and geometry

A label means an actual positive **squared** distance. Suppose fewer than two distances are rare. We use the geometric preliminaries of [2785, §1][2785] and [2800, §1][2800], before their local or rank-specific steps: the diameter $D$ is rare, $\mu(D)\ge4$, its graph is a forest but not a union of stars and isolates, and every other label has at least $n+1$ pairs. Call such other labels rich. There is no separating partition (at least two nonempty parts, some nonsingleton, with disjoint internal and external palettes).

The sites cannot be collinear because that would give at least $n-1$ positive lengths. Scale a square to one and use it for the horizontal base. By polarization all sites have coordinates $(x_j,\sqrt\delta\,y_j)$ with $x_j,y_j,\delta\in F$ and $\delta>0$: take for $\sqrt\delta$ the absolute vertical coordinate of a site off the baseline and dot with its vertical component. Regard these coefficients in $K$ by the given embedding.

If $-\delta$ is not a square there, apply the nonsplit argument of [2748, §2][2748]. In the quadratic extension $K(\sqrt{-\delta})$, differences in the list $x_j+\sqrt{-\delta}\,y_j$ have norms equal to the squared labels. The extension valuation is unique and both conjugates have equal valuation. The residue field has size at most 16 by the [degree formula][dvr]. Translate and rescale the list to be integral with minimum difference valuation zero. Equality of a label implies equality of difference valuations, since the norm has twice the difference valuation before the common shift. The residue classes are therefore a separating partition: there are at least two and one repeats by $n>16$. This is impossible.

Otherwise use a square root in $K$ and the lists $x_j\pm\sqrt{-\delta}\,y_j$. They come from **one** embedding of the field of complex coordinates by extending the embedding of $F$ (the original $T^2+\delta$ is irreducible over the real field $F$). Translate and rescale each list independently, making both integral with minimum difference valuation zero. Denote the new lists by $U_j,V_j$. No entry repeats in either list and
$$
            (U_i-U_j)(V_i-V_j)=\Lambda\lambda
$$
for the pair's actual label $\lambda$ and a common nonzero scalar $\Lambda$. As in [2800, §2][2800] use cells
$$
             (\overline U_j,\overline V_j^{\,2})\in\mathbb F_4^2 .
$$
Here and throughout a bar denotes reduction. If both coordinates differ the pair is a **root** pair and the slope is $(\overline{\Lambda\lambda})^2$, since every nonzero field element has cube one. A **deep** pair shares an axis line, including pairs in one cell. Each label is thus wholly deep or wholly on one root slope. This construction and the proof below also work inside a larger residue field whenever the two lists after normalization reduce into a common copy of $\mathbb F_4$.

At least one root exists since neither residue projection is constant. Equality-or-deep is not transitive by the forbidden partition; here some deep pair exists by $n>16$. Thus by translations, unit scalings and if needed interchanging axes the occupied cells include
$$
                     Q=(0,0),\qquad P=(0,1),\qquad R=(1,0).
$$
Unit scalings on the lists induce arbitrary axis scalings as squaring is bijective on $\mathbb F_4$. There are at least three deep labels, since some axis line holds at least six sites and a planar two-distance set has at most five by [Erdős–Fishburn][EF].

A **block** of a root slope is one of its four parallel lines. Its slope pairs are exactly the pairs across distinct cells of that line. We recall these consequences:

* With anchors in two different cells, the ordered pair of squared radii to the anchors is injective on each third cell of that block, as in [2800, §2][2800]. On scaling both lists to give entries zero and one at the anchors, the entries at a third site are the two roots of $T^2-(1+\alpha-\beta)T+\alpha$, where $\alpha,\beta$ are the ordered squares divided by the anchor square. Both reduce to one, so the reduced roots are distinct. The cell specifies the root in the first list.
* A single-label slope would have at most as many pairs as sites. Each block with at least three occupied cells would consist of singletons by ordered injectivity, giving at most an equilateral triple. Two cells give only a star or $K_{2,2}$ by the two-circle bound. The label would be $D^2$, contradicting the forest and star exclusions. Thus each active slope costs at least two labels.
* With two labels, each block using at least three cells has populations at most four by ordered injectivity, and no $3,2,1$ selection by [2549, geometry Lemma A][geometry]. The hypotheses are precisely the two-label cross list, neither label within a cell, and the stated ordered injectivity.
* For **two** cells the two-length cross bounds [2535, §1][2535] apply with no restriction on internal distances. When both populations are at least two their product is at most twenty. A block consisting just of two cells has a rare largest cross distance relative to its own population by [2628]. If a slope has no block with three occupied cells, summing over the disjoint blocks shows its largest label must be $D^2$.

## 2. A dyadic core lemma

**Claim.** In any ten-site planar set with at most six distances, at any embedding of its squared-ratio field into a dyadic valued field as here, the graph of the labels of minimum valuation contains a triangle, and there are at least **four** distinct labels of that minimum valuation. Valuations are compared after normalizing one square to one; the choices do not affect minimizers.

We use the complete [Amit–Claude v3, Propositions 5 and 6][ac] enumeration as in [2785, §1][2785], not a new proof of that classification. The [patterns] index edges in lexicographic order, and the [solutions][sols] give normalized squared values in order of their labels, either as rational numbers or in a monic polynomial representation with coefficients in ascending powers as in [the primary code][few].

Here is a simultaneous certificate, avoiding any choice among algebraic conjugates or completions. In each record take the rational matrices $A_i$ of multiplication by its label values $a_i$. For rational records these are scalars. Otherwise work modulo the given degree-$e$ polynomial in the basis $1,T,\ldots,T^{e-1}$, obtaining successive rows by multiplication by $T$ and reduction. Try each baseline $a_j$ and compute the characteristic polynomials
$$
                      p_i(X)=\det(XI-A_j^{-1}A_i).
$$
All inverses used are checked. By Cayley–Hamilton $p_i(a_i/a_j)=0$, so the identity holds for the actual corresponding ratio in the embedded field as well. A monic polynomial with 2-integral coefficients has only integral roots by comparison of valuations, and if its constant coefficient is a 2-adic unit, each root is a unit. Thus it suffices that:

1. Every coefficient of every $p_i$ has odd denominator in lowest terms.
2. At least four of the polynomials have odd constant numerator, and these unit-certified labels include all three edges of some triangle.

No converse test for the other constant terms is needed. In [cores.py](cores.py), for $M=A_j^{-1}A_i$, the coefficients in descending powers are $c_0=1$ and
$$
 c_h=-\frac1h\sum_{\ell=1}^h c_{h-\ell}\operatorname{tr}(M^\ell)
$$
by Newton identities. All 228 patterns, 229 records pass. The counts by degree $1,\ldots,6$ are $199,22,1,2,2,3$, totaling 282 with degree weights. The numbers with respectively four, five and six certified units are $85,136,8$. The [certificates](cores.txt) list zero-based pattern, record, baseline, unit indices and triangle vertices, followed by all the ratio polynomials in descending powers, each as comma-separated coefficients. This proves the claim.

Two consequences are useful.

**Axis lines.** Any ten sites on one axis line and in exactly two cells need at least seven distances. Indeed in the varying split list, the residues on this subset take just two values. Normalize the other list afresh on the subset so both reductions are nonconstant. Some pair differs in both reductions (otherwise the cells all share one axis), so minimum valuation is attained exactly on the pairs differing in both. These pairs form a bipartite graph via the two values in the varying coordinate, contradicting the triangle.

Likewise fourteen sites on an axis line using exactly two cells need at least eight distances. Otherwise use [Amit–Claude v3, Theorem 22][ac] with the palettes in [2626, §3][2626]. The lattice possibility has normalized labels $1,3,4,7,9,12,13$. In the bipartition all same-side squares must then belong to $4,12$, allowing at most five sites per side. The other possibilities are the regular 14-gon, regular 15-gon minus one vertex, or regular 13-gon with center. Normalize the circumradius to one, extending the embedding to the relevant cyclotomic field and extending the valuation. A primitive root $\zeta$ of the respective order reduces to order $7,15,13$ respectively: odd order is preserved by the geometric-series identity, and $-1$ reduces to one. The rim squares $(1-\zeta^j)(1-\zeta^{-j})$ are integral, as is the unit center square when present. Three retained consecutive rim sites give three unit squares, again contradicting bipartiteness. This comparison uses only ratios of squares in the original field.

**Root lines.** A block on a slope using at most three labels cannot contain ten sites meeting at least two cells and using at most six distances altogether. Its minimum-valuation pairs are exactly those across cells, since the slope product is nonzero on them, contradicting the four-label assertion.

## 3. One and two slopes

**One slope.** The elbow forces all cells to be on the two-by-two board with coordinates in $\{0,1\}$: a new cell in a used row or column but outside this square gives an additional slope to another elbow cell, and one outside both used rows and columns sees $Q,P$ at distinct root slopes. A maximum axis line holds at least eleven sites and meets two cells, since each occupied cell has an occupied neighbor on at least one axis. By §2 there are at least seven deep labels (take ten sites meeting both cells). Thus two or three root labels occur, including $D^2$ by §1.

For two labels invoke the geometric argument of [2785, §2][2785] on the two opposite-cell blocks. Its inputs are the diameter forest, strict within-cell distances below $D$, two cross labels $D^2$ and a smaller one on the two blocks combined, at least $n+5$ cross pairs, and $n\ge21$, all just shown. In brief, two anchors allow at most seven opponents by the common-diameter-neighbor obstruction; three allow at most four by the collinear calculation and the complementary-pattern obstruction there; four-by-four is excluded there. With opposite populations $a\ge b,\ c\ge d$ and $(a,b)\ge(c,d)$ lexicographically, $b\ge2$ would give $a,c\le7$ and $b,d\le3$, totaling at most twenty. Thus $b\le1$ and the pair count forces $d\ge2$. Then $d=2,c\le7$ or $d=3,c\le4$ gives $ab+cd\le n+(c-1)(d-1)-2\le n+4$.

For three root labels, exactly seven are deep. Thus §2 bounds the maximum axis population by thirteen, taking fourteen sites meeting both cells if necessary. With the same indexing, allowing zeros,
$$
 21\le n\le26,\qquad a+c\le13,\qquad
 2(n+1)+4\le ab+cd\le\binom n2-7(n+1).
$$
Neither opposite pair can contain a four-by-seven or five-by-six: if it realizes the diameter use [2807], and if not use the two-distance cross bound. These are exactly the hypotheses of [2785, §5][2785], which leaves only $(n,a,b,c,d)=(21,8,3,5,5)$ and excludes this by its geometric diameter-component analysis. No local-field exclusion of a golden-ratio equation is used here: [2807] supplies the required three-distance cross result even at residue size four.

**Two slopes.** The missing third root slope allows at most four occupied cells (one on each parallel line). There is a fourth cell $Z$ since the elbow alone gives just one slope. It must lie outside the two rows and columns used by the elbow. Indeed $(1,1)$ gives one slope; $(0,u)$ with $u\notin\{0,1\}$ gives two slopes both supported just on one pair of cells, impossible by the rare largest labels; and $(1,u)$ for such $u$ sees $Q,P$ at two slopes distinct from each other and from one. The interchanged axes give the same exclusions.

Now $QZ$ has slope different from both $PZ,RZ$; hence $P,R,Z$ are on the same root line, with the other slope supported solely on $Q,Z$. Let the latter slope have $u$ labels and cell populations $q,z$ respectively. It contains $D^2$, so
$$
                   qz\ \ge\ (u-1)(n+1)+4 .
$$
This excludes $u=2$ by the two-distance cross bound if both sizes are at least two and the trivial $n-1$ bound otherwise. The other slope costs at least two labels, so at most five are deep. Hence each cell has at most twelve sites by [Amit–Claude v3, Theorem 28][ac] (the five-distance maximum). If $u=3$, the product is at least 48, requiring both sizes at least four with sum at least eleven, contrary to [2807]. If $u\ge4$, at most four labels are deep and every axis line has at most nine sites by [Erdős–Fishburn][EF]. Hence $q\le8$ and $z\le9$. The product must reach 70, forcing $q=8,z=9$. Then $P,R$ hold at most one each, totaling at most nineteen sites. This finishes two slopes.

## 4. Three slopes with a three-label slope

Suppose all three slopes occur. There are at least three deep labels and each slope costs at least two. First consider costs $2,2,3$ and suppose $D^2$ does not belong to the three-label slope. There are exactly three deep labels, so each axis line holds at most seven sites by [Erdős–Fishburn][EF] and $n\le28$. Each of the four blocks of the three-label slope has population $p_i\le9$: one cell has size at most seven; with more cells use the root-line conclusion of §2, since all distances in the block come from the three deep and three slope labels.

The three rich labels require at least $3(n+1)$ pairs. A block of population $p$ supplies at most $3p^2/8$ by the sum of squares of its four cell populations. Thus $\sum p_i^2\ge8(n+1)$. For $21\le n\le24$, the sum is at most $162+(n-18)^2<8(n+1)$ by concentrating to the cap nine. For $25\le n\le28$, if all four have at least two sites, it is at most $166+(n-20)^2<8(n+1)$. At 25 even a positive minimum gives at most $163+6^2<8(n+1)$. Thus the smallest block has at most one site and the three others hold in total $25\le m\le27$.

Keep those three blocks and use as transverse rows the four lines of either two-label slope. If all three cells in a row are occupied their total $z$ is at most six, by §1's cap four and $3,2,1$ exclusion. Consequently the sum of the squared cell populations in each row is at least $z^2/3\ge9z-42$ for $z\le6$, and at least $z^2/2>9z-42$ for $z>6$. At least one row exceeds six. Thus the sum over the twelve cells is strictly greater than $9m-168$. But the three retained blocks must supply all the rich pairs of their slope. Subtracting twice their pair count from the sum of squared block sizes gives the same amount at most
$$
                    162+(m-18)^2-6(m+1)\le9m-168
                         \qquad(25\le m\le27),
$$
a contradiction.

In all remaining cases, including when all slopes have cost two, **two different slopes have exactly two labels each, both rich on each slope**. We next exclude this without any bound on the population of a single cell.

## 5. A forced doubled-cell square

Consider any slope with exactly two labels, both rich. Scale the two squares to $1,t$ with $t>1$. Then
$$
                         t=2+\sqrt3.                              \tag{1}
$$
We specify the use of earlier results. The ratio is a dyadic unit reducing to one, because both products reduce to the same nonzero color. In some block the larger label occurs more often than the block population. Use the **local excess-block** calculation of [2806, §3][2806], before its rational-span argument. The only inputs there are the two-value list, disjointness from within-cell labels, ordered injectivity, and the simultaneous split embeddings. To recall the cases:

* At most two occupied cells cannot give an excess by [2628]. For three cells a mixed and a repeated pair at one anchor already give (1) by [2549, geometry §1][geometry]. Otherwise the counts in [2806, §3][2806] for $a,1,1$, $2,2,1$ and $2,2,2$ leave only two mixed doubles with all four crosses large, which gives $(t-1)^2=2t$.
* For four cells the transversal Gram table of [2800, §3][2800] gives only $t=2,3$ or a zero of $t^2-3t+1$ or $t^2-4t+1$. The first value and first polynomial are impossible by reduction at one. At $t=3$ the single-edge/triangle count there bounds larger pairs by the block population: at most three on any $2,1,1,1$ selection, and at most six, seven or eight with two, three or four doubles. The $a,1,1,1$ bound there needs only injectivity.

Thus (1) holds. No affine-rank conclusion of either cited paper is being used in this argument.

**Lemma.** Let the two actual slope labels be $s_1,s_2$ with ratio (1). In each of the following two types of block, every within-cell pair has squared distance $2s_1$ or $2s_2$:

1. all four cells occupied;
2. three cells occupied, each holding exactly two sites.

In type 1 each cell moreover has size at most three.

### Four cells

Use the scale $1,t$ again. Fix one site in each of three cells, with respective squared distances $i,j$ from the first to the others and $k$ between the latter two. They are not collinear: three collinear sites at two lengths require squared ratio four. For a site in the fourth cell with recorded squares $x,y,z$ to the three anchors, set
$$
 \begin{aligned}
 h&=i+j-k,\qquad T=4ij-h^2,\\
 p&=(i+x-y,\ j+x-z),\qquad
 Q(a,b)=ja^2-hab+ib^2.
 \end{aligned}
$$
Here $p$ lists twice the scalar products of the site vector from the first anchor with the two other anchor vectors. Inversion of their Gram matrix gives $Q(p)=xT$ and the within-cell square of two such sites is $Q(p-p')/T$. Each triple $x,y,z$ gives at most one site.

The following table gives all triples satisfying the equality and the pairwise within-cell squares **divided by two**, in pair order $12,13,23$ of the displayed triples. A bit zero stands for $1$, a bit one for $t$. These are exact substitutions with $t^2=4t-1$, also in [blocks.py](blocks.py).

| $ijk$ | Feasible triples | Half-squares |
|:---:|:---:|:---:|
| 000 | 011 101 110 | 111 |
| 001 | 001 010 111 | 011 |
| 010 | 001 100 111 | 011 |
| 011 | 000 011 101 | 001 |
| 100 | 010 100 111 | 011 |
| 101 | 000 011 110 | 001 |
| 110 | 000 101 110 | 001 |
| 111 | 001 010 100 | 000 |

This proves the first part.

### Three doubles

Call a double mixed from a site in another cell if the two squares from that site are different, repeated otherwise.

Suppose some site $C$ sees one double repeated and another mixed. Normalize by the repeated square, so the two squares are now $1,t$ allowing either root of $t^2-4t+1=0$. By [2549, geometry §1][geometry] the sites up to isometry are
$$
 C=0,\quad A_1=(1,0),\quad A_2=(0,1),\quad
 B_1=(1/2,(2-t)/2),\quad B_2=(1/2,t/2).
$$
The within-cell squares so far are $2,2t$. For the second site $(x,y)$ of the cell of $C$, let $a,b,c,d$ be the four squares to $A_1,A_2,B_1,B_2$ respectively. Subtraction gives
$$
        2y=1+(c-d)/(t-1),\qquad 2x=2y+b-a .
$$
Substitution of all 16 assignments in the two remaining circle equations gives the following exhaustive list, with the same bit convention; see [blocks.py](blocks.py).

| $abcd$ | $2x$ | $2y$ | $x^2+y^2$ |
|:---:|---:|---:|---:|
| 0001 | $0$ | $0$ | $0$ |
| 0010 | $2$ | $2$ | $2$ |
| 0111 | $t$ | $1$ | $t$ |
| 1011 | $2-t$ | $1$ | $1$ |

The first repeats a site and the last two use forbidden within-cell squares, proving the desired assertion.

Otherwise each site sees the two opposite doubles both mixed or both repeated. For each double, at least one of the other cells must have **both** its sites seeing it mixed; else a repeated anchor from each other cell violates ordered injectivity. Hence at least two cells have all sites seeing both other doubles mixed. Relative to either such cell the two sites of the remaining cell have complementary assignments. Thus the remaining cell has both sites mixed or both repeated.

Return to $t>1$. If all are mixed, write the three doubles as $m_i\pm h_i$. Each cross array is a checkerboard. It follows by adding and subtracting entries that
$$
 m_i-m_j\perp h_i,h_j,\qquad |h_i\cdot h_j|=(t-1)/4,\qquad
 |m_i-m_j|^2+|h_i|^2+|h_j|^2=(1+t)/2 .
$$
If all $h_i$ are parallel, their lengths are equal by the second identity, and the three centers on a common normal line would be equidistant (coincidence would repeat sites). Otherwise all three centers coincide: the nonparallel pairs link all three indices. The three squared half-lengths equal $(1+t)/4$, so the three unit directions have absolute mutual inner product $\gamma=(t-1)/(t+1)$ with $\gamma^2=1/3$. Their Gram determinant $1-3\gamma^2\pm2\gamma^3$ is nonzero, impossible in a plane.

Finally suppose the third cell has both sites repeated. Their line is the common perpendicular bisector of the two mixed cells. Write the latter as $(0,\pm a),(\ell,\pm b)$ with $a,b>0$, and the third as $(x\pm c,0)$, $c>0$. From either mixed cell to the two repeated sites the two values are different, so
$$
                         4c|x|=4c|x-\ell|=t-1 .
$$
If $\ell=0$, averaging the two values forces $a=b$, repeating sites. Thus $x=\ell/2$ and the same averaging gives $a=b$. The mixed-cell checkerboard then gives $\ell^2=1,\ a^2=(t-1)/4$, and $c^2=(t-1)^2/4=t/2$. The average from a mixed site to the two other sites on the bisector is
$$
                 \ell^2/4+c^2+a^2=3t/4\ne(1+t)/2 .
$$
This finishes the lemma.

## 6. Transverse overload

Choose two different slopes $A,B$ each with exactly two rich labels. Regard their parallel lines as rows and columns of a four-by-four array; every row meets every column in exactly one cell. Call a line **full** if all its cells are occupied.

The lemma in §5 gives the essential incompatibility. If a line of either slope is full or of type $2,2,2,0$, every doubled cell on it has within-cell square twice a label of that slope. Such a cell **cannot** lie on a line of either of these types in the other slope: dividing any fixed within-cell square by two would give the same actual label for both slopes. This also applies to a cell of size larger than two by choosing a pair.

For a line with populations $a_1,\ldots,a_4$ write
$$
             \rho=\sum_{i<j}a_i a_j-2\sum_i a_i.
$$
The four rows have total $\rho\ge2$ since their two labels each have at least $n+1$ pairs. Likewise the four columns. We record all needed line inequalities.

* A nonfull line has $\rho\le0$. For at most one occupied cell this is immediate. For two, put the sizes in decreasing order $a\ge b$. If $b\le2$ the assertion is clear. If $b=3$, then $a\le6$ by [2535, §1][2535]. The only larger possibilities are $4,4$ or $5,4$. The latter would require ratio five, not (1): the four-anchor rectangle argument in [2785, §5][2785] gives sites $(\pm h,\pm h)$ against the center and its four axis neighbors at distance $2h$ from that center, with squares $2h^2,10h^2$. This argument on the two-distance rectangle precedes the removed-fifth-anchor test there. For three occupied cells the possible types by §1 are $a,1,1$ with $a\le4$, or $2,2,1$ or $2,2,2$, giving $\rho=-3,-2,0$, respectively.
* In particular a nonfull line with a cell of size **exactly** two has $\rho\le-2$ unless it is $2,2,2,0$. For two occupied cells including a double the value is $-4$.
* For a full line the only type with a cell larger than two is $3,1,1,1$ by §5 and the $3,2,1$ exclusion; it has $\rho=0$. Otherwise the number $d$ of doubles is $0,1,2,3,4$, giving respectively $\rho=-2,-1,1,4,8$.

Let $r,c$ count the full rows and full columns. Both are positive. All their mutual intersections must be singletons by the incompatibility. If $c\ge2$, every full row has $\rho\le1$, so $r\ge2$; the reverse implication holds as well. Neither count can exceed two, else all lines of the other family have $\rho\le0$.

If $r=c=2$, all four full lines must have $\rho=1$ and the nonfull lines have zero. Thus each full column has doubles in both nonfull rows. Either such row must have type $2,2,2,0$, impossible at its doubled intersections with the full columns.

If $r=c=1$, the full row and full column each need $\rho\ge2$ and have a singleton at their intersection. Thus both have exactly three doubles and $\rho=4$. Each other row contains one of the full column's doubles. It cannot have type $2,2,2,0$ by the incompatibility, so has $\rho\le-2$. The total for the rows is at most $4-3\cdot2<2$, a final contradiction. $\square$

## Reproduction

With Python 3.10 or later, assertions enabled, standard library only:

    python3 -IB cores.py L10.json solutions.json | diff -u cores.txt -
    python3 -IB blocks.py | diff -u blocks.txt -

Use the original [pattern data][patterns] and [solution data][sols] byte for byte. The first program checks the pinned Git blob SHA-1s. Alternatively omit the filenames and supply a JSON array of the two raw file strings on standard input. The second program replays the two tables of §5 in the rational quadratic algebra; it does not approximate the roots. The externally classified records and the cited antecedent theorems are inputs, not reverified by these programs.

[ep]: https://www.erdosproblems.com/132
[2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[2764]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/exact-nine-rank-four-2764/theorem.md
[2785]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[geometry]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/geometry.md
[EF]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[few]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[2800]: https://github.com/blakestone-x/math/blob/cf98a3dd4c7f73db5c2b1258e554669c42db716b/Erdos-132-convex-lattice/ten-squared-palette-rank-two-2800/theorem.md
[2806]: https://github.com/blakestone-x/math/blob/31387b6fe329c68a216360de3b2adb22952f8961/Erdos-132-convex-lattice/ten-rational-dimension-four-2806/theorem.md
[2807]: https://github.com/blakestone-x/math/blob/b31c8fd9c36629f77f122d88287b286792ff2644/Erdos-132-convex-lattice/planar-cross-diameter-three-distances-2807/theorem.md
[2626]: https://github.com/blakestone-x/math/blob/6ca44cf4af64fac2ecc2b074767f1508a7121b51/Erdos-132-convex-lattice/all-order-separating-twelve-fifteen-2626/theorem.md
[2535]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md
[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
