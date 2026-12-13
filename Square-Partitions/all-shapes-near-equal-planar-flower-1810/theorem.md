# All six-petal equilibria at near-equal positive pressures

This result removes the **shape-neighborhood** restriction in the [fivefold overlap theorem](../fivefold-planar-flower-pressure-multiplicity-1798/theorem.md). We fix the same labelled flower topology and require the pressure ratios to be close to one. The central cell may be arbitrarily small, or any of the spokes arbitrarily short. We do not assume that the flowers have positive second variation.

## Statement

There are seven bounded faces, the center $c$ and petals $0,\ldots,5$ in the specified positive cyclic order. In the plane take two disjoint nested simple six-cycles joined by the six corresponding spokes, with all junctions distinct and each edge embedded, of positive length, meeting other edges only at common endpoints. The six petals are the intervening quadrilaterals. An equilibrium has unit tensions, angles $120^\circ$, and on each directed edge constant signed turning rate equal to the pressure on the left minus that on the right. Exterior pressure is zero. Work modulo translations and rotations.

Let $p_c>0$, put $P_j=p_j/p_c=1-\delta_j$, and let $\eta=\max_j|\delta_j|$. For sufficiently small $\eta$, define for $0\le D\le3$
$$
 \alpha(D,u,v)=
 \arccos\frac{1-D(u+v-2uv)}
 {2\sqrt{(1-Du(1-u))(1-Dv(1-v))}},
 \qquad F(D,\delta)=\sqrt3\sum_{j=0}^5
 \big(\alpha(D,\delta_j,\delta_{j+1})-\pi/3\big).
 \tag{1}
$$
Use indices modulo six and angles in $(0,\pi)$.

**Theorem.** There is an absolute $\eta_0>0$ such that if $\eta<\eta_0$, the equilibria with the given pressures correspond bijectively to the **distinct** real roots of $F(D,\delta)=0$ with $0<D<3$. Both endpoints are excluded exactly, not by a fixed margin.

1. When $\eta=0$, every such $D$ occurs: after dilation by $p_c$ these are precisely the [reference flowers](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md) at $x=D/3$.
2. When $0<\eta<\eta_0$, there are at most five equilibria. The sum of orders of the scalar roots in this open interval is also at most five. On open sets of pairwise distinct pressures arbitrarily near equality there are exactly five, all strictly stable.

This is a count for one specified labelling around the ring, not over different cyclic assignments or different topologies. It is not a result on global perimeter minimization or a fixed-area uniqueness statement.

## 1. Escaping shapes cannot evade the closure equation

Normalize by dilating the plane by $p_c$, so $P_c=1$. Take $\eta\le1/2$ for now. We use the [integrated face potentials](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md#1-quadratic-face-potentials). That construction through the unit-normal identities is global: it uses only the balance at junctions and integration on the spherical dual, with no short-arc assumption. With the exterior potential zero and the origin translated to the critical point of the central potential, write
$$
 h_c(X)=(|X|^2-D)/2,\qquad h_j(X)=P_j|X|^2/2+b_j\cdot X+c_j .
$$
On a directed edge with faces $i,k$ on the left and right, $h_i=h_k$ and $\nabla(h_i-h_k)$ is the unit right normal. Hence for neighbors $j,k=j+1$,
$$
 c_j=-D\delta_j/2,\qquad |b_j|^2=1-D\delta_j(1-\delta_j),\qquad
 2b_j\cdot b_k=1-D(\delta_j+\delta_k-2\delta_j\delta_k).
 \tag{2}
$$

Orient the outer cycle counterclockwise. Each of its six corners has interior angle $240^\circ$, hence signed corner turn $-\pi/3$. The turning theorem for a simple closed curve gives total smooth turn $4\pi$. Each outer edge has curvature at least $1/2$, so the perimeter is at most $8\pi$. The diameter of the enclosed cluster is at most $H=4\pi$: the diameter of the boundary is at most half its length, and passing to its convex hull cannot increase diameter. In particular any interior circular edge, of curvature at most $2\eta$ in absolute value, is shorter in angle than a semicircle for sufficiently small $\eta$. Otherwise it contains a diameter of length at least $1/\eta$. Its length is then at most $\pi H/2$ by the chord formula, also true for a segment.

At any inner vertex $Y$, choose an incident petal $j$ and a point $X$ on its outer edge. Then $|\nabla h_j(X)|=1$, so $|\nabla h_j(Y)|\le1+3H/2$. As $|Y-\nabla h_j(Y)|=1$, every vertex has norm bounded by
$$
 M=2+5H/2.
$$
Also $|h_c(Y)|=|h_j(Y)|\le H(1+3H/2)$ by integrating the gradient on $XY$. Consequently
$$
 |D|\le B:=M^2+2H(1+3H/2).
 \tag{3}
$$
These are absolute bounds independent of any lower length or area cutoff.

For the positively oriented petal boundary the four corner turns sum to $4\pi/3$. The three interior edges have smooth turns $O(\eta)$ by the length bound. Thus the turn $\theta_j$ of its outer edge is $2\pi/3+O(\eta)$. In particular the outer arcs too are short for sufficiently small $\eta$. Let $n_j^s,n_j^e$ be the right normals at the start and end of that edge. In complex notation, with outer common vertex $X_j$,
$$
 n_j^e=e^{i\theta_j}n_j^s,\quad n_{j+1}^s=e^{-i\pi/3}n_j^e,\qquad
 b_{j+1}-b_j=n_{j+1}^s-n_j^e+(P_j-P_{j+1})X_j .
$$
As $\eta\to0$ the successive differences approach a cyclic list of unit vectors turning positively by $\pi/3$ (rotate to fix $n_0^s$). Since every $|b_j|$ tends to 1 by (2)–(3), every limiting list is a positively oriented regular hexagon centered at zero: the consecutive differences give such a hexagon up to translation, and its circumcenter is unique. This sequential argument is uniform, including when edges collapse. After rotating so that $b_0$ is on the negative horizontal axis we have
$$
 b_j=-z_j+o(1),\qquad z_j=e^{ij\pi/3}.
$$
All successive turns are therefore positive, close to $\pi/3$, and have sum $2\pi$ (an integer multiple of $2\pi$ sufficiently close to it). Thus (2) implies (1), initially on the larger range $|D|\le B$, where the same formula is analytic for sufficiently small $\eta$.

## 2. Vertex reconstruction, including both degenerations

On the entire compact $D$ interval of (3), construct $b_0$ in the prescribed direction and the next five vectors successively using (2) and the positive turns in (1). They are analytic near $\delta=0$, and their last turn agrees whenever $F=0$. For one ordered pair $j,k=j+1$ we may always construct $b_k$ from $b_j$ by this rule, even in the last pair before requiring closure. This local convention makes the formulas below analytic at fixed $D$ off the closure set as well.

Put $e_j=e^{i(j+1/2)\pi/3}$. With these two petal potentials, solve
$$
 \begin{array}{ll}
 h_j(X_j)=h_k(X_j)=0, &X_j\ \text{near }\sqrt3\,e_j,\\
 h_j(Y_j)=h_k(Y_j)=h_c(Y_j), &Y_j\ \text{near } D e_j/\sqrt3 .
 \end{array} \tag{4}
$$
At zero deficits these are the exact displayed points; the two gradients in each intersection are independent (determinant of absolute value $\sqrt3/2$). The implicit function theorem and compactness give analytic choices on a common neighborhood of the interval. At an outer intersection the gradients $n_j=\nabla h_j,n_k=\nabla h_k$ are unit, as is their difference, by (2). At the displayed branch $n_j$ turns to $n_k$ by $-\pi/3$, by continuity from zero deficits. No second intersection can have this sign: two transverse circles have opposite oriented normal determinants at their two intersections. Thus an actual outer vertex agrees with $X_j$. The inner equations are
$$
 \delta_j |Y|^2/2-b_j\cdot Y-D(1-\delta_j)/2=0
$$
and the corresponding equation for $k$. If two bounded solutions $Y,Y'$ occur, subtracting gives rows
$\delta_j(Y+Y')/2-b_j$ and $\delta_k(Y+Y')/2-b_k$ annihilating $Y-Y'$. For the uniform bounds in (3) and (4) these rows are independent for sufficiently small $\eta$, since their limits are $z_j,z_k$. So the actual inner vertex agrees with $Y_j$.

At $D=0$ the inner solution is exactly zero. At $D=3$ the two solutions coincide for every sufficiently small pair of deficits. To see this choose ordered unit vectors $n_j,n_k$ at oriented angle $-\pi/3$, and set
$$
 Z=n_j+n_k,\qquad \widetilde b_j=n_j-P_j Z,\quad
 \widetilde b_k=n_k-P_k Z .
$$
Since $|Z|^2=3$, $Z\cdot n_j=Z\cdot n_k=3/2$, these vectors have precisely the Gram matrix (2) at $D=3$. Their order is positive: at zero deficits they are $-n_k,-n_j$, and the determinant remains positive. Rotate both to coincide with $b_j,b_k$. Direct substitution gives $h_j(Z)=h_k(Z)=h_c(Z)=0$ with the prescribed outer normals. Thus $X_j=Y_j=Z$ by (4).

Consequently there are factorizations
$$
 Y_j=D\,v_j,\qquad X_j-Y_j=(3-D)w_j,\qquad
 v_j,w_j\longrightarrow e_j/\sqrt3
 \tag{5}
$$
uniformly on $|D|\le B$ as $\eta\to0$. Indeed the quotients extend analytically at the indicated points, and at zero deficits the formulas are exact. The cyclic endpoint formulas below use closure, so $b_6=b_0$.

Orient the central side from $Y_{j-1}$ to $Y_j$ and the spoke from $X_j$ to $Y_j$. Their right normals at their starts are
$\nabla(h_c-h_j)$ and $\nabla(h_j-h_k)$ respectively, tending uniformly to $z_j$ and $i e_j$. Their tangents therefore tend to $i z_j$ and $-e_j$. The directed chords of noncollapsed minor edges have positive dot product with their initial tangents. But by (5) these chords are $D(v_j-v_{j-1})$ and $-(3-D)w_j$, with $v_j-v_{j-1}\to i z_j/\sqrt3$. Thus any realization must have **$0<D<3$**. Nondegeneracy excludes the endpoints themselves.

## 3. Every interior root is realized

Suppose now $0<D<3$ and (1) holds. Take the vertices (4) and connect them by the short arcs or segments on the appropriate difference loci. These loci contain both endpoints of each edge and have unit gradient there. On an entire zero locus the gradient has norm one by the unit-normal identity, so the required curvature and normal hold once the orientation is checked. The inner and spoke orientations follow from (5), which gives distinct endpoints and positive chord projection onto the direction $J\nabla(h_i-h_k)$ at the start, with $J$ denoting rotation by $\pi/2$. Outer orientations follow by continuity from the reference arcs. At every vertex the three outgoing differences telescope, so their unit normals sum to zero, giving $120^\circ$.

For clarity we prove uniform embeddedness rather than assuming that a compactness argument on the open $D$ interval is enough. Were there failures for arbitrarily small deficits, take a sequence with $D$ tending to a limit in $[0,3]$. All arcs converge with their tangents to the reference edges wherever the limiting edges have positive length. This follows from (4), the chord formula for the short arc and the curvature limits. For short collapsing edges their directions along the entire edge follow from (5), since their total turn tends to zero. For an interior limit, transversality at the vertices and positive separation elsewhere give embeddedness.

* **Limit zero.** Only the center collapses. Near the origin, the six spokes, oriented outward from $Y_j$, stay in disjoint narrow angular sectors about $e_j$: each starts at $D v_j$ and has all its tangents close to $e_j$, so the whole spoke lies in a convex cone of half-angle less than $\pi/12$ for small deficits. Rescale by $1/D$ about the origin. The central edges converge with tangents to a regular hexagon, and the spokes on bounded rescaled sets converge to the outward rays at its vertices. The rescaled center is contained in a fixed disk, and the portions of the spokes that can meet this disk have uniformly bounded rescaled arclength from their starts, by projection onto $e_j$. Hence no extra intersection involving the center is possible, by transversality at its vertices and separation on the remaining compact sets. The outer arcs remain separated from the center and meet their incident spokes as in the nondegenerate limit.
* **Limit three.** Only the spokes collapse. The limiting central hexagon and the outer arcs meet only at the six common tips: the hexagon has circumradius $\sqrt3$, while the outer arcs have radius from the origin strictly larger than $\sqrt3$ in their interiors. Near a given tip, the two long outer edges pointing away from $X_j$ have limiting initial directions making angles $\pm\pi/3$ with $e_j$. The two long inner edges pointing away from $Y_j$ have limiting initial directions making angles $\pm2\pi/3$ with $e_j$. In small fixed tip neighborhoods, therefore, the outer pieces have strictly increasing $e_j$ projection from $X_j$ and the inner pieces strictly decreasing projection from $Y_j$, with the two branches on each side separated by disjoint tangent cones. The spoke runs strictly monotonically between those two projections by (5), with $X_j\cdot e_j>Y_j\cdot e_j$. This excludes any unintended crossing. Away from the tips the limiting edges are separated.

In each case the specified cyclic orders at the vertices persist. The outer boundary has positive orientation and encloses the spokes and center: both are on its inside locally at each outer junction and cannot cross it. The bounded faces are consequently the required six petals and central hexagon. This proves realization. The sign and intersection choices in §2 and short-arc uniqueness also prove uniqueness for each $D$ in the chosen gauge. Undo dilation by dividing lengths by $p_c$.

## 4. Count and sharpness

At $\eta=0$ the construction is the reference family. For $\eta>0$, use the [angular expansion and Rolle argument](../fivefold-planar-flower-pressure-multiplicity-1798/moments.md) and its [real separation lemma](../fivefold-planar-flower-pressure-multiplicity-1798/upper.md): six zeros of $F/D$ on $0<D<3$ counting orders for a sequence of nonzero deficits tending to zero would give a common zero of the first six angular moments on the unit max-norm sphere, impossible. This applies on the whole open interval, since the analytic quotient and its derivatives extend uniformly through both endpoints. The [five prescribed roots construction](../fivefold-planar-flower-pressure-multiplicity-1798/construction.md) gives the sharp lower example with pairwise distinct pressures and an open set of such examples, already strictly stable there.

**Dependencies and scope.** The linked angular and stability results are at [revision 70958bc](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798) and [revision d6cdfc1](https://github.com/blakestone-x/math/tree/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792). Rechecking the literature on 2026-12-13 UTC, the [Fortes–Vaz–Cox–Teixeira analysis](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf), especially Appendix A, treats symmetric flowers; the [Morgan pressure-coordinate question](https://arxiv.org/pdf/1605.07423#page=3) concerns the local manifold. This note uses neither a global envelope reconstruction theorem nor numerical stability tests. It adds exclusion of escaping realizations, the exact endpoint parameters and uniform realization up to either collapse. No assertion about priority or external peer review.
