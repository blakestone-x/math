# The cut flux and the local rigid kernel

Use the [setting and notation of the theorem](theorem.md). The actual tube can contain extremely different short lengths. The purpose of this file is to keep arbitrary local rigid motions out of the energy error rather than sacrifice a power of the total chain length.

## 1. Cutting the graph

In either setting take a cut between each consecutive pair of fans. Subdivide the two short exterior arcs and their associated central bridge at their arclength midpoints. At the marked reference, subdividing a zero arc means keeping an abstract midpoint with the common normal value, the same primitive and no length or mass. The three sites of cut $i$ are the top $T$, middle $M$ and bottom $B$. Orient the exterior arcs counterclockwise around the bounded faces and the bridge from the left fan toward the right. In the reference the three tangents are respectively left, right, right. The normals there are respectively up, down, down.

There is a scalar primitive on the vertices and the artificial midpoints, unique up to an additive constant, with
$$
                 \int_{v\to w}u\,ds=\sqrt3(q_w-q_v).                 \tag{1}
$$
Indeed the abstract connected plane graph retains every short edge and its endpoints. Integrals are antisymmetric, and the bounded oriented face walks span the cycle space. The prescribed zero area sums are therefore equivalent to path-independent integration. Subdividing does not change this, and the converse follows by summing (1). In particular a zero half-edge has identical primitives at its ends.

Cells are obtained by cutting at these sites. Every cell is connected: its central hexagon, spokes and outer pieces join all its sites, and each terminal triangle is connected to this graph. Use local fields satisfying (1) on each piece. The matching variables at each cut are just
$$
       t=(q_T,q_M,q_B,b_T,b_M,b_B),\qquad
       b_\ell=\sigma_\ell u_\ell,\quad
       (\sigma_T,\sigma_M,\sigma_B)=(1,-1,-1).
$$
Here $u_\ell$ is the normal value at the artificial midpoint in the **common** orientation on the whole edge. Continuity of this scalar suffices for $H^1$ gluing. At the reference short tips $b$ is the vertical endpoint velocity; in the actual problem it is the signed normal trace at the cut, not necessarily a vertical component. The two real vertex velocities at the ends of a short arc are not identified.

Fill the local raw form with each integral contribution of (1) of the theorem, scaled by $\sqrt3$, and its endpoint products at **real vertices only**. A surviving edge divided by a cut thus retains its actual endpoint terms but none at the cut itself. A zero half-edge has just the product at its true vertex. The sum of the raw forms is exactly $\sqrt3 Q$.

## 2. Rigid trace extraction

For precision put the origin of cut $i$ at its **reference** middle site $O_i=(\sqrt3(i+1/2),0)$ counting fans from zero. For physical $X$ write $x=X-O_i$. Use rigid parameters $R=(d,\omega,\xi)$, with $d=(\sqrt3\alpha,\beta)$, for the velocity and primitive
$$
              R(X)=d+\sqrt3\,\omega Jx,\qquad
        q_R(X)=\xi+\frac{\det(d,x)}{\sqrt3}-\frac{\omega}{2}|x|^2 .     \tag{2}
$$
The actual angular velocity is $\Omega=\sqrt3\omega$. Differentiation in arclength gives (1) on arbitrary arcs. A change of origin only reparametrizes these same pairs of velocity and primitive. The additive constant is included to distinguish a velocity from the full four-dimensional data.

Write $M_i^\gamma R$ for the six traces at the cut induced by (2) in geometry $\gamma=0,a$. The projection $L t=(q_T,q_M,q_B,b_M)$ is enough to recover $R$ from a rigid trace. In the reference the three sites have $x=(0,3/2),(0,0),(0,-3/2)$ and hence
$$
       \alpha=(q_T-q_B)/3,\quad
       \omega=-4(q_T+q_B-2q_M)/9,\quad \beta=b_M,\quad \xi=q_M.          \tag{3}
$$
The actual midpoint positions and normals differ by $O(\epsilon)$ from these data, uniformly in the cut. For the short arcs this follows from the length and curvature bounds; for the bridge use the tangent rotated by $\kappa s$ along the edge. All ordinary half-edge lengths at the reference are bounded above and away from zero. Since cut coordinates are centered locally, $M_i^a-M_i^0=O(\epsilon)$ in matrix norm. Therefore
$$
           A_i^\gamma=(L M_i^\gamma)^{-1} L
$$
exists uniformly and $A_i^a-A_i^0=O(\epsilon)$. In particular $A_i^\gamma M_i^\gamma=I$. A constant added to all three $q$'s changes only $\xi$ by that amount.

## 3. Mixed endpoint identity

Use the symmetric polarization convention $B(F,F)=Q(F)$. On a constant-curvature edge a rigid normal field $u_R=R\cdot\nu$ satisfies
$$
              u_R'=\kappa w_R-\Omega,\qquad u_R''+\kappa^2u_R=0.
$$
Testing the polar integral against $u$ leaves endpoints $[u_R' u]$. At a true vertex the bracketed endpoint expression, including the polar endpoint product, is
$$
  u_R'u-\tfrac12\kappa (u_R w+u w_R)
                 =-\tfrac12\kappa\det(R,V)-\Omega u .                \tag{4}
$$
In particular the sum vanishes at each true vertex: with end sign $+1$ and start sign $-1$ the curvature sum is zero by pressure jumps and the normal sum is zero by $120^\circ$ balance. All three incident half-edges are in that cell. For a zero half-edge one can insert the same formal $u_R' u$ at both ends with opposite signs, since $u$ is common and the rigid data and tangent are the same at the coincident points. This gives the identical calculation. The only unbalanced terms are now at artificial cut sites, **without** a tangential endpoint product there.

Define the cut functional from the left cell by
$$
 C_i^\gamma(R,t)=\sqrt3\sum_{\ell=T,M,B}
       \eta_\ell(\kappa_\ell w_{R,\ell}-\Omega)\sigma_\ell b_\ell ,
         \qquad (\eta_T,\eta_M,\eta_B)=(-1,1,1).                     \tag{5}
$$
Indeed the top arc starts at the cut in the left cell; the other two end there. The right cell sees the negative. The mixed raw form of one cell against any rigid field is therefore its right-cut functional minus its left-cut functional, with absent cuts ignored. In particular
$$
                C_i^\gamma(R,M_i^\gamma S)=C_i^\gamma(S,M_i^\gamma R)
                                                                     \tag{6}
$$
for arbitrary rigid parameters $R,S$. To see this, take both as genuine rigid motions of the whole prefix from the left end to this cut, with their primitives (2). Sum the mixed raw forms over that prefix. Intermediate cuts cancel by the common orientation and values. The summed forms are symmetric, proving (6). No assumed symmetry of (5) on general traces is used.

One can alternatively check (6) by expanding the determinant. At a cut, the sums of $\eta_\ell\kappa_\ell$ and $\eta_\ell(\nu_\ell-\kappa_\ell x_\ell)$ vanish. The two quantities without signs are constant along their arcs, and the identities follow by adding the balanced outgoing sums over the prefix, with cancellation on all whole edges. For translations $d,e$ and angular speeds $\Omega,\Psi$ the summand of the skew part, apart from the factor $\sqrt3\,\eta_\ell$, is
$$
          -\kappa_\ell\det(d,e)+
            (\Psi d-\Omega e)\cdot(\nu_\ell-\kappa_\ell x_\ell).
$$

## 4. A quadratic extension and its cancellation

Suppress $i,\gamma$ momentarily and put
$$
                  S(t)=2C(A t,t)-C(A t,M A t).                       \tag{7}
$$
This is a quadratic form on the **six** shared traces. For a rigid parameter $R$, the polarization between $M R$ and $t$ is $C(R,t)$: expanding (7), the surplus mixed terms cancel by $AM=I$ and (6). The form is independent of the additive primitive constant. Its coefficients on the reduced data $(q_T-q_M,q_B-q_M,b_T,b_M,b_B)$ are uniformly bounded and vary by $O(\epsilon)$ from the reference, directly from (2), (3) and (5).

In the reference, (5) is
$$
 C_i^0(R,t)=3(\alpha-\omega/2)b_T+3\omega b_M-3(\alpha+\omega/2)b_B.
$$
On a rigid trace all $b$'s are equal, so the second term in (7) vanishes. Substitution of (3) gives
$$
     S_i^0(t)=2(q_T-q_B)(b_T-b_B)
             +\tfrac43(q_T+q_B-2q_M)(b_T+b_B-2b_M),                  \tag{8}
$$
the correction of 1831. Notice that (7), not the unchanged polynomial (8), is used for the perturbed geometry.

For either geometry define the corrected local form $P_j^\gamma$ to be the scaled raw form **plus** the left $S_i^\gamma$ and **minus** the right $S_i^\gamma$. They still sum to $\sqrt3 Q_\gamma$ on matched data. The polarization identity for (7) and the mixed raw calculation prove that every local rigid with primitive is in the radical, including on the actual cells. This assertion does not assume positivity of the actual forms.

## 5. Reference coercivity

For the marked geometry apply [1843, §2](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/theorem.md) and [its terminal version](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/ends.md), with the [additional nonnegative line discrepancies of 1853](https://github.com/blakestone-x/math/blob/1731b0326f87d2b7a8cf1cecf3d8c2fac882e9d4/Square-Partitions/straight-edge-reduction-erratum-1853/README.md). Here $P_j^0$ includes interval remainders, whereas the earlier reduced matrix retains only the constrained minima. For reference, minimizing on fixed endpoints and integral leaves a remainder with zero endpoints and mean. Since $|\kappa|l\le\pi$ on the finite list of surviving intervals, the periodic mean-zero inequality gives a uniform positive lower bound on its $H^1$ norm squared times an absolute constant. The finite-dimensional corrected matrices have kernel precisely (2), including the primitive gauge, and positive complement by the cited rational tests. The minimizing-interval maps are bounded linear maps on this fixed list and give the rigid traces on rigid data. This is precisely the local estimate (3) of the theorem, with no gluing or chain-length cost needed.
