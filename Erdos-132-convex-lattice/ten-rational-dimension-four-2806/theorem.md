# Ten planar distances: rational affine dimension four or squared rank three

Let $S$ consist of $n\ge21$ distinct Euclidean plane points realizing exactly ten positive distances. Write $\lambda_1,\ldots,\lambda_{10}$ for their **squares**, and put
$$
 V=\operatorname{span}_{\mathbb Q}(S-S),\quad v=\dim_{\mathbb Q}V,\qquad
 L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_{10}\},
 \quad s=\dim_{\mathbb Q}L.
$$
A realized distance is **rare** if it occurs on at most $n$ unordered pairs.

**2806. Theorem (computer-assisted).** If $v\le4$, two different distances are rare. There is no additional hypothesis on $s$ or on a field of definition.

**Corollary.** The same holds if $s\le3$, with no condition on $v$.

Indeed for $s\le2$ use [2800]. For $s=3$ and $v\ge5$ we have $v>3s/2$. The set is noncollinear since a line gives at least $n-1$ lengths. Hence [2496, §2][2496] makes $L$, after a similarity, a cubic number field. All squared ratios lie in this field, and $-1$ has negative norm and zero finite valuations, giving the result by [2644, Theorem 1][2644].

By [2649] and [2764] the same conclusions apply with **at most** ten distances. Thus either rank hypothesis suffices at orders 21 and 22 regardless of the number of lengths, by the diameter-pair count in [2785, Corollary][2785]. This does not settle unrestricted [Erdős–Pach #132][ep] even at order 21.

We prove the theorem below. The proof combines a small-core obstruction, a dyadic diagram valid in arbitrary residue degree, and an exhaustive test of abstract directions. The large-span test does not enumerate possible finite residue fields. We use the cited geometric and classification results with their stated computational inputs; no priority claim is made.

## 1. Consequences of failure and forbidden cores

Assume $v\le4$ and fewer than two rare distances. Thus $s\ge3$ by [2800]. A **label** is one actual positive squared distance; it has the multiplicity of the corresponding length. By the geometric part of [2785, §1][2785], the diameter $D$ is rare with at least four pairs, its graph is a forest but not a union of stars and isolates, and all other labels have at least $n+1$ pairs. By [2800, §1][2800] there is no separating partition: at least two nonempty parts, some nonsingleton, with disjoint within-part and across-part palettes. These statements precede the field restrictions in the cited arguments.

We claim:
* No ten sites use at most six distances.
* No fourteen sites use at most seven distances.

**Nonrational ten-site records.** Use the complete list of [Amit–Claude v3, Propositions 5–6][ac]. The exact [228 patterns][patterns] and [282 solutions][sols] (counting each field record with its degree), and their column conventions, are as in [2800, §5][2800]. We use the field degrees of the catalogue, i.e. the given power coordinates are in a rational basis. In particular this is not a proof of that classification itself.

For a nonrational record of degree $e$, with squares $q_{ij}$ and $q_{ii}=0$, form the nine-by-nine matrix
$$
 M_{ij}=q_{0i}+q_{0j}-q_{ij}\qquad (1\le i,j\le9).
$$
Stack its $e$ rational coefficient matrices vertically. The rank of this stack is exactly the rational affine dimension of these ten sites. Indeed its rational null vectors are exactly those of $M$, which is twice the Euclidean Gram matrix on differences from site zero. Its null vectors therefore encode precisely the rational dependences of these differences. No rank assumption on a conjugate geometric representation is used.

The [core checker](core.py) verifies by rational elimination the following counts of field records (not weighted by degree):

| Degree | Stacked rank | Records |
|---:|---:|---:|
| 2 | 4 | 22 |
| 3 | 6 | 1 |
| 4 | 8 | 2 |
| 5 | 9 | 2 |
| 6 | 9 | 3 |

Only a quadratic record can fit. But it already spans the full $V$ after the same scaling. By polarization every dot product on this rational span belongs to that quadratic field. Thus $s\le2$, a contradiction.

**Fourteen-site nonlattice records.** By [Amit–Claude v3, Theorem 22][ac] they are a regular 14-gon, a regular 15-gon minus a vertex, and a regular 13-gon with center. In each case there are six consecutive directed rim edges. Their complex coordinates are one nonzero number times $1,\zeta,\ldots,\zeta^5$ for a primitive root of the respective order $14,15,13$. They are rationally independent since the cyclotomic degrees are $6,8,12$. This contradicts $v\le4$.

**Rational cores.** For ten sites, the other 199 records after normalizing the least square to one have at least five rational labels and largest square at most 19, by [2800, §5][2800] or the checker. For fourteen sites the remaining lattice spectra are $1,3,4,7,9,12,13$ under the same normalization by [2626, §3][2626]. Write $A$ for such a core. A line meets $A$ in at most five points, since consecutive gaps are at least one and the total span is at most $\sqrt{19}<5$.

Translate a core site to zero. Use two independent site vectors of $A$ as coordinate basis, so the dot product has a rational positive definite matrix $G$ by polarization. Every site of $A$ has rational coordinates by dotting with those two vectors. Some site $X$ has nonrational coordinates since otherwise $s=1$. Use the quotient $L/\mathbb Q$ (the normalization gives $1\in L$) and denote classes by brackets. In these coordinates the squares from $X$ to $z\in A$ give the affine map
$$
                    z\longmapsto [X^{\mathsf T}GX]-2[X^{\mathsf T}Gz].
$$
The two entries of $X^{\mathsf T}G$ belong to $L$ by polarization. The linear part on $\mathbb Q^2$ has rank one: it is nonzero, but rank two would give $|A|$ different images while there are at most five nonrational labels in $S$ and one zero class. Every fiber on $A$ lies on a line. Thus at most five sites of $A$ see a rational square from $X$, and each fixed nonrational label reaches at most two sites of $A$ by circle-line intersection. In particular $X$ uses at least three nonrational labels to $A$.

If every such $X$ has a rational square to some site of $A$, its image line goes through zero. All these lines agree: each uses at least three of the at most five nonrational labels, so any two share a nonzero class. Otherwise take a site with no rational square to $A$. It uses at least $|A|/2$ nonrational labels, hence exactly five and these are all of them. Their classes span the quotient, of dimension at least two, so their affine line does **not** go through zero. A different affine line meets it in at most one class. To justify that this rules out another site's different line, note that on the first line any one fiber has at most five sites of $A$. Each of the five labels occurs exactly twice, so at most two of those labels lie in one fiber. The other site needs at least three. Thus again all image lines agree.

Choose a nonzero class $[\theta]$ in the common linear direction. Since $G^{-1}$ is rational, every site has coordinates $u+\theta w$ with $u,w\in\mathbb Q^2$. If $\theta^2\in\mathbb Q+\mathbb Q\theta$ all squared labels lie in this two-space, impossible. Otherwise a pair has rational square exactly when its $w$ vectors agree: the coefficient of $\theta^2$ is the positive definite squared norm of the difference of those vectors. The fibers of $w$ therefore give a separating partition with all core sites together and some other part. This too is impossible, proving both claims.

## 2. The reduced diagram

Start over with one actual square scaled to one. We recall the construction in [2753, §1][2753]. The finitely generated field $F$ of squared ratios embeds into a finite extension of $\mathbb Q_2$: map a finite transcendence basis to algebraically independent elements of the uncountable $\mathbb Q_2$ and extend by algebraic roots. Taking a unit segment as horizontal base gives coordinates $(x_i,\sqrt\delta\,y_i)$ with $x_i,y_i,\delta\in F,\ \delta>0$, by polarization. Adjoin to the local field a root of $T^2+\delta$, so both directed complex coordinate lists $x_i\pm i\sqrt\delta\,y_i$ can be used under one embedding of the complex coordinate field. Here $i$ in the factor $i\sqrt\delta$ denotes the imaginary unit. Translate a common site to zero and scale each list separately to make the entries integral with at least one unit difference. Denote the lists by $U_j,V_j$, and the residue field by $k$. Then neither list repeats and
$$
               (U_i-U_j)(V_i-V_j)=\Lambda\lambda
$$
for a common nonzero scalar and the actual squared label $\lambda$ of the pair. The valuation and residue degree are unrestricted apart from working in a finite extension of $\mathbb Q_2$.

The cells of the diagram are pairs of reductions $(\overline U_i,\overline V_i)$ without squaring either list. Let $B$ be the set of occupied cells and $H$ its binary vector span. The **color** on a pair in cells $b,b'$ is
$$
      Q(b+b')=\overline{\Lambda\lambda},\qquad Q(x,y)=xy .
$$
Color zero means **deep**, i.e. sharing an axis line, including one cell. The other colors are **root** colors. A color is active if realized, and colors collect whole labels. Set $W$ equal to the binary span of all realized colors.

We have $\dim_{\mathbb F_2}H\le v\le4$ by rational linearity before reduction: any $v+1$ lifted vectors from the origin satisfy an integer dependence with some odd coefficient by clearing denominators and removing the gcd. There are therefore at most sixteen cells and deep pairs exist. A root pair exists because neither coordinate is constant and pairwise sharing an axis line would force a single row or column. Equality-or-deep is not transitive by §1, so after translating an elbow to the origin and rescaling the two lists by units we can assume
$$
                   0,\quad e=(1,0),\quad f=(0,1)\quad\text{in }B.
$$
Update $\Lambda$ accordingly. Recentring at an occupied cell preserves the span dimension. Thus
$$
                 1\in W,\qquad Q(H)\subset W,\qquad H\subset W^2.     \tag{1}
$$
Indeed $Q(e+f)=1$. The binary polarization of $Q$ takes values in $W$ on $B\times B$, hence on $H\times H$, so expansion gives the middle assertion; polarization against $f,e$ gives the individual coordinates. In fact $Q(H)$ spans $W$.

For an active root color $c$, let $G_c$ be its graph on occupied cells. Each edge represents the entire bipartite graph between those cells. Its directions are
$$
             A_c=\{b+b': b,b'\in B,\ Q(b+b')=c\}.
$$
The following observations are used throughout:

1. **Complete components.** If each nontrivial component of $G_c$ is complete bipartite, the greatest length of that color is rare by [2628] summed over those disjoint lifted components. Thus $D^2$ belongs to color $c$, and at most one color can have this property. Such a color needs at least two labels: a single one would make the diameter graph a union of complete bipartite graphs and isolates, hence stars and isolates by acyclicity. In particular at most one active root color has at most two directions. One direction gives a matching on $H$ and two give disjoint four-cycles on $H$; each induced subgraph on $B$ still has only complete bipartite nontrivial components.
2. **Ordered radii.** Suppose a cell has two distinct neighboring cells in $G_c$. Its population is at most $t_c^2$ if color $c$ has $t_c$ labels. Indeed the neighbors differ in both coordinates since their products to the first cell agree and are nonzero. For fixed anchors in these neighbors normalize each split list using its two anchor entries as zero and one (unit difference). For a site in the first cell the two normalized entries are roots of
   $$
                   T^2-(1+\alpha-\beta)T+\alpha
   $$
   where $\alpha,\beta$ are the ordered squares to the anchors divided by the anchor square. The reductions of $\alpha,\beta$ agree and are nonzero. Thus the polynomial has distinct reduced roots by its linear coefficient, and the cell specifies the reduction of the first entry, hence the entry and the site. This is the injectivity of [2753, §3][2753].
3. **Cuts.** A bipartite union of root graphs uses at most three labels: its larger lifted side has at least eleven sites and omits all those labels, so use the ten-site claim of §1. Also, by the purely geometric [2748, (1)][2748], if the distances between two disjoint sets use at most two values and both sizes are at least two, the product of sizes is at most twenty. If they use at most three values including a diameter of the union, [2807] forbids four-by-seven and five-by-six. In particular both sizes are forbidden if their cross labels are drawn from a three-label list containing the global diameter: if it is unused the two-value bound suffices.

## 3. Four-element subdiagrams

Here suppose both coordinates of $H$ are in the same $\mathbb F_4$ (including a binary board, in a residue extension if necessary). This does not say that the ambient residue field has size four. Recode $(x,y)$ as $(x,y^2)$ on this board. A root color $c$ corresponds to slope $c^2$ because $x^3=1$ for nonzero differences in the first component. Its graph consists of complete multipartite blocks on the four parallel lines, one part per occupied cell. Every active slope costs at least two labels by [2800, §2][2800]: the ordered-radii argument works as in §2 above; with one label, three or more cells in a block would give a triangle of singletons or be impossible, and two cells allow only a star or four-cycle. Rarity and the diameter forest exclude all these possibilities together.

**One or two slopes.** With one active slope the elbow forces the two-by-two board on row and column indices $0,1$ as in [2800, §5][2800]. Some row contains at least eleven sites, hence there are at least seven deep labels by §1. So two or three labels are root; their largest is $D^2$ by §2. For two, [2785, §2][2785] excludes the two opposite-cell blocks using the diameter forest, strictly shorter within-cell lengths, $n\ge21$ and root-pair count at least $n+5$. With three, all rows and columns have size at most thirteen by §1. Thus $n\le26$. Order the opposite populations as $a\ge b,\ c\ge d,\ (a,b)\ge(c,d)$ lexicographically, allowing zero. Then
$$
       a+c\le13,\qquad 2(n+1)+4\le ab+cd\le\binom n2-7(n+1),
$$
and neither block can contain four-by-seven or five-by-six by §2. These are exactly the board inputs in [2785, §5][2785]. They leave only $(n,a,b,c,d)=(21,8,3,5,5)$, and the remainder of that section excludes it on the original sites by the diameter component tests. We use no field-specific extension test from [2785].

With two slopes the missing slope permits at most one occupied cell per parallel line, hence at most four. Each row or column has at most nine sites by §1 since at least four root labels are omitted. Thus the fourth cell $Z$ is outside the two rows and columns of $0,e,f$ (two rows or columns alone would not suffice). Its slope to zero differs from both slopes to $e,f$, so $e,f,Z$ lie on one nonzero-slope line. The other slope occurs only between zero and $Z$ and contains $D^2$ by §2. The total population on $e,f,Z$ is at least $n-8\ge13$ since zero shares an axis with $e$. Their slope needs at least three labels: the largest of the three populations is at least five and the other two together at least two; with only two labels their product would be at most twenty, impossible given total at least thirteen and each cell of size at most nine.

The zero-to-$Z$ slope cannot use two labels: its cross count would be at most twenty, or at most $n-1$ with a singleton, but it includes a rich label. Both slopes thus use at least three labels, leaving at most four deep labels. If one used more than three, at most three deep labels remain, so rows and columns have size at most seven by [Erdős–Fishburn][EF]. Adding the bounds on the zero-and-$e$ line, the zero-and-$f$ line and the cell $Z$ gives $n$ plus the population at zero at most 21, impossible. Thus both slopes use three labels. The product of the populations at zero and $Z$ is at least $2(n+1)+4\ge48$. Both sizes are at most nine, hence they contain a five-by-six, impossible by §2.

**Three slopes.** Some row contains at least six sites and hence there are at least three deep labels by [Erdős–Fishburn][EF]. Thus at least two of the three slopes use exactly two labels. Choose one such slope omitting $D^2$. Its larger label occurs on more than $n$ pairs; hence in some block the number of its pairs exceeds that block's population.

We first isolate all ways the larger-label argument of [2800, §3][2800] could fail here. The two squares can be scaled to $1,t$, $t>1$. The ratio $t$ is a unit reducing to one since both have the same nonzero color. We will show that an excess block contains a subset with complex coordinates, up to similarity, in
$$
                  E=\mathbb Q(i,\sqrt3),
$$
with rational affine dimension at least three. The similarity can use an edge between distinct cells of this block as complex unit.

* One or two occupied cells cannot give excess by [2628]. With three or more, a $3,2,1$ selection is impossible by [2549, geometry Lemma A][geometry], using §2 for its ordered injectivity. All its hypotheses are local on the block: only the two root labels between cells, neither within a cell, and the stated injectivity.
* With three cells, choose a site $C$ in one and a pair from each of the other two whenever possible. A pair is called repeated if its two squares to $C$ agree, mixed otherwise. If one pair is repeated and the other mixed, [2549, geometry §1][geometry] gives the required subset. Indeed after dividing by the repeated square the two squares are $1,r$ with $r=2\pm\sqrt3$. Taking $C=0$, the repeated pair is $1,i$ and one of the mixed sites is $(1+i(2-r))/2$, up to reflection and ordering. These three vectors are rationally independent.
* Otherwise use the three-cell count in [2800, §3][2800]. In sizes $a,1,1$ the binary assignments to the singletons are distinct, giving at most $a+2$ larger pairs. In sizes $2,2,2$, each site sees the two other doubles both mixed or both repeated; the checkerboard count there gives six larger pairs. In sizes $2,2,1$, two repeated pairs yield a checkerboard and an excess would force two equilateral triangles with equal oriented rotations, impossible by the off-diagonal comparison there. This comparison works unchanged: the two roots of $T^2-T+1$ have distinct reductions and the ratios have the same reduction by the given cells.
  
  For two mixed pairs to give an excess, all four cross entries between the doubles must be $t$. As in [2800] the pairs are perpendicular bisectors of one another with equal half-lengths (the sums of squares from $C$ agree). Write them as $\pm r,\pm ir$ about their common midpoint, $r^2=t/2$. Both absolute coordinates of $C$ equal $(t-1)/(4r)$ by subtraction, and their squares sum to $1/2$ by averaging. Thus $(t-1)^2=2t$, giving $t=2+\sqrt3$. Dividing by $r$ gives the square vertices $\pm1,\pm i$ and $C$ with absolute coordinates $(t-1)/(2t)$, irrational in $\mathbb Q(\sqrt3)$. The rational affine dimension is at least three and division instead by any cross edge preserves membership of the normalized differences in $E$.
* For four cells use the table of all 64 transversals in [2800, §3][2800]. Ratio $2$ is not a unit, and $t^2-3t+1$ does not vanish at the residue one. If $t=3$ the single-edge/triangle count there bounds the larger pairs by the population: a $2,1,1,1$ selection contributes at most three, and averaging over choices of a double retained in full gives at most $6,7,8$ for two, three or four doubles. The $a,1,1,1$ count there uses only injectivity. The only remaining ratio is $t=2+\sqrt3$, giving a degree pattern $0112$ or $1223$. In either, one of the two labels marks exactly two incident edges. Normalize the other label to square one; the three vertices off the common endpoint give an equilateral triangle. Place the vertex not on either marked edge at zero and the other two at $1,\xi$ with $\xi=e^{i\pi/3}$ up to reflection. The common endpoint lies on their perpendicular bisector and at radius one from zero, so equals $\pm(1+\xi)/\sqrt3$. Again the rational affine dimension is at least three, since $1,\xi$ are independent and the two coefficients of this vector in their real basis are irrational.

We now exclude **all** these exceptions at once. Use an oriented cross edge of the selected subset as unit complex difference; both normalized list differences on it are units. Let $V_0$ be the rational span of the selected differences inside $V$. Dividing the two split coordinates by their respective differences on that edge gives, on $V_0$, conjugate complex ratios in $E$ under the chosen embedding, extended if necessary. Indeed these ratios belong to the complex-coordinate field as actual ratios of site differences and their rational combinations. The two lists use conjugate coordinates, with their independent scale factors cancelling. We have $\dim_{\mathbb Q}V_0\ge3$.

For integral ratios in $E$, conjugation acts on reductions by squaring. To see this, $(1+\sqrt3)^2=2(2+\sqrt3)$ and $2+\sqrt3$ is a unit (its inverse is also integral). Thus the valuation of $1+\sqrt3$ is half that of 2. For a nonzero $a+b(1+\sqrt3)$ with rational $a,b$, the two nonzero summands, if both present, differ in valuation. All integral elements of $\mathbb Q(\sqrt3)$ reduce into $\mathbb F_2$. Write an element of $E$ as $x+y\xi$ over this real field. The residue of $\xi$ is a nontrivial cube root, so there is no cancellation at equal valuations: when $x,y$ have the same finite valuation, reduce $x/y+\xi$. Thus for an integral element both coefficients are integral, and conjugating $\xi$ to $\xi^{-1}$ squares its residue.

Consequently the reductions from every difference in $V_0$ with integral lists lie on the same two-dimensional binary plane: in coordinates divided by the chosen edge, the second residue is the square of the first. In the recoded board this is the line of slope one after dividing out that edge, so the plane before recoding is exactly the direction plane of the chosen slope. The binary image of all sites modulo this plane has affine dimension at most one. Indeed $\dim_{\mathbb Q}(V/V_0)\le1$; taking any two differences from one fixed site, an integer combination with at least one odd coefficient lies in $V_0$ after clearing denominators and removing the gcd. The lists of that combination are integral and its reduction lies in the plane just proved.

Thus at most two parallel blocks of the chosen slope cover all sites. Both other slopes run only between these blocks; their union is bipartite, yet costs at least four labels. This contradicts §2 and finishes the small-subfield case.

## 4. Three triples rule out every larger color span

Write $w=\dim_{\mathbb F_2}W$. Suppose $w\ge4$. At least four root colors are active, at most one having fewer than three directions by §2. Thus there are three disjoint triples of directions, each triple of one nonzero color with the three colors distinct. Neither $0,e$ nor $f$ is available among the directions, so $\dim H=4$.

Here and below the finite arguments are checked by [diagram.py](diagram.py). Choose a binary basis $e,f,(x,y),(u,v')$ for $H$. The index $j=a+2b+4c+8d$, with bits $a,b,c,d$, denotes the corresponding linear combination. Its product of coordinates is the evaluation of the formal eight-bit word
$$
    P_j=(ab,ac,bc,ad,bd,c,d,cd)
$$
on the ordered list
$$
               1,y,x,v',u,xy,uv',xv'+yu.
$$
In particular $P_3$ is the low bit alone. These words span all eight slots, as checked directly, so the evaluation image is exactly $W$ by (1).

Loop over every unordered family of three disjoint triples from indices $3,\ldots,15$ (200,200 families). For each triple $i,j,k$, impose the two relations $P_i+P_j,P_i+P_k$; let $T$ be the span of all six relations. It lies in the true evaluation kernel for an actual family. Thus it has dimension at most four, cannot contain $P_3$, and the classes of the three triples in the quotient by $T$ must be distinct and nonzero. Of the 200,200 choices, 576 meet these tests. **In every one, $T$ has dimension four**, so it must equal the full kernel.

For each survivor identify that four-dimensional quotient with four-bit vectors, putting the image of $P_3$ first in a basis. Concretely take least integer representatives of the cosets, begin the coordinate list with $0,1$ and append translates of the current list by each as yet unrepresented class among the $P_j$. Because the representatives have zeros at the highest-bit pivots of an echelon basis of $T$, taking such representatives is linear: no further reduction of their XOR is required. Write $g_j$ for the four-bit coordinates of the image of $P_j$. With $\oplus$ denoting XOR, the two coordinates of direction $j$ as elements of $W$ are
$$
               g_{j\oplus 2}\oplus g_j,\qquad
               g_{j\oplus 1}\oplus g_j
$$
by polarization with $f,e$. In the ten formal symmetric product slots of a four-space, ordered by increasing upper-triangular row and column, let $p(r,s)$ be the expanded product. The first four slots represent products with one. A necessary multiplication relation for every $j$ is
$$
  p(g_{j\oplus 2}\oplus g_j,\ g_{j\oplus 1}\oplus g_j)\oplus g_j ,
$$
where a low four-bit vector is padded by zeros. All sixteen relations must evaluate to zero. But in **every** survivor their span contains at least one of the 120 distinct formal products $p(r,s)$ with both factors nonzero. This is impossible in a field. Thus $w\le3$ without any assumption on the ambient residue degree.

## 5. The remaining diagrams

For clarity we specify the small-span enumeration, using the kernel and word method of [2753, §4][2753] with **new support tests**. Enlarge $W$ if needed to a binary three-space containing it in an extension of $k$; this does not change any original site or color. Use the basis $1,A,B_0$ and denote the elements by $0,\ldots,7$ in binary order, low bit for one. The six formal slots are
$$
                  1,A,B_0,A^2,AB_0,B_0^2 .
$$
The true evaluation kernel has dimension at most three and avoids the 28 distinct formal products of two nonzero three-bit vectors. Keep **all** such kernels: begin with zero alone, adjoin each possible further vector by union with its translate, and deduplicate after each dimension. Every subspace of an allowed kernel is allowed, so all kernels occur. The counts in dimensions $0,1,2,3$ are $1,35,98,8$.

For each kernel, reduce a product to the unique low vector congruent to it if one exists; uniqueness follows by the forbidden products with one. A cell $x+8y$ is legal if its product reduces. By (1), $H$ is a space of legal cells containing $\{0,1,8,9\}$. Build all such spaces of dimension two through four by the same extension rule. Transfer the base space and every space with all coordinates in $\{0,1,z,z\oplus1\}$ for some $2\le z<8$ whose formal $z^2+z+1$ belongs to the kernel to §3: for an actual kernel precisely such a $z$ gives that copy of $\mathbb F_4$.

| Dimension | Kernel-space pairs | Transferred |
|---:|---:|---:|
| 2 | 142 | 142 |
| 3 | 1,305 | 63 |
| 4 | 1,147 | 21 |

Complete $e,f$ to a binary basis in every possible order. Index by binary combinations as in §4 and list the products $Q$ on these indices, naming zero by zero and nonzero colors by order of first occurrence. Use the least word over all completions; erase duplicate words. This preserves the addition rule, indices $0,1,2$ for the elbow and all color equalities including the distinguished zero. All further tests need only those data. There are four remaining words of length eight and seventeen of length sixteen.

For each word take every spanning subset of indices containing $0,1,2$ as a possible support $B$. Read a pair color at the XOR of its indices. There are 137,820 word-support pairs. Discard a pair if at least two root colors each have at most two directions; this leaves 96. More generally discard if at least two root colors each have every nontrivial component complete bipartite (§2). The checker finds ten remaining pairs, each having **exactly one** color with that component property. Call it $d$; it contains the diameter label, and needs at least two labels.

In each remaining pair, every other active root color also needs at least two labels. To see this, mark in its graph all cells of degree at least two. If there were only one label, each marked cell would be a singleton by ordered radii. The checker verifies for each such graph that the number of edges between marked cells is at most the number of marked cells. They therefore contribute at most the marked population. An edge with one marked end contributes just the population at its unmarked end. An isolated edge gives a star or a four-cycle on its lifted sites by the two-circle bound, contributing at most their number. These charges do not overlap. Hence a sole label would be rare and so would have to be in $d$, a contradiction.

## 6. Exact populations, without an assumed upper order

The ten terminals have (cells, active root colors) equal to $(5,3)$ three times, $(6,3)$ three times and $(6,4)$ four times. Let $t_c$ be the **number of labels** of color $c$, including deep $c=0$. Enumerate all positive compositions of ten with $t_c\ge2$ for every active root color. Thus $1\le t_0\le4$. Define
$$
               (M_1,M_2,M_3,M_4)=(3,5,7,9)
$$
by equidistance and [Erdős–Fishburn, Theorem 1][EF]. Each cell and any two cells sharing an axis line have total population at most $M_{t_0}$, since all their pairs are deep. A cell of degree at least two in $G_c$ has population at most $t_c^2$ by §2. Enumerate every positive integer population $a_x$ for each $x\in B$ under these bounds and with $n=\sum a_x\ge21$. This is finite without truncating $n$.

Put $E_c=\{\{x,y\}:x,y\in B,\ x\ne y,\ Q(x+y)=c\}$. The actual multiplicities force
$$
 \sum_{\{x,y\}\in E_c} a_x a_y
   +\mathbf 1_{c=0}\sum_{x\in B}\binom{a_x}{2}
 \ \ge\ t_c(n+1)-(n-3)\mathbf 1_{c=d}                              \tag{2}
$$
since the sole exceptional label has at least four pairs instead of $n+1$. Finally, when $t_c=2$ and $c\ne0$, take one cell against the union of its neighboring cells in $G_c$. If both populations are at least two their product must be at most twenty by §2.

The checker finds 140 label assignments, 1,670 populations, 24 surviving (2), and none surviving the final two-distance test. All counts here include their word-support and label choices. This completes the proof. $\square$

## Reproduction

With Python 3.10 or later and assertions enabled, run:

    python3 -IB core.py L10.json solutions.json | diff -u core.txt -
    python3 -IB diagram.py | diff -u diagram.txt -

The first two input files are the raw, byte-preserved [patterns] and [solutions][sols] from the pinned Amit–Claude repository, using the lexicographic pair order and ascending power coefficients in [the original code][few]. Their Git blob SHA-1s are checked. Alternatively omit both arguments and supply a JSON array of the two original file strings on standard input. Only the standard library is required. The programs certify the extraction in §1 and the finite tests in §§4–6, not the catalogue's completeness or the antecedent proofs.

[ep]: https://www.erdosproblems.com/132
[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[2764]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/exact-nine-rank-four-2764/theorem.md
[2785]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
[2753]: https://github.com/blakestone-x/math/blob/97358c3d2eb39fdeed00192be9d1104764219d0f/Erdos-132-convex-lattice/nine-dyadic-rank-three-2753/theorem.md
[2626]: https://github.com/blakestone-x/math/blob/6ca44cf4af64fac2ecc2b074767f1508a7121b51/Erdos-132-convex-lattice/all-order-separating-twelve-fifteen-2626/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[geometry]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/split-four-element-residue-board-2549/geometry.md
[EF]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[few]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[2800]: https://github.com/blakestone-x/math/blob/cf98a3dd4c7f73db5c2b1258e554669c42db716b/Erdos-132-convex-lattice/ten-squared-palette-rank-two-2800/theorem.md
[2807]: https://github.com/blakestone-x/math/blob/b31c8fd9c36629f77f122d88287b286792ff2644/Erdos-132-convex-lattice/planar-cross-diameter-three-distances-2807/theorem.md
