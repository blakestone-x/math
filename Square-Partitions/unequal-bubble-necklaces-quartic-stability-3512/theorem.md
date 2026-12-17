# Local minimization and the quartic buckling law for bubble necklaces

**Unequal petals, flexible equilibria, and nearby finite-perimeter competitors**

Research manuscript, 17 December 2026.

## Abstract

Consider an embedded ring of planar bubbles surrounding one chamber at exterior pressure. We prove local perimeter minimality at prescribed petal areas, **even if the central area is released**. The complete local minimizing family is a fixed-link polygon mechanism. No equal-pressure hypothesis on the petals is needed. We identify its exceptional shapes: the central area is critical precisely when the supporting circles have a common power center. Every such critical point is a nondegenerate maximum modulo rigid motions.

Prescribing the central area too gives a quadratic stability law at ordinary shapes and a sharp quartic law at the exceptional ones. At an exceptional shape the whole local transition can be described. On lowering the prescribed central area a sphere of minimizers opens up; on raising it there is a single minimizing branch modulo rigid motions. We classify the nearby classical equilibria and prove a single quantitative estimate on both sides, measuring distance to the **whole** minimizing set. The estimates hold against arbitrary nearby finite-perimeter partitions. They also hold in a slab with free plates below a specified vertical spectral threshold. No global optimality is asserted.

## 1. Setting and statements

A classical planar necklace has $N\ge3$ bounded petals in a cyclic order, one central chamber, and an exterior. The center, petals and exterior are individually labeled. There are two disjoint simple piecewise smooth loops, inner and outer, enclosing the center and the entire cluster respectively, joined in the annulus by $N$ pairwise disjoint septa. Each petal has one arc on each loop and two septa, one on either side. All these edges have positive length. The only meetings are the indicated triple junctions, with angles $120^\circ$. An edge from chamber $i$ to $j$ has constant signed curvature $p_i-p_j$ for the outward normal from $i$ into $j$ (positive for the outward normal of a disk). Film tensions are one. At the reference necklace $E_*$ the center and exterior have pressure zero. The petal pressures $p_i$ are initially unrestricted.

We work either in the plane or with the product of this reference configuration and $(0,H)$ in the free slab $\mathbb R^2\times(0,H)$. Count each interface once, and no boundary area on the plates. Write $\mathcal P$ for relative perimeter and $V_i,V_c$ for petal and central volumes (areas in the plane). In formulas lifting planar areas or lengths to these quantities use the factor $h=1$ in the plane and $h=H$ in the slab. In the slab assume

$$
H<\pi/\sqrt{-\mu_1},
\tag{1}
$$

where $\mu_1<0$ is the bottom Rayleigh quotient of the **planar unconstrained** second variation with the pressure multipliers, defined in §3. The horizontal section is fixed in (1), not rescaled as $H$ varies. The hypotheses and conclusions are local at each reference necklace and fixed allowed height.

For partitions use
$$
d(E,F)=\tfrac12\sum_i |E_i\triangle F_i|
$$
including the exterior and center. This is the measure of the region on which the labels disagree. Take the infimum to define distance to a family. Orbits are under translations and rotations in the horizontal plane, with no relabeling. Local claims are for $d(E,\operatorname{Orb} E_*)$ sufficiently small. Competitors have finite perimeter and finite non-exterior volumes but no imposed topology, connectedness or regularity.

**Theorem A (unconstrained center).** Necessarily $N\ge7$, all $p_i>0$, and the two exposed arcs of petal $i$ have one common supporting circle, of radius $r_i=1/p_i$ and center $P_i$. Consecutive centers satisfy
$$
|P_{i+1}-P_i|^2=r_i^2+r_{i+1}^2-r_i r_{i+1}.
\tag{2}
$$
Nearby closed polygons with these fixed links generate a smooth family $\mathcal F$ of equilibria with the same petal volumes, pressures and perimeter. Its dimension modulo motions is $N-3$. For all competitors with just the petal volumes fixed at their reference values,
$$
\mathcal P(E)-\mathcal P(E_*)\ge c\,d(E,\mathcal F)^2 .
\tag{3}
$$
Here and below, a local family includes the rigid motions: take a small closed patch modulo motions and apply the whole group. The neighborhood in the estimate is chosen smaller than the patch. Equality of perimeter in (3) holds precisely on the family.

**Theorem B (prescribed center).** Keep all petal volumes fixed; write $V_c=V_c^*+\lambda$. Call a reference shape *critical* if there exists a point $C$ such that
$$
|P_i-C|^2-r_i^2=L\qquad\text{for every }i
\tag{4}
$$
with one constant $L$. This is exactly criticality of the central volume on $\mathcal F$. If (4) holds, $L>0$ and the maximum is nondegenerate modulo motions.

* At a noncritical reference shape the local minimizing family $\mathcal M_\lambda$ is the level of $\mathcal F$ at the prescribed central volume, of local dimension $N-4$ modulo motions. The local minimum $P_\lambda$ is $\mathcal P(E_*)$ and the gap is at least $c\,d(E,\mathcal M_\lambda)^2$. This level contains all nearby classical equilibria at those volumes.
* At a critical reference shape, modulo motions there is a single smooth distinguished equilibrium branch through the reference as $\lambda$ varies. For $\lambda<0$ the local minimizers are **instead** the full nearby level of $\mathcal F$, a sphere $S^{N-4}$ modulo motions. The distinguished branch then has a negative second variation. For $\lambda\ge0$ the distinguished branch alone minimizes locally. These are all the nearby classical equilibria, in the sense specified below. The local minimum is $\mathcal P(E_*)$ for $\lambda\le0$ and
$$
P_\lambda=\mathcal P(E_*)+\tfrac12\kappa_*\lambda^2+O(\lambda^3)
\quad(\lambda>0)
\tag{5}
$$
with $\kappa_*>0$ given in §8. With $\mathcal M_\lambda$ the indicated minimizing set and $D=d(E,\mathcal M_\lambda)$, there are constants $c,\epsilon>0$ such that
$$
\mathcal P(E)-P_\lambda\ge c\left(D^4+|\lambda|D^2\right)
\quad\text{if}\quad
|\lambda|<\epsilon,\qquad d(E,\operatorname{Orb} E_*)<\epsilon.
\tag{6}
$$
Both scales in (6) are sharp, uniformly in $\lambda$. Section 10 gives the exact leading local quartic coefficient at zero.

Classical equilibria here are near in the $C^1$ topology of the labeled faces and their common seams, with smooth faces up to those seams, pressure differences giving the signed sums of principal curvatures, $120^\circ$ junctions and, where applicable, orthogonal plate contacts. No symmetry, planarity of horizontal motion, or product requirement is imposed on these equilibria. The estimates are stronger in topology and apply in the stated measure neighborhoods.

In particular, for a regular equal-petal ring at zero pressure the critical sphere collapses to a single orbit at $\lambda=0$. The $N-3$ floppy directions of its **linearized** problem do not give a nontrivial family of nearby equal-volume minimizers at exactly that central volume. This is a local answer to the necklace discussion in [Morgan, p. 2][M] in the stated class. Section 11 explains the distinction from a global question.

## 2. Why the centers coincide; the exact flex family

Orient both loops counterclockwise around their bounded sides. The order of the septa is the same on the two loops: cutting the annulus along one septum gives a disk in which alternating endpoints of two further disjoint crosscuts are impossible. Index the wall between petals $i$ and $i+1$ by $i$, with inner endpoint $X_i^+$, outer endpoint $X_i^-$. Each exposed arc $i$ thus goes from $X_{i-1}^\pm$ to $X_i^\pm$.

Each petal is a simple four-sided chamber, so its sum of integrated outward curvatures is $2\pi-4\pi/3=2\pi/3$. A least-pressure petal with $p_i\le0$ would have nonpositive curvature on every edge, which is impossible. Put $r_i=1/p_i$. Each exposed edge is an arc of a circle of that radius, with initially possibly different centers $P_i^+$ and $P_i^-$ on the two loops. Let $\gamma_i^\pm\in(0,2\pi)$ be their unsigned angular lengths. On the inner loop the bounded side is the central chamber, with junction angle $2\pi/3$ and curvature $-p_i$ on each adjacent arc. On the outer loop the bounded side is the whole cluster, with junction angle $4\pi/3$ and curvature $p_i$. Total turning gives
$$
\sum_i\gamma_i^+=N\pi/3-2\pi,\qquad
\sum_i\gamma_i^-=N\pi/3+2\pi .
\tag{7}
$$
In particular $N>6$. These identities use zero pressure on **both** complementary chambers.

Define
$$
F_i^\pm(x)=\frac{|x-P_i^\pm|^2-r_i^2}{2r_i}.
$$
At a wall endpoint the two exposed normals from its petals are $n_i=\nabla F_i^\pm$, $n_j=\nabla F_j^\pm$ for $j=i+1$. They make angle $\pi/3$; the wall normal from $i$ to $j$ is $n_i-n_j$ by the $120^\circ$ balance. Thus the quadratic $F_i^\pm-F_j^\pm$ vanishes there, has that oriented unit gradient there, and has Hessian $(p_i-p_j)I$. These data determine the same polynomial at both ends. Indeed, along the oriented wall the actual unit normal has derivative $(p_i-p_j)$ times the unit tangent in arclength. Hence the gradient of the polynomial fixed at one endpoint agrees with the actual normal all along the wall, its value remains zero, and it has the required data at the other end. This includes a straight wall: the constant gradient gives the oriented line. Equality at two points alone without the normal information would not suffice.

It follows that $F_i^+-F_i^-=b\cdot x+b_0$ is independent of $i$. If $b\ne0$, then
$$
P_i^- -P_i^+=r_i b,\qquad b\cdot(P_i^++P_i^-)/2=-b_0.
$$
Reflection across $b\cdot x+b_0=0$ would interchange the two lists of centers. At $X_i^+$ the signed cross product $n_i\times n_j$ is $+\sqrt3/2$ because these two left normals on the inner traversal turn through $+\pi/3$. At $X_i^-$ the two right normals turn through $-\pi/3$, so the sign is reversed. The two circle intersections are transverse and distinguished by these signs. The reflection must send each $X_i^+$ to $X_i^-$, not to the other intersection. Along the indicated traversal the inner normals rotate clockwise, the outer ones counterclockwise. Reflection therefore sends each inner arc to the corresponding outer arc, as each angular length is strictly between zero and $2\pi$. This would give $\gamma_i^+=\gamma_i^-$, contradicting (7). Thus $b=0$, the centers agree, and we drop the superscripts on $P_i,F_i$.

Write $e_i=P_{i+1}-P_i$, $l_i=|e_i|$, and let $J$ be rotation by $+\pi/2$. Since $e_i=r_i n_i-r_j n_j$ at either contact, (2) follows. For adjacent indices $i,j$ define $\phi_{ij}$ as the half-angle at $P_i$ of the part of circle $i$ strictly inside disk $j$. Then
$$
\cos\phi_{ij}=\frac{2r_i-r_j}{2|P_j-P_i|},\quad
\sin\phi_{ij}=\frac{\sqrt3\,r_j}{2|P_j-P_i|},\quad
\phi_{ij}+\phi_{ji}=2\pi/3 .
\tag{8}
$$
The height of $X_i^\pm$ from the directed link $e_i$ is $\pm b_i$ with $b_i=\sqrt3 r_i r_{i+1}/(2l_i)$; the foot from either endpoint to the link line is the same, not necessarily on its segment.

The wall is the part of $F_i=F_j$ in the two disks. It initially enters their interiors, since the outgoing wall tangent from the junction has negative scalar product with both exposed outward normals. It cannot cross either circle again before the other endpoint, by the two-intersection property. On circle $i$ the two arcs leaving the endpoints of this wall into the exposed edges run into the complement of the circular subarc covered by disk $j$, by the same angle test. Neither can traverse the other endpoint because the network is embedded. Thus neither exposed arc intersects the open covered subarc. Applying this to both neighbors, the two gaps between the exposed arcs are precisely those two covered subarcs: each covered subarc joins the indicated pair of endpoints in the complement of the exposed arcs. The two cuts are disjoint simple chords or curved crosscuts of disk $i$, so the closed caps bounded by them and the two respective gaps are disjoint. The petal is the disk with these caps removed, up to boundaries; the cap at $j$ is the side $F_j\le F_i$ within the disk. These facts use the stated simple topology; no inequality involving nonneighboring **untrimmed** disks is assumed.

Put $\beta_i=\phi_{i,i-1}+\phi_{i,i+1}$. The sector between the two neighboring center rays on the inner side has angle
$$
\theta_i=\beta_i+\gamma_i^+,\qquad
\gamma_i^-=2\pi-\theta_i-\beta_i,\qquad
\beta_i<\theta_i<2\pi-\beta_i.
\tag{9}
$$
Indeed the positive angular sweep from the outgoing link direction to the ray toward $P_{i-1}$ goes through the first half-cap, inner exposed arc and second half-cap, using the signs of $X_i^\pm$ just established. The signed turn from $e_{i-1}$ to $e_i$ is $\delta_i=\pi-\theta_i$ with $|\delta_i|<\pi-\beta_i$. By (7),(8) these turns sum to $2\pi$. In particular the links are not all parallel. We do not require the center polygon to be embedded in order to use its signed area.

The system (2) has independent differentials in the centers: a dependence would require scalar multiples of the successive links all to equal one common vector, which must be zero. Thus at fixed radii it gives a smooth $N$-dimensional family, or $N-3$ modulo motions. It also permits smooth local choices of centers as the radii vary. Nearby data reconstruct the same embedded network by these circles, intersections and wall arcs. Positive lengths, transversality, and separation away from the finitely many vertices ensure persistence of the topology. With radii fixed, the petal areas are constant because the two disjoint caps of each disk depend in area only on their two radii. The energy is also constant, either by (9) and fixed wall lengths, or by the first variation with central pressure zero. This defines $\mathcal F$.

## 3. The planar Hessian: exact kernel and index

Write $Q$ for the Hessian of $\mathcal P-\sum_i p_i V_i$, summing over petals. In this section take the plane. Assign each edge $a$ an oriented unit normal $\nu_a$, its corresponding signed curvature $k_a$, and a scalar normal speed $u_a\in H^1(a)$. Compatibility means at each vertex $v$ that the three endpoint values are $\nu_a\cdot Y_v$ for a single $Y_v\in\mathbb R^2$, necessarily unique. Use the norm squared $\sum_a\int_a(u_a^2+|u_a'|^2)$ on this space. With $t_{va}$ pointing from the vertex into the edge,
$$
Q(u)=\sum_a\int_a (|u_a'|^2-k_a^2u_a^2)
 +\sum_v\sum_{a\ni v}k_a (\nu_a\cdot Y_v)(t_{va}\cdot Y_v).
\tag{10}
$$
This is equivalently the triple-edge form of [BM, Theorem 2][BM]. To see the signs directly, the first variation after subtracting volumes has interior coefficients curvature minus pressure jump and endpoint force $-\sum_a t_{va}$. At equilibrium, linearizing the constant-curvature requirement gives $-u''-k_a^2u$, and the derivative of the outgoing unit tangent is $(\partial_{t_{va}}u_a-k_a t_{va}\cdot Y_v)\nu_a$. Indeed $D_t\nu=k_a t$, $D_t t=-k_a\nu$; differentiating the parametrized curve and renormalizing gives this tangent formula and differentiation of curvature gives the interior formula. Integrating by parts gives (10). The endpoint matrix $\sum k_a\nu_a\otimes t_{va}$ is symmetric because upon choosing consistent quarter-turn normals the signed pressure differences telescope. This proves also that the kernel of the **bilinear form** consists of the Jacobi solutions $u_a''+k_a^2u_a=0$ with linearized force balance at every vertex. The traces $Y_v$ can be tested independently. For three unit tangents at $120^\circ$ linearized balance is equivalent to a common infinitesimal rotation.

Set $\mu_1=\inf_{u\ne0}Q(u)/\sum_a\int_a u_a^2$ without any volume condition. The endpoint trace inequality gives $Q\ge c\|u\|_{H^1}^2-C\|u\|_{L^2}^2$. Compact embedding on the finite intervals gives a lowest eigenvalue, discrete spectrum, and finite index.

**Kernel.** On each exposed arc a Jacobi solution is uniquely the normal part of a center translation $A_i^\pm\in\mathbb R^2$, since the two components of the rotating normal form a fundamental system on any positive circular arc. There is no restriction here on the arc being shorter than a semicircle. At an endpoint with velocity $Y$, the normal derivative under this variation is $(Y-A_i^\pm)/r_i$ (here derivative means variation in time). The vector is tangent by compatibility; the formula follows also from the tangent formula above. Therefore preserving the angle of the incident exposed normals implies
$$
e_i\cdot(A_{i+1}^\pm-A_i^\pm)=0.
\tag{11}
$$
Indeed $e_i=r_i n_i-r_j n_j$ rotates infinitesimally as a whole.

Conversely a pair satisfying (11) moves the two centers infinitesimally preserving their distance; it is the restriction to that pair of an infinitesimal rigid motion. The moved contact intersection has the unique velocity dictated by its two exposed normal speeds. The resulting wall normal speed, oriented from $i$ to $j=i+1$, is
$$
p_i(x-P_i)\cdot A_i^\pm-p_j(x-P_j)\cdot A_j^\pm,
\tag{12}
$$
by differentiating $F_i-F_j=0$ whose gradient has norm one on the wall. It solves the Jacobi equation, and its value and derivative at that end are forced by compatibility and the common infinitesimal rotation. Uniqueness for the Cauchy problem implies (12) from the two ends agrees on the entire wall.

Let $D_i=A_i^+-A_i^-$. On a curved wall equality of the affine expressions forces $p_iD_i=p_jD_j$ orthogonal to $e_i$, by comparing linear and constant terms. On a straight wall $p_i=p_j$, equality along its tangent implies $D_i-D_j$ parallel to $e_i$; by (11) this difference also is perpendicular to $e_i$. Hence the same conclusion follows. Around the cycle the common vector must vanish. Thus the kernel is **exactly** the center motions satisfying (11) with $A_i^+=A_i^-$; conversely (12) realizes every such motion. Its dimension is $N$.

**Index at equal unit radii.** First take all $r_i=1$. By (9) both exposed angles are less than $2\pi/3$. The zero-endpoint form is strictly positive on each arc and on each straight septum. Minimize for fixed compatible endpoint data; the remaining finite form uses the same center vectors $A_i^\pm$ for the Jacobi interpolants, but now **without** (11). They are independent coordinates because each exposed arc has nonparallel endpoint normals. Write $A_i^\pm=T_i\pm D_i$ in this calculation (here $D_i$ is the half-difference).

For a link write $e=e_i$ (unit), $n=Je$, $j=i+1$, and subscripts $e,n$ for components. At endpoint $\sigma=\pm1$ the exposed normal speeds are
$$
u_i^\sigma=A_i^\sigma\cdot(e+\sigma\sqrt3\,n)/2,\qquad
u_j^\sigma=A_j^\sigma\cdot(-e+\sigma\sqrt3\,n)/2,\qquad
w^\sigma=u_i^\sigma-u_j^\sigma .
$$
The endpoint contribution of (10) is $((u_i^\sigma)^2+(u_j^\sigma)^2-2(w^\sigma)^2)/\sqrt3$. Integrating the Jacobi terms by parts on the exposed arcs, and interpolating the wall linearly over length $\sqrt3$, gives the contribution to $\sqrt3 Q$ from the link:
$$
2\sum_\sigma (u_i^\sigma A_{i,e}^\sigma-u_j^\sigma A_{j,e}^\sigma)
 -(w^++w^-)^2 .
$$
For example the conormal on arc $i$ at this end is $(\sqrt3 e-\sigma n)/2$. Expanding and completing squares, the terms $2\sqrt3(-T_i\times D_i+T_j\times D_j)$ telescope around the cycle. The total becomes
$$
\sum_i\left[e_i\cdot(T_i-T_{i+1})+\sqrt3\,Je_i\cdot(D_i+D_{i+1})\right]^2
+\sum_i\left[8(D_i\cdot e_{i-1})^2+8(D_i\cdot e_i)^2-12|D_i|^2\right].
\tag{13}
$$
The $T$-map onto the $N$ link coordinates is surjective by independence of the link differentials. Each remaining local matrix has eigenvalues $-4\pm8|\cos\theta_i|$ with opposite signs by (9). The index is $N$.

**Continuation to unequal radii.** To preserve the index it suffices to connect the **forms**; no assumption about a path of embedded necklaces is needed. By (8),
$\cot\phi_{ij}=(2p_j-p_i)/(\sqrt3\,p_i)$, so
$$
\beta_i<\pi\quad\Longleftrightarrow\quad p_{i-1}+p_{i+1}>p_i.
$$
The positive pressure cone with these inequalities is convex. The capacities $c_i=\pi-\beta_i$ sum to $N\pi/3$. First interpolate the turns at fixed pressures to $\delta_i=(6/N)c_i$, preserving their sum and $|\delta_i|<c_i$. Next interpolate pressures to all ones, using these same proportional turns at each step.

Precisely, choose successive oriented link vectors of lengths (2) and these turns. The directions close because the total turn is $2\pi$. Place the centers successively on the infinite chain, so $P_{i+N}=P_i+B$ for a possibly nonzero translation $B$. The local arcs have the lengths and endpoint directions from (8),(9), using lifts to adjacent periods at the closing link. The wall is the arc inside both disks; its length is the continuous short-arc expression
$$
2\arcsin(|p_i-p_j| b_i)/|p_i-p_j|
$$
with straight limit $2b_i$. Indeed $|p_i-p_j| b_i<\sqrt3/2$ by (2), and the chosen arc varies continuously from the straight segment, so cannot switch to the long arc. Equivalently its tangent into the disks at a contact has positive component toward the other contact. Use these data in (10) on **one abstract period**; ignore any unintended intersections. Compatibility, balance and (12) are local and invariant under the period translation. Periodic Jacobi speeds give the same vectors $A_{i+N}^\pm=A_i^\pm$ in translated coordinates. Hence the kernel proof applies verbatim: the $N$ scalar link conditions on periodic center velocities stay independent because the turns of absolute value less than $\pi$ sum to $2\pi$. We are varying the coefficients of forms, not asserting this path consists of geometric competitors.

All lengths stay positive. After rescaling intervals to unit length and identifying endpoint data by $Y_v$ with the zero-trace parts unchanged, the forms vary continuously in bounded-form norm on a common $H^1$ space. They are uniformly coercive after addition of a sufficiently large $L^2$ term by trace interpolation. The min-max principle, or continuity of the shifted compact resolvents, thus gives continuity of each ordered eigenvalue. Constant kernel dimension prevents any index change: near each parameter the adjacent nonzero eigenvalues stay away from zero. This proves index $N$ and $\mu_1<0$ for the original necklace.

## 4. The pressure response removes all negative directions

Allow the $p_i$ to vary, reconstructing nearby equilibrium necklaces by §2 with central pressure fixed at zero. Write $A_i$ now for the **area** of petal $i$. This depends only on its radius and those of its two neighbors. For a neighbor $j$ we have
$$
\partial A_i/\partial r_j<0 .
$$
In fact the cap is cut by $F_i-F_j=0$ with unit gradient, and the retained side has $F_i-F_j\le0$. Hold center $i$ fixed and place $P_j=P_i+l e$ with fixed unit $e$ and $l$ from (2); rotating the cap has no effect on its area. On the moving interface, for $z=(x-P_j)/r_j$,
$$
\partial_{r_j}F_j=-\tfrac12(1+|z|^2)-l' z\cdot e<0,\qquad
l'=(2r_j-r_i)/(2l),\quad |l'|<1 .
$$
This derivative is the speed outward from the retained part. Its line integral gives the area derivative; the disk boundary is fixed and the contacts are transverse. Thus $S=(\partial A_i/\partial p_j)$ has nonnegative off-diagonal entries. Homogeneity gives $S p=-2A$.

For the equilibrium speed $Z_j$ from varying $p_j$, differentiation of stationarity gives the polarized identity
$$
Q(Z_j,u)=dA_j[u]
$$
for every compatible speed. One may differentiate the first variation in the chart of §7, or use the differentiated curvature and balance equations in (10). Hence $S$ is symmetric, and $\operatorname{diag}(p)\,S\,\operatorname{diag}(p)$ is strictly negative definite: its off-diagonals are nonnegative and its row sums are $-2p_i A_i<0$. The $Z_j$ span a negative space of dimension $N$. Its form-orthogonal complement is exactly the space of petal-area-preserving speeds; by §3 the form there is nonnegative with kernel just the fixed-link motions. This last conclusion uses the direct decomposition with the nondegenerate negative space, so there are no additional constrained null directions.

In the slab the Hessian is the integral in the vertical variable of (10) plus $\sum_a\int|\partial_z u_a|^2$, from the flat free-boundary formula [BM]. The compatibility holds at each height; the constraints involve only the vertical means. Neumann expansion, or the sharp interval Poincaré inequality on the mean-zero part, proves that (1) gives the identical constrained kernel and positivity transverse to it. If $H>\pi/\sqrt{-\mu_1}$ the first cosine times a lowest planar eigenfunction gives instability even with the central volume fixed. Such compatible speeds can be realized in the chart of §7 with first-order volumes corrected exactly by a finite implicit-function adjustment. We make no nonlinear claim at equality in (1). For the regular case, [the full Fourier calculation][F] evaluates this threshold more explicitly; it is not needed in the index proof here.

## 5. The volume on the flex family

Use signed area $\mathcal A(P)=\frac12\sum P_i\times P_{i+1}$ of the center polygon. The actual central area on the fixed-link family is
$$
A_c(P)=\mathcal A(P)-\frac12\sum_i l_i b_i
                 -\frac12\sum_i r_i^2(\theta_i-\beta_i).
\tag{14}
$$
Indeed integrate $\tfrac12 x\times dx$ over the inner loop. Arc $i$ contributes $\tfrac12 P_i\times(X_i^+-X_{i-1}^+)-\tfrac12r_i^2\gamma_i^+$. Summation uses $e_i\times(X_i^+-P_i)=l_i b_i$ and (9). For unequal radii the angle term is essential.

Take local link arguments $\omega_i$, so $de_i=Je_i\,d\omega_i$, with closure $\sum Je_i\,d\omega_i=0$ and modulo translations. Since $d\theta_i=d\omega_{i-1}-d\omega_i$, (14) gives
$$
dA_c=\frac12\sum_i
\left[(|P_{i+1}|^2-r_{i+1}^2)-(|P_i|^2-r_i^2)\right]d\omega_i .
\tag{15}
$$
For the area term differentiate $\frac12\sum_{i<j} e_i\times e_j$ with the first center as origin; changing origin in (15) adds a multiple of the closure differential. The differential of closure has rank two. Its multiplier equation is therefore exactly (4), with a unique $C$ since the links are not all parallel.

At a critical shape the common power is positive. Otherwise $C$ is in all the closed disks. At an index maximizing $F_i(C)$ the point $C$ then lies in **both** closed caps of disk $i$, impossible by §2. Here the use of closed caps rules out $L=0$ too.

We give the argument that criticality is a strict nondegenerate maximum. Relative to directed link $i$ the point $C$ has the same projected foot as $X_i^\pm$ by equality of powers. Its signed height $y_i$ thus satisfies $y_i^2=L+b_i^2$. For a link at $P_i$ directed toward neighbor $P_j$, the unsigned angle from that ray to $C-P_i$ is
$$
\psi_{ij}(L)=\arccos\left(\frac{r_i}{\sqrt{r_i^2+L}}\cos\phi_{ij}\right).
\tag{16}
$$
If $y_{i-1}$ and $y_i$ had opposite signs, both neighboring rays from $P_i$ would see $C$ on the same side, so their smaller angle would be $|\psi_{i,i-1}-\psi_{i,i+1}|$. But $x\mapsto\arccos(a\cos x)$ has derivative of magnitude less than one for $0<a<1$. This difference is at most $|\phi_{i,i-1}-\phi_{i,i+1}|<\beta_i$, contradicting (9). Thus all signs agree.

The sum $\psi_{i,i-1}+\psi_{i,i+1}$ is less than $\pi$: the corresponding $\phi$ sum is less than $\pi$ and the map in (16) is increasing and commutes with reflection about $\pi/2$. If all signed heights were negative, every $\theta_i$ would be $2\pi$ minus this sum, making all turns negative. Hence all are positive and $\theta_i$ is exactly the sum. In particular
$$
\sum_i [\pi-\psi_{i,i-1}(L)-\psi_{i,i+1}(L)]=2\pi .
\tag{17}
$$
For fixed radii the left side decreases from $N\pi/3$ to zero, with strictly negative derivative for $L>0$. Indeed as $a=r_i/\sqrt{r_i^2+L}$ decreases each pair sum in (16) increases: $x\mapsto x/\sqrt{1-a^2x^2}$ is strictly increasing and odd, and the two cosines of the $\phi$ angles have positive sum. The solution $L$ is unique and varies smoothly with the radii.

## 6. No further degeneracy at the critical configuration

We first show nondegeneracy modulo rigid motions. On the closure manifold in the $\omega_i$ coordinates a tangent vector in the Hessian kernel of (14) must linearize (4), allowing $C,L$ to vary. In detail, the one-form of coefficients in (15) with origin shifted to $C$ vanishes entrywise at criticality. Differentiating it along a kernel vector with $C$ held fixed produces a covector annihilating the tangent space to closure. Thus one can cancel it by some $\dot C$ since the extra entries are $-\dot C\cdot e_i$, spanning that annihilator. Consequently the quantities $|P_i-C|^2-r_i^2$ have a common derivative $\dot L$.

All the angle identities leading to (17) now hold to first order: equal powers to first order give the same projected feet to first order, and the nonzero heights have the positive signs. Differentiating (17) forces $\dot L=0$. Thus all turns have zero derivative, so the link arguments change by just a common rotation. This proves the asserted nondegeneracy.

For the sign, connect the critical polygon to an equal-radius one algebraically. For any positive pressures satisfying the strict neighbor inequalities of §3 solve (17) for $L>0$. Place vertices at distances $\sqrt{r_i^2+L}$ from a common origin using positive successive angles
$$
\Gamma_i=\pi-\psi_{i,i+1}-\psi_{i+1,i}.
$$
Each is a genuine angle in $(0,\pi)$: erect the point over the contact foot of the link at height $\sqrt{b_i^2+L}$. This gives precisely the triangle with these two radial lengths and base $l_i$, the other angles being (16). Equation (17) gives $\sum\Gamma_i=2\pi$. These points form a closed polygon with positive heights, $\theta_i=\psi_{i,i-1}+\psi_{i,i+1}$ strictly between $\beta_i$ and $\pi$, and (4) holds. This construction recovers any actual critical polygon up to motions. It is enough for continuation of (14) on the smooth link spaces; no embedding of the associated foam is assumed along the path. Nondegeneracy applies along the entire path by the argument just given. Hence the sign count cannot change as pressures are interpolated to all ones.

For equal radii the polygon is regular and the last two terms in (14) are constant on the fixed-link family. It maximizes signed area: identifying the plane with the complex numbers, write $P_j=\sum_{k=0}^{N-1}a_k e^{2\pi\mathrm{i}jk/N}$. Then
$$
\sum|e_i|^2=4N\sum_{k>0}\sin^2(\pi k/N)|a_k|^2,\qquad
\mathcal A(P)=N\sum_{k>0}\sin(\pi k/N)\cos(\pi k/N)|a_k|^2 .
$$
The largest ratio of the coefficients is at $k=1$. This proves the maximum and hence negative definiteness on the quotient by nondegeneracy. The same holds for the central volume $h A_c$. The result is about actual embedded reference configurations; we have not assumed that every abstract prescription of pressures produces one.

## 7. A chart, a gauge and transverse estimates

We give the analytic details needed to turn the kernel calculation into a local variational result. In particular, a small movement of the seams must not require uncontrolled tangential derivatives.

**A common chart.** Parametrize each reference edge by arclength $t$, writing $\gamma_a,\tau_a,\nu_a$ for position, directed tangent and chosen normal. In the slab retain the vertical coordinate $z$. The unknowns $u_a(t,z)$ satisfy just the linear compatibility of §3 on the endpoint traces at each height. In the plane omit $z$. For small $C^1$ functions put
$$
x_a(t,z)=\gamma_a(t)+u_a(t,z)\nu_a(t)+(Tu)_a(t,z)\tau_a(t).
\tag{18}
$$
The vertical coordinate of a point is unchanged. Here is a linear choice of $T$. At each vertex fix a left inverse to $Y\mapsto(\nu_a\cdot Y)_{a\ni v}$. At distance $t'$ from that vertex apply this inverse to the three values of $u$ at the **same** arclength distance $t'$ on their respective edges, at the same height. Take the component along the endpoint directed tangent of the edge being parametrized, and multiply by a smooth cutoff equal to one near the vertex, supported at distances less than a quarter of any edge length. Add the contributions from the two ends. This gives the exact common displacement at the vertex and is bounded in $C^1$, $H^1$, $L^1$ and the higher Hölder spaces used below. In particular no vertical derivative of a mere boundary trace is used.

These maps parametrize precisely the small $C^1$ deformations of the labeled network as faces with common seams. To spell out surjectivity, take the horizontal slices of a nearby network. All faces are transverse to horizontal slicing and the seams are graphs over height. Locally extend each sliced edge a short way beyond its endpoints, still $C^1$ close to the extended reference edge. For instance, in a graph over arclength and height with endpoint $t=\sigma(z)$, extend the graph function $f$ across the end by $2 f(\sigma(z),z)-f(2\sigma(z)-t,z)$. In the moving frame at $\gamma_a(t)$ solve for the normal component $G_a(t,w,z)$ of the nearby curve at a small tangential offset $w$. The ordinary graph theorem applies uniformly; $G_a(t,0,z)$ tends to zero in $C^1$ and $|\partial_w G_a|$ is uniformly small when the neighborhood and offsets are small, because at the reference edge this derivative vanishes at $w=0$. Solve $u_a=G_a(t,(Tu)_a,z)$ by contraction, either for the triple at a given vertex distance or on an individual uncoupled portion. The matrices in the finite implicit systems are uniformly invertible. Differentiation gives $C^1$ convergence to zero. At the vertex itself the actual common displacement provides a solution of this system and hence is the one obtained. Along the edge the resulting maps are regular, increasing in projected arclength and joining the actual endpoints, so no artificial extension is retained. This construction also gives smooth chart dependence along smooth finite-dimensional families (use smooth extensions then). Conversely small data in (18) retain embeddedness, by the original transverse angles and separation off the junctions.

Write $\mathcal H$ for the compatible $H^1$ space, in the slab the sum of $H^1$ spaces on the parameter rectangles with trace compatibility. The functionals $\mathcal P,V_i,V_c$, and horizontal smooth moment integrals over the labeled chambers, are smooth in a small $C^1$ ball. Their second derivatives are bounded bilinear forms on $\mathcal H$, continuous in that operator norm as the graph varies in $C^1$. Indeed the area integrand is $|x_t|$ or
$\sqrt{|x_t|^2+(x_t\times x_z)^2}$, away from degeneracy. Volumes and moments use the planar boundary integral of a smooth primitive in each slice by Green's formula. Differentiating these integrals twice gives bounded coefficients multiplying the functions, $T$ applied to them, and their first derivatives in pairs. The claims follow by Cauchy–Schwarz. The Hessians at equilibrium are (10) and its slab version since the vertex displacements there are compatible, and tangential components disappear in the stationary second derivative. Also
$$
d(E(u),E(v))\le C\|u-v\|_{L^1}
\tag{19}
$$
by interpolating linearly between the two chart inputs. The volume swept by the faces bounds the label difference; the surface elements are uniformly bounded and the moving velocity is bounded pointwise by the absolute normal and tangential increments, with $T$ bounded in $L^1$.

**Gauge.** Let $\mathcal K$ be the $N$-dimensional kernel from §§3–4, also in the slab using (1). Use $N$ real moments of the form $\sum_i\int_{E_i} f_i(x)$ minus their reference values, with smooth compactly supported horizontal test functions. They are Lipschitz for $d$. Choose their differentials to be independent on $\mathcal K$. This is possible because a nonzero kernel speed is detected on some open edge interior by a bump on one incident label. By linear combinations choose the first three, $M_{\rm rig}$, to give coordinates on infinitesimal rigid motions. Call the rest $M_{\rm sh}$, of number $k=N-3$. After a unique small horizontal motion put $M_{\rm rig}=0$. Indeed the moment map under motion is smooth in the motion parameters by moving the **test functions**, with derivatives continuous under $d$ convergence. Its three-by-three derivative is invertible at the reference. This gives a uniform local gauge also for nonsmooth partitions near the reference. The labeled stabilizer is trivial since a motion fixing the petals fixes the distinct adjacent circle centers. If motions of partitions converging to $E_*$ give another sequence converging to $E_*$, translations remain bounded by positive finite volumes in a bounded region, and every limit is in the stabilizer. Thus the local gauge suffices after bringing a configuration close to this reference representative.

On $\mathcal F$ in this gauge, $M_{\rm sh}$ is a smooth local parametrization by the kernel calculation. Write $\Phi$ for the corresponding chart functions. At a critical reference use smooth coordinates $\xi$ on the shape-moment space with $\xi=0$ at the reference such that
$$
V_c(\Phi(\xi))=V_c^*-|\xi|^2 .
\tag{20}
$$
They exist by §§5–6 and the finite-dimensional Morse lemma. Here the volume, not just the cross-sectional area, is used. At a noncritical reference instead use coordinates whose first entry is $V_c(\Phi)-V_c^*$. These coordinate changes can be applied to the measured shape moments of **any** nearby partition in the gauge, whether or not it is a necklace.

**Transverse coercivity.** Denote the petal-volume list together with all $N$ moments by $B$. Its differential is onto: the petal-volume differentials are independent by interior bumps on the outer edges, and the moments can then be independently adjusted on $\mathcal K$. At a critical reference the enlarged list $\widehat B=(B,V_c)$ is also onto. Indeed all volumes taken together have independent differentials, using one inner-edge bump as well, and at criticality the center too vanishes to first order on $\mathcal K$. The distinction is important at the fold: the center is critical **on the flexes**, not redundant on the whole speed space.

The Hessian of the Lagrangian at the reference is coercive on the kernel of either relevant list differential. On the petal-volume tangent space it is nonnegative with only $\mathcal K$ as null space, and the moments exclude that kernel. The quantitative $H^1$ estimate follows by compact embedding and trace interpolation: a sequence of unit $H^1$ norm with form tending to zero has a weak limit in the subspace, strong $L^2$ convergence and strong $L^2$ convergence of endpoint traces or seam traces. The limit must be zero, contradicting the trace lower bound for the form. The same argument applies on the slab rectangles.

We record two consequences. Suppose $b$ is one of the two lists, $v$ is small, and $\mathcal P'(v)=\Lambda_v b'(v)$ with multipliers close to the reference ones (the petal pressures and otherwise zero). For $u$ small and $b(u)=b(v)$ one has
$$
\mathcal P(u)-\mathcal P(v)\ge c\|u-v\|_{\mathcal H}^2.
\tag{21}
$$
Furthermore no other such nearby $u$ can be stationary on this fiber. In detail, writing $w=u-v$, the norm of $b'(0)w$ is at most $o(1)\|w\|_{\mathcal H}$ by the differentiated integral bounds. Projecting away this error by a fixed finite-dimensional right inverse of $b'(0)$ proves coercivity on $w$ for the Hessian of $\mathcal P-\Lambda_v b$ along the small segment. Taylor integration proves (21). If $u$ is stationary on the fiber, the multipliers $\Lambda_u$ exist by surjectivity and are close to the reference ones by testing on the same finite family. Pair the difference of the gradients of $\mathcal P-\Lambda_v b$ at $u,v$ with $w$. Its left side is at least $c\|w\|_{\mathcal H}^2$, while its value is $(\Lambda_u-\Lambda_v)b'(u)w=o(1)\|w\|_{\mathcal H}^2$ because $b'(u)w=O(\|w\|_{\mathcal H}^2)$. This proves uniqueness.

With $b=B$ use $v=\Phi$ at the same shape moments in the gauge. This proves (3) for small graphs by (19). At noncriticality, if $V_c(u)=V_c^*+\lambda$, the first shape coordinate of $v$ differs from $\lambda$ by at most $C\|w\|_{\mathcal H}$. Moving it to $\lambda$ gives the claimed quadratic estimate to the level. In both applications all comparisons are uniform for sufficiently small data. At a noncritical shape one can also replace the first of the changed shape coordinates in $B$ by the central volume. On the flexes the first coordinate was chosen to measure precisely that volume change in the gauge. Thus the modified list differential is onto and its kernel still excludes $\mathcal K$: use the petal bumps, then adjust on $\mathcal K$, first the rigid moments and then the gauge shape coordinates. The preceding proof of (21) and uniqueness applies to this modified list. On each nearby prescribed-volume fiber with the remaining moments fixed in the gauge a flex realizes the data, so a classical equilibrium must be this flex. At a critical reference a transverse minimization with the **additional** volume constraint is needed.

## 8. The reduced energy and the pressure-changing branch

Work at a critical reference. In the gauge prescribe the petal volumes, $V_c=V_c^*+\lambda$, and shape moments corresponding to $\xi$, so the entire list $b=\widehat B$ is fixed. We claim there are smooth families of smooth **planar** graph functions $v=v(\lambda,\xi)$ and multipliers $\Lambda(\lambda,\xi)$, giving these data and solving
$$
\mathcal P'(v)=\Lambda b'(v)
\tag{22}
$$
even against all slab variations in the slab case. Their values at $(0,0)$ are the reference and its multipliers.

Here are details of the implicit function argument. On planar functions write the full first variation of the Lagrangian as an interior function on each interval and a linear functional of the two-component test displacement at each vertex, by integrating the test derivatives by parts. This is valid also for (18): a term in $T$ is a finite sum of smooth cutoffs times a value at the same arclength distance on another edge, so changes of variables give ordinary interval integrals. The cutoffs vanish near their artificial endpoints. The equations that these interior and vertex coefficients vanish, together with the prescribed list, are a smooth map from compatible piecewise $C^{2,\eta}$ functions and finite multipliers to piecewise $C^{0,\eta}$ functions, vertex loads and list values, for fixed $0<\eta<1$. No derivative equality across incident edges is imposed. All planar integrals are multiplied by $h$.

The linearization in function and multiplier variables at the base is the bordered problem
$$
Q_h(w,\cdot)-\dot\Lambda\, b'(0)=\text{given loads},\qquad
b'(0)w=\text{given data},
$$
where $Q_h=h Q$ on planar functions. It is an isomorphism. Indeed, use a finite smooth right inverse to prescribe the data, then solve on $\ker b'(0)$ by coercivity and the Hilbert space representation theorem. The residual functional uniquely determines $\dot\Lambda$ by surjectivity. The solution is $C^{2,\eta}$ on the closed intervals: the interior equations from (10) are scalar constant-coefficient second order equations with the prescribed Hölder right sides and smooth volume and moment densities. Starting with $H^1$ gives continuous values, then continuous second derivatives, and finally the stated Hölder regularity. Integration by parts gives the specified endpoint loads. This gives bijectivity, and bounded inverse by the bounded inverse theorem. The implicit function theorem applies. For the use of interior normal tests at a nearby planar graph, note that the normal projection of the differential of (18) onto the **actual** normal is a diagonal factor close to one times the test input plus a small coefficient times $T$ of that input. On each triple of coupled edge distances this is an invertible matrix; off those collars it is scalar. At a vertex it takes the two-dimensional compatible trace space onto the new compatible space by the same physical displacement. Thus all interior normal tests, and arbitrary junction displacements, are available (or follow by $C^1$ approximation). Smoothness in the edge variables also follows from (22): on the open edges the curvature is a smooth prescribed function of horizontal position from the multipliers and moment densities. Thus the arclength parametrizations are smooth up to each endpoint by the curvature ODE, and the smooth chart construction applies. For a planar graph the first variation in (18) on any slab test uses just its vertical mean; the vertical derivative of the area integrand with respect to $x_z$ is zero at $x_z=0$. This proves (22) on the full speed space. Estimate (21) and its uniqueness statement thus apply without assuming a product competitor.

By uniqueness at the zero-pressure shapes,
$v(-|\xi|^2,\xi)=\Phi(\xi)$. The reduced energy $E(\lambda,\xi)=\mathcal P(v(\lambda,\xi))$ is constant there, and its first derivative in $\lambda$ there vanishes because the petal volumes are fixed and the center and moment multipliers vanish. Taylor expansion in $\lambda$ with integral remainder gives the **exact factorization**
$$
E(\lambda,\xi)=\mathcal P(E_*)+(\lambda+|\xi|^2)^2 A(\lambda,\xi)
\tag{23}
$$
with $A$ smooth and $A(0,0)=\kappa_*/2>0$. In fact
$$
\kappa_*=\min\{Q_h(X): dV_i[X]=0\text{ for all petals},\quad dV_c[X]=1\}
\tag{24}
$$
over planar functions. To see this, take $X=\partial_\lambda v(0,0)$; it has zero moment derivatives. Differentiating (22) makes it form-orthogonal to the kernel of all list differentials, and any other test in (24) can have its moments cleared by adding a kernel motion without changing its form value. Thus $X$ minimizes. Its form value is strictly positive as no kernel motion changes central volume to first order. The constrained second derivative of (23) at zero is exactly $Q_h(X)$ by stationarity with zero central multiplier. This proves (24).

**Equilibria.** A nearby classical equilibrium, put in the gauge, must equal the solution of (22) for its measured data by the uniqueness on each fiber. The first variation against any compatible graph variation follows directly by integration by parts on the faces, using force balance and orthogonal plate contacts. Conversely, for the solution of (22), stationarity at the prescribed volumes is equivalent to $\nabla_\xi E=0$. Indeed the shape moments have invertible derivative in $\xi$, so vanishing of this gradient sets their multipliers to zero. The remaining rigid moment multipliers vanish by testing rigid motions, which leave every volume and the perimeter unchanged and give an invertible rigid moment derivative. With only the volume multipliers left, the planar graph is a classical equilibrium by interior normal tests and arbitrary junction displacements in (18), and the slab extension has orthogonal contacts.

Write $\Delta=\lambda+|\xi|^2$. By (23) the reduced gradient is
$$
\Delta(4A\,\xi+\Delta\nabla_\xi A).
$$
The second factor has invertible $\xi$ derivative at the origin, so it vanishes on exactly one smooth branch $\xi_*(\lambda)=O(\lambda)$ nearby. On this branch the central pressure is the derivative of its perimeter with respect to the central volume by (22), hence $\kappa_*\lambda+O(\lambda^2)$. For $\lambda<0$ its shape Hessian is negative definite, since $\Delta<0$ there and the derivative of the second factor is close to $4A(0,0)I$. The only other solutions are the zero-pressure sphere $\Delta=0$ for $\lambda<0$, meeting the branch at zero. In particular there are no additional nearby nonplanar classical equilibria satisfying the hypotheses.

**Quantitative comparison.** Let $t=|\xi|$ and set $\rho=\sqrt{-\lambda}$ if $\lambda<0$. On that side the gap in (23) is comparable to
$$
(t-\rho)^2(t+\rho)^2\asymp |t-\rho|^4+|\lambda|\,|t-\rho|^2 .
$$
At zero it is comparable to $t^4$. On the positive side the shape Hessian is bounded below and above by positive multiples of $(\lambda+|\xi|^2)I$: its leading terms are $4A\Delta I+8A\xi\xi^t$, with error $O(\Delta|\xi|+\Delta^2)$. Integrate along the segment from $\xi_*(\lambda)$ to $\xi$ to obtain two-sided bounds by positive multiples of
$$
|\xi-\xi_*(\lambda)|^4+\lambda|\xi-\xi_*(\lambda)|^2 .
$$
Indeed the weighted integral of $|a+s b|^2$ on $0\le s\le1$ with weight $1-s$ bounds $|b|^2$ below by a positive multiple after minimizing over $a$, and $|\xi_*|=O(\lambda)$ gives the upper bound. This proves (5) and the minimizing-set description in the reduced problem.

For a small graph $u$ on the same fiber, (21) adds a lower bound by $c\|u-v\|_{\mathcal H}^2$ to the reduced gap. By (19) its distance to the minimizing set is bounded by a constant times $\|u-v\|_{\mathcal H}$ plus its reduced coordinate distance to the minimizing sphere or point. This proves (6) for small graphs, uniformly. For matching upper paths use $v$ itself: move radially outward from the sphere on the negative side, or a fixed direction from the point on the other side. The physical distance to the minimizing set is also bounded **below** by a positive constant times the reduced distance, since the recentered shape moments and the coordinate change are locally Lipschitz in $d$. Here the recentering parameters are Lipschitz by the uniform invertible rigid moment derivative, and once recentered the moments are bounded smooth tests transported by those motions. The stabilizer observation in §7 deals with the infimum over all motions. These upper paths are therefore sharp on the claimed scales.

For the regular equal-petal example, (4) holds by the concentric geometry, and the distinguished branch is the usual regular flower by uniqueness. Writing $r_{\rm disk}$ for the common radius at zero pressure, formula (1) of [F] or the elementary sector formulas give
$$
\kappa_*=\frac{1}{2r_{\rm disk}}
   \left(\frac1{V_c^*}-\frac1{V_c^*+N V_p}\right).
\tag{25}
$$
Indeed along that family the inner signed curvature scales as $V_c^{-1/2}$ and the outer as $(V_c+NV_p)^{-1/2}$, starting at $-1/r_{\rm disk}$ and $1/r_{\rm disk}$. Their sum is central pressure.

## 9. From graphs to arbitrary partitions

We prove the upgrade in the slab. The planar case follows by taking a sufficiently short slab over the given fixed reference, comparing with cylindrical competitors and dividing by height: perimeter, label distance and volumes scale by height, and the comparison families are products of the same planar shapes. This argument also transfers sharp asymptotics with the corresponding powers of height.

**Linear lower support.** There is a constant $C$ with
$$
\mathcal P(F)\ge\mathcal P(E_*)-C d(F,E_*)
\tag{26}
$$
for arbitrary partitions of finite perimeter and finite non-exterior volumes. To construct it choose a tuple of horizontal fields $X_i$ with all pair distances at most one and $X_i-X_j=\nu_{ij}$ on each reference face oriented from $i$ to $j$. At a vertex the three required differences sum to zero and are unit; take the corresponding equilateral triangle of field values, assigning the barycenter to the other labels. On each edge rotate the tuple from either end so that its required pair difference tracks the unit normal; interpolate between these two tuples by a smooth scalar cutoff. The pair constraints are convex. The values on the network are Lipschitz because adjacent branches meet transversely and there are only finitely many compact edges. Extend coordinatewise as Lipschitz functions, project the tuple onto the closed convex set of allowed pair distances and multiply by a horizontal compact cutoff equal to one on the network, with values in $[0,1]$. Use these fields independently of height. Gauss–Green gives $\mathcal P(F)\ge\sum_i\int_{F_i}\operatorname{div} X_i$, with equality at $E_*$. This proves (26); no plate term is present. The same argument on a compact change shows that the full vertical periodic extension of the reference is a perimeter almost minimizer in every ball, with constant controlled by the divergence bounds.

**Selection and reflection.** It suffices to consider sequences of exact-volume competitors $G_j$ with $d(G_j,E_*)\to0$ after motions and $\mathcal P(G_j)\le\mathcal P(E_*)+o(1)$, the varying parameter $\lambda_j\to0$ where applicable. Indeed failure of any asserted uniform local lower estimate gives such a sequence by shrinking the parameter and neighborhood together, since the indicated minima converge to the reference perimeter and their sets approach the reference. For a large fixed $\Lambda>C$ minimize over all partitions with these labels, without any volume prescription,
$$
\mathcal P(F)+\Lambda d(F,G_j).
$$
Empty labels are allowed in the minimization. A minimizer $F_j$ exists by local BV compactness, lower semicontinuity and Fatou for the nonnegative mismatch integral; this integral bounds the non-exterior volumes in terms of those of $G_j$. By (26),
$$
(\Lambda-C)d(F_j,G_j)
 \le \mathcal P(G_j)-\mathcal P(E_*)+C d(G_j,E_*)=o(1).
$$
Thus all labels have positive volume eventually. In particular $\Lambda$ need not grow as the neighborhood shrinks.

Reflect $F_j$ evenly and repeatedly across the two plates. In $\mathbb R^3$ these extended clusters are $(\Lambda,r_0)$ perimeter almost minimizers in the sense of [LM, (1.1)][LM] for any $r_0<H/3$. For a compact change inside such a ball compare on each slab portion separately, pulling it back to the original slab. Minimality and the triangle inequality give the bound by $\Lambda$ times the changed volume. The reference for this comparison, the even extension of $F_j$, has no jump across a plate by equality of traces. Any new interface of a competitor on a plate has nonnegative cost. Thus adding the one-sided inequalities proves the full comparison without requiring reflection symmetry of the test.

**Local regularity and absence of escaped faces.** On the extended space convergence to the extended reference holds in every fixed ball. Apply [LM, §1.2, (3.1), Theorems 3.1–3.2][LM3]: the limit too is almost minimizing by (26) and its local version, all clusters have common parameters after enlarging $\Lambda$, and the reference regular sheets are $C^{2,1}$. These are the **local** results in §3, not the bounded-cluster global diffeomorphism theorem. The definition in §1.2 requires locally finite perimeters and positive chamber measures; the local comparisons and convergence in (3.1) do not require convergence of total volumes of the periodic lifts.

For clarity, the consequences we use are as follows. On compact sets the interfaces and pairwise interfaces converge in local Hausdorff distance; away from the reference triple lines they are single normal graphs converging in $C^1$. The singular sets converge, with no tetrahedral point in the region under consideration for large $j$. At a point of a reference triple line choose converging triple points. The tangent cones converge and (3.9)–(3.10) of [LM] give local $Y$ charts with uniform $C^{1,\alpha}$ and inverse bounds at a fixed sufficiently small radius. After aligning the cones and passing to subsequences these charts converge in $C^1$ on smaller balls. The limit charts parametrize the reference $Y$ sheets there by Hausdorff convergence and the inverse covering bounds. Comparing with these limit charts gives $C^1$-small parametrizations of the three sheets with their common seam. The pair labels agree by the pairwise convergence off the seam. A finite covering of one compact period, including both plate neighborhoods in the reflected space, suffices. In particular each seam projects regularly onto the height axis, and the nearby sheets project regularly to horizontal arclength and height up to it. The local graphs patch by uniqueness on overlaps: in a smaller seam chart there is one seam and one half-sheet per incident pair, and off such collars there is just the one graph for each reference sheet. Hence this gives exactly the situation used in constructing (18), provided no faces escape horizontally.

To see the latter directly, take $B_t$ centered at a support point of the union of non-exterior labels in the reflected space, and $m(t)$ their combined volume there. Replacing all of this union inside the ball by exterior gives for almost every small $t$ a cluster perimeter bound $m'(t)+\Lambda m(t)$ in $B_t$ by the almost-minimality. The Euclidean isoperimetric inequality applied to the union cut at that sphere implies
$c m(t)^{2/3}\le2m'(t)+\Lambda m(t)$. For a uniform small radius the last term is absorbed by $m(t)\le |B_t|$. Since $m(t)>0$ at every radius, integration gives $m(t)\ge c' t^3$. A support point outside a fixed sufficiently large horizontal compact set would contradict $d(F_j,E_*)\to0$ in a slab, since the tested ball is covered by at most two reflected slab portions. This proves, along the required subsequence, that the selected graphs tend to zero in $C^1$. The argument is local at the reference and needs no assumption that the reference globally minimizes.

**Exact volume repair.** Use fixed disjoint interior patches away from the seams, one on each outer face and also one on an inner face when prescribing the center. Small compactly supported flows there have independent derivatives for the prescribed volumes, uniformly near the reference, by the chamber incidences. The finite inverse theorem yields graphs $\widetilde F_j$ with the precise prescribed volumes of $G_j$, still $C^1$ close to the reference, and
$$
|\mathcal P(\widetilde F_j)-\mathcal P(F_j)|+
d(\widetilde F_j,F_j)\le C_1 d(F_j,G_j).
$$
Indeed the volume discrepancies are bounded by a fixed multiple of the mismatch; the flow parameters are bounded by a constant times those discrepancies and the graph areas stay bounded. Choose $\Lambda>C+C_1+1$ from the outset: the repair constant is determined by a fixed graph neighborhood, not $\Lambda$. Selection gives
$$
\mathcal P(G_j)-P_{\lambda_j}\ge
\mathcal P(\widetilde F_j)-P_{\lambda_j}
       +(\Lambda-C_1)d(F_j,G_j).
\tag{27}
$$
Use the reference perimeter for the released-center comparison. The distance to the corresponding family changes by at most $(1+C_1)d(F_j,G_j)$. The smooth gap and this linear term imply the claimed BV gaps, since for $x,y$ small and nonnegative each of $x^2$ and $x^4+|\lambda|x^2$ evaluated at $x+y$ is bounded by a uniform multiple of its value at $x$ plus $y$. This contradiction argument proves uniformity by taking the neighborhood and the constant to zero if no such pair existed. Zero distance gives actual membership locally, by the compact patch and the motion observation in §7.

## 10. Exact leading quartic coefficient

At a critical reference define a norm on the shape-coordinate tangent space by
$$
\omega(a)=\inf_{Y\in\mathcal R}
   h\sum_e \int_e |d\Phi(0)[a]-Y|,\qquad
W_*=\max_{|a|=1}\omega(a),
$$
where $\mathcal R$ consists of the planar normal speeds of rigid motions, the integrands are restricted to each edge, and $\xi$ is normalized as in (20). This is a norm by the choice of gauge, linear independence and finite dimensionality. With all volumes fixed at the reference and $D=d(E,\operatorname{Orb}E_*)$,
$$
\liminf_{0<D\to0}\frac{\mathcal P(E)-\mathcal P(E_*)}{D^4}
=\frac{\kappa_*}{2 W_*^4}.
\tag{28}
$$

For the smooth family $v(0,\xi)$ the distance to the orbit is $\omega(\xi)+o(|\xi|)$. Indeed its derivative in $\xi$ at zero agrees with $d\Phi(0)$ since $\Delta=0$ on (20). To first order the mismatch of two smooth deformations is the sum of the absolute differences of their normal displacements integrated once over each film. This follows by normal graph coordinates away from junctions. The omitted collars of horizontal width $\eta$ contribute at most $C\eta$ times the perturbation size plus $O(\text{size}^2)$ by the swept-area bound on the shortened charts and the small neighborhoods of their ends; let $\eta$ decrease to zero. The error is uniform on bounded sets of rescaled parameters by smoothness. Rigid parameters for a nearly closest motion can be taken of size $O(|\xi|)$ by the rigid moment test, which proves the distance formula by minimizing the linearized mismatch.

For a sequence of exact-volume graphs with ratio bounded above, put them in the gauge. By (21),(23), $|\xi|=O(D)$ and $\|u-v(0,\xi)\|_{\mathcal H}=O(D^2)$. Therefore $D=\omega(\xi)+o(D)$, and (23) proves the lower bound. Taking $\xi$ on a ray maximizing $\omega$ proves the matching upper bound. For arbitrary partitions with bounded ratio, (27) gives $d(F_j,G_j)=O(D_j^4)$, so the repaired graphs have asymptotically the same distance as the input and no larger perimeter. This proves (28) in the slab. For a planar sequence lift to a sufficiently short slab at height $h$: $\kappa_*$ for the lifted volume derivative scales by $h^{-1}$, $\xi$ by $\sqrt h$ and $W_*$ by $\sqrt h$, so the coefficient scales by $h^{-3}$, exactly as the ratio on cylindrical products. The planar upper paths are already available in §8.

## 11. Relation to prior work and limitations

* [F. Morgan, *The Space of Planar Soap Bubble Clusters*, p. 2][M] discusses flexible zero-pressure necklaces, suggests a minimizing property, and distinguishes the symmetric pressure-changing family from the nonsymmetric configurations. With $N$ petals rather than $N+1$ total bounded regions, his generic count is $N-4$ after fixing the central area. The result here is **local**, with a sharp distinction between ordinary and exceptional shapes, not a proof of global minimality in any interpretation.
* [Weaire, Cox and Graner, pp. 125–126][WCG] analyze the regular planar instability and its multiple soft modes. [Cox, Vaz and Weaire, §2][CVW] give the linkage interpretation including unequal petal areas in their discussion. [Brakke and Morgan, §§2, 6][BM] give the cylindrical second variation and discuss the pressure-zero mode count. The regular-ring [all-frequency theorem][F] is a preceding internal manuscript. The linkage picture, pressure threshold and equal-petal softness themselves are not novelty claims.
* The regularity input is [Leonardi–Maggi, *Improved convergence theorems for bubble clusters. II. The three-dimensional case*, §1.2 and §3][LM]. The proof above uses their local results, with reflection, selection and volume repair spelled out in §9.
* A targeted 17 December 2026 literature check of the named papers, flower and necklace buckling, and quantitative stability of degenerate bubble clusters did not identify the same all-nearby-partition result. Priority remains unestablished. No assertion is made for vanishing edges, additional junctions in the **reference**, arbitrary surface tensions, or the possible nonlinear vertical bifurcation at equality in (1).

[M]: https://arxiv.org/pdf/1605.07423#page=2
[BM]: https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=3
[WCG]: https://francois.graner.name/publis/non_uniqueness.pdf#page=3
[CVW]: https://users.aber.ac.uk/sxc/WORK/epje02152.pdf#page=2
[LM]: https://arxiv.org/pdf/1505.06709v1#page=2
[LM3]: https://arxiv.org/pdf/1505.06709v1#page=9
[F]: https://github.com/blakestone-x/math/blob/5f098dc9fd19663b16e1034c92f5fdbb2a78b8ce/Square-Partitions/cylindrical-flower-all-modes-3506/theorem.md
