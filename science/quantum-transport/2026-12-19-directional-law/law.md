# Breaking reciprocity leaves the fixed-resource Carnot coefficient unchanged

**Proposed theorem.** Use ideal elastic scattering between two leads and a fixed finite number $p$ of separately balanced Fermi probes. Allow an arbitrary measurable unitary scattering matrix at each energy, including fully directional routing. At fixed positive integer mode counts **the leading optimized near-Carnot power is the same as with reciprocal scattering**. This holds even for the upper relaxation to any nonnegative mode matrix with unit row and column sums. The supremum can also be taken over passive rational scattering matrices with unbounded order.

Write $T_H>T_C>0$, $\Delta=T_H-T_C$, $k_B=h_{\rm Planck}=1$, and
$$
 K_*=\frac98\frac{T_H}{T_C}\Delta^2
        \max_{v>0}\frac{v^3e^{-v}}{(1+e^{-v})^2}.
$$
Let $P(\delta)$ be the supremum of output power with positive hot heat $Q$ and $P/Q\ge(1-\delta)\Delta/T_H$. Optimize over voltages, probe states with strictly positive finite temperatures and scattering on the whole real energy axis. Each probe has independently zero integrated particle current and energy current. Only the two lead temperatures and all mode counts are fixed. There are no additional heat leaks or power sources. Write $h\ge m$ for the sorted lead counts in either temperature order, $a$ for the sole probe count or $a\le b$ for two probe counts, and $N_r$ for the number of terminals, leads included, with at least $r$ modes. Then
$$
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}\frac{P(\delta)}{K_*\delta^2}=
 \begin{cases}
 m & p=0,\\
 \min(h,m+a) & p=1,\\
 \max\{m+\min(h,a)+\min(h,b),\ \min(h+a,m+b)\} & p=2,\\
 \displaystyle\sum_{r\ge1}\lfloor N_r^2/4\rfloor & p\ge3 .
 \end{cases}}                                                     \tag{1}
$$

The [reciprocal theorem](../2026-12-19-mode-law/README.md) proves the lower bounds. This paper extends the upper bounds, identifying exactly which parts need simultaneous mode capacities. The fixed-resource qualification is important. With one mode at each lead and optimization over all finite networks at each gap [the two unrestricted leading powers differ by a factor of two](../2026-12-19-jeffreys/README.md). No equality at a fixed nonzero efficiency shortfall is asserted.

## 1. Two projections of a directional scatterer

At a fixed energy let $n_i$ be the mode counts and $f_i$ any occupations in $[0,1]$. Sum the outgoing-by-incoming probability matrix over modes within each terminal block to get $T$. Its row and column sums are both $n_i$ at terminal $i$. The current leaving that reservoir is
$$
                     j_i=n_i f_i-\sum_j T_{ij}f_j .
$$
We give two different projections. The first preserves every current. The second preserves only certain linear functionals, but obeys stronger capacity constraints.

### Individual pair capacities with exact currents

There are measurable symmetric coefficients $t_{ij}$ with
$$
        0\le t_{ij}\le\min(n_i,n_j),\qquad
        j_i=\sum_{j\ne i}t_{ij}(f_i-f_j).                         \tag{2}
$$
For a level $u\in(0,1)$ let $b_i=\mathbf1_{\{f_i>u\}}$ and $r_i=n_i b_i-\sum_j T_{ij} b_j$. These currents sum to zero by column sums. By row sums $|r_i|\le n_i$, and $r_i$ is nonnegative on the high side and nonpositive on the low side. Set
$$
             q_{ij}(u)=\frac{[r_i]_+[-r_j]_+}{\sum_l[r_l]_+}
$$
with value zero when the denominator vanishes. Its oriented divergence equals $r_i$. It is bounded by $\min(n_i,n_j)$ and can only be positive on $f_j\le u<f_i$. For $f_i>f_j$ put $t_{ij}=t_{ji}=\int_0^1q_{ij}(u)\,du/(f_i-f_j)$. Put zero on ties. Integration proves (2), with measurability by the formula. This is an aggregate version of the [occupation-level construction](../2026-12-19-prescribed/dilution.md). It needs no choice of permutations.

In particular for **any** terminal weights $A_i$,
$$
     \sum_i A_i j_i
        \le \sum_{i<j}\min(n_i,n_j)
                   [(A_i-A_j)(f_i-f_j)]_+.                       \tag{3}
$$
The same $t$ works at once for all the weights and both moments. For Fermi arguments $x_i=(E-\mu_i)/T_i$ the exact entropy integrand is
$$
 -\sum_i x_i j_i=\sum_{i<j}t_{ij}(x_j-x_i)(f_i-f_j)\ge0.
$$
The terms on the right are nonnegative separately. It is essential that these are effective currents, since the actual directed contributions need not have these signs.

Equation (2) can violate the incident mode budgets. For a simple example take one mode at each of three terminals with occupations $(1,1/2,0)$, and permute the incoming occupations to $(0,1,1/2)$. The first current is one. A reciprocal routing with row sums at most one must spend the first mode entirely on the last terminal to get that value, leaving the middle current zero instead of $-1/2$. The same obstruction holds after any common affine rescaling to interior occupations with positive slope.

### Simultaneous incident capacities for a two-valued price

Suppose $A_i$ has a common value $\alpha$ on a set $S$ and a common value $\beta$ on its complement. Both the partition and prices can depend measurably on energy. Define
$$
 u_i=\sum_{l\notin S} T_{li}\quad(i\in S),\qquad
 v_j=\sum_{l\in S}T_{lj}\quad(j\notin S).
$$
Their sums are equal, say to $c$, by equality of row and column totals on $S$. Direct summation gives
$$
 \sum_i A_i j_i=(\alpha-\beta)\sum_{i\in S} j_i
   =(\alpha-\beta)\left(\sum_{i\in S}u_i f_i-\sum_{j\notin S} v_j f_j\right).
$$
Use $z_{ij}=u_i v_j/c$ across the partition, zero if $c=0$. Then
$$
 \sum_i A_i j_i=\sum_{i\in S,j\notin S} z_{ij}(A_i-A_j)(f_i-f_j).     \tag{4}
$$
These nonnegative cross transmissions have incident sums $u_i\le n_i$ and $v_j\le n_j$. This time the full row constraints hold. In general the individual currents have changed. We will use (4) only **after** converting an integrated linear combination of physical currents into a pointwise price problem. Requiring the new currents to balance the probes would be an error.

## 2. Arbitrarily many probes and a finite-gap bound

Set $\beta_i=1/T_i$, $\mu_H=0$, $\mu_C=V>0$ and $g=\beta_C-\beta_H$. Negative voltage is equivalent by energy reflection and particle-hole exchange. Define $C_{\rm cut}$ as the largest sum of $\min(n_i,n_j)$ across a partition separating the leads. We claim that for any directional device, any finite count and $0<\delta<T_C/T_H$,
$$
                  P\le \frac{C_{\rm cut} K_* \delta^2}
                               {(1-(T_H/T_C)\delta)^3}.             \tag{5}
$$

Indeed use (2) in the [cut proof](../2026-12-19-many-probes/sharp_many.md). To see the exact dependence, write $s_i=(\beta_i-\beta_H)/g$ and $\chi_i=\max(0,\min(1,s_i))$. Put $W=\beta_H Q$, $h_0=\beta_H/g$ and let $\Sigma$ denote integrated entropy production. Conservation and probe balance give $\Sigma\le\delta W/h_0$, $P\le\Delta W$ and
$$
 W-\lambda\Sigma=\sum_i\int(1-\chi_i+\lambda)x_i j_i\,dE.
$$
For an ordered pair $s_j\ge s_i$ put $b=s_j-s_i$, $k=\chi_j-\chi_i$. When $k=0$ its contribution is nonpositive. Otherwise the price difference in (3) is
$$
     k X-(\lambda+1-\chi_j-k\beta_i/(gb))(x_j-x_i),
$$
where $X$ is the common logit at the crossing and $k\beta_i/(gb)\le h_0+1$. Set $L=\lambda-h_0-1>0$. Positive reward requires $x_j-x_i$ to have the sign of $X$ and magnitude less than $k|X|/L$. Throughout that interval both logits have magnitude at least $|X|$. Integration as in the cut proof bounds the pair reward by
$$
 \frac{M}{6g L^2}\min(n_i,n_j)\frac{k^3}{b}
 \le\frac{M}{6g L^2}\min(n_i,n_j) k,\qquad
 M=\max_x |x|^3 e^x/(1+e^x)^2 .
$$
Thresholding the $\chi_i$ at a common uniform level separates this pair with probability $k$ and separates the leads almost surely. Summing, taking $L=2(h_0/\delta-h_0-1)/3$, and using $P\le\Delta W$ proves (5). The [weighted construction](../2026-12-19-many-probes/weighted.md) achieves its leading constant for every $p\ge3$. In that range $C_{\rm cut}=\sum_r\lfloor N_r^2/4\rfloor$. For $p=0$ use the direct pair. For $p=1$ the [one-probe theorem](../2026-12-19-one-probe/one-probe.md) already covers arbitrary directional matrices with both mode sums, including unequal lead counts.

## 3. Two probes, including coincident crossings

Write $C_2$ for the third coefficient in (1). The cut bound can be too large. For instance it gives four instead of three with one mode at each terminal. We verify the hypotheses at each stage of the [two-probe proof](../2026-12-19-mode-law/README.md). In this section $a,b$ in (1) continue to denote mode counts. Let $v=V/\Delta$, $U=T_H v$, $L=3U\delta/(2(1-\delta))$, $y=E-U$ and define the affine functions $z_i=(x_i-x_H)/g$. In order $H,A,B,C$ write these as
$$
              0,\quad a' y+u,\quad b' y-w,\quad y,
              \qquad a'\le b'.
$$
Labels are by slopes, irrespective of the probe mode counts. With $I=\int j_H$, put $D=Q-U I$. Then $0\le D\le(2/3)L I$. For the effective symmetric representation (2), orient each pair forward in this order and put
$$
 j_{ij}=t_{ij}(f_i-f_j),\qquad
 I_{ij}=\int j_{ij},\qquad D_{ij}=\int(z_j-z_i)j_{ij}.
$$
We have $\sum D_{ij}=D$, $D_{ij}\ge0$, and exactly the particle and energy balances of the original directional device. Each integral is finite for the individual device by Fermi tails. There is no uniform restriction on the probe temperatures or voltages.

### Outside the compact crossing problem

The [outer estimates](../2026-12-19-two-probes/outer.md) and their [unequal-mode version](../2026-12-19-mode-law/outer_modes.md) apply to (2) unchanged. Here is an audit of the needed constraints.

* In the dual price bound and the crossing inactivity estimates one sums the positive parts for the individual edges. On each edge one uses $|j_{ij}|\le\min(n_i,n_j)|f_i-f_j|$ with the correct sign. The affine probe prices integrate to zero because the original balances hold. These are precisely (2) and (3). Thus the slope reductions, diverging voltages and diverging offsets have the same bounds.
* In the separated-offset estimate the moment identities are linear combinations of the two balances, the six $I_{ij}$ and the six $D_{ij}$. They hold for the same common representation (2). The individual dissipation lower estimate uses the maximum density $\min(n_i,n_j)|f_i-f_j|$ at the crossing and the sign of that edge. It charges disjoint **pairs**, so simultaneous use of modes on different pairs is never assumed. The same is true of the small-voltage estimate, which splits each pair at $|z_j-z_i|=R L$ and absorbs the sum of the dissipations.
* In particular the capacities needed are $m$ on $HC$, $\min(h,n_A)$ on $HA,AC$, $\min(h,n_B)$ on $HB,BC$ and $a$ on $AB$. No sum bound on the transmissions at a given terminal is needed in these outer steps.

Consequently every sequence is covered after subsequence extraction except possibly
$$
   v\to v_0\in(0,\infty),\qquad |u|+|w|=O(L),\qquad
                   |a'|+|1-b'|\le1/4 .
$$
For this last inequality a sequence tending to the boundary from outside is already covered by the slope reduction, which is stated for limiting slopes. Hence the local argument can assume the actual inequality along the subsequence.

### Inside the compact crossing problem

Write $t=y/L$, $D_1=u/L+a't$ and $D_2=w/L+(1-b')t$. Now $z_i/L$ in terminal order are $0,D_1,t-D_2,t$. Use the [weighted local prices](../2026-12-19-mode-law/weighted-local.md)
$$
             \pi=(0,-E_1,1-t+E_2,1-t).
$$
These are affine functions of $E$ for each device. Apply them to the **actual** directional currents. By probe balance and conservation,
$$
        I/3\le I-D/L=-\int\sum_i\pi_i j_i\,dE .                    \tag{6}
$$
For all choices except the two lines of type G, the local inequality bounds the sum of the six separate positive parts with precisely the capacities just listed. Equation (3) with $A_i=-\pi_i$ suffices. In the notation of that proof it is the integrated estimate on $m+p_1T_1+p_2T_2+aB_{12}$. No joint capacity assumption enters.

When both lines have type G the proof takes $E_1=E_2=0$. This is exactly the point where summing independent pair bounds could fail. There are now just **two** price values, on $\{H,A\}$ and $\{B,C\}$. Apply (4) pointwise instead of (3). All four cross weights can be used simultaneously with their incident sums bounded. The normalized products on $HC,AC,HB,AB$ are
$$
      t(1-t),\quad(t-D_1)(1-t),\quad(t-D_2)(1-t),
                    \quad(t-D_1-D_2)(1-t).
$$
Both subcases of the two-G proof apply. The first uses the total cross weight bounded by the smaller side. The second fixes the weight on $HC$ and subtracts it from the available modes at each lead before bounding the other two external terms. Both statements hold for the same $z_{ij}$ in (4), irrespective of any imbalance its use would cause at an individual probe. Equation (6) has already used the actual probe balances.

Finally, in either projection a physical product is the corresponding normalized product times $gL$ and the average of $-F'$ between the two Fermi arguments, where $F(x)=(1+e^x)^{-1}$. This average is $-F'(v_0)+o(1)$ uniformly on bounded supports. The one potentially escaping contact term has vanishing normalized integral, as proved in the final section of the weighted local paper, and $-F'\le1/4$ globally. Nonpositive products may be dropped. Multiplying by $dE=L\,dt$ in (6) gives
$$
          I\le \tfrac12 g L^2\big((-F'(v_0)) C_2+o(1)\big).
$$
This proves the desired upper coefficient after multiplication by $V$. The [two-probe lower construction](../2026-12-19-mode-law/lower.md) is already reciprocal, completing (1).

## 4. Scope

The result concerns suprema. The uniform estimate (5) ensures finiteness for sufficiently small gaps. Choosing feasible points within $o(\delta^2)$ of each supremum suffices. The [prescribed-location theorem](../2026-12-19-prescribed/one.md) realizes an arbitrarily small common fractional reduction of every current of each reciprocal lower example by a symmetric rational inner matrix. It preserves efficiency and both probe balances exactly. Taking the fractional reduction to zero with $\delta$ proves the same leading coefficient even if only one prescribed resonance location is permitted, with arbitrary multiplicity.

Nothing here bounds the order, energy range, equilibration time or precision needed for that realization. The projections need not preserve fixed forbidden entries or a microscopic scattering Hamiltonian. Equality of the leading coefficients leaves open a directional advantage in subleading terms or at finite heat. The sharpest check on this argument is whether the two-probe outer estimates use any additional simultaneous capacity constraint. Equations (2) and (4) serve different purposes and cannot generally be imposed together.
