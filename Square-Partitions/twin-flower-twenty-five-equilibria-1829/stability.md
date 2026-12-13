# Strict stability as two exterior contacts open

We prove stability directly near the limiting picture of [the construction](geometry.md). The limiting picture itself is not asserted to be a trivalent network. Keep the two endpoints of each collapsing exterior contact **separately marked**. All other edges have positive limiting lengths. We prove that every sufficiently close embedded equilibrium with this oriented geometry is strictly stable.

## 1. The limiting form

With right normal $n=-J\tau$, normal velocity $u$, tangential velocity $w$ and signed curvature $\kappa$, the [stationary index form](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md) is
$$
 Q=\sum_e\left(\int_0^l (|u'|^2-\kappa^2 u^2)\,ds-
              \kappa[uw]_{0}^{l}\right).
 \tag{6}
$$
Indeed a linear perturbation with velocity $u n+w\tau$ gives length second derivative $\int (u'-\kappa w)^2$, from which one subtracts the pressure-weighted signed area derivative of order two, $\int\kappa(J(u n+w\tau))\cdot(u n+w\tau)'$. This gives (6); balance implies stationarity, so acceleration drops out. Compatibility takes the endpoint values of $u,w$ from the projections of one vector at each junction. We allow all compatible $H^1$ normal fields. The linearized area constraint of a bounded face is the signed sum of normal integrals $m=\int u$ along its boundary, positive on the left.

In the limit all internal edges are straight and have length $1/\sqrt3$ or $2/\sqrt3$. The eight surviving exterior arcs have curvature 1 and length $2\pi/3$. Each of the two vanishing exterior arcs has curvature tending to **1**, not zero. The normal and tangent at either endpoint tend to the same normal and tangent for that arc. Impose on each disappearing edge
$$
 m=0,\qquad u_{\rm start}=u_{\rm end},
$$
with no equality required on the two tangential velocities. Discard its integral energy but **retain** $u_{\rm start}w_{\rm start}-u_{\rm end}w_{\rm end}$ in the limiting form. Retain (6) on all other edges and all twelve area equations. We first compute this limiting form, then justify its use for positive lengths.

## 2. Exact finite calculation

For each surviving interval keep its endpoint normal values $U_0,U_1$ and integral $m$. The unique minimizer of the integral part solves $-u''-\kappa^2u=$ constant with these data. It is orthogonal to the remainder with zero endpoints and zero integral by integration by parts. This remainder has strictly positive form unless zero by the interval Dirichlet inequality ($|\kappa|l<\pi$ here). Thus no nonpositive direction is lost. For clarity the [one-interval formulas](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md#2-scalar-interval-elimination) below follow by using the free-integral linear or sine interpolant, then adding a multiple of the zero-endpoint solution of $-h''-\kappa^2h=1$.

Use coordinates $(x,y)$ meaning physical $(x,\sqrt3 y)$ for positions, normals and velocity vectors. Put $m=\sqrt3\mu$ and multiply the form by $\sqrt3$. The integral minima after scaling are
$$
 \begin{array}{ll}
 \text{straight of length }\sqrt3\,d:
 & (U_0-U_1)^2/d+4\big(\mu-d(U_0+U_1)/2\big)^2/d^3,\\[2pt]
 \text{outer arc of turn }2\pi/3:
 & -U_0^2-U_1^2-4U_0U_1+
 \displaystyle\frac{3(\mu-U_0-U_1)^2}{2-2\lambda/3},
 \end{array}
$$
where $d\in\{1/3,2/3\}$ and $\lambda=\pi/\sqrt3$. The endpoint contribution on every exterior edge including the collapsing ones is $3(U_0 W_0-U_1 W_1)$, where $W=w/\sqrt3$. For normal $(g,h)$ and velocity $(a,b)$, $U=ga+3hb$ and $W=-ha+gb$. On a collapsing edge there is no integral term. Replacing $\lambda$ by $9/5<\pi/\sqrt3$ decreases or preserves the form since the true denominator is positive. This gives a rational lower bound.

The [exact checker](check.py) rotates the construction by $+\pi/6$ so all reference coordinates are rational in this convention. Here is the assembly rule. The two reference fans have centers $(0,0)$ and $(3/2,1/2)$, and their ring vectors in order are
$$
 (1,0),\ (1/2,1/2),\ (-1/2,1/2),\ (-1,0),\ (-1/2,-1/2),\ (1/2,-1/2).
$$
Identify the two common ring positions. Each oriented triangular dual cell $(i,j,k)$ gives an inner junction at the mean of its three positions. Across a boundary edge $ij$ of that triangle make an outer vertex at $O_i+O_j-O_k$, keeping distinct boundary incidences separate even at coincident coordinates. Here $O$ denotes the corresponding reference center, also using the central position for each interior face. For the internal interface with $i$ on the left and $j$ on the right its normal is $O_j-O_i$ and the edge runs from the junction on the right of the oriented dual edge $ij$ to that on its left. For a boundary edge with one triangular cell to the left this starts at the outer vertex. The directed boundary walk joins consecutive outer vertices with the associated exposed face on its left. The two shared faces have zero outer turn and all other exposed faces have outer turn $2\pi/3$.

There are 22 marked vertices and 33 edges, hence $44+33=77$ scalar variables. Restrict the weakened matrix to the equations above by substituting one variable per independent row. On the residual matrix repeatedly split off one strictly positive diagonal entry by taking its Schur complement. The result of the [rational calculation](replay.txt) is
$$
 16\text{ independent constraints},\qquad
 58\text{ positive pivots},\qquad
 3\times3\text{ identically zero residual}.
$$
Reproduce with `python3 -IB check.py` using standard-library fractions and assertions enabled. There is no floating-point tolerance.

Thus the true limiting form on the indicated constraint space is nonnegative with nullity at most three. For a sequence of actual equilibria approaching the limit, the three independent rigid velocities persist as limiting data and have zero limiting form: their derivatives along edges are uniformly bounded and their discarded shrinking integral terms vanish. The rigid data are independent on the noncoincident vertices. Hence the kernel of the true limiting form is precisely these rigid data, with all the marked velocities accounted for.

## 3. Passage from actual equilibria

For a contradiction, suppose there were equilibria tending to the reference limit with a nonrigid area-kernel field satisfying $Q\le0$. Subtract a rigid field by orthogonal projection in the Euclidean space of the 22 vertex velocities. This preserves the area equations and $Q$, since rigid fields are in the radical of the stationary Hessian by invariance. Normalize the residual field to
$$
 \sum_v |V_v|^2+\sum_e\int_e |u'|^2=1 .
$$
This quantity cannot vanish on a nonzero field. It also bounds all normal values uniformly since lengths are bounded and $|u(s)|\le |V_{\rm start}|+\sqrt l\,\|u'\|_2$.

Pass to a subsequence of vertex velocities. On intervals with positive limiting lengths, rescale linearly to these lengths and take weak $H^1$ and uniform limits. On each shrinking interval the normal endpoint difference tends to zero by $\sqrt l\,\|u'\|_2$ and the normal integral tends to zero. The limiting area constraints and the two additional equalities per shrinking edge follow. All endpoint terms converge, **including those on the shrinking arcs**. The zeroth-order integral terms converge and vanish on shrinking edges by bounded curvature and normal velocities. Derivative-square integrals are lower semicontinuous and nonnegative on the shrinking edges. Thus the limiting constrained data have limiting form at most zero.

By §2 they are rigid, hence zero by passage of vertex orthogonality to the limit. All the endpoint and zeroth-order terms of the original fields now tend to zero. The condition $Q\le0$ forces the entire sum of derivative-square integrals to go to zero as well. This contradicts the normalization. Thus strict stability holds throughout a sufficiently small neighborhood of the limiting data among actual equilibria.
