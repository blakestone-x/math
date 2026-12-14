# A finite Jacobian criterion for analytic continuation and uniform quadratic growth of rectangle partitions

## 1. Statement

Take $n\ge2$, $R_r=(0,e^r)\times(0,e^{-r})$ and positive masses $m_i$ with $\sum_{i=1}^n m_i=1$. The parameter $r$ is log width, **half** the log of width divided by height. For labeled measurable partitions of this rectangle up to null sets put
$$
 L_r(F)=\tfrac12\sum_i {\rm Per}(F_i;R_r),\qquad
 d(F,G)=\tfrac12\sum_i|F_i\triangle G_i|,\qquad
 I(r,m)=\min_{|F_i|=m_i}L_r(F).
$$
Interior interfaces cost one; the walls cost zero. The distance is changed-label area. To compare partitions in different rectangles pull them to a fixed one by the diagonal area-preserving linear map. Minima exist by BV compactness, closure of partitions and lower semicontinuity, with consecutive strips giving finite competitors.

**Theorem.** Fix $(r_0,m^0)$ in this open parameter space. Suppose **every** base minimizer is, in its standard representative, a regular embedded equilibrium as in §2 without isolated closed components, and its square shooting Jacobian in §2 is nonsingular. Then:

1. There are finitely many distinct labeled base minimizers. On a common neighborhood of $(r_0,m^0)$ each has a continuation $A_j(r,m)$ of the same incidence, with the indicated exact volumes. Its finite geometric data and perimeter $H_j(r,m)=L_r(A_j)$ are real analytic.
2. Some $c>0$ works throughout a possibly smaller neighborhood for **all** measurable competitors with those prescribed masses:
$$
 \boxed{\displaystyle
 L_r(F)\ \ge\ \min_j\{H_j(r,m)+c\,d(F,A_j(r,m))^2\}.} \tag{1}
$$
In a fixed sufficiently small ball about base minimizer $j$ one can use that very term, not merely the minimum. In particular $I(r,m)=\min_j H_j(r,m)$, and **all** minimizers are precisely the branches attaining that minimum. These conclusions include ties and sequences approaching ties. The quadratic exponent cannot be decreased even at the base point.
3. The differential of each branch along $\sum_i dm_i=0$ is
$$
 dH_j=\sum_i p_i\,dm_i+
 \left(\int_{\text{interfaces of }A_j}(\tau_x^2-\tau_y^2)\,ds\right)dr, \tag{2}
$$
where $p_i$ are its pressures, $\tau$ a unit tangent.

The radius and $c$ are existence constants, not numerical estimates. Analyticity is for each branch in arc parameters, not for indicator maps in $L^1$ or for the minimum across branches. Near a tie a losing branch can have a vanishing length gap while staying far from the winning drawing. Formula (1) keeps its own branch value rather than asserting an unwarranted uniform gap to just the winners.

The [seven-area square application](seven.md) checks the Jacobian hypothesis against a smaller, already certified system. It is not an input to the general theorem.

### Context

Local area parametrization of planar equilibria with positive second variation modulo rigid motions is discussed in [Morgan, Theorem 1.4](https://arxiv.org/pdf/1605.07423). For the selection principle and quantitative stability in other settings see [Cicalese and Leonardi](https://arxiv.org/abs/1007.3899) and [Cicalese, Leonardi and Maggi on planar double bubbles](https://arxiv.org/abs/1211.3698). The proof here combines a finite shooting test with a localized distance penalty and the planar cluster regularity and convergence results of [Cicalese, Leonardi and Maggi](https://arxiv.org/pdf/1409.6652), abbreviated CLM. A fixed-parameter quantitative instance of the distance-penalty method is the [seven-area estimate](https://github.com/blakestone-x/math/blob/acef0180b472aa852054f7b2184734e29fb4ac90/Square-Partitions/seven-equal-area-square-quadratic-stability-2453/theorem.md). Its numerical stability bound is not assumed. The essential extra steps here are uniform control of topology with varying walls and masses and localization separately at **all** the base minimizers.

## 2. A precise square system

The reference equilibrium is a finite graph of embedded simple circular arcs or segments of positive length. Each edge has two distinct endpoints, either interior triple vertices or degree-one tips on open sides. There are no further contacts or intersections; in particular no contact at a corner, no isolated closed curve and no overlapping edges. A cycle of several edges is allowed. The three outgoing tangents at a triple make $120^\circ$ angles; a tip is perpendicular to its wall. Each interface separates distinct labels, but a label may occur in several complementary faces. Orient every edge. There is one pressure per label, modulo a common additive constant, with signed turning curvature $\kappa_e=p_{\rm left}-p_{\rm right}$.

Fix incidence, labels, oriented edges, cyclic orders, wall assignments and orders, all as in the reference. Fix the last pressure to zero. For $v$ triples, $b$ tips and $M$ edges, the variables $X$ are the $2v$ vertex coordinates, $b$ tip coordinates (distance along the corresponding positively oriented side), $n-1$ pressures and the two numbers $\ell_e,\theta_e$ per edge, length and initial tangent angle. Use local real lifts of the angles. Let $P_e,Q_e$ be the assigned endpoint positions, $w_e=\ell_e\kappa_e$, and $T(\theta)=(\cos\theta,\sin\theta)$. Form a residual $\mathcal S(X;r,m)$:

* Two endpoint equations per edge:
$$
 P_e+\ell_e\int_0^1 T(\theta_e+s w_e)\,ds=Q_e.
$$
* At each triple impose two successive differences of the three outgoing angles in their positive cyclic order equal to $2\pi/3$. The outgoing angle is $\theta_e$ at a start and $\theta_e+w_e+\pi$ at an end, with fixed multiples of $2\pi$ adjusted at the reference. At each tip impose the corresponding outgoing angle equal to the inward normal angle.
* Impose the area of each of the first $n-1$ labels equal to $m_i$, using signed boundary sums. Give the left face of an edge the contribution
$$
 \tfrac12\det(P_e,Q_e)+
 \ell_e^2\,\frac{w_e-\sin w_e}{2w_e^2}, \tag{3}
$$
and the right face its negative. Add the first term alone for each positively oriented wall segment from one tip or corner to the next, assigned to its incident label. The second term in (3) is the signed circular segment area, continuously zero at $w_e=0$. It follows by integration or sector minus triangle. Summing over faces gives the formula even for a repeated label or a face with holes. Off the constraint surface (3) uses the assigned endpoints, not a projected correction.

This is a square analytic system of size $2v+b+n-1+2M$. Its shooting Jacobian is $D_X\mathcal S$. Chambers are adjacent across regular subarcs in a connected label graph: paths crossing edges away from vertices connect the open faces, and collapsing equal labels preserves connectedness. Hence pressures at any such equilibrium are unique after normalization. Reversing a parametrization or changing the omitted pressure is an invertible coordinate change at the matching configuration; one fixed choice suffices.

Nonsingularity gives a unique local analytic solution for nearby parameters. The resulting integrated arcs form a feasible partition: lengths remain positive, wall tips remain separated on their sides, and the arcs vary in $C^1$ after proportional arclength parametrization. Near each vertex use disjoint narrow cones about the incident directions and at tips use transversality. On regular interiors use local graphs, and away from those neighborhoods use the positive minimum separation of nonlocal parameter pairs on compact sets. These exclude new intersections, including self-intersections. Face labels extend by the original boundary walks, (3) gives the required masses and the last follows by subtraction. This proves existence in a graph. It has **not** yet excluded other minimizing graphs.

## 3. Uniform comparisons without mass constraints in small balls

We give the sequential argument used for that exclusion. Let $(r_k,m^k)\to(r_0,m^0)$. Let $G_k$ be partitions of the prescribed masses, of bounded perimeter, converging after pullback in $d$ to a base minimizer $G_0$. Suppose each minimizes
$$
 L_{r_k}(G)+R_k(G)
$$
at those masses, globally or within a fixed closed $d$-ball about $G_0$ of positive radius. In the local case the pullback convention is used. Assume $R_k$ is $\eta_k$-Lipschitz at those masses, $\eta_k\to0$, with $0\le\eta_k\le1$. A constant zero perturbation is included.

There are $C,\epsilon>0$ independent of all sufficiently large $k$ such that for **any** partition $B$ of the current rectangle with $d(B,G_k)<\epsilon$,
$$
 L_{r_k}(G_k)\ \le\ L_{r_k}(B)+\eta_k d(B,G_k)
       +C\sum_i \big||B_i|-m_i^k\big|. \tag{4}
$$

To prove this, work in the fixed base rectangle by pullback for the volume adjustments. Choose $n-1$ compactly supported smooth interior fields whose volume derivative vectors on the first $n-1$ labels are a basis at $G_0$. Indeed a linear relation, with coefficient zero on the omitted label, would give vanishing distributional gradient of a linear combination of the indicators. It must be constant on the connected rectangle and all labels have positive mass, so all coefficients vanish.

Compose the fields' flows with times $t=(t_1,\dots,t_{n-1})$ and call the resulting diffeomorphism $\phi_t$. For pulled-back $B$ the first $n-1$ volumes of $\phi_t B$ are integrals over $B_i$ of $\det D\phi_t$. The derivative matrices are uniformly close to the invertible base derivative $D$ for $B$ close to $G_0$ and $t$ small, by bounded smooth integrands. Thus one can restore $m^k$ with
$$
 |t|\le C_1\sum_i\big||B_i|-m_i^k\big|.
$$
For instance subtract $D^{-1}$ times the volume residual from the parameter, using a ball of twice the norm of the initial preconditioned residual, where the derivative norm of this iteration is at most $1/2$. The last volume follows automatically. The required target discrepancy is at most $2d(B,G_k)$.

Conjugate back to the current rectangle. The maps are identity near the walls; the linear conjugations and their inverses are uniformly bounded. Relative length increases by at most $C_2|t|L_{r_k}(B)$ by the near-identity derivative bound on the maps. The changed area is also at most $C_3|t|L_{r_k}(B)$. Indeed along $\phi_{s t}$, $0\le s\le1$, the velocity has uniform norm $O(|t|)$ and compact interior support. For a test function bounded by one the derivative of its integral over each moving set is bounded by this norm times its current relative perimeter by Gauss–Green. Integrate and take the supremum over smooth compactly supported tests to bound the $L^1$ change of that indicator.

If $L_{r_k}(B)>L_{r_k}(G_k)$ the desired bound is immediate. Otherwise the perimeters in these estimates are uniformly bounded. For small enough $\epsilon$ the restored partition is still inside the permitted ball, because $G_k\to G_0$. Compare to that restored partition and apply the Lipschitz bound to it and $G_k$. This proves (4) without evaluating the perturbation at incorrect masses.

## 4. Uniform reflection and exclusion of collapsing topology

Reflect all labels evenly into a three-by-three tiling with the current rectangle in the middle. The $n$th label also occupies the exterior of the tiled region in the planar cluster convention. On some common open $A$ with
$$
 \overline{R_{r_0}}\subset A\Subset
 (-e^{r_k},2e^{r_k})\times(-e^{-r_k},2e^{-r_k})
$$
for all large $k$ and for the limit, these reflected partitions are $(\Lambda,\rho)$-minimizing clusters for fixed constants $\Lambda,\rho>0$. Indeed choose $\pi\rho^2<\epsilon$. For a competitor differing compactly inside a ball of radius below $\rho$ in $A$, apply (4) on each tile separately after transport to the middle tile. The mass error term of each comparison is bounded by twice the area of changed labels there. Summing, the old seams have zero interface measure by matching BV traces; any new seam costs are nonnegative. Cancel the unchanged region. This gives the local relative perimeter inequality with $\Lambda=1+2C$ times the changed area, the latter counted with the exterior label included. Competitors need not respect the reflections.

The reflected clusters converge in $L^1(A)$ to the reflected base, since pulling back by the diagonal maps commutes with tiling. Passing from the pulled-back to the physical coordinates preserves convergence: approximate the fixed limit indicators on a slightly larger compact neighborhood by continuous functions and use that the linear changes converge uniformly to the identity there.

Apply [CLM, Theorems 4.9, 4.12 and 5.2](https://arxiv.org/pdf/1409.6652) locally in $A$. Their convergence hypothesis (4.44) has just been verified. In particular:

* The selected partitions in standard representatives have locally finite embedded networks of $C^{1,1}$ curves, with curvature bounded by $\Lambda$ almost everywhere and only $120^\circ$ triple points.
* The boundaries converge locally in Hausdorff distance. On compact regular subarcs away from the limiting triples they are single normal graphs tending to zero in $C^1$, with no further pieces there. The limit regular part is locally smooth: its circular arcs or segments extend smoothly across mirrors by perpendicular incidence, and it is empty near the square or rectangle corners. Thus the $C^{2,1}$ regular-part hypothesis of the normal representation theorem holds.

At a mirror a triple would exchange two different labels, which is impossible. The only reflection-invariant regular tangent permitted by the labels is the perpendicular one: the parallel tangent exchanges the two labels. At a corner both perpendicularities cannot hold. More precisely, the limiting closed rectangle has boundary neighborhoods away from the tips free of interface, and Hausdorff convergence excludes new contacts there, including near the moving corners. At a limiting tip the single crossing normal graph is transverse to the corresponding moving wall, hence has exactly one crossing nearby. This controls all wall tips and their order, without a prior bound on their number in the approximants.

Here is the extra argument at triples. About each limiting interior triple choose an arbitrarily small fixed closed disk of radius $u$, strictly interior, with the disks mutually disjoint. The limit cuts each circle transversely three times. By the preceding convergence the same holds for all large $k$, with three and only three crossings. Choose
$$
 u<\rho,\qquad \Lambda(n-1)u<2.
$$
A cycle of the restricted graph in this disk would contain a simple closed curve in its interior. Some open complementary face $D$ within that curve would be trapped entirely in the disk, with closure disjoint from its boundary circle. Its area is at most $\pi u^2$. Reassign this face to the neighboring label with the greatest contact length, saving at least
$$
 \frac{{\rm Per}(D)}{n-1}\ge\frac{2\sqrt{\pi|D|}}{n-1}>\Lambda|D|.
$$
All boundary arcs of the face separate it from different labels and its full perimeter here is interior. This violates the uniform local comparison. The same argument rules out an isolated loop. Thus the restricted graph is a finite forest with exactly three boundary leaves, no other leaves and all internal vertices trivalent after suppressing bends. Each component has at least two leaves, so it is a single tree with just one triple.

Consequently the triple locations converge, and there is no room for a disappearing extra edge or a different connection. Indeed the three incoming arcs are identified on the annuli, all meet the one triple and $u$ can be arbitrarily small. For length and tangent control, a unit-speed arc inside this disk cannot have length $>4u$ for $4\Lambda u<1/2$: its first $4u$ of length would project more than $2u$ along its initial tangent by the curvature bound. The missing pieces are therefore uniformly short, with tangent variations at most $4\Lambda u$. Together with convergence away from the disks this gives convergence of lengths, endpoint tangents and the parametrizations at proportional arclength. The same faces carry the same labels by $L^1$ convergence on interior test disks, with the corresponding sectors fixed. Restricting to the moving rectangle gives exactly the limiting labeled graph, including the order and wall assignment. This step relies on regularity of selected competitors, not on invertibility of the shooting matrix.

## 5. From a nonsmooth penalty to a small shooting residual

Work in physical coordinates, with the edge orientations of the reference. For a smooth compactly supported interior field write $b_i$ for its area derivatives on $G_k$, $\ell'$ for its length derivative and $v_e$ for the normal velocity on edge $e$, **out of the chamber on its left**. The swept area estimate for flow time $h$ is
$$
 d(G_k(h),G_k)\le |h|\sum_e\int_e |v_e|\,ds+o(|h|).
$$
Indeed changed points must be swept by the moving arcs, up to null sets. The area formula bounds each swept area by the integral of its absolute Jacobian in arclength and time; at time zero this Jacobian is $|v_e|$. Endpoints sweep zero area. Both signs of (4) along the flow therefore imply
$$
 |\ell'|\le C\sum_i|b_i|+\eta_k\sum_e\int_e |v_e|\,ds. \tag{5}
$$
No differentiability of the distance or other perturbation is assumed.

The linear functional $\ell'$ factors through the image of the field in $\mathbb R^n\oplus L^1(\bigsqcup_e e)$ under the map to $((b_i)_i,(v_e)_e)$, since (5) annihilates the kernel. Hahn–Banach for the weighted sum norm and duality extend it to give
$$
 \ell'=\sum_i p_i b_i+\sum_e\int_e \psi_e v_e\,ds,
 \qquad |p_i|\le C,\quad |\psi_e|\le\eta_k\ \text{a.e.}
$$
If $\eta_k=0$ use only the area coordinates. Subtract $p_n$ from every pressure; the new pressures are bounded by $2C$. On a single open regular edge, integration by parts gives $\ell'=\int_e\kappa_e v_e\,ds$ for fields supported there, with $\kappa_e$ the signed turning curvature. The pressure term for such a field is $\int_e(p_{\rm left}-p_{\rm right})v_e\,ds$. Localizing the vector-valued test fields shows
$$
 |\kappa_e-(p_{\rm left}-p_{\rm right})|\le\eta_k\quad\text{a.e. on every edge}. \tag{6}
$$
These are common pressures across the graph. For instance, testing on small open subarcs makes the vector measure with density $(\kappa_e-p_{\rm left}+p_{\rm right}-\psi_e)$ times the unit normal vanish. Exhaust the open edge by subarcs.

Take $X_k$ from the true vertices, tips, lengths and initial angles of $G_k$ and these normalized pressures. Then
$$
 X_k\to X_0,\qquad \|\mathcal S(X_k;r_k,m^k)\|\le C_4\eta_k. \tag{7}
$$
To see this, the actual tangent angle at arclength fraction $s$ differs from $\theta_e+s w_e$ by at most $\eta_k\ell_e$ by (6). Lengths stay bounded and converge to their positive reference values. By §4 the geometric data converge; any limit of the bounded pressure vectors must therefore give the curvature of each reference arc, and the normalized reference pressure vector is unique. Integration of the tangent gives a uniform $O(\eta_k)$ endpoint error, with the terminal-angle errors also $O(\eta_k)$. The true arc and the integrated constant-curvature arc starting at the same point with the same length are $O(\eta_k)$ apart in $C^1$ at proportional arclength. Their signed area integrals differ by $O(\eta_k)$ by the bilinear integrand in Green's formula and the uniform bounds. Using the assigned rather than the integrated terminal point in the chord term of (3) costs another $O(\eta_k)$. The actual junction angles and target masses hold exactly, proving (7).

For the implicit branch through $G_0$ let $X_*(r,m)$ denote its parameter vector. By nonsingularity, uniformly near the reference,
$$
 |X-X_*(r,m)|\le C_5|\mathcal S(X;r,m)|.
$$
For example precondition by the inverse base derivative and take the variation of the resulting derivative from the identity less than $1/2$ on a small convex parameter box. Integrate on the segment to the zero. Thus (7) gives $O(\eta_k)$ closeness to this branch in parameters, and hence in all arc positions at proportional arclength, including wall traces. In particular
$$
 d(G_k,A_*(r_k,m^k))\le C_6\eta_k. \tag{8}
$$
For the last implication, corresponding oriented boundary walks are uniformly $O(\eta_k)$ apart. At any point outside an $O(\eta_k)$ neighborhood of the branch graph and walls the winding numbers agree by the straight homotopy of the walks. Summing the oriented boundary walks of a label gives its indicator there, including any holes. The neighborhood has area $O(\eta_k)$, since there are boundedly many rectifiable curves with bounded lengths (cover each by balls along arclength). For zero error the curves coincide. The constants may depend on the reference but not on the individual large $k$.

## 6. Local selection and the global envelope

First the base set of labeled minimizers is compact by BV compactness and lower semicontinuity. If infinitely many were distinct, pass to a sequence of distinct minimizers converging to one of them. Apply §§3–5 with unchanged parameters, global minimization and $\eta_k=0$. The selected configurations eventually coincide with the reference by (8), a contradiction. Write the finite set as $G^1,\ldots,G^N$ and use their respective analytic continuations from §2. All stay distinct on shrinking the common parameter neighborhood.

Choose a positive radius $a$ so the closed $d$-balls of radius $2a$ around the base minimizers are disjoint, using pullbacks. For each $j$, minimize
$$
 L_r(G)+R(G)
$$
among exact competitors in the closed ball of radius $a$ about $G^j$, with $R$ an arbitrary $\eta$-Lipschitz function there. For nearby parameters there is a feasible comparison $A_j(r,m)$ inside the ball. A minimizer exists by BV compactness and continuity of $R$, whose oscillation is at most $\eta$.

There are a common neighborhood, $C_7>0$ and $\eta_0>0$ for which **every** such local minimizer with $0\le\eta\le\eta_0$ satisfies
$$
 d(G,A_j(r,m))\le C_7\eta. \tag{9}
$$
Indeed, along any sequence with parameters tending to the base and $\eta\to0$, comparison with the branch bounds the perimeter by $H_j+\eta$. Pullback to the base changes lengths by factors between $e^{-|r-r_0|}$ and $e^{|r-r_0|}$. Compactness and lower semicontinuity force each limit to be a base minimizer in the given ball, hence $G^j$. This proves convergence to the reference, in particular strict interiority for the localized problem. Now (8) applies. If there were no uniform constants, take such a sequence violating (9) with $C_7=k$ and $\eta_0=1/k$, extracting a fixed $j$; this contradicts (8). In particular $A_j$ is itself the unique minimizer over the closed ball when $R=0$.

Given any competitor $F$ in this ball at the current masses, write $D=d(F,A_j(r,m))$. Select a minimizer $G$ with $R(P)=\eta d(P,F)$. It has $L_r(G)\ge H_j(r,m)$ by the unperturbed minimum in the same ball. Hence
$$
 L_r(F)\ge L_r(G)+\eta d(G,F)
 \ge H_j(r,m)+\eta(D-C_7\eta).
$$
Take $\eta=\theta D$ with $0<\theta\le\min(\eta_0,1/(2C_7))$, using $D\le1$. This proves the local quadratic estimate with $c=\theta/2$.

Outside all the balls there is a uniform positive gap above $\min_j H_j$ for sufficiently close parameters. Otherwise take parameters tending to the base and exterior competitors of length at most $\min_j H_j+o(1)$. Compactness after pullback gives a base minimizer as a limit, impossible since the exterior has distance at least $a$ from each. Reduce $c$ to at most this gap. Since every distance is at most one, the remaining competitors satisfy (1) too. This proves (1) globally. Each branch is feasible, so the minimum and all its equality cases follow as stated.

At a regular interior point of an edge of one base minimizer take a smooth divergence-free field supported in a disk meeting only that edge, with nonzero normal speed there (cut off a linear stream function and rotate its gradient). The flow preserves all masses, and length varies by $O(h^2)$ since it is twice differentiable in the time $h$ and minimized at zero. Integrating a nonnegative smooth test function supported where the speed has one strict sign over an adjacent chamber gives a nonzero first derivative. Thus $d$ from the reference is at least a positive multiple of $|h|$; it is also the nearest base minimizer by finite separation. This rules out any smaller exponent with positive constant.

## 7. Branch derivatives

For a differentiable branch motion in a fixed rectangle, endpoint terms in the length variation cancel at triples by the three equal angles, and vanish at tips by perpendicular incidence. The remaining curvature integrals give $\sum p_i\,dm_i$ by area flux. In varying rectangles subtract the velocity $dr\,(x,-y)$ from the motion. The remainder has tangential wall velocities and the same volume derivatives because the subtracted field is divergence-free. Its length variation is thus the preceding pressure term. The subtracted velocity contributes $dr\int(\tau_x^2-\tau_y^2)$ along the interfaces by tangential differentiation. This proves (2), including edges of zero curvature.
