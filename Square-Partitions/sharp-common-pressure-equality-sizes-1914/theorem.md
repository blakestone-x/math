# Which connected equilibria attain the sharp common-pressure spread?

Take the [finite, free, unit-tension planar equilibria of 1904](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md). Here the network is connected: compact, nonempty, made of positive-length straight or circular films with only trivalent $120^\circ$ junctions and no other contacts, or an isolated circle. The two sides of each film are distinct complementary faces. Signed curvature is left pressure minus right pressure. The unbounded face has pressure zero; **all** bounded faces have one common pressure $p$. Write $n$ for their number and $A_i$ for their individual areas. We allow a face to touch the exterior more than once.

Call a disk, symmetric double, symmetric triple or regular six-petal flower (any positive central size allowed by the construction) a **standard model**. Put
$$
 W=p^2(\max A_i-\min A_i),\qquad
 W_*=\pi/6-1/(4\sqrt3).
$$
By 1904, every nonstandard equilibrium has $W\ge W_*$. We determine the equality sizes exactly.

**Theorem.** The possible values of $n$ for a connected nonstandard equilibrium with $W=W_*$ are
$$
 \boxed{\quad\{4\}\ \cup\
       \{16+9a+11b+14c:\ a,b,c\ \text{nonnegative integers}\}.\quad}
$$
In particular every $n\ge52$ occurs and $51$ does not. If the exclusion of standard models is dropped, add precisely $7$.

More precisely, besides the four-face rhombus of sites, every nonstandard example at equality splits along the bridges of the **bounded** face adjacency graph into a tree of the following pieces. The listed degree is in the tree, and the polygons are polygons of sites, not physical walls.

| Tree degree | Piece | Number of bounded faces |
|:--:|:--|:--:|
| 1 | central hexagon and its six neighbors, with one added tip | 8 |
| 2 | the same, with two tips on disjoint neighbor pairs | 9 |
| 3 | a filled equilateral triangular lattice patch of side 1, 2 or 3 | 3, 6 or 10 |

The parameter restrictions are given below. **Every choice of nonnegative counts of the degree-two pieces and of each of the three kinds of degree-three pieces is attained**, with the forced number of leaves. We construct a suitable tree for each choice; we do not assert that every abstract tree admits a nonintersecting placement. No minimization, stability or uniqueness of the gluing angles is claimed.

## 1. Notation and preliminary facts

Use the [local geometry and area identities of 1888](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/local.md). In particular $p>0$. Scale lengths by $p$ and set
$$
 b_i=\sqrt3\,p^2 A_i,\quad z=\sqrt3\pi/6,\quad
 \omega=\sqrt3 W_*=z-1/4,\qquad 9/10<z<1.
$$
The hypothesis is that the range of the $b_i$ is at most $\omega$. Each bounded face has a site $O_i$ and offset $D_i$, with $s_i=(D_i-1)/2$. An exposed face meets the exterior along at least one arc, has $s_i=0$, and all its exterior arcs are on its unit circle. A hidden face is an equiangular convex hexagon. The contact of $i$ with bounded neighbor $j$ has outward normal $O_j-O_i$, a unit vector, and signed support distance $1/2+s_i-s_j$. If any hidden offset is at most one, a hidden face with the minimum offset fits in the regular hexagon of inradius $1/2$, giving some $b_i\le3/2$.

Write $dt$ for an exposed face of bounded degree $d$ with $t$ exterior arcs, so e.g. $31$ means $(3,1)$. A run on a face means consecutive straight sides between exterior arcs. The cyclic outer word records one letter per arc. Consecutive letters have a common seam with one or two exterior endpoints. Two exterior endpoints mean a singleton run on both faces. The turn identity, **counting each exposed face once**, is $\sum (6-d-2t)=6$ for a component with junctions. The area rows in our units are
$$
 \begin{array}{c|c@{\qquad}c|c}
 11&4z+3/4&21&3z+1\\
 22&2z+3/2&32&z+7/4\\
 31&B_3(x)=2z+5/4-x-x^2&41&B_4(x,y)=z+3/2-x-y-(x-y)^2.
 \end{array}                                                       \tag{1}
$$
The central neighbor of the run on a $31$ has parameter $x=s_j$ with $-1/2<x<1$; the two middle neighbors of the run on a $41$ have parameters $x,y$. At a $31$–$41$ transition of the word, one of the middle neighbors of the $41$ is the central neighbor of the $31$, by the common inner junction.

**The bounded dual.** Delete the exterior vertex from the spherical face dual. The remaining plane graph is simple (distinct straight contacts at a face have distinct normals), connected and triangulated away from its outer face. Edges with both ends exterior in the physical network correspond exactly to bridges of this graph: they have the outer face on both sides, whereas each other edge is in a bounded triangle. In particular a $22$ is a cut vertex, with both incident edges bridges.

If all bounded faces are exposed, this graph is outerplane. Provided it has at least two vertices, it has a **non-cut** vertex of degree at most two. Indeed take an end block or the whole graph if it is a single block. For a single edge take a free endpoint. Otherwise triangulate the simple outer polygon of the block; at least two ears are available, so one is not a cut vertex of the full graph. This includes the triangle case.

## 2. Two low degrees and the rhombus

The singleton seam of an $11$ requires another $11$, since $22$ and $32$ are too small in (1). This forces the double.

Suppose a $21$ occurs. Then every area is at least $3z+1-\omega=B_3(0)>3/2$, so all hidden parameters are strictly positive. The $32$ is too small, and a $22$ could now meet only another $22$ across either seam, impossible by connectivity. No $41$ is large enough, and every $31$ has $x=0$. All bounded neighbors of every remaining exposed face are therefore exposed; connectivity leaves no hidden faces. The bounded dual has a simple outer cycle (each label occurs once), so is a triangulated polygon. There are at least two degree-two ears and
$$
                      2\,\#\{21\}+\#\{31\}=6 .
$$
This gives only the triple or a quadrilateral with a diagonal. In the latter case all offsets are one; the two equilateral site triangles lie on opposite sides of the diagonal by the orientation of their junctions. This is exactly the rhombus of [1904 §4](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md), which attains equality.

## 3. A common corner parameter

Without $11,21$ the turn sum requires a $31$. If the outer word consists entirely of that type it forces the regular flower by [1888, flower reconstruction](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md). Otherwise study every maximal stretch of $31$ letters. They have one common middle neighbor throughout the stretch. At either end the next letter cannot be $22$. A $32$ there uses its run of two, so the common middle neighbor is itself exposed and $x=0$. At a transition to $41$, (1) gives
$$
 B_3(x)-B_4(x,y)=\omega+y(y+1-2x),\qquad y(y+1-2x)\le0.              \tag{2}
$$

In fact $x\le1/2$. Here is the endpoint check extending the trapezoid proof in 1904 §2. If $x>1/2$ then $0\le y\le2x-1$ and the common middle neighbor $a$ is hidden. On the other side of this same $31$ face the neighbor is either another $31$, with its next exposed neighbor giving $y'=0$, or a $41$ with $0\le y'\le2x-1$ by (2). A $32$ would force $x=0$. Choose the $41$ side with larger other parameter, retaining a $41$ in case of a tie. Thus $0\le y'\le y\le2x-1$. In the coordinates of that proof, with $t=x+1/2$, the six supports of $a$ read
$$
 -X\le t,\quad -X\pm\sqrt3 Y\le 2t,\quad
 X+\sqrt3 Y\le2(t-y),\quad X-\sqrt3 Y\le 2(t-y'),\quad X\le h .
$$
The side on $X+\sqrt3 Y=2(t-y)$ has positive length $2(h+y)/\sqrt3$, so $h>-y$. As $y<t$, the trapezoid $-t\le X\le-y$, $\sqrt3|Y|\le2t+X$ still fits even at equality in (2). Consequently
$$
 b_a-B_4(x,y)\ge (3t-y)(t-y)-B_4(x,y)
 =9/4-z+(2x-2y+3)(2x-y-1)>\omega .
$$
This is impossible.

It follows that some $B_3(x)\ge2z+1/2$ occurs, whence every $b_i\ge z+3/4>3/2$. Every hidden parameter is positive; in particular a zero parameter now means an exposed face. At each $31$–$41$ transition (2) therefore gives $y=0$.

If any stretch has $x=0$, all $b_i\ge z+3/2$. A $41$ must then have both middle parameters zero. No stretch can have $x>0$ because at either end it would require a $41$ with a positive parameter. Hence every bounded neighbor of every exposed face is exposed, so all faces are exposed. The non-cut vertex of degree at most two in §1 is impossible: the only degree-two option is the cut vertex $22$.

Thus **every** stretch has $0<x\le1/2$ and ends against $41$ at both ends. The transition realizes the full range $\omega$, and all stretches have the same $x$ by strict decrease of $B_3$. Write
$$
 X=x(1+x),\quad b_-=z+3/2-X,\quad b_+=2z+5/4-X .                       \tag{3}
$$
These are the actual minimum and maximum. In particular $22$ is too large. The remaining exposed types are $31,41,32$.

## 4. Cutting the bridges

A $32$ has one singleton seam (a bridge in the bounded dual) and one run of two. Delete every bridge. Each resulting connected piece is a triangulated disk: all remaining edges lie in triangles, and its outer walk has no repeated vertex. Indeed $31$ and $41$ already had a single outer sector. At a $32$, deleting the singleton between the two outer sectors merges them, leaving the two neighbors of the other run and their triangle. Thus each piece has simple boundary with degrees $2,3,4$ (respectively $32,31,41$ before cutting), and interior degrees six. Contracting the pieces gives a tree. In particular each degree-two boundary vertex of a piece supplies exactly one edge of that tree.

The sites develop each disk injectively as a convex polygon filled by unit lattice triangles, by the argument of [1880 §1](https://github.com/blakestone-x/math/blob/5228bb7d51de93776dd5f34b57b7db081e036f60/Square-Partitions/equal-pressure-lattice-global-inverse-1880/lattice.md). To specify why this applies without any physical repair of the cut, the site triangles have unit sides and the same orientation by the junction normals. At interior vertices six triangles fill a turn, at the boundary the turns are $(4-d')\pi/3$ for degree $d'$ after cutting, and Euler's formula makes their sum $2\pi$. They are nonnegative and below $\pi$; this gives a simple convex polygon as in that argument. Positive winding then fills the polygon exactly once. Every triangle is elementary. This reasoning concerns the abstract disk with its given sites; no enlargement of the original physical faces is assumed.

**Pieces containing a degree-three boundary vertex.** Begin at a $31$. Its middle neighbor $a$ is hidden with parameter $x$. It has six neighbors on a regular unit hexagon. We claim that all six are exposed, consisting of unpaired $31$ vertices and paired $41$ vertices. Each pair supports one additional acute tip of type $32$.

To see the propagation, walk around $a$. At a $31$ the next neighbor of $a$ is exposed. At any exposed $41$ incident to $a$, the latter must be a middle contact. The other middle parameter $y$ is zero, since $B_4(x,y)\ge b_-=B_4(x,0)$, $y\ge0$ and $x\le1/2$. Suppose the contacts of the $41$ in order are $i,a,b,k$, with the walk arriving from the end neighbor $i$. The exposed $b$ is next around $a$. It has four consecutive neighbors $k,j,a,d$ where $j$ denotes the original $41$ and $d$ is the neighbor following $b$ around $a$. Indeed the three incident triangles $kbj,jba,bad$ are forced, and their neighbors are distinct: with $a=(0,0)$, $j=(1,0)$, the sites $b,k,d$ are $(1/2,\sqrt3/2),(3/2,\sqrt3/2),(-1/2,\sqrt3/2)$ up to reflection. Thus $b$ is a $41$ ending with $d$, which is exposed. At $k$ the contacts to $j,b$ form a run of exactly two, since each has an exterior endpoint, so $k$ is a $32$. This advances by a pair and returns to an end-neighbor arrival at $d$.

This accounts for the full ring; the tips on its distinct selected edges are distinct (their sites are the sums of the corresponding unit radial vectors relative to $a$). There are no other neighbors left in the piece. The selected edges are disjoint and at least one $31$ remains, so at most two tips occur. Zero tips would be the standard flower. Thus the piece has one or two tips and 8 or 9 vertices. The center is a regular hexagon with $b_a=3/2+6X$, so (3) requires
$$
                         z/7\le X\le(2z-1/4)/7 .                      \tag{4}
$$

**Pieces without a degree-three boundary vertex.** Their corners all have angle $\pi/3$, hence there are precisely three, forming an equilateral triangle of side $r$ in lattice units. Its $n_r=(r+1)(r+2)/2$ sites include $3r$ boundary sites, with three $32$ tips. The sum of the $b_i$ **after the tips have been joined to other pieces** is
$$
                     T_r=\tfrac32 n_r+\tfrac34+3rz.                  \tag{5}
$$
Indeed in the unjoined disk the sum is $3(n_r-1)/2+(6+3r)z$ by 1888, local formula (6). For this use, reconstruction of the disk alone is legitimate: every surviving contact keeps its original endpoints (the removed bridge has exterior endpoints incident to no other straight contact), hence its positive length by the support formulas. On each tip replace the two exterior arcs and the bridge by its prescribed outward unit semicircle, or simply use [1880 §2](https://github.com/blakestone-x/math/blob/5228bb7d51de93776dd5f34b57b7db081e036f60/Square-Partitions/equal-pressure-lattice-global-inverse-1880/lattice.md) on these positive lengths. The change from $21$ to $32$ in the joined disk subtracts $2z-3/4$ at each tip, giving (5).

There is a $31$ somewhere, so (4) applies. Each nontip has $b_i\ge b_-\ge z+3/2-(2z-1/4)/7=:b_0$. For $r=4$ the excess of this required total over (5) is
$$
             (n_r-3)b_0+3(z+7/4)-T_r=3(1-z)/7>0 .
$$
Its increment from $r$ to $r+1$ is $(r+2)(b_0-3/2)-3z>0$ for $r\ge4$. Therefore $r=1,2,3$ only.

For $r=3$ there is one hidden site, with parameter $y>0$. Its six neighbors are $41$ vertices with other middle parameter zero, and it has three alternating tips. Thus with $Y=y(1+y)$ we require $(z-X)/6\le Y\le X$: the center must be at least $b_-$ and the ring at least $b_-$. These inequalities also give the upper comparisons by (4). For $r=1,2$ all offsets are one. The values $z+7/4$ and $z+3/2$ for tips and any $41$ vertices in those cases lie inside (3) by (4).

## 5. Counting and attainment

If there are $a$ vertices of degree two in the tree and $b,c,e$ vertices of degree three of the three respective kinds, there are $2+b+c+e$ leaves. Hence
$$
 n=8(2+b+c+e)+9a+3b+6c+10e
   =16+9a+11b+14c+18e.                                               \tag{6}
$$
The $18$ is redundant as a size generator. The [placement and nonintersection proof](construction.md) realizes every tuple, completing the nonstandard classification of sizes. The least elements of the semigroup in residues $0,\ldots,8$ modulo 9 are
$$
                         0,\ 28,\ 11,\ 39,\ 22,\ 14,\ 33,\ 25,\ 44.
$$
For example one need only check $11b+14c\le44$ for these minima: each residue is represented in that range, and a minimal representative uses no 9. Thus the largest missing size above 4 is $16+44-9=51$.

Among standard models only the flower can have positive spread; by its [area formula](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md) the value $W_*$ is obtained, for instance, by taking $D^2=D_*^2+12W_* /(7\sqrt3)$, strictly between 0 and 9. This adds the size seven only.

The result is about the first spread threshold for **common bounded pressure**, not about arbitrary pressures. For prior context see [Eppstein on unrestricted soap-bubble graphs](https://arxiv.org/abs/1207.3761), [Vaughn on equal pressure](https://arxiv.org/abs/math/9808051), [Fortes et al. on flowers and chains](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf), and the [comparison for 1888](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/sources.md). Searches on 2026-12-13 included equal-pressure cluster area spread, finite equilibria and graph types. In particular the bridges here occur **after deleting the exterior dual vertex**, not in the physical film graph. No historical priority or external validation is claimed.
