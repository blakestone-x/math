# Boundary arithmetic at equal pressure

These identities apply to the [finite free planar networks in the theorem](theorem.md) with one common bounded pressure and **arbitrary positive areas**. They also prove the ingredients needed for the [quantitative gap](gap.md).

## 1. Topology, normalization and supports

A nested network component would have only bounded faces on both sides of every edge, so all its edges would be straight. That cannot happen for a compact component: at a vertex maximizing a generic linear function, three outgoing unit vectors summing to zero cannot all point strictly downhill. A circle cannot have zero curvature either. This argument uses no sign assumption on the common pressure.

The boundary walks of each connected component are simple cycles, allowing digons and treating isolated circles separately. To see this, view the component alone on the sphere. Each of its complementary regions has one boundary walk, as for a tree followed by successive edge insertions splitting a face. Other components disjoint from the walk cannot split a collar following it on that face's side, by compactness and finiteness. Thus an edge traversed on both sides by one face would contradict the distinct-sides hypothesis even with the other components present. A vertex repeated by a boundary walk would have two of its three sectors on that face; they share a separating edge, again impossible. A loop at a triple vertex would leave a bridge, which has the same face on both sides. These observations exclude both loops and bridges on components with junctions. With nesting already excluded, the filled outer cycles are pairwise disjoint. The adjacency graph of the bounded faces in each such cycle is connected: join two interior points by a path in its interior avoiding the vertices and meeting edges transversely.

Traverse the outer boundary enclosing the component on the left. Corners turn by $-\pi/3$ and smooth arcs have curvature $p$. Thus $pP_0=2\pi+m\pi/3$ with exterior perimeter $P_0$ and $m$ exterior arcs on a component with junctions, and $pP_0=2\pi$ for a circle. In particular $p>0$. Dilate by $p$, making all exterior radii one, and write $B_i=p^2 A_i$ for areas in these units. An isolated circle bounds a unit disk.

From now on take a component with junctions. Euler and trivalence give $V=2(n-1)$ junctions for $n$ bounded faces. The positively oriented boundary of a bounded face has corner turns $+\pi/3$ and all smooth turns nonnegative, so it is convex. For instance at any directed tangent the signed height to its left first increases and then decreases back to zero as the tangent turns once around. An interior face (no exterior arc) has six straight sides. For an exposed face denote the number of straight sides by $d$ and of exterior arcs by $t$. Then
$$
 1\le t\le d,\qquad d+t\le5,\qquad
    \text{exterior arc length on this face}=(6-d-t)\pi/3.         \tag{1}
$$
Indeed consecutive exterior arcs of one face are impossible because the three sectors at a vertex are distinct. Summing the lengths and using the outer turn gives
$$
                    \sum_{\rm exposed}(6-d-2t)=6.                 \tag{2}
$$

There are quadratic potentials $h_i(X)=(|X-O_i|^2-D_i)/2$ on bounded faces and $h_0=0$ on the exterior. Across an oriented edge from left face $i$ to right face $j$ in the normal direction,
$$
        h_i=h_j,\qquad \nabla h_i-\nabla h_j=\nu_{ij}
$$
where $\nu_{ij}$ is the right unit normal. Here is the integration argument. Start with polynomials $p_i|X|^2/2+b_i\cdot X+c_i$, with normalized pressures $1$ and $0$. The prescribed jump of the linear coefficient is $\nu_{ij}-(p_i-p_j)X$, constant along the edge by differentiation; equality of values fixes a constant jump of $c$ as well. These jumps telescope at every junction by the three normals summing to zero, evaluated at the common point. Closed dual walks are sums of oriented triangle boundaries on the sphere, including when the dual has parallel edges (split a walk into simple cycles and sum the faces on one side of each). Hence integration from the exterior is well-defined. Completing the square gives the displayed potentials.

Every exposed $D_i=1$ since its arc belongs to a unit circle centered at $O_i$. Across a bounded contact,
$$
     O_j-O_i=\nu_{ij},\qquad
      \nu_{ij}\cdot(X-O_i)=(1+D_i-D_j)/2.                         \tag{3}
$$
In particular the neighbors of any bounded face are distinct among its straight sides: the same normal cannot occur twice during one full rotation separated in both directions by positive corner turns. No placement of the site inside its own face is assumed.

**Minimum comparison.** If the minimum of all $D$ is attained at an interior face $i$, (3) shows that this face fits inside the regular hexagon about $O_i$ of inradius $1/2$. Indeed its six supporting half-planes have the same normals and no larger right-hand sides. Consequently $B_i\le\sqrt3/2$. This conclusion needs no global embedding theorem for the sites.

## 2. Lengths and areas

For a straight contact $ij$ rotate and translate so $O_i=(0,0)$ and $O_j=(1,0)$, and direct the contact upward. If the third face at the upper endpoint is bounded, say $k$, then $O_k=(1/2,\sqrt3/2)$: at that endpoint the outward normal of $i$ turns by $+\pi/3$. Solving (3) for the meeting point gives
$$
 \left(\frac{1+D_i-D_j}{2},\frac{1+D_i+D_j-2D_k}{2\sqrt3}\right).
$$
If the third face is the exterior, the point is $(1/2,\sqrt3/2)$, by the same outgoing normal on the unit arc. The analogous lower endpoint has the opposite sign in its height formula. Therefore the length $\ell_{ij}$ is the sum of its two **signed** contributions:
$$
    \frac{1+D_i+D_j-2D_k}{2\sqrt3}\quad(k\text{ bounded}),\qquad
    \frac{\sqrt3}{2}\quad(k\text{ exterior}).                      \tag{4}
$$
Individual contributions may be negative. At a junction with three bounded faces the three contributions sum to $\sqrt3/2$ by cyclic cancellation; at an exterior junction the one straight edge contributes that same amount. Total straight length is thus $\sqrt3(n-1)$.

Integrating the normal component of $X-O_i$ around a face gives twice its area:
$$
                2B_i=L_i^0+\sum_{j\sim i}
                         \frac{1+D_i-D_j}{2}\,\ell_{ij},           \tag{5}
$$
where $L_i^0$ is its total exterior length and the sum is over bounded contacts. The two coefficients on each shared contact add to one. With (1) and the exterior turn formula,
$$
           \sum_i B_i=\frac{\sqrt3}{2}(n-1)+\pi(1+m/6).            \tag{6}
$$

For $(d,t)=(1,1),(2,1),(2,2),(3,2)$ each run of consecutive straight sides between exterior arcs has length at most two. Every bounded neighbor is exposed because their common contact has at least one exterior endpoint. Thus at each inner endpoint all three offsets are one, the third label being another neighbor. If a contact has $u$ exterior endpoints, (4) gives its length as $(1+u)/\sqrt3$. Summing $u$ over all straight sides of this face gives $2t$, so (5) reads
$$
              B_{d,t}=(6-d-t)\pi/6+(d+2t)/(4\sqrt3).             \tag{7}
$$

## 3. The neighboring three and four calculation

Here $t=1$. List the straight contacts in order, omitting the sole exterior arc. For $d=3$ the two end neighbors are exposed. Call the middle neighbor $a$ and put $x=(D_a-1)/2$. For $d=4$ call the two middle neighbors $a,b$ in order, and also put $y=(D_b-1)/2$. If the two faces follow one another on the exterior walk, name them so that $a$ is the third face at the **inner** end of their shared seam, as shown. The middle labels need not have been assumed interior.

![Physical contacts and dual site geometry for the neighboring three and four faces](pair.svg)

*Left: the physical faces with $x=1/5$, $y=1/10$. Right: the corresponding local diagram of sites, not the physical films. In the formulas one may reverse the listed order of contacts by reflection.*

Writing the degree-three contacts as $l,a,j$ and the degree-four contacts as $i,a,b,k$, (4) yields the following rows of lengths **multiplied by** $\sqrt3$:
$$
 \begin{array}{c|ccc}
 i&2-2x&1+2x&2-2x\\ \hline
 \end{array}
 \qquad
 \begin{array}{c|cccc}
 j&2-2x&1+2x-2y&1+2y-2x&2-2y\\ \hline
 \end{array}
$$
For instance the edge $ja$ has bounded opposite labels $i,b$, giving $1+D_j+D_a-D_i-D_b=1+2x-2y$ in these units. The end lengths are shared with exposed neighbors. These rows also apply **separately** to each degree without assuming a neighboring face of the other type. In the first row positivity gives $-1/2<x<1$.

In (5) the coefficients on the two end contacts are $1/2$, and those on the middle contacts $1/2-x$ or $1/2-y$. Substitution gives
$$
 \begin{aligned}
  \sqrt3 B_{3,1}(x)&=\sqrt3\pi/3+5/4-x-x^2,\\
  \sqrt3 B_{4,1}(x,y)&=\sqrt3\pi/6+3/2-x-y-(x-y)^2 .
 \end{aligned}                                                     \tag{8}
$$
These are local formulas, including when one of the middle labels is exposed elsewhere. All quantities here use bounded **degree**, so the two physical faces in (8) have respectively four and five sides including their exterior arc.
