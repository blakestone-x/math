# Local shape coordinates and the exact rank

We finish the [theorem](theorem.md). All neighborhoods here are at a fixed member with $0<x<1$; we exclude changes of topology and collapse of edges.

## 1. Which variations?

Consider the local finite-dimensional space of labelled junction positions and circular or straight edges between them, **without** fixing angles or curvatures. The vertices are distinct; each of the 18 edges has turn strictly between $-\pi$ and $\pi$. One may therefore use the two coordinates of each vertex and one signed curvature per edge. For nearby endpoints separated by a chord $d$, the small arc is analytic in signed curvature $\kappa$, with length $2\arcsin(\kappa d/2)/\kappa$ interpreted continuously at zero. Here $d$ denotes chord length. Its signed cap area is also analytic, namely
$$
 \frac{\theta-\sin\theta}{2\kappa^2},\qquad
 \theta=2\arcsin(\kappa d/2).
$$
This area has positive curvature derivative, including $d^3/12$ at zero: away from zero use monotonicity of $(\beta-\sin\beta\cos\beta)/\sin^2\beta$ with $\beta=\theta/2$, whose derivative is $2(\sin\beta-\beta\cos\beta)/\sin^3\beta>0$. Thus these parameters are locally equivalent to the signed cap coordinates in Morgan's §1.1. Embeddedness persists in a sufficiently small neighborhood by compactness away from the vertices and separation of the outgoing sectors at each vertex.

A local rigid-motion slice can fix one vertex and the direction to a second vertex. Labelling removes discrete choices; a finite identification of labels would not identify the different central areas in this family. The resulting chart has $24+18-3=39$ coordinates. Its tangent vectors give compatible fields in [the stability proof](stability.md). There are no extra parametrization directions: a zero normal velocity implies zero motion of the vertices and zero variation of each cap area, hence zero chart velocity. The same holds modulo rigid motions on the slice.

The area map $\mathcal A$ has rank seven: varying each outer cap at fixed vertices transfers area independently from the exterior to its petal, and varying one central cap transfers area between the center and one petal. Consequently its area levels are smooth, and every chart velocity with zero area derivative is realized by a path of exactly fixed individual areas. The positivity proved on all compatible normal fields therefore gives positive definite fixed-area second variation on the slice. It also covers smooth deformations not preserving circularity.

## 2. The area branch and the pressures

Use coordinates $(A,z)$ with $A=\mathcal A$ and $z$ the remaining chart coordinates. Perimeter is a smooth function $P(A,z)$. Equilibria are exactly the critical points $P_z=0$ here. For clarity, stationarity for all velocities implies this restricted stationarity. Conversely at a restricted critical point write $p=P_A$; then $P-p\cdot\mathcal A$ is stationary in the chart (with $p$ held fixed), also before rigid slicing by invariance. Testing one cap at a time and using the length and area first variations gives its signed curvature as the adjacent pressure difference. The only remaining first-variation terms are the endpoint forces, and arbitrary vertex motion forces the outgoing tangents to balance. Hence the cluster is in equilibrium and $p$ is the geometric pressure vector, exterior zero.

By fixed-area positive definiteness $P_{zz}$ is positive definite at the member. The implicit function theorem gives a unique local smooth graph $z=z(A)$ of equilibria and the corresponding critical perimeter
$$
 \mathcal P(A)=P(A,z(A)),\qquad \nabla\mathcal P(A)=p(A).
$$
In particular the pressure derivative is symmetric. At the point, the Hessian of $P-p\cdot\mathcal A$ is congruent to the direct sum of $P_{zz}$ and
$$
 Dp=P_{AA}-P_{Az}P_{zz}^{-1}P_{zA}
$$
by block elimination. We now compute the inertia of that full Lagrangian Hessian.

## 3. Inertia before imposing areas

Return to [equations (1)–(6)](stability.md) **without** imposing the area constraints (4). For arbitrary vertex velocities, the free-integral minimizing interpolants are chart velocities: move the vertices and keep the signed curvatures constant on the small-arc branches. Indeed under $V=u n+w\tau$, the tangent rotates at signed rate $-(u'-\kappa w)$ and the arclength element has relative rate $\kappa u+w'$. Differentiating turning per unit length gives $\dot\kappa=-u''-\kappa^2u$ at a constant-curvature edge, so the normal velocities are exactly the unique free-integral solutions in §2. The remaining chart variations have zero endpoint velocities, are orthogonal to these solutions in the edge form by integration by parts, and have strictly positive form unless trivial. Thus all negative and radical dimensions before rigid slicing are those of (6), now unconstrained.

* At mode 0, (6) equals $-3|A|^2+|b-xB|^2/(x(1-x))$ with the inner radial coefficient $a$ free. There is one negative and there are two radical dimensions.
* For $k=1,2,3$ the variables $y,z$ of §3 of the stability proof are independent of $A,T$. Their contribution is positive definite, so only $H$ matters. At $k=1$ this matrix is $-\frac32\left(\begin{smallmatrix}1&-1\\-1&1\end{smallmatrix}\right)$, with one negative and one radical direction. At $k=2,3$, $\det H=3-12v<0$, giving one negative and no radical directions each.

Counting mode 1 and mode 2 with their conjugates gives six negative and four radical dimensions over the reals. Three of the latter are rigid: invariance at a critical point makes infinitesimal rigid motions orthogonal in the Hessian to **all** velocities. Thus on the slice the full Hessian has six negative and one radical dimension. Because $P_{zz}$ is positive definite, the seven-dimensional $Dp$ has these same negative and radical dimensions and no positive direction. Its one-dimensional kernel is tangent to the explicit constant-pressure family in area coordinates, hence has the asserted span.

This calculation concerns a *local equilibrium branch*. Even the noninjectivity conclusion itself needs only the displayed constant-pressure family and constrained strict positivity; it does not require the inertia computation.
