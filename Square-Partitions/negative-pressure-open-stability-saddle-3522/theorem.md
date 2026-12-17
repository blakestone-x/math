# An open saddle of negative-pressure local minimizers

**Analytic pressure coordinates and a uniform finite-perimeter gap in the plane**  
17 December 2026

## Abstract

There is an open set of 17 independent areas on which a free planar bubble cluster has negative central pressure yet minimizes length locally among **all** labeled partitions of the prescribed areas. We obtain a uniform quadratic gap modulo motions and identify the exact local perimeter profile. It is strictly decreasing and strictly convex in the central area, but jointly strictly concave in the sixteen other areas at fixed center. Its pressure map is a real-analytic local diffeomorphism with one positive and sixteen negative eigenvalues of the differential. No rotational symmetry or equality of areas is required of the perturbed data.

We first give a general local argument for finite planar triple networks. Circular replacement reduces the strong comparison to finitely many parameters, even for arcs longer than a semicircle. The planar improved convergence theorem gives the comparison for arbitrary nearby partitions. For the two-ring example the saddle signature follows analytically from the [pinned constrained second-variation certificate][E], without further numerical tests.

## 1. Statement

Use the plane with unit film tensions, counting every interface once. For labeled partitions let $V$ denote the vector of areas of the bounded labels and $P$ the total perimeter. The exterior has label 0 and pressure 0. Competitors are arbitrary finite-perimeter partitions with finite areas on the prescribed labels; “bounded labels” in the notation does not require bounded supports for competitors. Put
$$
 d(F,G)=\tfrac12\sum_{i=0}^n |F_i\triangle G_i|,\qquad
 d(F,\mathcal O(G))=\inf_{g\in SE(2)}d(F,gG).
$$
Thus motions are translations and rotations, without relabeling.

Use the exact reference $E_*$ in [*A strictly stable free planar cluster with a negative-pressure chamber*, §2][E]. It has a central label, eight inner annular labels and eight outer annular labels. Put $x_*=V(E_*)$ and write $x=(x_c,y)\in\mathbb R^{17}$ in this order.

**Theorem.** There are an open ball $U$ about $x_*$ in the positive orthant, $\rho>0$, $\eta>0$, and a real-analytic family $E(x)$ of regular clusters in the reference combinatorial type, $E(x_*)=E_*$, $V(E(x))=x$, such that the following hold.

1. Put $J(x)=P(E(x))$. For all $x\in U$ the orbit of $E(x)$ lies in the fixed neighborhood $d(F,\mathcal O(E_*))<\rho$, and **every** partition there with $V(F)=x$ satisfies
$$
            P(F)\ge J(x)+\eta d(F,\mathcal O(E(x)))^2.             \tag{1}
$$
Thus $J$ is the exact minimum in that neighborhood, attained only on the stated orbit.
2. In a fixed frame the vertex and circular-arc parameters of the clusters and their pressure vectors $\Pi(x)$ are analytic in the areas. They are the only nearby equilibria of that type modulo motions, in the edgewise $C^1$ topology. One has
$$
 \nabla J(x)=\Pi(x),\qquad \Pi_c(x)<-1/10,\qquad \Pi_j(x)>1/4\quad(j\ne c,\ j\ne0).
$$
3. After decreasing $\eta$ if necessary,
$$
       J_{cc}(x)\ge\eta,\qquad D^2_{yy}J(x)\preceq-\eta\,\mathrm{Id}_{16}.  \tag{2}
$$
In particular $D\Pi(x)$ has signature $(1+,16-)$, and the pressures themselves are analytic coordinates after shrinking $U$.

The adjective “local” matters: $J$ is not asserted to be the unrestricted isoperimetric profile. Negative pressure here means that increasing the central area at fixed other areas **reduces** the local minimum. A second-variation inequality at fixed areas does not prescribe the sign of a second derivative in a direction changing those areas.

## 2. A local principle for planar networks

Here are the hypotheses for the argument proving (1). Let a reference cluster have a connected compact finite embedded network of circular arcs or segments, each of positive length with distinct endpoints, meeting only in triples with angles $120^\circ$. Each bounded face has its own positive-area label, there is an unbounded exterior, and every edge separates distinct labels. Suppose constant pressures give the signed curvatures; the sign convention is that curvature for the normal from $i$ to $j$ is $\Pi_i-\Pi_j$, positive on the outward normal of a disk. Assume the Hessian of $P-\Pi\cdot V$ on first-order area-preserving compatible normal velocities is positive except for infinitesimal rigid motions. Compatible velocities have at every vertex the three normal projections of a common vertex velocity. There are at least two distinct vertices. These conditions hold for $E_*$ by [the exact 17-bubble theorem][E].

Under just these hypotheses the analytic area branch, local uniqueness, formula $\nabla J=\Pi$ and uniform inequality (1) hold in the corresponding dimension. Pressure signs and (2) will use additional information about $E_*$.

### 2.1. Finite-dimensional reduction and branch

Use a labeled realization of the reference graph with chosen edge orientations. Fix the position of one vertex and the direction of the vector from it to a second vertex to remove rigid motions, locally. Parameterize circular realizations near the reference by all remaining vertex parameters and the **signed areas between each arc and its chord**, denoted $b_e$. This is the parametrization of [Morgan, §1][M]. For chord length $q>0$ and signed half-turn $\phi\in(-\pi,\pi)$, with the sign chosen by traversal, the segment area and length are
$$
 b=\frac{q^2(\phi-\sin\phi\cos\phi)}{4\sin^2\phi},\qquad
 \ell=\frac{q\phi}{\sin\phi}.
$$
The formulas are analytic at zero with $b_\phi(q,0)=q^2/6$. Off zero,
$b_\phi=q^2(1-\phi\cot\phi)/(2\sin^2\phi)>0$, since $\sin\phi-\phi\cos\phi>0$ for $0<\phi<\pi$ by differentiation, with the signs reversed on the negative interval. The bound $|\phi|<\pi$ holds for every simple circular edge with distinct endpoints. Thus these are valid analytic coordinates crossing straight arcs too. For example the initial tangent is the chord direction rotated through $-\phi$, and integrating the unit tangent with turn $2\phi$ at constant rate reconstructs the arc analytically on a unit parameter interval. All sufficiently small coordinate changes preserve embeddedness by transversality at junctions and separation on compact portions away from them. The angles need not stay balanced in the chart.

Use $z$ for this finite-dimensional chart. Areas are analytic by Green's formula: each oriented edge contributes the chord term $\frac12 p\times q'$ for start and end positions $p,q'$ plus $b_e$ to its left face, and the negative to its right face. Varying just the $b_e$ gives the incidence matrix of the dual graph with exterior row removed, of full row rank since the faces connect to the exterior along transverse paths. Length is analytic. The stationarity equations are
$$
 P_z(z)=V_z(z)^{\mathsf T}\Pi,\qquad V(z)=x.                     \tag{3}
$$
Here gradients are columns. These equations are equivalent locally to equilibrium at areas $x$. Indeed $\ell_b=2\sin\phi/q$ gives the curvature condition on every edge. Then the first variation on moving vertices gives just the sums of outgoing unit tangents, with a minus sign. The rigid gauge loses no force equations since the original functionals annihilate every infinitesimal rigid motion. Conversely the pressure and angle laws give stationarity even against arbitrary smooth edge variations with compatible endpoints.

The differential of the realization map into normal velocities is injective in the gauge. Zero normal speed fixes the vertex velocities by the incident normals, and with fixed endpoints to first order it gives zero derivatives of all $b_e$ by the swept area formula. Similarly a rigid normal velocity in the gauge is zero. Thus the Hessian of the Lagrangian in (3) is positive definite on $\ker V_z$ at the reference. The bordered derivative in $(z,\Pi)$ is invertible: an element of its kernel has $z$-part in $\ker V_z$, hence zero by pairing the first equation with this part, and then the pressure part vanishes by full row rank. The analytic implicit function theorem gives the asserted local equilibrium family and pressures. A regular equilibrium sufficiently close in edgewise $C^1$ belongs to the chart: its endpoints and signed arc areas are close, and the above inverse gives its circular data. This proves local uniqueness in that topology. The chain rule in (3) gives $\nabla J=\Pi$.

In particular a uniform length gap on nearby circular realizations follows. Complete $V$ to local analytic coordinates $(x,w)$ by independent linear coordinates. The $w$-Hessian of $P$ at the reference is positive definite by constrained positivity, and stays uniformly so close by. Taylor expansion at the equilibrium point $w=w(x)$ gives
$$
                  P(x,w)-J(x)\ge c|w-w(x)|^2.                    \tag{4}
$$
For realizations in the same small chart, distance $d$ is bounded above by a constant times coordinate difference: each moving edge sweeps at most this order of area by bounded derivatives of the parametrizations, and outside the swept set the labels cannot change. Thus (4) bounds the squared distance to the equilibrium orbit. This also works with different area data to give a local Lipschitz bound for $E(x)$ in $d$.

### 2.2. Circular replacement for nearby graphs

For a nearby $C^1$ realization with the same vertex incidences, replace every edge by its nearby circular realization with exactly the same endpoints and signed segment area. The result is close to the reference by §2.1, is embedded and has exactly the same face areas by the chord formula. The original edge is a normal graph $f$ over this replacement with $f(0)=f(L)=0$ and small $C^1$ norm. Indeed extend the circular segment a little at both ends, use its tubular coordinates and project the given curve to the arclength interval. The projection derivative stays positive in compatible parametrizations by $C^1$ closeness, and the endpoints project to the exact ends. These bounds are uniform near the finitely many reference arcs.

Use a unit normal $\nu$ with derivative $K\tau$ along the replacement, where $\tau$ is its unit tangent and $K$ is constant. Equality of segment areas and the length element of the graph give
$$
     \int_0^L(f+K f^2/2)=0,\qquad
     \ell_{\rm graph}=\int_0^L\sqrt{(1+K f)^2+(f')^2}.
$$
The first formula follows by the signed normal sweep with Jacobian $1+Kz$ at offset $z$; it allows crossings of the two arcs. Consequently
$$
 \ell_{\rm graph}-L
   =\tfrac12\int_0^L((f')^2-K^2 f^2)+o(1)\int_0^L (f')^2 .
$$
Indeed rationalize the increment over $1+Kf$, whose resulting denominator converges uniformly to 2. Since $f$ has equal endpoint values, the periodic Wirtinger inequality yields
$$
 \int f^2\le (L/(2\pi))^2\int(f')^2+\frac{K^2}{4L}\big(\int f^2\big)^2 .
$$
The last term is $o(1)\int f^2$ by uniform smallness. Crucially $|K|L<2\pi$ with a fixed margin, even on major arcs, so the length excess is at least $c\|f\|_{H^1}^2$. Summing and using the normal sweep again, the $d$-distance to the circular replacement is at most $C\sum_e\|f_e\|_{H^1}$. Interpolation between the two sets of edges preserves embeddedness by smallness and the common endpoints. Adding (4) and using the triangle inequality gives (1) for all sufficiently close graphs, uniformly in their areas. None of these comparisons requires the competitor to preserve the junction angles.

### 2.3. Upgrade to all finite-perimeter partitions

We provide details to keep the neighborhood in (1) fixed as the area vector varies. First
$$
                 P(F)\ge P(E_*)-C d(F,E_*)                        \tag{5}
$$
for every competitor, with $E_*$ here denoting the general reference. For this elementary estimate assign Lipschitz compactly supported fields $Z_i$ to labels with $|Z_i-Z_j|\le1$ everywhere and $Z_i-Z_j=\nu_{ij}$ on each reference interface, using its normal from $i$ to $j$. At each triple vertex the prescribed differences close by the angle condition, so take the three values at vertices of an equilateral triangle and all other label values at its center. On an edge rotate the tuple from either endpoint to match the required unit difference along the arc, then interpolate between the tuples by a cutoff. The constraints are convex. The data are Lipschitz on the whole network by transversality. Extend coordinates by Lipschitz extension, project the tuple onto the closed convex set of allowed pair distances, and cut off by a scalar in $[0,1]$ equal to one on the network. Gauss–Green gives $P(F)\ge\sum_i\int_{F_i}\operatorname{div}Z_i$ with equality for the reference, proving (5).

Choose a large fixed $\Lambda$ exceeding $C$ in (5) and the product of a local Lipschitz constant of $J$ with a constant bounding $|V(F)-V(G)|/d(F,G)$, each by at least 1. Suppose no radius, area neighborhood and gap constant as in (1) exist. Shrinking all three to zero produces $x_j\to x_*$ and, after motions, partitions $G_j$ with $V(G_j)=x_j$, $d(G_j,E_*)\to0$, violating (1) with constants tending to zero. In particular $P(G_j)\le P(E_*)+o(1)$ by continuity and the vanishing orbit distance. The branch lies inside any chosen radius once the area neighborhood is small enough.

Minimize over all partitions, now without volume constraints,
$$
                       P(F)+\Lambda d(F,G_j).
$$
Allow empty labels in this step. A minimizer $F_j$ exists by local BV compactness, lower semicontinuity and Fatou for the nonnegative mismatch integral, which also bounds finite-label volumes. Comparing to $G_j$ and using (5),
$$
 (\Lambda-C)d(F_j,G_j)\le P(G_j)-P(E_*)+C d(G_j,E_*)=o(1).
$$
In particular $F_j\to E_*$ in measure and all finite labels have positive area eventually. For compact changes in any ball, comparing in this minimization and using the triangle inequality gives the perimeter almost-minimality estimate [Cicalese–Leonardi–Maggi, (1.15)][CLM], with this fixed $\Lambda$ and any fixed positive radius bound. Their metric (1.16) agrees with $d$. The limit is a bounded $C^{2,1}$ cluster in the sense of their Definition 1.2: the finite regular curves are smooth up to their triple endpoints. Their [Theorem 1.5][CLM] thus gives diffeomorphisms of the entire interface networks tending to identity edgewise in $C^1$. Use the usual representatives of almost-minimizing clusters. The corresponding labels agree for large $j$: a disk inside each reference face stays away from the new edges and retains its label by convergence in measure. The network homeomorphisms send vertices to vertices by their valence; the small edgewise changes preserve all face incidences, for instance by linear interpolation of the close edge parametrizations. There are no additional distant components by the global boundary diffeomorphism.

Apply §2.2 to $F_j$ at its **own** areas $z_j=V(F_j)$, which are in the open chart for large $j$. Write $D_j=d(F_j,\mathcal O(E(z_j)))$, $e_j=d(F_j,G_j)$. Then
$$
\begin{split}
 P(G_j)-J(x_j)&\ge cD_j^2+\Lambda e_j+J(z_j)-J(x_j)
                       \ge cD_j^2+e_j,\\
 d(G_j,\mathcal O(E(x_j)))&\le D_j+C'e_j
\end{split}
$$
by the branch Lipschitz estimates. Since $e_j\to0$ this contradicts the chosen violations. This argument does not need a nonsmooth volume repair. Zero distance to an orbit gives actual membership, since any sequence of aligning translations with vanishing discrepancy is bounded by positivity of the finite areas and bounded support of the reference branch at that area. Rotations are compact. This proves the general principle.

## 3. The saddle in the two-ring example

Return to the specified 17-bubble. For clarity we record all the numerical geometric inputs used below; the constrained positivity itself is exactly [the cited theorem][E]. There are concentric inner, middle and outer polar loops. Straight walls separate cells within each annulus. Write $K>0$ for the curvature on a loop in its chosen normal. The inner loop consists of eight arcs $C_i$ with $K=k=6/5$ from inner petal to center, each of absolute turn $\pi/12$. The outer loop has eight arcs $D_i$ with $K=s=1/2$ from outer petal to exterior, turn $7\pi/12$. The middle loop has alternating arcs $X_i,Y_i$ with $K=s$ from inner to outer annulus, turn $\pi/8$ each; $X_i$ separates inner $i$ from outer $i$, $Y_i$ separates inner $i+1$ from outer $i$. Indices are modulo 8. The inner radial wall $S_i$ separates inner $i,i+1$; the outer wall $T_i$ separates outer $i-1,i$. The area branch and (1) now follow from §2. The uniform pressure signs follow by continuity from $(-1/5,1,\dots,1,1/2,\dots,1/2)$ with eight copies of each positive value.

### 3.1. Three dilations and positive central response

Dilate the three loops separately about the origin. Keep the rays fixed and join the new radial endpoints by straight segments. Let $u,v,w$ be the resulting radii of **curvature** of the inner, middle and outer arcs, respectively; the reference is $(5/6,2,2)$. For all nearby positive parameters the inequalities at the radial endpoints persist. Angles are unchanged and the pressures
$$
 \Pi_{\rm outer}=1/w,\qquad \Pi_{\rm inner}=1/v+1/w,\qquad
 \Pi_c=-1/u+1/v+1/w
$$
give precisely the new curvature jumps. These are therefore equilibria on the local branch, up to the rigid gauge. The total enclosed areas of the three loops, denoted $A,B,C$ in order, satisfy
$$
   A=x_c=a_0u^2,\quad B=x_c+\sum_{\rm inner} y_i=b_0v^2,\quad
   C=x_c+\sum_{\rm all\ annular} y_i=c_0w^2                       \tag{6}
$$
for positive constants $a_0,b_0,c_0$. Each ring splits its annular area equally into eight by rotational symmetry. Thus varying $x_c$ alone through the reference with all annular areas fixed is realized exactly by (6). At the reference
$$
 J_{cc}=\frac{1/u}{2A}-\frac{1/v}{2B}-\frac{1/w}{2C}>0,
$$
since $A<B<C$ and $1/u>1/v+1/w$.

Let $Q$ be the unconstrained second variation of $P-\Pi(x_*)\cdot V$ at the reference. The two velocities from varying $v,w$ with $u$ fixed leave the central area unchanged. Their plane is strictly negative for $Q$. Indeed perimeter is linear in $u,v,w$ (arcs scale and each straight length is a difference of radii). The pressure-weighted sum at **fixed reference pressures** is $-kA+sB+sC$, so $Q$ on this plane is
$$
                      -2s b_0\,dv^2-2s c_0\,dw^2.                 \tag{7}
$$

### 3.2. Fourteen more negative directions at fixed center

Choose real numbers $a_i,b_i$, each list of mean zero, one per inner and outer petal respectively. Assign value 0 to the center and exterior. On an edge with normal from cell $i$ to cell $j$, take constant normal velocity equal to the assigned value on $i$ minus that on $j$. At a triple vertex the cyclic sum of these speeds is zero, exactly the compatibility condition by the $120^\circ$ normals. These tests are independent because the label graph is connected and the exterior value is fixed. They have zero first change of central area since the inner arcs have equal lengths and $\sum a_i=0$.

We calculate the quadratic form on them. For clarity, [the edge second variation (2)][E] has bulk term $\int(f'^2-K^2 f^2)$ and, at each end with common vertex velocity $Z$, contribution $K(\nu\cdot Z)(\tau_{\rm out}\cdot Z)$ where $\tau_{\rm out}$ points from the vertex into the edge. For the constant speeds the bulk sum is
$$
 -k(\pi/12)\sum a_i^2-s(7\pi/12)\sum b_i^2
 -s(\pi/8)\sum\big[(a_i-b_i)^2+(a_{i+1}-b_i)^2\big].
$$
At a junction of two equal-curvature arcs of normal speeds $f,g$ and one radial edge of speed $l$, the vertex sum is
$$
             \pm\frac{K}{\sqrt3}(f^2+g^2-2l^2).
$$
The sign is positive at $A_i,I_i,B_i$, negative at $O_i$ in [the endpoint table (1)][E]. Indeed for $Z=(r,z)$ in the radial frame, the two normals are $(\pm\sqrt3/2,\pm1/2)$ with common radial sign and opposite angular signs. Thus $f^2+g^2-2l^2=3(r^2-z^2)/2$. Their outgoing tangents have common radial component $-1/2$ at $A_i,O_i$ and $1/2$ at $I_i,B_i$; the normals have negative radial component only at $A_i$. Multiplication gives the displayed signs. The $X,Y$ squares cancel between their ends. So do the $T$ squares because the two adjoining loop curvatures are both $s$. The $S$ squares add. Altogether
$$
\begin{split}
 Q={}& k(2/\sqrt3-\pi/12)\sum a_i^2+s(2/\sqrt3-7\pi/12)\sum b_i^2\\
     &-\frac{2(k+s)}{\sqrt3}\sum(a_i-a_{i+1})^2\\
     &-s(\pi/8)\sum\big[(a_i-b_i)^2+(a_{i+1}-b_i)^2\big].         \tag{8}
\end{split}
$$
On the mean-zero space the first nonzero eigenvalue of the eight-cycle Laplacian is $2-\sqrt2$ (diagonalize by the eight roots of unity). Thus the $a$-differences alone dominate the positive term strictly for nonzero $a$:
$$
             2(k+s)(2-\sqrt2)> k(2-\sqrt3\,\pi/12),
$$
already by $\sqrt2<1.42$, $\sqrt3>1.7$, $\pi>3$. The $b$ coefficient is strictly negative. Hence (8) is negative definite. These fourteen directions average to zero under the eightfold rotation acting together with cyclic relabeling. The form is invariant under that action and the two dilations (7) are invariant velocities. Thus the two spaces are $Q$-orthogonal. We have a **sixteen-dimensional** negative space of velocities with zero central-area derivative.

### 3.3. Passing the index to the area Hessian

Here is the precise relation between the two Hessians, avoiding any assumption of unconstrained invertibility. Let $T$ take compatible velocities to first area changes, and let $U_\xi$ be the velocity of the gauged equilibrium branch as the area vector varies at rate $\xi$. Differentiating stationarity along the branch gives
$$
 TU_\xi=\xi,\qquad Q(U_\xi,f)=(D\Pi(x_*)\,\xi)\cdot Tf.           \tag{9}
$$
For instance, vary a smoothly parametrized family of equilibrium edges by a compatible smooth vector field and differentiate its first variation. Endpoint data can be transported by assigning the same common displacement at each moving vertex and interpolating the tangential components on each edge; derivatives of the test itself make no contribution at stationarity. Smooth tests are dense in compatible $H^1$ speeds by endpoint interpolation followed by zero-trace approximation. This proves (9) on that space.

For any $f$, put $\xi=Tf$; then $f-U_\xi\in\ker T$ and by (9)
$$
     Q(f)=\xi^{\mathsf T}D^2J(x_*)\,\xi+Q(f-U_\xi),
     \qquad Q(f-U_\xi)\ge0.
$$
The last inequality uses exactly the pinned constrained stability. In particular $T$ is injective on the negative space of §§3.1–3.2. Its image is therefore the whole sixteen-dimensional subspace $\xi_c=0$. This proves negative definiteness of $D^2_{yy}J(x_*)$. Together with §3.1 and continuity this gives (2) uniformly after shrinking the ball. A symmetric form with a sixteen-dimensional negative subspace and a positive vector in dimension seventeen has precisely the claimed inertia. The analytic inverse function theorem now gives local pressure coordinates. This proves the theorem.

## 4. Scope and sources

* [Morgan, *The Space of Planar Soap Bubble Clusters*, §§1.1–1.6 and p. 3][M] gives smooth local area coordinates at positive second variation and raises the question of local pressure coordinates. Our pressure assertion is for the open set above only, not a general answer.
* [Cicalese, Leonardi and Maggi, *Improved convergence theorems for bubble clusters. I. The planar case*, arXiv:1409.6652v3, (1.15)–(1.19), Definition 1.2, Theorem 1.5][CLM] is the regularity input in §2.3.
* The specific finite certificate used in §3 is [the 17-bubble theorem][E], manuscript SHA-256 `7d4e3424f0234d715a5a82bf424fa08b4ec72e5bddf38f0ac50126af04100a0d`. The present note uses no additional computer-assisted inequality. Compare [the earlier necklace argument, §§7–9][N] for graph comparison and selection in a degenerate case.

A 17 December 2026 literature screen on pressures, area coordinates, strictly stable soap bubbles and quantitative perimeter inequalities did not identify this specific saddle. This is not a priority or external review claim.

[E]: https://github.com/blakestone-x/math/blob/8c8737f7ac399d073c72fecbbfb8ed4595d0062c/Square-Partitions/negative-pressure-stable-free-planar-bubble-3517/theorem.md
[M]: https://arxiv.org/pdf/1605.07423#page=2
[CLM]: https://arxiv.org/pdf/1409.6652v3#page=7
[N]: https://github.com/blakestone-x/math/blob/f2e1c5d960e49fd70a6a91a85b1d61ea7e22465f/Square-Partitions/unequal-bubble-necklaces-quartic-stability-3512/theorem.md
