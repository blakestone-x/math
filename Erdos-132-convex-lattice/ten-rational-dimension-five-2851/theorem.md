# Two rare distances in rational affine dimension five at ten planar distances

**2851.** Let $S$ consist of $n\ge21$ distinct points in the Euclidean plane realizing exactly ten distinct positive distances. Use the ranks
$$
 V=\operatorname{span}_{\mathbb Q}(S-S), \quad v=\dim_{\mathbb Q} V,
 \qquad L=\operatorname{span}_{\mathbb Q}\{|x-y|^2:x,y\in S\},\quad
 s=\dim_{\mathbb Q} L .
$$
Call a distance rare if it occurs on at most $n$ unordered pairs of $S$.

**Theorem (computer-assisted).** If $v=5$, at least two different distances are rare.

Combined with [2806], [2764] and [2649], this covers **at most** ten distinct distances when $v\le5$. It therefore covers $v\le5$ at orders 21 and 22 without a distance-count assumption, by the diameter count in [2785, Corollary][2785]. This is an affine-rank condition, not a theorem for $s=5$ or for unrestricted [Erdős–Pach #132][ep]. There is no restriction on the dyadic residue field or ramification. We use the cited geometric and classification results with their computer-assisted inputs, without a priority assertion.

Throughout suppose there are fewer than two rare distances and $v=5$. Call the ten positive **squared** distances labels. By [2806, Corollary][2806], $s\ge4$. The preliminary geometric implications of [2785, §1][2785] and [2800, §1][2800] apply before their place restrictions: the diameter $D$ is rare and occurs on at least four pairs, its graph is a forest not consisting just of stars and isolates, all other labels have at least $n+1$ pairs, and there is no separating partition. The latter means a partition into at least two parts with some nonsingleton and disjoint within-part and between-part palettes.

## 1. Seven sites on a line are impossible

Translate and rotate seven such sites to abscissae $A$ containing zero. Write $r=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q} A$. We have $|A-A|\le21$.

First $r\le2$. Indeed if $r\ge3$, project generically by a rational-linear map to $\mathbb R^3$ so that the image spans three dimensions and the difference-set size is unchanged. These finitely many nonvanishing conditions are possible as in [2764, §1][2764]: prescribe nonzero determinant for one independent triple, and separate all distinct differences. Choose a supporting facet, containing $m\ge3$ sites not all collinear, with $k$ occupied levels parallel to that facet. In the zero-height difference fiber there are at least $2m+1$ elements. Here two finite sets of sizes $a,b$ have sumset size at least $a+b-1$, with equality for $a,b\ge2$ only for arithmetic progressions of common step: order by a generic functional and compare the two monotone sum paths around each adjacent square. At equality both paths must list the entire sumset in order, giving equality of the two steps. Thus a noncollinear facet gives strictness, and the zero-height fiber has odd size.

Comparing each other level with the facet and including both signs gives
$$
  |A-A|\ \ge\ 2m+1+2(7-m+(k-1)(m-1))=15+2(k-1)(m-1).
$$
This exceeds 21 if $k\ge3$ or $m\ge5$. With two levels and $m=4$, strictness holds also on the nonzero level since the other set has size three. For $m=3$, reverse the levels if the other four sites are noncollinear. If those four are collinear, the three translates of their set by the facet points, with the appropriate sign, occupy at least two parallel lines and have at least nine elements in total (a two-translate union on one line has size at least five). Again the bound exceeds 21.

For $r=2$ view the abscissae in a rational basis as a planar set. The supporting-row lower bound of [2764, §1][2764] gives $|A-A|\ge19$. Thus at least nine labels occur on the original physical line. Their squares lie in the rational space $L_0$ spanned by products of two abscissae, of dimension at most three. This space is in $L$ by polarization. Since $s\ge4$, exactly nine labels occur there, with the remaining one outside $L_0$.

No five of the rational coordinate pairs are collinear. Otherwise take a line containing a maximal $m=5$ or $6$ of them. For $m=6$ the difference count is at least $11+12=23$. For $m=5$ a common parallel row of the remaining two gives at least $9+2\cdot6=21$; two distinct absolute heights give at least $9+2(5+5)$; opposite heights give at least $9+2(5+1)$ including their mutual difference. All exceed the count 19 forced by nine labels on the physical line.

Every site $X$ sees at least five of the seven at squared distances in $L_0$ (allowing zero), since one fixed length reaches at most two on a line. On their rational span $V_0\subset V$ the function $z\mapsto |X-z|^2\bmod L_0$ is affine since $|z|^2\in L_0$. Those five sites span $V_0$ affinely, so the function is identically zero. Consequently $|X|^2\in L_0$ and $X\cdot V_0\subseteq L_0$ for all sites. Identifying $L/L_0$ by taking the exceptional label to one, its adjacency matrix has entries $-2X\cdot Y\bmod L_0$. This factors as a bilinear form on $V/V_0$ and has rank at most three.

There is only one nontrivial component (any edge gives rank two). Without a triangle it is complete bipartite: a shortest odd cycle of length at least five would contain an induced four-vertex path, and a connected bipartite noncomplete graph also has such a path, whose adjacency matrix is invertible. With a triangle it is complete tripartite. Indeed the triangle's inverse adjacency matrix is $\mathbf J/2-I$ with $\mathbf J$ all ones; its Schur complement vanishes. A zero diagonal forces each outside neighborhood vector on the triangle to have weight zero or two, with the former isolated. The off-diagonal entries are one exactly for distinct weight-two vectors, including the triangle's own rows. A complete bipartite graph of one length is a star or $K_{2,2}$ by the two-circle bound, contradicting the diameter or multiplicity conditions. In the tripartite case each part has size at most two by the same bound, giving at most twelve edges and a triangle, also impossible.

Finally let $r=1$ and scale the abscissae to rationals. At least six labels are rational, so at most four are irrational, together spanning at least three dimensions modulo $\mathbb Q$. For any site $(x,y)$, the squares to the seven points have classes
$$
                 [x^2+y^2]-2a[x]\quad (a\in A)
$$
modulo $\mathbb Q$. Nonrational $x$ would give seven distinct classes, impossible. If $y^2$ is nonrational the seven squares give at least four distinct irrational labels, all of the same class, also impossible. Thus $x$ and $y^2$ are rational.

Group nonzero heights by the positive rational squareclass of $y^2$. All irrational labels occur between different groups; each such label is rational plus a nonzero rational multiple of $\sqrt{\xi}$ for their nontrivial product class $\xi$, using a positive representative. Two different product classes cannot give the same label (square the difference of the radical terms). Each fixed product class uses disjoint complete bipartite components on the sites, since each group has at most one partner. Its largest length is rare by [2628] summed over those components. Thus at most one such class occurs, implying $s\le2$. This finishes the line bound.

## 2. Forbidden cores

We claim there are no ten sites using at most six distances, and no fourteen using at most seven. We use [Amit–Claude v3, Propositions 5–6 and Theorem 22][ac] as in [2806, §1][2806].

For clarity, the rational-core argument there applies unchanged because it uses $s\ge3$ and the ten-label bound, not $v\le4$. A core with normalized rational labels has rational coordinates in a basis of two core differences and at most five collinear sites. For a site of nonrational coordinates, the squares to the core modulo $\mathbb Q$ occupy an affine line (rank two would separate all core sites); each such site uses at least three of at most five nonrational labels. The common-line argument of that section puts every site in $\mathbb Q^2+\theta\mathbb Q^2$ with the same $\theta$ in that basis. Then either $s\le2$ or equal $\theta$-coefficients give a separating partition. The nonlattice fourteen-site cores have at least six independent differences by the consecutive-edge argument there. For ten sites the same exact stacked Gram ranks give rational affine dimension at least six on each field record of degree greater than two. This leaves the 22 quadratic field records of rank four.

Translate one core site to zero, scale the first squared label to one, and use the same two-vector basis, with positive definite Gram matrix $G$ over the real quadratic field $K$ of that record. The core coordinates are in $K^2$ by polarization. By the rank four they span all of $K^2$ over $\mathbb Q$. In particular all sites outside $K^2$ differ modulo $K^2$ by nonzero rational proportionality, since $v=5$. There is at least one such site.

For an outside site $X$, the squares to the core modulo $K$ are given by the affine map
$$
    z\longmapsto [X^{\mathsf T} G X]-2[X^{\mathsf T}Gz]
       \quad(K^2\longrightarrow\mathbb R/K)
$$
over $K$. Its linear part is nonzero; it has rank one since rank two would give ten distinct classes, while at most five labels are outside $K$. Its kernel direction is the same for all outside sites by proportionality. Every fiber on the core therefore lies in a parallel row; in particular at most four sites have square in $K$ from $X$ by the check below. At least six sites share at most five non-$K$ labels, so some core pair $a,b$ is equidistant from $X$. Its direction spans the kernel, and $X$ is on its perpendicular bisector.

Here is the full check. Write $d(i,j)$ for squared distances in the core. For each pair $a,b$ take a core site $u$ off its line and set
$$
 \begin{aligned}
  W_0&=d(a,b),& J_i&=d(a,b)+d(a,i)-d(b,i),\\
  H_i&=J_i-W_0,& R_i&=2W_0(d(a,u)+d(a,i)-d(u,i))-J_iJ_u.
 \end{aligned}
$$
Indeed $J_i$ is twice the dot product of $b-a$ and $i-a$, and $R_i$ is $4W_0$ times the product of the signed transverse heights of $u,i$ above the line. Thus equal $R_i$ define exactly the rows. When $a,b$ are equidistant from $X$, distinct rows give different classes modulo $K$. On one row the distinct squares to $X$ correspond exactly to the distinct $H_i^2$, since the foot of $X$ on $ab$ is the midpoint.

From the number of different $(R_i,H_i^2)$ delete the groups of one chosen row, or none; take the smallest remaining count. This is a lower bound on the number of non-$K$ labels needed. Call the pair viable if this count is at most ten minus the core label count. The [exact check](core.py) uses the pinned [patterns] and [solutions][sols], with the conventions of [2806, §1][2806]. It computes in the basis $1,t$ reducing $t^2$ by the monic polynomial in the record; no root approximations enter. On all $22\cdot45=990$ pairs each row has at most four sites. Of these pairs 132 are viable, each needing at least four non-$K$ labels. In every one of the 436 ordered comparisons of distinct parallel viable pairs $a,b$ and $c,d$ in the same record, tested by $R_c=R_d$, the equality $H_c+H_d=0$ holds. This says precisely that the two bisectors coincide.

All outside sites therefore lie on one line, at most six of them by §1. All sites in $K^2$ use at most six labels since at least four lie outside $K$. They number at most thirteen by the already established fourteen-site exclusion, contradicting $n\ge21$.

## 3. The binary diagram and its lower-dimensional cases

Use the construction of [2806, §2][2806] from scratch after scaling a square to one. In brief, embed the finitely generated field of squared ratios into a finite extension of $\mathbb Q_2$ using algebraically independent local transcendence parameters and then algebraic roots. Extend to the complex coordinate field as in that section. Translate one site to zero and rescale the two conjugate complex coordinate lists independently to integral lists $U_i,V_i$ with nonconstant reductions. Their pairwise differences multiply to the actual squared labels times a fixed nonzero scalar. We use **one** embedding of these coordinate fields, so complex ratios on one list and their conjugates on the other remain related before reduction.

Write $F$ for the residue field, $B\subset F^2$ for the set of occupied residue cells and $H$ for its binary span. A pair in cells $b,b'$ has color $Q(b+b')$, where $Q(x,y)=xy$. This color depends only on the label. Call zero deep, other colors root. Let $W$ be the binary span of the realized colors, $w=\dim W$ and $h=\dim H$ over $\mathbb F_2$. We have
$$
 h\le v=5,\qquad Q(H)\subset W,\qquad P(a,b)=Q(a+b)+Q(a)+Q(b)\in W
       \quad(a,b\in H).
$$
Indeed a rational dependence lifts to an integer one with an odd coefficient. For the other assertions, $P$ is bilinear and $0\in B$, so $P(B,B)$ and $Q(B)$ already lie in $W$. At least one root color occurs because neither projection is constant. With any deep pair, the relation “equal or joined by a deep pair” is nontransitive by absence of a separating partition. Thus, after translating by an occupied cell and rescaling the two coordinates by units, we have the elbow
$$
        0,e=(1,0),f=(0,1)\in B,\qquad 1\in W,\qquad H\subset W^2 .    \tag{1}
$$
Use $P$ against $f,e$ for the last assertion. Translation by an occupied cell preserves the span dimension.

Write $k$ for the number of realized root colors, and $t_c$ for the number of labels of color $c$ (put $t_0=0$ if no deep pair occurs). A rich label has multiplicity greater than $n$. We recall the following facts from [2806, §2][2806], valid because §2 above gives the same forbidden cores. Each root graph $G_c$ on $B$ has edge $b b'$ if $Q(b+b')=c$. Its directions are the realized differences $b+b'$ of these edges.

* If every nontrivial component of $G_c$ is complete bipartite, the largest label of color $c$ is rare by [2628] on the disjoint lifted components. Hence $D^2$ belongs to this color and $t_c\ge2$ (otherwise the diameter graph would be a union of stars and isolates). This applies in particular with at most two directions: matchings or induced subgraphs of disjoint four-cycles.
* If a cell has two different neighbors in $G_c$, its population is at most $t_c^2$. In fact for anchors in those neighbors the ordered pair of radii is injective in the cell. Normalize the two coordinate lists by the anchors separately to zero and one; both denominators are units. Given the ordered squares divided by the anchor square, say $\alpha,\beta$, the two coordinates are roots of $T^2-(1+\alpha-\beta)T+\alpha$. The reductions of $\alpha,\beta$ are equal and nonzero, so the reduced roots are distinct, and the cell picks the first one. Thus the actual ordered coordinates are determined.
* Every bipartite union of root graphs costs at most three labels, since the larger lifted side (after assigning isolates too) has at least eleven sites and omits all those labels. Across two disjoint sets of sizes at least two with at most two cross labels the product of sizes is at most twenty by [2748, (1)][2748]. For the one- and two-slope transfers below we also use [2807] as in [2806, §2][2806]: sides of sizes at least four and sum at least eleven cannot have at most three cross distances including a diameter of their union.

Suppose first $h\le4$. Then there are at most sixteen occupied cells, so (1) applies. Sections 4–6 of [2806] exclude all but diagrams inside $\mathbb F_4^2$. To specify the transfer, the large-span argument uses $h\le4$ and three disjoint triples of equal-product directions obtained from $w\ge4$ and the first fact above. The smaller-span computation uses only $h\le4$, (1), the direction and ordered-radii constraints, the diameter and multiplicity restrictions and the same geometric bounds; it transfers any four-element subdiagram out of that computation. Neither step uses the ambient rational rank again. On a four-element subdiagram recode $(x,y)$ as $(x,y^2)$ as there. Each root color is a non-axis slope, with a block on each parallel line. Each active slope uses at least two labels, and one or two slopes are excluded by [2806, §3][2806] with the same cores, diameter and cross-distance bounds.

For three slopes recall the local conclusion of the **excess-block** calculation in [2806, §3][2806], before using the quotient dimension there. On any two-label slope not carrying $D^2$, the larger label is rich. In some block it has more pairs than the block population. The cited calculation, using the local ordered-radii hypotheses, supplies a subset of that block with rational affine rank at least three whose differences, divided by one cross edge, are all in
$$
                    E=\mathbb Q(i,\sqrt3).
$$
There cannot be two such slopes. Indeed their two rational difference spaces of dimension at least three in $V$ intersect nontrivially. Dividing a common nonzero vector by each chosen cross edge shows that the ratio of the two edges lies in $E$. This ratio and its conjugate are units in the split coordinate lists since both edges have nonzero products on reduction. In $E$ conjugation acts on reductions by squaring by the valuation argument in that section (extend the embedding to $E$ if needed). Thus if their reductions are $r,r^2$, the ratio of the two nonzero colors is $r^3=1$, as $r$ belongs to $\mathbb F_4^\times$. This is the same slope, a contradiction.

Some deep axis line has at least six sites, so $t_0\ge3$ by [Erdős–Fishburn][EF]. Three two-label slopes would give two of the forbidden excess slopes. Thus necessarily $t_0=3$, the slope costs are $2,2,3$, and $D^2$ is in one of the two-label slopes.

**Transverse row bound.** Let the four parallel lines of the three-label slope have populations $p_1,\ldots,p_4$. Each has at most nine sites by §2: the three slope labels and the three deep labels bound its entire palette. Every deep axis line has at most seven sites by [Erdős–Fishburn][EF], so $n\le28$. The three rich slope labels need at least $3(n+1)$ cross-cell pairs. A line with population $p$ gives at most $3p^2/8$ by the sum of its four squared cell populations. Hence $\sum p_i^2\ge8(n+1)$.

For $21\le n\le24$ the sum is at most $162+(n-18)^2<8(n+1)$ by concentrating up to the cap nine. For $25\le n\le28$, if all four have size at least two it is at most $166+(n-20)^2<8(n+1)$. At $n=25$ even a positive minimum gives at most $163+6^2<8(n+1)$. Thus the smallest line has at most one site and the other three together have $25\le m\le27$.

Keep those three lines and take as rows the four transverse lines of a two-label slope. In any row with all three cells occupied, each cell has size at most four by ordered radii, and the pattern $3,2,1$ is forbidden by [2549, geometry Lemma A][geometry] (two cross labels, neither inside cells, with ordered injectivity). Thus the row sum $z$ is at most six in that case. The sum of squares in a row is therefore at least $z^2/3\ge9z-42$ for $z\le6$, and at least $z^2/2>9z-42$ for $z>6$. At least one row exceeds six. Hence the sum of all twelve squared populations is strictly greater than $9m-168$. But the three lines must supply all the rich slope pairs, so the same sum is at most
$$
             162+(m-18)^2-6(m+1)\le9m-168\qquad(25\le m\le27).
$$
This contradiction finishes $h\le4$.

## 4. Five-dimensional supports

Henceforth $h=5$. Call a vector of $H\setminus(B+B)$ missing. If each occupied cell is a singleton then $|B|=n>16$ and no direction is missing, since $B$ meets each translate.
If a cell repeats, use two sites in it as anchors. At most six of the other sites are equidistant from them by §1. Each ordered pair of distinct radii that occurs has both labels in one color and gives at most two sites by circle intersection. Thus
$$
           19\le n-2\le6+2\sum_c t_c(t_c-1),
                \qquad \sum_c t_c(t_c-1)\ge7.                  \tag{2}
$$
It follows that $k\le6$, since otherwise there are at most two extra labels beyond one per active color, including deep.

**Six roots with a repetition.** We show $|B|\ge15$. The seven positive label counts have only two possible multisets by (2): a four and six ones, or a three, a two and five ones. For $t_0=1,2,3,4$ respectively, we can choose $j=3,4,4,5$ different root colors each consisting of one rich label. Write $s_1,d_2,g$ for the counts of cells with one, two, and at least three sites, with $T$ the total population in the last group. Then
$$
             j(n+1)\le\binom{s_1}{2}+2j d_2+T .
$$
Indeed the singleton pairs count at most once across the colors. For each chosen color a double has at most one neighboring cell by ordered injectivity, of size at most two by two circles; charge two pairs to it in a double-singleton block and two to each end of a double-double block. Each cell of size at least three has at most one individual neighbor **in total** across the chosen colors, else its sites lie on two circles with distinct centers.

Now $n=s_1+2d_2+T\ge21$, $3g\le T\le (2t_0+1)g$ by [Erdős–Fishburn][EF] and §2. For $s_1+d_2+g\le16$ simply loop over nonnegative integers with these bounds and
$$
                j(s_1+1)+(j-1)T\le\binom{s_1}{2}.
$$
The respective minima of $s_1+d_2+g$ are $15,16,15,16$, checked in [flat.py](flat.py).

**The missing flat.** If $|B|\ge15$ and some $u$ is missing then $|B|\le16$. Project along $u$, writing $H$ as a four-space times a bit. The set $B$ is the graph of a Boolean function on the whole four-space or all but one point. At each four-space direction $a$, a lift is missing exactly when the difference $f(x+a)+f(x)$ is constant over all defined pairs, in which case the missing lift has the opposite final bit. These constant-difference directions form a subspace and the constants are linear there: for distinct directions $a,b$ and defined endpoints $x,x+a+b$, at least one of $x+a,x+b$ is defined; equal directions are immediate. The missing set is therefore $u+T_0$, where $T_0$ is the graph of these constants. Its dimension is at most two. Otherwise subtract a linear extension of the constants from $f$; the result is constant on the occupied portions of cosets of a subspace of codimension at most one, and hence agrees with an affine function. This contradicts the full span, since $0\in B$. Thus at most four directions are missing.


## 5. Large color span on a large support

Here and in §6 assume **either** every cell is a singleton **or** a cell repeats and $k=6$. Put $m_c=|\{x\in H:Q(x)=c\}|$, counting all directions including zero, whether realized or not. There are at most eleven different values on $H$: this follows from the ten labels in the singleton case, and otherwise from $k+1=7$ colors and §4's at most four missing directions. The zero fiber has odd size: in the absence of deep pairs it is just zero since all directions are then realized; otherwise the two nontrivial axis sections intersect only in zero. Also $H$ cannot be contained in a line over $F$, since it has an elbow or else $Q$ would give 32 different values on that line section.

### Parity and size of fibers

We give the details because the bound of **eleven** values is one beyond [2764, §4][2764]. Every nonzero fiber is Sidon: four distinct points of it cannot sum to zero. Indeed a point $(x,c/x)$ and its translate by a nonzero $(p,q)$ on the same fiber require
$$
                       qx^2+pqx+pc=0,
$$
which has at most two roots. Consequently $m_c\le7$ for $c\ne0$. Otherwise translate eight points in that fiber by one of them to obtain zero and seven others. No binary dependence of weight one through four among the seven is possible (for three include the zero). In dimension five there are two independent dependencies. Their two weights and the weight of their sum total at least fifteen but at most fourteen by counting each coordinate.

Let $O$ be the set of values with odd fiber size. Form the binary matrix with rows $(1,c)$ for $c\in O$, writing $c$ in any binary basis of $W$. The columns are mutually orthogonal, including each to itself. Indeed each inner product is the sum on all of $H$ of a product of two functions of degree at most two, hence zero by monomial summation on a five-space. Since $0\in O$, if the span of $O$ has dimension $r$, the column rank is $r+1$. Thus
$$
                  2(r+1)\le |O|\le 2^r .
$$
The size is even and at most eleven. It must be eight with $r=3$, or ten with $r=4$. In the latter case the complement of $O$ in its four-space also has the orthogonality property by summation of degree at most two over a four-space. Translating this six-element complement to include zero preserves the property by column operations. Its rank inequalities would force $r'\le2$ and $6\le 2^{r'}$, impossible. Hence $O$ is a three-space.

For a nonzero functional $\ell$ on $W$, the Boolean quadratic $\ell Q$ is nonzero since the colors span $W$. Its weight is at least eight. Indeed with $F_\ell=\sum_{x\in H}(-1)^{\ell Q(x)}$, squaring and grouping by the difference gives
$$
           F_\ell^2=32\sum_{t\in\operatorname{rad}(\ell P)}
                          (-1)^{\ell Q(t)} .
$$
The exponent on the radical is linear. The polar rank is zero, two or four, so $|F_\ell|$ is zero, 32, 16 or 8; the weight is $(32-F_\ell)/2$. At weight eight the polar rank is two, the form vanishes on the radical and the support is one coset of that three-space.

### The three even fibers

Assume $w\ge4$. Write $E_0$ for the set of nonempty even-fiber values, all outside $O$, each of size at most six. Their images span $W/O$. No nonzero functional vanishing on $O$ can be supported on just one of these values by the weight bound.

If $|E_0|\le2$, this forces $w=4$. For completeness the two-fiber argument of [2764, §4][2764] applies to the full $Q(H)$, not merely to realized directions. For the functional annihilating $O$ the support $A$ has size eight or twelve.

* At eight, each fiber there has size at most four by distinct pair sums in a space with seven nonzero differences. Thus both have four. The sum $t$ of the four points in one is a nonzero element of the difference space, not a difference of two of those four. Translation by $t$ interchanges the two fibers. Hence $P(x,t)$ is constant on $A$ and its difference space lies in the $F$-line $Ft$. But on the translate of this line, $Q(a+zt)=Q(a)+zP(a,t)+z^2Q(t)$ is nonconstant, since both values occur. Two values cannot account for eight points.
* At twelve the polar rank is four and the nonzero radical vector $t$ preserves $A$ by translation. The affine span of $A$ is all of $H$: otherwise the quadratic vanishes on a hyperplane, so after changing affine coordinates its multilinear expression is a coordinate times an affine function, of polar rank at most two. On $A$, $P(x,t)=Q(x+t)+Q(x)+Q(t)$ takes at most two values. Hence $P(\cdot,t)$ has binary rank at most one on $H$. Its kernel has dimension at least four and lies on the $F$-line $Ft$. If $Q(t)\ne0$, then $Q$ is injective there. Otherwise translate the kernel by a transverse element of $H$: on that translate $Q$ is injective by its linear term. Either gives at least sixteen values.

Thus $|E_0|=3$, with eleven full colors. In the singleton case this leaves no deep pair and just one label for each of the ten root colors. Each needs at least three directions by §3, requiring at least $7\cdot3+3\cdot4=33$ nonzero vectors, impossible.

In the repeated case the four missing directions must have four distinct values absent from the realized colors. Thus they form a two-flat $M=u+T_0$ of singleton fibers. The seven realized colors comprise $0$, three other elements of $O$, and all three members of $E_0$. We have $w=4$ or $5$, since three independent images in $W/O$ would admit a functional supported on just one.

If the three nonzero realized odd values are dependent, a functional on $O$ annihilates them and takes value one on the four missing colors. Extend it to $W$ so that at most one of the three even values gets a one: in dimension four we may toggle all three, and in dimension five may kill two independent modulo $O$. The resulting quadratic has weight between four and ten, hence eight. Its support is an affine three-space containing $M$. The complement of $M$ in it is a parallel two-flat of a single nonzero color, contradicting the Sidon property.

### Exact two-flat check

For the independent triple use binary basis vectors $1,2,4$ for these colors in $O$. These are names of abstract vectors here, not the specific scalar one in (1). We write sums as XOR. The three even values can be written, by extending the basis, as
$$
 \begin{array}{ll}
  8,\ 8+x,\ 8+y & (w=4,\quad 1\le x<y\le7),\\
  8,\ 16,\ 24+x & (w=5,\quad 0\le x\le7).
 \end{array}
$$
Indeed in the second case their images in the quotient are the three distinct nonzero elements, as a repeated image would leave a functional supported on one. Let $C$ be the seven realized colors.

Order the missing colors $3,5,6,7$ on $u,u+a,u+b,u+a+b$, respectively; every ordering is possible by choosing the base point and basis of the flat. Extend $a,b$ by $p,q,r$ with $p+q+r=u$ to a basis of $H$: choose two vectors in the quotient whose span does not contain $u+T_0$ and take the third by the sum rule. The second difference $P(a,b)$ is $3\oplus5\oplus6\oplus7=7$. For $z\in\langle p,q,r\rangle$ put
$$
 Y_z=(Q(z+a)+Q(z),Q(z+b)+Q(z)).
$$
This pair is affine in $z$. If $Q(z)=c$ and $Y_z=(x,y)$, the four values on the coset are $c,c+x,c+y,c+x+y+7$.

Here are the full tests in [flat.py](flat.py).

1. For each list $C$ collect all such pairs with their possible starts $c$ having all four entries in $C$. Choose $Y_0$ with start zero. The pair $Y_u$ is fixed by the missing colors. For the remaining six cosets retain pairs $Y$ for which $Y+Y_u+Y_0$ is also listed, by the partner coset under addition of $u$.
2. Choose $Y_p\le Y_q\le Y_r$ in lexicographic order, since the three vectors can be permuted. Here $Y_r=Y_u+Y_p+Y_q$ and all other pairs are determined by affinity.
3. In the order $0,p,q,p+q,r,p+r,q+r,u$ take all possible starts on the five cosets from $p$ through $p+r$. The start at $q+r$ is forced by the vanishing sum of a quadratic over the three-space. Test that it is listed. Require the full set of colors, the correct parity on every fiber, and distinct unordered-pair sums within each nonzero fiber, using coset order and two low bits for $a,b$ as binary vector indices.

| $w$ | Lists | Pair types | Tables | Correct values and parity | Also Sidon |
|---:|---:|---:|---:|---:|---:|
| 4 | 21 | 134,562 | 21,384 | 19,080 | 0 |
| 5 | 8 | 1,370 | 0 | 0 | 0 |

These are necessary tests on abstract binary quadratic tables. No sufficiency or field realization of a surviving table is presumed.

## 6. The eight-element field

### The three-ray argument

The following normalization from [2764, §4][2764] applies also to §7. As $H$ is not collinear over $F$ (in §7 we have (1)), choose $e',f'\in H$ independent over $F$ and divide $Q,P,W$ by $P(e',f')$. Both coordinates in that basis belong to the new space $W'$ by pairing against $f',e'$. Thus $w\ge3$.

If $w=3$, every nontrivial intersection of $H$ with an $F$-line through zero has binary dimension two or three: for $a\ne0$ on that line in $H$ this is the kernel of $P(a,\cdot)$ in $H$, and a nonzero coordinate projection on the line is injective into $W'$. Exactly one such line has intersection of dimension three. Two would intersect nontrivially in $H$, and 31 nonzero vectors cannot be partitioned into triples. Rechoose $e'$ on this line and $f'$ independent, renormalizing. Then $H=W'\times Y$ in these coordinates, where $Y$ has dimension two and contains one (the horizontal section is the entire $W'$, and $f'$ gives $(0,1)$). The polar identity gives $W'Y\subset W'$. The set of field scalars preserving $W'$ by multiplication is a field: every nonzero such scalar permutes $W'$. Its degree over the binary field divides three and it contains $Y$, so it is $\mathbb F_8$. Hence $W'=\mathbb F_8$ as it contains one.

We continue here under the large-support assumptions of §5 with $w=3$. In the original split coordinates, if there is a deep pair then $W$ is a multiple of $\mathbb F_8$ containing one by (1), so $W=\mathbb F_8$ and $H\subseteq\mathbb F_8^2$. In this situation
$$
                             t_0\ge2 .                           \tag{3}
$$
Indeed with one deep label each row or column holds at most three sites, and three are equilateral. In the varying split coordinate the quotient of two appropriately oriented side differences is a primitive cube root of unity. Its reduction has order three by $X^2+X+1$, so two such differences cannot be units with reductions in $\mathbb F_8^\times$. All three have equal valuation, so a triple is in one cell. A triple cell is thus an isolated triangle of the deep graph, and a double cell has no outside deep neighbors. All other vertices have deep degree at most two, making the sole label rare. It would be the diameter, excluding triangles, but eight rows of size at most two cannot suffice. This proof also gives (3) in §7.

### Faces and rhombi

In a one-label root graph mark the cells of degree at least two. These are singletons by ordered injectivity. For the label to be rich, the induced graph of marks must have more edges than marks. Indeed an edge to an unmarked cell charges only that cell's population, and an isolated edge lifts to a star or $K_{2,2}$ by the two-circle bound, costing at most the population of its two ends. The charges are disjoint, as in [2806, §5][2806].

Suppose this rich label has three independent directions in its **full** fiber. The graph on $H$ is a union of cubes; the marks in some cube must induce an excess. This forces full square faces in at least two different orientations. Up to five vertices cannot have excess: the cube is bipartite without $K_{2,3}$, so even at five the $2+3$ split gives at most five edges. For six vertices the deleted pair must be adjacent since the cube has twelve edges. Then there are intact faces in two different orientations; the claim is immediate for seven or eight vertices as well.

Each full face gives a Euclidean rhombus, since opposite sites have two distinct common neighbors at the side length, symmetric about the midpoint. Its two diagonals have the same binary direction, the sum of the two side directions. This has nonzero product: distinct equal-nonzero-product vectors differ in both coordinates. The two diagonal labels are different, since equality would give twice the side square by the parallelogram law, which is deep on reduction. Thus each face needs two labels in its diagonal root color. Distinct side labels need distinct unordered diagonal label pairs, because their sums are four times the respective side squares.

### With deep pairs

Use the model $t^3=t+1$ for $\mathbb F_8$, with bits representing coefficients in increasing order, and index $(x,y)$ by $x+8y$ as an integer. The binary hyperplane $H$ in the six-space has two types up to interchange and independent nonzero scalings of the axes: one or both of its defining coordinate functionals are nonzero. The nonzero scalars act transitively on the nonzero functionals since a nonidentity stabilizer would annihilate all field elements under the functional by subtraction. Thus representatives are the kernels of dot product with masks $2,18$ respectively. Axis scalings only rescale the color names.

The [fiber check](flat.py) lists all seven nonzero fibers by scanning the 32 directions in each hyperplane. In particular all seven are nonempty, so $k=7$ in the singleton case, and otherwise $k=6$ here. By (3) at most one active root has more than one label. For mask 2 all seven fibers are independent triples and the three possible diagonal colors within each triple are distinct. At least one triple has a rich sole label, requiring two different diagonal colors with multiple labels, impossible.

For mask 18 the fiber at 3 has size one. The fibers at $1,6,7$ are independent triples; the only repeated diagonal colors in their respective lists are $5,4,2$, each with fiber of size five. If color 3 is active it must be the unique multiple-label root carrying the diameter (§3); then at least two triples are active with rich sole labels, impossible. Otherwise all the other six are active. At least one triple has a rich sole label, forcing a multiple-label fiber of size five. Thus all three triples have sole labels and at least two are rich, requiring different multiple-label colors. This too is impossible.

### Without deep pairs

All directions are realized, with no nontrivial zero of $Q$ on $H$. In the three-ray coordinates $Q$ after scaling is $A x^2+xy+B_0 y^2$ with $A,B_0\in\mathbb F_8$ and $A\ne0$. Change $x$ to $Ax$ and multiply the form by $A$ to get $x^2+xy+AB_0y^2$ in the new variable. The last coefficient is not in the image of $z^2+z$, else a nonzero $y\in Y$ yields a nontrivial zero. This image is a binary hyperplane excluding one, so translating $x$ by a multiple of $y$ gives last coefficient one. A common scaling of coordinates with the corresponding color scaling takes $Y$ to $\langle1,t\rangle$: nonzero scalars act transitively on the seven binary two-spaces since any nonidentity scalar generates the group of prime order seven.

For $Q=x^2+xy+y^2$ on this model the [fiber check](flat.py) gives three independent triples, three fibers of size five and one of size seven. Each of the latter four contains three directions $a,b,a+b$. All seven colors occur. No sole label can be the diameter. For three independent directions some cube has at least six occupied cells since $n\ge21$ and there are four cubes. On six vertices of a cube at least six edges remain, giving a cycle. For a dependent triple, some four-point coset of $\langle a,b\rangle$ contains at least three sites, forming a triangle.

Every sole label therefore forces a rhombus. This was proved above for independent triples. In a larger fiber use a dependent triple and a fourth direction $d'$. Pair the eight four-point cosets of $\langle a,b\rangle$ by translation by $d'$. Some pair contains at least six sites, and each coset contains at most three since four equidistant sites are impossible. The two triples have at least two common positions under translation, giving a full face and hence a rhombus.

Three extra labels beyond one per root can give three double colors or a triple and a double, providing respectively three or four possible unordered diagonal pairs against four or five sole labels. Otherwise one root has four labels. The triple-direction fibers at $2,3,6$ have possible diagonal color sets $\{4,7\},\{1,7\},\{5,7\}$ respectively. At least two have sole labels, forcing the multiple-label color to be 7. But then color 1 has a sole label with possible diagonals only in $\{1,2,4,6\}$. This finishes the large-support cases.

## 7. Smaller supports with a repetition

We are left with an occupied cell of population at least two, $h=5$ and $3\le w\le k\le5$. We have (1). The finite exhaustion in [small.py](small.py) works with partial formal products when $w\ge4$, not a bound on the size of the residue field.

### Generating the supports

Write $C$ for the set of active colors, including zero. For $w=3$ we have $H\subseteq\mathbb F_8^2$ and (3) by §6. Use its split encoding and list all binary hyperplanes containing the elbow, i.e. nonzero dot masks vanishing at indices 1 and 8. For each spanning $C$ containing zero and one with $k=3,4,5$, start with the elbow and adjoin cells in increasing index order, keeping all pair colors in $C$. Test each support spanning the hyperplane and realizing precisely $C$.

For $w\ge4$ choose a binary basis of $W$ from the active colors starting at one. Label the basis by the low-to-high bits $1,2,\ldots,2^{w-1}$, with $q=2^w$. Encode a cell by $x+qy$ in integer notation. For $w=5$ the only $C$ is zero and the basis. For $w=4$ either there is no extra color (case 0) or there is a sum of at least two basis elements. Permuting the basis elements other than one leaves just $3,6,7,14,15$ as possible sums, by weight and inclusion of the low bit.

Use $w(w+1)/2$ formal product bits in upper-triangular order, beginning with one times each basis element. Let $D_0(x,y)$ denote the formal product of the two binary coordinate vectors by distributivity and commutativity, and identify a color with its low bits. The kernel of evaluation in $F$ avoids every formal product of two nonzero vectors; there are $q(q-1)/2$ distinct such products, checked directly. In particular two distinct color reductions of one product cannot hold in a kernel avoiding these vectors, by considering products with one.

Maintain only the subspace $T$ spanned by relations required so far, initially zero. To impose a relation $v'$ adjoin $T+v'$ to $T$ by union and reject if a forbidden product is present. Here are the full branching rules, adapting [2764, §5a][2764].

1. Start from $0,e,f$. For each further cell $(x,y)$ and color $z\in C$ to zero, require $z+x,z+y\in C$ for the two elbow neighbors (binary sums), and impose $D_0(x,y)+z$. This also enforces the two elbow relations by distributivity.
2. For each link to a previously chosen non-elbow cell, with difference $(x',y')$, impose $D_0(x',y')+z'$ for every possible $z'\in C$, branching separately. A reduction already in $T$ is unique. A cell is taken at most once, and choices of cell and color to zero are made in increasing order. Candidates infeasible at the current stage may be deleted from all descendants, since relations only grow. Empty relation lists on a pair forbid simultaneous selection.
3. Upon reaching binary span of size 32, restrict all further additions to that span. Test each resulting support whose pair colors realize all of $C$, including before any such further addition.

Every actual configuration has a branch through these rules: take its actual colors and all the imposed relations belong to its true kernel. Extra formal partial kernels need not come from fields and only enlarge the test.

### Testing supports, label counts and populations

For each generated support use $G_c$ of §3 and let $G_0$ record deep pairs between **different** cells. The following describes the successive columns of the computation.

* **Directions, complete.** Reject first if two roots each have at most two directions, then if two roots have every nontrivial component complete bipartite. Denote by $\mathcal S$ the surviving set of roots having this latter property, of size at most one. Test a component by taking the two opposite neighbor sets of any edge: they must be disjoint and their complete product must equal its edges.
* **Budget.** Let $\mathcal R$ be the roots whose induced graph on marks has at most as many edges as marks, where marks are cells of degree at least two. By §6 each needs an extra label unless it carries $D^2$. Every root in $\mathcal S$ must carry $D^2$ and needs an extra label regardless. Thus a necessary lower bound on the label total is
$$
              k+|\mathcal R|-\mathbf1_{\mathcal S=\varnothing}
                  +\begin{cases}2&w=3,\\1&w>3.\end{cases}
$$
* **Labels.** List every positive composition of ten indexed by $C$, obeying the last inequality of (2), also (3) when applicable, and no sole label on $\mathcal S$. The forced diameter colors are $\mathcal S$ and the sole-label members of $\mathcal R$, together at most one. Every bipartite union of root graphs must cost at most three labels by §3. Test unions of four roots first (any such bipartite union rejects), then the maximal bipartite unions of at most three; subunions are weaker. Also discard a root with at most two labels whose entire graph off isolates is a single complete bipartite graph. A sole label was already forbidden there. With two, at least one is rich but the total number of pairs is at most twenty by §3 if both lifted sides have size at least two, and at most $n-1$ otherwise.
* **Caps.** In all remaining assignments $1\le t_0\le6$, checked explicitly. For these six values, any deep clique (in particular a cell, row or column) has population at most
$$
                      m=3,5,7,9,9,9
$$
respectively by [Erdős–Fishburn][EF] and §2. Start each cell bound $U_i$ at $m$ and decrease it to at most $t_c^2$ for every root graph in which the cell has degree at least two. A deep neighbor gives $U_i\le m-1$. If also $t_0=1$ this gives $U_i=1$: two sites in the cell and a third in that neighbor would be equilateral, impossible since in the varying coordinate the valuations on the sides are not all equal. This last observation uses no restriction on the residue field. Require $\sum_i U_i\ge21$.
* **Multiplicity.** Take each permitted diameter color $d_*$, including zero unless ruled out. At populations $p_i$ of total $n$ the necessary pair counts are
$$
 \sum_{ij\in E(G_c)}p_i p_j
       +\mathbf1_{c=0}\sum_i\binom{p_i}2
       \ \ge\ t_c(n+1)-(n-3)\mathbf1_{c=d_*} .                     \tag{4}
$$
This counts all original-site pairs by color; the right side uses at least four diameter pairs and at least $n+1$ for each other label. It is nondecreasing in $n$. First compare the left side at the caps against the right side at 21.
* **Left.** Enumerate positive integer populations up to the caps with sum at least 21 and test (4) at the actual total. In the recursion bound a cell and each assigned deep neighbor by combined size $m$. For any root with one or two labels, the total size of all neighboring cells has a lower bound by counting unassigned ones as one each. If this bound is $b\ge2$, then with one label the current cell has at most two sites for $b=2$, at most one for $b>2$ by circle intersections. With two labels its population is at most $\max(1,\lfloor20/b\rfloor)$ by the cross bound. Branches which cannot reach 21 even at the remaining caps are skipped.

The four test columns from Total through Budget count generated support records, the next two count assignments including supports, and multiplicity also includes the choice of diameter color. No order cutoff other than the derived caps is used. The $w=k=3$ loop produced no supports.

| Model | $k$ | Total | Directions | Complete | Budget | Labels | Caps | Multiplicity | Left |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W3 | 4 | 1,287 | 861 | 96 | 96 | 72 | 24 | 24 | 0 |
| W3 | 5 | 85,308 | 43,179 | 9,579 | 2,196 | 4,512 | 0 | 0 | 0 |
| W4-0 | 4 | 524 | 216 | 30 | 30 | 18 | 0 | 0 | 0 |
| W4-3 | 5 | 17,050 | 332 | 40 | 0 | 0 | 0 | 0 | 0 |
| W4-6 | 5 | 16,164 | 1,344 | 204 | 156 | 0 | 0 | 0 | 0 |
| W4-7 | 5 | 10,884 | 804 | 144 | 24 | 0 | 0 | 0 | 0 |
| W4-14 | 5 | 18,266 | 1,440 | 288 | 48 | 0 | 0 | 0 | 0 |
| W4-15 | 5 | 20,978 | 1,200 | 336 | 48 | 96 | 0 | 0 | 0 |
| W5 | 5 | 304,704 | 6,240 | 432 | 0 | 0 | 0 | 0 | 0 |

All possibilities have been excluded. $\square$

## Reproduction

With Python 3.10 or later, standard library only, and assertions enabled:

    python3 -IB core.py L10.json solutions.json | diff -u core.txt -
    python3 -IB flat.py | diff -u flat.txt -
    python3 -IB small.py | diff -u small.txt -

The first two inputs are the raw [patterns] and [solutions][sols] at the pinned commit, in the lexicographic edge order and increasing power convention of [the catalogue code][few]. The program checks their Git blob SHA-1s. Alternatively omit the two filenames and supply a JSON array of their original file strings on standard input. These programs certify the quadratic bisector checks, the five-dimensional finite tests and the smaller-support exhaustion, not the antecedent classifications themselves.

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
