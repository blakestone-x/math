# The sharp loss of fixed-area stability along a chain of planar flowers

**Abstract.** The finite flower chains with exponentially many equilibria at one pressure vector have a soft bending mode. In the marked limit their least second-variation quotient, for a vertex plus edgewise $H^1$ norm modulo rigid motions, is of order $r^{-4}$ for $r$ flowers. The lower bound follows from two discrete integrations, the upper bound from an exactly area-compatible quadratic bend. For each fixed length all fixed-index variational levels converge to those of the marked limit as the exterior contacts shrink, with no restriction on their relative speeds. Four possible terminal counts are treated [separately](ends.md).

## 1. Precisely which chains and which gap?

Use the unit-tension chains of [1831](https://github.com/blakestone-x/math/tree/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831), $r\ge2$ and $5r+2$ bounded faces. The exterior pressure is zero. In the bounded dual there are $r$ six-triangle fans, identifying ring labels $(0,1)$ on each fan with $(4,3)$ on the next, respectively, including their common edge. All individual bounded-face areas are fixed **to first order** in the variations; different equilibria are not required to have equal areas.

The reference is the straight marked limit of [1831, geometry](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/geometry.md) at pressures one, fan centers $(\sqrt3 j,0)$ for $0\le j<r$. Each fan has unit neighbor vectors of arguments $k\pi/3-\pi/6$ for $k=0,\ldots,5$. At each join two exterior arcs shrink to zero. **Retain both ends of each**, as distinct marks of the original abstract graph. This is a limit of equilibria and is not asserted to be an embedded trivalent equilibrium itself. Approaching the limit below means convergence after a direct rigid alignment, in this fixed marked topology, of all positions, straight or circular edge lengths, endpoint tangents and signed curvatures to their reference values. No $r$-dependent dilation is made. In particular this is a geometric neighborhood, not a claim that pressure closeness alone selects it.

Orient each edge, with unit tangent $\tau$, right normal $n=-J\tau$ ($J$ a positive quarter-turn), and signed curvature $\kappa$. Orient exterior edges counterclockwise around the bounded face. A field $F$ consists of vertex velocities $V_v\in\mathbb R^2$ and normal velocities $u_e\in H^1(0,l_e)$ on positive-length edges with endpoint traces $u=V\cdot n$; write $w=V\cdot\tau$ at endpoints. Require the directed sums of $\int_e u_e$ to be zero about every bounded face. On a collapsed edge the two normal projections must agree, its integral is zero, and the two tangential projections are not identified. Put
$$
 \begin{aligned}
 Q(F)&=\sum_e\left[\int_e (|u_e'|^2-\kappa_e^2 u_e^2)\,ds
                     -\kappa_e[uw]_{\rm start}^{\rm end}\right],\\
 N(F)&=\sum_v |V_v|^2+\sum_e\int_e (u_e^2+|u_e'|^2)\,ds,
 \qquad N_\perp(F)=\min_{R\in\mathcal R}N(F-R).
 \end{aligned} \tag{1}
$$
On collapsed edges the integrals vanish but the endpoint terms remain, with $\kappa=1$. All original vertices count in $N$, including both marks at each collapsed edge, but **not** any artificial subdivision points. The space $\mathcal R$ is that of one global infinitesimal translation and rotation, $R(X)=v+\Omega JX$, with the induced normal velocities. It is in the radical of $Q$ by stationarity and invariance at actual equilibria, and by the local calculation below at the limit. This is the stationary area-constrained second variation, not the unconstrained perimeter Hessian.

Define the gap $g$ by the infimum of $Q/N_\perp$ over nonrigid fields; more generally $g_k$ is the infimum, over $k$-dimensional subspaces of the quotient, of the supremum of $Q/N_\perp$ on their nonzero vectors. Thus $g_1=g$. Denote reference values by $g^0_{r,k}$.

**Theorem A (bare chain).** There are absolute constants $c,C>0$ such that
$$
             c r^{-4}\ \le\ g^0_{r,1}\ \le\ C r^{-4}\qquad (r\ge2). \tag{2}
$$
For every fixed $r$ and $k\ge1$, $g_k\to g^0_{r,k}$ along **any** approach by actual equilibria as specified above. Thus (2), with $c/2,2C$, holds for the actual gap throughout a sufficiently small neighborhood for each $r$. All $5^r$ choices in the common-pressure construction of 1831 may be taken inside it. No neighborhood size uniform in $r$ is claimed.

## 2. Local control before gluing

Here are the precise inputs from the [telescoping certificate, 1831 §§1–3](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/stability.md). Use local physical coordinates $(\sqrt3(j+x),y)$ in module $j$ and write $V=(\sqrt3 a,b)$. Split each shared horizontal bridge halfway. Its midpoint has only $b$ as velocity datum, using the vertical normal, and is not a physical junction. The signed normal integrals have primitives
$$
             \int_{v\to w}u\,ds=\sqrt3(q_w-q_v).                 \tag{3}
$$
Indeed the original plane graph, **with** the zero-length arcs, has cycle space generated by oriented bounded-face boundaries. A primitive is obtained by path integration, unique up to one constant. Extend it to bridge midpoints by actual subinterval integrals. Conversely (3) imposes all the area conditions. At a cut $x=\sigma/2$, right $\sigma=1$ or left $\sigma=-1$, there are sites $T,M,B$ with heights $3/2,0,-3/2$; $M$ is the bridge midpoint. The two incident modules have common $q,b$ on these three sites, while the horizontal velocities at $T,B$ stay separate. These are exactly the matching conditions: equality of the normal trace at the artificial midpoint gives $H^1$ gluing in a common orientation.

Let $Y_j$ collect all $a,b,q$ in one module, omitting $a$ at any midpoint. For fixed data minimize the integral part of $Q$ on every surviving interval (including half bridges), prescribing endpoint normals and the integral in (3). The minimizer $\mathcal M_e(Y_j)$ is a bounded linear function of the finite data into $H^1$. Indeed, affine interpolation and an interior bump give any three prescribed numbers, and the quadratic remainder acts on functions with zero endpoints and zero mean. The periodic mean-zero inequality
$\int v^2\le(l/2\pi)^2\int |v'|^2$ applies to them. Since all surviving intervals have $|\kappa|l\le\pi$ and there are finitely many interval types, the remainder controls and is controlled by $\|v\|_{H^1}^2$ with absolute constants. Minimization, or completion of the square in this coercive space, gives exact splitting with no mixed term.

Scale $Q$ by $\sqrt3$. Include in each reduced module its surviving endpoint terms, its share $3\sigma(b_Ta_T-b_Ba_B)$ at a cut, and subtract there
$$
 \sigma\left[2(q_T-q_B)(b_T-b_B)
       +\frac43(q_T+q_B-2q_M)(b_T+b_B-2b_M)\right].             \tag{4}
$$
The first share is from the vanishing arcs, top directed left and bottom right, and the subtractions telescope by equality of the six trace entries. The true reduced module form $P_j$ is positive semidefinite with kernel exactly
$$
 a=\alpha-\omega y,\qquad b=\beta+3\omega x,\qquad
 q=\xi+\alpha y-\beta x-\frac{\omega}{2}(3x^2+y^2).            \tag{5}
$$
In detail, the rational lower matrices of 1831 have precisely this kernel. The difference to the true matrices is a sum of nonnegative multiples of squared discrepancies $\big(q_w-q_v-U_v-U_w\big)^2$ on exterior arcs of turn $2\pi/3$, with $U$ the directed endpoint normals of the velocity. These discrepancies vanish in (5): the rigid normal trace satisfies $u''+u=0$ on a unit circle, so its integral is $\tan(l/2)(U_v+U_w)$. A rigid trace on a straight segment is affine. Thus the actual minimizing intervals for (5) are the rigid traces themselves. Adding a global rigid field with its primitive therefore does not change the limiting quadratic form.

Let $E_j$ be the linear subspace (5) and use the Euclidean distance in the displayed finite coordinates. Put
$$
 e_j^2=\operatorname{dist}(Y_j,E_j)^2+
        \sum_{e\text{ in }j}\|u_e-\mathcal M_e(Y_j)\|_{H^1}^2 .
$$
Only positive intervals occur in this sum. Exact telescoping, the remainder estimate and equivalence of norms on the finite list of module complements imply
$$
                  Q_0(F)\asymp\sum_{j=0}^{r-1} e_j^2 .           \tag{6}
$$
All comparison constants are absolute; $Q_0$ denotes the marked-limit form. Choose the closest local data of type (5), with parameters $\alpha_j,\beta_j,\omega_j,\xi_j$. The local physical squared norm of the difference from that rigid field, meaning (1) restricted to this module, is at most $C e_j^2$ by boundedness of the interval maps. The primitive constant contributes nothing to the physical norm. Half bridges partition the full bridge norm exactly.

## 3. Two discrete integrations for the lower bound

At a cut the rigid data in (5) give
$$
 q_T-q_B=3\alpha,\quad q_T+q_B-2q_M=-9\omega/4,\quad
 b_M=\beta+\sigma\,3\omega/2 .
$$
Writing $\Delta v_j=v_{j+1}-v_j$, matching of the actual traces gives
$$
 |\Delta\alpha_j|+|\Delta\omega_j|+
 \left|\Delta\beta_j-\tfrac32(\omega_j+\omega_{j+1})\right|
 \le C(e_j+e_{j+1}).                                           \tag{7}
$$
For any real sequence of length $r$, summing the squared telescoping differences by Cauchy–Schwarz gives
$\sum|v_j-\bar v|^2\le r^2\sum|\Delta v_j|^2$.
First replace $\alpha_j,\omega_j$ by their averages, with squared error at most $Cr^2 Q_0$. The sum of squared first differences of $\beta_j-3\bar\omega j$ is then at most $Cr^2 Q_0$, by (7). Replace this sequence by its average $\beta_*$ at cost at most $Cr^4 Q_0$. The resulting physical velocity is
$$
        \left(\sqrt3(\bar\alpha-\bar\omega y),
                   \beta_*+3\bar\omega(j+x)\right),
$$
a single global rigid field. Local positions, interval lengths and the linear maps from rigid parameters to local physical fields are uniformly bounded in the translated frames. Thus $N_\perp(F)\le Cr^4 Q_0(F)$, proving the lower estimate.

## 4. A matching bend, with every area fixed

For $r\ge3$ take provisional local rigid data (5) with
$$
 \alpha_j=0,\quad \omega_j=j,\quad \beta_j=\tfrac32 j^2,\quad
 \xi_0=0,\qquad
 \xi_{j+1}=\xi_j-\frac{\beta_j+\beta_{j+1}}2+
                   \frac38(\omega_{j+1}-\omega_j).
$$
Then $b$ matches exactly at all three sites of every join and $q_M$ agrees on the two sides. At $T,B$ the provisional values $q_M-9\omega_j/8$ differ by $9/8$ across the join. Replace each pair by its arithmetic mean. Each changed entry moves by just $9/16$, and no other coordinate needs changing, even when both sides of a module are used. Use the interval minimizers for the new data. The traces match, the disappearing edges have equal primitive at both ends, and (3) gives every area exactly. By (6), $Q_0\le Cr$.

At the central hexagon vertex $I_0=(1/3,0)$ in each local frame the vertical velocity remains $3j^2/2+j$. Any global rigid velocity has vertical component affine in $j$ at these vertices. Hence
$$
 N_\perp\ge\frac94\min_{A,B}\sum_{j=0}^{r-1}(j^2-A-Bj)^2
           =\frac{r(r^2-1)(r^2-4)}{80}.                          \tag{8}
$$
For instance center $j$ at $(r-1)/2$; the centered coordinate is orthogonal to its square, and its second and fourth moments are $(r^2-1)/12$ and $(r^2-1)(3r^2-7)/240$. This proves the upper estimate for $r\ge3$.

For every fixed $r,k$, $g^0_{r,k}\le1$. On a single surviving straight interval take $k$ successive high integer frequencies $\sin(2\pi m s/l)/m$, all vertices and other intervals zero. Their integrals vanish; after normalization they are orthonormal in $N$, converge weakly to zero, and the $L^2$ part tends to zero. Orthogonal projection off the three rigid fields changes the Gram matrix by $o(1)$, so the maximal quotient on the projected span tends to one. In particular this covers $r=2$ in (2) by adjusting $C$.

## 5. Convergence with independently shrinking contacts

Hold $r,k$ fixed. Use the full inner product of $N$ for rigid projections. On each surviving edge identify the varying interval with its reference interval by linear rescaling of arclength. Fixed rigid basis fields converge strongly on these intervals and at all vertices. On shrinking arcs their normal traces and derivatives are uniformly bounded, so their integrated norms there tend to zero. The three-by-three rigid Gram matrices converge to an invertible one, since the marked positions include noncollinear points.

**Recovery.** Take any marked-limit field and primitive; for this step use the original graph, not the bridge subdivision. At the two endpoints of each shrinking arc change the velocities by $o(1)$ to give both actual normal projections their common limiting value $u_*$. This can be done by adding separate corrections parallel to the actual normals. Use the constant $u_*$ on the arc, and set its end primitive equal to its start primitive plus $l u_*/\sqrt3$. This changes that end primitive by $o(1)$. The pairs of endpoints of all shrinking arcs are disjoint, so none of these instructions conflict, no matter how their lengths compare. On each surviving whole edge rescale the old function, correct the two traces by an affine function, then correct its integral to (3) by a zero-endpoint bump. Both corrections are $o(1)$ in $H^1$ since these lengths stay bounded away from zero. This gives exact area compatibility with no error divided by a vanishing length. All endpoint products converge, and the created shrinking arcs have zero derivative cost. The construction can be made linear by fixing a primitive gauge and the bump shapes. Both $Q$ and $N_\perp$ therefore converge on every fixed finite-dimensional trial space, uniformly on its unit sphere by polarization and the rigid Gram convergence. This proves $\limsup g_k\le g^0_{r,k}$.

**Lower bound.** Along a subsequence attaining the lower limit take $k$-dimensional spaces, orthogonal to rigids, with maximal quotient within $o(1)$ of $g_k$. Choose $N$-orthonormal bases. These quotients are uniformly bounded below since in $Q-N$ only zeroth-order and endpoint terms remain and curvatures are bounded. Pass jointly to limits of all vertex velocities and to uniform and weak $H^1$ limits on the surviving edges. On a shrinking edge,
$$
                 |u(s)-u(0)|\le\sqrt l\,\|u'\|_2 .
$$
Thus its normal traces agree in the limit and its integral tends to zero. All limit fields obey the area constraints and are orthogonal to rigid motions by the strong rigid convergence.

For a fixed coefficient vector $a\in\mathbb R^k$ let $F_i(a)$ be the corresponding basis combination and $F_0(a)$ its limit. Then $s=N_0(F_0(a))\le |a|^2$ by lower semicontinuity. In $Q-N$ **all derivative terms cancel**, so
$$
 \lim_i Q_i(F_i(a))=Q_0(F_0(a))+|a|^2-s.                        \tag{9}
$$
If the lower limit $L$ of the maximal quotients is at least one, the claim follows from §4. Otherwise (9) gives
$Q_0(F_0(a))\le Ls-(1-L)(|a|^2-s)$.
In particular the limit map is injective and its image has maximal quotient at most $L$. Hence $g^0_{r,k}\le L$ also in this case. This proves convergence, including the possibility that a variational level is one.

Choosing the geometric neighborhood for $k=1$ at fixed $r$, then using the matched and split-pressure construction of 1831 inside it, yields the stated consequence for common-pressure realizations.

## Scope, sources and reproduction

For comparison, [Fortes, Vaz, Cox and Teixeira, §3.2](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) study buckling of chain clusters in a periodic box. [Morgan, p. 3](https://arxiv.org/pdf/1605.07423#page=3) discusses pressure coordinates. The present quotient is for individual area constraints and free ends in the specified marked family. It is not a global perimeter bound, a pressure-coordinate uniqueness statement or an assertion of simultaneous limits for arbitrary $r$-dependent perturbations. Literature comparison checked 2026-12-13 UTC; no priority or external-review claim.

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt) for exact rational checks of the matching identities, the bend and (8). The proof uses the linked local positivity certificates for the finite list of modules, not a numerical spectrum or extrapolation from those diagnostics.
