# Realizing the equality sizes: an embedded branching construction

This proves the attainment part of the [equality theorem](theorem.md). Keep its area units and work at pressure one. We construct every tuple in (6) by placing all degree-three pieces along a path, one extra leaf per such piece. The two extra leaves cap the path. We can extend one end by any number of degree-two pieces. The angles at the joins are chosen to prevent collisions, including between leaves on the same side two steps apart.

## 1. Pieces, tips and cuts

Use two families of unjoined pieces:

* A regular six-petal flower, with one added acute tip, or two opposite tips, as in [1904 §4](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md). Its sites are the center, the six neighbors at radius one (a regular hexagon), and the selected sums of two consecutive radial vectors, at radius $\sqrt3$.
* Filled equilateral site triangles of sides $1,2,3$ in the unit triangular lattice. Their three corners are tips. Side 3 is equivalently a center with its six neighbors and three alternating tips.

All boundary sites have offset one. Use $D=4/3$ at every hidden site. Thus $x=1/6$, $X=7/36$ meets (4) and $Y=X$ when relevant. These unjoined pieces exist by [1880, reconstruction §2](https://github.com/blakestone-x/math/blob/5228bb7d51de93776dd5f34b57b7db081e036f60/Square-Partitions/equal-pressure-lattice-global-inverse-1880/lattice.md). Their site polygons are convex with angles $\pi/3$ at tips, $2\pi/3$ at unmodified flower neighbors, and $\pi$ at the remaining boundary subdivisions. All signed length numerators $1+D_i+D_j-D_k-D_l$ and $3-D_k$ are positive. Every face lies in the closed unit disk about its site. In fact the exterior arcs have this radius, inner junctions of all-one triangles have distance $1/\sqrt3$ to each site, and in an inner triangle involving a center the junction has distance $D/\sqrt3$ to that center and squared distance $1/4+(3-2D)^2/12$ to each other site. The disk then contains every straight boundary segment too.

Each tip has an outward unit semicircle. Write $u$ for the radial direction from the piece center (circumcenter for a triangle) to the tip site $T$; this is the middle direction of that semicircle. For a unit vector $v$ making angle **strictly less** than $\pi/6$ with $u$, replace the arc from angle $-\pi/3$ to $+\pi/3$ about $v$ by the chord
$$
                         v\cdot(Z-T)=1/2.
$$
Both leftover arcs have positive length. The new piece lies on the side $\le1/2$ and meets the line exactly along that chord. Indeed every other site is at distance at least one and within the cone of half-angle $\pi/6$ about $-u$ from $T$, so its unit disk projects strictly below $1/2$. The chord cuts only the tip face: it lies in this convex face and joins interior points of its semicircle. The removed cap lies between the chord and that arc. This works independently at all tips of the piece. In particular a different tip cannot disturb a previously chosen chord.

Join two such tips by placing the second site at $T+v$ with cut direction $-v$ there. The two chords coincide and are counted once. The remaining pieces meet precisely along that chord. At its endpoints the unit radii and the common segment yield three $120^\circ$ sectors, and the new seam is straight between equal-pressure faces. This also explains why joins can be tilted. At every tip the type changes from $21$ to $32$; other faces keep their area and contacts. In $b$-units the only values that arise are
$$
 z+7/4,\quad z+3/2,\quad z+3/2-X,\quad 2z+5/4-X,\quad 3/2+6X
$$
as appropriate. All lie between $b_-$ and $b_+$ of (3), and the two endpoints occur on each leaf piece. It remains to place the pieces simultaneously.

## 2. Coordinates

Without triangles use the straight row in 1904. Otherwise take $k\ge1$ triangles in any order and index them by $1,\ldots,k$. Put one flower piece at each of indices $0,k+1$. These $k+2$ pieces form the initial path. Write $R_i$ for each triangle's circumradius (side divided by $\sqrt3$) and take $R_0=R_{k+1}=\sqrt3$. Set
$$
 \epsilon_i=(-1)^i,\qquad
 (C,S)=(60,11)/61,\qquad (F,G)=(24,7)/25 .
$$
The two pairs are respectively the cosine and sine of angles $\delta,\phi$ with $0<\delta<\phi<\pi/6$.

**Path.** Place the center of piece $i$ at
$$
 P_i=(X_i,\epsilon_i(R_i+S)/2),\qquad X_0=0,\qquad
 X_{i+1}-X_i=\tfrac{\sqrt3}2(R_i+R_{i+1})+C .
$$
For every tip needed to connect along the path take radial unit direction
$$
              u_i^\pm=(\pm\sqrt3/2,-\epsilon_i/2)
$$
to the right and left respectively; the corresponding site is $P_i+R_i u_i^\pm$. At an inner index these are two tips of the triangle, whose third points vertically with sign $\epsilon_i$. At each end index we only specify the inward-facing tip. Subtracting coordinates shows the right tip of $i$ and left tip of $i+1$ differ by the vector $(C,-\epsilon_i S)$, directed from the first to the second. Thus their cuts tilt from the respective outward radials by $\pi/6-\delta$, as required.

If $a>0$ extra degree-two pieces are wanted, give piece 0 also the tip opposite $u_0^+$. Continue away from the path along $-u_0^+$ with $a$ further flower pieces, at center spacing $2\sqrt3+1$. Use opposite tips on every new piece except the last, which has only its inward tip. These are axial joins. The resulting path has the prescribed $a$ degree-two positions.

**Side leaves.** At every triangle $i$ attach a one-tip flower. Its tip site and center, respectively, are
$$
 T_i=P_i+(0,\epsilon_i(R_i+1)),\qquad
 Q_i=T_i+\sqrt3\,(G,\epsilon_i F).
$$
Thus the two tips have a vertical joining direction and the leaf cut tilts by $\phi$. The positive horizontal shift of the center is the **same** for leaves on both sides. Rotate the hexagon of six neighbors so that $T_i-Q_i$ bisects the directions of the selected pair.

## 3. Clearance for every nonjoined pair

We prove strict center-of-disk separations greater than 2 **between sites of nonjoined pieces**, sufficient by §1. No check between two pieces joined by an edge is needed here, by the separating chord.

* A path piece has all its sites at horizontal distance at most $H_i=\sqrt3 R_i/2$ from its center, including the end pieces, for which $H_i=3/2$. This also holds on the extension using $R_i=\sqrt3$. On the initial path consecutive centers have horizontal gap $H_i+H_j+C$. On the extension this is $3+\sqrt3/2=H_i+H_j+\sqrt3/2$. Thus two path pieces at least two steps apart have horizontal site separation at least $\sqrt3+1>2$, using $H_i\ge1/2$ and $C>\sqrt3/2$.
* The leaf at $i$ has all sites within horizontal distance $F$ of its center $Q_i$: the six radial directions of the ring are the flower tip direction rotated by odd multiples of $\pi/6$, so their extreme absolute horizontal projection is $\cos\phi=F$. The tip's horizontal displacement $\sqrt3 G$ is smaller. All its sites lie at or beyond $T_i$ vertically toward sign $\epsilon_i$, because $\sqrt3 F>1$. Two leaves with the same sign are at least two steps apart on the path, so their horizontal site separation is at least $2+2C-2F>2$. For opposite signs their vertical separation is at least $2+\sqrt3+S>2$, from the formula for $T_i$ and $R_i\ge1/\sqrt3$.
* Compare this side leaf to a piece $j$ of the initial path at least two steps from $i$. The horizontal site separation is at least
$$
            2C+1+H_i-(F+\sqrt3 G)
             \ \ge\ 2C+\tfrac32-F-\sqrt3 G>2.
$$
The strict inequality follows even with $\sqrt3<7/4$. Here the term 1 is twice the least possible $H$ on the intervening path. For $j$ on the extension, the intervening piece 0 alone contributes $2H_0=3$; one initial step and one extension step give horizontal site separation at least $C+\sqrt3/2+3+H_i-(F+\sqrt3 G)>2$.
* Finally let $j=i\pm1$. The signs are opposite. The vertical projection of any site of $j$ in direction $\epsilon_i$ is at most $-S/2$: the largest such displacement from $P_j$ is $R_j/2$, both for the triangle and for an end flower, whose six ring directions are multiples of $\pi/3$ from the horizontal. Thus the vertical gap from the side leaf is at least
$$
                    1+3R_i/2+S\ge1+\sqrt3/2+S>2 .
$$

These are all nonjoined pairs. Since the joins follow a tree and the filled pieces meet just along the specified chords, the union is a disk (glue one leaf disk at a time along a proper boundary segment). No extra bounded face or contact appears. This proves attainment for **all** counts in (6), not just a finite sample.

## Checks

Run **python3 -IB verify.py** and compare its stdout to **replay.txt**. The exact checker uses rational arithmetic, including coordinates in the quadratic field generated by $\sqrt3$. It tests local clearances, lattice pieces, a finite set of joined examples and the counting and parameter identities. Neither the all-length clearance argument nor the upper classification rests on numerical searches.
