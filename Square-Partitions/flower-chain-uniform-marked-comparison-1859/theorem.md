# A length-independent spectral comparison for opened flower chains

**Abstract.** At any number of short contacts, a perturbation of a marked chain by at most $\epsilon$ in aligned geometric data causes at most $C\epsilon$ **relative** change of every individual-area second-variation level. The constant is independent of the number of cells, the level and the ratios of the opening lengths. The proof assigns an exact rigid-motion flux to each cut. This avoids measuring errors against the full mass of a motion that is nearly rigid on each cell but bends along the chain. A separate comparison near the accumulation threshold avoids losing a square root of $\epsilon$ there.

## Setting

Use the bare and four terminally decorated chains of [1843](https://github.com/blakestone-x/math/tree/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843), including its [terminal list](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/ends.md). The local forms are taken with the [straight-edge correction](https://github.com/blakestone-x/math/blob/1731b0326f87d2b7a8cf1cecf3d8c2fac882e9d4/Square-Partitions/straight-edge-reduction-erratum-1853/README.md). There are $r\ge2$ six-triangle fans in a straight row in the bounded dual, right pair $0,1$ identified with the next left pair $4,3$ respectively. Choose $t=0,\ldots,4$ triangular additions from the list: first the left fan positions $2,4$, then the right fan positions $5,1$, taking the first $t$ entries. There are $5r+2+t$ bounded faces, with each area constrained separately.

Write $0$ for the marked reference at pressure one and $a$ for an actual embedded trivalent equilibrium of the same labelled oriented topology. All tensions are one and the unbounded pressure is zero. At both settings use the signed curvature $\kappa=p_{\rm left}-p_{\rm right}$, unit tangent $\tau$, and right normal $\nu=-J\tau$, with $J$ the positive quarter-turn. The true vertices meet at $120^\circ$. At each join the two short exterior arcs have length zero in the reference, but **both endpoints of each are retained as distinct marks**, with the common limiting tangent. In the actual equilibrium all lengths, in particular these short lengths, are strictly positive. Each other edge has a reference length from a fixed finite positive list. The reference centers are $(\sqrt3 j,0)$ for $j=0,\ldots,r-1$, with unit ring directions of arguments $k\pi/3-\pi/6$ for $k=0,\ldots,5$.

**Aligned tube.** Orient the edges correspondingly and take the maximum of:

* displacement norms of corresponding true vertices, including each marked tip separately;
* absolute length and signed curvature differences on corresponding edges;
* Euclidean differences of the two respective endpoint unit tangents, at both ends.

Assume this maximum is at most $\epsilon$ after **one common translation and rotation** of the whole actual chain. Do not fit each cell independently or divide the displacements by $r$. There is no optimizing dilation in this definition. The tube is geometric; a bound on the pressures alone is not its hypothesis.

On a positive edge use a field $u\in H^1$ with traces $u=V\cdot\nu$ at the two endpoints, where $V$ is a single vector velocity at each true vertex. Write $w=V\cdot\tau$. At a zero edge require equal normal traces, zero integral and keep the two tangential traces separate. Require the directed sums of $\int u$ around every bounded face to vanish. As in 1843, use
$$
 \begin{aligned}
 N(F)&=\sum_{\rm vertices}|V|^2+\sum_e\int_e(u^2+|u'|^2),\\
 Q(F)&=\sum_e\left[\int_e(|u'|^2-\kappa^2 u^2)
                 -\kappa[uw]_{\rm start}^{\rm end}\right],
 &N_\perp(F)&=\min_{R\ \rm rigid}N(F-R).
 \end{aligned}                                                     \tag{1}
$$
Zero edges contribute just the indicated endpoint terms to $Q$. Artificial subdivision points never enter the vertex sum. The rigid space consists of global translations and one global infinitesimal rotation, with their induced normal fields. The forms $Q$ descend modulo these motions. Let $g^0_{r,t,k}$ and $g^a_{r,t,k}$ be the infima over $k$-dimensional quotient subspaces of the suprema of $Q/N_\perp$ on nonzero elements, in the reference and actual settings.

## Theorem

There are absolute constants $C,\epsilon_0>0$ such that, whenever $0<\epsilon\le\epsilon_0$, **simultaneously for all** $r\ge2$, $0\le t\le4$ and $k\ge1$ as above,
$$
                 \left|\frac{g^a_{r,t,k}}{g^0_{r,t,k}}-1\right|
                        \le C\epsilon .                            \tag{2}
$$
In particular every actual equilibrium in this tube is strictly stable at its own fixed areas. The order in $\epsilon$ cannot be replaced by $o(\epsilon)$ uniformly even for the first level if changes of scale are allowed within the tube.

**Joint limit.** With
$$
 \lambda=\pi/\sqrt3,\quad
 \mathcal B=\frac{1510+620\lambda}
 {9\sqrt3(227+64\lambda)(10+2\sqrt3+4\pi/3)},
 \qquad \cos(\tau_k)\cosh(\tau_k)=1
$$
and $\tau_k$ the $k$-th positive root, combining (2) with the [marked beam law of 1850](https://github.com/blakestone-x/math/blob/dbb836b60510c112ab2a2fd2358e9f04c185b77a/Square-Partitions/flower-chain-free-beam-spectrum-1850/theorem.md) gives
$$
          \frac{r^4 g^a_{r,t,k}}{\mathcal B \tau_k^4}
               =1+O\big(\epsilon+\tau_k^2/r\big)
          \qquad(\tau_k^2/r\ \text{sufficiently small}).
$$
Thus $\epsilon\to0$ and $k=o(\sqrt r)$ suffice, without a prescribed relative speed. The standalone comparison (2) does not rely on the beam law.

## 1. Inputs from the cut construction

In [cuts.md](cuts.md) we split each bridge and each short contact at its midpoint into two half-edges. On the marked network keep both zero half-edges. A scalar primitive $q$ gives directed integrals $\sqrt3(q_{\rm end}-q_{\rm start})$; its only ambiguity is one constant. A cell contains the pieces between consecutive cuts, or between an end and its cut. For either setting $\gamma=0,a$ use the corrected local form $P_j^\gamma$ from that file, acting on all local data with the specified primitive relation. It includes all interval terms, not just their minima. The sum is $\sqrt3 Q_\gamma$. Every local rigid motion, with its primitive, is in its radical. For the reference case the earlier finite certificates give
$$
             \inf_{R\ \rm local\ rigid} N_{0,j}(F-R)\le C P_j^0(F),
                  \qquad P_j^0(F)\ge0 .                             \tag{3}
$$
Here $N_{0,j}$ counts the physical vertex and interval terms of that one cell. There is no constant depending on the length of the full chain in (3).

The [transfer construction](transfer.md) gives a linear bijection $\Phi$ from marked fields $F$ together with one independent real $L^2(0,1)$ function per short **half**-edge, collectively $z$, to actual fields. It sends rigid fields with $z=0$ to corresponding rigid fields, and has the same rigid correspondence on each cell. Set $Z=\sum\|z_e\|_2^2$ and $D_\gamma=N_\gamma-Q_\gamma$ before quotienting. We will use
$$
 \begin{aligned}
 |Q_a(\Phi(F,z))-Q_0(F)-Z|
   &\le C\big[\epsilon(Q_0(F)+Z)+\sqrt{\epsilon Q_0(F)Z}\big],\\
 |N_a(\Phi(F,z))-N_0(F)-Z|
   &\le C\big[\epsilon(N_0(F)+Z)+\sqrt{\epsilon N_0(F)Z}\big],\\
 D_a(\Phi(F,z))
   &\le D_0(F)+C\big[\epsilon(N_0(F)+Z)+\sqrt{\epsilon D_0(F)Z}\big].
 \end{aligned}                                                     \tag{4}
$$
In the last line $0\le D_0\le N_0$. The first line controls the error by the **local nonrigid energy**, not by the full norm. The third line uses cancellation of all derivative squares.

## 2. Min–max comparison, including the threshold one

Omit $r,t,k$ from the notation. The reference has $0<g^0\le1$ by 1843, also immediate on the upper side from $D_0\ge0$ on the norm-orthogonal slice. The first inequality of (4) gives $Q_a\ge(1-C\sqrt\epsilon)(Q_0+Z)$ and thus positivity off rigid motions. Taking $z=0$ and minimizing the second line over corresponding rigid additions gives
$$
 (1-C\epsilon)N_{0,\perp}(F)\le N_{a,\perp}(\Phi(F,0))
                  \le(1+C\epsilon)N_{0,\perp}(F).
$$
The same trial spaces therefore give $g^a\le(1+C\epsilon)g^0$.

For the other inequality take any $k$-dimensional quotient subspace in the actual problem. By inverse transfer choose its linear representatives $\Phi(F,z)$ with $F$ norm-orthogonal to the **reference** rigid space. The actual representatives need not be norm-orthogonal. Use $q=Q_0(F)$ here only for energy (not the primitive) and $m=N_0(F)=N_{0,\perp}(F)$. Let $\alpha$ be the supremum of the actual quotient on this space, so that
$$
 Q_a(\Phi(F,z))\le\alpha N_{a,\perp}(\Phi(F,z))
                      \le\alpha N_a(\Phi(F,z)).                     \tag{5}
$$
This uses $\alpha\ge0$.

If $\alpha\le1/2$, the first two inequalities of (4) and (5), with the mixed terms absorbed by at most $Z/4$ in total using Young's inequality, give
$$
       (1-C\epsilon)q+Z/8\le\alpha(1+C\epsilon)m .
$$
Indeed the resulting mass error from the second mixed term is $C\epsilon\alpha^2m\le C\epsilon\alpha m$. Thus projection onto $F$ is injective and $g^0\le(1+C\epsilon)\alpha$.

If $\alpha>1/2$, it suffices to show $g^0\le\alpha+C\epsilon$. This already holds for $1-\alpha\le C_1\epsilon$, since $g^0\le1$. Otherwise let $\mu=1-\alpha>C_1\epsilon$ with $C_1$ a sufficiently large absolute constant. By (5), $\mu N_a\le D_a$. Put $d=D_0(F)=m-q$. The last two inequalities of (4) imply
$$
 \mu m+(\mu-C\epsilon)Z
        \le d+C\epsilon m+C\sqrt{\epsilon Z}\,(\sqrt d+\mu\sqrt m).
$$
Absorb the last term at cost $\mu Z/4+C\epsilon(d/\mu+\mu m)$, leaving a strictly positive coefficient of $Z$. This again proves injectivity onto $F$. If $d\ge\mu m$ then $q\le\alpha m$ already; otherwise $d/\mu\le m$ and $q\le(\alpha+C\epsilon)m$. The $k$-dimensional projected space proves the required inequality. In particular no attainment of an infimum or simplicity of a level is assumed. Taking the infimum over the actual spaces gives (2).

## 3. Scale sharpness

Choose one fixed $r$ large enough that the bare reference has $g^0_{r,0,1}<1/4$, possible by 1843. For $s\downarrow0$ take actual bare equilibria converging to this reference inside the $s^2$ tube, as in the [construction of 1831](https://github.com/blakestone-x/math/tree/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831). Their first level $g$ satisfies $g/g^0=1+O(s^2)$ by (2). Dilate each such equilibrium by $b=1+s$ and divide all pressures by $b$. At this fixed $r$ the new geometry is within $C_r s$ of the reference and all lengths remain positive.

Transport velocities unchanged and compose normal fields with inverse dilation. All area derivatives are multiplied by $b$, and the rigid spaces correspond bijectively. Write $V_2$ for the sum of squared vertex velocities and $U_2$ for the sum of the $L^2$ masses. Under this transport,
$$
                bQ_b=Q,\qquad bN_b=N+sV_2+(b^2-1)U_2 .
$$
Since $N-Q\le C(V_2+U_2)$ by (1) and bounded curvatures and degrees, this gives $bN_b\ge N+c s(N-Q)$. Minimizing over rigid additions preserves the inequality with both norms replaced by their quotient norms. The term $Q$ is invariant under those additions. On a sequence of tests approaching the infimum for $g<1/2$ we obtain
$$
                    g_b\le\frac{g}{1+c s(1-g)}.
$$
Consequently $g_b/g^0\le1-c' s$ for all small $s$, with $c'>0$. This rules out a uniform little-oh improvement of (2) under the stated tube condition. It does not give a sharp coefficient or claim the same obstruction under a fixed scale normalization.

## Scope and comparison

The tube compares actual geometry to a marked limit, not a cluster with the coincident marks merged. The conclusion does not assert global minimality or uniqueness, dynamical vibration frequencies, fixed-area multiplicity, or a bound for arbitrary metric graphs.

Literature checked 2026-12-13 UTC: [Berkolaiko, Latushkin and Sukhtaiev](https://arxiv.org/abs/1806.00561) study convergence for Schrödinger operators on metric graphs with shrinking edges; [Berkolaiko, Borisov and King](https://arxiv.org/abs/2308.06362) examine singular behavior of a two-edge graph; [Ye, Audoly and Lestringant](https://arxiv.org/abs/2404.11316) analyze elastic beam networks. These are comparisons, not inputs for (2). Here both the area constraints and the vertex part of the norm are retained. No priority or external-review claim.

**Checks.** Run **python3 -IB check.py** and compare [replay.txt](replay.txt). The [exact rational tests](check.py) are diagnostics for the cut-flux identities and trace lift, not a simulation or a substitute for the analytic estimates.
