# A quadratic pressure identity for finite planar equilibrium networks

## 1. Statement

Take a compact finite network in the Euclidean plane. Its edges are embedded straight or circular arcs, meeting only at their endpoints, with isolated round loops also allowed. At each vertex the distinct outgoing tangent rays are in cyclic order and there are at least three of them. Allow disconnected networks, nested components and faces with holes. A face is a component of the open complement. Assign each face a label $i\in\{0,1,\ldots,N\}$; opposite sides of an edge have different labels. The unbounded face has label zero. All prescribed labels have positive finite area $A_i$, obtained by summing their faces. Label zero can have bounded parts too.

Give each edge $e$ a constant tension $w_e>0$. Let $P_i^w$ be the sum of $w_e l_e$ over edges incident with label $i$, with $l_e$ their lengths. Let $p_i$ be real pressures, $p_0=0$. Assume:

* On an edge with label $i$ to the left, label $j$ to the right, unit tangent $\tau$ and right normal $n$, we have $\tau'=-\kappa n$ in arclength and $w_e\kappa=p_i-p_j$.
* At each vertex $v$, the outgoing unit tangents $t_a$ and tensions $w_a$ satisfy $\sum_a w_a t_a=0$.

Let $B_v$ be the ordinary Euclidean area of the polygon whose successive directed edges are $w_a t_a$ in counterclockwise angular order. It closes by balance and is convex: for any one edge, the cross products of its direction with the successive remaining edges are first nonnegative and then nonpositive, with sum zero. Thus the path lies in the corresponding left half-plane. With distinct rays and positive weights there is no angular gap of size at least $\pi$, since then the rays would lie in a closed half-plane with some strictly inside.

**Quadratic virial identity.** With prescribed-label sums only,
$$
\boxed{\displaystyle
 \sum_{i=1}^N A_i p_i^2+\sum_v B_v
      =\tfrac12\sum_{i=1}^N p_i P_i^w.}
\tag{1}
$$
Equivalently,
$$
\sum_i A_i\left(p_i-\frac{P_i^w}{4A_i}\right)^2+\sum_v B_v
 =\frac1{16}\sum_i\frac{(P_i^w)^2}{A_i}. \tag{2}
$$
There is no assumption of minimizing perimeter, stability, sign of pressure, equal areas or label connectedness. These identities are different from the classical linear relation $\sum_e w_e l_e=2\sum_i p_i A_i$ obtained by dilation. For the latter, on each edge integrate $(x\cdot\tau)'=1-\kappa x\cdot n$, multiply by $w_e$ and sum. The endpoint terms cancel by balance, and the rest is the boundary flux of $p_i x$ on each label.

An additional consequence is a sharp pressure-free inequality. Write $M=\sum_{i=1}^N A_i$. The linear relation yields
$$
\sum_i A_i\left(p_i-\frac{P_i^w}{4A_i}\right)=\frac{P_0^w}{4}.
$$
Indeed $\sum_{i=1}^N P_i^w=2\sum_e w_e l_e-P_0^w$. Cauchy–Schwarz in (2) now gives
$$
16\sum_v B_v+\frac{(P_0^w)^2}{M}\le
   \sum_{i=1}^N\frac{(P_i^w)^2}{A_i}. \tag{2a}
$$
Equality holds exactly when $p_i-P_i^w/(4A_i)$ is the same for all prescribed labels. Both a single disk and the symmetric double bubble give equality. For unit tensions and trivalent junctions, each vertex polygon is an equilateral triangle of side one, so $B_v=\sqrt3/4$; in (2a) the vertex term is $4\sqrt3$ times the number $V$ of junctions. For a connected trivalent network with at least one junction, let $m$ be the number of bounded faces minus $N$. This counts extra prescribed components and bounded exterior faces. Euler gives $V=2(N+m-1)$. With all $A_i=1$, put $\rho=12^{1/4}$, $p_*=\rho/2$, $\mathcal P=\sum_e l_e$ and $D=\mathcal P-\rho N$. Then (2) gives
$$
\sum_{i=1}^N(p_i-P_i/4)^2+p_*^2(m-1)+\tfrac12 p_*P_0
 =p_*D+\tfrac1{16}\sum_{i=1}^N(P_i-2\rho)^2. \tag{3}
$$
Indeed $p_*^2=\sqrt3/2$ and $\sum_{i=1}^N P_i=2\mathcal P-P_0$. In particular (3) relates pressure errors to **squared**, not just absolute or truncated, perimeter errors. It gives no uniform bound on those errors for arbitrary stationary networks.

## 2. An affine field on each face

Write $u\times v=u_1v_2-u_2v_1$. For an oriented edge separating the left face $f$ and right face $g$, denote by $p_f,p_g$ the pressures of their labels and form
$$
 d_{fg}(x)=w_e n+(p_g-p_f)x .
$$
The derivative along the edge is zero since $n'=\kappa\tau$ and $w_e\kappa=p_f-p_g$. Use the resulting constant as the jump from $f$ to $g$ **on this edge**; reversing the crossing changes its sign. At a vertex, orient all rays away from it. The corresponding jumps sum to zero: the first terms are a fixed rotation of the balanced tensions, and the pressure differences telescope around the vertex when evaluated at that vertex.

Consequently there are vectors $c_f$, one per physical face, with $c_g-c_f=d_{fg}$ on every edge. For detail, sum the jumps along any transverse path from the unbounded face to an interior point of $f$, avoiding vertices. Around a simple closed transverse polygonal path the sum is zero by summing the vertex balances inside: a complete edge inside contributes opposite signs at its endpoints, and the signed crossings of any oriented edge count its net entry or exit, up to the same overall sign. A closed loop without vertices has net crossing zero. This also proves path independence for general paths chosen in polygonal general position by splitting closed paths into simple ones, perturbing away from the network at self-intersections as necessary. The vectors need not be the same on distinct faces of one label. No simply connected face or connected dual triangulation is required.

Define $G_f(x)=c_f-p_f x$. The jump along an edge is now
$$
 G_g-G_f=w_e n. \tag{4}
$$

## 3. Boundary areas and vertex signs

Orient all boundary walks with their own face on the left. The signed area formula gives
$$
 2\sum_{i=1}^N A_i p_i^2
   = \sum_f\int_{\partial f}G_f\times dG_f .
$$
For a bounded face the affine map has determinant $p_f^2$; inner boundaries are counted clockwise. The unbounded face has constant field because $p_0=0$. Equivalently sum the signed contributions from each oriented boundary arc; vertices of measure zero do not affect the area formula.

On an edge parametrized with $f$ to its left, adding both sides by (4) gives
$$
\begin{aligned}
 G_f\times G_f' -G_g\times G_g'
 &=-w_e(G_f\times n)'+2w_e\,G_f'\times n-w_e^2\,n\times n'\\
 &=-w_e(G_f\times n)'+w_e(p_f+p_g),
\end{aligned}
$$
since $G_f'=-p_f\tau$, $\tau\times n=-1$ and $n'=\kappa\tau$. The derivative term integrates to zero on round loops. At each endpoint use the orientation pointing away from that endpoint. Its contribution from the integrated derivative then equals
$$
 w_e G_f(v)\times n(v)=G_f(v)\times G_g(v).
$$
The orientation convention also works at a terminal endpoint, since $G_g\times G_f=-G_f\times G_g$.

As we cross the outgoing rays in **clockwise** order, each crossing goes from its left face to its right face. The successive vectors $G_f(v)$ therefore trace a polygon with edge vectors $w_e n(v)$ in clockwise order. It is a rotated, translated copy of the force polygon with the opposite traversal orientation, having signed area $-B_v$. The sum of the endpoint terms is thus $-2B_v$. Adding all edges gives
$$
2\sum_i A_i p_i^2=\sum_i p_i P_i^w-2\sum_v B_v,
$$
which proves (1). Completing squares proves (2).

[Independent stress proof and finite-perimeter extension](stress.md) · [exact examples](examples.md) · [literature and scope](sources.md).
