# A quantitative inverse, including collapsed cells

Keep the [lattice realization with unit pressure](lattice.md). Let $I$ be its set of interior sites, assumed nonempty here. The lattice polygon $\mathcal P$ has perimeter $m$ and area $\sqrt3(2N-m-2)/4$, by counting elementary triangles. Choose a fixed measurement for each $i\in I$:
$$
       B_i=\sqrt{\widehat A_i}\qquad\text{or}\qquad
       B_i=\widehat P_i/\sqrt{8\sqrt3}.
$$
These are dimensionless: $\widehat A_i=p^2 A_i,\ \widehat P_i=pP_i$ in original units. Let $D,D'$ be any two points of the **closed** parameter polytope and use $\Delta$ for primed minus unprimed data.

**Theorem.** If $a=\max_i \Delta D_i>0$, choose a maximizing site $k$ and put $K=\mathcal P-O_k$. Its polar is $K^\circ=\{z:z\cdot x\le1\ \forall x\in K\}$. Then
$$
                 \tfrac14 a^2 |K^\circ|
                    \le\sum_{i\in I}((\Delta B_i)_+)^2.             \tag{1}
$$
Swapping the two configurations gives the reverse comparison. In particular
$$
 \boxed{\displaystyle
 \|\Delta D\|_\infty\le
 \min\left\{\frac m6\sqrt{\frac2{\sqrt3}},\
                  \frac4{3\sqrt3}\sqrt{|\mathcal P|}\right\}
                    \|\Delta B\|_2 .}                              \tag{2}
$$
The linear dependence on $m$ and the square-root dependence on $N$ separately have optimal order over all topologies. The first coefficient in the minimum is attained at the one-center regular flower. This is not an assertion of the best constant for each polygon.

## 1. A slope comparison with mixed measurements

The method adapts the discrete Alexandroff and Brunn–Minkowski comparison in [Nochetto and Zhang, Proposition 4.3](https://arxiv.org/pdf/1611.02786#page=17). We give the argument with the actual polar region and the additional perimeter option. First take actual embeddings. Write $v_i=\Delta D_i$, zero at boundary sites. At each interior site put
$$
       T_i=\{z:(O_j-O_i)\cdot z\le (v_i-v_j)/2
                                  \text{ for all neighbors }j\}.
$$
These sets are bounded when nonempty because the six normal directions surround the origin. For any $z$ in the open interior of $(a/2)K^\circ$, maximize $v_i+2O_i\cdot z$ over all sites. No boundary vertex wins: the value at $k$ strictly exceeds every such boundary value. Every winning interior vertex has $z\in T_i$. Thus the sum of their areas covers the left side of (1), with no need for disjointness.

For a site with nonempty $T_i$, let $C_i,C_i'$ be its two closed convex physical hexagons. Their six supporting lines have signed shifts $(v_i-v_j)/2$. Hence the Minkowski sum satisfies
$$
                            C_i+T_i\subseteq C_i'.
$$
If the chosen datum is area, the planar Brunn–Minkowski inequality immediately gives $\Delta B_i\ge\sqrt{|T_i|}$.

If it is perimeter, rotate $T_i$ about zero by the six multiples of $\pi/3$ and take the arithmetic Minkowski average of these sets. Its area is at least $|T_i|$ by the same inequality. Its six supporting inequalities are bounded by a common right-hand side
$$
                     h=\frac16\sum_{j\sim i}(v_i-v_j)/2 .
$$
In detail, for each one of the six directions, the rotations cycle through all six original upper bounds. Thus the average is contained in the intersection of the half-planes at distance $h$ with those normals. Nonemptiness forces $h\ge0$, and this enclosing regular hexagon has area $2\sqrt3 h^2$, also valid at $h=0$. By the linear [perimeter formula](theorem.md#3-a-direct-global-uniqueness-proof),
$$
           \Delta\widehat P_i=12h/\sqrt3,\qquad
           \Delta B_i=\sqrt{2\sqrt3}\,h\ge\sqrt{|T_i|}.
$$
Summing proves (1). For limiting data replace $D,D'$ by their respective convex combinations with the same all-ones vector and the same positive weight tending to zero. This multiplies $v$ by a common positive factor and preserves the maximizing site. All quantities pass to the limit. In particular the measured data distinguish the marked parameters even if some limiting face areas vanish.

## 2. Explicit constants

Let $n_j$, $j=0,\ldots,5$, be the six outward normal directions of the triangular-lattice edge family in cyclic order, whether or not the polygon has a full side in each. Set $h_j=\max_{x\in K}n_j\cdot x>0$. Then
$$
                              \sum_j h_j=\sqrt3 m/2.               \tag{3}
$$
Indeed for the convex intersection with these supports the length on normal $n_j$ is $2(h_{j-1}+h_{j+1}-h_j)/\sqrt3$. This is also true when a support touches only a vertex: the skipped normal is between the two incident normals, which are at most $2\pi/3$ apart. Their lines meet there, giving zero length. Summing proves (3).

The polar contains the six triangles spanned by zero and successive $n_j/h_j,n_{j+1}/h_{j+1}$. Their interiors are disjoint. Therefore
$$
             |K^\circ|\ge\frac{\sqrt3}4\sum_j\frac1{h_j h_{j+1}}
                         \ge\frac{72\sqrt3}{m^2}.
$$
The last step is arithmetic-geometric mean, using (3). For the other bound use the classical [planar Mahler inequality](https://arxiv.org/pdf/1507.01481#page=4), $|K||K^\circ|\ge27/4$ for a planar convex body containing zero in its interior, not assuming central symmetry. The hypothesis holds because $k$ is an interior site. Inserting both bounds into (1) and swapping the order if necessary proves (2).

The limiting marked geometry is controlled as well. In the common placement of the lattice, each inner junction is the intersection of two fixed-direction lines whose right-hand sides change by at most $\|\Delta D\|_\infty$. The two unit rows make an angle of $\pi/3$ or $2\pi/3$, so the displacement is at most $2\|\Delta D\|_\infty$. Exterior junctions and arcs are fixed. Linear interpolation on the corresponding segments gives the same bound along the interfaces, including the limits.

## 3. Sharpness tests

For the one-center flower the six exposed centers form the regular hexagon of circumradius one, $m=6$. The interior hexagon has inradius $D/2$ for $0<D<3$, so both choices give $B=(\sqrt3/2)^{1/2}D$. The first bound in (2) is an equality. In raw area instead of square-root area, approach $D=0$: no uniform exponent larger than $1/2$ in that area can hold up to closure, already in this single example.

For the size orders take regular lattice hexagons of integer side length $R\ge4$. Here $m=6R$, $N=3R(R+1)+1$. Compare $D_i=1$ to
$$
          D_i'=1-\frac{R^2}{64}\left(1-\frac{4|O_i|^2}{R^2}\right)_+^2
$$
with origin at the center. Both are actual embeddings by [the positive-height example in the depth theorem](https://github.com/blakestone-x/math/blob/2fdf335121ecde42faf6ab5fafc8d10b380a579d/Square-Partitions/planar-cluster-depth-pressure-jump-1870/examples.md#4-positive-heights-can-really-grow-quadratically). In particular the gradient Lipschitz bound $1/2$ there controls both signs of each four-site difference in the internal lengths, so every inner edge length is bounded by an absolute constant in each embedding. Thus every normalized interior perimeter, and by convexity or the ordinary isoperimetric inequality every square-root area, is bounded. We obtain $\|\Delta B\|_2=O(R)$ for all measurement choices, whereas $\|\Delta D\|_\infty=R^2/64$. This proves the claimed orders for the intrinsic parameters. No sharp size dependence of the geometric displacement itself is claimed.
