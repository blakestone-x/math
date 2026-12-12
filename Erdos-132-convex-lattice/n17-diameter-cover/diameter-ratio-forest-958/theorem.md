# A diameter ratio bound for planar diameter forests

For a finite planar set let $D>d>0$ be its two largest distinct distances. The *diameter graph* joins pairs at distance $D$.

**Theorem.** If the diameter graph is a forest and every vertex cover has at least four vertices, then
$$
\frac{D}{d}<\frac{1}{a_*}<\frac65,\qquad
16a_*^3-16a_*^2+a_*+1=0,\quad a_*\in(1/\sqrt2,1).
$$
Here $1/a_*\approx1.19655759$. If the cover number is at least $k\ge5$, the stronger bound $D/d\le \sec\bigl(\pi/(2\lceil k/2\rceil)\bigr)$ also holds. In particular, for cover number at least five, $D/d\le 2/\sqrt3$.

## Proof

Scale $D=1$, and write $a=d/D$ for the normalized second distance. By [Kőnig’s matching–cover theorem](https://arxiv.org/abs/2009.03780), the bipartite diameter forest has four disjoint diameter edges. The induced forest on their eight endpoints has at most seven edges, of which four are the selected matching. Of the six pairs of matching edges, at least three have no diameter connector between their endpoint sets. A graph on four elements with at least three edges has some vertex of degree at least two. Hence there is a selected diameter $e$ and two other selected diameters $f,g$ such that all four interendpoint distances for $(e,f)$, and all four for $(e,g)$, are at most $a$.

Place $e$ horizontally and denote its unit direction by $v=(1,0)$. For either partner let $u$ be its unit direction with nonnegative vertical component, and let $z$ be its midpoint relative to the midpoint of $e$. The four cross vectors are $z\pm(v+u)/2$ and $z\pm(v-u)/2$. Averaging the squares for each of the two opposite pairs gives
$$
 |z|^2+\frac{1\pm v\cdot u}{2}\le a^2.
$$
In particular $a\ge1/\sqrt2$ and $|v\cdot u|\le 2a^2-1$. The vertical component of $u$ is therefore at least $2a\sqrt{1-a^2}$. Equality in this vertical bound forces $z=0$, by the larger of the two displayed inequalities.

Write $f^+,f^-$ and $g^+,g^-$ for the heads and tails of the two upward directions. The cross vectors $f^+-g^-$ and $g^+-f^-$ sum to the two partner directions. At most one cross pair has distance 1, or else those pairs and $f,g$ form a 4-cycle of diameter edges. The triangle inequality and the lower bound for the vertical components yield
$$
4a\sqrt{1-a^2}\le \left|(f^+-g^-)+(g^+-f^-)\right|
  \le |f^+-g^-|+|g^+-f^-|\le 1+a.
$$
If $4a\sqrt{1-a^2}=1+a$, both midpoint displacements must vanish by the equality condition above. The two cross vectors are then identical. They cannot both be diameters, so their norm sum is at most $2a<1+a$, a contradiction. Thus the first and last expressions satisfy a strict inequality.

The left expression $4a\sqrt{1-a^2}$ is decreasing on $[1/\sqrt2,1]$ and $1+a$ is increasing, with a unique intersection. Squaring at that intersection and canceling the positive factor $1+a$ gives the cubic in the theorem. At $a=5/6$, the two expressions are $5\sqrt{11}/9$ and $11/6$, with the former larger by exact squaring. Thus $a>a_*>5/6$.

For the additional bound, contract $k$ edges of a diameter matching in the subgraph induced on their endpoints. The result is a forest, with an independent set of size $r\ge\lceil k/2\rceil$. These $r$ diameter edges are pairwise without a diameter connector. Applying the vector averaging rule to each pair shows that their **unoriented** directions have circular separation on the projective circle of at least $\arccos(2a^2-1)$. This is a circle of length $\pi$, so the $r$ consecutive gaps imply $r\arccos(2a^2-1)\le\pi$. Rearranging gives $a\ge\cos(\pi/(2r))$.

For a four-edge matching, the same three-direction bound applies whenever its contracted forest has an independent triple. The only forests on four vertices with no independent triple are a four-vertex path and two disjoint edges: with at most one edge or two adjacent edges an independent triple is immediate, and a three-edge tree is either the path or a star. Thus a configuration with $D/d>2/\sqrt3$ must have one of those two connector patterns in every choice of four disjoint diameters.

## Consequences for the second-distance graph

There is no 4-cycle of edges of length $d$. Indeed, the two common neighbors of opposite vertices of such a cycle are the two intersections of equal-radius circles; the four distinct points form a rhombus. Its diagonal squares sum to $4d^2$, so at least one diagonal has length at least $\sqrt{2}d>D$.

The second-distance neighbors of any point lie on a single arc about it of angular span at most $\alpha=2\arcsin(D/(2d))<2\arcsin(3/5)$. To see this, put one neighbor at angle 0 and write the others in $[-\alpha,\alpha]$. Every pair has circular separation at most $\alpha$. If representatives at both signs spanned more than $\alpha$, their opposite circular separation would have to be at most $\alpha$, forcing their span to be at least $2\pi-\alpha>2\alpha$. This is impossible. In particular at most one diameter pair can occur among the second-distance neighbors of any one point: only the two arc-extreme neighbors can be separated by exactly $\alpha$.

In the 17-point Erdős–Pach #132 program, the pinned [diameter-forest theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md) and [three-vertex-cover exclusion](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) supply the two hypotheses for a hypothetical counterexample. The ratio lemma is independently stated for arbitrary point count; it imposes a necessary condition, not an exclusion of every counterexample. It complements the classical occurrence-count results in [Vesztergombi, *The two largest distances in finite planar sets*](https://doi.org/10.1016/0012-365X(95)00202-8); no priority or optimality is claimed. The proof requires no computation. The optional check uses exact rational arithmetic for the displayed decimal bracket.
