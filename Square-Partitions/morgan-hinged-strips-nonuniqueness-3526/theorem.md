# Two strictly stable planar bubble clusters with the same areas, pressures and combinatorial type

**A hinged counterexample to Morgan's Conjecture 1.5**  
17 December 2026

## Abstract

Two rigid strips of bubbles can roll at a pair of contacts. One degree of freedom survives at fixed pressures, but moving it changes the enclosed area to first order. Two different hinge angles attain the same area. An exact constrained Hessian certificate, followed by a perturbation of all fourteen annular radii, makes this into nonuniqueness on an open set of fifteen independently prescribed bubble areas, even when all areas are distinct. The two equilibria have positive second variation for fixed areas modulo rigid motions. Their common pressure vector has rank fourteen as a function of the fifteen areas on each branch. No global minimality is asserted.

## 1. The question and the result

Use unit tensions in the free plane, count each interface once in the length $P$, and set the exterior pressure to zero. Write $V$ for the vector of bounded face areas. We use [Morgan, §§1.1–1.6][M]: a connected network of circular arcs or straight segments, connected bounded chambers, triple vertices at $120^\circ$ and signed curvatures given by consistent pressure differences. With normal from label $a$ to label $b$ the curvature is $\Pi_a-\Pi_b$, positive on the outward normal of a disk. Morgan's Conjecture 1.5 reads:

> An equilibrium of positive second variation is unique for given area vector and given combinatorial type.

**Theorem.** There are a single labeled planar type with fifteen bounded faces and a nonempty open set $U\subset(0,\infty)^{15}$ of pairwise-distinct area data with the following properties.

* Each $x\in U$ has at least two equilibria of this type with $V=x$, inequivalent even under all Euclidean isometries and relabelings. On both, the second variation at fixed areas is positive modulo infinitesimal rigid motions. This holds for the entire compatible space of normal velocities, not just deformations through circular arcs.
* Both equilibria depend real-analytically on $x$. They have the **same labeled pressures** and the same length. On each branch the map from areas to pressures has rank fourteen everywhere. The central pressure is zero and, locally, changing just the central area changes neither pressures nor length.
* The equilibria are isolated at fixed areas in the quotient of this type, even among equilibria without a stability condition. In particular the fixed-area fibers here are disconnected both for all equilibria and for those with nonnegative second variation. Each example is also a strict local minimum modulo motions among arbitrary nearby labeled finite-perimeter partitions with the prescribed areas.

Thus neither the conjecture nor the proposed possibility of pressure coordinates in [Morgan, p. 3][M3] holds in general. The construction does not settle connectedness with areas free, or give distinct **global** minimizers.

A numerical optimization is not an input. The two reference configurations correspond under a reflection **with a permutation**. The key is to show that the *labeled* area images overlap on a whole neighborhood, then break the permutation while retaining two different configurations.

## 2. Two strips and two gaps

Let $J(x,y)=(-y,x)$, and let $[u,v]=Ju\cdot v$. Use cyclic indices modulo eight. The annular labels are $P_i$ for $0\le i\le7$ and $B_i$ for $i\in I=\{0,1,2,4,5,6\}$. The same letters denote their circle centers. Their reference radii are $1$ and $2$ respectively, and their pressures are reciprocal radii. In addition there are the central face $H$ and the exterior $O$, both of pressure zero. Indices $3,7$ are the gaps.

Set
$$
 d=\frac{\sqrt3}{2},\quad w=\frac{\sqrt{11}}2,\quad
 s=\frac{\sqrt{11}-\sqrt2}{6},\quad c=\frac{1+\sqrt{22}}6,\quad
 C=c^2-s^2,\quad S=2cs.
$$
Thus $c^2+s^2=1$, $c+2ws=2$, $wc-s/2=\sqrt2$. For the first reference use
$$
 e_0=(C,-S),\qquad e_1=(1,0),\qquad e_2=(C,S),\qquad
 e_3=g_+=(-25,312)/313,\qquad e_{i+4}=-e_i\quad (0\le i<4).
$$
All are unit vectors. Put
$$
 P_0=0,\qquad P_{i+1}=P_i+e_i,\qquad
 M_i=P_i+\tfrac12e_i,\qquad B_i=M_i-wJe_i\quad(i\in I).
$$
Here $M_i$ is defined also in the gaps. With $D=1+2C$, we have $P_3=(D,0)$, $P_4=(D,0)+g_+$, $P_7=g_+$. Each $B_i$ has distance $\sqrt3$ to both $P_i,P_{i+1}$. Call $r=1,2,5,6$ internal, $r=0,4$ starts and $r=3,7$ ends. For internal $r$ put
$$
 L_r=(B_r-B_{r-1})/2,\qquad N_r=(B_r+B_{r-1})/2.
$$
Then $L_r$ is unit and $P_r=N_r+\sqrt2 JL_r$: in axes along and perpendicular to the bisector of the two directed links, the links are $(c,-s),(c,s)$, so the base length is $c+2ws$ and the signed height is $wc-s/2$.

The centers in each strip (indices 0 through 3, or 4 through 7) form a chain of five nondegenerate triangles, successively sharing full sides:
$$
 (P_i,P_{i+1},B_i)\quad (i\in I),\qquad
 (B_{r-1},B_r,P_r)\quad (r\text{ internal}),
$$
interleaved in index order within that strip. The two gap links complete the circuit.

### Vertices

There are 28 vertices. For all $i$ take
$$
 A_i=M_i+dJe_i,\qquad
 U_i=M_i+
 \begin{cases}
 (w-\sqrt3)Je_i&i\in I,\\
 -dJe_i&i=3,7.
 \end{cases}
$$
For internal $r$ take
$$
 V_r=N_r+(2\sqrt2-\sqrt3)JL_r,\qquad W_r=N_r-\sqrt3 JL_r.
$$
At a start use $(j,\sigma)=(r,-1)$ and at an end $(j,\sigma)=(r-1,1)$ to put
$$
 V_r=P_r+\frac{\sigma}{\sqrt3}J(B_j-P_r).
$$
Write $Z_r=W_r$ internally and $Z_r=V_r$ at the terminals.

### Edges and equilibrium

For any positive-radius label $T$ write
$$
 F_T(X)=\frac{|X-T|^2-r_T^2}{2r_T},\qquad F_H=F_O=0.
$$
These are local interface formulas, **not** a global lower-envelope assertion. Adjacent positive-radius centers satisfy
$$
 |T-T'|^2=r_T^2+r_{T'}^2-r_Tr_{T'}. \tag{1}
$$
Consequently on $F_a=F_b$ the vector $\nu=\nabla(F_a-F_b)$ has norm one, by expansion; this holds also against a zero face. Its derivative in the plane is $(\Pi_a-\Pi_b)\mathrm{Id}$. Thus with $K=\Pi_a-\Pi_b\ge0$ it is a radial unit normal on a circle of radius $1/K$ if $K>0$, constant on a line if $K=0$.

Take the edges below on these loci with tangent $\tau=\epsilon J\nu$. The left face is $a$ for $\epsilon=+1$ and $b$ for $\epsilon=-1$. Each circular edge follows the indicated orientation once from its start to its end, with turn of magnitude less than $2\pi$; do not automatically take a minor arc.

| indices | directed edge | $(a,b)$ | $\epsilon$ | $K$ | circle center |
|---|---|---|---:|---:|---|
| all $i$ | $A_{i-1}\to A_i$ | $(P_i,H)$ | $-1$ | $1$ | $P_i$ |
| all $i$ | $A_i\to U_i$ | $(P_i,P_{i+1})$ | $-1$ | $0$ | line |
| $i\in I$ | $V_i\to U_i$ | $(P_i,B_i)$ | $+1$ | $1/2$ | $2P_i-B_i$ |
| $i\in I$ | $U_i\to V_{i+1}$ | $(P_{i+1},B_i)$ | $+1$ | $1/2$ | $2P_{i+1}-B_i$ |
| $i\in I$ | $Z_i\to Z_{i+1}$ | $(B_i,O)$ | $+1$ | $1/2$ | $B_i$ |
| starts $r$ | $U_{r-1}\to V_r$ | $(P_r,O)$ | $+1$ | $1$ | $P_r$ |
| ends $r$ | $V_r\to U_r$ | $(P_r,O)$ | $+1$ | $1$ | $P_r$ |
| internal $r$ | $V_r\to W_r$ | $(B_{r-1},B_r)$ | $-1$ | $0$ | line |

All equalities at the vertices are exact. At $A_i$ and gap $U_i$ the two incident $P$ circles meet at value zero. At a braced $U_i$, putting $u=w-\sqrt3$, the common value is
$$
 (u^2-3/4)/2=((u+w)^2-4)/4.
$$
At internal $V_r$ put $y=2\sqrt2-\sqrt3$ and use
$$
 (y^2-3)/4=((y-\sqrt2)^2-1)/2.
$$
At $W_r$ the two radius-two circles meet at value zero. Terminal $V_r$ has distances 1 and 2 from its indicated centers by orthogonality. For the two straight rows the directed displacement is a positive multiple of $-Je_i$ or $-JL_r$ respectively, as required. At each triple the directed outward rays are $J$ applied to the gradients of successive left-minus-right label differences. These gradients telescope, and their unit lengths give the $120^\circ$ condition. The order and the global embedding are certified next.

## 3. Embedding and the reference certificate

For a circular edge from $p$ to $q$ with center $T$ let $a_0=|q-p|$, $f=K(p-T)$, $g=K(q-T)$. If its signed turn is $2\epsilon\phi$ with $0<\phi<\pi$, then
$$
 h=\sin\phi=K a_0/2,\qquad k=\cos\phi=\epsilon[f,g]/(2h).
$$
The signed area between arc and chord is
$$
 b=\epsilon(\phi-hk)/K^2,
$$
zero for a straight edge. The Green integral along an edge is $[p,q]/2+b$. Assign this to the left label and its negative to the right one.

The exact [checker](verify.py) verifies the following assertions at $g_+$.

1. At each vertex the three outgoing rays give three distinct left labels, the same set on the right, and the next ray with right label equal to the current left label has positive determinant with the current ray, in that order. Together with the triple identity above this gives the prescribed sectors.
2. All distinct edges are disjoint except at common endpoints. In detail, the middle radial normal is $kf+\epsilon hJf$; normalize its sums with each end normal to get the two quarter normals. Each of the four successive subarcs is shorter than a quadrant. For successive normals $u,v$ the endpoints and the tangent intersection
$$
 T+\frac{u+v}{K(1+u\cdot v)}
$$
form a closed triangle containing that entire subarc, by the two tangent supports and the chord line. Use a segment for a straight edge. For every pair of such pieces on distinct edges the checker either separates their containing polygons strictly along an axis (coordinate or edge normal), or, at a literally shared endpoint, finds a line through that endpoint strictly separating all their other vertices. The latter normal is a sum of unit rays from the endpoint to the other vertices of one polygon and the negatives of those of the other. All 8,466 tests pass. Each individual edge is simple by construction.
3. The summed signed areas are positive for the fifteen proposed finite labels and negative for the exterior.

To see why these are actual face areas, the connected embedded graph has 28 vertices and 42 edges, hence 16 faces. Following its sectors keeps the label of a face constant; in a connected planar embedding each face has one boundary walk. All 16 labels occur, so there is exactly one face for each. No face repeats a vertex since there is only one sector per participating label at any vertex. The sign check puts the unbounded face at $O$. This proves the required type and orientations. In particular the fifteen positive areas computed here are exact geometric data, not targets rounded from a simulation.

## 4. A complete constrained second-variation test

### The finite coordinates

Use the vertex positions and the signed areas $b$ of the circular segments as in [Morgan, §1.1][M1]. At fixed chord $a_0$, the signed half-turn $t=\epsilon\phi$ is an analytic coordinate equivalent to $b$:
$$
 b=\frac{a_0^2(t-\sin t\cos t)}{4\sin^2t},\qquad
 \ell=\frac{a_0 t}{\sin t},\qquad
 b_t=\frac{a_0^2(1-t\cot t)}{2\sin^2t}>0.
$$
Here $|t|<\pi$, with removable limits $b=0,\ \ell=a_0,\ b_t=a_0^2/6$ at a straight edge. Positivity follows from $(\sin t-t\cos t)'=t\sin t$. The area differential has full rank 15 already in the segment variables by the incidence matrix of the connected dual graph with its exterior row deleted.

For a velocity $Y_p$ at each vertex, the first variations of $[p,q]/2+b$ sum to zero on every face exactly when the areas are fixed to first order (the exterior sum then vanishes automatically). Since face boundaries span the cycle space of a connected planar graph, these variations are precisely the differences of a vertex potential $\psi$. Equivalently set
$$
 \begin{split}
 u&=(q-p)/a_0,\qquad
 \delta a=u\cdot(Y_q-Y_p),\qquad \delta s=Ju\cdot(Y_q-Y_p),\\
 \delta b&=\psi_q-\psi_p-\tfrac12([Y_p,q]+[p,Y_q]).
 \end{split}\tag{2}
$$
Use the gauges
$$
 Y_{V_0}=0,\quad (Y_{V_3})_y=0,\quad \psi_{V_0}=0.
$$
The vector $V_3-V_0$ is nonzero horizontal by §2. The first two conditions remove precisely translation and rotation; the last removes the additive constant. There are $56-3+28-1=80$ free coordinates, with no symmetry restrictions.

### The quadratic form

Let $Q$ be the Hessian of $P-\Pi\cdot V$ at this equilibrium, with pressures held fixed. This Lagrangian is stationary without the area constraints by the curvature equation on each edge and force balance at its endpoints. For a circular edge add the following to $Q$ on the coordinates (2):
$$
 \frac{k}{a_0}(\delta s)^2+
 \frac{K h(\phi-hk)(\delta a)^2-2\epsilon K^2h^2\delta a\,\delta b+K^3 k(\delta b)^2}
 {2(h-\phi k)}
 -\epsilon K[Y_p,Y_q]. \tag{3}
$$
For a straight edge add
$$
 (\delta s)^2/a_0+12(\delta b)^2/a_0^3. \tag{4}
$$
Indeed, differentiating $\ell$ as a function of $(a_0,b)$ gives $\ell_{a_0}=\cos t,\ \ell_b=2\sin t/a_0$. In the second differentiation use $t_b=1/b_t$, $t_{a_0}=-2b/(a_0 b_t)$ and the chord second derivative $(\delta s)^2/a_0$. This yields the first two terms of (3) and the straight limit (4). The area term $-\epsilon K([p,q]/2+b)$ supplies the last determinant in (3), as $b$ is an independent affine coordinate.

### The exact lower matrix

The symmetric matrix $G$ of (3)–(4) in this gauge satisfies
$$
 G>10^{-8}\mathrm{Id}. \tag{5}
$$
The stated number concerns this coordinate norm only. Here is the full certification method, shared with §3. Run [verify.py](verify.py) in standard Python 3.9 or newer without optimization: `python3 verify.py`. Compare [replay.txt](replay.txt). No solver, floating-point operation or external input is required.

* Box endpoints are integers in units $1/M$, $M=10^{26}$. Products and positive reciprocals round outwards by integer division, and positive square roots by integer square root with the upper endpoint increased by one unit. The sole transcendental calculation uses
$$
 \phi=4\arctan\!\left(\frac{h}{1+k+\sqrt{2+2k}}\right).
$$
The argument is checked in $(0,1/2)$, so 48 and 49 terms of the alternating series bound the value. This also verifies $2\phi<4$ on all circular edges, a bound used below.
* Assemble (2) as sparse linear forms. Each product contributes the symmetrized outer product to the interval matrix. If $l_{ij},u_{ij}$ are the resulting integer bounds on $MG_{ij}$ and $w_i=\sum_j(u_{ij}-l_{ij})$, then
$$
 MG\succeq (l_{ij})-\operatorname{diag}(w_i).
$$
Indeed symmetry and $2|x_ix_j|\le x_i^2+x_j^2$ bound the possible loss. The largest $w_i$ is $601206748811488$.
* Subtract a further $M/10^8$ on each diagonal and test this **integer** lower matrix by fraction-free elimination. At stage $i$, with pivot $p_i$ and previous pivot $p_{i-1}$ (initially 1), update the trailing entries to $(p_i L_{jk}-L_{ij}L_{ik})/p_{i-1}$ using symmetry. These are the bordered minors by the determinant identity for adjoining two rows and columns (equivalently the Schur complement identity). With no exchanges the pivots are the successive leading principal minors. All divisions are checked exact and all 80 pivots positive. The final minor modulo $1000000007$ is $935106182$, a replay check only. Sylvester's criterion proves (5).

### Why no other velocity can destabilize it

Take compatible edgewise $H^1$ normal velocities: at every vertex the incident traces must be normal projections of one common velocity, which is then unique. Impose zero first derivatives of all fifteen areas. Match the vertex velocities by circular-arc variations and choose each segment variation to match the actual derivative of the edge Green integral. This is possible by the signed segment coordinate, and gives (2) after gauging. The residual normal field $f$ is zero at the ends of each edge and has zero integral there: for fixed endpoints the Green-integral variation is the signed integral of the normal field.

For clarity, the edge interior Hessian on normal fields is the Jacobi form
$$
 \int (f'g'-K^2 fg)\,ds.
$$
For a normal graph $X+u\nu$ the length density is $\sqrt{(1+Ku)^2+(u')^2}$ and the area term, with pressure jump included, has increment $K(u+Ku^2/2)$ per unit arclength for fixed ends. For a mixed term with one zero-end field, differentiate the first variation against a normal test supported in the interior: the curvature derivative is $-g''-K^2g$ (differentiate the graph tangent, normalizing its length; tangential motion differentiates the constant curvature to zero). The test may then range over $H^1_0$ by density; the bilinear form obtained by twice differentiating on smooth variations at the regular reference is continuous in the first-order Sobolev norms, since the edge integrands involve just positions and first derivatives, with bounded coefficients after differentiation there. There are no moving-endpoint terms with that interior test. These formulas are unaffected by edge reparametrization since the total Lagrangian is stationary.

For the circular interpolation $g$, the curvature derivative is constant on each edge. Hence the residual is orthogonal to it for this form. On the residual alone, periodic Wirtinger on $[0,\ell]$ (equal end values and zero mean) gives
$$
 \int |f'|^2\,ds\ge (2\pi/\ell)^2\int |f|^2\,ds.
$$
Since $K\ell<2\pi$ even on major arcs, every nonzero residual costs strictly positive energy. Infinitesimal rigid motions lie in the Hessian kernel by invariance and stationarity. With (5) this proves strict constrained positivity modulo exactly those motions. It persists for nearby equilibria of this type by continuity of the gauged finite form, including at straight edges, and the strict turn bound for the residual.

## 5. Two reference angles and fifteen independent parameters

Replace $g_+$ by $g_-=(25,312)/313$ throughout §2 for the second reference. The reflection $(x,y)\mapsto(D-x,y)$ takes the first drawing to the second with indices $P_i\mapsto P_{3-i}$ and $B_i\mapsto B_{2-i}$ modulo eight, fixing $H,O$ as labels. In fact it reverses the two strip orders, interchanges the gaps and reverses the traversal of corresponding boundary curves, as is also seen by substituting in the vertex formulas ($J$ anticommutes with the linear reflection). Thus the second drawing is embedded and has the same positivity certificate after relabeling and reflection. This alone would **not** yield a counterexample. The prescribed, unpermuted labels of the two drawings have the same planar incidence and cyclic orders by the edge table: for each outward ray the next in counterclockwise order is determined by the adjacent labels. The same exterior is marked.

Write $\rho$ for the vector of fourteen positive annular radii varied independently near their reference values $\rho_*$. Keep the central and exterior pressures zero. All new positive pressures are $1/r_T$. At each of the two references make the following analytic construction.

1. Prescribe all center link lengths by (1). In each strip begin with one triangle and successively attach the next along the shared side, choosing the side of that line from the reference. Nondegeneracy makes this analytic and unique up to direct motion locally. Let the lengths of the two end-to-end chords be $D_1,D_2$ and normalize $P_0=0,\ P_3=(D_1,0)$. Use $\ell_3,\ell_7$ for the gap center distances from (1).
2. As the fifteenth parameter take $\theta$ near the direction of the chosen $g_\pm$. Set
$$
 P_4=P_3+\ell_3(\cos\theta,\sin\theta),\qquad
 |P_7-P_4|=D_2,\qquad |P_7|=\ell_7.
$$
The latter two equations determine $P_7$ near the reference transversely: at either reference the two radius vectors are $(-D,0)$ and $g_\pm$, not parallel. Place the second strip by its ordered chord from $P_4$ to $P_7$. There are no other link constraints.
3. Continue each triple vertex using its two independent equations of equal $F$ values. Their gradients are transverse by the unit differences and the $120^\circ$ relation. Continue the same arc between each pair of vertices. This is analytic even at the initially straight walls: the nearby zero locus is an analytic normal graph over an extended straight segment there, since its normal derivative is nonzero. On the other edges use the same side and turn choice as at the reference. By compactness, separation off the vertices and transversality at them, the embedding and all face assignments persist. The same local potential identities give exact equilibrium.

**Independence modulo motions.** Suppose a parameter derivative of this family agrees on normal velocities with an infinitesimal rigid motion. Subtract that motion. Then all curvature derivatives vanish, by the constant-curvature variation formula in §4. The connected dual and the normalization at $O$ force every pressure derivative to vanish, hence every radius derivative is zero. Moreover the exposed arcs against $H$ recover all the centers $P_i$. Infinitesimally, after subtracting the motion, a circle with unchanged radius and zero normal derivative on a nontrivial arc has zero center derivative: project the center derivative on two nonparallel normals. So before subtraction the derivatives of these centers follow the same rigid motion. The normalization of $P_0,P_3$ kills the translation and rotation, since $D_1$ is fixed to first order. The derivative of $P_4-P_3$ now forces $\dot\theta=0$. This proves independence for all fifteen parameters.

## 6. Common areas without permuting labels

First fix a nearby radius vector $\rho$, identical for the two realizations, and allow either nearby hinge angle. We show that the fourteen annular areas form **one and the same function** $G_0(\rho)$, independent of the angle even across the two angle neighborhoods.

In direct-motion frames fixed in the respective strips, all edges of the six $B_i$ cells and the four internal $P_r$ cells are fixed. For a terminal $P_r$ the only moving boundary consists of its wall at the gap and the two exposed circular arcs, against $H$ and $O$, connecting the ends of that wall to the rest of the strip. The two gap vertices are the intersections of the radius circles of the two gap centers, since the third potential is zero in each case. They are distinguished by the side of the directed gap line, as at $A_i,U_i$ of §2. Thus the entire gap wall, including both endpoints, simply rotates about $P_r$ when the gap direction changes in this strip frame. The selected wall is the same under rotation on the two branches: at $\rho_*$ it is the straight segment, and for nearby radii it is the unique continuation of that segment between those two intersections. This comparison uses no symmetry of the perturbed strips.

There is no extra full turn in comparing the two exposed arcs. Indeed, at $\rho_*$ the change in gap direction between the references in either strip frame is $4\arctan(1/25)<0.17$ in absolute value. By continuity take it less than $1/4$ between any two realizations being compared. Each exposed arc against a zero face traversed with $P_r$ on the left has a positive angular increment about $P_r$, less than 4 at either reference by §4 and reflection. Shrink the neighborhoods to keep each below 5. If the gap rotation is $\delta$, then one angular increment changes by $\delta$ and the other by $-\delta$, initially modulo $2\pi$ because one moving endpoint begins and the other ends an exposed arc. But $2\pi-1/4>5$, so these are the actual differences. Their sum is unchanged.

Integrate $\frac12[X-P_r,dX]$ along the positively oriented boundary of this terminal cell. The nonmoving parts are unchanged, the gap wall integral is rotation invariant and the two exposed portions together contribute $r_{P_r}^2/2$ times their unchanged angular sum. This proves the assertion for every annular label. At the two references the area of $H$ also agrees exactly by reflection. In particular their complete ordered area vectors, *without any permutation*, are one and the same point $x_*$ of the positive orthant.

## 7. Overlap, loss of pressure coordinates and inequivalence

At either reference the analytic parameter-to-area map now has the form
$$
 (\rho,\theta)\longmapsto (G_0(\rho), A_H^\pm(\rho,\theta)).
$$
Its differential is invertible. In fact for any parameter velocity $u$, let $Y$ be the induced cluster velocity and $\dot\Pi$ the pressure derivative. Differentiating stationarity in the full finite chart of §4 gives
$$
 Q(Y,Z)=\dot\Pi\cdot DV[Z]
$$
for every test velocity $Z$, with $Q$ denoting also the bilinear Hessian. If $DV[Y]=0$, take $Z=Y$. Strict positivity implies that $Y$ is infinitesimally rigid. Independence in §5 gives $u=0$, as required. This argument does not assume in advance that the hinge changes the area.

It follows that $DG_0$ is invertible and both central angle derivatives are nonzero. By the analytic inverse function theorem, the two area images contain open neighborhoods of the **same exact interior point** $x_*$. Restrict to a common product neighborhood and a common local inverse of $G_0$. For the same prescribed annular areas the two branches then have identical radii, independent of the prescribed central area. Their pressure vectors are identical and their differentials with respect to all areas have rank exactly fourteen, by the invertible annular block and the reciprocal formula. Varying just the central area gives actual nonconstant paths at fixed pressures. The common length follows from the dilation identity $P=2\Pi\cdot V$ obtained by differentiating the stationary Lagrangian under uniform scaling.

For completeness, each branch is the whole local equilibrium manifold in the given labeled type modulo direct motions, not merely a parametrized subset of it. Fix a rigid gauge in the vertex and segment chart. For stationarity and the area equations, the linearization in chart variables and multipliers is the bordered system
$$
 \begin{pmatrix} Q & -DV^\top \\ DV & 0 \end{pmatrix}.
$$
Its kernel is zero by testing the first row on the chart velocity and then using the full area rank. The implicit function theorem proves the assertion, in agreement with [Morgan, Theorem 1.4][M]. At fixed areas the two equilibrium orbits are therefore isolated even without imposing a Hessian sign.

Finally the scalar
$$
 (P_3-P_0)\cdot(P_4-P_3)
$$
is negative at $g_+$ and positive at $g_-$. These strict signs persist on a smaller common area neighborhood. Delete the finitely many hyperplanes on which two of the fifteen areas agree. A nonempty open set $U$ remains. Any congruence even allowing relabeling must now match each bounded face to its namesake by area. The ordered $P_i$ are intrinsic, being the centers of the supporting circles along $H$. The displayed dot product is invariant even under reflections with these labels fixed. Its opposite signs exclude congruence. Allowing the finite reflection and combinatorial identifications does not destroy isolation in the quotient. Distinct isolated points give disconnection of the fixed-area fibers in §1.

The final local-minimum assertion follows separately from the [finite planar network principle, §2][B]. Each reference has a connected compact finite embedded network with distinct edge endpoints, smooth circular edges or segments, triple angles $120^\circ$, a distinct label on each bounded face, distinct adjacent labels, the requisite pressures and the full constrained positivity proved above. Thus, shrinking the common neighborhood as needed, for each branch $E(x)$ one has a local bound
$$
 P(F)-P(E(x))\ge \eta\,\inf_{g\in SE(2)}d(F,gE(x))^2,\qquad
 d(F,E)=\tfrac12\sum_{\text{all labels }i}|F_i\triangle E_i|
$$
with $\eta>0$ for nearby labeled finite-perimeter partitions of the same areas. This last step is not needed for the counterexample or the pressure-rank conclusion.

## 8. Comparison and scope

The ring mechanism is classical. [Weaire, Cox and Graner][WCG] gave nonuniqueness for stable two-dimensional rings, and [Cox, Vaz and Weaire][CVW] discuss their rolling freedom. [Morgan, Remark 1.6][M] explicitly separates such nonnegative-second-variation examples from Conjecture 1.5. In a floppy ring, directions of motion can survive at fixed areas; here two triangulated strips leave only one rolling parameter at fixed pressures, removed infinitesimally by the last area constraint, but not removed globally. The strict Hessian check matters: one cannot infer positivity merely by counting the linkage coordinates.

A literature check on 17 December 2026 for Morgan's statement, pressure parametrization, ring and cavity equilibria, and uniqueness at prescribed bubble areas and topology did not identify a prior proof of the specific strict two-branch theorem above. This is not a priority claim. No assertion about the smallest possible number of faces, the number of additional equilibria, or global optimality is made.

* [M] F. Morgan, *The Space of Planar Soap Bubble Clusters*, [arXiv:1605.07423v1][M1], §§1.1–1.6, pp. 1–3.
* [WCG] D. Weaire, S. J. Cox and F. Graner, [*Uniqueness, stability and Hessian eigenvalues for two-dimensional bubble clusters*][WCG], Eur. Phys. J. E **7** (2002), 123–127.
* [CVW] S. J. Cox, M. F. Vaz and D. Weaire, [*Topological changes in a two-dimensional foam cluster*][CVW], Eur. Phys. J. E **11** (2003), 29–35.
* [B] [*An open saddle of negative-pressure local minimizers*, §2][B], pinned network lemma (for the additional finite-perimeter conclusion only).

[M1]: https://arxiv.org/pdf/1605.07423v1#page=1
[M]: https://arxiv.org/pdf/1605.07423v1#page=2
[M3]: https://arxiv.org/pdf/1605.07423v1#page=3
[WCG]: https://doi.org/10.1140/epje/i200101168
[CVW]: https://users.aber.ac.uk/sxc/WORK/epje02152.pdf#page=1
[B]: https://github.com/blakestone-x/math/blob/b858ad7d76349e0ed1f775fc2b634861d1e7a1e3/Square-Partitions/negative-pressure-open-stability-saddle-3522/theorem.md
