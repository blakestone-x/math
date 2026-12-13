# A telescoping stability certificate for chains of any finite length

## 1. Reduction and vertex potentials

Consider the limiting picture of [the construction](geometry.md): $r$ stars in a row with $2(r-1)$ collapsing exterior arcs. As in [the two-fan limiting argument](../twin-flower-twenty-five-equilibria-1829/stability.md), keep each endpoint separately marked. Write $n=-J\tau$ for the right unit normal, $\kappa$ for the signed turning rate, and $u,w$ for normal and tangential velocity respectively. At a junction both components come from one velocity vector there. On a surviving edge the quadratic contribution is
$$
 \int_0^l (|u'|^2-\kappa^2 u^2)\,ds-\kappa[uw]_0^l .
$$
On each collapsing exterior arc keep $u_{\rm start}=u_{\rm end}$, integral zero and the contribution $u_{\rm start}w_{\rm start}-u_{\rm end}w_{\rm end}$ since $\kappa\to1$. Do not identify the two tangential velocities. The area constraints set the directed sum of normal integrals around each bounded face equal to zero.

Every directed integral $m_{vw}$ from vertex $v$ to vertex $w$ is therefore of the form
$$
 m_{vw}=\sqrt3(q_w-q_v).
 \tag{3}
$$
Indeed these integrals are antisymmetric under edge reversal. The abstract plane graph with the collapsed edges **retained** is still connected; the boundary cycles of its bounded faces generate every closed walk by splitting walks at repeated vertices and filling each simple cycle. Thus the sum on every closed walk is zero and a potential is obtained by path integration. This potential on the primal vertices, unique up to one constant, is unrelated to the quadratic face potentials. The two endpoint $q$ values at a collapsed edge are equal. Split every shared horizontal bridge in half at its midpoint and extend $q$ there by (3), using the actual subinterval integrals. This imposes no extra condition.

Use coordinates $(x,y)$ for physical $(\sqrt3 x,y)$, and $(a,b)$ for physical velocity $(\sqrt3 a,b)$. At a horizontal bridge midpoint only $b$ and $q$ are needed, since the normal is vertical. In these coordinates a join has three shared data sites
$$
 T=(x_*,3/2),\qquad M=(x_*,0),\qquad B=(x_*,-3/2),\qquad x_*=j+1/2 .
$$
The two sides of the join have identical $q$ and $b$ at these three sites: at $T,B$ by the two collapsed-edge conditions with vertical normals, and at $M$ by continuity of the field on the bridge and the potential construction.

## 2. Four local forms suffice

Multiply the quadratic form by $\sqrt3$. Retain vertex velocities and potentials and minimize the integral energy on each surviving edge or half edge at fixed endpoint normals $U_0,U_1$ and fixed integral $\sqrt3\mu$. The [interval computation](../twin-flower-twenty-five-equilibria-1829/stability.md#2-exact-finite-calculation) gives
$$
 \begin{array}{ll}
 \text{straight of length }\sqrt3\,d:
 & (U_0-U_1)^2/d+4\big(\mu-d(U_0+U_1)/2\big)^2/d^3,\\[2pt]
 \text{outer of turn }2\pi/3:
 &-U_0^2-U_1^2-4U_0U_1+
 3(\mu-U_0-U_1)^2/(2-2\lambda/3),
 \end{array}
 \tag{4}
$$
where $\lambda=\pi/\sqrt3$ and $\mu=q_{\rm end}-q_{\rm start}$. The remainder with zero endpoints and integral is strictly positive unless zero, by the interval Dirichlet inequality and integration by parts against the minimizing field. For the exterior arc add $3(U_0 W_0-U_1 W_1)$ with $W=w/\sqrt3$. In the chosen coordinates for normal $(g,h)$ one has $U=3ga+hb$ and $W=-ha+gb$.

A module is one fan between cuts, translated to have center $(0,0)$. Put
$$
 (z_0,\ldots,z_5)=
 \big((1/2,-1/2),(1/2,1/2),(0,1),(-1/2,1/2),(-1/2,-1/2),(0,-1)\big)
$$
in these scaled coordinates. Take $I_k=(z_k+z_{k+1})/3$ and $X_k=z_k+z_{k+1}$ with the following changes: at a right cut replace $X_0$ by $X_0/2$, and at a left cut replace $X_3$ by $X_3/2$. These replaced points are bridge midpoints. Denote the subset of replaced indices by $C\subseteq\{0,3\}$. The module has:

* the six central segments $I_{k-1}I_k$ of normal $z_k$;
* the six inward spokes $X_k I_k$ of normal $z_{k+1}-z_k$, including the half bridges at indices in $C$;
* the counterclockwise arcs $X_{k-1}X_k$ about $z_k$ when neither $k-1$ nor $k$ belongs to $C$.

Take the contributions from (4) and the endpoint terms of the retained arcs. Split the two collapsed endpoint terms at each cut between the modules. The local share is
$$
 3\sigma\,(b_T a_T-b_B a_B),
 \qquad \sigma=+1\ \text{at a right cut},\quad -1\ \text{at a left cut}.
 \tag{5}
$$
Indeed the top arc points left, with $u=b,w=-\sqrt3a$, and ends at the endpoint of the left module. The bottom arc points right, with $u=-b,w=\sqrt3a$, and starts at that endpoint. The other module takes the opposite signs at its own endpoints.

The crucial modification is to **subtract** at each cut the quantity $\sigma S$ where
$$
 S=2(q_T-q_B)(b_T-b_B)+\frac43(q_T+q_B-2q_M)(b_T+b_B-2b_M).
 \tag{6}
$$
It cancels exactly in the sum since all six trace entries are shared, unlike $a_T,a_B$. This particular form is useful because the rigid data in (7) below have constant vertical velocity along a cut, while their first and second potential differences recover horizontal translation and rotation. The matrix test below checks the modification directly, without a positivity assumption about either an uncorrected module or the boundary term.

## 3. Exact local positivity and kernel identification

In (4) replace $\lambda$ by $9/5<\pi/\sqrt3$. The positive outer denominator increases and this gives a rational lower bound. Each of the four corrected module matrices is now rational. A matrix uses $(a,b,q)$ at each of twelve marked sites except that $a$ at each bridge midpoint is omitted. The [exact checker](check.py) implements (3)–(6), tests the rigid data below and splits off positive diagonal pivots one at a time by symmetric Schur elimination. In every case the remaining matrix is identically zero. Reproduce with `python3 -IB check.py` using standard-library fractions, assertions enabled. The [output](replay.txt) is:

| $C$ | variables | positive pivots | nullity |
|---|---:|---:|---:|
| empty | 36 | 32 | 4 |
| $\{0\}$ | 35 | 31 | 4 |
| $\{3\}$ | 35 | 31 | 4 |
| $\{0,3\}$ | 34 | 30 | 4 |

The four independent kernel data are
$$
 a=\alpha-\omega y,\quad b=\beta+3\omega x,\quad
 q=\xi+\alpha y-\beta x-\frac{\omega}{2}(3x^2+y^2).
 \tag{7}
$$
Indeed the physical velocity is translation plus rotation at angular speed $\sqrt3\omega$. The potential follows by integrating the normal velocities as in (3), with $\xi$ an arbitrary additive constant. Substitution of the four coefficient vectors annihilates each matrix, as checked in the exact calculation. Independence holds even on a cut: $q_T-q_B=3\alpha$ and $q_T+q_B-2q_M=-9\omega/4$, after which $b_M$ and $q_M$ give $\beta,\xi$. Without a cut the three rigid velocities are independent on the vertices, and a constant $q$ gives the fourth parameter.

Thus a global zero of the limiting form must have data of type (7) on each module, since the sum dominates the sum of the nonnegative weakened module forms. These expressions remain of type (7) when moving from local to global coordinates by translation. Their parameters agree across every join in global coordinates by the cut injectivity just proved. Therefore there is one global rigid field and one harmless additive potential constant. Each surviving interval field must itself be the rigid normal field: the rigid field has the prescribed endpoints and integral, solves $u''+\kappa^2u=0$ and is the unique minimizer. This includes each half bridge. No uncontrolled tangential endpoint remains. This proves nonnegativity and the required kernel conclusion for every finite chain, using only the four matrices.

## 4. From the limiting calculation to actual equilibria

Fix $r$. If strict stability fails along equilibria converging to this limit, take nonrigid area-kernel fields of nonpositive form. Subtract the orthogonal projection on rigid motions in the vertex norm. The stationary form is unchanged since rigid fields are in its radical. Normalize to make the sum of squared vertex velocities and all derivative-square integrals equal to one.

As in [the two-fan compactness argument](../twin-flower-twenty-five-equilibria-1829/stability.md#3-passage-from-actual-equilibria), the fields are uniformly bounded by the endpoint values plus $\sqrt l\|u'\|_2$. Take limits of vertex velocities, and on the surviving edges transfer to fixed limiting lengths and pass to uniform and weak $H^1$ limits. The two conditions on each collapsing edge follow by the same bound on the normal oscillation and by vanishing length. Endpoint terms converge, including (5), and the zeroth-order terms converge, vanishing on shrinking lengths. The derivative-square terms are lower semicontinuous and nonnegative on disappearing arcs. The limiting form is therefore nonpositive. It is rigid by §3, and hence zero as a field by vertex orthogonality. All the endpoint and zeroth-order terms now tend to zero, forcing the entire original sum of derivative squares to tend to zero. This contradicts normalization. Thus sufficiently near the limit each actual equilibrium is strictly stable. The argument makes no uniform spectral gap claim as $r$ grows.
