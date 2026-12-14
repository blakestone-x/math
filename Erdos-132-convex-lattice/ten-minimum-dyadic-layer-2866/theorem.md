# Ten planar distances: the minimum dyadic layer and squared rank four

Let $S$ consist of $n\ge21$ distinct Euclidean plane points realizing exactly ten distinct positive distances. Denote their **squares** by $\lambda_1,\ldots,\lambda_{10}$, called labels. Put
$$
    L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\qquad
    s=\dim_{\mathbb Q}L,\qquad
    F=\mathbb Q(\lambda_i/\lambda_1:1\le i\le10).
$$
A distance is **rare** if it occurs on at most $n$ unordered pairs of $S$.

**2866. Theorem A (computer-assisted).** Suppose $F$ admits an embedding into a characteristic-zero complete discretely valued field $K$ with residue characteristic two. Write $\nu$ for the induced valuation. Take the minimum
$$
         b=\min_i \nu(\lambda_i/\lambda_1).
$$
Suppose that for every $i,j$ attaining this minimum,
$$
                          \overline{\lambda_i/\lambda_j}^{\,15}=1 .       \tag{1}
$$
Then two distinct distances are rare.

The bar means reduction at the given embedding. Neither the choice of scale nor the absolute normalization of the valuation matters. In particular the condition holds when the residue field has size $2,4$ or $16$. Only the ratios on the minimum layer need satisfy (1); no splitting of the planar metric is assumed.

**Theorem B.** If $s\le4$, two distinct distances are rare, without any place assumption.

The conclusions hold also with **at most** ten distances, and at $n=21,22$ without a distance-count hypothesis, under the respective conditions. For fewer distances use [2649] and [2764]. With at least eleven, failure requires at least $1+10(n+1)$ pairs, and equality at order 22 would give a unique diameter pair, impossible as in [2785, Corollary][2785].

These are sufficient conditions towards [Erdős–Pach #132][ep], not an unrestricted solution. We use the previous results with their cited computational dependencies. The new tests extend the dyadic methods of [2764], [2851] and [2859]; the argument below includes a geometric restriction on any coarsening of the labels that makes two sites indistinguishable from the other sites. No historical priority claim.

## 1. A quotient of the labels at two anchors

Suppose there are fewer than two rare distances. As in [2806, §1][2806], using the results there preceding any rank restriction, the diameter $D$ is rare, it occurs at least four times, its graph is a forest but not a union of stars and isolates, and every other distance occurs on at least $n+1$ pairs. There is no separating partition: no partition into at least two parts with some part nonsingleton and disjoint within-part and between-part palettes. We have $s\ge4$ by [2806, Corollary][2806].

**Anchor lemma.** Group the ten labels in any way into colors and let $t_c$ be the number in color $c$. Suppose there are distinct sites $X,Y$ such that for **every** site $Z$ other than these two, the labels of $XZ,YZ$ have the same color. Then
$$
                        \sum_c t_c(t_c-1)\ \ge\ 8.                       \tag{2}
$$
No valuation, axis condition on $X,Y$, or restriction on their mutual label is needed.

We record first the needed line facts and specify the transfer from [2851, §1][2851]. Any seven collinear sites under the present failure assumption have the following properties after a similarity putting them at $(a,0)$ with $a$ in a set $A$ containing zero and one:

1. $T=\operatorname{span}_{\mathbb Q}A=\langle1,\alpha\rangle_{\mathbb Q}$ has dimension two.
2. $L_0=\langle1,\alpha,\alpha^2\rangle_{\mathbb Q}$ has dimension three, and exactly one of the ten labels is outside $L_0$.
3. For every site $(u,v)$ we have $u^2+v^2\in L_0$ and $uT\subset L_0$.

Only the first, rank-independent part of the line argument is used, **not** its adjacency-rank bound for a five-dimensional site span. To recall the details:

* The physical differences have $|A-A|\le21$. Rational rank three or more would project generically to three-space spanning it with the same difference count. The supporting-facet argument there gives at least $15+2(k-1)(m-1)$ differences for $k$ levels and $m\ge3$ points on the noncollinear facet. With two levels of sizes four and three there is strictness in the nonzero fiber by noncollinearity (reverse if needed); if the four are collinear, the three translates of them by the facet points already give at least nine in that fiber. Thus in all cases rank at least three would give more than 21.
* At rational rank one, at least six labels are rational in the chosen scale, leaving at most four irrational labels spanning at least three dimensions modulo $\mathbb Q$. The seven squares from a site $(u,v)$ have classes $[u^2+v^2]-2a[u]$. Irrational $u$ gives seven distinct classes, and with rational $u$ irrational $v^2$ gives at least four different labels in one nonzero class. Both are impossible. With all $u,v^2$ rational, group nonzero heights by the rational squareclass of $v^2$. Each nontrivial product class between groups forms a union of disjoint complete bipartite graphs on sites: each group has only one possible partner of that product class. Its labels are irrational in a single radical direction modulo $\mathbb Q$, disjoint from those of different product classes. Thus its largest label is rare by [2628] summed over components. At most one nontrivial product class can occur, contradicting $s\ge4$.
* At rank two, the supporting-row bound of [2764, §1][2764] gives $|A-A|\ge19$. All line labels lie in $L_0$, which is in $L$ by polarization. Hence there are exactly nine line labels and $\dim L_0=3$ by $s\ge4$, as asserted. In the rational two-coordinate model of $A$ no five points lie on a line: as in [2851, §1][2851], five in a maximal row with two others give at least $9+2\cdot6=21$ differences (also if the other heights are opposite, by including their mutual difference); six give at least 23. From any site at most two of the seven squared lengths can be the sole exceptional label. The other at least five sites span $T$ affinely, and the map $a\mapsto [u^2+v^2]-2a u\bmod L_0$ on $T$ is affine. Its vanishing on these sites gives property 3.

In fact eight collinear sites are impossible. Every seven-subset has rational affine dimension two, so the whole eight do: any independent triple of differences from a common site would already occur within seven. In their rational plane the supporting-row count gives at least 21 differences. Indeed for $k$ rows parallel to a supporting edge, maximum size $m$, first row size $m_1\ge2$ and row sizes $m_i$,
$$
  |A-A|\ \ge\ 2m-1+2\sum_{i>1}(m_i+m_1-1)
       \ \ge\ 15+2(m+k-3)\ \ge\ 21
$$
where now $A$ denotes the eight abscissae. The first bound counts zero-height differences and both signs of differences from row one. For the last bound $mk\ge8$. Thus all ten labels are on the physical line, giving $s\le3$.

Now suppose (2) false. The sum is even and at most six. Equal radii to $X,Y$ give at most seven other sites on their perpendicular bisector. Every ordered pair of **distinct** labels in the same color gives at most two sites by circle intersections. This counts even nonrealized assignments as possibilities, and gives
$$
          19\le n-2\le 7+2\sum_c t_c(t_c-1)\le19 .
$$
Thus $n=21$, exactly seven sites are on the bisector, and every ordered pair counted gives exactly two sites. Reflect across the bisector. The two anchors are swapped; each equal-radius site is fixed. The two sites of each ordered unequal-radius assignment are taken to two distinct points of its reversed assignment. That assignment also has two sites and admits at most two points, so both reflected points are in $S$. Distinct assignments cannot share a site because the actual ordered radii are determined. Thus $S$ is invariant under this reflection.

Use the bisector as the physical line in properties 1–3. Set $M=\{u:uT\subset L_0\}$. Then $M M\subset L_0$. Indeed $M\subset L_0$ since $1\in T$; if $\alpha$ has degree three then $L_0$ is a field, and otherwise $1,\alpha,\alpha^2,\alpha^3$ are independent since $\dim L_0=3$. In that case $u\alpha\in L_0$ forces $u\in T$.

For any two sites $(u,v),(u',v')$, add their squared separation and the square obtained by reflecting just the second site. The sum is
$$
                2(u^2+v^2)+2((u')^2+(v')^2)-4uu'\in L_0.
$$
Each of the two squared separations is zero, a label in $L_0$, or the **same** exceptional label outside it. One or two occurrences of the latter cannot sum into $L_0$, since the quotient is a rational vector space. This excludes the exceptional label entirely, the required contradiction.

## 2. From the minimum layer to a diagram over sixteen elements

Assume (1). Scale one square to one. As in [2859, §1][2859], use coordinates $(x_j,\sqrt\delta\,y_j)$ with $x_j,y_j,\delta\in F$ and $\delta>0$ by polarization against a horizontal base and the vertical component of another vector. The sites are not collinear. Extend the given embedding to the field of complex coordinates by choosing a square root of $-\delta$, adjoining it to $K$ if necessary, and extend the valuation. This is one embedding of both lists below: the original polynomial $T^2+\delta$ is irreducible over the real field $F$. On passing to a finite extension of the complete field the extended valuation, in integer normalization, restricts to a common positive multiple of the old valuation, and the old residue field injects in the new one (see [Stacks, §15.113][dvr]). The minimum indices and (1) are unchanged. Use the two conjugate complex lists
$$
                           x_j\pm\sqrt{-\delta}\,y_j .
$$
Translate each to put one common site at zero and rescale each separately to be integral with minimum difference valuation zero. Neither resulting list $U,V'$ has repetitions. The product of the two differences at a pair with squared label $\lambda$ is $\Lambda\lambda$ for a common nonzero scalar $\Lambda$.

Let $B$ be the set of occupied cells, the pairs of reductions $(\overline U_j,\overline{V'_j})$. The **color** of a pair in cells $a,b$ is
$$
            Q(a+b),\qquad Q(x,y)=xy ,
$$
since this is the reduction of $\Lambda\lambda$ in characteristic two. Thus each label has a single color. Color zero means deep (same row or same column, possibly same cell); the others are root colors. Some pair differs in both coordinates because the two projections are nonconstant. Thus the root labels are precisely the ones of minimum valuation. Dividing all nonzero colors by any one of them puts them in $\mathbb F_{16}$ by (1): in an algebraic closure the 15th roots of unity are exactly its nonzero elements. We work inside this closure on reductions only; the original valuations, products and geometric multiplicities are unchanged.

**With deep pairs.** Equality-or-deep is nontransitive by absence of a separating partition. Translate an elbow to the origin and rescale the two coordinates by units so that $0,e=(1,0),f=(0,1)\in B$. This normalizes the color of $ef$ to one, so all colors now lie in $\mathbb F_{16}$. In fact
$$
                       B\ \subseteq\ \mathbb F_{16}^2 .                  \tag{3}
$$
Indeed $Q(a+e)+Q(a)$ and $Q(a+f)+Q(a)$ give the coordinates of $a$ in reverse order. This applies also with $\mathbb F_4$ in place of $\mathbb F_{16}$ if the colors are in that subfield. In the latter case we have exactly the split subdiagram excluded by [2859, §§1–6][2859], which requires that the reduced coordinates be in that subfield, **not** that the ambient residue field have size four.

**Without deep pairs.** Every occupied cell is a singleton. Rescale one coordinate by a unit to make all products on $B+B$ belong to $\mathbb F_{16}$. Write $P(a,b)=Q(a+b)+Q(a)+Q(b)$. On $B\times B$ its values belong to $\mathbb F_{16}$ as well. The cells do not lie on a single field line through zero: on one such line $Q$ either vanishes or is injective by squaring, impossible here since $|B|\ge21$ and there are at most eleven values including zero.

Choose $e',f'\in B$ independent over the ambient residue field and put $d=P(e',f')\ne0$. In this basis every cell has both coordinates in $\mathbb F_{16}$ by pairing with $f',e'$ and dividing by $d$. The form $Q/d$ becomes
$$
                        A x^2+xy+B_0 y^2
$$
with $A,B_0\in\mathbb F_{16}$. It cannot have a nontrivial zero over $\mathbb F_{16}$: on the corresponding parallel lines only one cell per line could be used, giving at most sixteen. Thus $A\ne0$. Put $X=Ax$ and multiply the form by $A$. The result is $X^2+Xy+AB_0y^2$, with $AB_0$ outside the additive image of $z^2+z$. This image has size eight by its kernel. Use $\mathbb F_{16}=\mathbb F_2[t]/(t^4+t+1)$; $t^3$ is outside that image as checked by the nontrivial-zero test below. Thus adding a suitable multiple of $y$ to $X$ gives the standard norm form
$$
                              X^2+Xy+t^3 y^2 .
$$
As usual this is the norm in the quadratic extension obtained from $Z^2+Z+t^3$. All changes preserve color equality and nonzero status. This handles the nonsplit metric as well: the two coordinate lists were allowed to live over an extension, and (1) persisted on extending the valuation. We have made no assumption about whether the metric splits before extension.

## 3. Singleton cells

On the 256 vertices of $\mathbb F_{16}^2$ use the split product in (3), or the norm just given. The [singleton checker](single.py) represents field elements by the low-to-high binary coefficients of powers of $t$, and $(x,y)$ by the integer $x+16y$. It checks the nonzero multiplication permutations and that the norm form vanishes only at zero.

Write $k$ for the number of active root colors. In the split test there is a deep pair, so $1\le k\le9$, and in the norm test $1\le k\le10$. For an exact root list $C$ allow the edge $a b$ precisely when $a\ne b$ and $Q(a+b)\in C$, also allowing zero **as a color** in the split case. Here $Q$ denotes the appropriate form. The cells would give a clique of order $n$.

The search extends [2764, §3][2764] by one color in each test and records **every** clique of size at least 21 after the following normalization, not only maximal ones.

* Take lists up to a common nonzero multiplier and Frobenius. A common scaling of both coordinates realizes any multiplier since every scalar is a square. For the norm form Frobenius on its field extension squares the norm; for the split form square both entries. Each orbit has a representative containing one.
* Fix any realized color, translate one endpoint of an edge of that color to zero and move its other endpoint to a fixed representative. This is possible by reciprocal axis rescaling in the split case, and by multiplying by the quotient of same-norm vectors in the norm case. The code uses the representative with smallest common-neighbor pool, trying one per color. This is valid for the original full set, not an arbitrary subset with possibly lost colors.
* On the remaining common neighbors greedily remove independent classes. An ordered prefix ending in class $j$ has clique number at most $j$. In reverse order take or skip each candidate, intersecting the take branch with its remaining neighbors. Stop a branch when the current size plus the prefix bound is less than 21. Each time the size reaches 21 or higher test it and continue extending it.

There are no candidates of size at least 21 in the norm case or for $k\le8$ in the split case. At split $k=9$ one representative list gives candidates:
$$
                         C=\{1,2,3,4,7,10,11,13,15\}.
$$
Now ten labels for ten colors forces one per color. On the entire candidate count all unordered pairs at each color, including deep. A missing color already rejects that candidate as not exact; counting a missing color as small as well is harmless.

| Order | Colors of count at most the order | Cliques after normalization |
|---:|---:|---:|
| 21 | 5 | 6 |
| 21 | 6 | 230 |
| 22 | 6 | 10 |

These are search counts, not isometry classes. There are no others and all contradict the assumed multiplicities. The [complete replay](single.txt) records the palette and node totals.

## 4. A repeated cell

Suppose two sites occupy the same cell. Then (3) applies, with the three elbow cells fixed. For any third site both anchor labels have the same color, exactly as required in §1. Thus (2) holds, and
$$
                                 k\le6 .
$$
Indeed at seven or more roots the ten labels pay for at least eight colors including deep, leaving at most two extra labels; even concentrating both in one color gives sum at most six in (2).

We describe the whole finite test in [repeated.py](repeated.py). It uses the population method of [2851, §7][2851] but **not** the rank-five assumption or its forbidden-core or bipartite-union exclusions.

### Supports

Take every list of $k$ nonzero colors including one, up to Frobenius (the elbow is fixed). Adjoin zero to get $C$. Lists within $\mathbb F_4=\{0,1,6,7\}$ are already excluded by §2. For each remaining list use every cell compatible with the elbow, that is, its three pair products to the elbow belong to $C$. Order cells outside $\mathbb F_4^2$ first, then the others, using increasing integer index within the two groups. Every actual support must use at least one outside cell since all its colors must occur.

Starting with the elbow, take the first additional cell in all possible ways outside the smaller board. Recursively adjoin later cells compatible with all those chosen. Test every support obtained, not just maximal ones, requiring exact realization of $C$. For a root color $c$, its graph $G_c$ on occupied cells joins pairs with product $c$ on their difference. Its directions are the distinct differences on those edges. The program keeps the set of all directions as a bit mask; adjoining a cell inserts its differences with every earlier cell. These are distinct for a fixed new cell. Intersection with a fixed product mask gives the directions of each color.

### Graph and assignment tests

Here is the justification of the remaining tests. In each $G_c$ an edge represents all cross pairs between the two cells.

1. If every nontrivial component of $G_c$ is complete bipartite, the largest label of color $c$ is rare by [2628] on those disjoint lifted components. It must be $D^2$, and $c$ needs at least two labels, since a single one would make the diameter forest a union of stars and isolates. This applies in particular if $c$ has at most two directions: one gives a matching, two give induced subgraphs of disjoint four-cycles. Reject first when two colors have at most two directions each, then when two colors have the complete-component property. The latter is checked by testing each component against the complete product of the two neighbor sets of any edge, requiring these sets disjoint. Denote the set of roots with the property by $\mathcal S$.
2. Mark the cells of degree at least two in $G_c$. A marked cell has at most $t_c^2$ sites by the ordered-radii argument in [2806, §2][2806]: the two distinct neighbors have different entries in both coordinates, since they have the same nonzero product to the marked cell. Normalize one anchor in each of those neighbors to zero and one in both lists. The two coordinates of a site in the marked cell are roots of $X^2-(1+\alpha-\beta)X+\alpha$ for the two ordered squared distances divided by the anchor square. The reductions of $\alpha,\beta$ coincide, so the reduced roots are distinct and the cell specifies the first one.
3. Let $\mathcal R$ consist of roots for which the induced graph on marks has at most as many edges as marks. With just one label this implies rarity. The marks are then singletons; an edge with one unmarked end contributes only the population at that end, and an isolated edge lifts to a star or $K_{2,2}$ by the two-circle bound. These charges do not overlap. Thus the budget requires
$$
                      k+1+|\mathcal R|-\mathbf1_{\mathcal S=\varnothing}
                            \le10.
$$
Indeed at most one member of $\mathcal R$ can lack an extra label, and none can if a color in $\mathcal S$ already holds the diameter and needs an extra label.
4. For each positive composition $(t_c)_{c\in C}$ of ten obeying (2), require $t_c\ge2$ for $c\in\mathcal S$. At most one color can belong to the union of $\mathcal S$ and the sole-label members of $\mathcal R$. This union, if nonempty, forces the diameter color. Also discard a root with at most two labels whose graph off isolates is a **single** complete bipartite component. One label is already excluded, and with two there must be a rich label. Yet if both lifted sides have at least two sites their product is at most twenty by [2748, (1)][2748], and otherwise there are at most $n-1$ cross pairs.

### Populations and exact multiplicities

All remaining assignments have $1\le t_0\le4$, an explicit assertion of the checker. Each cell and any two cells sharing an axis line have total population at most $m=3,5,7,9$, respectively for these four deep counts, by [Erdős–Fishburn][EF]. Let $U_i$ start at $m$ for cell $i$. Decrease it to at most $t_c^2$ for each root graph marking that cell, and to $m-1$ if it has a deep neighbor. In this latter case, if $t_0=1$ decrease to one: two sites in the cell and one in the neighboring cell would be equilateral, but in the varying coordinate their three differences do not all have equal valuation. They must have equal valuation because the ratios are roots of unity under our complex-coordinate embedding. Require $\sum_i U_i\ge21$.

Let $G_0$ be the graph on **distinct** cells of deep color and let $d_*$ be each possible choice of diameter color, including zero unless ruled out. For actual populations $a_i$ and $n=\sum_i a_i$, actual pair multiplicities require
$$
 \sum_{ij\in E(G_c)}a_i a_j+\mathbf1_{c=0}\sum_i\binom{a_i}2
      \ \ge\ t_c(n+1)-(n-3)\mathbf1_{c=d_*}                        \tag{4}
$$
for every $c$. This counts the diameter at least four times and each other label at least $n+1$ times. The right side is nondecreasing in $n$. First test the left at $U_i$ against the right at 21.

Finally enumerate positive $a_i\le U_i$ under the deep two-cell cap, with total at least 21, and check (4) at the actual total. For pruning, skip branches unable to reach 21 even at the remaining caps. For any root, count the population in the union of neighboring cells, counting unassigned cells as one each to give a lower bound $b$. If $b\ge2$, then on one label the present cell has size at most two, or at most one for $b>2$, by two circles. With two labels its population is at most $\max(1,\lfloor20/b\rfloor)$ by [2748, (1)][2748].

| $k$ | Lists | Supports | Exact | Directions | Complete | Budget | Labels | Caps | Multiplicity | Left |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 3 | 6 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 24 | 265 | 181 | 3 | 3 | 3 | 40 | 11 | 6 | 0 |
| 4 | 94 | 3,502 | 1,151 | 2 | 1 | 1 | 1 | 0 | 0 | 0 |
| 5 | 257 | 40,429 | 17,277 | 271 | 40 | 27 | 21 | 0 | 0 | 0 |
| 6 | 508 | 364,258 | 141,864 | 4,518 | 552 | 38 | 0 | 0 | 0 | 0 |

Lists exclude the smaller-board transfer. Supports through Budget count support records with their lists; Labels and Caps include the assignments; Multiplicity also includes the diameter choice. No population survives. This proves Theorem A. $\square$

## 5. Passing to squared rank four

Suppose Theorem B false and put $V=\operatorname{span}_{\mathbb Q}(S-S)$, $v=\dim_{\mathbb Q}V$. We have **exactly** $s=4$ by [2806] and $v\ge6$ by [2806] and [2851] applied at ten labels. We detail the transfer of the quartic alternative from [2764, §2][2764]. That argument needs rank four and $v\ge6$, not nine as the number of labels. In its exceptional signed-products step we keep **all ten** labels distinct.

By polarization $V\cdot V\subset L$. If $v\ge7$, [2496, §2][2496] applies since $v>3s/2$ and gives a real quartic field after scaling $L$. Let $v=6$. Use perpendicular axes along nonzero vectors of $V$: pairing with the first has rank at most four. Let $X,Y$ be the projection spaces on orthonormal axes, and $X_0,Y_0$ the pure axis sections. Each projection has dimension at most four by pairing with its axis vector, and their dimensions sum to at least six. Take the larger projection first and rescale to have $1\in X_0$. Thus $X_0X,Y_0Y\subset L$, denoting pointwise products.

**Projection of dimension four.** Here $X=L$, and $X_0$ has dimension at least two. The stabilizer $J=\{u:uL\subseteq L\}$ in the reals is a field since nonzero multipliers act bijectively. It contains $X_0$ and has degree dividing four. If quartic then $L=J$ since $1\in L$. Otherwise $J$ is quadratic and $L$ has dimension two over $J$. Choose nonzero $b'\in Y_0$ and put $t=(b')^2\in L$.

If $t\in J$, write $L=J+Jz$ and choose $(z,(u+wz)/b')\in V$ using $b'Y\subset L$, with $u,w\in J$. Its squared norm puts $(1+w^2/t)z^2$ in $L$. The coefficient is positive in the given embedding and belongs to $J$, so $z^2\in L$ and $L$ is a field.

Otherwise $L=J+Jt$ and the same calculation with $z=t$ gives $t^2+u^2/t\in L$, hence
$$
                 t^3-a t^2-a' t+u^2=0,\qquad a,a'\in J .
$$
If $u=0$ or $t$ has degree two over $J$, again $L$ is a field. Otherwise the cubic is irreducible over $J$ and has a negative real root since its value at zero is positive. Use the embedding of $J(t)$ fixing $J$ and sending $t$ to that root. After translating a site to zero, all sites are represented over $J(t)$ by $(x,z')=(x,b'y)$ with squared form $x^2+(z')^2/t$. Its image is indefinite. Writing the images with the same letters, every label becomes a product of differences of the two real lists $x\pm z'/\sqrt{-t}$. The ten images remain distinct and nonzero since an embedding is injective. The two lists each have distinct entries since no pair product vanishes. The signed-product lemma [2644, §1][2644] therefore gives two rare labels in the unchanged pair coloring, a contradiction. No positivity or magnitude ordering of conjugate labels is assumed.

**Both projections of dimension three.** Now $V=X\times Y$, so $XX,YY\subset L$. Maximize $\dim B$ over rational spaces $0\ne A\subseteq X,\ B\supseteq X,\ AB\subseteq L$ with $\dim A+\dim B=6$, starting at $X,X$. For nonzero $a\in A,b'\in B$, put $z=b'/a$. Replacing the pair by $A\cap z^{-1}B,\ B+zA$ preserves the dimension sum, and the product remains in $L$ since $z(A\cap z^{-1}B)\subseteq B$. The first new space contains $a$, so maximality forces $zA\subseteq B$. Thus the stabilizer field of $B$ contains $A/a$, and its degree divides $\dim B$ and is at least $\dim A$.

If $\dim B=4$ then $L=aB$ has the same stabilizer. Degree four gives $L$ a field; in degree two choose $z\in X$ outside the stabilizer. Then $1,z$ span $L$ over it and $z^2\in L$, again giving a field. If $\dim B=3$ then $X=B$ is a cubic field. For any two nonzero $y,y'\in Y$ some nonzero $w\in Y$ has $wy,wy'\in X$, two conditions of codimension at most one since $YY\subset L$. Thus $y'/y\in X$; also $y^2\in X$ by using $w/y\in X$. This puts every square in $X$, contradicting $s=4$.

In all remaining cases the scaled $L$ is a real quartic field containing the squared ratios, hence containing $F$. At its primes above two, [the degree formula, Stacks Remark 15.113.6][dvr] gives $\sum e_\mathfrak p f_\mathfrak p=4$ with ramification indices $e_\mathfrak p$ and absolute residue degrees $f_\mathfrak p$. At least one residue degree is $1,2$ or $4$: degree three cannot account for the total alone. The completion there has residue field of size $2,4$ or $16$, and restriction to $F$ supplies the embedding in Theorem A. Every minimum-layer ratio is a unit whose residue satisfies (1), a contradiction. $\square$

## Reproduction

Python 3.10 or later, standard library only, assertions enabled:

    python3 -IB single.py | diff -u single.txt -
    python3 -IB repeated.py | diff -u repeated.txt -

The programs check the finite-field and occupancy claims in §§2–4, not the cited antecedents.

[ep]: https://www.erdosproblems.com/132
[2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[2764]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/exact-nine-rank-four-2764/theorem.md
[2785]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[EF]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[2806]: https://github.com/blakestone-x/math/blob/31387b6fe329c68a216360de3b2adb22952f8961/Erdos-132-convex-lattice/ten-rational-dimension-four-2806/theorem.md
[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2851]: https://github.com/blakestone-x/math/blob/e75f36aac47343e7d26df86effa5300f9fe90ea3/Erdos-132-convex-lattice/ten-rational-dimension-five-2851/theorem.md
[2859]: https://github.com/blakestone-x/math/blob/b06a1ebb2645e42488b25a98acb1ebcadf09dbb9/Erdos-132-convex-lattice/ten-four-element-place-2859/theorem.md
