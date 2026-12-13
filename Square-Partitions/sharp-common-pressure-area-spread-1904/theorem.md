# The sharp area-spread threshold for stationary equal-pressure planar clusters

**Theorem.** In a finite free planar equilibrium of unit-tension films, suppose all bounded faces have common pressure $p$ and the exterior has pressure zero. Write $A_i$ for the individual bounded-face areas. The sharp threshold is
$$
 \boxed{W_*=\frac\pi6-\frac1{4\sqrt3}=0.37926\ldots .}
$$
Precisely, if
$$
                W=p^2\big(\max_i A_i-\min_i A_i\big)<W_*,
$$
all connected components have one and the same type: disk, symmetric double, symmetric triple, or a regular six-petal flower. In a flower the central parameter may vary by component, subject to
$$
 |D^2-D_*^2|\le\frac{12W}{7\sqrt3},\qquad
 D_*^2=\frac{2(3\sqrt3+2\pi)}{7\sqrt3}.
$$
Already with four bounded faces there is a connected counterexample at equality. There are also connected equality examples with $16+9k$ bounded faces for every integer $k\ge0$. Thus this is the exact infimum of $W$ over all connected equilibria outside the four types, and also the asymptotic lower limit as the number of faces tends to infinity over such equilibria.

The network is nonempty, compact and finite, with positive-length straight or circular edges meeting in threes at $120^\circ$, no other contacts or intersections, and isolated circles allowed. Each face is a connected component of the complement, the sides of every edge are different faces, and signed curvature equals left pressure minus right pressure. The theorem allows repeated exterior contacts and requires neither stability nor minimization. In particular the examples with many faces need not be strictly stable. We do not classify all equality cases here.

## 1. Boundary data and the low degrees

We use [1888, local identities](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/local.md) and its [geometric reconstructions](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md), not the weaker cutoff in its spread result. In particular there is no nesting, $p>0$, and scaling lengths by $p$ gives unit pressure and areas $B_i=p^2A_i$. Throughout the proof use
$$
                    b_i=\sqrt3 B_i,\qquad z=\frac{\sqrt3\pi}6,
                 \qquad \omega=\sqrt3 W_*=z-\tfrac14.
$$
For elementary comparisons $9/10<z<1$ suffices.

Work first in one connected component with junctions. It has a cyclic outer word, one exposed label per exterior arc. Classify an exposed face by $(d,t)$ with $d$ bounded neighbors, all distinct, and $t$ exterior arcs; a run means a maximal string of consecutive straight sides on this face. The word counts the label $t$ times, but
$$
                     \sum_{\rm exposed}(6-d-2t)=6                    \tag{1}
$$
counts it once. Consecutive letters share a straight seam with at least one exterior endpoint. Its other endpoint is exterior exactly when this seam is a run of length one on **each** incident face.

Every face has a site $O_i$ and offset $D_i$, with $D_i=1$ on exposed faces. Put $s_i=(D_i-1)/2$. The support on $i$ toward its bounded neighbor $j$, with unit normal $O_j-O_i$, has signed distance $1/2+s_i-s_j$ from $O_i$. An interior face is an equiangular convex hexagon. If any interior $D_i\le1$, the smallest such offset gives a face with $b_i\le3/2$ by containment in the regular hexagon of inradius $1/2$. We use no assumption that sites lie inside their faces.

The six rows from 1888 are
$$
 \begin{array}{c|c}
 (d,t)& b_i\\\hline
 (1,1)&4z+3/4\\
 (2,1)&3z+1\\
 (2,2)&2z+3/2\\
 (3,2)&z+7/4\\
 (3,1)&b_3(x)=2z+5/4-x-x^2\\
 (4,1)&b_4(x,y)=z+3/2-x-y-(x-y)^2 .
 \end{array}                                                        \tag{2}
$$
Here $x$ or $x,y$ are the $s$-parameters of the middle neighbor or neighbors in a run of three or four. The end neighbors are exposed. For a run of three, positivity of the three contacts gives $-1/2<x<1$.

Assume the range of the $b_i$ is **strictly less** than $\omega$.

* The neighbor of a $(1,1)$ face must use a singleton run at that seam. Except for another $(1,1)$ the possibilities are $(2,2),(3,2)$, both too small by (2). Thus a $(1,1)$ forces the double.
* Next, a $(2,1)$ has only seams with one exterior endpoint, excluding a neighboring $(2,2)$. The third face at the inner end is its other exposed neighbor. Thus a neighboring $(3,1)$ has $x=0$, and a neighboring $(4,1)$ has one parameter zero. Their areas are at most $b_3(0)$ and $z+7/4$ respectively, using $-y-y^2\le1/4$. The remaining alternative to another $(2,1)$ is $(3,2)$, also $z+7/4$. All are too small since $3z+1-b_3(0)=\omega$. Propagation round the word and (1) now force the triple, with no further face because all bounded neighbors there are exposed.
* A $(2,2)$ cannot coexist with a $(3,2)$ since their difference is exactly $\omega$. Without the preceding types a $(2,2)$ would therefore force an entire word of $(2,2)$ by its singleton runs, contrary to (1).

Only $(3,1),(4,1),(3,2)$ remain, and (1) requires at least one $(3,1)$.

## 2. A hidden trapezoid at a change of degree

Suppose a $(3,1)$ face $i$ and a $(4,1)$ face $j$ are consecutive. At the inner end of their seam the third label $a$ supplies the common middle parameter $x=s_a$. Let $y$ be the other middle parameter at $j$. Subtraction gives
$$
               b_3(x)-b_4(x,y)=\omega+y(y+1-2x).                     \tag{3}
$$
Thus $y(y+1-2x)<0$. If $x\le1/2$, this requires $y<0$, so some face has $b\le3/2$. But on $-1/2<x\le1/2$,
$$
                    b_3(x)\ge2z+1/2>3/2+\omega .
$$
We conclude
$$
                  \tfrac12<x<1,\qquad 0<y<2x-1.                     \tag{4}
$$
In particular $a$ is interior.

Let $l$ be the other end neighbor at $i$. It cannot be $(3,2)$: its contact with $i$ would belong to its run of two, whose other neighbor $a$ would be exposed. If $l$ is $(3,1)$, its middle label is likewise $a$, and its remaining end neighbor is exposed; set $y'=0$. If $l$ is $(4,1)$ set $y'$ equal to its remaining middle parameter; (3) gives the same bound as for $y$. Reflect and exchange $l,j$ if necessary so
$$
                       0\le y'\le y<2x-1 .
$$
In particular the side realizing $y>0$ is indeed on a $(4,1)$ face.

The **six supports of $a$** now control the area, even if its site is outside its cell. Take $O_a$ as origin and the normal toward $i$ to be $(-1,0)$. Put $t=x+1/2$. The three consecutive supports toward $l,i,j$ have distance $t$ (their sites are exposed). On either side the next support is toward the next bounded label in the run at $l$ or $j$, because the three faces there meet at a common junction. Thus the supporting inequalities of $a$ are, with choice of vertical reflection,
$$
 -X\le t,\qquad -X\pm\sqrt3 Y\le2t,\qquad
 X+\sqrt3 Y\le2(t-y),\quad X-\sqrt3 Y\le2(t-y'),\qquad X\le h
$$
for an unknown opposite support $h$. On the side $X+\sqrt3 Y=2(t-y)$ the adjacent lines $-X+\sqrt3 Y=2t$ and $X=h$ give endpoint abscissas $-y,h$. The first and last supports force $h>-y$ by positive side length (equivalently the signed length there is $2(h+y)/\sqrt3$).

Since $y<2x-1<t$, all six half-planes contain the trapezoid
$$
              -t\le X\le-y,\qquad \sqrt3 |Y|\le2t+X .
$$
Indeed $X\le-y\le-y'$ gives precisely the two needed sloping comparisons on the right. Integrating its height yields
$$
 \begin{aligned}
 b_a&\ge(3t-y)(t-y),\\
 b_a-b_4(x,y)&\ge \tfrac94-z+(2x-2y+3)(2x-y-1)
                     \ \ge\ \tfrac94-z>\omega .                      \tag{5}
 \end{aligned}
$$
The product is nonnegative by (4) and $x<1$. This contradiction excludes every $(3,1)$–$(4,1)$ transition. It is the extra cell in (5), rather than just the two exposed cells, that gives the sharper cutoff.

## 3. The remaining outer word

If all letters are $(3,1)$, (1) gives six, and their common middle neighbor propagates around the cycle by the inner ends of the seams. This yields exactly the regular flower as in 1888. Otherwise some $(3,1)$ lies next to a $(3,2)$, and every maximal run of $(3,1)$ letters in the word ends next to that type. Here a run in the word means consecutive letters, not consecutive edges of one face.

At such a transition the $(3,2)$ contact belongs to the run of two, because the seam has only one exterior endpoint. Thus the middle neighbor of the $(3,1)$ is exposed, and this propagates throughout its run in the word by sharing that same neighbor at the next seam. In particular $b_3(0)$ occurs; all areas in $b$-units exceed $b_3(0)-\omega=z+3/2$. By the minimum comparison every interior $D_i>1$. All middle parameters are therefore nonnegative, so every $(4,1)$ would have $b_4(x,y)\le z+3/2$, impossible.

Every bounded neighbor of the remaining $(3,1)$ and $(3,2)$ faces is exposed. By connectivity there are no other faces. The bounded-face adjacency graph would be simple, outerplanar and all vertices of degree three. To recall the contradiction, its plane drawing after deleting the exterior dual vertex has every exposed vertex on the outer walk. A connected simple outerplane graph has a vertex of degree at most two: take an end block if there is a cut vertex. A single-edge end block has a degree-one endpoint. A 2-connected block has a simple outer polygonal cycle with all vertices on it. Complete its noncrossing diagonals to a triangulation (equivalently place its vertices in order on a circle); this has at least two ears by the tree of triangles, or three choices for a triangle. At least one ear is not an attachment to other blocks, and has degree two already in the block. This argument also applies to the whole graph if it is 2-connected.

The four resulting component means in $b$-units are $6z,4z+3/4,3z+1,(9+12z)/7$, whether or not a flower has equal areas. Consecutive differences are at least $\omega$, so distinct types cannot coexist. In each flower the central area is $\sqrt3 D^2/2$, and the six petal areas are equal, so its spread is $(7\sqrt3/12)|D^2-D_*^2|$. This proves the stated bound.

## 4. Sharpness at four faces and on arbitrarily long chains

**Four faces.** Use the four exposed sites
$$
            (0,0),\quad(1,0),\quad (1/2,\pm\sqrt3/2).
$$
The two inner junctions are $(1/2,\pm\sqrt3/6)$. Join them, and join each to the two outer junctions $(-1/2,\pm\sqrt3/2)$ and $(3/2,\pm\sqrt3/2)$ at the corresponding sign. Complete by the two outward unit semicircles above and below and the two outward $120^\circ$ unit arcs on the left and right, centered at the indicated sites. The slopes and radii give $120^\circ$ at every junction; the upper and lower arcs stay above and below the indicated junction levels, while the side arcs stay between those levels and outside the vertical junction lines. There are two $(2,1)$ and two $(3,1)$ faces, all offsets one. Thus the range in $b$-units is $3z+1-b_3(0)=\omega$.

**Chains.** Begin with a regular flower from [1888 §3](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md) of central $D=4/3$, so $x=1/6$. Rotate it so a petal seam points to the right. The two petal sites there are $(\sqrt3/2,\pm1/2)$. The horizontal seam runs from $(D/\sqrt3,0)$ to $(\sqrt3,0)$. Make a **tip** by shortening it to $(2/\sqrt3,0)$ and joining that point to $(\sqrt3,\pm1)$ by straight segments. These latter points are on the old petal arcs. Keep each such arc beyond its new endpoint, removing the part toward the old common endpoint. Join the new endpoints by the outward right unit semicircle centered at $(\sqrt3,0)$.

This is an embedded equilibrium: the two new segments run inside their respective convex petals except at the ends, the retained arcs lie to the left of $X=\sqrt3$, and the added semicircle lies to the right. The shortened seam is positive since $D<2$. The new straight directions at its end are $\pm\pi/3$ from the positive axis; the other junctions have the unit radii prescribed by their incident sites, at the required angles. The modification does not affect the central cell. It can also be made on the opposite side by reflection, involving a disjoint pair of petals.

Take $k+2$ such patches in a horizontal row, consecutive centers $2\sqrt3+1$ apart. Use tips at each end facing the next patch, so the two terminal patches have one tip each and every intervening patch has two. Between neighboring tips the centers are exactly one apart. Replace the facing middle $120^\circ$ of each tip semicircle by their one common chord, the perpendicular bisector between centers and of length $\sqrt3$. Two $30^\circ$ exterior arcs remain at each such tip. This gives the $120^\circ$ junctions at the two ends of the chord by the equal-radius intersections. The cut patches are on opposite sides of their common chord line and meet it only along this chord. Indeed the other parts of each patch stop by the corresponding semicircle diameter line. Thus the construction is embedded, with no further contacts, and a single shared seam is counted at each join. In total there are $7(k+2)+2(k+1)=16+9k$ bounded faces.

Each unmodified petal has $b=b_3(x)$; each modified one has degree four and $b=b_4(x,0)$, since the new tip is exposed. Both kinds occur. Each joined tip has type $(3,2)$. The center and tip values are respectively $8/3$ and $z+7/4$. Both are between
$$
               b_4(1/6,0)=z+47/36,\qquad
               b_3(1/6)=2z+19/18 ,
$$
as follows already from $9/10<z<1$. By (3) the range is exactly $\omega$ for every chain. Here repeated exterior contacts occur at every joined tip. A simpler disconnected equality example uses one double and one triple.

## 5. Context and checks

The hypotheses, pressure gauge and signed boundary lengths are those of [1888](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md). Its spread bound $\pi/6-1/(2\sqrt3)$ is replaced here by the optimal threshold. For context see [Vaughn, *Planar Soap Bubbles*, Ch. 4](https://arxiv.org/pdf/math/9808051), [Sroysang and Wichiramala](https://thaijmath.com/index.php/thaijmath/article/view/102) on equal-pressure minimizing problems, and [the flower formulas of Fortes and coauthors, Appendix A](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf#page=8). The problem here is stationary and concerns areas of individual bounded faces. The examples are not proposed as new minimizing configurations. Searches on 2026-12-13 included planar equal-pressure clusters, area spread, free-boundary monodisperse flowers and chain clusters. No priority or external validation is asserted.

Run **python3 -IB verify.py** and compare **replay.txt**. The exact rational checks cover the polynomial comparisons, support-line intersections and trapezoid geometry, and coordinates of the examples. They do not extrapolate from a finite enumeration of networks.
