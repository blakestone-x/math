# Exact stability checks for the terminal and exceptional configurations

This note uses the [chain's limiting certificate](../flower-chain-product-pressure-multiplicity-1831/stability.md), retaining its ordinary interior modules and its telescoping term at joins. Here are the additional matrices and the precise treatment of the exceptional contacts.

## 1. Quadratic data

Use physical coordinates $(\sqrt3 x,y)$, velocity $(\sqrt3 a,b)$ and normal $(\sqrt3 g,h)$. Write $U=3ga+hb$ and $W=-ha+gb$ for normal velocity and tangential velocity divided by $\sqrt3$ respectively. On an edge the signed integral of normal velocity is $\sqrt3\mu$ with $\mu=q_{\rm end}-q_{\rm start}$. This encodes exactly the area constraints as in the [primal potential argument](../flower-chain-product-pressure-multiplicity-1831/stability.md#1-reduction-and-vertex-potentials), including when a marked outer edge is collapsing. The potential has an additive constant.

Retain the minimum integral energy on each positive-length interval given the endpoint normal values $U_0,U_1$ and integral $\sqrt3\mu$. These scaled minima (quadratic form multiplied by $\sqrt3$) are
$$
 \begin{aligned}
 \text{line of length }\sqrt3\,d:\quad&
 (U_0-U_1)^2/d+4(\mu-d(U_0+U_1)/2)^2/d^3,\\
 \text{unit circle, turn }k\pi/3,\ k=1,2:\quad&
 (-1)^{k+1}(U_0^2+U_1^2)-4U_0U_1+
 \frac{3(\mu-t(U_0+U_1))^2}{2t-k\lambda/3},\\
 \text{semicircle}:\quad&
 3\lambda(U_0+U_1)^2/4-3\mu(U_0+U_1),
 \end{aligned}
$$
where $\lambda=\pi/\sqrt3$ and $t=1/3,1$ for $k=1,2$ respectively. Add $3(U_0W_0-U_1W_1)$ for each exterior arc. See the [exact semicircle calculation](../decorated-planar-flower-pressure-examples-1820/stability.md#2-reduction-retaining-the-semicircles); the interval remainder with zero endpoints and integral is positive unless zero because the mean-zero periodic interval bound has threshold $2\pi$, strictly above all these turns. The same calculation gives continuity of the reduced matrices through a semicircle even for nearby major arcs. Decreasing $\lambda$ to $9/5$ gives a rational lower bound in all three formulas.

**Joins of a chain.** Retain the [chain cut rules](../flower-chain-product-pressure-multiplicity-1831/stability.md#2-four-local-forms-suffice) without change. At a right or left cut with $\sigma=+1$ or $-1$ respectively, the upper, middle and lower sites $T,M,B$ have heights $3/2,0,-3/2$. Keep the endpoint terms $3\sigma(b_Ta_T-b_Ba_B)$, omit the unused horizontal variable at $M$, and subtract
$$
 \sigma\left[ 2(q_T-q_B)(b_T-b_B)+
 \tfrac43(q_T+q_B-2q_M)(b_T+b_B-2b_M)\right].
$$
These last corrections cancel identically across the cut, since the $q,b$ data at all three sites are shared. The additions in [the end modules](ends.md) affect none of these sites.

**The two exceptional arcs at $N=11$.** The two zero-length arcs of [the eleven-face construction](eleven.md) are not chain cuts. Keep all four endpoints separately marked. On each collapsing arc impose $\mu=0,\ U_0=U_1$, and keep the endpoint term $3(U_0W_0-U_1W_1)$, without identifying the tangential velocities. These are two equations per such contact.

## 2. Assembly and output

The [checker](check.py) uses the coordinates and oriented edges of [the small patches](small.md), [end modules](ends.md) and [eleven-face case](eleven.md). The small triangle is at $(0,0),(1/2,-1/2),(1/2,1/2)$ in scaled coordinates; each triangle supplies its centroid and each exposed side its reflected third vertex. For the other modules use the six central positions $I_j$ and spoke tips as in the [ordinary fan](../flower-chain-product-pressure-multiplicity-1831/stability.md). At an added triangle replace $X_j$ by $T_j=2X_j/3$ on the spoke and insert $L_j=2z_j$, $R_j=2z_{j+1}$. The directed segments $L_jT_j$ and $T_jR_j$ have normals $z_{j+1}$ and $z_j$, respectively, and $L_jR_j$ is the counterclockwise semicircle about $X_j$. The turn of each affected ordinary arc decreases by $\pi/3$ per adjacent addition.

On the rational matrix substitute variables to impose the exceptional arc equations if present. Split off strictly positive diagonal entries by symmetric Schur elimination until the residual is identically zero. Run `python3 -IB check.py` with assertions enabled and compare [the output](replay.txt). Only the standard library is needed.

| Module | Data after restrictions | Positive pivots | Nullity |
|---|---:|---:|---:|
| Small, 3 faces | 12 | 8 | 4 |
| Small, 4 faces | 18 | 14 | 4 |
| Small, 5 faces | 24 | 20 | 4 |
| Small, 6 faces | 30 | 26 | 4 |
| Right cut, add at 2 | 41 | 37 | 4 |
| Right cut, add at 2 and 4 | 47 | 43 | 4 |
| Left cut, add at 5 | 41 | 37 | 4 |
| Left cut, add at 5 and 1 | 47 | 43 | 4 |
| Uncut, add at 0, 1, 3, 4 | 56 | 52 | 4 |

In each row the four kernel vectors are checked by direct substitution of
$$
 a=\alpha-\omega y,\quad b=\beta+3\omega x,\quad
 q=\xi+\alpha y-\beta x-\tfrac{\omega}{2}(3x^2+y^2)
$$
for the four coordinate choices of $(\alpha,\beta,\omega,\xi)$. They are the three rigid motions and the additive gauge, independent on any of the modules. For chains, as in [the base calculation](../flower-chain-product-pressure-multiplicity-1831/stability.md#3-exact-local-positivity-and-kernel-identification), equality forces these four parameters to agree on both sides of each cut in global coordinates, since $q_T-q_B$, $q_T+q_B-2q_M$, $b_M$ and $q_M$ recover them.

## 3. Passage to genuine equilibria

The true limiting form dominates the weakened one; a nonpositive limiting field must have rigid data and zero interval remainders. The minimizing field at rigid data is the rigid normal field itself by the constant-curvature Jacobi equation. For noncollapsing configurations this proves strict stability immediately.

For clarity the compactness argument also covers the simultaneous presence of semicircles and vanishing arcs. Suppose actual equilibria approach one of the fixed finite limit configurations with nonrigid fields of nonpositive form. Remove the vertex projection on rigid motions and normalize the sum of squared vertex velocities and integrated squared normal derivatives to one. Rigids are in the radical at stationarity. Endpoint bounds and Cauchy–Schwarz give a uniform bound on all normal values. Pass to a subsequence with converging vertex velocities and weak $H^1$ and uniform convergence on edges rescaled to their positive limiting lengths. On disappearing arcs the integrals vanish and the endpoint normal differences tend to zero by Cauchy–Schwarz. The endpoint terms all converge, including on the vanishing arcs. Curvature stays bounded, so the zeroth-order terms converge and vanish on shrinking edges. Lower semicontinuity of the derivative terms and the limiting area equations give nonpositive limiting form. Thus the limiting field is rigid and by vertex orthogonality zero. The original endpoint and zeroth-order terms then all vanish in the limit, forcing the whole sum of derivative squares to tend to zero. This contradicts normalization and proves strict stability in the required neighborhoods.
