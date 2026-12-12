# The five-dimensional binary case of Erdős #616

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

**The maximum transversal number is three.** It first occurs in ambient dimension eight. This resolves a restricted case omitted from the scope of [Yi Yu's projective bounds](https://aixiv.online/abs/2612.01467) ([Zenodo record](https://zenodo.org/records/24765926)). The restriction is essential. [Erdős problem #616](https://www.erdosproblems.com/616) allows arbitrary uniform set families.

## Statement

Let $V=\mathbb F_2^n$ and let $\mathcal F$ be a nonempty family of distinct five-dimensional subspaces. An edge is the set of nonzero points of a member. Each edge has $r=31$ points. Say the family is admissible at cutoff $b$ if every nonempty subfamily with union of size at most $b$ has a common nonzero point. Let $\tau$ be the least number of nonzero points meeting every edge. Throughout, dimensions are vector-space dimensions. All union and intersection **sizes** omit zero.

**Theorem.** At $b=3r-3=90$, the sharp values are

| Ambient dimension $n$ | Maximum $\tau$ |
|---:|---:|
| 5 or 6 | 1 |
| 7 | 2 |
| 8 or more | 3 |

In dimension seven, every admissible family with no common point has at most 19 edges. There are exactly two such families of size 19 up to linear equivalence.

**Cutoff refinement.** Allowing arbitrary ambient dimension, the maximum remains three at every integer cutoff from 90 through 109 and drops to one at 110. Dimension nine suffices throughout the first interval. The [dimension-eight refinement](../cutoff/README.md) gives three from 90 through 97 and two from 98 through 109. At cutoff 97 [nine edges are necessary](../cutoff/minimum.md) in every ambient dimension.

## 1. Why three points always suffice

For $n\le6$ the entire ambient space has at most 63 points. Now let $n$ be arbitrary and $b\ge90$. Any two edges intersect since their union has at most 62 points. If three had no common point, their union would have at most $93-3=90$ points by inclusion-exclusion. Thus **every triple meets**. Any pair intersection is a transversal. We are done if one has dimension at most two.

Assume henceforth that all pair intersections have dimension at least three. Suppose four edges $E_1,\ldots,E_4$ have no common point. Define

$$
T_i=\bigcap_{j\ne i}E_j,\qquad t_i=\dim T_i.
$$

The $T_i$ form a direct sum. In a relation $\sum_i v_i=0$ with $v_i\in T_i$, every other term lies in $E_j$, so $v_j\in E_j\cap T_j=\{0\}$. Any three of the $T_i$ lie in the remaining edge. Their dimensions sum to at most five. Since all $t_i\ge1$, there are two cases.

* If all $t_i\le2$, at most two equal two. The total size of the four triple intersections is at most $3+3+1+1=8$. Inclusion-exclusion bounds the union by $124-6\cdot7+8=90$.
* Otherwise the dimensions are $3,1,1,1$ in some order. Say $t_1=3$. Each of the three pairs among $E_2,E_3,E_4$ contains $T_1\oplus T_i$ for the omitted $i\ne1$, so has dimension at least four. The union is at most $124-3\cdot15-3\cdot7+10=68$.

Both cases contradict admissibility. Hence **every four meet**. A triple intersection of dimension at most two is now a transversal of size at most three. If all triple dimensions are at least three, a pair intersection of dimension three lies in every member. Finally, if all pair dimensions are at least four, any two-space in one edge meets every other edge since $2+4>5$. This proves the upper bound. Families of at most three edges already have a common point.

## 2. A sharp example in dimension eight

Write $V=K\oplus W$ with both summands of dimension four. On $W$ take the nondegenerate alternating form

$$
[x,y]=x_1y_2+x_2y_1+x_3y_4+x_4y_3 .
$$

There are 15 totally isotropic two-spaces in $W$. Indeed, through any nonzero $v$ they correspond to the three nonzero points of $v^\perp/\langle v\rangle$. Count incidences using three points per two-space.

Match the 15 hyperplanes $H$ of $K$ bijectively, in any order, with these two-spaces $P_H$. Use the edges $H\oplus P_H$. Three hyperplanes always have a common point. In any four distinct isotropic two-spaces at most four of the six pairs meet in a point. To see this, suppose $P,Q$ meet in $v$. Another isotropic two-space meeting both must contain $v$. Otherwise it contains one vector in $P$ and one in $Q$ giving distinct nonzero classes in the nondegenerate alternating plane $v^\perp/\langle v\rangle$, which pair nontrivially. Five intersecting pairs among four spaces would therefore give four spaces through one point, impossible.

Every pair of edges has intersection size three or seven, the latter precisely for a meeting pair of isotropic spaces. For four edges with no common point inclusion-exclusion gives at least

$$
124-(6\cdot3+4\cdot4)+4=94
$$

points. More generally the normals of the core hyperplanes of any subfamily with no common point span the four-dimensional dual. Select four independent ones. Those four have no common point since no four isotropic spaces share one. This proves admissibility at cutoff 90.

Two points of $K$ miss some hyperplane, by taking a functional equal to one on both points. A point of $K$ belongs to seven edges and a point outside $K$ to at most three. Thus no pair is a transversal. The three nonzero points of any two-space in $K$ suffice. Embedding the example into larger spaces preserves all assertions.

## 3. Classification in dimension seven

Dualize each edge to its annihilator, a two-space in $V^*$. An empty intersection of points corresponds to the dual spaces spanning $V^*$. Suppose this happens and take an inclusion-minimal spanning subfamily $L_1,\ldots,L_k$. Since primal pair intersections have dimension at least three, Section 1 forces $k\ge5$. Minimality gives $k\le6$ since the first two-space contributes two dimensions and every subsequent one contributes at least one.

Consider the addition map $\bigoplus_i L_i\to V^*$. Its kernel has dimension $2k-7$. In coordinate $i$ the kernel projects onto $L_i\cap\sum_{j\ne i}L_j$, which has dimension at most one by minimality. Choose a nonzero $d_i\in L_i$ whose span contains that projection. All relations are already supported on these one-spaces. Hence

$$
D=\langle d_1,\ldots,d_k\rangle,\qquad \dim D=k-(2k-7)=7-k.
$$

The case $k=6$ puts all six primal spaces in the same six-space $D^\perp$, a contradiction. Thus $k=5$. Write $L_i=\langle d_i,y_i\rangle$. The $y_i$ project to a basis of the quotient $Q=V^*/D$ of dimension five.

### The forced multiplicities

Think of a primal vector as a functional on $V^*$. Let $a,b,c$ count occurrences of the three nonzero directions in $D$ among the $d_i$. For a functional zero on $D$, avoiding all five edges requires value one on every $y_i$, giving one possibility. Each nonzero functional on $D$ kills exactly one of the three directions. For a direction occurring $a$ times it forces ones on those $a$ corresponding basis vectors to avoid all edges and leaves the other $5-a$ values free. Thus the union size is

$$
127-\left(1+2^{5-a}+2^{5-b}+2^{5-c}\right).
$$

The only partition of five giving more than 90 points is $(2,2,1)$, giving 94. In particular $(3,1,1)$ gives exactly 90.

Every other dual two-space $L$ meets $D$. Indeed, if its projection had rank two, choose two basis positions on which that projection has rank two. The other three original $L_i$ already span $D$ and their three projected basis directions, since at most two $d_i$ coincide. Adding $L$ would span $V^*$ with four spaces, impossible.

### Which families occur

Apart from $D$ itself, group the dual two-spaces by their intersection point $d$ with $D$. Each projects to a single nonzero vector of $Q$. **Each of the three groups has projected rank at most two.** Any projected basis using at least two groups spans $D$ in the original space, so the preceding union calculation forces multiplicities $(2,2,1)$. A group of rank three or four would extend a basis of its own span to a mixed basis violating this condition. If it had rank five, start with a projected vector from another group and extend using four from the rank-five group, again impossible.

Conversely, suppose every dual two-space meets $D$, each group has projected rank at most two, and all the projections span $Q$. Every spanning subfamily contains a projected basis. Its group sizes must be $(2,2,1)$, so its five corresponding edges have union 94. This proves admissibility and shows that every such nontrivial family has minimum empty-intersection union exactly 94. A nonzero primal vector annihilating $D$ and the first two projected spans exists because their combined dimension in $Q$ is at most four. Another annihilating $D$ and the third span finishes a two-point transversal.

Each group has at most three projected nonzero vectors, with exactly two possible lifts per vector. Indeed the second generator of $L$ is determined up to addition of $d$, leaving $|D/\langle d\rangle|=2$ choices. Including $D$ gives at most $1+3\cdot3\cdot2=19$ edges. Equality is attained by taking all lifts of three two-spaces in $Q$ that together span $Q$.

### Exactly two types at size 19

The center $D$ is intrinsic. Any alternative two-space meeting all five members of the chosen minimal spanning subfamily would give five independent projected directions. Every relation would then project to zero separately in each coordinate. For each $i$, the other four directions in $D$ span $D$, so $d_i$ occurs as coordinate $i$ of a relation. This forces all $d_i$ into the alternative center.

The three projected two-spaces have an addition map from their external direct sum onto $Q$ with one-dimensional kernel. Its unique nonzero relation has either two or three nonzero components. These two types cannot be equivalent, since only the first has an intersecting pair. Within each type a permutation of the three groups and changes of basis within each two-space identify the relations, inducing an isomorphism on the quotients. All permutations of the three directions in $D$ are linear, and all lifts are included, so this gives equivalence in the original space. In a basis $e_1,\ldots,e_5$ of $Q$ the two representatives are

$$
\begin{aligned}
&\langle e_1,e_2\rangle,\quad\langle e_1,e_3\rangle,\quad\langle e_4,e_5\rangle,\\
&\langle e_1,e_2\rangle,\quad\langle e_3,e_4\rangle,\quad\langle e_1+e_3,e_5\rangle .
\end{aligned}
$$

This finishes the theorem.

## 4. A sharp cutoff for common points

For an inclusion-minimal subfamily $E_1,\ldots,E_k$ having no common point, choose nonzero $p_i$ in all edges except $E_i$. These vectors are independent by the same argument as for the $T_i$ above. In their span $U$, each $E_i$ cuts out exactly the coordinate hyperplane omitting $p_i$. Hence $2\le k\le6$, and the union inside $U$ omits just zero and the sum of all $p_i$. Counting the outside parts separately gives

$$
\left|\bigcup_i E_i\right|\le 2^k-2+k(32-2^{k-1}).
$$

For $k=2,3,4,5,6$ the bounds are $62,90,110,110,62$. Thus cutoff 110 forces a common point. Moreover if the union is greater than 106, every pair has intersection dimension exactly $k-2$. Indeed a larger pair intersection would contribute at least $2^{k-2}\ge4$ repeated points outside $U$.

### Nine-edge witnesses

Use the same four-dimensional core $K$ as in Section 2. Take nine hyperplanes with the following normals in binary integer notation, using the usual dot product over $\mathbb F_2$.

$$
4,\ 5,\ 6,\ 8,\ 9,\ 10,\ 13,\ 14,\ 15.
$$

The omitted normals are $1,2,3,7,11,12$. Their 15 unordered pair sums are all distinct. For any two different nonzero core points the functionals taking value one on both form an affine plane of four points. Its four elements sum to zero, so they cannot all be omitted. Consequently no pair of core points meets all nine hyperplanes.

For $n=9$ write $W=\langle 1,X\rangle_{\mathbb F_2}\oplus\mathbb F_8$, with $X$ a root of $X^3+X+1$. Use as the nine two-spaces in $W$ the graphs of multiplication by $a$ on the first summand for $a\in\mathbb F_8$, and the vertical two-space $\{0\}\oplus\langle1,X\rangle$. They are pairwise disjoint off zero. Match these spaces to the hyperplanes as above. A point outside $K$ belongs to at most one edge, and each core point belongs to at most seven, so $\tau=3$. An empty-intersection subfamily contains four edges with independent normals. Their pair intersections have size three and triple intersections size one. Their union has size $124-18+4=110$. This proves sharpness through cutoff 109.

For $n=8$ use instead the following ordered list of bases for two-spaces in $W=\mathbb F_2^4$, paired in order with the nine normals.

$$
(3,5),\ (3,4),\ (7,11),\ (1,14),\ (2,9),\ (4,9),\ (2,8),\ (6,8),\ (1,12).
$$

Every outside point belongs to at most two edges. Every core point belongs to at most six, since at least one of the omitted normals $1,2,3$ vanishes on it by $1\oplus2=3$ in binary notation. Thus $\tau=3$. For a four-set of independent normals, at most three of the corresponding pairs of two-spaces meet in a point. This last small count can be checked directly. The intersection graph on the nine normals has no triangle, and its only four-cycles consist of $6,10$ and any two of $5,9,15$. Each such quartet is dependent. Hence the minimum empty-intersection union is at least $110-3\cdot4=98$.

## 5. Why dimension eight loses sharpness above cutoff 105

Suppose $n=8$, $106\le b\le109$ and $\tau=3$. By Section 4 any minimal empty-intersection family has four or five members. We treat the two possibilities.

**A pair with two-dimensional intersection.** Write $L=A\cap B$ for such a pair. Every edge meets $L$. For each nonzero $p\in L$ there must be an edge $X$ meeting $L$ in exactly $\langle p\rangle$, since otherwise the other two points would hit all edges. Group these edges $X$ by $p$.

For $X,Y$ from different groups, $A,B,X,Y$ have empty intersection. All pairs among the four have intersection dimension two by Section 4. In $A/L$ the lines $((A\cap X)+L)/L$ and $((A\cap Y)+L)/L$ are equal because $A\cap X\cap Y$ contains a point outside $L$. Comparing across groups therefore puts all the $A\cap X$ in one three-space $H_A$ containing $L$. The analogous $H_B$ gives a four-space $K=H_A+H_B$. Each $X$ meets $K$ in a hyperplane, since it contains $(A\cap X)+(B\cap X)$ of dimension three and misses part of $L$.

Choose one representative for each distinct core hyperplane, including $A,B$. For any two groups, their core normals together span the four-dimensional dual of $K$. Otherwise a common point of their core hyperplanes, together with the point of $L$ labeling the remaining group, would hit every edge. Summing the three lower bounds of four gives at least six distinct group hyperplanes, and $A,B$ contribute two more.

Any pair of representatives has intersection of dimension two inside $K$, with no additional points. This is already known except for two from the same group. For such $X,Y$, the distinct normals agree on $L$ and restrict there to a nonzero functional. The span of the two normals contains only one nonzero functional vanishing on $L$. Thus one of the normals of $A,B$ extends them to an independent triple. A normal from a different group completes a basis since its restriction to $L$ is independent of theirs. These four edges have no common point, as the chosen $A$ or $B$ intersects $X$ entirely inside $K$. Section 4 gives the required pair dimension.

Two distinct core hyperplanes span $K$, so the images of the two edges in $V/K$ are disjoint off zero by the dimension formula. We have at least eight disjoint two-spaces in a four-space, impossible since at most $15/3=5$ fit.

**All pair dimensions at least three.** By Section 1 every four edges meet. A minimal empty-intersection witness consists of five edges with the five-dimensional core $U$ from Section 4. Each edge projects to a nonzero point in $V/U$, and those points are all distinct since the pair intersections have dimension three.

For any further edge $E$, its intersection with $U$ meets every coordinate two-space in $U$, since those are triple intersections of the original five edges. In $U/J$, where $J=E\cap U$, the images of any two coordinate basis vectors are dependent since their two-space meets $J$ nontrivially. These images span $U/J$, so $\dim(U/J)\le1$.

Thus the edges other than $U$ meet $U$ in hyperplanes. Any two distinct such hyperplanes have independent normals, which can be extended to a basis using at least three of the five original normals. The corresponding five edges have no common point, since two original edges already meet entirely inside $U$. Section 4 forces pair intersections of dimension three. So distinct core hyperplanes require distinct projected points. There are at most seven. Split them into two groups of at most four, each with a common nonzero core point. These two points also meet $U$ itself if present. This again contradicts $\tau=3$.

For equality at two take four independent core normals in a four-space and four pairwise disjoint two-spaces in a complementary four-space, for instance four one-dimensional $\mathbb F_4$-subspaces of $\mathbb F_4^2$. Every triple meets, the fourfold intersection is empty and the union has size 110. This proves the last cutoff assertion.

## Verification and scope

Run `python3 -B verify.py` in this directory with Python 3.10 or later. The [standalone check](verify.py) reconstructs both maximal dimension-seven types and the three larger examples. It tests every nonempty subfamily, checks binary linear closure of each edge after adjoining zero, excludes smaller transversals and supplies a transversal of the stated size. The [recorded output](verification.txt) lists all five minima.

The counting proof explains why a search for a seven-point transversal example in dimension seven cannot succeed. The balanced five-edge witnesses force a common dual two-space meeting every dual member. The [subsequent cutoff proof](../cutoff/README.md) settles the question for ambient dimension eight at cutoffs 98 through 105. The maximum is two throughout. The unrestricted set problem at rank 31 remains separate. No priority or formal-verification claim is made.

