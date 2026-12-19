# Two probes with unequal mode counts

**Constructive lower bound.** Let the external mode counts in decreasing order be $h\ge m\ge1$ and the two probe counts in increasing order be $1\le a\le b$. Either external lead may have the larger count. Write $P(\delta)$ for the supremum in the reciprocal full-line Fermi model at relative Carnot deficit at most $\delta$, requiring both integrated particle and energy currents to vanish separately at each probe. Then
$$
\liminf_{\delta\downarrow0}\frac{P(\delta)}{K_*\delta^2}\ \ge\
\max\left\{m+\min(h,a)+\min(h,b),\ \min(h+a,m+b)\right\}.
$$
The two terms use separated bands and a simultaneous assignment, respectively. The estimates below do not prove an upper bound.

Take $k_B=h_{\rm Planck}=1$, $T_H>T_C>0$, $\Delta=T_H-T_C$, $\mu_H=0$, $V=\mu_C=\Delta v>0$, $U=T_Hv$, $\beta_i=1/T_i$, $\kappa=\beta_C-\beta_H$, $x_i=\beta_i(E-\mu_i)$, $f_i=1/(1+\exp x_i)$ and $g(x)=\exp(x)/(1+\exp x)^2$. Use $I,Q$ for the integrated particle and energy currents from the hot lead, $P=VI$, $D=Q-UI$, and
$$
K(v)=\tfrac98(T_H/T_C)\Delta^2 v^3 g(v),\qquad K_*=\max_{v>0}K(v).
$$
The realized relative deficit is $D/Q$. Each construction uses only disjoint swaps and reflections, giving a symmetric unitary at every energy.

## One band and arbitrary bipartite assignments

Partition the terminals into a hot group containing $H$ and a cold group containing $C$. Fix any nonnegative integer assignment across allowed opposite-group pairs, with row and column sums no larger than the incident mode budgets. Call its total $M>0$. On $[U,U+z]$ implement this assignment by pairing distinct modes. On disjoint fixed intervals away from $U$, swap each probe separately with its own group's external lead using one mode. Reflect unused modes everywhere. These balancing contacts reuse modes at different energies.

For a probe $i$ in the group of lead $R$, put $x_i=x_R+\alpha_i+\gamma_i E$. At $z=0$ all shifts vanish and the two probe balances hold. In the shifts, the outgoing moment equations have a block diagonal Jacobian with blocks
$$
-\int_{J_i}g(x_R)\begin{pmatrix}1&E\\E&E^2\end{pmatrix}dE,
$$
where $J_i$ is the fixed interval for that probe. Each block is negative definite since $J_i$ has positive length. The derivative with respect to $z$ vanishes initially, since both lead occupations coincide at $U$. Thus the implicit function theorem gives exact floating states with shifts $O(z^2)$ and positive temperatures. Integrals over the narrow band extend smoothly through zero width by oriented endpoints.

Summing both moments over the hot group cancels all internal edges. Each opposite-group mode contributes density $\kappa g(v)(E-U)+O(z^2)$ uniformly on the narrow band. Hence $I=M\kappa g(v)z^2/2+O(z^3)$ and $D=M\kappa g(v)z^3/3+O(z^4)$. The deficit extends smoothly through zero with derivative $2/(3U)$, yielding every small positive deficit and coefficient $M K(v)$.

For the two probes place the smaller probe beside the larger lead and the larger probe beside the smaller lead. The complete bipartite assignment pairs the smaller total mode list to distinct members of the larger, so $M=\min(h+a,m+b)$. The opposite pairing gives $m+a$, no larger. Placing both probes beside the smaller lead gives $\min(h,m+a+b)$, which may exceed $\min(h+a,m+b)$ but never exceeds the six-band term $m+\min(h,a)+\min(h,b)$. Placing both probes beside the larger lead gives only $m$.

**Independent probes.** If no probe-to-probe links are allowed, let $S$ be the probes on the side of the smaller lead and write $N_S$ for their combined budget. With $d$ direct swaps, the assignment optimum is
$$
d+\min(h-d,N_S)+\min(m-d,N_{S^c}).
$$
Indeed the two remaining sets of swaps have disjoint endpoints and can be filled separately. Maximizing over $S$ and integer $0\le d\le m$ gives precisely the independent-probe capacity factor. With arbitrary allowed opposite-group links the same construction realizes any bipartite matching of the individual modes.

## Six separated bands

First take the larger lead to be $H$. Label the probes $A,B$ with budgets $a,b$. Put $u=\min(h,a)$, $w=\min(h,b)$, $r=u/w$, and choose a fixed $0<e<r/8$. Write $y=\kappa(E-U)$ and prescribe
$$
x_i=v+(\beta_H/\kappa+s_i)y+o_i,\qquad
(s_H,s_A,s_B,s_C)=(0,1-e,1-2e,1),\qquad
(o_H,o_A,o_B,o_C)=(0,e^2,-r e^2,0).
$$
These are positive-temperature states. Orient edges by increasing slope. Set $d_{ij}=s_j-s_i$, $y_{ij}=(o_i-o_j)/d_{ij}$. Use the following swap multiplicities $l_{ij}$ and signed leading particle currents $q_{ij}$.

| Edge | $y_{ij}$ | $l_{ij}$ | $q_{ij}$ |
|---|---:|---:|---:|
| $HC$ | $0$ | $m$ | $m$ |
| $HA$ | $-e^2/(1-e)$ | $u$ | $u(1-e)$ |
| $HB$ | $r e^2/(1-2e)$ | $w$ | $w(1-2e)$ |
| $AC$ | $e$ | $1$ | $u(1-e)-u/(2+r)$ |
| $BC$ | $-re/2$ | $1$ | $w(1-2e)+u/(2+r)$ |
| $BA$ | $-(1+r)e$ | $1$ | $-u/(2+r)$ |

The centers are strictly ordered $BA,BC,HA,HC,HB,AC$. All currents are nonzero. The negative entry sends particles from $A$ to $B$. Direct substitution gives $q_{HA}+q_{BA}=q_{AC}$ and $q_{HB}=q_{BC}+q_{BA}$, also after replacing each $q$ by $yq$. For example the first moment equation reads $-u e^2+(1+r)e u/(2+r)=e[u(1-e)-u/(2+r)]$.

If $C$ is the larger lead, interchange the lead labels, replace each $(s_i,o_i)$ by $(1-s_i,-o_i)$ and reverse every edge. The external lines after relabeling are the required ones. All centers and positive slope gaps are unchanged. The same signed currents in the new orientations satisfy the balances.

Let $X_{ij}$ be the common logit at each crossing. Swap $l_{ij}$ distinct mode pairs from $y_{ij}$ to $y_{ij}+\operatorname{sign}(q_{ij})t c_{ij}$, with initial width factors
$$
c_{ij}^0=\sqrt{2|q_{ij}|/[l_{ij}d_{ij}g(X_{ij})]}.
$$
The sign selects the side of the crossing. Integrate over each band in increasing energy order even for a negative assigned current. For fixed $e$ these intervals are disjoint at small positive $t$. Divided by $t^2$, the signed particle and $y$-moment integrals in $dy$ extend smoothly to zero with value $\tfrac12\operatorname{sign}(q_{ij})l_{ij}d_{ij}g(X_{ij}) c_{ij}^2(1,y_{ij})$. This follows by rescaling to the unit interval and using the simple zero at the crossing. Vary the four width factors joining probes to leads. The two probe blocks of the Jacobian are nonsingular, since their columns are nonzero multiples of $(1,y_{ij})$ at distinct centers. The implicit function theorem gives exact balances with $c_{ij}=c_{ij}^0+O(t)$.

Put $J_0=m+u(1-e)+w(1-2e)$ and $B_0=\sum_{ij}\sqrt{d_{ij}/[l_{ij} g(X_{ij})]}|q_{ij}|^{3/2}$. Then
$$
I=t^2 J_0/\kappa+O(t^3),\qquad
\kappa D=\frac{2\sqrt2}{3\kappa}t^3 B_0+O(t^4).
$$
Indeed entropy production $\kappa D$ is the sum over occupied bands of the current density times $d_{ij}(y-y_{ij})$ in $dE=dy/\kappa$, by both probe balances. The gap $D/Q$ again extends smoothly to zero with positive derivative. The achieved coefficient is $K(v)J_0^3/[g(v)B_0^2]$. Finally let $e\downarrow0$ in this bound on the liminf. The three single-mode return edges have vanishing slope gaps and bounded currents. Thus $J_0$ and $B_0\sqrt{g(v)}$ both tend to $m+u+w$. Maximizing over $v$ proves the stated lower bound.

## Finite checks

Run `python3 check_lower.py` with Python 3.11 or newer, standard library only. The script verifies signed leading balances, crossing order, swap budgets and nonzero contact Jacobian factors in 2,598 cases including both lead orientations. For 1,296 sorted budget quadruples it checks the assignment formulas with and without the interprobe link. The separated-band term wins in 1,196 cases, the two terms tie in 40, and the opposite-group assignment wins in 60. These arithmetic checks do not establish the analytic limit or sharpness.
