# A five-site direct overlap on a shortest edge at nineteen points

Let $S$ be a finite set of $n\ge19$ distinct points in the Euclidean plane. Assume that $S$ has at most nine distinct positive distances and that at least twenty unordered pairs attain its minimum distance. Scale the minimum to one. Let $\mathcal B$ be the set of **ordered** unit edges, and put $M=|\mathcal B|$. For $b,c\in\mathcal B$ write $g_{bc}$ for the unique direct (orientation-preserving) Euclidean motion sending the two endpoints of $b$ to those of $c$ in order, and put
$$
 R_{bc}=|g_{bc}S\cap S|.
$$

**Theorem.** Under these assumptions,
$$
 \boxed{\qquad \sum_{b\ne c}(R_{bc}-4)\ \ge\ 60. \qquad} \tag{1}
$$
The sum is over ordered pairs of **distinct** ordered bases. Reversing an ordered edge counts as a distinct base. In particular a nonidentity translation or rotation matches at least five sites, including a shortest edge. The source and target sites need not be disjoint, and several terms can represent the same motion. A motion preserving the entire set is allowed.

This gives a necessary test for a nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132). Indeed the diameter has at most $19$ pairs (also proved below), so in such a counterexample every other length has at least $20$ pairs. There are at most $1+\lfloor170/20\rfloor=9$ lengths, with the minimum distinct from the diameter. In the nine-length case, if the diameter has $m$ pairs, the excesses above $20$ on the other eight lengths are nonnegative integers summing to $11-m\le10$. The overlap theorem does not require all that information. It does **not** exclude the resulting configurations or prove the conjecture for nineteen points.

The method counts matched triangles, in the spirit of the more general connection between congruences and motions in [Mansfield–Passant](https://arxiv.org/pdf/2206.09740). Here the bases are restricted to shortest edges and the integer cost of reusing a shortest side matters. No priority or optimality claim is made.

## 1. Both largest lengths exceed three

Write $D$ for the geometric diameter and $r$ for the second-largest distinct length. The latter exists: at most three distinct planar points can be mutually equidistant. In this section the palette-size and unit-edge-count assumptions are not needed.

A set of mutually at least unit-separated points of diameter $t$ has cardinality at most
$$
 B(t)=1+\frac{\pi t}{2}+\frac{\pi t^2}{2\sqrt3}.
$$
Apply Oler's packing inequality to its convex hull, in [Folkman–Graham, *A packing inequality for compact convex subsets of the plane*, (1), p. 745](https://doi.org/10.4153/CMB-1969-096-7). The convex hull also has diameter $t$, hence perimeter at most $\pi t$ by Cauchy's perimeter formula (integrate the projection width over $[0,\pi]$) and area at most $\pi t^2/4$ by the isoperimetric inequality. For a collinear set the elementary bound $1+t$ suffices. With $\pi<22/7$ and $\sqrt3>173/100$,
$$
 B(73/20)<228117/12110<19,\qquad B(3)<16820/1211<14.
$$
Consequently $D>73/20$.

For clarity, consider the diameter graph, including isolates. Every endpoint is strictly exposed by the tangent to the closed radius-$D$ disk about a mate. Two vertex-disjoint diameter edges cross in their relative interiors: otherwise in the convex quadrilateral of their endpoints they would be opposite sides, whose sum is strictly less than the sum of the diagonals by the two strict triangle inequalities at the diagonal intersection. The latter sum is at most $2D$.

Here are the cycle details for the vertex-cover estimate.

* An even cycle is impossible. Take the convex order on just its vertices. For each cycle edge $uv$, the internal vertices of the other cycle path from $u$ to $v$ alternate sides of its line, by the crossing property. Their number is even, so each open boundary arc from $u$ to $v$ has equally many vertices. Thus every cycle edge would join opposite positions in this convex order, impossible at a vertex of cycle degree two.
* Two different cycles sharing at least two vertices would give three internally vertex-disjoint paths between two vertices: take the two arcs of one cycle and a segment of the other with endpoints on, but interior and edges off, the first. Two paths of the same parity would yield an even cycle. If two cycles share at most one vertex, take an edge of one disjoint from the other. Every edge of the latter crosses its line, impossible for an odd cycle.

Thus the graph has at most one cycle, in particular at most $n$ edges. A forest has a vertex cover of size at most its maximum matching size: for a leaf, put its neighbor in the cover, delete them both, and add their edge to an inductively constructed matching of the residual forest. Isolated vertices cost nothing. Deleting a single cycle vertex first if necessary shows that a diameter graph with maximum matching size $\nu$ has a vertex cover of size at most $\nu+1$.

If $r\le3$, the complement of any diameter vertex cover has diameter at most three and so at most thirteen vertices. Hence $\nu+1\ge n-13\ge6$, giving at least five disjoint diameter edges. Two have unoriented directions separated by $\phi\le\pi/5$ on the circle of directions modulo $\pi$. Choose half-edge vectors $u,v$ of length $D/2$ making angle $\phi$, and write $d$ for the difference of their midpoints. The two cross lengths $|d\pm(u+v)|$ cannot **both** be diameters, since that would give a four-cycle. One may be a diameter. Thus
$$
 D^2+r^2\ \ge\ 2|d|^2+2|u+v|^2
 \ \ge\ D^2(1+\cos\phi).
$$
This forces $r^2\ge D^2\cos(\pi/5)>(73/20)^2(4/5)>9$, a contradiction.

## 2. Exact signature count

Pad the list of realized positive lengths to nine increasing entries if necessary by inserting arbitrary unused lengths strictly between $1$ and $r$. Put $k$ equal to the number of entries at most two; then $1\le k\le7$. For a base $b=(P,Q)$ and $Z\notin\{P,Q\}$ use the signature
$$
 \bigl(|PZ|,|QZ|,\operatorname{side}(P,Q,Z)\bigr),
$$
with two sides, assigning collinear points to the nonnegative side. The two lengths determine the projection onto the oriented unit base and the absolute perpendicular height; the side determines its sign. Thus the signatures form a set $A_b$ of size $n-2$. A signature on two bases represents exactly a matched third point under their direct motion, also in the collinear case. In particular $R_{bc}=2+|A_b\cap A_c|$.

The two lengths in a signature differ by at most one. Among the $\binom92=36$ unordered pairs of distinct labels, at least $2k$ pairs are excluded between the first $k$ and last two labels by §1, and another $7-k$ are excluded between the minimum and labels $k+1,\ldots,7$. Thus there are at most $29-k$ admissible unordered off-diagonal pairs. Allowing order, nine diagonal pairs and both sides gives at most
$$
 H=2\bigl(9+2(29-k)\bigr)=134-4k
$$
signature slots. Pad with empty slots. When counting labels equal to one in these slots, use exactly two slots with two ones and $4(k-1)$ slots with one one: all such pairs obey the difference bound, and surplus slots can be taken without ones.

Write $f_s=|\{b:s\in A_b\}|$. Then
$$
 \sum_s f_s=(n-2)M,\qquad
 E:=\sum_s f_s^2=\sum_{b,c}|A_b\cap A_c|.
$$
Subtracting the diagonal bases and then $2$ per ordered off-diagonal pair gives
$$
 \sum_{b\ne c}(R_{bc}-4)=E-M(2M+n-4). \tag{2}
$$

## 3. The integer margin

We have $M\ge40$. For every regime one may use the integral bound
$
 E\ge (H-b)a^2+b(a+1)^2,\qquad a=\left\lfloor\frac{(n-2)M}{H}\right\rfloor,
 \quad b=(n-2)M-aH,
$
since moving one unit from the larger of two slot loads differing by at least two to the smaller decreases the sum of squares. The following weaker bound already suffices outside the small regimes treated separately. By Cauchy–Schwarz the right side of (2) is at least
$$
 M\left[\left(\frac{(n-2)^2}{H}-2\right)M-(n-4)\right]. \tag{3}
$$
For $n\ge20$, use $H\le130$: the bracket increases with $M$ and with $n$ here (its one-step increment in $n$ is $(2n-3)M/130-1>0$ using this denominator). At $n=20,M=40$ expression (3) with denominator $130$ is $1920/13>60$.

Now let $n=19$. A unit-degree sum $M\ge40$ gives a vertex with three unit neighbors. Two of them have mutual distance greater than one, since four equidistant planar sites are impossible, and at most two by the triangle inequality. Thus $k\ge2$.
If $k\ge4$, use $H\le118$ in (3), giving at least $14000/118>60$ at $M=40$ and increasing thereafter. If $M\ge56$, use $H\le126$, giving at least $10192/126>60$ at $M=56$ and increasing thereafter.

It remains to treat $k=2,3$ and $40\le M\le54$ ($M$ is even). Let $d_P$ be the unit degree of $P$, and put
$$
 X=\sum_P d_P(d_P-1)\ \ge\ 4M-114.
$$
This uses $(d_P-2)(d_P-3)\ge0$ for integers. If $w_s$ is the number of ones in the two length entries of a signature, then $\sum_s w_s f_s=2X$: the ordered pairs of different unit neighbors at the first endpoint give $X$, and those at the second give another $X$.

For integers $f,u$, use $f^2\ge(2u+1)f-u(u+1)$, from $(f-u)(f-u-1)\ge0$. If $k=2$, take $u=5+4w_s$; if $k=3$, take $u=5+2w_s$. The slot counts by $w_s=0,1,2$ are $(120,4,2)$ and $(112,8,2)$ respectively. Summing gives
$$
 E\ge
 \begin{cases}
 187M+16X-4324,& k=2,\\
 187M+8X-3988,& k=3.
 \end{cases}
$$
For example the first constant is $120\cdot30+4\cdot90+2\cdot182$. Substitute $X\ge4M-114$ and subtract $M(2M+15)$. Each resulting quadratic is concave in $M$. At the two endpoints $40,54$ the respective margins are $(92,764)$ and $(60,284)$. This proves (1).

## 4. How to use the test

For a branch with fixed actual ordered bases and valid upper bounds $u_{bc}$ on $|A_b\cap A_c|$, the branch is impossible if
$$
 \sum_{b\ne c}(u_{bc}-2)<60.
$$
For instance $u_{bc}$ can be obtained by intersecting two supersets of possible signatures in the **same** distance labeling. Neither summing over fictitious ordered bases nor counting collinear signatures twice as actual matches is justified by the proof. Ignoring the signed margin, exclusion of all nonidentity shortest-edge matches on five sites suffices.

The accompanying exact diagnostic checks the rational inequalities, the discrete slot calculations, and the energy and motion identity on a nineteen-site triangular-lattice example with nine lengths. It is not a search through all nineteen-point configurations.
